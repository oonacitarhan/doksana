import { readFileSync } from 'node:fs'
import { afterAll, beforeAll, beforeEach, expect, it } from 'vitest'
import { createDatabase } from '../../scripts/database'

let db: Awaited<ReturnType<typeof createDatabase>>, today: string, previous: string, owner: string
const admin = 'da000000-0000-4000-8000-000000000001'
beforeAll(async () => {
  db = await createDatabase()
  for (const name of ['prototype', 'daily-content', 'leaderboard']) db.sql(readFileSync(`tests/fixtures/${name}.sql`, 'utf8'))
  today = db.sql("select (clock_timestamp() at time zone 'Europe/Istanbul')::date::text;")
  previous = db.sql("select ((clock_timestamp() at time zone 'Europe/Istanbul')::date-2)::text;")
  db.sql(`insert into doksana_game.daily_publications(play_date,scoring_version,is_demo) values('${today}','dashboard-test',false);
    insert into doksana_game.daily_questions(publication_id,position,question_version_id)
    select p.id,n,('90000000-0000-4000-8000-00000000000'||n)::uuid
    from doksana_game.daily_publications p cross join generate_series(1,5)n where p.play_date='${today}';
    update doksana_game.daily_publications set status='published' where play_date='${today}';`)
})
afterAll(() => db?.close())
beforeEach(() => {
  db.sql('truncate doksana_game.guests cascade;')
  owner = JSON.parse(db.sql(`select public.doksana_link_account('${admin}',null,null);`)).owner_hash
  db.sql(`select doksana_admin.set_member('${admin}',true,'Dashboard testi');`)
})
const report = (day: string | null = null) => JSON.parse(db.sql(`select public.doksana_admin_dashboard('${owner}',${day ? `'${day}'` : 'null'});`))
function player(score: number, account = false, day = today, mode = 'official', finalize = true) {
  return db.sql(`select doksana_test.scored_player(null,${score},'${day}',${account},'${mode}',${finalize});`)
}

it('yalnız yönetici okuyabilir; boş gün sıfır ve null ortalamalar döndürür', () => {
  const regular = JSON.parse(db.sql(`select public.doksana_link_account(gen_random_uuid(),null,null);`)).owner_hash
  expect(() => db.sql(`select public.doksana_admin_dashboard('${regular}',null);`)).toThrow(/Yönetici/)
  for (const role of ['anon', 'authenticated']) {
    expect(() => db.sql(`set role ${role};select public.doksana_admin_dashboard('${owner}',null);`)).toThrow(/permission denied/)
  }
  const data = report()
  expect(data.play_date).toBe(today)
  expect(data.totals).toMatchObject({ registered_users: 2, guest_players: 0, games_started: 0 })
  expect(data.daily).toMatchObject({ registered_players: 0, guest_players: 0, new_registrations: 2, opened: 0, started: 0, completed: 0, in_progress: 0 })
  expect(data.scores).toEqual({ total: 0, average: null, minimum: null, maximum: null })
  expect(data.questions).toHaveLength(5)
  expect(data.questions.every((q: { started: number; average: null }) => q.started === 0 && q.average === null)).toBe(true)
  expect(JSON.stringify(data)).not.toMatch(/session_hash|user_id|player_id|token|normalized_key/)
  expect(() => report('2999-01-01')).toThrow(/Tarih/)
})

it('kayıtlı/misafir, yeni kayıt, gerçekten başlayan oyun ve tamamlanmış puanları ayırır', () => {
  player(500, true)
  player(100)
  const partial = player(20, true, today, 'official', false)
  player(0, false, today, 'official', false)
  const archiveOwner = JSON.parse(db.sql('select public.doksana_link_account(gen_random_uuid(),null,null);')).owner_hash
  const practice = JSON.parse(db.sql(`select public.doksana_open_practice('${archiveOwner}','${previous}',gen_random_uuid());`))
  db.sql(`select public.doksana_start_round('${archiveOwner}','${practice.id}',1);`)
  db.sql(`update doksana_auth.accounts set created_at='${today}'::timestamp at time zone 'Europe/Istanbul'-interval '1 second'
    where player_id=(select id from doksana_game.guests where session_hash='${partial}');`)
  const data = report()
  expect(data.totals).toEqual({ registered_users: 4, guest_players: 2, games_started: 4, official_started: 3, practice_started: 1 })
  expect(data.daily).toEqual({ registered_players: 3, guest_players: 2, new_registrations: 3, opened: 4, started: 3, completed: 2, in_progress: 1, practice_started: 1 })
  expect(data.scores).toEqual({ total: 600, average: 300, minimum: 100, maximum: 500 })
  expect(data.distribution.map((v: { count: number }) => v.count)).toEqual([0, 1, 0, 0, 0, 1])
  expect(data.questions[0]).toMatchObject({ position: 1, started: 3, goals: 3, finalized: 3, points: 220 })
  expect(data.questions[0].average).toBeCloseTo(220 / 3, 1)
  expect(data.questions[1]).toMatchObject({ started: 1, goals: 1, finalized: 2, points: 100, average: 50 })
})

it('eski günün bitmemiş turunu salt okunur hesaplar; hiç başlamayanı oynanmış saymaz', () => {
  const active = player(0, false, previous, 'official', false)
  player(0, false, previous, 'official', false)
  db.sql(`update doksana_game.round_questions q set status='active',started_at=p.opens_at,deadline=p.opens_at+interval '30 seconds'
    from doksana_game.rounds r join doksana_game.guests g on g.id=r.guest_id
    join doksana_game.daily_publications p on p.id=r.publication_id
    where q.round_id=r.id and q.position=1 and g.session_hash='${active}';`)
  const data = report(previous)
  expect(data.daily).toMatchObject({ guest_players: 2, opened: 2, started: 1, completed: 1, in_progress: 0 })
  expect(data.scores).toEqual({ total: 0, average: 0, minimum: 0, maximum: 0 })
  expect(data.distribution[0].count).toBe(1)
  expect(data.questions.every((q: { finalized: number; goals: number; average: number }) => q.finalized === 1 && q.goals === 0 && q.average === 0)).toBe(true)
  expect(db.sql("select count(*) from doksana_game.round_questions where status='active';")).toBe('1')
  expect(db.sql('select count(*) from doksana_game.official_results;')).toBe('0')
})

it('hesaba taşınan misafir turunu iki oyuncu saymaz; rol iptali veriyi kapatır', () => {
  const guest = player(100)
  const round = db.sql(`select r.id from doksana_game.rounds r join doksana_game.guests g on g.id=r.guest_id where g.session_hash='${guest}';`)
  db.sql(`select public.doksana_link_account(gen_random_uuid(),'${guest}','${round}');`)
  const data = report()
  expect(data.daily).toMatchObject({ registered_players: 1, guest_players: 0, completed: 1 })
  expect(data.totals).toMatchObject({ registered_users: 2, guest_players: 0, games_started: 1 })
  db.sql(`select doksana_admin.set_member('${admin}',false,'Dashboard rol iptali');`)
  expect(() => report()).toThrow(/Yönetici/)
})

it('İstanbul gününün kayıt sınırları yarı açıktır; sentetik oyunlar bütün oyun metriklerinden dışlanır', () => {
  const a = player(100, true), b = player(200, true), c = player(300, true)
  db.sql(`update doksana_auth.accounts a set created_at=case g.session_hash
      when '${a}' then '${today}'::timestamp at time zone 'Europe/Istanbul'
      when '${b}' then ('${today}'::date+1)::timestamp at time zone 'Europe/Istanbul'
      else '${today}'::timestamp at time zone 'Europe/Istanbul'-interval '1 millisecond' end
    from doksana_game.guests g where a.player_id=g.id and g.session_hash in('${a}','${b}','${c}');
    insert into doksana_game.daily_publications(play_date,scoring_version,is_demo)
      values('${today}'::date-7,'dashboard-demo',true);
    insert into doksana_game.daily_questions(publication_id,position,question_version_id)
      select p.id,n,('90000000-0000-4000-8000-00000000000'||n)::uuid
      from doksana_game.daily_publications p cross join generate_series(1,5)n where p.scoring_version='dashboard-demo';
    update doksana_game.daily_publications set status='published' where scoring_version='dashboard-demo';`)
  const demoDay = db.sql(`select ('${today}'::date-7)::text;`)
  player(500, false, demoDay)
  const data = report()
  expect(data.daily.new_registrations).toBe(2)
  expect(data.totals).toMatchObject({ guest_players: 0, games_started: 3 })
  expect(report(demoDay).questions).toEqual([])
  expect(report(demoDay).daily.opened).toBe(0)
})
