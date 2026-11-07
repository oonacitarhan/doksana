import { beforeAll, afterAll, beforeEach, it, expect } from 'vitest'
import { readFileSync } from 'node:fs'
import { createDatabase } from '../../scripts/database'
import { loadMigrations } from '../../scripts/hosted-migrations'
import { captureBackup, decryptBackup, encryptBackup, httpsMigrationsSql, restoreDataSql } from '../../scripts/hosted-https'
import { verifyInTemporaryDatabase } from '../../scripts/hosted-backup'
import type { Query } from '../../scripts/hosted-https'

let db:Awaited<ReturnType<typeof createDatabase>>
beforeAll(async()=>{db=await createDatabase('none',false,undefined,'000000000000',17)})
afterAll(()=>db?.close())
beforeEach(()=>db.sql('drop schema if exists doksana_migrations,doksana_game,doksana_content,doksana_auth,doksana_admin,doksana_ops,doksana_test cascade;drop schema public cascade;create schema public;grant usage on schema public to public;'))
const first={name:'202611060099_https_test.sql',sql:'begin;create table public.https_test(value integer);insert into public.https_test values(7);commit;'}
const query:Query=async sql=>[{[sql.includes(' as snapshot')?'snapshot':'catalog']:JSON.parse(db.sql(sql))}]

it('HTTPS SQL aynı migrationı bir kez uygular; checksum veya hata bütün transactionı durdurur',()=>{
  db.sql(httpsMigrationsSql([first]));db.sql(httpsMigrationsSql([first]))
  expect(db.sql('select count(*) from public.https_test;')).toBe('1')
  expect(()=>db.sql(httpsMigrationsSql([{...first,sql:first.sql.replace('(7)','(9)')}]))).toThrow(/checksum/)
  const valid={name:'202611060100_valid.sql',sql:'begin;create table public.valid_https(value integer);commit;'}
  const bad={name:'202611060101_invalid.sql',sql:'begin;create table public.invalid_https(value integer);select missing_column;commit;'}
  expect(()=>db.sql(httpsMigrationsSql([first,valid,bad]))).toThrow(/missing_column/)
  expect(db.sql("select to_regclass('public.valid_https') is null;")).toBe('t')
  expect(db.sql('select count(*) from doksana_migrations.applied;')).toBe('1')
})

it('havuzdaki iki bağımsız bağlantı aynı migrationı iki kere uygulamaz',async()=>{
  const sql=httpsMigrationsSql([{...first,sql:first.sql.replace('insert into','select pg_sleep(0.2);insert into')}])
  await Promise.all([db.sqlAsync(sql,'https_a'),db.sqlAsync(sql,'https_b')])
  expect(db.sql('select count(*) from public.https_test;')).toBe('1')
})

it('kayıtsız mevcut şemayı sahiplenmez ve gelecekteki DB geçmişini silmez',()=>{
  db.sql('create schema doksana_game;')
  expect(()=>db.sql(httpsMigrationsSql([first]))).toThrow(/geçmiş/)
  db.sql('drop schema doksana_game;')
  db.sql(httpsMigrationsSql([first]))
  expect(()=>db.sql(httpsMigrationsSql([{...first,name:'202611060098_older.sql'}]))).toThrow(/ileride/)
})

it('şifreli tam uygulama snapshotını PG17 üzerinde yeniden kurar; büyük bigint, generated sütun, kimlik ve puan korunur',async()=>{
  const migrations=loadMigrations();db.sql(httpsMigrationsSql(migrations))
  for(const fixture of ['prototype','daily-content','daily-schedule','leaderboard'])db.sql(readFileSync(`tests/fixtures/${fixture}.sql`,'utf8'))
  db.sql("select doksana_test.scored_player('HTTPS_500',500,(clock_timestamp() at time zone 'Europe/Istanbul')::date-2);")
  db.sql("insert into doksana_ops.runs(id,task,processed,remaining,counts) overriding system value values(9007199254740993,'backup-test',0,false,'{}');select setval('doksana_ops.runs_id_seq',9007199254740993);")
  const backup=await captureBackup(query,migrations,'aaaaaaaaaaaaaaaaaaaa')
  const key='k'.repeat(43), encrypted=encryptBackup(backup,key)
  expect(encrypted).not.toContain('HTTPS_500')
  const decoded=decryptBackup(encrypted,key)
  expect(decoded.snapshot.tables.find(t=>t.name==='runs')!.rows).toContain('9007199254740993')
  await verifyInTemporaryDatabase(decoded)
  const broken=structuredClone(decoded)
  broken.snapshot.tables.find(t=>t.schema==='doksana_content'&&t.name==='answers')!.rows='[]'
  await expect(verifyInTemporaryDatabase(broken)).rejects.toThrow(/geri yükleme/)
  expect(()=>restoreDataSql({...decoded.snapshot,catalog:{...decoded.snapshot.catalog,tables:decoded.snapshot.catalog.tables.map(t=>({...t,dependencies:['outside.missing']}))}})).toThrow(/foreign key/)
})
