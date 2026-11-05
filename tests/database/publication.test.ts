import { readFileSync } from 'node:fs'
import { beforeAll, afterAll, beforeEach, describe, expect, it } from 'vitest'
import { createDatabase } from '../../scripts/database'
import { setTimeout } from 'node:timers/promises'

let db: Awaited<ReturnType<typeof createDatabase>>
const publication = '93000000-0000-4000-8000-000000000001'
beforeAll(async () => {
  db = await createDatabase()
  db.sql(readFileSync('tests/fixtures/prototype.sql', 'utf8'))
  db.sql(readFileSync('tests/fixtures/daily-content.sql', 'utf8'))
})
afterAll(() => db?.close())
beforeEach(() => db.sql('truncate doksana_game.daily_publications cascade;'))

function draft() {
  db.sql(`insert into doksana_game.daily_publications(id, play_date, scoring_version)
    values ('${publication}', '2026-11-06', 'v1');`)
}
function five() {
  draft()
  db.sql(`insert into doksana_game.daily_questions
    select '${publication}', n, ('90000000-0000-4000-8000-00000000000' || n)::uuid from generate_series(1, 5) n;`)
}

describe('Günlük beşlinin yayın kapısı', () => {
  it('eksik beşli ve yinelenen soru sürümüyle yayınlamaz', () => {
    draft()
    db.sql(`insert into doksana_game.daily_questions values
      ('${publication}', 1, '90000000-0000-4000-8000-000000000001');`)
    expect(() => db.sql(`update doksana_game.daily_publications set status = 'published' where id = '${publication}';`)).toThrow(/beş/)
    expect(() => db.sql(`insert into doksana_game.daily_questions values
      ('${publication}', 2, '90000000-0000-4000-8000-000000000001');`)).toThrow(/unique/)
  })

  it('aynı İstanbul gününe ikinci yayın açmaz; UTC kapanışı açık bölgeden türetir', () => {
    draft()
    expect(db.sql(`select opens_at, closes_at from doksana_game.daily_publications;`))
      .toBe('2026-11-05 21:00:00+00|2026-11-06 21:00:00+00')
    expect(() => db.sql(`insert into doksana_game.daily_publications(play_date, scoring_version)
      values ('2026-11-06', 'v2');`)).toThrow(/unique/)
  })

  it('anonim ve backend rolü özel yayın tablolarını okuyamaz', () => {
    for (const role of ['anon', 'authenticated', 'service_role']) {
      expect(() => db.sql(`set role ${role}; select * from doksana_game.daily_publications;`)).toThrow(/permission denied/)
    }
  })

  it('tam beşliyi yayımlar; soru dizisi, sürüm ve gün sonradan değişmez', () => {
    five()
    db.sql(`update doksana_game.daily_publications set status = 'published' where id = '${publication}';`)
    expect(db.sql('select status, published_at is not null from doksana_game.daily_publications;')).toBe('published|t')
    for (const change of [
      "update doksana_game.daily_publications set scoring_version = 'v2'",
      "update doksana_game.daily_publications set play_date = play_date + 1",
      'delete from doksana_game.daily_publications',
      'delete from doksana_game.daily_questions where position = 1',
      'update doksana_game.daily_questions set position = 1 where position = 2',
    ]) expect(() => db.sql(change)).toThrow(/değiştirilemez/)
  })

  it('taslak soru sürümünü günlük yayına alamaz', () => {
    five()
    db.sql(`insert into doksana_content.question_versions(id, question_key, revision, prompt, scope_note)
      values ('90000000-0000-4000-8000-000000000099', 'DEMO-01', 2, 'Taslak', 'Yayımlanmamış');
      update doksana_game.daily_questions set question_version_id = '90000000-0000-4000-8000-000000000099' where position = 5;`)
    expect(() => db.sql(`update doksana_game.daily_publications set status = 'published';`)).toThrow(/sürümleri/)
  })

  it('yayın kilidinde bekleyen düzenleme yayımlanan beşliyi eksiltemez', async () => {
    five()
    const publishing = db.sqlAsync(`begin; update doksana_game.daily_publications set status = 'published';
      select pg_sleep(1); commit;`, 'daily_publication_lock')
    for (let attempt = 0; attempt < 40; attempt++) {
      if (db.sql("select count(*) from pg_stat_activity where application_name = 'daily_publication_lock' and wait_event = 'PgSleep';") === '1') break
      await setTimeout(25)
    }
    const editing = db.sqlAsync('delete from doksana_game.daily_questions where position = 5;', 'daily_question_edit')
    const rejected = expect(editing).rejects.toThrow(/değiştirilemez/)
    await publishing
    await rejected
    expect(db.sql('select count(*) from doksana_game.daily_questions;')).toBe('5')
  })

  it('önce başlayan düzenlemeyi bekleyen yayın eksilen beşliyi yayımlayamaz', async () => {
    five()
    const editing = db.sqlAsync(`begin; delete from doksana_game.daily_questions where position = 5;
      select pg_sleep(1); commit;`, 'daily_edit_lock')
    for (let attempt = 0; attempt < 40; attempt++) {
      if (db.sql("select count(*) from pg_stat_activity where application_name = 'daily_edit_lock' and wait_event = 'PgSleep';") === '1') break
      await setTimeout(25)
    }
    const publishing = db.sqlAsync("update doksana_game.daily_publications set status = 'published';", 'daily_publish_wait')
    const rejected = expect(publishing).rejects.toThrow(/beş/)
    await editing
    await rejected
    expect(db.sql('select status from doksana_game.daily_publications;')).toBe('draft')
  })
})
