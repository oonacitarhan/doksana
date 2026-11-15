import {readFileSync} from 'node:fs'
import {createHash} from 'node:crypto'
import {beforeAll,afterAll,it,expect} from 'vitest'
import {createDatabase} from '../../scripts/database'
import {importResearch} from '../../scripts/research'
const source=readFileSync('research/soru_havuzu_50_otomatik.json','utf8')
const document=JSON.parse(source)
const digest=createHash('sha256').update(JSON.stringify(document)).digest('hex')
const migration=readFileSync('supabase/migrations/202611150028_add_fifty_questions.sql','utf8')
let db:Awaited<ReturnType<typeof createDatabase>>
beforeAll(async()=>{db=await createDatabase('none',true,undefined,'202611150027_automatic_daily_schedule.sql')})
afterAll(()=>db?.close())
it('50 yeni soru ve kaynak bağlarını ekler; eski sürümleri korur ve tekrar aktarmayı atlar',()=>{
  db.sql(migration)
  expect(db.sql('select count(*) from doksana_content.questions;')).toBe('0')
  importResearch(db.sql,readFileSync('research/soru_havuzu_50_yeni.json','utf8'))
  const before=db.sql('select jsonb_agg(to_jsonb(v) order by id) from doksana_content.question_versions v;')
  db.sql(migration)
  expect(db.sql("select jsonb_agg(to_jsonb(v) order by id) from doksana_content.question_versions v where question_key like 'D54-%';")).toBe(before)
  expect(db.sql("select count(*) from doksana_content.question_versions where question_key like 'D57-%';")).toBe('50')
  expect(db.sql("select count(*) from doksana_content.question_versions where question_key like 'D57-%' and (status<>'draft' or cardinality(doksana_content.publication_issues(id))>0);")).toBe('0')
  expect(db.sql("select count(*) from doksana_content.answers a join doksana_content.question_versions v on v.id=a.question_version_id where v.question_key like 'D57-%';")).toBe(String(document.sorular.reduce((n:number,q:{cevap_sayisi:number})=>n+q.cevap_sayisi,0)))
  expect(db.sql(`select count(*) from doksana_content.research_imports where digest='${digest}';`)).toBe('1')
  const actual=JSON.parse(db.sql("select jsonb_agg(jsonb_build_object('id',v.question_key,'soru',v.prompt,'cevap_sayisi',(select count(*) from doksana_content.answers a where a.question_version_id=v.id)) order by question_key) from doksana_content.question_versions v where question_key like 'D57-%';"))
  expect(actual).toEqual(document.sorular.map((q:{id:string;soru:string;cevap_sayisi:number})=>({id:q.id,soru:q.soru,cevap_sayisi:q.cevap_sayisi})))
  expect(db.sql("select count(*) from doksana_content.answers a join doksana_content.question_versions v on v.id=a.question_version_id where v.question_key like 'D57-%' and not exists(select 1 from doksana_content.answer_evidence e where e.answer_id=a.id);")).toBe('0')
  db.sql(migration)
  expect(db.sql("select count(*) from doksana_content.question_versions where question_key like 'D57-%';")).toBe('50')
  expect(db.sql('select count(*) from doksana_game.daily_publications;')).toBe('0')
})
it('karma havuzda konuları dağıtır ve ertesi gün aynı soruları yeniden seçmez',()=>{
  db.sql('select public.doksana_auto_schedule();select public.doksana_auto_schedule();')
  expect(db.sql('select count(distinct question_version_id) from doksana_game.daily_questions;')).toBe('10')
  expect(db.sql("select count(*) from (select d.publication_id from doksana_game.daily_questions d join doksana_content.question_versions v on v.id=d.question_version_id join doksana_content.questions q on q.key=v.question_key group by d.publication_id having count(distinct doksana_content.selection_group(q.pool_group,v.prompt))<>5) invalid;")).toBe('0')
})
