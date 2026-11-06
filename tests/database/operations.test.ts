import{readFileSync}from'node:fs'
import{beforeAll,afterAll,beforeEach,it,expect}from'vitest'
import{createDatabase}from'../../scripts/database'
let db:Awaited<ReturnType<typeof createDatabase>>,day:string
beforeAll(async()=>{db=await createDatabase();for(const name of ['prototype','daily-content','daily-schedule','leaderboard'])db.sql(readFileSync(`tests/fixtures/${name}.sql`,'utf8'));day=db.sql("select ((clock_timestamp() at time zone 'Europe/Istanbul')::date-2)::text;")})
afterAll(()=>db?.close())
beforeEach(()=>db.sql('truncate doksana_game.guests cascade;'))
const maintain=(task:string)=>JSON.parse(db.sql(`select public.doksana_maintenance('${task}');`))
it('30 günlük gönderimi ve 14 günlük günlüğü temizler; yeni kayıt ve resmî sonuç korunur',()=>{
  db.sql(`select doksana_test.scored_player('Ops_Test',500,'${day}');
    insert into doksana_game.submissions(round_id,request_id,position,normalized_key,outcome,received_at,expires_at)
      select id,gen_random_uuid(),1,'GIZLI_GONDERIM','wrong',statement_timestamp()-age,statement_timestamp()-age+interval '30 days' from doksana_game.rounds cross join unnest(array[interval '31 days',interval '29 days'])age;
    insert into doksana_admin.audit(action,target_id,reason,created_at)select 'test',gen_random_uuid(),'Sentetik temizlik',clock_timestamp()-age from unnest(array[interval '15 days',interval '13 days'])age;`)
  const first=maintain('retention')
  expect(first.counts.submissions).toBe(1);expect(first.counts.audit).toBe(1)
  expect(db.sql('select count(*) from doksana_game.submissions;')).toBe('1')
  expect(db.sql('select total_points from doksana_game.official_results;')).toBe('500')
  expect(maintain('retention').counts.submissions).toBe(0)
  expect(JSON.stringify(first)).not.toMatch(/GIZLI|session_hash|normalized_key|token|answer/)
})
it('gece yarısında yarım resmî turları 100 kayıtlık gruplarda tek sonuçla kapatır',()=>{
  db.sql(`select doksana_test.scored_player('Ops_'||n,100,'${day}',true,'official',false)from generate_series(1,101)n;`)
  expect(maintain('close_official')).toMatchObject({processed:100,remaining:true})
  expect(maintain('close_official')).toMatchObject({processed:1,remaining:false})
  expect(maintain('close_official').processed).toBe(0)
  expect(db.sql('select count(*) from doksana_game.official_results;')).toBe('101')
})
it('bakım kamuya kapalıdır; süresi dolmuş Auth kaydı temizlenir',()=>{
  db.sql(`insert into doksana_auth.oauth_attempts(state_hash,browser_hash,rate_hash,return_path,created_at,expires_at)
    values(repeat('a',64),repeat('b',64),repeat('c',64),'/',clock_timestamp()-interval '11 minutes',clock_timestamp()-interval '1 minute');`)
  expect(maintain('retention').counts.auth).toBe(1)
  for(const role of ['anon','authenticated'])expect(()=>db.sql(`set role ${role};select public.doksana_maintenance('retention');`)).toThrow(/permission denied/)
  expect(()=>db.sql('set role service_role;select * from doksana_ops.runs;')).toThrow(/permission denied/)
  expect(()=>maintain('invented')).toThrow()
})
