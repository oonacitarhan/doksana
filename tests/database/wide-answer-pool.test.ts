import {readFileSync} from 'node:fs'
import {createHash} from 'node:crypto'
import {beforeAll,afterAll,it,expect} from 'vitest'
import {createDatabase} from '../../scripts/database'
import {importResearch} from '../../scripts/research'
const document=JSON.parse(readFileSync('research/soru_havuzu_50_genis.json','utf8'))
const migration=readFileSync('supabase/migrations/202611150030_wide_answer_pool.sql','utf8')
const digest=createHash('sha256').update(JSON.stringify(document)).digest('hex')
let db:Awaited<ReturnType<typeof createDatabase>>
beforeAll(async()=>{
  db=await createDatabase('none',true,undefined,'202611150029_minimum_answer_pool.sql')
  for(const f of ['soru_havuzu_50_yeni.json','soru_havuzu_50_otomatik.json'])importResearch(db.sql,readFileSync('research/'+f,'utf8'))
  // Yalnız fixture: eski iki paketi teknik olarak hazır duruma getiririz.
  db.sql("update doksana_content.answers set goal_side='left',rarity_confidence='low';select doksana_admin.prepare_question(id) from doksana_content.question_versions;")
})
afterAll(()=>db?.close())
it('50 sorunun her biri en az 15 cevaptır; eski dar sürümleri ve sonuçları değiştirmez',()=>{
  const old=db.sql("select jsonb_agg(to_jsonb(v) order by id) from doksana_content.question_versions v;")
  db.sql(migration)
  expect(db.sql("select jsonb_agg(to_jsonb(v) order by id) from doksana_content.question_versions v where question_key not like 'D58-%';")).toBe(old)
  expect(db.sql("select count(*) from doksana_content.question_versions where question_key like 'D58-%';")).toBe('50')
  expect(document.sorular.every((q:{cevap_sayisi:number})=>q.cevap_sayisi>=15)).toBe(true)
  const count=document.sorular.reduce((n:number,q:{cevap_sayisi:number})=>n+q.cevap_sayisi,0)
  expect(db.sql("select count(*) from doksana_content.answers a join doksana_content.question_versions v on v.id=a.question_version_id where v.question_key like 'D58-%';")).toBe(String(count))
  expect(db.sql("select count(*) from doksana_content.question_versions where question_key like 'D58-%' and cardinality(doksana_content.publication_issues(id))>0;")).toBe('0')
  expect(db.sql(`select count(*) from doksana_content.research_imports where digest='${digest}';`)).toBe('1')
  db.sql(migration)
  expect(db.sql("select count(*) from doksana_content.question_versions where question_key like 'D58-%';")).toBe('50')
})
it('dar D57 havuzu teknik olarak hazır olsa bile günlük otomatik seçimde kullanılmaz',()=>{
  db.sql('select public.doksana_auto_schedule();')
  expect(db.sql('select count(*) from doksana_game.daily_questions;')).toBe('5')
  expect(db.sql("select count(*) from doksana_game.daily_questions d join doksana_content.question_versions v on v.id=d.question_version_id where v.question_key like 'D57-%';")).toBe('0')
  expect(db.sql("select min(n)>=15 from(select count(*) n from doksana_content.answers a join doksana_game.daily_questions d on d.question_version_id=a.question_version_id group by a.question_version_id) counts;")).toBe('t')
  expect(db.sql("select count(distinct doksana_content.selection_group(q.pool_group,v.prompt)) from doksana_game.daily_questions d join doksana_content.question_versions v on v.id=d.question_version_id join doksana_content.questions q on q.key=v.question_key;")).toBe('5')
})
