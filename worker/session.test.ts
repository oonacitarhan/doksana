import { afterEach, it, expect, vi } from 'vitest'
import { api } from './api'
import app from './index'
import { randomToken, seal, tokenHash } from './credentials'
import { requiredAccount } from './session'

afterEach(() => vi.unstubAllGlobals())

it('geçerli oturumda hesap özetini döndürür', async () => {
  const token = randomToken()
  const key = randomToken()
  const hash = await tokenHash(token)
  const userId = 'a0000000-0000-4000-8000-000000000001'
  const ownerHash = 'b'.repeat(64)
  const cipher = await seal(key, `session:${hash}`, {
    accessToken: 'valid-access-token',
    refreshToken: 'valid-refresh-token',
    expiresIn: 3600,
  })
  const upstream = vi.fn(async (url: string) => {
    if (url.endsWith('doksana_get_session')) {
      return Response.json({ user_id: userId, owner_hash: ownerHash, token_cipher: cipher, version: 0, needs_refresh: false })
    }
    if (url.endsWith('/auth/v1/user')) {
      return Response.json({ id: userId, identities: [{ provider: 'google' }] })
    }
    if (url.endsWith('doksana_actor_check')) {
      return Response.json({ allowed: true, retry_after: 0 })
    }
    return new Response(null, { status: 404 })
  })
  vi.stubGlobal('fetch', upstream)

  const app = api()
  app.get('/api/protected', async (c) => c.json({ owner: await requiredAccount(c) }))
  const env = {
    DATABASE_RPC_URL: 'http://127.0.0.1:54321/rest/v1/rpc',
    DATABASE_SERVICE_KEY: 'sb_secret_test-only',
    LOCAL_PROTOTYPE: 'true',
    SUPABASE_URL: 'http://127.0.0.1:54322',
    AUTH_PUBLISHABLE_KEY: 'test-publishable',
    APP_ORIGIN: 'http://127.0.0.1:5173',
    SESSION_ENCRYPTION_KEY: key,
  }

  const res = await app.request('http://127.0.0.1:5173/api/protected', { headers: { Cookie: `doksana_session=${token}` } }, env)
  expect(res.status).toBe(200)
  expect(await res.json()).toEqual({ owner: ownerHash })
})

it('oturum yoksa varsayılan ve özel 401 mesajlarıyla hata fırlatır', async () => {
  const app = api()
  app.get('/api/default', async (c) => c.json({ owner: await requiredAccount(c) }))
  app.get('/api/custom', async (c) => c.json({ owner: await requiredAccount(c, 'Arşiv için Google ile giriş yapın.') }))
  const env = { LOCAL_PROTOTYPE: 'true' }

  const defaultRes = await app.request('http://127.0.0.1:5173/api/default', {}, env)
  expect(defaultRes.status).toBe(401)
  expect(await defaultRes.json()).toEqual({ error: 'Google ile giriş yapın.' })

  const customRes = await app.request('http://127.0.0.1:5173/api/custom', {}, env)
  expect(customRes.status).toBe(401)
  expect(await customRes.json()).toEqual({ error: 'Arşiv için Google ile giriş yapın.' })
})

it('korumalı uç noktalar beklenen 401 mesajlarını ve doğrulama sırasını korur', async () => {
  const origin = 'http://127.0.0.1:5173'
  const baseEnv = { LOCAL_PROTOTYPE: 'true' }
  const deletionEnv = {
    LOCAL_PROTOTYPE: 'true',
    SUPABASE_URL: 'http://127.0.0.1:54322',
    DATABASE_RPC_URL: 'http://127.0.0.1:54321/rest/v1/rpc',
    AUTH_ADMIN_KEY: 'sb_secret_admin',
  }
  const postHeaders = { Origin: origin, 'Content-Type': 'application/json' }

  const checks: Array<[string, RequestInit, Record<string, string>, number, string]> = [
    ['/api/yonetim/sorular', {}, baseEnv, 401, 'Google ile giriş yapın.'],
    ['/api/arsiv', {}, baseEnv, 401, 'Arşiv için Google ile giriş yapın.'],
    ['/api/arsiv/2026-11-05/turlar', { method: 'POST', headers: postHeaders, body: '{}' }, baseEnv, 401, 'Arşiv için Google ile giriş yapın.'],
    ['/api/profil', {}, baseEnv, 401, 'Google ile giriş yapın.'],
    ['/api/profil/takma-ad', { method: 'POST', headers: postHeaders, body: '{}' }, baseEnv, 401, 'Google ile giriş yapın.'],
    ['/api/siralama/ben', {}, baseEnv, 401, 'Google ile giriş yapın.'],
    ['/api/hesap/silme', {}, baseEnv, 401, 'Google ile giriş gerekli.'],
    ['/api/hesap/silme', { method: 'POST', headers: postHeaders, body: JSON.stringify({ confirmation: 'YANLIŞ' }) }, baseEnv, 400, 'Silme onayı geçersiz.'],
    ['/api/hesap/silme', { method: 'POST', headers: postHeaders, body: JSON.stringify({ confirmation: 'HESABIMI SİL' }) }, baseEnv, 503, 'Hesap silme bağlantısı henüz hazır değil.'],
    ['/api/hesap/silme', { method: 'POST', headers: postHeaders, body: JSON.stringify({ confirmation: 'HESABIMI SİL' }) }, deletionEnv, 401, 'Google ile giriş gerekli.'],
  ]

  for (const [path, init, env, status, error] of checks) {
    const res = await app.request(origin + path, init, env)
    expect(res.status, path).toBe(status)
    expect(await res.json(), path).toEqual({ error })
  }
})
