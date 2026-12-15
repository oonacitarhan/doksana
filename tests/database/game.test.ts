import { readFileSync } from 'node:fs'
import { beforeAll, afterAll, beforeEach, describe, expect, it } from 'vitest'
import { createDatabase } from '../../scripts/database'
import { setTimeout } from 'node:timers/promises'

let db: Awaited<ReturnType<typeof createDatabase>>
const hash = 'a'.repeat(64)
const topAnswers = ['Arda Güler', 'Rüştü Reçber', 'İlhan Mansız', 'Arda Turan', 'Arda Güler']
beforeAll(async () => {
  db = await createDatabase()
  for (const file of ['prototype', 'daily-content', 'daily-schedule']) db.sql(readFileSync(`tests/fixtures/${file}.sql`, 'utf8'))
})
afterAll(() => db?.close())
beforeEach(() => db.sql('truncate doksana_game.guests cascade;'))
const open = () => JSON.parse(db.sql(`select public.doksana_open_round('${hash}');`))
const start = (id: string, position = 1) => JSON.parse(db.sql(`select public.doksana_start_round('${hash}', '${id}', ${position});`))
const answer = (id: string, position: number, text: string, request = crypto.randomUUID()) =>
  JSON.parse(db.sql(`select public.doksana_answer('${hash}', '${id}', ${position}, '${request}', '${text}');`))

function goal(id: string, position: number) { start(id, position); return answer(id, position, topAnswers[position - 1]) }

describe('Günlük atomik beşli', () => {
  it('aynı gün tek resmî tur açar; beş soru ve yayın sürümü herkes için aynıdır', () => {
    const ready = open()
    expect(ready.mode).toBe('official')
    expect(ready.questions).toHaveLength(5)
    expect(ready.questions.every((q: { prompt: unknown; answer: unknown }) => q.prompt === null && q.answer === null)).toBe(true)
    expect(open().id).toBe(ready.id)
    const other = JSON.parse(db.sql(`select public.doksana_open_round('${'b'.repeat(64)}');`))
    expect(other.publication_id).toBe(ready.publication_id)
    expect(other.scoring_version).toBe('synthetic-v1')
    expect(db.sql('select count(*) from doksana_game.round_questions;')).toBe('10')
  })

  it('iki sekmenin eşzamanlı açması ve başlatması ikinci tur veya yeni süre üretmez', async () => {
    const rounds = await Promise.all([1, 2].map((n) => db.sqlAsync(`select public.doksana_open_round('${hash}');`, `open_${n}`)))
    const id = JSON.parse(rounds[0]).id
    expect(JSON.parse(rounds[1]).id).toBe(id)
    const states = await Promise.all([1, 2].map((n) => db.sqlAsync(`select public.doksana_start_round('${hash}', '${id}', 1);`, `start_${n}`)))
    expect(JSON.parse(states[0]).questions[0].deadline).toBe(JSON.parse(states[1]).questions[0].deadline)
    expect(db.sql('select count(*) from doksana_game.rounds;')).toBe('1')
  })

  it('yenileme ve yeniden başlatmada aynı son zamanı korur; sonraki soruyu otomatik başlatmaz', () => {
    const round = open()
    const first = start(round.id)
    expect(start(round.id).questions[0].deadline).toBe(first.questions[0].deadline)
    expect(first.questions[1].started_at).toBeNull()
    expect(Date.parse(first.questions[0].deadline) - Date.parse(first.questions[0].started_at)).toBeLessThanOrEqual(30_000)
    expect(() => start(round.id, 2)).toThrow(/Önceki/)
    expect(() => answer(round.id, 2, 'Arda Güler')).toThrow(/başlat/)
  })

  it('yanlış cevaptan sonra ortak kısa adın en yüksek puanlısını tek gol olarak kaydeder', () => {
    const round = open(); const active = start(round.id)
    expect(answer(round.id, 1, 'Yanlış').outcome).toBe('wrong')
    const request = crypto.randomUUID()
    const result = answer(round.id, 1, 'Arda', request)
    expect(result.outcome).toBe('goal')
    expect(result.state.questions[0].deadline).toBe(active.questions[0].deadline)
    expect(result.state.total_points).toBe(100)
    expect(result.state.status).toBe('in_progress')
    expect(result.state.questions[1].prompt).toBeNull()
    expect(answer(round.id, 1, 'Arda', request).duplicate).toBe(true)
    expect(answer(round.id, 1, 'Rüştü Reçber').state.total_points).toBe(100)
    expect(db.sql('select count(*) from doksana_game.submissions;')).toBe('2')
  })

  it('beş soruda 500 toplamı ve tek nihai özet üretir', () => {
    const round = open()
    for (let position = 1; position <= 5; position++) {
      const result = goal(round.id, position)
      expect(result.state.total_points).toBe(position * 100)
      expect(result.state.status).toBe(position === 5 ? 'completed' : 'in_progress')
    }
    expect(open().total_points).toBe(500)
    expect(db.sql('select count(*), max(total_points) from doksana_game.official_results;')).toBe('1|500')
    expect(() => db.sql('update doksana_game.official_results set total_points = 0;')).toThrow(/değiştirilemez/)
  })

  it('aynı isteği farklı soruda veya farklı cevapta kullanamaz', () => {
    const round = open(); start(round.id)
    const request = crypto.randomUUID()
    answer(round.id, 1, 'Arda Güler', request); start(round.id, 2)
    expect(() => answer(round.id, 2, 'Rüştü Reçber', request)).toThrow(/başka/)
    expect(() => answer(round.id, 1, 'Arda Turan', request)).toThrow(/başka/)
  })

  it('eski sorunun yinelenen yanıtı ikinci sorunun güncel durumunu taşır', () => {
    const round = open(); start(round.id)
    const request = crypto.randomUUID(); answer(round.id, 1, 'Yanlış', request)
    goal(round.id, 1); start(round.id, 2)
    const repeated = answer(round.id, 1, 'Yanlış', request)
    expect(repeated.outcome).toBe('wrong')
    expect(repeated.state.questions[0].status).toBe('goal')
    expect(repeated.state.questions[1].status).toBe('active')
    expect(repeated.state.total_points).toBe(100)
  })

  it('başkasının turuna ve anonim RPC çağrısına izin vermez', () => {
    const round = open(); const other = 'b'.repeat(64)
    for (const call of [
      `doksana_get_round('${other}', '${round.id}')`,
      `doksana_start_round('${other}', '${round.id}', 1)`,
      `doksana_answer('${other}', '${round.id}', 1, gen_random_uuid(), 'Arda Güler')`,
    ]) expect(() => db.sql(`select public.${call};`)).toThrow(/Tur bulunamadı/)
    for (const role of ['anon', 'authenticated']) {
      expect(() => db.sql(`set role ${role}; select public.doksana_open_round('${hash}');`)).toThrow(/permission denied/)
    }
    expect(() => db.sql('set role service_role; select * from doksana_game.official_results;')).toThrow(/permission denied/)
  })

  it('süre dolmadan bitirmeyi reddeder ve son zamana eşit anda 0 verir', () => {
    const round = open(); start(round.id)
    expect(() => db.sql(`select public.doksana_finish_round('${hash}', '${round.id}', 1);`)).toThrow(/henüz dolmadı/)
    db.sql(`select doksana_game.reconcile_round('${round.id}', deadline)
      from doksana_game.round_questions where round_id = '${round.id}' and position = 1;`)
    expect(open().questions[0].status).toBe('expired')
    expect(answer(round.id, 1, 'Arda Güler').state.total_points).toBe(0)
    expect(start(round.id, 2).questions[1].status).toBe('active')
  })

  it('İstanbul gece yarısında aktif ve başlanmamış soruları 0 ile kapatır; gol korunur', () => {
    const round = open(); goal(round.id, 1); start(round.id, 2)
    db.sql(`select doksana_game.reconcile_round('${round.id}', closes_at)
      from doksana_game.rounds where id = '${round.id}';`)
    const closed = open()
    expect(closed.status).toBe('completed')
    expect(closed.total_points).toBe(100)
    expect(closed.questions.map((q: { status: string }) => q.status)).toEqual(['goal', 'expired', 'expired', 'expired', 'expired'])
    expect(closed.questions[4].prompt).toBeNull()
    expect(db.sql('select count(*) from doksana_game.official_results;')).toBe('1')
  })

  it('İstanbul günü UTC 21.00 sınırında değişir; gelecek yayın bugünün RPC yanıtına sızmaz', () => {
    const day = db.sql("select (clock_timestamp() at time zone 'Europe/Istanbul')::date;")
    const publication = JSON.parse(db.sql('select public.doksana_today();'))
    expect(publication.play_date).toBe(day)
    expect(publication.question_count).toBe(5)
    expect(publication).not.toHaveProperty('questions')
    const boundary = db.sql("select max(opens_at) from doksana_game.daily_publications;")
    expect(db.sql(`select count(distinct id) from (
      select (doksana_game.publication_at('${boundary}'::timestamptz - interval '1 microsecond')).id
      union all select (doksana_game.publication_at('${boundary}'::timestamptz)).id) d;`)).toBe('2')
    expect(db.sql(`set timezone = 'Pacific/Honolulu'; select (public.doksana_today()->>'play_date');`)).toBe(day)
  })

  it('yayımlanmış beşli yoksa tur oluşturmaz', () => {
    expect(db.sql('begin; truncate doksana_game.daily_publications cascade; select public.doksana_today(); rollback;'))
      .toBe('{"available": false}')
    expect(() => db.sql(`begin; truncate doksana_game.daily_publications cascade;
      select public.doksana_open_round('${hash}'); rollback;`)).toThrow(/hazır değil/)
    expect(db.sql('select count(*) from doksana_game.rounds;')).toBe('0')
  })

  it('yeni gün açılırken dünkü bitmemiş tur 0 ile kapanır; bugüne ayrı tur açılır', () => {
    const yesterday = db.sql(`insert into doksana_game.guests(session_hash) values ('${hash}');
      insert into doksana_game.rounds(guest_id, publication_id, closes_at)
      select g.id, p.id, p.closes_at from doksana_game.guests g cross join doksana_game.daily_publications p
      where p.play_date = (clock_timestamp() at time zone 'Europe/Istanbul')::date - 1 returning id;`)
    db.sql(`insert into doksana_game.round_questions(round_id, position, question_version_id)
      select r.id, q.position, q.question_version_id from doksana_game.rounds r
      join doksana_game.daily_questions q on q.publication_id = r.publication_id where r.id = '${yesterday}';`)
    const today = open()
    expect(today.id).not.toBe(yesterday)
    expect(today.questions.every((q: { status: string }) => q.status === 'ready')).toBe(true)
    expect(db.sql(`select count(*) from doksana_game.official_results where round_id = '${yesterday}';`)).toBe('1')
    const old = JSON.parse(db.sql(`select public.doksana_get_round('${hash}', '${yesterday}');`))
    expect(old.status).toBe('completed')
    expect(old.total_points).toBe(0)
    expect(db.sql(`select count(*) from doksana_game.official_results where round_id = '${yesterday}';`)).toBe('1')
    expect(open().id).toBe(today.id)
  })

  it('DB aynı turda iki aktif soru saklamaz', () => {
    const round = open(); start(round.id)
    expect(() => db.sql(`update doksana_game.round_questions set status = 'active', started_at = clock_timestamp(),
      deadline = clock_timestamp() + interval '29 seconds' where round_id = '${round.id}' and position = 2;`)).toThrow(/unique/)
  })

  it('gün kapanışı yakınsa soru penceresini kalan süreye kısaltır', () => {
    const round = open()
    db.sql(`update doksana_game.rounds set closes_at = clock_timestamp() + interval '2 seconds' where id = '${round.id}';`)
    const state = start(round.id)
    expect(state.questions[0].deadline).toBe(state.closes_at)
    expect(Date.parse(state.questions[0].deadline) - Date.parse(state.questions[0].started_at)).toBeLessThanOrEqual(2000)
  })

  it('30 günlük gönderimler silinse de 500 puanlık özet ve tek etki korunur', () => {
    const round = open()
    for (let position = 1; position <= 5; position++) goal(round.id, position)
    db.sql("update doksana_game.submissions set received_at = now() - interval '31 days', expires_at = now() - interval '1 day';")
    expect(db.sql('select public.doksana_purge_submissions();')).toBe('5')
    expect(answer(round.id, 5, 'Arda Güler').state.total_points).toBe(500)
    expect(db.sql('select count(*) from doksana_game.official_results;')).toBe('1')
  })

  it('iki sekmenin beşinci soruya eşzamanlı doğru cevabı tek sonuç ve tek özet üretir', async () => {
    const round = open()
    for (let position = 1; position <= 4; position++) goal(round.id, position)
    start(round.id, 5)
    const responses = await Promise.all([1, 2].map((n) => db.sqlAsync(`select public.doksana_answer(
      '${hash}', '${round.id}', 5, gen_random_uuid(), 'Arda Güler');`, `parallel_${n}`)))
    expect(responses.map((r) => JSON.parse(r).state.total_points)).toEqual([500, 500])
    expect(db.sql('select count(*) from doksana_game.submissions;')).toBe('5')
    expect(db.sql('select count(*) from doksana_game.official_results;')).toBe('1')
  })

  it('kilit beklerken geçen süreyi transaction başlangıcıyla telafi etmez', async () => {
    const round = open(); start(round.id)
    db.sql(`update doksana_game.round_questions set started_at = now() - interval '29 seconds',
      deadline = now() + interval '1 second' where round_id = '${round.id}' and position = 1;`)
    const holding = db.sqlAsync(`begin; select 1 from doksana_game.round_questions where round_id = '${round.id}' for update;
      select pg_sleep(2); commit;`, 'doksana_clock_lock')
    for (let attempt = 0; attempt < 40; attempt++) {
      if (db.sql("select count(*) from pg_stat_activity where application_name = 'doksana_clock_lock' and wait_event = 'PgSleep';") === '1') break
      await setTimeout(25)
    }
    const response = db.sqlAsync(`select public.doksana_answer('${hash}', '${round.id}', 1, gen_random_uuid(), 'Arda Güler');`, 'doksana_late')
    await holding
    expect(JSON.parse(await response).state.questions[0].status).toBe('expired')
    expect(db.sql('select points from doksana_game.round_questions where position = 1;')).toBe('0')
  })

  it('devam eden turda sample_answers döndürmez; tamamlanan turda soru başına en fazla 3 deterministik örnek cevap döndürür', () => {
    const round = open()
    expect(round.questions.every((q: { sample_answers: unknown }) => q.sample_answers === null)).toBe(true)

    const started = start(round.id, 1)
    expect(started.questions.every((q: { sample_answers: unknown }) => q.sample_answers === null)).toBe(true)

    const afterGoal = answer(round.id, 1, topAnswers[0])
    expect(afterGoal.state.status).toBe('in_progress')
    expect(afterGoal.state.questions.every((q: { sample_answers: unknown }) => q.sample_answers === null)).toBe(true)

    start(round.id, 2)
    db.sql(`select doksana_game.reconcile_round('${round.id}', deadline)
      from doksana_game.round_questions where round_id = '${round.id}' and position = 2;`)
    const afterExpired = open()
    expect(afterExpired.status).toBe('in_progress')
    expect(afterExpired.questions[1].status).toBe('expired')
    expect(afterExpired.questions.every((q: { sample_answers: unknown }) => q.sample_answers === null)).toBe(true)

    for (let position = 3; position <= 5; position++) goal(round.id, position)
    const completed = open()
    const completedAgain = open()
    expect(completed.status).toBe('completed')
    expect(completed.questions.map((q: { sample_answers: unknown }) => q.sample_answers))
      .toEqual(completedAgain.questions.map((q: { sample_answers: unknown }) => q.sample_answers))

    for (const q of completed.questions as Array<{ sample_answers: Array<Record<string, unknown>> }>) {
      expect(Array.isArray(q.sample_answers)).toBe(true)
      expect(q.sample_answers.length).toBeGreaterThanOrEqual(1)
      expect(q.sample_answers.length).toBeLessThanOrEqual(3)
      const common = q.sample_answers.filter((item) => item.tier === 1 || item.tier === 2)
      const rare = q.sample_answers.filter((item) => item.tier === 4 || item.tier === 5)
      expect(common.length).toBeLessThanOrEqual(1)
      expect(rare.length).toBeLessThanOrEqual(2)
      expect(common.length + rare.length).toBe(q.sample_answers.length)
      for (const item of q.sample_answers) {
        expect(Object.keys(item).sort()).toEqual(['display_name', 'tier'])
        expect(typeof item.display_name).toBe('string')
      }
    }
  })
})
