import { readFileSync } from 'node:fs'
import { beforeAll, afterAll, beforeEach, describe, expect, it } from 'vitest'
import { createDatabase } from '../../scripts/database'
import { setTimeout } from 'node:timers/promises'

let db: Awaited<ReturnType<typeof createDatabase>>
const hash = 'a'.repeat(64)
beforeAll(async () => {
  db = await createDatabase()
  db.sql(readFileSync('tests/fixtures/prototype.sql', 'utf8'))
})
afterAll(() => db?.close())
beforeEach(() => db.sql('truncate doksana_game.guests cascade;'))

function open() {
  return JSON.parse(db.sql(`select public.doksana_open_round('${hash}');`))
}

describe('Tek soruluk atomik tur', () => {
  it('yeniden açma ve başlatmada aynı turu ve son zamanı korur', () => {
    const ready = open()
    expect(ready.status).toBe('ready')
    expect(ready.prompt).toBeNull()
    expect(open().id).toBe(ready.id)
    const first = JSON.parse(db.sql(`select public.doksana_start_round('${hash}', '${ready.id}');`))
    const again = JSON.parse(db.sql(`select public.doksana_start_round('${hash}', '${ready.id}');`))
    expect(first.status).toBe('active')
    expect(again.deadline).toBe(first.deadline)
    expect(Date.parse(first.deadline) - Date.parse(first.started_at)).toBeLessThanOrEqual(30_000)
  })

  it('yanlış ve belirsiz cevaptan sonra Türkçe/ASCII doğru cevabı tek gol olarak kaydeder', () => {
    const round = open()
    db.sql(`select public.doksana_start_round('${hash}', '${round.id}');`)
    const answer = (text: string, id: number) => JSON.parse(db.sql(`select public.doksana_answer(
      '${hash}', '${round.id}', '00000000-0000-4000-8000-00000000000${id}', '${text}');`))
    expect(answer('Yanlış', 1).outcome).toBe('wrong')
    expect(answer('Arda', 2).outcome).toBe('ambiguous')
    const goal = answer('ARDA GULER', 3)
    expect(goal.state.status).toBe('goal')
    expect(goal.state.points).toBe(100)
    expect(answer('ARDA GULER', 3).duplicate).toBe(true)
    expect(answer('Rüştü Reçber', 4).state.points).toBe(100)
    expect(db.sql('select count(*) from doksana_game.submissions;')).toBe('3')
  })

  it('başkasının turunu okuyamaz, başlatamaz veya cevaplayamaz', () => {
    const round = open()
    const other = 'b'.repeat(64)
    for (const call of [
      `doksana_get_round('${other}', '${round.id}')`,
      `doksana_start_round('${other}', '${round.id}')`,
      `doksana_answer('${other}', '${round.id}', gen_random_uuid(), 'Arda Güler')`,
    ]) expect(() => db.sql(`select public.${call};`)).toThrow(/Tur bulunamadı/)
    expect(() => db.sql(`set role anon; select public.doksana_open_round('${hash}');`)).toThrow(/permission denied/)
    expect(() => db.sql('set role service_role; select * from doksana_game.guests;')).toThrow(/permission denied/)
  })

  it('süre dolmadan sıfır sonuç yazmaz; aynı istek kimliğini başka cevapta reddeder', () => {
    const round = open()
    db.sql(`select public.doksana_start_round('${hash}', '${round.id}');`)
    expect(() => db.sql(`select public.doksana_finish_round('${hash}', '${round.id}');`)).toThrow(/henüz dolmadı/)
    const request = '00000000-0000-4000-8000-000000000001'
    db.sql(`select public.doksana_answer('${hash}', '${round.id}', '${request}', 'Yanlış');`)
    expect(() => db.sql(`select public.doksana_answer('${hash}', '${round.id}', '${request}', 'Arda Güler');`)).toThrow(/başka cevap/)
  })

  it('son zamana eşit anda soruyu sıfırla kapatır', () => {
    const round = open()
    db.sql(`select public.doksana_start_round('${hash}', '${round.id}');`)
    expect(db.sql(`begin; select (doksana_game.expire_question(q, q.deadline)).status
      from doksana_game.round_questions q where round_id = '${round.id}'; rollback;`)).toBe('expired')
  })

  it('İstanbul gün kapanışını bekleyen soruda da uygular', () => {
    const round = open()
    db.sql("update doksana_game.rounds set closes_at = clock_timestamp() - interval '1 second';")
    const state = JSON.parse(db.sql(`select public.doksana_start_round('${hash}', '${round.id}');`))
    expect(state.status).toBe('expired')
    expect(state.points).toBe(0)
    expect(state.prompt).toBeNull()
  })

  it('gün kapanışı yakınsa 30 saniye yerine kalan pencereyi kullanır', () => {
    const round = open()
    db.sql("update doksana_game.rounds set closes_at = clock_timestamp() + interval '2 seconds';")
    const state = JSON.parse(db.sql(`select public.doksana_start_round('${hash}', '${round.id}');`))
    expect(state.deadline).toBe(state.closes_at)
    expect(Date.parse(state.deadline) - Date.parse(state.started_at)).toBeLessThanOrEqual(2000)
  })

  it('30 günlük gönderimler silinse bile nihai sonucu ve tek etkiyi korur', () => {
    const round = open()
    db.sql(`select public.doksana_start_round('${hash}', '${round.id}');
      select public.doksana_answer('${hash}', '${round.id}', '00000000-0000-4000-8000-000000000001', 'Arda Güler');
      update doksana_game.submissions set received_at = now() - interval '31 days', expires_at = now() - interval '1 day';`)
    expect(db.sql('select public.doksana_purge_submissions();')).toBe('1')
    const retry = JSON.parse(db.sql(`select public.doksana_answer('${hash}', '${round.id}',
      '00000000-0000-4000-8000-000000000001', 'Arda Güler');`))
    expect(retry.state.points).toBe(100)
    expect(db.sql('select count(*) from doksana_game.submissions;')).toBe('0')
  })

  it('iki eşzamanlı doğru cevapta tek nihai sonuç üretir', async () => {
    const round = open()
    db.sql(`select public.doksana_start_round('${hash}', '${round.id}');`)
    const responses = await Promise.all([1, 2].map((id) => db.sqlAsync(`select public.doksana_answer(
      '${hash}', '${round.id}', '00000000-0000-4000-8000-00000000000${id}', 'Arda Güler');`, `parallel_${id}`)))
    expect(responses.map((r) => JSON.parse(r).state.points)).toEqual([100, 100])
    expect(db.sql('select count(*) from doksana_game.submissions;')).toBe('1')
  })

  it('kilit beklerken geçen süreyi transaction başlangıcıyla telafi etmez', async () => {
    const round = open()
    db.sql(`select public.doksana_start_round('${hash}', '${round.id}');
      update doksana_game.round_questions set started_at = now() - interval '29 seconds',
        deadline = now() + interval '1 second';`)
    const holding = db.sqlAsync(`begin; select 1 from doksana_game.round_questions for update;
      select pg_sleep(2); commit;`, 'doksana_clock_lock')
    for (let attempt = 0; attempt < 40; attempt++) {
      if (db.sql("select count(*) from pg_stat_activity where application_name = 'doksana_clock_lock' and wait_event = 'PgSleep';") === '1') break
      await setTimeout(25)
    }
    const response = db.sqlAsync(`select public.doksana_answer('${hash}', '${round.id}', gen_random_uuid(), 'Arda Güler');`, 'doksana_late')
    await holding
    expect(JSON.parse(await response).state.status).toBe('expired')
    expect(db.sql('select points from doksana_game.round_questions;')).toBe('0')
  })
})
