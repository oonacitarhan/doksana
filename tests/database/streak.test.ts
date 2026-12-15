import { readFileSync } from 'node:fs'
import { afterAll, beforeAll, beforeEach, describe, expect, it } from 'vitest'
import { createLocalGame } from '../../scripts/local-game'
import app from '../../worker/index'

let game: Awaited<ReturnType<typeof createLocalGame>>
let env: Parameters<typeof app.request>[2]
const origin = 'https://doksana.example'

function publishNonDemo(offsetDays: number) {
  return game.db.sql(`
    insert into doksana_game.daily_publications(play_date, scoring_version, is_demo)
    values ((clock_timestamp() at time zone 'Europe/Istanbul')::date + (${offsetDays}), 'streak-v1', false)
    on conflict (play_date) do update set is_demo = false, scoring_version = 'streak-v1'
    returning id;
  `)
}

function setupPublications(offsets: number[]) {
  for (const offset of offsets) {
    const pubId = publishNonDemo(offset)
    game.db.sql(`
      insert into doksana_game.daily_questions(publication_id, position, question_version_id)
      select '${pubId}'::uuid, n, ('90000000-0000-4000-8000-00000000000' || n)::uuid
      from generate_series(1, 5) n
      on conflict (publication_id, position) do nothing;
      update doksana_game.daily_publications set status = 'published' where id = '${pubId}'::uuid;
    `)
  }
}

function recordCompletedOfficial(ownerHash: string, offsetDays: number, points = 300) {
  game.db.sql(`
    with g as (
      insert into doksana_game.guests(session_hash) values ('${ownerHash}')
      on conflict (session_hash) do update set last_seen_at = doksana_game.guests.last_seen_at
      returning id
    ),
    p as (
      select id, opens_at, closes_at from doksana_game.daily_publications
      where play_date = (clock_timestamp() at time zone 'Europe/Istanbul')::date + (${offsetDays})
    ),
    r as (
      insert into doksana_game.rounds(guest_id, mode, publication_id, closes_at, revision)
      select g.id, 'official', p.id, p.closes_at, 5 from g, p
      returning id
    )
    insert into doksana_game.official_results(round_id, total_points, completed_at)
    select r.id, ${points}, (select opens_at + interval '1 hour' from p) from r;
  `)
}

function recordCompletedPractice(ownerHash: string, offsetDays: number, points = 400) {
  game.db.sql(`
    with g as (select id from doksana_game.guests where session_hash = '${ownerHash}'),
    p as (
      select id, opens_at from doksana_game.daily_publications
      where play_date = (clock_timestamp() at time zone 'Europe/Istanbul')::date + (${offsetDays})
    ),
    r as (
      insert into doksana_game.rounds(guest_id, mode, publication_id, closes_at, open_request_id, revision)
      select g.id, 'practice', p.id, null, gen_random_uuid(), 5 from g, p
      returning id
    )
    insert into doksana_game.practice_results(round_id, total_points, completed_at)
    select r.id, ${points}, (select opens_at + interval '2 hours' from p) from r;
  `)
}

beforeAll(async () => {
  game = await createLocalGame()
  game.db.sql(readFileSync('tests/fixtures/leaderboard.sql', 'utf8'))
  env = {
    DATABASE_RPC_URL: game.rpcUrl,
    DATABASE_SERVICE_KEY: game.serviceKey,
    LOCAL_PROTOTYPE: 'true',
    RATE_LIMIT_SECRET: 'r'.repeat(43),
  }
})
afterAll(() => game?.close())
beforeEach(() => {
  game.db.sql('truncate doksana_game.guests, doksana_game.daily_publications cascade;')
  setupPublications([-6, -5, -4, -3, -2, -1, 0])
})

describe('Sunucu otoriteli günlük seri (PostgreSQL + HTTP)', () => {
  it('üç ardışık İstanbul gününde resmî tur bitiren oyuncuda current=3 ve best=3 döndürür', () => {
    const account = JSON.parse(game.db.sql('select public.doksana_link_account(gen_random_uuid(), null, null);'))
    const owner = account.owner_hash as string
    const today = game.db.sql("select (clock_timestamp() at time zone 'Europe/Istanbul')::date::text;")
    const yesterday = game.db.sql("select ((clock_timestamp() at time zone 'Europe/Istanbul')::date - 1)::text;")

    recordCompletedOfficial(owner, -2)
    recordCompletedOfficial(owner, -1)

    // Bugün bitmeden dünkü 2 günlük seri aktif kalır.
    expect(JSON.parse(game.db.sql(`select public.doksana_streak('${owner}');`))).toEqual({
      current_streak: 2,
      best_streak: 2,
      last_play_date: yesterday,
    })

    // Bugünün resmî turu açılıp tamamlandığında snapshot, streak ve profile 3 gösterir.
    const opened = JSON.parse(game.db.sql(`select public.doksana_open_round('${owner}');`))
    expect(opened.streak).toEqual({ current_streak: 2, best_streak: 2, last_play_date: yesterday })
    for (const [index, answer] of ['Arda Güler', 'Rüştü Reçber', 'İlhan Mansız', 'Arda Turan', 'Arda Güler'].entries()) {
      const pos = index + 1
      game.db.sql(`select public.doksana_start_round('${owner}', '${opened.id}', ${pos});`)
      const res = JSON.parse(game.db.sql(`select public.doksana_answer('${owner}', '${opened.id}', ${pos}, gen_random_uuid(), '${answer}');`))
      if (pos === 5) {
        expect(res.state.status).toBe('completed')
        expect(res.state.streak).toEqual({ current_streak: 3, best_streak: 3, last_play_date: today })
      }
    }
    expect(JSON.parse(game.db.sql(`select public.doksana_streak('${owner}');`))).toEqual({
      current_streak: 3,
      best_streak: 3,
      last_play_date: today,
    })
    expect(JSON.parse(game.db.sql(`select public.doksana_profile('${owner}');`))).toEqual({
      nickname: null,
      current_streak: 3,
      best_streak: 3,
    })
  })

  it('bir tam İstanbul günü kaçırıldığında current_streak sıfırlanır; bugün bitince 1 olur ve best_streak korunur', () => {
    const owner = 'b'.repeat(64)
    const today = game.db.sql("select (clock_timestamp() at time zone 'Europe/Istanbul')::date::text;")
    const dayMinus2 = game.db.sql("select ((clock_timestamp() at time zone 'Europe/Istanbul')::date - 2)::text;")

    recordCompletedOfficial(owner, -4)
    recordCompletedOfficial(owner, -3)
    recordCompletedOfficial(owner, -2)

    expect(JSON.parse(game.db.sql(`select public.doksana_streak('${owner}');`))).toEqual({
      current_streak: 0,
      best_streak: 3,
      last_play_date: dayMinus2,
    })

    recordCompletedOfficial(owner, 0)
    expect(JSON.parse(game.db.sql(`select public.doksana_streak('${owner}');`))).toEqual({
      current_streak: 1,
      best_streak: 3,
      last_play_date: today,
    })
  })

  it('arşiv antrenmanı ve demo yayınlar seriyi artırmaz, sıfırlamaz ve pratik snapshotında seri dönmez', () => {
    const account = JSON.parse(game.db.sql('select public.doksana_link_account(gen_random_uuid(), null, null);'))
    const owner = account.owner_hash as string
    const yesterday = game.db.sql("select ((clock_timestamp() at time zone 'Europe/Istanbul')::date - 1)::text;")

    // Bugünü demo yayın olarak kur ve tamamla; seriyi değiştirmemeli.
    game.db.sql('truncate doksana_game.daily_publications cascade;')
    setupPublications([-4, -3, -2, -1])
    const demoPub = game.db.sql(`
      insert into doksana_game.daily_publications(play_date, scoring_version, is_demo)
      values ((clock_timestamp() at time zone 'Europe/Istanbul')::date, 'demo-v1', true)
      returning id;
    `)
    game.db.sql(`
      insert into doksana_game.daily_questions(publication_id, position, question_version_id)
      select '${demoPub}'::uuid, n, ('90000000-0000-4000-8000-00000000000' || n)::uuid
      from generate_series(1, 5) n;
      update doksana_game.daily_publications set status = 'published' where id = '${demoPub}'::uuid;
    `)
    recordCompletedOfficial(owner, -1)
    recordCompletedPractice(owner, -2)
    recordCompletedPractice(owner, -3)
    recordCompletedPractice(owner, -4)
    recordCompletedOfficial(owner, 0)

    expect(JSON.parse(game.db.sql(`select public.doksana_streak('${owner}');`))).toEqual({
      current_streak: 1,
      best_streak: 1,
      last_play_date: yesterday,
    })

    const practice = JSON.parse(game.db.sql(`select public.doksana_open_practice('${owner}', '${yesterday}', gen_random_uuid());`))
    expect(practice.mode).toBe('practice')
    expect(practice.streak).toBeUndefined()
  })

  it('misafir iki gün aynı çerezle oynayınca GET /api/seri 2 gösterir; hesaba bağlanınca seri korunur ve 30 gün temizliği çalışır', async () => {
    // Çerezi olmayan istek yeni misafir satırı oluşturmaz.
    const empty = await app.request(`${origin}/api/seri`, { headers: { 'CF-Connecting-IP': '203.0.113.10' } }, env)
    expect(empty.status).toBe(200)
    expect(empty.headers.get('set-cookie')).toBeNull()
    expect(await empty.json()).toEqual({ current_streak: 0, best_streak: 0, last_play_date: null })
    expect(game.db.sql('select count(*) from doksana_game.guests;')).toBe('0')

    // Misafir bugün tur açıp çerez alır, dünkü resmî sonucu da eklenir ve bugünü bitirir.
    const opened = await app.request(`${origin}/api/turlar`, {
      method: 'POST', headers: { Origin: origin, 'CF-Connecting-IP': '203.0.113.10' },
    }, env)
    expect(opened.status).toBe(200)
    const round = await opened.json()
    const cookie = opened.headers.get('set-cookie')!.split(';')[0]
    const guestHash = game.db.sql(`select g.session_hash from doksana_game.guests g join doksana_game.rounds r on r.guest_id = g.id where r.id = '${round.id}';`)

    recordCompletedOfficial(guestHash, -1)
    game.db.sql(`insert into doksana_game.official_results(round_id, total_points, completed_at) values ('${round.id}', 400, clock_timestamp());`)

    const streakRes = await app.request(`${origin}/api/seri`, {
      headers: { Cookie: cookie, 'CF-Connecting-IP': '203.0.113.10' },
    }, env)
    expect(streakRes.status).toBe(200)
    expect(streakRes.headers.get('set-cookie')).toBeNull()
    const streakData = await streakRes.json()
    expect(streakData.current_streak).toBe(2)
    expect(streakData.best_streak).toBe(2)

    // Hesaba bağlandığında bugünün turu hesaba taşınır ve mevcut hesap turu korunur.
    const linked = JSON.parse(game.db.sql(`select public.doksana_link_account(gen_random_uuid(), '${guestHash}', '${round.id}');`))
    expect(linked.claim).toBe('claimed')
    expect(JSON.parse(game.db.sql(`select public.doksana_profile('${linked.owner_hash}');`))).toMatchObject({
      current_streak: 1,
      best_streak: 1,
    })

    // Bağlanmamış misafir 30 gün hareketsizlikte doksana_guest_maintenance ile hâlâ temizlenir.
    const oldGuest = 'c'.repeat(64)
    recordCompletedOfficial(oldGuest, -1)
    game.db.sql(`update doksana_game.guests set last_seen_at = clock_timestamp() - interval '31 days' where session_hash = '${oldGuest}';`)
    const cleaned = JSON.parse(game.db.sql("select public.doksana_guest_maintenance('guests');"))
    expect(cleaned.processed).toBeGreaterThanOrEqual(1)
    expect(game.db.sql(`select count(*) from doksana_game.guests where session_hash = '${oldGuest}';`)).toBe('0')
  })

  it('anon/authenticated doksana_streak RPC’sini doğrudan çağıramaz', () => {
    for (const role of ['anon', 'authenticated']) {
      expect(() => game.db.sql(`set role ${role}; select public.doksana_streak('${'a'.repeat(64)}');`)).toThrow(/permission denied/)
    }
  })
})
