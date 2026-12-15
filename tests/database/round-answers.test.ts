import { readFileSync } from 'node:fs'
import { afterAll, beforeAll, beforeEach, describe, expect, it } from 'vitest'
import { createDatabase } from '../../scripts/database'

let db: Awaited<ReturnType<typeof createDatabase>>
const guestHash = 'a'.repeat(64)
const otherHash = 'b'.repeat(64)
let yesterday: string

beforeAll(async () => {
  db = await createDatabase()
  for (const file of ['prototype', 'daily-content', 'daily-schedule']) {
    db.sql(readFileSync(`tests/fixtures/${file}.sql`, 'utf8'))
  }
  yesterday = db.sql("select ((clock_timestamp() at time zone 'Europe/Istanbul')::date - 1)::text;")
})

afterAll(() => db?.close())

beforeEach(() => {
  db.sql('truncate doksana_game.guests cascade;')
})

function finishRound(hash: string, roundId: string, answers: string[]) {
  for (let position = 1; position <= 5; position++) {
    db.sql(`select public.doksana_start_round('${hash}', '${roundId}', ${position});
      select public.doksana_answer('${hash}', '${roundId}', ${position}, gen_random_uuid(), '${answers[position - 1]}');`)
  }
}

describe('Cevap havuzu RPC güvenliği ve gece yarısı kilidi', () => {
  it('tamamlanmamış turda ve başkasının turunda cevap havuzunu reddeder; rol sınırlarını korur', () => {
    const round = JSON.parse(db.sql(`select public.doksana_open_round('${guestHash}');`))
    expect(() => db.sql(`select public.doksana_get_round_answers('${guestHash}', '${round.id}');`))
      .toThrow(/tamamlanan turlarda/)
    expect(() => db.sql(`select public.doksana_get_round_answers('${otherHash}', '${round.id}');`))
      .toThrow(/Tur bulunamadı/)

    for (const role of ['anon', 'authenticated']) {
      expect(() => db.sql(`set role ${role}; select public.doksana_get_round_answers('${guestHash}', '${round.id}');`))
        .toThrow(/permission denied/)
      expect(() => db.sql(`set role ${role}; select * from doksana_content.answers;`))
        .toThrow(/permission denied/)
    }
    expect(() => db.sql(`set role service_role; select doksana_game.round_answers_at('${round.id}', clock_timestamp());`))
      .toThrow(/permission denied/)
  })

  it('aynı gün resmî turda 100 puanlık cevapları kilitler, oyuncunun kendi 100 puanlık cevabını korur ve K49’a uyar', () => {
    const round = JSON.parse(db.sql(`select public.doksana_open_round('${guestHash}');`))
    // Q1: İlhan Mansız (tier 4, 80 puan), Q2: Rüştü Reçber (tier 5, 100 puan), Q3..Q5: tier 2 cevaplar
    finishRound(guestHash, round.id, [
      'İlhan Mansız',
      'Rüştü Reçber',
      'Arda Güler',
      'Arda Güler',
      'Rüştü Reçber',
    ])

    const reveal = JSON.parse(db.sql(`select public.doksana_get_round_answers('${guestHash}', '${round.id}');`))
    expect(reveal.round_id).toBe(round.id)
    expect(reveal.mode).toBe('official')
    expect(reveal.top_tier_locked).toBe(true)
    expect(reveal.top_tier_count).toBe(5)
    expect(reveal.unlocks_at).toBeTruthy()
    expect(reveal.questions).toHaveLength(5)

    // K49: scope_note hiçbir soruda dönmemeli
    expect(JSON.stringify(reveal)).not.toContain('scope_note')

    // Q1: oyuncu 80 puanlık cevap verdi -> 100 puanlık 'Arda Güler' gizli, tiers 1..4 sıralı
    const q1 = reveal.questions[0]
    expect(q1.position).toBe(1)
    expect(q1.top_tier_count).toBe(1)
    expect(q1.player_answer).toBe('İlhan Mansız')
    expect(q1.player_tier).toBe(4)
    expect(q1.answers.map((a: { display_name: string }) => a.display_name)).toEqual([
      'İlhan Mansız',
      'Arda Turan',
      'Rüştü Reçber',
    ])
    expect(q1.answers.every((a: { tier: number }) => a.tier < 5)).toBe(true)
    expect(q1.answers[0].player_answer).toBe(true)

    // Q2: oyuncu 100 puanlık 'Rüştü Reçber' cevabını buldu -> kendi 100 puanlık cevabı görünür
    const q2 = reveal.questions[1]
    expect(q2.position).toBe(2)
    expect(q2.top_tier_count).toBe(1)
    expect(q2.answers[0]).toMatchObject({
      display_name: 'Rüştü Reçber',
      tier: 5,
      points: 100,
      player_answer: true,
    })
    // Aynı kademede display_name artan sıralı
    const tier2Names = q2.answers
      .filter((a: { tier: number }) => a.tier === 2)
      .map((a: { display_name: string }) => a.display_name)
    expect(tier2Names).toEqual([...tier2Names].sort((a: string, b: string) => (a < b ? -1 : a > b ? 1 : 0)))
  })

  it('İstanbul 00.00 sınırında 23:59:59’da kilitli, 00:00:00’da açık döner', () => {
    const round = JSON.parse(db.sql(`select public.doksana_open_round('${guestHash}');`))
    finishRound(guestHash, round.id, [
      'İlhan Mansız',
      'Arda Güler',
      'Arda Güler',
      'Arda Güler',
      'Rüştü Reçber',
    ])
    const closesAt = db.sql(`select closes_at::text from doksana_game.rounds where id = '${round.id}';`)

    const beforeMidnight = JSON.parse(
      db.sql(`select doksana_game.round_answers_at('${round.id}', '${closesAt}'::timestamptz - interval '1 second');`),
    )
    expect(beforeMidnight.top_tier_locked).toBe(true)
    expect(beforeMidnight.unlocks_at).toBeTruthy()
    expect(beforeMidnight.questions[0].answers.some((a: { tier: number }) => a.tier === 5)).toBe(false)

    const atMidnight = JSON.parse(
      db.sql(`select doksana_game.round_answers_at('${round.id}', '${closesAt}'::timestamptz);`),
    )
    expect(atMidnight.top_tier_locked).toBe(false)
    expect(atMidnight.unlocks_at).toBeNull()
    expect(atMidnight.questions[0].answers[0]).toMatchObject({
      display_name: 'Arda Güler',
      tier: 5,
      points: 100,
      player_answer: false,
    })
  })

  it('geçmiş günün resmî turunda ve arşiv antrenman turunda tüm beş kademeyi açık döndürür', () => {
    const owner = JSON.parse(
      db.sql("select public.doksana_link_account('a0000000-0000-4000-8000-000000000001', null, null);"),
    ).owner_hash

    // Arşiv antrenman turu (dün)
    const practice = JSON.parse(
      db.sql(`select public.doksana_open_practice('${owner}', '${yesterday}', gen_random_uuid());`),
    )
    finishRound(owner, practice.id, [
      'İlhan Mansız',
      'Arda Güler',
      'Arda Güler',
      'Arda Güler',
      'Rüştü Reçber',
    ])
    const practiceReveal = JSON.parse(
      db.sql(`select public.doksana_get_round_answers('${owner}', '${practice.id}');`),
    )
    expect(practiceReveal.mode).toBe('practice')
    expect(practiceReveal.top_tier_locked).toBe(false)
    expect(practiceReveal.unlocks_at).toBeNull()
    expect(practiceReveal.questions[0].answers.some((a: { display_name: string; tier: number }) =>
      a.display_name === 'Arda Güler' && a.tier === 5)).toBe(true)

    // Geçmiş günün resmî turu (dün, gün kapanışıyla tamamlanmış)
    const pastOfficialId = db.sql(`
      with r as (
        insert into doksana_game.rounds(guest_id, publication_id, closes_at)
        select g.id, p.id, p.closes_at
        from doksana_game.guests g
        cross join doksana_game.daily_publications p
        where g.session_hash = '${owner}' and p.play_date = '${yesterday}'
        returning id, publication_id
      ),
      q as (
        insert into doksana_game.round_questions(round_id, position, question_version_id)
        select r.id, dq.position, dq.question_version_id
        from r join doksana_game.daily_questions dq on dq.publication_id = r.publication_id
      )
      select id::text from r;
    `)
    const pastReveal = JSON.parse(
      db.sql(`select public.doksana_get_round_answers('${owner}', '${pastOfficialId}');`),
    )
    expect(pastReveal.mode).toBe('official')
    expect(pastReveal.top_tier_locked).toBe(false)
    expect(pastReveal.unlocks_at).toBeNull()
    expect(pastReveal.questions[0].answers.some((a: { tier: number }) => a.tier === 5)).toBe(true)
    expect(pastReveal.questions.every((q: { player_answer: unknown }) => q.player_answer === null)).toBe(true)
  })
})
