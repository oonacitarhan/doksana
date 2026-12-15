import { createHash } from 'node:crypto'
import { readFileSync, readdirSync } from 'node:fs'

export type Migration = { name: string; sql: string }
export type PreparedMigration = Migration & { checksum: string }

export const APP_SCHEMAS = ['doksana_content', 'doksana_game', 'doksana_auth', 'doksana_admin', 'doksana_ops'] as const
export const MANAGED_SCHEMAS = [...APP_SCHEMAS, 'doksana_migrations'] as const
export const MIGRATION_LOCK_KEY = "hashtextextended('doksana:migrations',4195)"

const MIGRATION_NAME = /^\d{12}_[a-z0-9_]+\.sql$/

export function loadMigrations(): Migration[] {
  return readdirSync('supabase/migrations').filter(name => name.endsWith('.sql')).sort().map(name => ({ name, sql: readFileSync(`supabase/migrations/${name}`, 'utf8') }))
}

export function prepareMigrations(items: Migration[]): PreparedMigration[] {
  if (!items.length) throw new Error('Migration listesi boş.')
  const names = new Set<string>()
  return items.map(item => {
    if (!MIGRATION_NAME.test(item.name) || names.has(item.name) || !/^begin;/i.test(item.sql.trim()) || !/commit;\s*$/i.test(item.sql)) {
      throw new Error('Migration dosyası geçersiz.')
    }
    names.add(item.name)
    return { ...item, checksum: createHash('sha256').update(item.sql).digest('hex') }
  })
}

export function migrationBootstrapSql(): string {
  const schemas = MANAGED_SCHEMAS.map(schema => `'${schema}'`).join(',')
  return `do $bootstrap$ begin
    if to_regclass('doksana_migrations.applied') is null then
      if exists(select 1 from pg_namespace where nspname in (${schemas})) then
        raise exception 'Mevcut Doksana şemasının migration geçmişi bilinmiyor.';
      end if;
      create schema doksana_migrations;
      create table doksana_migrations.applied(filename text primary key,checksum text not null check(checksum~'^[a-f0-9]{64}$'),applied_at timestamptz not null default clock_timestamp());
      alter table doksana_migrations.applied enable row level security;
      revoke all on schema doksana_migrations from public,anon,authenticated,service_role;
      revoke all on doksana_migrations.applied from public,anon,authenticated,service_role;
    end if;
  end;$bootstrap$;`
}

export function forwardHistoryGuardSql(names: readonly string[]): string {
  if (!names.length) throw new Error('Migration listesi boş.')
  const list = names.map(name => `'${name.replaceAll("'", "''")}'`).join(',')
  return `do $history$ begin
    if exists(select 1 from doksana_migrations.applied where filename not in (${list})) then
      raise exception 'DB migration geçmişi bu sürümden ileride.';
    end if;
  end;$history$;`
}

/** Yalnız sürümlü repo dosyaları; psql oturum kilidi, dosya başına transaction + checksum. */
export function migrationsSql(items: Migration[]) {
  const prepared = prepareMigrations(items)
  const scripts = prepared.map(({ name, sql, checksum }) => {
    const body = sql.replace(/commit;\s*$/i, `insert into doksana_migrations.applied(filename,checksum)values('${name}','${checksum}');\ncommit;`)
    return `do $check$ begin
      if exists(select 1 from doksana_migrations.applied where filename='${name}'and checksum<>'${checksum}')then raise exception 'Migration checksum değişmiş: ${name}';end if;
    end;$check$;
    select exists(select 1 from doksana_migrations.applied where filename='${name}')as applied \\gset
    \\if :applied
    \\echo Önceden uygulanmış: ${name}
    \\else
    ${body}
    \\echo Uygulandı: ${name}
    \\endif`
  })
  return `select pg_advisory_lock(${MIGRATION_LOCK_KEY});
  ${migrationBootstrapSql()}
  ${forwardHistoryGuardSql(prepared.map(item => item.name))}
  ${scripts.join('\n')}
  notify pgrst,'reload schema';
  select pg_advisory_unlock(${MIGRATION_LOCK_KEY});
  `
}
