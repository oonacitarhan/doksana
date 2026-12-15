import { readFileSync } from 'node:fs'
import { afterAll, beforeAll, beforeEach, expect, it } from 'vitest'
import { createDatabase } from '../../scripts/database'

let db: Awaited<ReturnType<typeof createDatabase>>
let day: string
let demoDay: string

beforeAll(async () => {
  db = await createDatabase()
  for (const name of ['prototype', 'daily-content', 'daily-schedule', 'leaderboard']) {
    db.sql(readFileSync(`tests/fixtures/${name}.sql`, 'utf8'))
  }
  day = db.sql("select ((clock_timestamp() at time zone 'Europe/Istanbul')::date-2)::text;")
  demoDay = db.sql("select (clock_timestamp() at time zone 'Europe/Istanbul')::date::text;")
})
afterAll(() => db?.close())
beforeEach(() => db.sql('truncate doksana_game.guests cascade;'))

const scored = (name: string | null, score: number, targetDay = day, options = '') =>
  db.sql(`select doksana_test.scored_player(${name ? `'${name}'` : 'null'},${score},'${targetDay}'${options});`)
const roundIdForHash = (hash: string, mode = 'official') =>
  db.sql(`select r.id::text from doksana_game.rounds r join doksana_game.guests g on g.id=r.guest_id where g.session_hash='${hash}' and r.mode='${mode}' order by r.created_at desc limit 1;`)
const percentile = (hash: string, roundId: string) =>
  JSON.parse(db.sql(`select public.doksana_round_percentile('${hash}','${roundId}');`))
const myRank = (hash: string, targetDay = day) =>
  JSON.parse(db.sql(`select public.doksana_my_rank('${hash}','${targetDay}');`))

it('20 resmî turun altında insufficient_sample döner; 20 ve üstünde misafir ve hesap için yüzdelik hesaplar', () => {
  const guest = scored(null, 320, day, ',false')
  const guestRound = roundIdForHash(guest)
  for (let i = 1; i <= 18; i++) scored(null, 200, day, ',false')
  expect(percentile(guest, guestRound)).toEqual({
    available: false,
    reason: 'insufficient_sample',
    mode: 'official',
    play_date: day,
    min_players: 20,
  })

  const accountHash = scored('Oyuncu_20', 400, day)
  const accountRound = roundIdForHash(accountHash)
  // Toplam 20 resmî tur: 18 kişi 200, 1 misafir 320, 1 hesap 400
  expect(percentile(guest, guestRound)).toEqual({
    available: true,
    mode: 'official',
    play_date: day,
    percentile: 90,
    total_players: 20,
  })
  expect(percentile(accountHash, accountRound)).toEqual({
    available: true,
    mode: 'official',
    play_date: day,
    percentile: 95,
    total_players: 20,
  })
  expect(myRank(accountHash)).toMatchObject({
    eligible: true,
    rank: 1,
    total_points: 400,
    percentile: 95,
    population_size: 20,
  })
})

it('arşiv antrenmanı o günün resmî sonuçlarıyla karşılaştırılır; demo turları yüzdelik üretmez', () => {
  for (let i = 1; i <= 20; i++) scored(null, i <= 15 ? 200 : 400, day, ',false')
  const practiceOwner = scored('Arsiv_1', 300, day, ",true,'practice'")
  const practiceRound = roundIdForHash(practiceOwner, 'practice')
  expect(percentile(practiceOwner, practiceRound)).toEqual({
    available: true,
    mode: 'practice',
    play_date: day,
    percentile: 75,
    total_players: 20,
  })

  const demoOwner = scored(null, 400, demoDay, ',false')
  const demoRound = roundIdForHash(demoOwner)
  expect(percentile(demoOwner, demoRound)).toEqual({
    available: false,
    reason: 'demo',
    mode: 'official',
    play_date: demoDay,
  })
})

it('sahipsiz turu ve anon/authenticated erişimini reddeder', () => {
  const owner = scored(null, 300, day, ',false')
  const other = scored(null, 200, day, ',false')
  const roundId = roundIdForHash(owner)
  expect(() => percentile(other, roundId)).toThrow(/Tur bulunamadı/)
  for (const role of ['anon', 'authenticated']) {
    expect(() => db.sql(`set role ${role}; select public.doksana_round_percentile('${owner}','${roundId}');`)).toThrow(/permission denied/)
  }
})
