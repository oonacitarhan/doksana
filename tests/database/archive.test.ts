import { readFileSync } from 'node:fs'
import { beforeAll, afterAll, beforeEach, it, expect } from 'vitest'
import { createDatabase } from '../../scripts/database'
import { parseArchive } from '../../shared/archive'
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
  for (const role of ['anon','authenticated']) expect(() => db.sql(`set role ${role}; select public.doksana_archive('${owner}',null);`)).toThrow(/permission denied/)
  expect(() => db.sql('set role service_role; select * from doksana_game.practice_results;')).toThrow(/permission denied/)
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
it('20 günlük dolu arşivde yarım resmî, süresi dolmuş ve çoklu antrenman turlarını doğru kesinleştirir', () => {
  const result = JSON.parse(db.sql(`begin;
    insert into doksana_game.daily_publications(play_date,scoring_version,is_demo)
      select '${yesterday}'::date-n,'archive-set-based-test',true from generate_series(1,21)n;
    insert into doksana_game.daily_questions(publication_id,position,question_version_id)
      select p.id,q.position,q.question_version_id from doksana_game.daily_publications p cross join
        (select position,question_version_id from doksana_game.daily_questions where publication_id=(select id from doksana_game.daily_publications where play_date='${yesterday}'))q
        where p.scoring_version='archive-set-based-test';
    update doksana_game.daily_publications set status='published' where scoring_version='archive-set-based-test';

    -- Gün 0..4: tamamlanmış resmî turlar
    with g as (select id from doksana_game.guests where session_hash='${owner}'),
    ins as (
      insert into doksana_game.rounds(guest_id,publication_id,closes_at)
      select g.id,p.id,p.closes_at from g cross join doksana_game.daily_publications p
      where p.play_date between '${yesterday}'::date-4 and '${yesterday}'::date
      returning id,publication_id,closes_at
    ),
    qs as (
      insert into doksana_game.round_questions(round_id,position,question_version_id,status,accepted_answer_id,points,finalized_at)
      select ins.id,dq.position,dq.question_version_id,'goal',ans.id,ans.points,ins.closes_at - interval '1 hour'
      from ins join doksana_game.daily_questions dq on dq.publication_id=ins.publication_id
      cross join lateral (select id,points from doksana_content.answers a where a.question_version_id=dq.question_version_id order by points desc,id limit 1) ans
      returning round_id,points
    )
    insert into doksana_game.official_results(round_id,total_points,completed_at)
    select ins.id,(select sum(points) from qs where qs.round_id=ins.id),ins.closes_at - interval '1 hour' from ins;

    -- Gün 5..9: bitmemiş resmî turlar (reconcile edilmeli; ilk soru 100 puan, kalanlar 0 ile kapanır)
    with g as (select id from doksana_game.guests where session_hash='${owner}'),
    ins as (
      insert into doksana_game.rounds(guest_id,publication_id,closes_at)
      select g.id,p.id,p.closes_at from g cross join doksana_game.daily_publications p
      where p.play_date between '${yesterday}'::date-9 and '${yesterday}'::date-5
      returning id,publication_id,closes_at
    )
    insert into doksana_game.round_questions(round_id,position,question_version_id,status,accepted_answer_id,points,finalized_at)
    select ins.id,dq.position,dq.question_version_id,
      case when dq.position=1 then 'goal' else 'ready' end,
      case when dq.position=1 then ans.id end,
      case when dq.position=1 then ans.points else 0 end,
      case when dq.position=1 then ins.closes_at - interval '2 hours' end
    from ins join doksana_game.daily_questions dq on dq.publication_id=ins.publication_id
    cross join lateral (select id,points from doksana_content.answers a where a.question_version_id=dq.question_version_id order by points desc,id limit 1) ans;

    -- Gün 10: 5. sorusu aktif ve süresi dolmuş antrenman (reconcile ile tamamlanıp active_round_id null olmalı)
    with g as (select id from doksana_game.guests where session_hash='${owner}'),
    ins as (
      insert into doksana_game.rounds(guest_id,mode,publication_id,closes_at,open_request_id)
      select g.id,'practice',p.id,null,gen_random_uuid() from g cross join doksana_game.daily_publications p
      where p.play_date='${yesterday}'::date-10
      returning id,publication_id
    )
    insert into doksana_game.round_questions(round_id,position,question_version_id,status,started_at,deadline,accepted_answer_id,points,finalized_at)
    select ins.id,dq.position,dq.question_version_id,
      case when dq.position<5 then 'goal' else 'active' end,
      case when dq.position=5 then statement_timestamp()-interval '40 seconds' end,
      case when dq.position=5 then statement_timestamp()-interval '10 seconds' end,
      case when dq.position<5 then ans.id end,
      case when dq.position<5 then ans.points else 0 end,
      case when dq.position<5 then statement_timestamp()-interval '1 minute' end
    from ins join doksana_game.daily_questions dq on dq.publication_id=ins.publication_id
    cross join lateral (select id,points from doksana_content.answers a where a.question_version_id=dq.question_version_id order by points desc,id limit 1) ans;

    -- Gün 11: 1. sorusu aktif ve süresi dolmuş, kalanları ready antrenman (reconcile 1. soruyu expired yapar, tur aktif kalır)
    with g as (select id from doksana_game.guests where session_hash='${owner}'),
    ins as (
      insert into doksana_game.rounds(guest_id,mode,publication_id,closes_at,open_request_id)
      select g.id,'practice',p.id,null,gen_random_uuid() from g cross join doksana_game.daily_publications p
      where p.play_date='${yesterday}'::date-11
      returning id,publication_id
    )
    insert into doksana_game.round_questions(round_id,position,question_version_id,status,started_at,deadline)
    select ins.id,dq.position,dq.question_version_id,
      case when dq.position=1 then 'active' else 'ready' end,
      case when dq.position=1 then statement_timestamp()-interval '40 seconds' end,
      case when dq.position=1 then statement_timestamp()-interval '10 seconds' end
    from ins join doksana_game.daily_questions dq on dq.publication_id=ins.publication_id;

    -- Gün 12: açık sorusu kalmamış ama practice_results satırı henüz yazılmamış antrenman
    with g as (select id from doksana_game.guests where session_hash='${owner}'),
    ins as (
      insert into doksana_game.rounds(guest_id,mode,publication_id,closes_at,open_request_id)
      select g.id,'practice',p.id,null,gen_random_uuid() from g cross join doksana_game.daily_publications p
      where p.play_date='${yesterday}'::date-12
      returning id,publication_id
    )
    insert into doksana_game.round_questions(round_id,position,question_version_id,status,accepted_answer_id,points,finalized_at)
    select ins.id,dq.position,dq.question_version_id,'goal',ans.id,ans.points,statement_timestamp()-interval '1 minute'
    from ins join doksana_game.daily_questions dq on dq.publication_id=ins.publication_id
    cross join lateral (select id,points from doksana_content.answers a where a.question_version_id=dq.question_version_id order by points desc,id limit 1) ans;

    -- Gün 13: aynı günde iki bitmemiş antrenman; yenisi reconcile ile tamamlanınca eskiye düşmeden active_round_id null olmalı
    with g as (select id from doksana_game.guests where session_hash='${owner}'),
    older as (
      insert into doksana_game.rounds(guest_id,mode,publication_id,closes_at,open_request_id,created_at)
      select g.id,'practice',p.id,null,gen_random_uuid(),statement_timestamp()-interval '2 hours' from g cross join doksana_game.daily_publications p
      where p.play_date='${yesterday}'::date-13
      returning id,publication_id
    ),
    older_q as (
      insert into doksana_game.round_questions(round_id,position,question_version_id)
      select older.id,dq.position,dq.question_version_id from older join doksana_game.daily_questions dq on dq.publication_id=older.publication_id
      returning round_id
    ),
    newer as (
      insert into doksana_game.rounds(guest_id,mode,publication_id,closes_at,open_request_id,created_at)
      select g.id,'practice',p.id,null,gen_random_uuid(),statement_timestamp()-interval '1 hour' from g cross join doksana_game.daily_publications p
      where p.play_date='${yesterday}'::date-13
      returning id,publication_id
    )
    insert into doksana_game.round_questions(round_id,position,question_version_id,status,started_at,deadline,accepted_answer_id,points,finalized_at)
    select newer.id,dq.position,dq.question_version_id,
      case when dq.position<5 then 'goal' else 'active' end,
      case when dq.position=5 then statement_timestamp()-interval '40 seconds' end,
      case when dq.position=5 then statement_timestamp()-interval '10 seconds' end,
      case when dq.position<5 then ans.id end,
      case when dq.position<5 then ans.points else 0 end,
      case when dq.position<5 then statement_timestamp()-interval '5 minutes' end
    from newer join doksana_game.daily_questions dq on dq.publication_id=newer.publication_id
    cross join lateral (select id,points from doksana_content.answers a where a.question_version_id=dq.question_version_id order by points desc,id limit 1) ans;

    -- Gün 14: aynı günde iki bitmemiş antrenman; yenisi hâlâ açık, active_round_id yenisi olmalı
    with g as (select id from doksana_game.guests where session_hash='${owner}'),
    older as (
      insert into doksana_game.rounds(guest_id,mode,publication_id,closes_at,open_request_id,created_at)
      select g.id,'practice',p.id,null,gen_random_uuid(),statement_timestamp()-interval '2 hours' from g cross join doksana_game.daily_publications p
      where p.play_date='${yesterday}'::date-14
      returning id,publication_id
    ),
    older_q as (
      insert into doksana_game.round_questions(round_id,position,question_version_id)
      select older.id,dq.position,dq.question_version_id from older join doksana_game.daily_questions dq on dq.publication_id=older.publication_id
      returning round_id
    ),
    newer as (
      insert into doksana_game.rounds(guest_id,mode,publication_id,closes_at,open_request_id,created_at)
      select g.id,'practice',p.id,null,gen_random_uuid(),statement_timestamp()-interval '1 hour' from g cross join doksana_game.daily_publications p
      where p.play_date='${yesterday}'::date-14
      returning id,publication_id
    )
    insert into doksana_game.round_questions(round_id,position,question_version_id)
    select newer.id,dq.position,dq.question_version_id from newer join doksana_game.daily_questions dq on dq.publication_id=newer.publication_id;

    create temp table _archive_check(page jsonb, empty jsonb) on commit drop;
    insert into _archive_check values (public.doksana_archive('${owner}',null), public.doksana_archive('${owner}','2000-01-01'));
    select jsonb_build_object(
      'page', (select page from _archive_check),
      'empty', (select empty from _archive_check),
      'day11_round', (select r.id from doksana_game.rounds r join doksana_game.daily_publications p on p.id=r.publication_id where p.play_date='${yesterday}'::date-11 and r.mode='practice'),
      'day11_q1_status', (select q.status from doksana_game.round_questions q join doksana_game.rounds r on r.id=q.round_id join doksana_game.daily_publications p on p.id=r.publication_id where p.play_date='${yesterday}'::date-11 and r.mode='practice' and q.position=1),
      'day14_newer', (select r.id from doksana_game.rounds r join doksana_game.daily_publications p on p.id=r.publication_id where p.play_date='${yesterday}'::date-14 and r.mode='practice' order by r.created_at desc, r.id desc limit 1),
      'completed_official_revs', (select jsonb_agg(r.revision) from doksana_game.rounds r join doksana_game.daily_publications p on p.id=r.publication_id where p.play_date between '${yesterday}'::date-4 and '${yesterday}'::date and r.mode='official')
    );
    rollback;`))

  const page = parseArchive(result.page)
  const empty = parseArchive(result.empty)
  expect(page.days).toHaveLength(20)
  expect(page.next_before).toBe(page.days[19].play_date)
  expect(empty.days).toEqual([])
  expect(empty.next_before).toBeNull()

  // Gün 0..4: tamamlanmış resmî turlar değişmeden dönmeli
  for (let i = 0; i <= 4; i++) expect(page.days[i].official_result?.total_points).toBe(500)
  expect(result.completed_official_revs).toEqual([0, 0, 0, 0, 0])

  // Gün 5..9: yarım resmî turlar 100 puanla kapanmış olmalı
  for (let i = 5; i <= 9; i++) expect(page.days[i].official_result?.total_points).toBe(100)

  // Gün 10: süresi dolan son soruyla kapanan antrenman
  expect(page.days[10].active_round_id).toBeNull()
  expect(page.days[10].best_practice?.total_points).toBe(400)
  expect(page.days[10].last_practice?.total_points).toBe(400)

  // Gün 11: 1. sorusu expired olmuş ama tur devam ediyor
  expect(result.day11_q1_status).toBe('expired')
  expect(page.days[11].active_round_id).toBe(result.day11_round)
  expect(page.days[11].last_practice).toBeNull()

  // Gün 12: açık sorusu kalmamış antrenman özetlenmiş ve active_round_id null
  expect(page.days[12].active_round_id).toBeNull()
  expect(page.days[12].best_practice?.total_points).toBe(500)
  expect(page.days[12].last_practice?.total_points).toBe(500)

  // Gün 13: iki bitmemiş antrenmandan yenisi tamamlandı; eskiye düşmeden null döner
  expect(page.days[13].active_round_id).toBeNull()
  expect(page.days[13].best_practice?.total_points).toBe(400)
  expect(page.days[13].last_practice?.total_points).toBe(400)

  // Gün 14: iki bitmemiş antrenmandan yenisi aktif kalır
  expect(page.days[14].active_round_id).toBe(result.day14_newer)
})
it('20 günlük dolu arşiv çağrısında doksana_game.snapshot hiç çağrılmaz', () => {
  db.sql("alter system set track_functions = 'all'; select pg_reload_conf();")
  // 20 günlük dolu veri hazırla ve commit et, ardından sayaçları sıfırla
  db.sql(`
    insert into doksana_game.daily_publications(play_date,scoring_version,is_demo)
      select '${yesterday}'::date-n,'archive-stat-test',true from generate_series(1,20)n
      on conflict (play_date) do nothing;
    insert into doksana_game.daily_questions(publication_id,position,question_version_id)
      select p.id,q.position,q.question_version_id from doksana_game.daily_publications p cross join
        (select position,question_version_id from doksana_game.daily_questions where publication_id=(select id from doksana_game.daily_publications where play_date='${yesterday}'))q
        where p.scoring_version='archive-stat-test'
      on conflict do nothing;
    update doksana_game.daily_publications set status='published' where scoring_version='archive-stat-test' and status='draft';

    with g as (select id from doksana_game.guests where session_hash='${owner}'),
    ins as (
      insert into doksana_game.rounds(guest_id,publication_id,closes_at)
      select g.id,p.id,p.closes_at from g cross join doksana_game.daily_publications p
      where p.play_date between '${yesterday}'::date-19 and '${yesterday}'::date
      returning id,publication_id,closes_at
    ),
    qs as (
      insert into doksana_game.round_questions(round_id,position,question_version_id,status,accepted_answer_id,points,finalized_at)
      select ins.id,dq.position,dq.question_version_id,'goal',ans.id,ans.points,ins.closes_at - interval '1 hour'
      from ins join doksana_game.daily_questions dq on dq.publication_id=ins.publication_id
      cross join lateral (select id,points from doksana_content.answers a where a.question_version_id=dq.question_version_id order by points desc,id limit 1) ans
      returning round_id,points
    )
    insert into doksana_game.official_results(round_id,total_points,completed_at)
    select ins.id,(select sum(points) from qs where qs.round_id=ins.id),ins.closes_at - interval '1 hour' from ins;

    with g as (select id from doksana_game.guests where session_hash='${owner}'),
    ins as (
      insert into doksana_game.rounds(guest_id,mode,publication_id,closes_at,open_request_id)
      select g.id,'practice',p.id,null,gen_random_uuid() from g cross join doksana_game.daily_publications p
      where p.play_date between '${yesterday}'::date-19 and '${yesterday}'::date
      returning id,publication_id
    )
    insert into doksana_game.round_questions(round_id,position,question_version_id)
    select ins.id,dq.position,dq.question_version_id from ins join doksana_game.daily_questions dq on dq.publication_id=ins.publication_id;
  `)
  try {
    db.sql('select pg_stat_reset();')
    const page = parseArchive(list())
    expect(page.days).toHaveLength(20)
    const stats = JSON.parse(db.sql(`
      select pg_stat_force_next_flush();
      select jsonb_build_object(
        'archive_calls', coalesce((select calls from pg_stat_user_functions where schemaname='public' and funcname='doksana_archive'), 0),
        'snapshot_calls', coalesce((select calls from pg_stat_user_functions where schemaname='doksana_game' and funcname='snapshot'), 0)
      );
    `).split('\n').at(-1)!)
    expect(stats.archive_calls).toBeGreaterThanOrEqual(1)
    expect(stats.snapshot_calls).toBe(0)
  } finally {
    db.sql(`
      delete from doksana_game.rounds where publication_id in (select id from doksana_game.daily_publications where scoring_version='archive-stat-test');
      alter table doksana_game.daily_publications disable trigger guard_daily_publication;
      delete from doksana_game.daily_publications where scoring_version='archive-stat-test';
      alter table doksana_game.daily_publications enable trigger guard_daily_publication;
      alter system reset track_functions;
      select pg_reload_conf();
    `)
  }
})

