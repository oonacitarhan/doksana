import { readFileSync } from 'node:fs'
import { afterAll, beforeAll, expect, it } from 'vitest'
import { createDatabase } from '../../scripts/database'
import { importResearch } from '../../scripts/research'
import { literal } from '../../scripts/hosted-https'

type Answer = { ad: string; yon: string; nadirlik_guveni: string }
type Pool = { sorular: { id: string; soru: string; editor_notu?: string; cevap_sayisi: number; cevaplar: Answer[] }[] }
const document = readFileSync('research/soru_havuzu_50.json', 'utf8')
const pool = JSON.parse(document) as Pool
const migration = readFileSync('supabase/migrations/202611070024_refresh_question_pool.sql', 'utf8')
const delta = JSON.parse(migration.split('$pool$')[1]) as { questions: { id: string; added_answers: Answer[] }[] }
let db: Awaited<ReturnType<typeof createDatabase>>
beforeAll(async () => { db = await createDatabase('none', true, undefined, '202611070023_tolerant_matching.sql') })
afterAll(() => db?.close())

it('içerik yenilemesi eski yayını ve editör tercihlerini korur; yeni cevapları yalnız yeni sürüme ekler', () => {
  // Havuz yokken kurulum güvenli; eksik havuzda tüm işlem geri alınır.
  db.sql(migration)
  expect(() => db.sql(`begin;insert into doksana_content.questions(key,topic,pool_group) values('D50-01','Deneme','deneme');
    ${migration.replace(/^begin;/, '').replace(/commit;\s*$/, '')}commit;`)).toThrow(/50 soruluk havuzun tamamı/)
  expect(db.sql('select count(*) from doksana_content.questions;')).toBe('0')

  // Önceki cevap kümesini güncel belgeden yeni eklemeleri çıkararak kurarız.
  const baseline = JSON.parse(document) as Pool
  for (const question of baseline.sorular) {
    const added = new Set(delta.questions.find(item => item.id === question.id)!.added_answers.map(answer => answer.ad))
    question.cevaplar = question.cevaplar.filter(answer => !added.has(answer.ad))
    question.cevap_sayisi = question.cevaplar.length
    question.soru = 'Önceki soru metni.'
    question.editor_notu = ''
  }
  importResearch(db.sql, JSON.stringify(baseline))
  db.sql(baseline.sorular.flatMap(question => question.cevaplar.map(answer => `update doksana_content.answers a
    set goal_side=${literal(answer.yon === 'sol' ? 'left' : 'right')},
      rarity_confidence=${literal(answer.nadirlik_guveni === 'düşük' ? 'low' : 'medium')}
    from doksana_content.question_versions v where a.question_version_id=v.id
      and v.question_key=${literal(question.id)} and a.display_name=${literal(answer.ad)};`)).join('\n'))
  db.sql(`update doksana_content.answers set short_forms=array['kara kartal'],rarity_tier=4,goal_side='left'
      where display_name='Beşiktaş' and question_version_id=(select id from doksana_content.question_versions where question_key='D50-01');
    select doksana_admin.prepare_question(id) from doksana_content.question_versions;
    update doksana_content.question_versions set status='published' where question_key in('D50-01','D50-02','D50-03','D50-04','D50-05');
    insert into doksana_game.daily_publications(play_date,scoring_version)values('2026-11-06','onceki');
    insert into doksana_game.daily_questions(publication_id,position,question_version_id)
      select p.id,row_number() over(order by v.question_key),v.id from doksana_game.daily_publications p
      cross join doksana_content.question_versions v where v.status='published';
    update doksana_game.daily_publications set status='published';`)
  const oldVersions = db.sql("select jsonb_agg(to_jsonb(v) order by question_key) from doksana_content.question_versions v;")
  const publication = db.sql('select jsonb_agg(to_jsonb(d) order by position) from doksana_game.daily_questions d;')
  db.sql(migration)
  expect(db.sql('select count(*) from doksana_content.question_versions;')).toBe('100')
  expect(db.sql('select jsonb_agg(to_jsonb(v) order by question_key) from doksana_content.question_versions v where revision=1;')).toBe(oldVersions)
  expect(db.sql('select jsonb_agg(to_jsonb(d) order by position) from doksana_game.daily_questions d;')).toBe(publication)
  const latest = JSON.parse(db.sql(`select jsonb_agg(jsonb_build_object('id',question_key,'soru',prompt,'cevap_sayisi',
      (select count(*) from doksana_content.answers where question_version_id=v.id)) order by question_key)
    from doksana_content.question_versions v where revision=2;`))
  expect(latest).toEqual(pool.sorular.map(({ id, soru, cevap_sayisi }) => ({ id, soru, cevap_sayisi })))
  expect(db.sql("select count(*) from doksana_content.question_versions where revision=2 and (status<>'draft' or cardinality(doksana_content.publication_issues(id))>0);")).toBe('0')
  expect(db.sql(`select a.rarity_tier||':'||a.goal_side||':'||a.short_forms[1] from doksana_content.answers a
    join doksana_content.question_versions v on v.id=a.question_version_id where v.question_key='D50-01' and v.revision=2 and a.display_name='Beşiktaş';`)).toBe('4:left:kara kartal')
  expect(db.sql(`select count(*) from doksana_content.answer_spellings s join doksana_content.question_versions v on v.id=s.question_version_id
    where v.question_key='D50-45' and v.revision=2 and s.spelling='Osimhen' and s.approved;`)).toBe('1')
  db.sql(migration)
  expect(db.sql('select count(*) from doksana_content.question_versions;')).toBe('100')
})
