import { afterAll, beforeAll, describe, expect, it } from 'vitest'
import { createDatabase } from '../../scripts/database'
import { setTimeout } from 'node:timers/promises'

let db: Awaited<ReturnType<typeof createDatabase>>
beforeAll(async () => { db = await createDatabase() })
afterAll(() => { db?.close() })

const fixture = `
insert into doksana_content.entities (id, kind, canonical_name)
values ('10000000-0000-0000-0000-000000000001', 'futbolcu', 'İlhan Mansız');
insert into doksana_content.questions (key, topic, pool_group) values ('TEST', 'Deneme', 'sentetik');
insert into doksana_content.question_versions (id, question_key, revision, prompt, scope_note)
values ('20000000-0000-0000-0000-000000000001', 'TEST', 1, 'Sentetik soru', 'Yalnız test verisi');
insert into doksana_content.answers (id, question_version_id, entity_id, display_name)
values ('30000000-0000-0000-0000-000000000001', '20000000-0000-0000-0000-000000000001',
 '10000000-0000-0000-0000-000000000001', 'İlhan Mansız');`

const reviewed = `
update doksana_content.answers set rarity_tier = 5, rarity_rationale = 'Sentetik editör gerekçesi',
  rarity_confidence = 'medium', goal_side = 'left';
insert into doksana_content.answer_spellings (question_version_id, answer_id, spelling, kind, approved)
select question_version_id, id, display_name, 'canonical', true from doksana_content.answers;
insert into doksana_content.evidence (id, question_version_id, source_key, title, url, source_kind, checked_on, review_note)
values ('40000000-0000-0000-0000-000000000001', '20000000-0000-0000-0000-000000000001',
  'TEST', 'Sentetik kaynak', 'https://example.com/test', 'sentetik', '2026-11-05', 'Yalnız test');
insert into doksana_content.answer_evidence (question_version_id, answer_id, evidence_id)
select question_version_id, id, '40000000-0000-0000-0000-000000000001' from doksana_content.answers;
update doksana_content.question_versions set scope_reviewed = true, answers_reviewed = true,
  aliases_reviewed = true, evidence_reviewed = true;`

const publish = `update doksana_content.question_versions set status = 'published';`

async function waitForWriter() {
  for (let attempt = 0; attempt < 40; attempt++) {
    if (db.sql("select count(*) from pg_stat_activity where application_name = 'doksana_writer' and wait_event = 'PgSleep';") === '1') return
    await setTimeout(25)
  }
  throw new Error('Yazarın kilit aldığı gözlenemedi.')
}

describe('İçerik migration ve yayın kapısı', () => {
  it('Türkçe, ASCII ve birleşik nokta yazımlarını aynı DB kuralıyla eşler', () => {
    expect(db.sql(`select count(distinct doksana_content.normalize_answer(value))
      from unnest(array['İlhan Mansız', 'ILHAN MANSIZ', U&'I\\0307lhan Mansız', '  İlhan   Mansız  ']) value;`)).toBe('1')
    expect(db.sql(`select doksana_content.normalize_answer('Rüştü Reçber');`)).toBe('rustu recber')
  })

  it('puansız sorunun doğrudan durum güncellemesiyle yayımlanmasını engeller', () => {
    expect(() => db.sql(`begin; ${fixture}
      update doksana_content.question_versions set status = 'published'; commit;`)).toThrow(/Yayın koşulları/)
  })

  it('kademe dışındaki değerleri reddeder ve puanı yalnız kademeden türetir', () => {
    expect(() => db.sql(`begin; ${fixture} update doksana_content.answers set rarity_tier = 6;`)).toThrow(/check constraint/)
    expect(db.sql(`begin; ${fixture} update doksana_content.answers set rarity_tier = 5;
      select points from doksana_content.answers; rollback;`)).toBe('100')
  })

  it('tüm kademeleri doldurmadan kanıtı tamamlanmış soruyu yayımlar', () => {
    expect(db.sql(`begin; ${fixture} ${reviewed} ${publish}
      select status from doksana_content.question_versions; rollback;`)).toBe('published')
  })

  it('puanları tam olsa da 100 puanlık cevabı olmayan soruyu reddeder', () => {
    expect(() => db.sql(`begin; ${fixture} ${reviewed}
      update doksana_content.answers set rarity_tier = 4; ${publish}`)).toThrow(/100 puanlık/)
  })

  it('aynı soru içinde iki farklı cevaba giden ASCII alias çakışmasını engeller', () => {
    expect(() => db.sql(`begin; ${fixture} ${reviewed}
      insert into doksana_content.entities (kind, canonical_name) values ('futbolcu', 'İlhan Diğer');
      insert into doksana_content.answers (question_version_id, entity_id, display_name, rarity_tier,
        rarity_rationale, rarity_confidence, goal_side)
      select '20000000-0000-0000-0000-000000000001', id, canonical_name, 5, 'Sentetik', 'low', 'right'
      from doksana_content.entities where canonical_name = 'İlhan Diğer';
      insert into doksana_content.answer_spellings (question_version_id, answer_id, spelling, kind, approved)
      select question_version_id, id, 'Ilhan Mansiz', 'alias', true from doksana_content.answers
      where display_name = 'İlhan Diğer'; ${publish}`)).toThrow(/yazım çakışması/)
  })

  it.each([
    'update doksana_content.question_versions set status = \'draft\', published_at = null',
    'update doksana_content.answers set rarity_tier = 1',
    'delete from doksana_content.answer_spellings',
    'update doksana_content.evidence set review_note = \'Değişti\'',
    'delete from doksana_content.answer_evidence',
  ])('yayın sonrası değişikliği engeller: %s', (mutation) => {
    expect(() => db.sql(`begin; ${fixture} ${reviewed} ${publish} ${mutation};`)).toThrow(/Yayımlanmış/)
  })

  it('anonim rolün cevapları okumasını ve normalizer fonksiyonunu çalıştırmasını engeller', () => {
    db.sql('create role doksana_test_anon;')
    expect(() => db.sql('set role doksana_test_anon; select * from doksana_content.answers;')).toThrow(/permission denied/)
    expect(() => db.sql("set role doksana_test_anon; select doksana_content.normalize_answer('test');")).toThrow(/permission denied/)
    // Şema ve tablo erişimi yanlışlıkla açılsa bile politika bulunmayan RLS okumayı kapatır.
    expect(db.sql(`begin; ${fixture}
      grant usage on schema doksana_content to doksana_test_anon;
      grant select on doksana_content.answers to doksana_test_anon;
      set local role doksana_test_anon; select count(*) from doksana_content.answers; rollback;`)).toBe('0')
  })

  it('belirsiz kısa yazımı editör kararıyla saklar; iki cevaptan birini sessizce kabul etmez', () => {
    expect(db.sql(`begin; ${fixture} ${reviewed}
      insert into doksana_content.entities (id, kind, canonical_name)
      values ('10000000-0000-0000-0000-000000000002', 'futbolcu', 'İlhan Diğer');
      insert into doksana_content.answers (id, question_version_id, entity_id, display_name, rarity_tier,
        rarity_rationale, rarity_confidence, goal_side)
      values ('30000000-0000-0000-0000-000000000002', '20000000-0000-0000-0000-000000000001',
        '10000000-0000-0000-0000-000000000002', 'İlhan Diğer', 5, 'Sentetik', 'low', 'right');
      insert into doksana_content.answer_spellings (question_version_id, answer_id, spelling, kind, approved)
      select question_version_id, id, display_name, 'canonical', true from doksana_content.answers
        where display_name = 'İlhan Diğer';
      insert into doksana_content.answer_evidence (question_version_id, answer_id, evidence_id)
      select question_version_id, id, '40000000-0000-0000-0000-000000000001' from doksana_content.answers
        where display_name = 'İlhan Diğer';
      insert into doksana_content.answer_spellings (question_version_id, answer_id, spelling, kind, ambiguous)
      select question_version_id, id, 'İlhan', 'alias', true from doksana_content.answers;
      ${publish}
      select count(*) from doksana_content.answer_spellings where normalized_key = 'ilhan' and approved;
      rollback;`)).toBe('0')
  })

  it('yayın eşzamanlı cevap değişikliğini bekler ve son geçerli içerikle denetlenir', async () => {
    db.sql(`truncate doksana_content.questions, doksana_content.entities cascade; ${fixture} ${reviewed}`)
    const writer = db.sqlAsync('begin; update doksana_content.answers set rarity_tier = 4; select pg_sleep(1.5); commit;', 'doksana_writer')
    await waitForWriter()
    const publishing = expect(db.sqlAsync(publish, 'doksana_publisher')).rejects.toThrow(/100 puanlık/)
    await writer
    await publishing
  })

  it('yayından sonra kilide gelen cevap değişikliğini reddeder', async () => {
    db.sql(`truncate doksana_content.questions, doksana_content.entities cascade; ${fixture} ${reviewed}`)
    const writer = db.sqlAsync(`begin; ${publish} select pg_sleep(1.5); commit;`, 'doksana_writer')
    await waitForWriter()
    const changing = expect(db.sqlAsync("update doksana_content.answers set goal_side = 'right';", 'doksana_editor')).rejects.toThrow(/Yayımlanmış/)
    await writer
    await changing
  })
})
