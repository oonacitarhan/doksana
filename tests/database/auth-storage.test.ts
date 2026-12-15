import { beforeAll, afterAll, beforeEach, it, expect } from 'vitest'
import { createDatabase } from '../../scripts/database'

let db: Awaited<ReturnType<typeof createDatabase>>
const state = 'a'.repeat(64); const browser = 'b'.repeat(64); const rate = 'c'.repeat(64)
const session = 'd'.repeat(64); const user = 'a0000000-0000-4000-8000-000000000001'
const ciphertext = `v1.${'x'.repeat(64)}`
beforeAll(async () => { db = await createDatabase() })
afterAll(() => db?.close())
beforeEach(() => db.sql('truncate doksana_game.guests cascade; truncate doksana_auth.oauth_attempts;'))
const begin = (key = state, nonce = browser, rateKey = rate) => db.sql(`select public.doksana_begin_oauth(
  '${key}', '${nonce}', '${ciphertext}', '${rateKey}', null, '/hesap');`)
function createSession() {
  begin(); db.sql(`select public.doksana_consume_oauth('${state}', '${browser}');`)
  return JSON.parse(db.sql(`select public.doksana_complete_login('${state}', '${browser}', '${user}',
    '${session}', '${ciphertext}', clock_timestamp() + interval '1 hour');`))
}

it('OAuth state ve tarayıcı ispatı eşleşir; verifier tek kez alınır ve DB’den temizlenir', () => {
  begin()
  expect(() => db.sql(`select public.doksana_consume_oauth('${state}', '${'e'.repeat(64)}');`)).toThrow(/Giriş/)
  const consumed = JSON.parse(db.sql(`select public.doksana_consume_oauth('${state}', '${browser}');`))
  expect(consumed.verifier_cipher).toBe(ciphertext)
  expect(db.sql('select verifier_cipher is null from doksana_auth.oauth_attempts;')).toBe('t')
  expect(() => db.sql(`select public.doksana_consume_oauth('${state}', '${browser}');`)).toThrow(/Giriş/)
})

it('süresi biten OAuth state’i ve harici dönüş yolunu reddeder; ortak rate limit DB’dedir', () => {
  begin()
  db.sql("update doksana_auth.oauth_attempts set expires_at = clock_timestamp() - interval '1 second';")
  expect(() => db.sql(`select public.doksana_consume_oauth('${state}', '${browser}');`)).toThrow(/Giriş/)
  expect(() => db.sql(`select public.doksana_begin_oauth('${state}', '${browser}', '${ciphertext}', '${rate}', null, '//baska.example');`)).toThrow()
  db.sql('truncate doksana_auth.oauth_attempts;')
  db.sql(`select public.doksana_begin_oauth(lpad(to_hex(n),64,'0'),'${browser}','${ciphertext}','${rate}',null,'/hesap')from generate_series(0,149)n;`)
  expect(() => begin('f'.repeat(64))).toThrow(/sık/)
})

it('aynı giriş tamamlama tekrarında tek oturum oluşturur; iptal/sona ermede opak token çalışmaz', () => {
  createSession()
  db.sql(`select public.doksana_complete_login('${state}', '${browser}', '${user}', '${session}', '${ciphertext}', clock_timestamp() + interval '1 hour');`)
  expect(db.sql('select count(*) from doksana_auth.sessions;')).toBe('1')
  expect(JSON.parse(db.sql(`select public.doksana_get_session('${session}');`)).user_id).toBe(user)
  db.sql(`select public.doksana_drop_session('${session}', null);`)
  expect(db.sql(`select public.doksana_get_session('${session}');`)).toBe('null')
})

it('iki yenilemeden biri lease alır; eski lease tokenları veya yeni sürümü değiştiremez', async () => {
  createSession()
  expect(() => db.sql(`select public.doksana_finish_refresh('${session}', null, '${user}', '${ciphertext}', now() + interval '1 hour');`)).toThrow(/Oturum/)
  expect(JSON.parse(db.sql(`select public.doksana_begin_refresh('${session}', null, '10000000-0000-4000-8000-000000000003');`)).acquired).toBe(false)
  expect(JSON.parse(db.sql(`select public.doksana_get_session('${session}');`)).refresh_in_progress).toBe(false)
  const leases = ['10000000-0000-4000-8000-000000000001', '10000000-0000-4000-8000-000000000002']
  const values = await Promise.all(leases.map((lease, n) => db.sqlAsync(`select public.doksana_begin_refresh('${session}', 0, '${lease}');`, `refresh_${n}`)))
  const parsed = values.map((value) => JSON.parse(value))
  const acquired = parsed.map((value) => value.acquired)
  expect(acquired.filter(Boolean)).toHaveLength(1)
  const winner = leases[acquired.indexOf(true)]; const loser = leases[acquired.indexOf(false)]
  expect(parsed[acquired.indexOf(false)].session.refresh_in_progress).toBe(true)
  expect(JSON.parse(db.sql(`select public.doksana_get_session('${session}');`)).refresh_in_progress).toBe(true)
  expect(() => db.sql(`select public.doksana_finish_refresh('${session}', '${loser}', '${user}', '${ciphertext}', now() + interval '1 hour');`)).toThrow(/Oturum/)
  const nextCipher = `v1.${'y'.repeat(64)}`
  const finished = JSON.parse(db.sql(`select public.doksana_finish_refresh('${session}', '${winner}', '${user}', '${nextCipher}', now() + interval '1 hour');`))
  expect(finished).toMatchObject({ user_id: user, token_cipher: nextCipher, version: 1, needs_refresh: false, refresh_in_progress: false })
  const stale = JSON.parse(db.sql(`select public.doksana_begin_refresh('${session}', 0, '10000000-0000-4000-8000-000000000004');`))
  expect(stale.acquired).toBe(false)
  expect(stale.session).toMatchObject({ user_id: user, token_cipher: nextCipher, version: 1, needs_refresh: false, refresh_in_progress: false })
  db.sql(`select public.doksana_drop_session('${session}', '${loser}');`)
  expect(JSON.parse(db.sql(`select public.doksana_get_session('${session}');`))).toMatchObject({ version: 1, refresh_in_progress: false })
})

it('Auth sırları ve RPC’ler anonim/hesap rollerine kapalıdır', () => {
  for (const role of ['anon', 'authenticated']) {
    expect(() => db.sql(`set role ${role}; select public.doksana_get_session('${session}');`)).toThrow(/permission denied/)
    expect(() => db.sql(`set role ${role}; select public.doksana_finish_refresh('${session}', null, '${user}', '${ciphertext}', now() + interval '1 hour');`)).toThrow(/permission denied/)
  }
  expect(() => db.sql('set role service_role; select * from doksana_auth.sessions;')).toThrow(/permission denied/)
})
