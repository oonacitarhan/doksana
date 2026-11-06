import { beforeAll, afterAll, beforeEach, it, expect } from 'vitest'
import { betaDemoSql } from '../../scripts/beta-demo'
import { createDatabase } from '../../scripts/database'
import { loadMigrations, migrationsSql } from '../../scripts/hosted-migrations'
let db:Awaited<ReturnType<typeof createDatabase>>
const first={name:'202611060099_beta_test.sql',sql:'begin;create table public.beta_migration_test(value integer);insert into public.beta_migration_test values(7);commit;'}
beforeAll(async()=>{db=await createDatabase('none',true,undefined,'000000000000')});afterAll(()=>db?.close())
beforeEach(()=>db.sql('drop schema if exists doksana_migrations,doksana_game,doksana_content,doksana_auth,doksana_admin,doksana_ops cascade;drop schema public cascade;create schema public;grant usage on schema public to public;'))
it('migration ve checksum aynı işlemde yazılır; tekrar çalıştırma ikinci etki üretmez',()=>{
  db.sql(migrationsSql([first]));db.sql(migrationsSql([first]))
  expect(db.sql('select count(*)from public.beta_migration_test;')).toBe('1')
  expect(db.sql('select count(*)from doksana_migrations.applied;')).toBe('1')
  expect(()=>db.sql('set role service_role;select *from doksana_migrations.applied;')).toThrow(/permission denied/)
})
it('önceden uygulanmış dosya değişirse durur; başarısız yeni migration tam geri alınır',()=>{
  db.sql(migrationsSql([first]))
  expect(()=>db.sql(migrationsSql([{...first,sql:first.sql.replace('(7)','(9)')}]))).toThrow(/checksum/)
  const bad={name:'202611060100_beta_test.sql',sql:'begin;create table public.beta_failed_test(value integer);select missing_column;commit;'}
  expect(()=>db.sql(migrationsSql([first,bad]))).toThrow(/missing_column/)
  expect(db.sql("select to_regclass('public.beta_failed_test')is null;")).toBe('t')
  expect(db.sql('select count(*)from doksana_migrations.applied;')).toBe('1')
})
it('iki kurucu aynı dosyayı iki kez uygulamaz',async()=>{
  const sql=migrationsSql([{...first,sql:first.sql.replace('insert into','select pg_sleep(0.2);insert into')}])
  await Promise.all([db.sqlAsync(sql,'beta_migration_a'),db.sqlAsync(sql,'beta_migration_b')])
  expect(db.sql('select count(*)from public.beta_migration_test;')).toBe('1')
})
it('geçmişi bilinmeyen mevcut Doksana şemasına otomatik migration uygulamaz',()=>{
  db.sql('create schema doksana_game;')
  expect(()=>db.sql(migrationsSql([first]))).toThrow(/geçmiş|Geçmiş/)
  expect(db.sql("select to_regclass('public.beta_migration_test')is null;")).toBe('t')
})

it('deponun bütün migration dosyalarını kaydeder; ikinci kurulum şemayı değiştirmez',()=>{
  const files=loadMigrations()
  db.sql(migrationsSql(files));db.sql(migrationsSql(files))
  expect(Number(db.sql('select count(*)from doksana_migrations.applied;'))).toBe(files.length)
  expect(JSON.parse(db.sql("select public.doksana_rate_check(repeat('f',64),'beta');")).allowed).toBe(true)
})
it('hosted proje ile aynı PostgreSQL 17 sürümünde bütün migration dosyaları uygulanır',async()=>{
  const version17=await createDatabase('none',false,undefined,'000000000000',17)
  try {
    expect(version17.sql("select current_setting('server_version_num')::integer/10000;")).toBe('17')
    version17.sql(migrationsSql(loadMigrations()))
    expect(Number(version17.sql('select count(*)from doksana_migrations.applied;'))).toBe(loadMigrations().length)
  }finally{version17.close()}
})

it('demo verisini yalnız boş havuza atomik kurar; gerçek yayın oluşturmaz veya var olanı değiştirmez',()=>{
  db.sql(migrationsSql(loadMigrations()));db.sql(betaDemoSql())
  expect(db.sql('select count(*)from doksana_content.questions;')).toBe('5')
  expect(db.sql('select count(*)from doksana_game.daily_publications where is_demo;')).toBe('3')
  expect(db.sql('select count(*)from doksana_game.daily_publications where not is_demo;')).toBe('0')
  expect(()=>db.sql(betaDemoSql())).toThrow(/yalnız boş havuza/)
  expect(db.sql('select count(*)from doksana_content.questions;')).toBe('5')
})
