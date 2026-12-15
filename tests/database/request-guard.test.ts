import { afterAll, beforeAll, beforeEach, it, expect } from 'vitest'
import { createLocalGame } from '../../scripts/local-game'
import { authProvider } from '../helpers/auth-provider'
import app from '../../worker/index'
import { randomToken, tokenHash } from '../../worker/credentials'
import { clearJwksCache } from '../../worker/jwt'

let game: Awaited<ReturnType<typeof createLocalGame>>
let provider: Awaited<ReturnType<typeof authProvider>>
const user = 'a0000000-0000-4000-8000-000000000001'
const origin = 'http://127.0.0.1:5173'
let env: {
  DATABASE_RPC_URL: string
  DATABASE_SERVICE_KEY: string
  LOCAL_PROTOTYPE: string
  RATE_LIMIT_SECRET: string
  SUPABASE_URL: string
  AUTH_PUBLISHABLE_KEY: string
  APP_ORIGIN: string
  SESSION_ENCRYPTION_KEY: string
  AUTH_ADMIN_KEY: string
}

beforeAll(async () => {
  game = await createLocalGame()
  provider = await authProvider()
  env = {
    DATABASE_RPC_URL: game.rpcUrl,
    DATABASE_SERVICE_KEY: game.serviceKey,
    LOCAL_PROTOTYPE: 'true',
    RATE_LIMIT_SECRET: randomToken(),
    SUPABASE_URL: provider.url,
    AUTH_PUBLISHABLE_KEY: 'test-publishable',
    APP_ORIGIN: origin,
    SESSION_ENCRYPTION_KEY: randomToken(),
    AUTH_ADMIN_KEY: 'test-admin',
  }
})
afterAll(async () => { game?.close(); await provider?.close() })
beforeEach(() => {
  clearJwksCache()
  game.db.sql('truncate doksana_game.guests cascade; truncate doksana_auth.oauth_attempts; truncate doksana_ops.rate_buckets;')
})

function device() {
  const cookies = new Map<string, string>()
  return {
    cookies,
    async request(path: string, method = 'GET', body?: string, headers: Record<string, string> = {}) {
      const res = await app.request(`${origin}${path}`, {
        method,
        headers: {
          Origin: origin,
          Cookie: Array.from(cookies, ([k, v]) => `${k}=${v}`).join('; '),
          ...(body ? { 'Content-Type': 'application/json' } : {}),
          ...headers,
        },
        body,
      }, env)
      for (const cookie of res.headers.getSetCookie()) {
        const [pair] = cookie.split(';')
        const [key, value] = pair.split('=')
        if (value) cookies.set(key, value)
        else cookies.delete(key)
      }
      return res
    },
  }
}

async function login(d: ReturnType<typeof device>) {
  const start = await d.request('/api/auth/google', 'POST', 'returnTo=%2F', { 'Content-Type': 'application/x-www-form-urlencoded' })
  expect(start.status).toBe(303)
  const authorize = new URL(start.headers.get('location')!)
  const cb = new URL(authorize.searchParams.get('redirect_to')!)
  cb.searchParams.set('code', provider.code(authorize, user))
  const res = await d.request(cb.pathname + cb.search)
  expect(res.headers.get('location')).toContain('giris=basarili')
}

it('doksana_drop_session veya doksana_request_deletion ile silinen oturum bir sonraki istekte anında 401 döner', async () => {
  const a = device()
  await login(a)
  expect((await a.request('/api/hesap')).status).toBe(200)
  const sessionHash = await tokenHash(a.cookies.get('doksana_session')!)

  // doksana_drop_session sonrası anında 401
  game.db.sql(`select public.doksana_drop_session('${sessionHash}', null);`)
  expect((await a.request('/api/hesap')).status).toBe(401)
  expect((await a.request('/api/turlar', 'POST')).status).toBe(401)

  // Yeniden giriş + doksana_request_deletion sonrası anında 401
  const b = device()
  await login(b)
  expect((await b.request('/api/hesap')).status).toBe(200)
  const ownerHash = game.db.sql(`select g.session_hash from doksana_game.guests g join doksana_auth.accounts a on a.player_id=g.id where a.user_id='${user}';`)
  game.db.sql(`select public.doksana_request_deletion('${ownerHash}');`)
  expect((await b.request('/api/hesap')).status).toBe(401)
  expect((await b.request('/api/turlar', 'POST')).status).toBe(401)
})

it('doksana_request_guard ağ kotasını oturumdan önce denetler, last_seen_at yazımını 1 dakikayla sınırlar ve rolleri korur', async () => {
  const a = device()
  await login(a)
  const sessionHash = await tokenHash(a.cookies.get('doksana_session')!)
  const netBucket = '1'.repeat(64)
  const actorBucket = '2'.repeat(64)

  // last_seen_at 2 dakika geriye çekilince güncellenir, hemen sonraki çağrıda tekrar yazılmaz.
  game.db.sql("update doksana_game.guests set last_seen_at = clock_timestamp() - interval '2 minutes';")
  const ok = JSON.parse(game.db.sql(`select public.doksana_request_guard('${netBucket}', null, '${sessionHash}', null, 'play', '${actorBucket}');`))
  expect(ok.allowed).toBe(true)
  expect(ok.session.user_id).toBe(user)
  const firstSeen = game.db.sql('select last_seen_at from doksana_game.guests limit 1;')
  const second = JSON.parse(game.db.sql(`select public.doksana_request_guard('${netBucket}', null, '${sessionHash}', null, 'play', '${actorBucket}');`))
  expect(second.allowed).toBe(true)
  const secondSeen = game.db.sql('select last_seen_at from doksana_game.guests limit 1;')
  expect(secondSeen).toBe(firstSeen)

  // Ağ kotası dolduğunda oturum dönmez (429).
  game.db.sql(`update doksana_ops.rate_buckets set count = 6000 where bucket = '${netBucket}' and scope = 'network';`)
  const blockedNet = JSON.parse(game.db.sql(`select public.doksana_request_guard('${netBucket}', null, '${sessionHash}', null, 'play', '${actorBucket}');`))
  expect(blockedNet).toMatchObject({ allowed: false, scope: 'network', session: null })
  expect(blockedNet.retry_after).toBeGreaterThan(0)

  // Oyuncu kotası dolduğunda da 429 döner.
  game.db.sql(`update doksana_ops.rate_buckets set count = 1 where bucket = '${netBucket}' and scope = 'network';`)
  game.db.sql(`update doksana_ops.rate_buckets set count = 600 where bucket = '${actorBucket}' and scope = 'play';`)
  const blockedActor = JSON.parse(game.db.sql(`select public.doksana_request_guard('${netBucket}', null, '${sessionHash}', null, 'play', '${actorBucket}');`))
  expect(blockedActor).toMatchObject({ allowed: false, scope: 'play', session: null })
  expect(blockedActor.retry_after).toBeGreaterThan(0)

  // Geçersiz parametreler ve anon/authenticated erişimi reddedilir.
  expect(() => game.db.sql("select public.doksana_request_guard('203.0.113.7');")).toThrow()
  for (const role of ['anon', 'authenticated']) {
    expect(() => game.db.sql(`set role ${role}; select public.doksana_request_guard('${netBucket}');`)).toThrow(/permission denied/)
  }
})
