import { createHash } from 'node:crypto'
import { describe, expect, it } from 'vitest'
import {
  APP_SCHEMAS,
  MANAGED_SCHEMAS,
  MIGRATION_LOCK_KEY,
  forwardHistoryGuardSql,
  migrationBootstrapSql,
  migrationsSql,
  prepareMigrations,
} from './hosted-migrations'
import { catalogSql, httpsMigrationsSql } from './hosted-https'

const validMigration = {
  name: '202611060099_test_migration.sql',
  sql: 'begin;\nselect 1;\ncommit;\n',
}

describe('hosted-migrations ortak sabitler ve koruyucular', () => {
  it('APP_SCHEMAS, MANAGED_SCHEMAS ve MIGRATION_LOCK_KEY tek kaynakta tutarlıdır', () => {
    expect(APP_SCHEMAS).toEqual([
      'doksana_content',
      'doksana_game',
      'doksana_auth',
      'doksana_admin',
      'doksana_ops',
    ])
    expect(MANAGED_SCHEMAS).toEqual([...APP_SCHEMAS, 'doksana_migrations'])
    expect(new Set(MANAGED_SCHEMAS).size).toBe(MANAGED_SCHEMAS.length)
    expect(MIGRATION_LOCK_KEY).toBe("hashtextextended('doksana:migrations',4195)")
  })

  it('prepareMigrations boş listeyi reddeder', () => {
    expect(() => prepareMigrations([])).toThrow('Migration listesi boş.')
  })

  it('prepareMigrations geçersiz dosya adlarını reddeder', () => {
    const invalidNames = [
      '20261106009_short_ts.sql',
      '2026110600990_long_ts.sql',
      '202611060099_UpperCase.sql',
      '202611060099_kebab-case.sql',
      '202611060099_no_ext.txt',
      '202611060099_.sql',
      "202611060099_quote'.sql",
    ]
    for (const name of invalidNames) {
      expect(() => prepareMigrations([{ name, sql: validMigration.sql }])).toThrow('Migration dosyası geçersiz.')
    }
  })

  it('prepareMigrations yinelenen dosya adlarını reddeder', () => {
    expect(() => prepareMigrations([validMigration, { ...validMigration }])).toThrow('Migration dosyası geçersiz.')
  })

  it('prepareMigrations begin; ve commit; sarmalayıcısı eksik dosyaları reddeder', () => {
    expect(() => prepareMigrations([{ name: validMigration.name, sql: 'select 1; commit;' }])).toThrow('Migration dosyası geçersiz.')
    expect(() => prepareMigrations([{ name: validMigration.name, sql: 'begin; select 1;' }])).toThrow('Migration dosyası geçersiz.')
    expect(() => prepareMigrations([{ name: validMigration.name, sql: 'select 1;' }])).toThrow('Migration dosyası geçersiz.')
  })

  it('prepareMigrations geçerli dosyaları SHA-256 özetiyle döndürür', () => {
    const second = {
      name: '202611060100_second_migration.sql',
      sql: '  BEGIN;\nselect 2;\nCOMMIT;  \n',
    }
    const prepared = prepareMigrations([validMigration, second])
    expect(prepared).toEqual([
      {
        ...validMigration,
        checksum: createHash('sha256').update(validMigration.sql).digest('hex'),
      },
      {
        ...second,
        checksum: createHash('sha256').update(second.sql).digest('hex'),
      },
    ])
  })

  it('migrationBootstrapSql yönetilen şemaları, RLS ve yetki kısıtlarını içerir', () => {
    const sql = migrationBootstrapSql()
    for (const schema of MANAGED_SCHEMAS) {
      expect(sql).toContain(`'${schema}'`)
    }
    expect(sql).toContain("to_regclass('doksana_migrations.applied') is null")
    expect(sql).toContain('Mevcut Doksana şemasının migration geçmişi bilinmiyor.')
    expect(sql).toContain('alter table doksana_migrations.applied enable row level security;')
    expect(sql).toContain('revoke all on schema doksana_migrations from public,anon,authenticated,service_role;')
    expect(sql).toContain('revoke all on doksana_migrations.applied from public,anon,authenticated,service_role;')
  })

  it('forwardHistoryGuardSql boş listeyi reddeder ve dosya adlarını korur', () => {
    expect(() => forwardHistoryGuardSql([])).toThrow('Migration listesi boş.')
    const sql = forwardHistoryGuardSql([validMigration.name, '202611060100_second.sql'])
    expect(sql).toContain(`'${validMigration.name}','202611060100_second.sql'`)
    expect(sql).toContain('DB migration geçmişi bu sürümden ileride.')
  })

  it('migrationsSql, httpsMigrationsSql ve catalogSql aynı koruyucuları ve şema listesini paylaşır', () => {
    const psql = migrationsSql([validMigration])
    const https = httpsMigrationsSql([validMigration])
    const bootstrap = migrationBootstrapSql()
    const historyGuard = forwardHistoryGuardSql([validMigration.name])

    expect(psql).toContain(`pg_advisory_lock(${MIGRATION_LOCK_KEY})`)
    expect(psql).toContain(`pg_advisory_unlock(${MIGRATION_LOCK_KEY})`)
    expect(psql).toContain(bootstrap)
    expect(psql).toContain(historyGuard)

    expect(https).toContain(`pg_advisory_xact_lock(${MIGRATION_LOCK_KEY})`)
    expect(https).toContain(bootstrap)
    expect(https).toContain(historyGuard)

    for (const schema of MANAGED_SCHEMAS) {
      expect(catalogSql).toContain(schema)
    }
  })
})
