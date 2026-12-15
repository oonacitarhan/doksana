import { readFileSync } from 'node:fs'
import { beforeAll, afterAll, beforeEach, it, expect } from 'vitest'
import { createDatabase } from '../../scripts/database'
let db: Awaited<ReturnType<typeof createDatabase>>
let owner: string
let yesterday: string
beforeAll(async () => {
  db = await createDatabase()
  for (const file of ['prototype', 'daily-content', 'daily-schedule']) db.sql(readFileSync(`tests/fixtures/${file}.sql`, 'utf8'))
  yesterday = db.sql("select ((clock_timestamp() at time zone 'Europe/Istanbul')::date - 1)::text;")
})
afterAll(() => db?.close())
beforeEach(() => {
  db.sql('truncate doksana_game.guests cascade;')
  owner = JSON.parse(db.sql("select public.doksana_link_account('a0000000-0000-4000-8000-000000000001', null, null);")).owner_hash
})
const open = (id = crypto.randomUUID(), day = yesterday, hash = owner) => JSON.parse(db.sql(`select public.doksana_open_practice('${hash}', '${day}', '${id}');`))
const list = (hash = owner) => JSON.parse(db.sql(`select public.doksana_archive('${hash}', null);`))
const preview = (before: string | null = null) => JSON.parse(db.sql(`select public.doksana_archive_preview(${before ? `'${before}'` : 'null'});`))
const get = (id: string, hash = owner) => JSON.parse(db.sql(`select public.doksana_get_round('${hash}', '${id}');`))
function finish(id: string, answers: string[]) {
  for (let n = 1; n <= 5; n++) db.sql(`select public.doksana_start_round('${owner}', '${id}', ${n});
    select public.doksana_answer('${owner}', '${id}', ${n}, gen_random_uuid(), '${answers[n-1]}');`)
  return get(id)
}
const allHundred = ['Arda Güler', 'Rüştü Reçber', 'İlhan Mansız', 'Arda Turan', 'Arda Güler']

it('yalnız hesaba bitmiş günleri açar; bugün/gelecek ve misafir girişini DB’de reddeder', () => {
  expect(list().days.map((d: {play_date:string}) => d.play_date)).toEqual([yesterday])
  const today = db.sql("select (clock_timestamp() at time zone 'Europe/Istanbul')::date::text;")
  expect(() => open(crypto.randomUUID(), today)).toThrow(/Arşiv/)
  expect(() => open(crypto.randomUUID(), '2099-01-01')).toThrow(/Arşiv/)
  expect(() => list('b'.repeat(64))).toThrow(/Hesap/)
  expect(() => open(crypto.randomUUID(), yesterday, 'b'.repeat(64))).toThrow(/Hesap/)
})
it('aynı açma isteği tek antrenmandır; yeni istek ayrı tur, yenileme aynı 30 saniyedir', async () => {
  const request = crypto.randomUUID()
  const replies = await Promise.all([0,1].map(n => db.sqlAsync(`select public.doksana_open_practice('${owner}','${yesterday}','${request}');`, `practice_${n}`)))
  const round = JSON.parse(replies[0]); expect(JSON.parse(replies[1]).id).toBe(round.id)
  expect(round.mode).toBe('practice'); expect(round.closes_at).toBeNull(); expect(round.play_date).toBe(yesterday)
  expect(round.questions.every((q: {prompt:unknown}) => q.prompt === null)).toBe(true)
  const started = JSON.parse(db.sql(`select public.doksana_start_round('${owner}','${round.id}',1);`))
  expect(Date.parse(started.questions[0].deadline)-Date.parse(started.questions[0].started_at)).toBe(30000)
  expect(open(request).questions[0].deadline).toBe(started.questions[0].deadline)
  expect(open().id).not.toBe(round.id)
  expect(()=>db.sql(`insert into doksana_game.official_results values('${round.id}',0,clock_timestamp());`)).toThrow(/Sonuç türü/)
  const other = JSON.parse(db.sql("select public.doksana_link_account('a0000000-0000-4000-8000-000000000002',null,null);")).owner_hash
  expect(()=>get(round.id,other)).toThrow(/Tur bulunamadı/)
  expect(() => get(round.id, 'b'.repeat(64))).toThrow(/Tur bulunamadı/)
})
it('tarihsel beşliyi yeniden oynar; son/en iyi özet ayrı, resmî sonuç değişmez', () => {
  const official = JSON.parse(db.sql(`select public.doksana_open_round('${owner}');`))
  const original = finish(official.id, allHundred)
  const practice = open(); expect(finish(practice.id, allHundred).total_points).toBe(500)
  const lower = open(); expect(finish(lower.id, ['Rüştü Reçber', ...allHundred.slice(1)]).total_points).toBe(420)
  const day = list().days[0]
  expect(day.best_practice.total_points).toBe(500); expect(day.last_practice.total_points).toBe(420)
  expect(get(official.id)).toMatchObject({total_points:original.total_points,completed_at:original.completed_at})
  expect(db.sql('select count(*) from doksana_game.official_results;')).toBe('1')
  expect(db.sql('select count(*) from doksana_game.practice_results;')).toBe('2')
  get(practice.id); expect(list().days[0].last_practice.total_points).toBe(420)
  db.sql("delete from doksana_game.rounds where mode='practice';")
  expect(list().days[0]).toMatchObject({best_practice:{total_points:500},last_practice:{total_points:420}})
})
it('süresi dolmuş soruya gol yazmaz; sonraki soru oyuncuyu bekler', () => {
  const round = open()
  db.sql(`select public.doksana_start_round('${owner}','${round.id}',1);
    update doksana_game.round_questions set started_at=statement_timestamp()-interval '31 seconds',deadline=statement_timestamp()-interval '1 second' where round_id='${round.id}' and position=1;`)
  const expired = JSON.parse(db.sql(`select public.doksana_answer('${owner}','${round.id}',1,gen_random_uuid(),'Arda Güler');`))
  expect(expired.outcome).toBe('expired'); expect(expired.state.questions[1].status).toBe('ready')
  expect(list().days[0].active_round_id).toBe(round.id)
})
it('anon/authenticated RPC veya özel sonuç tablolarını açamaz', () => {
  for (const role of ['anon','authenticated']) {
    expect(() => db.sql(`set role ${role}; select public.doksana_archive('${owner}',null);`)).toThrow(/permission denied/)
    expect(() => db.sql(`set role ${role}; select public.doksana_archive_preview(null);`)).toThrow(/permission denied/)
  }
  expect(() => db.sql('set role service_role; select * from doksana_game.practice_results;')).toThrow(/permission denied/)
})
it('arşiv önizlemesi biten günleri konularıyla döndürür; kişisel alan içermez ve 20 günlük sayfalar', () => {
  const result = preview()
  expect(result.days).toHaveLength(1)
  expect(result.days[0]).toEqual({ play_date: yesterday, is_demo: true, topics: ['Sentetik deneme'] })
  expect(list().days[0].topics).toEqual(['Sentetik deneme'])
  const pages = JSON.parse(db.sql(`begin;
    insert into doksana_game.daily_publications(play_date,scoring_version,is_demo)
      select '${yesterday}'::date-n,'preview-pagination-test',true from generate_series(1,22)n;
    insert into doksana_game.daily_questions(publication_id,position,question_version_id)
      select p.id,q.position,q.question_version_id from doksana_game.daily_publications p cross join
        (select position,question_version_id from doksana_game.daily_questions where publication_id=(select id from doksana_game.daily_publications where play_date='${yesterday}'))q
        where p.scoring_version='preview-pagination-test';
    update doksana_game.daily_publications set status='published' where scoring_version='preview-pagination-test';
    with first_page as materialized(select public.doksana_archive_preview(null) as page)
      select jsonb_build_object('first',page,'second',public.doksana_archive_preview((page->>'next_before')::date),
        'future',public.doksana_archive_preview('2099-01-01')) from first_page;
    rollback;`))
  expect(pages.first.days).toHaveLength(20)
  expect(pages.second.days).toHaveLength(3); expect(pages.second.next_before).toBeNull()
  expect(pages.future.days[0].play_date).toBe(yesterday)
})
it('biten gündeki yarım resmî turu 0 ile kapatır; antrenman golü bu özete karışmaz', () => {
  db.sql(`insert into doksana_game.rounds(guest_id,publication_id,closes_at)
    select g.id,p.id,p.closes_at from doksana_game.guests g cross join doksana_game.daily_publications p where g.session_hash='${owner}' and p.play_date='${yesterday}';
    insert into doksana_game.round_questions(round_id,position,question_version_id)
    select r.id,q.position,q.question_version_id from doksana_game.rounds r join doksana_game.daily_questions q on q.publication_id=r.publication_id;`)
  expect(list().days[0].official_result.total_points).toBe(0)
  finish(open().id, allHundred)
  expect(list().days[0]).toMatchObject({official_result:{total_points:0},best_practice:{total_points:500}})
})
it('yayın tarihlerini 20 günlük sayfalara böler; gelecek tarihli imleç gelecek gün açmaz', () => {
  // Ek yayınlar yalnız bu testin işleminde yaşar; test sırası sonucu değiştirmez.
  const pages=JSON.parse(db.sql(`begin;
    insert into doksana_game.daily_publications(play_date,scoring_version,is_demo)
      select '${yesterday}'::date-n,'archive-pagination-test',true from generate_series(1,22)n;
    insert into doksana_game.daily_questions(publication_id,position,question_version_id)
      select p.id,q.position,q.question_version_id from doksana_game.daily_publications p cross join
        (select position,question_version_id from doksana_game.daily_questions where publication_id=(select id from doksana_game.daily_publications where play_date='${yesterday}'))q
        where p.scoring_version='archive-pagination-test';
    update doksana_game.daily_publications set status='published' where scoring_version='archive-pagination-test';
    with first_page as materialized(select public.doksana_archive('${owner}',null) as page)
      select jsonb_build_object('first',page,'second',public.doksana_archive('${owner}',(page->>'next_before')::date),
        'future',public.doksana_archive('${owner}','2099-01-01')) from first_page;
    rollback;`))
  expect(pages.first.days).toHaveLength(20)
  expect(pages.second.days).toHaveLength(3); expect(pages.second.next_before).toBeNull()
  expect(new Set([...pages.first.days,...pages.second.days].map(d=>d.play_date)).size).toBe(23)
  expect(pages.future.days[0].play_date).toBe(yesterday)
})
