import {readFileSync} from 'node:fs'
import {beforeAll,beforeEach,afterAll,it,expect} from 'vitest'
import {createDatabase} from '../../scripts/database'
let db:Awaited<ReturnType<typeof createDatabase>>
beforeAll(async()=>{
  db=await createDatabase()
  for(const file of ['prototype','daily-content'])db.sql(readFileSync(`tests/fixtures/${file}.sql`,'utf8'))
})
afterAll(()=>db?.close())
beforeEach(()=>db.sql("truncate doksana_game.daily_publications cascade;truncate doksana_admin.audit;update doksana_content.questions set pool_group='prototype';"))
const schedule=()=>JSON.parse(db.sql('select public.doksana_auto_schedule();'))
function seed(){
  db.sql("select doksana_admin.clone_version(id) from (select distinct on(question_key) id,question_key,revision from doksana_content.question_versions order by question_key,revision desc) latest;update doksana_content.question_versions set prompt='Sentetik seçim sorusu '||question_key where status='draft';update doksana_content.questions set pool_group='auto-test-'||key;")
}
it('sentetik havuzu dışlar ve yeterli soru yokken boş takvim bırakmaz',()=>{
  expect(schedule()).toMatchObject({processed:0,remaining:true,busy:false})
  expect(db.sql('select count(*) from doksana_game.daily_publications;')).toBe('0')
})
it('İstanbul günüyle tam beş soru yayımlar; aynı gün ikinci kez oluşturulmaz',()=>{
  // Yalnız fixture içinde gerçek içerik adayını taklit eder; üretim havuzu değişmez.
  seed()
  expect(schedule()).toMatchObject({processed:1,remaining:true})
  expect(db.sql("select count(*) from doksana_game.daily_publications where play_date=(clock_timestamp() at time zone 'Europe/Istanbul')::date and status='published' and not is_demo;")).toBe('1')
  expect(db.sql('select count(distinct question_version_id) from doksana_game.daily_questions;')).toBe('5')
  const first=db.sql('select jsonb_agg(to_jsonb(p) order by play_date) from doksana_game.daily_publications p;')
  expect(schedule().processed).toBe(1)
  expect(db.sql("select jsonb_agg(to_jsonb(p) order by play_date) from doksana_game.daily_publications p where play_date=(clock_timestamp() at time zone 'Europe/Istanbul')::date;")).toBe(first)
  expect(db.sql("select count(*) from doksana_game.daily_publications where play_date<(clock_timestamp() at time zone 'Europe/Istanbul')::date;")).toBe('0')
})
it('elle kaydedilmiş taslağı korur; yedi günlük ufuk dolduğunda tekrar yazmaz',()=>{
  seed()
  db.sql("insert into doksana_game.daily_publications(play_date,scoring_version)values((clock_timestamp() at time zone 'Europe/Istanbul')::date+2,'manual');")
  const manual=db.sql("select to_jsonb(p) from doksana_game.daily_publications p where scoring_version='manual';")
  for(let n=0;n<8;n++)schedule()
  expect(db.sql("select to_jsonb(p) from doksana_game.daily_publications p where scoring_version='manual';")).toBe(manual)
  expect(db.sql('select count(*) from doksana_game.daily_publications;')).toBe('8')
  expect(schedule()).toMatchObject({processed:0,remaining:false})
  expect(db.sql("select count(*) from doksana_admin.audit where action='auto_schedule';")).toBe('7')
})
it('günde birden fazla kadro sorusu kullanmaz; yetersiz çeşitlilikte boş yayın oluşturmaz',()=>{
  seed()
  db.sql("update doksana_content.question_versions set prompt='Kadrodan bir futbolcu yaz.' where status='draft';")
  expect(schedule()).toMatchObject({processed:0,remaining:true})
  expect(db.sql('select count(*) from doksana_game.daily_publications;')).toBe('0')
})
it('anonim ve kullanıcı rolleri otomatik yayın RPC’sine erişemez',()=>{
  for(const role of ['anon','authenticated'])expect(()=>db.sql(`set role ${role};select public.doksana_auto_schedule();`)).toThrow(/permission denied/)
})
it('iki görev yarıştığında aynı güne ikinci yayın veya on soruluk beşli üretmez',async()=>{
  seed()
  const replies=await Promise.all([
    db.sqlAsync('select public.doksana_auto_schedule();','auto_schedule_one'),
    db.sqlAsync('select public.doksana_auto_schedule();','auto_schedule_two'),
  ])
  const completed=replies.map(s=>JSON.parse(s))
  expect(completed.every(r=>r.busy||r.processed===1)).toBe(true)
  expect(db.sql('select count(*)=count(distinct play_date) from doksana_game.daily_publications;')).toBe('t')
  expect(db.sql('select count(*) from(select publication_id from doksana_game.daily_questions group by publication_id having count(*)<>5) invalid;')).toBe('0')
})
