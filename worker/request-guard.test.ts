import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest'
import app from './index'
import { randomToken, seal, tokenHash } from './credentials'
import { clearJwksCache } from './jwt'

const origin = 'https://doksana.example'
const userId = 'a0000000-0000-4000-8000-000000000001'
const roundId = '00000000-0000-4000-8000-000000000001'
const ownerHash = 'b'.repeat(64)
const sessionCookieToken = 's'.repeat(43)
const guestCookieToken = 'g'.repeat(43)
const encryptionKey = randomToken()

const env = {
  DATABASE_RPC_URL: 'https://project.supabase.co/rest/v1/rpc',
  DATABASE_SERVICE_KEY: 'sb_secret_test',
  RATE_LIMIT_SECRET: 'r'.repeat(43),
  SUPABASE_URL: 'https://project.supabase.co',
  AUTH_PUBLISHABLE_KEY: 'publishable-test',
  APP_ORIGIN: origin,
  SESSION_ENCRYPTION_KEY: encryptionKey,
  AUTH_ADMIN_KEY: 'sb_secret_admin',
}

const b64url = (data: Uint8Array | string) => Buffer.from(data).toString('base64url')

async function makeEcKey(kid: string) {
  const pair = await crypto.subtle.generateKey({ name: 'ECDSA', namedCurve: 'P-256' }, true, ['sign', 'verify']) as CryptoKeyPair
  const pub = await crypto.subtle.exportKey('jwk', pair.publicKey)
  return { kid, privateKey: pair.privateKey, jwk: { ...pub, kid, alg: 'ES256', use: 'sig' } }
}

async function signJwt(key: CryptoKey, kid: string, overrides: Record<string, unknown> = {}) {
  const now = Math.floor(Date.now() / 1000)
  const header = b64url(JSON.stringify({ alg: 'ES256', typ: 'JWT', kid }))
  const payload = b64url(JSON.stringify({
    sub: userId,
    iss: `${env.SUPABASE_URL}/auth/v1`,
    aud: 'authenticated',
    iat: now,
    exp: now + 3600,
    ...overrides,
  }))
  const sig = new Uint8Array(await crypto.subtle.sign(
    { name: 'ECDSA', hash: 'SHA-256' },
    key,
    new TextEncoder().encode(`${header}.${payload}`),
  ))
  return `${header}.${payload}.${b64url(sig)}`
}

const gameState = {
  id: roundId,
  mode: 'official',
  is_demo: true,
  publication_id: '93000000-0000-4000-8000-000000000001',
  publication_revision: 1,
  scoring_version: 'v1',
  play_date: '2026-11-06',
  status: 'in_progress',
  opens_at: '2026-11-05T21:00:00Z',
  closes_at: '2026-11-06T21:00:00Z',
  server_now: '2026-11-06T12:00:00Z',
  total_points: 0,
  completed_at: null,
  revision: 0,
  questions: Array.from({ length: 5 }, (_, index) => ({
    position: index + 1,
    status: index === 0 ? 'active' : 'ready',
    prompt: index === 0 ? 'Soru 1' : null,
    scope_note: index === 0 ? 'Kapsam' : null,
    started_at: index === 0 ? '2026-11-06T12:00:00Z' : null,
    deadline: index === 0 ? '2026-11-06T12:00:30Z' : null,
    points: 0,
    revision: 0,
    answer: null,
    tier: null,
    side: null,
  })),
}

const answerResponse = { outcome: 'wrong', duplicate: false, state: gameState }

async function makeSealedSession(accessToken: string) {
  const hash = await tokenHash(sessionCookieToken)
  const cipher = await seal(encryptionKey, `session:${hash}`, {
    accessToken,
    refreshToken: 'refresh-token-value',
    expiresIn: 3600,
  })
  return {
    user_id: userId,
    owner_hash: ownerHash,
    token_cipher: cipher,
    version: 0,
    needs_refresh: false,
  }
}

function answerRequest(cookie: string, headers: Record<string, string> = {}, customEnv: Record<string, string | undefined> = env) {
  return app.request(`${origin}/api/turlar/${roundId}/cevaplar`, {
    method: 'POST',
    headers: {
      Origin: origin,
      'CF-Connecting-IP': '203.0.113.7',
      'Content-Type': 'application/json',
      Cookie: cookie,
      ...headers,
    },
    body: JSON.stringify({ answer: 'Arda', position: 1, requestId: crypto.randomUUID() }),
  }, customEnv)
}

beforeEach(() => clearJwksCache())
afterEach(() => vi.unstubAllGlobals())

describe('Birleştirilmiş istek koruması (doksana_request_guard) ve yerel JWT', () => {
  it('oturum açmış oyuncuda POST /api/turlar/:id/cevaplar kararlı durumda tam 2 fetch çağrısı yapar', async () => {
    const key = await makeEcKey('k1')
    const jwt = await signJwt(key.privateKey, 'k1')
    const session = await makeSealedSession(jwt)

    const upstream = vi.fn(async (url: string) => {
      if (url.endsWith('/.well-known/jwks.json')) return Response.json({ keys: [key.jwk] })
      if (url.endsWith('/doksana_request_guard')) return Response.json({ allowed: true, retry_after: 0, session })
      if (url.endsWith('/doksana_answer')) return Response.json(answerResponse)
      throw new Error(`Beklenmeyen dış çağrı: ${url}`)
    })
    vi.stubGlobal('fetch', upstream)

    // İlk istek JWKS önbelleğini ısıtır (guard + jwks + answer = 3).
    const first = await answerRequest(`__Host-doksana_session=${sessionCookieToken}`)
    expect(first.status).toBe(200)
    expect(upstream).toHaveBeenCalledTimes(3)

    // Kararlı durumda tam 2 dış çağrı: doksana_request_guard + doksana_answer.
    upstream.mockClear()
    const steady = await answerRequest(`__Host-doksana_session=${sessionCookieToken}`)
    expect(steady.status).toBe(200)
    expect(upstream).toHaveBeenCalledTimes(2)
    expect(upstream.mock.calls.map(([url]) => String(url).split('/').at(-1))).toEqual([
      'doksana_request_guard',
      'doksana_answer',
    ])
  })

  it('misafir oyuncuda POST /api/turlar/:id/cevaplar tam 2 fetch çağrısı yapar', async () => {
    const upstream = vi.fn(async (url: string) => {
      if (url.endsWith('/doksana_request_guard')) return Response.json({ allowed: true, retry_after: 0, session: null })
      if (url.endsWith('/doksana_answer')) return Response.json(answerResponse)
      throw new Error(`Beklenmeyen dış çağrı: ${url}`)
    })
    vi.stubGlobal('fetch', upstream)

    const response = await answerRequest(`__Host-doksana_guest=${guestCookieToken}`)
    expect(response.status).toBe(200)
    expect(upstream).toHaveBeenCalledTimes(2)
    expect(upstream.mock.calls.map(([url]) => String(url).split('/').at(-1))).toEqual([
      'doksana_request_guard',
      'doksana_answer',
    ])
  })

  it('süresi dolmuş, tahrif edilmiş veya sub uyuşmayan JWT iş RPC çağrılmadan yerel 401 ile reddedilir; anahtar rotasyonu tek JWKS yenilemesi yapar', async () => {
    const key1 = await makeEcKey('k1')
    const key2 = await makeEcKey('k2')
    let jwks = [key1.jwk]
    let currentSession = await makeSealedSession(await signJwt(key1.privateKey, 'k1'))

    const upstream = vi.fn(async (url: string) => {
      if (url.endsWith('/.well-known/jwks.json')) return Response.json({ keys: jwks })
      if (url.endsWith('/doksana_request_guard')) return Response.json({ allowed: true, retry_after: 0, session: currentSession })
      if (url.endsWith('/doksana_answer')) return Response.json(answerResponse)
      throw new Error(`Beklenmeyen dış çağrı: ${url}`)
    })
    vi.stubGlobal('fetch', upstream)

    // Önbelleği ısıt.
    expect((await answerRequest(`__Host-doksana_session=${sessionCookieToken}`)).status).toBe(200)
    upstream.mockClear()

    // Süresi dolmuş JWT.
    currentSession = await makeSealedSession(await signJwt(key1.privateKey, 'k1', { exp: Math.floor(Date.now() / 1000) - 10 }))
    expect((await answerRequest(`__Host-doksana_session=${sessionCookieToken}`)).status).toBe(401)
    expect(upstream.mock.calls.some(([url]) => String(url).endsWith('/doksana_answer'))).toBe(false)

    // Tahrif edilmiş JWT.
    const good = await signJwt(key1.privateKey, 'k1')
    const [h, p, s] = good.split('.')
    currentSession = await makeSealedSession(`${h}.${p}.${s.slice(0, -2)}ZZ`)
    expect((await answerRequest(`__Host-doksana_session=${sessionCookieToken}`)).status).toBe(401)
    expect(upstream.mock.calls.some(([url]) => String(url).endsWith('/doksana_answer'))).toBe(false)

    // Mismatched sub JWT.
    currentSession = await makeSealedSession(await signJwt(key1.privateKey, 'k1', { sub: 'a0000000-0000-4000-8000-000000000099' }))
    expect((await answerRequest(`__Host-doksana_session=${sessionCookieToken}`)).status).toBe(401)
    expect(upstream.mock.calls.some(([url]) => String(url).endsWith('/doksana_answer'))).toBe(false)

    // Anahtar rotasyonu: tek JWKS yenilemesi ile başarılı olur, sonraki istekte yeniden 2 çağrıya iner.
    upstream.mockClear()
    jwks = [key2.jwk]
    currentSession = await makeSealedSession(await signJwt(key2.privateKey, 'k2'))
    expect((await answerRequest(`__Host-doksana_session=${sessionCookieToken}`)).status).toBe(200)
    expect(upstream.mock.calls.filter(([url]) => String(url).endsWith('/.well-known/jwks.json'))).toHaveLength(1)

    upstream.mockClear()
    expect((await answerRequest(`__Host-doksana_session=${sessionCookieToken}`)).status).toBe(200)
    expect(upstream).toHaveBeenCalledTimes(2)
  })

  it('eksik RATE_LIMIT_SECRET, eksik CF-Connecting-IP, CF-Worker veya başarısız guard RPC durumunda fail-closed davranır ve doksana_answer çağırmaz', async () => {
    const upstream = vi.fn(async (url: string) => {
      if (url.endsWith('/doksana_request_guard')) return new Response('boom', { status: 500 })
      if (url.endsWith('/doksana_answer')) return Response.json(answerResponse)
      return new Response('', { status: 500 })
    })
    vi.stubGlobal('fetch', upstream)

    // Eksik RATE_LIMIT_SECRET -> 503
    expect((await answerRequest(`__Host-doksana_guest=${guestCookieToken}`, {}, { ...env, RATE_LIMIT_SECRET: undefined })).status).toBe(503)
    // Eksik CF-Connecting-IP -> 503
    expect((await app.request(`${origin}/api/turlar/${roundId}/cevaplar`, {
      method: 'POST',
      headers: { Origin: origin, 'Content-Type': 'application/json', Cookie: `__Host-doksana_guest=${guestCookieToken}` },
      body: JSON.stringify({ answer: 'Arda', position: 1, requestId: crypto.randomUUID() }),
    }, env)).status).toBe(503)
    // CF-Worker var -> 403
    expect((await answerRequest(`__Host-doksana_guest=${guestCookieToken}`, { 'CF-Worker': 'other.example' })).status).toBe(403)
    expect(upstream).not.toHaveBeenCalled()

    // Başarısız guard RPC -> 503 ve doksana_answer çağrılmaz
    expect((await answerRequest(`__Host-doksana_guest=${guestCookieToken}`)).status).toBe(503)
    expect(upstream.mock.calls.map(([url]) => String(url).split('/').at(-1))).toEqual(['doksana_request_guard'])
  })

  it('kimliksiz uç noktalar ve OAuth uç noktaları tek guard RPC kullanır', async () => {
    const upstream = vi.fn(async (url: string, _init?: RequestInit) => {
      void _init
      if (url.endsWith('/doksana_request_guard')) return Response.json({ allowed: true, retry_after: 0, session: null })
      if (url.endsWith('/doksana_today')) return Response.json({ available: false })
      if (url.endsWith('/doksana_begin_oauth')) return Response.json({ expires_at: new Date(Date.now() + 600_000).toISOString() })
      throw new Error(`Beklenmeyen dış çağrı: ${url}`)
    })
    vi.stubGlobal('fetch', upstream)

    const todayRes = await app.request(`${origin}/api/gun/bugun`, { headers: { 'CF-Connecting-IP': '203.0.113.7' } }, env)
    expect(todayRes.status).toBe(200)
    expect(upstream.mock.calls.map(([url]) => String(url).split('/').at(-1))).toEqual(['doksana_request_guard', 'doksana_today'])
    const todayParams = JSON.parse(String(upstream.mock.calls[0][1]?.body))
    expect(todayParams.p_network_bucket).toMatch(/^[a-f0-9]{64}$/)
    expect(todayParams.p_login_bucket).toBeNull()

    upstream.mockClear()
    const oauthRes = await app.request(`${origin}/api/auth/google`, {
      method: 'POST',
      headers: { Origin: origin, 'CF-Connecting-IP': '203.0.113.7', 'Content-Type': 'application/x-www-form-urlencoded' },
      body: 'returnTo=%2F',
    }, env)
    expect(oauthRes.status).toBe(303)
    expect(upstream.mock.calls.map(([url]) => String(url).split('/').at(-1))).toEqual(['doksana_request_guard', 'doksana_begin_oauth'])
    const oauthParams = JSON.parse(String(upstream.mock.calls[0][1]?.body))
    expect(oauthParams.p_network_bucket).toMatch(/^[a-f0-9]{64}$/)
    expect(oauthParams.p_login_bucket).toMatch(/^[a-f0-9]{64}$/)
  })

  it('hesap silme ve yönetim mutasyonlarında canlı /auth/v1/user doğrulamasını korur', async () => {
    const key = await makeEcKey('k1')
    const jwt = await signJwt(key.privateKey, 'k1')
    const session = await makeSealedSession(jwt)

    const upstream = vi.fn(async (url: string) => {
      if (url.endsWith('/doksana_request_guard')) return Response.json({ allowed: true, retry_after: 0, session })
      if (url.endsWith('/auth/v1/user')) return Response.json({ id: userId, identities: [{ provider: 'google' }] })
      if (url.endsWith('/doksana_request_deletion')) return Response.json({ job: crypto.randomUUID() })
      if (url.endsWith('/doksana_admin_command')) return Response.json({ id: crypto.randomUUID(), editor_revision: 1 })
      throw new Error(`Beklenmeyen dış çağrı: ${url}`)
    })
    vi.stubGlobal('fetch', upstream)

    const delRes = await app.request(`${origin}/api/hesap/silme`, {
      method: 'POST',
      headers: {
        Origin: origin,
        'CF-Connecting-IP': '203.0.113.7',
        'Content-Type': 'application/json',
        Cookie: `__Host-doksana_session=${sessionCookieToken}`,
      },
      body: JSON.stringify({ confirmation: 'HESABIMI SİL' }),
    }, env)
    expect(delRes.status).toBe(202)
    expect(upstream.mock.calls.some(([url]) => String(url).endsWith('/auth/v1/user'))).toBe(true)

    upstream.mockClear()
    const adminRes = await app.request(`${origin}/api/yonetim/komut`, {
      method: 'POST',
      headers: {
        Origin: origin,
        'CF-Connecting-IP': '203.0.113.7',
        'Content-Type': 'application/json',
        Cookie: `__Host-doksana_session=${sessionCookieToken}`,
      },
      body: JSON.stringify({
        requestId: crypto.randomUUID(),
        action: 'create',
        payload: { key: 'Q99', topic: 'Konu', pool_group: 'primary', prompt: 'Soru', scope_note: 'Kapsam', reason: 'Test' },
      }),
    }, env)
    expect(adminRes.status).toBe(200)
    expect(upstream.mock.calls.some(([url]) => String(url).endsWith('/auth/v1/user'))).toBe(true)
  })
})
