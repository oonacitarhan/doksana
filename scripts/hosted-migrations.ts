import { createHash } from 'node:crypto'
import { readFileSync, readdirSync } from 'node:fs'
export type Migration={name:string;sql:string}
export function loadMigrations():Migration[]{
  return readdirSync('supabase/migrations').filter(name=>name.endsWith('.sql')).sort().map(name=>({name,sql:readFileSync(`supabase/migrations/${name}`,'utf8')}))
}
/** Yalnız sürümlü repo dosyaları; psql oturum kilidi, dosya başına transaction + checksum. */
export function migrationsSql(items:Migration[]){
  if(!items.length)throw new Error('Migration listesi boş.')
  const names=new Set<string>()
  const scripts=items.map(item=>{
    if(!/^\d{12}_[a-z0-9_]+\.sql$/.test(item.name)||names.has(item.name)||!/^begin;/i.test(item.sql.trim())||!/commit;\s*$/i.test(item.sql))throw new Error('Migration dosyası geçersiz.')
    names.add(item.name)
    const checksum=createHash('sha256').update(item.sql).digest('hex')
    const body=item.sql.replace(/commit;\s*$/i,`insert into doksana_migrations.applied(filename,checksum)values('${item.name}','${checksum}');\ncommit;`)
    return `do $check$ begin
      if exists(select 1 from doksana_migrations.applied where filename='${item.name}'and checksum<>'${checksum}')then raise exception 'Migration checksum değişmiş: ${item.name}';end if;
    end;$check$;
    select exists(select 1 from doksana_migrations.applied where filename='${item.name}')as applied \\gset
    \\if :applied
    \\echo Önceden uygulanmış: ${item.name}
    \\else
    ${body}
    \\echo Uygulandı: ${item.name}
    \\endif`
  })
  return `select pg_advisory_lock(hashtextextended('doksana:migrations',4195));
  do $bootstrap$ begin
    if to_regclass('doksana_migrations.applied')is null then
      if exists(select 1 from pg_namespace where nspname in ('doksana_content','doksana_game','doksana_auth','doksana_admin','doksana_ops','doksana_migrations'))then
        raise exception 'Mevcut Doksana şemasının migration geçmişi bilinmiyor.';
      end if;
      create schema doksana_migrations;
      create table doksana_migrations.applied(filename text primary key,checksum text not null check(checksum~'^[a-f0-9]{64}$'),applied_at timestamptz not null default clock_timestamp());
      alter table doksana_migrations.applied enable row level security;
      revoke all on schema doksana_migrations from public,anon,authenticated,service_role;
      revoke all on doksana_migrations.applied from public,anon,authenticated,service_role;
    end if;
  end;$bootstrap$;
  do $history$ begin
    if exists(select 1 from doksana_migrations.applied where filename not in (${[...names].map(name=>`'${name}'`).join(',')}))then raise exception 'DB migration geçmişi bu sürümden ileride.';end if;
  end;$history$;
  ${scripts.join('\n')}
  notify pgrst,'reload schema';
  select pg_advisory_unlock(hashtextextended('doksana:migrations',4195));
  `
}
