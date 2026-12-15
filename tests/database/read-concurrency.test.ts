import { readFileSync } from 'node:fs'
import { setTimeout } from 'node:timers/promises'
import { afterAll, beforeAll, beforeEach, describe, expect, it } from 'vitest'
import { createDatabase } from '../../scripts/database'

let db: Awaited<ReturnType<typeof createDatabase>>
let owner: string
let yesterday: string
const userId = 'a0000000-0000-4000-8000-000000000001'
const versionId = '90000000-0000-4000-8000-000000000001'
const allHundred = ['Arda Güler', 'Rüştü Reçber', 'İlhan Mansız', 'Arda Turan', 'Arda Güler']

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
  owner = JSON.parse(db.sql(`select public.doksana_link_account('${userId}', null, null);`)).owner_hash
  db.sql(`select doksana_admin.set_member('${userId}', true, 'Kilitsiz okuma eşzamanlılık testi');`)
})

async function waitForSleep(appName: string) {
  for (let attempt = 0; attempt < 60; attempt++) {
    if (db.sql(`select count(*) from pg_stat_activity where application_name = '${appName}' and wait_event = 'PgSleep';`) === '1') {
      return
    }
    await setTimeout(25)
  }
  throw new Error(`${appName} bekleme durumuna geçmedi.`)
}

describe('Kilitsiz okuma yardımcıları ve koşullu kilit-uzlaştırma', () => {
  it('guests satırı FOR UPDATE ile kilitliyken tüm salt-okunur oyuncu ve yönetici RPC çağrıları beklemeden tamamlanır', async () => {
    // Dünkü tamamlanmış resmî tur hazırlığı: doksana_archive tamamlanmış günler için kilit almamalı.
    const yesterdayRound = db.sql(`
      insert into doksana_game.rounds(guest_id, publication_id, closes_at)
      select g.id, p.id, p.closes_at from doksana_game.guests g
      cross join doksana_game.daily_publications p
      where g.session_hash = '${owner}' and p.play_date = '${yesterday}'
      returning id;
    `)
    db.sql(`
      insert into doksana_game.round_questions(round_id, position, question_version_id)
      select r.id, q.position, q.question_version_id from doksana_game.rounds r
      join doksana_game.daily_questions q on q.publication_id = r.publication_id
      where r.id = '${yesterdayRound}';
      select public.doksana_get_round('${owner}', '${yesterdayRound}');
    `)
    expect(db.sql(`select count(*) from doksana_game.official_results where round_id = '${yesterdayRound}';`)).toBe('1')

    const lockApp = 'doksana_guest_row_lock'
    const holding = db.sqlAsync(
      `begin; select 1 from doksana_game.guests where session_hash = '${owner}' for update; select pg_sleep(1.5); commit;`,
      lockApp,
    )
    await waitForSleep(lockApp)

    const runWithTightLockTimeout = (query: string, name: string) =>
      db.sqlAsync(`begin; set local lock_timeout = '300ms'; ${query} commit;`, name)

    const startedAt = performance.now()
    const [profile, myRank, archive, adminStatus, adminList, adminCalendar, adminDetail, adminAudit, dashboard, matchingDetail, operations, preview] =
      await Promise.all([
        runWithTightLockTimeout(`select public.doksana_profile('${owner}');`, 'read_profile'),
        runWithTightLockTimeout(`select public.doksana_my_rank('${owner}', null);`, 'read_my_rank'),
        runWithTightLockTimeout(`select public.doksana_archive('${owner}', null);`, 'read_archive'),
        runWithTightLockTimeout(`select public.doksana_admin_read('${owner}', 'status', null, null);`, 'read_admin_status'),
        runWithTightLockTimeout(`select public.doksana_admin_read('${owner}', 'list', null, null);`, 'read_admin_list'),
        runWithTightLockTimeout(`select public.doksana_admin_read('${owner}', 'calendar', null, null);`, 'read_admin_calendar'),
        runWithTightLockTimeout(`select public.doksana_admin_read('${owner}', 'detail', '${versionId}', null);`, 'read_admin_detail'),
        runWithTightLockTimeout(`select public.doksana_admin_read('${owner}', 'audit', null, null);`, 'read_admin_audit'),
        runWithTightLockTimeout(`select public.doksana_admin_dashboard('${owner}', null);`, 'read_admin_dashboard'),
        runWithTightLockTimeout(`select public.doksana_admin_matching_detail('${owner}', '${versionId}');`, 'read_admin_matching'),
        runWithTightLockTimeout(`select public.doksana_operations('${owner}');`, 'read_operations'),
        runWithTightLockTimeout(`select public.doksana_admin_preview('${owner}', '${versionId}', 'Arda Güler');`, 'read_admin_preview'),
      ])
    const elapsedMs = performance.now() - startedAt

    // Kilidi tutan işlem hâlâ uyuyor olmalı; yani hiçbir okuma bu kilidi beklemedi.
    expect(elapsedMs).toBeLessThan(1200)
    expect(JSON.parse(profile)).toEqual({ nickname: null })
    expect(JSON.parse(myRank)).toHaveProperty('eligible')
    expect(JSON.parse(archive).days[0].official_result.total_points).toBe(0)
    expect(JSON.parse(adminStatus)).toEqual({ admin: true })
    expect(JSON.parse(adminList).items.length).toBeGreaterThan(0)
    expect(JSON.parse(adminCalendar).items.length).toBeGreaterThan(0)
    expect(JSON.parse(adminDetail).id).toBe(versionId)
    expect(JSON.parse(adminAudit).items.length).toBeGreaterThan(0)
    expect(JSON.parse(dashboard)).toHaveProperty('totals')
    expect(JSON.parse(matchingDetail).id).toBe(versionId)
    expect(JSON.parse(operations)).toHaveProperty('tasks')
    expect(JSON.parse(preview).outcome).toBe('goal')

    await holding
  })

  it('aktif resmî ve antrenman turları FOR UPDATE ile kilitliyken süre dolmadan doksana_get_round beklemeden anlık durum döner', async () => {
    const official = JSON.parse(db.sql(`select public.doksana_open_round('${owner}');`))
    db.sql(`select public.doksana_start_round('${owner}', '${official.id}', 1);`)

    const practice = JSON.parse(db.sql(`select public.doksana_open_practice('${owner}', '${yesterday}', '${crypto.randomUUID()}');`))
    db.sql(`select public.doksana_start_round('${owner}', '${practice.id}', 1);`)

    const lockApp = 'doksana_round_row_lock'
    const holding = db.sqlAsync(
      `begin;
       select 1 from doksana_game.rounds where id in ('${official.id}', '${practice.id}') order by id for update;
       select 1 from doksana_game.round_questions where round_id in ('${official.id}', '${practice.id}') order by round_id, position for update;
       select pg_sleep(1.5);
       commit;`,
      lockApp,
    )
    await waitForSleep(lockApp)

    const startedAt = performance.now()
    const [officialSnap, practiceSnap] = await Promise.all([
      db.sqlAsync(`begin; set local lock_timeout = '300ms'; select public.doksana_get_round('${owner}', '${official.id}'); commit;`, 'get_official_fast'),
      db.sqlAsync(`begin; set local lock_timeout = '300ms'; select public.doksana_get_round('${owner}', '${practice.id}'); commit;`, 'get_practice_fast'),
    ])
    const elapsedMs = performance.now() - startedAt

    expect(elapsedMs).toBeLessThan(1200)
    expect(JSON.parse(officialSnap).id).toBe(official.id)
    expect(JSON.parse(officialSnap).questions[0].status).toBe('active')
    expect(JSON.parse(practiceSnap).id).toBe(practice.id)
    expect(JSON.parse(practiceSnap).questions[0].status).toBe('active')

    await holding
  })

  it('süre veya gün kapanışı geçtiğinde doksana_get_round ve doksana_archive yine kilitleyip sonucu kalıcı yazar', () => {
    // 1) Aktif sorunun süresi dolmuş antrenman turu (son soru -> practice_results ve archive_summaries yazılmalı).
    const practice = JSON.parse(db.sql(`select public.doksana_open_practice('${owner}', '${yesterday}', '${crypto.randomUUID()}');`))
    for (let position = 1; position <= 4; position++) {
      db.sql(`select public.doksana_start_round('${owner}', '${practice.id}', ${position});
        select public.doksana_answer('${owner}', '${practice.id}', ${position}, gen_random_uuid(), '${allHundred[position - 1]}');`)
    }
    db.sql(`select public.doksana_start_round('${owner}', '${practice.id}', 5);
      update doksana_game.round_questions set started_at = statement_timestamp() - interval '35 seconds',
        deadline = statement_timestamp() - interval '5 seconds'
      where round_id = '${practice.id}' and position = 5;`)

    const practiceState = JSON.parse(db.sql(`select public.doksana_get_round('${owner}', '${practice.id}');`))
    expect(practiceState.status).toBe('completed')
    expect(practiceState.questions[4].status).toBe('expired')
    expect(practiceState.total_points).toBe(400)
    expect(db.sql(`select total_points from doksana_game.practice_results where round_id = '${practice.id}';`)).toBe('400')
    expect(db.sql('select best_points, last_points from doksana_game.archive_summaries;')).toBe('400|400')

    // 2) Kapanış saati geçmiş yarım resmî tur doksana_archive çağrısıyla kapanıp official_results yazmalı.
    const officialYesterday = db.sql(`
      insert into doksana_game.rounds(guest_id, publication_id, closes_at)
      select g.id, p.id, p.closes_at from doksana_game.guests g
      cross join doksana_game.daily_publications p
      where g.session_hash = '${owner}' and p.play_date = '${yesterday}'
      returning id;
    `)
    db.sql(`
      insert into doksana_game.round_questions(round_id, position, question_version_id)
      select r.id, q.position, q.question_version_id from doksana_game.rounds r
      join doksana_game.daily_questions q on q.publication_id = r.publication_id
      where r.id = '${officialYesterday}';
    `)
    const archive = JSON.parse(db.sql(`select public.doksana_archive('${owner}', null);`))
    expect(archive.days[0].official_result.total_points).toBe(0)
    expect(db.sql(`select count(*) from doksana_game.official_results where round_id = '${officialYesterday}';`)).toBe('1')
  })

  it('yeni iç yardımcıların yürütme yetkisi kapalıdır ve yetkisiz çağrılar aynı hata mesajını verir', () => {
    for (const role of ['anon', 'authenticated', 'service_role']) {
      expect(() => db.sql(`set role ${role}; select doksana_game.require_account_read('${owner}');`)).toThrow(/permission denied/)
      expect(() => db.sql(`set role ${role}; select doksana_admin.require_admin_read('${owner}');`)).toThrow(/permission denied/)
    }
    const guestOnly = 'c'.repeat(64)
    expect(() => db.sql(`select public.doksana_profile('${guestOnly}');`)).toThrow(/Hesap girişi gerekli/)
    expect(() => db.sql(`select public.doksana_admin_read('${guestOnly}', 'status', null, null);`)).toThrow(/Hesap girişi gerekli/)

    const nonAdminUser = 'a0000000-0000-4000-8000-000000000002'
    const nonAdmin = JSON.parse(db.sql(`select public.doksana_link_account('${nonAdminUser}', null, null);`)).owner_hash
    expect(() => db.sql(`select public.doksana_admin_read('${nonAdmin}', 'status', null, null);`)).toThrow(/Yönetici yetkisi gerekli/)
    expect(() => db.sql(`select public.doksana_admin_dashboard('${nonAdmin}', null);`)).toThrow(/Yönetici yetkisi gerekli/)
    expect(() => db.sql(`select public.doksana_operations('${nonAdmin}');`)).toThrow(/Yönetici yetkisi gerekli/)
    expect(() => db.sql(`select public.doksana_admin_preview('${nonAdmin}', '${versionId}', 'Arda Güler');`)).toThrow(/Yönetici yetkisi gerekli/)
    expect(() => db.sql(`select public.doksana_admin_matching_detail('${nonAdmin}', '${versionId}');`)).toThrow(/Yönetici yetkisi gerekli/)
  })
})
