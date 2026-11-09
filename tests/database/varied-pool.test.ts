import { readFileSync } from 'node:fs'
import { afterAll, beforeAll, expect, it } from 'vitest'
import { createDatabase } from '../../scripts/database'
import { importResearch } from '../../scripts/research'

const previous = readFileSync('research/soru_havuzu_50.json', 'utf8')
const document = readFileSync('research/soru_havuzu_50_yeni.json', 'utf8')
const pool = JSON.parse(document) as { sorular: { id: string; soru: string; cevap_sayisi: number }[] }
const migration = readFileSync('supabase/migrations/202611090025_varied_question_pool.sql', 'utf8')
let db: Awaited<ReturnType<typeof createDatabase>>
beforeAll(async () => { db = await createDatabase('none', true, undefined, '202611070024_refresh_question_pool.sql') })
afterAll(() => db?.close())

it('yeni soruları taslak olarak ekler; eski yayın ve editör tercihlerini korur, tekrar aktarmaz', () => {
  db.sql(migration)
  expect(db.sql('select count(*) from doksana_content.questions;')).toBe('0')
  const baseline = JSON.parse(previous)
  for (const question of baseline.sorular) question.editor_notu ??= ''
  importResearch(db.sql, JSON.stringify(baseline))
  db.sql(`update doksana_content.answers set goal_side='left',rarity_confidence='medium';
    update doksana_content.answers set rarity_tier=4,goal_side='left',short_forms=array['kara kartal']
    where display_name='Beşiktaş';
    select doksana_admin.prepare_question(id) from doksana_content.question_versions;
    update doksana_content.question_versions set status='published' where question_key='D50-01';`)
  const versions = db.sql('select jsonb_agg(to_jsonb(v) order by question_key,revision) from doksana_content.question_versions v;')
  const answers = db.sql('select jsonb_agg(to_jsonb(a) order by id) from doksana_content.answers a;')
  db.sql(migration)
  expect(db.sql("select jsonb_agg(to_jsonb(v) order by question_key,revision) from doksana_content.question_versions v where question_key like 'D50-%';")).toBe(versions)
  expect(db.sql(`select jsonb_agg(to_jsonb(a) order by a.id) from doksana_content.answers a
    join doksana_content.question_versions v on v.id=a.question_version_id where v.question_key like 'D50-%';`)).toBe(answers)
  const latest = JSON.parse(db.sql(`select jsonb_agg(jsonb_build_object('id',question_key,'soru',prompt,'cevap_sayisi',
      (select count(*) from doksana_content.answers where question_version_id=v.id)) order by question_key)
    from doksana_content.question_versions v where question_key like 'D54-%';`))
  expect(latest).toEqual(pool.sorular.map(({ id, soru, cevap_sayisi }) => ({ id, soru, cevap_sayisi })))
  expect(db.sql("select count(*) from doksana_content.question_versions where question_key like 'D54-%' and (status<>'draft' or cardinality(doksana_content.publication_issues(id))>0);")).toBe('0')
  expect(db.sql(`select count(*) from doksana_content.answers a join doksana_content.question_versions v on v.id=a.question_version_id
    where v.question_key like 'D54-%' and not exists(select 1 from doksana_content.answer_evidence e where e.answer_id=a.id);`)).toBe('0')
  expect(db.sql('select count(*) from doksana_game.daily_publications;')).toBe('0')
  const imported = db.sql('select count(*) from doksana_content.question_versions;')
  db.sql(migration)
  expect(db.sql('select count(*) from doksana_content.question_versions;')).toBe(imported)
})
