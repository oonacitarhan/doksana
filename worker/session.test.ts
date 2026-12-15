import { afterEach, expect, it, vi } from 'vitest'
import app from './index'
import { randomToken, seal, tokenHash } from './credentials'

const origin = 'http://127.0.0.1:5173'
const userId = 'a0000000-0000-4000-8000-000000000001'
const ownerHash = 'b'.repeat(64)

function createEnv() {
  return {
    DATABASE_RPC_URL: 'http://127.0.0.1:54321/rpc',
    DATABASE_SERVICE_KEY: 'test-service-key',
    LOCAL_PROTOTYPE: 'true',
    SUPABASE_URL: 'http://127.0.0.1:54322',
    AUTH_PUBLISHABLE_KEY: 'test-publishable',
    APP_ORIGIN: origin,
    SESSION_ENCRYPTION_KEY: randomToken(),
  }
}

async function setupSession(env: ReturnType<typeof createEnv>, accessToken = 'access-token-old', refreshToken = 'refresh-token-old') {
  const cookie = randomToken()
  const hash = await tokenHash(cookie)
  const cipher = await seal(env.SESSION_ENCRYPTION_KEY, `session:${hash}`, { accessToken, refreshToken, expiresIn: 3600 })
  return { cookie, hash, cipher }
}

function callHesap(env: ReturnType<typeof createEnv>, cookie: string) {
  return app.request(`${origin}/api/hesap`, {
    method: 'GET',
    headers: { Origin: origin, Cookie: `doksana_session=${cookie}` },
  }, env)
}

async function flushTimersUntil<T>(promise: Promise<T> | T): Promise<T> {
  let done = false
  let result!: T
  let failure: unknown
  let failed = false
  Promise.resolve(promise).then(
    (value) => { done = true; result = value },
    (error) => { done = true; failed = true; failure = error },
  )
  for (let ticks = 0; !done && ticks < 200; ticks++) {
    await vi.advanceTimersByTimeAsync(50)
  }
  if (!done) throw new Error('Timed out waiting for promise under fake timers')
  if (failed) throw failure
  return result
}

afterEach(() => {
  vi.useRealTimers()
  vi.unstubAllGlobals()
})

it('aynı izolede 5 eşzamanlı istek tek exchange, tek verifiedUser, tek begin_refresh yapar ve 0 polling çağrısı üretir', async () => {
  const env = createEnv()
  const { cookie, hash, cipher } = await setupSession(env)
  let currentCipher = cipher
  let version = 0
  let needsRefresh = true
  let refreshInProgress = false
  const counts: Record<string, number> = {}
  const count = (key: string) => { counts[key] = (counts[key] ?? 0) + 1 }

  vi.stubGlobal('fetch', vi.fn(async (input: string | URL, init?: RequestInit) => {
    const url = String(input)
    const body = init?.body ? JSON.parse(String(init.body)) as Record<string, unknown> : {}
    if (url.endsWith('/doksana_get_session')) {
      count('doksana_get_session')
      return Response.json({ user_id: userId, owner_hash: ownerHash, token_cipher: currentCipher, version, needs_refresh: needsRefresh, refresh_in_progress: refreshInProgress })
    }
    if (url.endsWith('/doksana_begin_refresh')) {
      count('doksana_begin_refresh')
      refreshInProgress = true
      return Response.json({ acquired: true })
    }
    if (url.includes('/auth/v1/token?grant_type=refresh_token')) {
      count('exchange')
      await new Promise((resolve) => setTimeout(resolve, 40))
      return Response.json({ access_token: 'access-token-new', refresh_token: 'refresh-token-new', expires_in: 3600, token_type: 'bearer' })
    }
    if (url.endsWith('/auth/v1/user')) {
      count('verifiedUser')
      return Response.json({ id: userId, identities: [{ provider: 'google' }] })
    }
    if (url.endsWith('/doksana_finish_refresh')) {
      count('doksana_finish_refresh')
      currentCipher = String(body.p_token_cipher)
      version++
      needsRefresh = false
      refreshInProgress = false
      return Response.json({ user_id: userId, owner_hash: ownerHash, token_cipher: currentCipher, version, needs_refresh: false, refresh_in_progress: false })
    }
    if (url.endsWith('/doksana_actor_check')) {
      count('doksana_actor_check')
      return Response.json({ allowed: true, retry_after: 0 })
    }
    throw new Error(`Unexpected fetch: ${url} (${hash})`)
  }))

  const responses = await Promise.all(Array.from({ length: 5 }, () => callHesap(env, cookie)))
  expect(responses.map((r) => r.status)).toEqual([200, 200, 200, 200, 200])
  expect(counts.exchange).toBe(1)
  expect(counts.verifiedUser).toBe(1)
  expect(counts.doksana_begin_refresh).toBe(1)
  expect(counts.doksana_finish_refresh).toBe(1)
  // 5 başlangıç doksana_get_session çağrısı; 0 polling çağrısı ve 0 lider tekrar okuması
  expect(counts.doksana_get_session).toBe(5)
})

it('lider yenilemede doksana_finish_refresh güncel oturumu döner; get_session ve verifiedUser birer kez çağrılır', async () => {
  const env = createEnv()
  const { cookie, cipher } = await setupSession(env)
  const counts: Record<string, number> = {}
  const count = (key: string) => { counts[key] = (counts[key] ?? 0) + 1 }

  vi.stubGlobal('fetch', vi.fn(async (input: string | URL, init?: RequestInit) => {
    const url = String(input)
    const body = init?.body ? JSON.parse(String(init.body)) as Record<string, unknown> : {}
    if (url.endsWith('/doksana_get_session')) {
      count('doksana_get_session')
      return Response.json({ user_id: userId, owner_hash: ownerHash, token_cipher: cipher, version: 0, needs_refresh: true, refresh_in_progress: false })
    }
    if (url.endsWith('/doksana_begin_refresh')) {
      count('doksana_begin_refresh')
      return Response.json({ acquired: true })
    }
    if (url.includes('/auth/v1/token?grant_type=refresh_token')) {
      count('exchange')
      return Response.json({ access_token: 'access-token-new', refresh_token: 'refresh-token-new', expires_in: 3600, token_type: 'bearer' })
    }
    if (url.endsWith('/auth/v1/user')) {
      count('verifiedUser')
      return Response.json({ id: userId, identities: [{ provider: 'google' }] })
    }
    if (url.endsWith('/doksana_finish_refresh')) {
      count('doksana_finish_refresh')
      return Response.json({ user_id: userId, owner_hash: ownerHash, token_cipher: String(body.p_token_cipher), version: 1, needs_refresh: false, refresh_in_progress: false })
    }
    if (url.endsWith('/doksana_actor_check')) {
      count('doksana_actor_check')
      return Response.json({ allowed: true, retry_after: 0 })
    }
    throw new Error(`Unexpected fetch: ${url}`)
  }))

  const response = await callHesap(env, cookie)
  expect(response.status).toBe(200)
  expect(counts.doksana_get_session).toBe(1)
  expect(counts.verifiedUser).toBe(1)
  expect(counts.doksana_finish_refresh).toBe(1)
})

it('izoleler arası bekleyen istek refresh_in_progress sürerken begin_refresh tekrarlamaz ve 12 alt istek altında kalır', async () => {
  vi.useFakeTimers()
  const env = createEnv()
  const { cookie, hash, cipher } = await setupSession(env)
  const freshCipher = await seal(env.SESSION_ENCRYPTION_KEY, `session:${hash}`, { accessToken: 'access-token-fresh', refreshToken: 'refresh-token-fresh', expiresIn: 3600 })
  let polls = 0
  let totalSubrequests = 0
  const counts: Record<string, number> = {}
  const count = (key: string) => { counts[key] = (counts[key] ?? 0) + 1; totalSubrequests++ }

  vi.stubGlobal('fetch', vi.fn(async (input: string | URL) => {
    const url = String(input)
    if (url.endsWith('/doksana_get_session')) {
      count('doksana_get_session')
      polls++
      if (polls <= 4) {
        return Response.json({ user_id: userId, owner_hash: ownerHash, token_cipher: cipher, version: 0, needs_refresh: true, refresh_in_progress: polls > 1 })
      }
      return Response.json({ user_id: userId, owner_hash: ownerHash, token_cipher: freshCipher, version: 1, needs_refresh: false, refresh_in_progress: false })
    }
    if (url.endsWith('/doksana_begin_refresh')) {
      count('doksana_begin_refresh')
      return Response.json({
        acquired: false,
        session: { user_id: userId, owner_hash: ownerHash, token_cipher: cipher, version: 0, needs_refresh: true, refresh_in_progress: true },
      })
    }
    if (url.endsWith('/auth/v1/user')) {
      count('verifiedUser')
      return Response.json({ id: userId, identities: [{ provider: 'google' }] })
    }
    if (url.endsWith('/doksana_actor_check')) {
      count('doksana_actor_check')
      return Response.json({ allowed: true, retry_after: 0 })
    }
    throw new Error(`Unexpected fetch: ${url}`)
  }))

  const response = await flushTimersUntil(callHesap(env, cookie))
  expect(response.status).toBe(200)
  expect(counts.doksana_begin_refresh).toBe(1)
  expect(counts.verifiedUser).toBe(1)
  expect(totalSubrequests).toBeLessThan(12)
})

it('2,5 saniyelik yavaş sağlayıcı yenilemesinde bekleyen istek 2,0 saniyede 503 yerine 200 ile tamamlanır', async () => {
  vi.useFakeTimers()
  const env = createEnv()
  const { cookie, hash, cipher } = await setupSession(env)
  const freshCipher = await seal(env.SESSION_ENCRYPTION_KEY, `session:${hash}`, { accessToken: 'access-token-slow', refreshToken: 'refresh-token-slow', expiresIn: 3600 })
  const startedAt = Date.now()
  let totalSubrequests = 0

  vi.stubGlobal('fetch', vi.fn(async (input: string | URL) => {
    totalSubrequests++
    const url = String(input)
    if (url.endsWith('/doksana_get_session')) {
      const done = Date.now() - startedAt >= 2500
      return Response.json(done
        ? { user_id: userId, owner_hash: ownerHash, token_cipher: freshCipher, version: 1, needs_refresh: false, refresh_in_progress: false }
        : { user_id: userId, owner_hash: ownerHash, token_cipher: cipher, version: 0, needs_refresh: true, refresh_in_progress: true })
    }
    if (url.endsWith('/auth/v1/user')) {
      return Response.json({ id: userId, identities: [{ provider: 'google' }] })
    }
    if (url.endsWith('/doksana_actor_check')) {
      return Response.json({ allowed: true, retry_after: 0 })
    }
    throw new Error(`Unexpected fetch: ${url}`)
  }))

  const response = await flushTimersUntil(callHesap(env, cookie))
  expect(response.status).toBe(200)
  expect(Date.now() - startedAt).toBeGreaterThanOrEqual(2500)
  expect(totalSubrequests).toBeLessThan(12)
})

it('kiralama bırakıldığında bekleyen istek begin_refresh çağrısını yeniden dener ve oturumu yeniler', async () => {
  vi.useFakeTimers()
  const env = createEnv()
  const { cookie, cipher } = await setupSession(env)
  let getCount = 0
  let beginCount = 0

  vi.stubGlobal('fetch', vi.fn(async (input: string | URL, init?: RequestInit) => {
    const url = String(input)
    const body = init?.body ? JSON.parse(String(init.body)) as Record<string, unknown> : {}
    if (url.endsWith('/doksana_get_session')) {
      getCount++
      return Response.json({
        user_id: userId,
        owner_hash: ownerHash,
        token_cipher: cipher,
        version: 0,
        needs_refresh: true,
        refresh_in_progress: getCount === 1,
      })
    }
    if (url.endsWith('/doksana_begin_refresh')) {
      beginCount++
      return Response.json({ acquired: true })
    }
    if (url.includes('/auth/v1/token?grant_type=refresh_token')) {
      return Response.json({ access_token: 'access-token-retry', refresh_token: 'refresh-token-retry', expires_in: 3600, token_type: 'bearer' })
    }
    if (url.endsWith('/auth/v1/user')) {
      return Response.json({ id: userId, identities: [{ provider: 'google' }] })
    }
    if (url.endsWith('/doksana_finish_refresh')) {
      return Response.json({ user_id: userId, owner_hash: ownerHash, token_cipher: String(body.p_token_cipher), version: 1, needs_refresh: false, refresh_in_progress: false })
    }
    if (url.endsWith('/doksana_actor_check')) {
      return Response.json({ allowed: true, retry_after: 0 })
    }
    throw new Error(`Unexpected fetch: ${url}`)
  }))

  const response = await flushTimersUntil(callHesap(env, cookie))
  expect(response.status).toBe(200)
  expect(beginCount).toBe(1)
})

it('geçici ProviderError kiralamayı bırakıp in-flight kaydını temizler; geçersiz ProviderError oturumu silip 401 döner', async () => {
  const env = createEnv()
  const { cookie, cipher } = await setupSession(env)
  let mode: 'transient' | 'ok' | 'invalid' = 'transient'
  let released = 0
  let dropped = 0

  vi.stubGlobal('fetch', vi.fn(async (input: string | URL, init?: RequestInit) => {
    const url = String(input)
    const body = init?.body ? JSON.parse(String(init.body)) as Record<string, unknown> : {}
    if (url.endsWith('/doksana_get_session')) {
      return Response.json({ user_id: userId, owner_hash: ownerHash, token_cipher: cipher, version: 0, needs_refresh: true, refresh_in_progress: false })
    }
    if (url.endsWith('/doksana_begin_refresh')) return Response.json({ acquired: true })
    if (url.includes('/auth/v1/token?grant_type=refresh_token')) {
      if (mode === 'transient') return Response.json({}, { status: 503 })
      if (mode === 'invalid') return Response.json({}, { status: 400 })
      return Response.json({ access_token: 'access-token-ok', refresh_token: 'refresh-token-ok', expires_in: 3600, token_type: 'bearer' })
    }
    if (url.endsWith('/auth/v1/user')) return Response.json({ id: userId, identities: [{ provider: 'google' }] })
    if (url.endsWith('/doksana_finish_refresh')) {
      return Response.json({ user_id: userId, owner_hash: ownerHash, token_cipher: String(body.p_token_cipher), version: 1, needs_refresh: false, refresh_in_progress: false })
    }
    if (url.endsWith('/doksana_release_refresh')) { released++; return new Response(null, { status: 204 }) }
    if (url.endsWith('/doksana_drop_session')) { dropped++; return new Response(null, { status: 204 }) }
    if (url.endsWith('/doksana_actor_check')) return Response.json({ allowed: true, retry_after: 0 })
    throw new Error(`Unexpected fetch: ${url}`)
  }))

  expect((await callHesap(env, cookie)).status).toBe(503)
  expect(released).toBe(1)
  expect(dropped).toBe(0)

  // in-flight haritası temizlendiği için sonraki istek bloklanmadan başarılı olur
  mode = 'ok'
  expect((await callHesap(env, cookie)).status).toBe(200)

  // geçersiz refresh token oturumu düşürür ve 401 döner
  mode = 'invalid'
  expect((await callHesap(env, cookie)).status).toBe(401)
  expect(dropped).toBe(1)
})
