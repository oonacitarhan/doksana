import { it, expect, vi, afterEach } from 'vitest'
import { config, verifiedUser, exchange } from './provider'
import { Hono } from 'hono'
import type { GameEnv } from './http'
import { randomToken } from './credentials'
afterEach(() => vi.unstubAllGlobals())
const env = { SUPABASE_URL: 'https://project.supabase.co', AUTH_PUBLISHABLE_KEY: 'publishable-test',
  APP_ORIGIN: 'https://doksana.example', SESSION_ENCRYPTION_KEY: randomToken() }
it('OAuth ayarı sabit HTTPS origin ister; açık yerel bayrak dışında HTTP kabul etmez', async () => {
  const app = new Hono<GameEnv>(); app.get('/', (c) => c.json(config(c)))
  expect((await app.request('https://doksana.example/', {}, env)).status).toBe(200)
  expect((await app.request('https://foreign.example/', {}, env)).status).toBe(500)
  expect((await app.request('https://doksana.example/', {}, { ...env, SUPABASE_URL: 'http://project.supabase.co' })).status).toBe(500)
})
it('kullanıcıyı token yanıtından almaz; Auth /user Google kimliği ve UUID doğrular', async () => {
  vi.stubGlobal('fetch', vi.fn().mockResolvedValue(Response.json({ id: 'a0000000-0000-4000-8000-000000000001', identities: [{ provider: 'google' }] })))
  expect(await verifiedUser(env, 'access-test')).toBe('a0000000-0000-4000-8000-000000000001')
  vi.stubGlobal('fetch', vi.fn().mockResolvedValue(Response.json({ id: 'a0000000-0000-4000-8000-000000000001', identities: [{ provider: 'email' }], user_metadata: { provider: 'google' } })))
  await expect(verifiedUser(env, 'access-test')).rejects.toThrow()
})
it('token yanıtından yalnız Supabase erişim/yenileme tokenlarını seçer', async () => {
  vi.stubGlobal('fetch', vi.fn().mockResolvedValue(Response.json({ access_token: 'access-test', refresh_token: 'refresh-test', expires_in: 3600, token_type: 'bearer', provider_token: 'google-secret', user: { id: 'fake' } })))
  expect(await exchange(env, 'pkce', { auth_code: 'code', code_verifier: 'verifier' })).toEqual({ accessToken: 'access-test', refreshToken: 'refresh-test', expiresIn: 3600 })
})
it('workerd destekli manual yönlendirmeyle istek yapar; sağlayıcı yönlendirmesinde tokenı başka adrese taşımaz', async () => {
  const upstream = vi.fn(async (_url: string, init: RequestInit) => {
    if (init.redirect === 'error') throw new TypeError('workerd: redirect error desteklenmez')
    return Response.json({ access_token: 'access-test', refresh_token: 'refresh-test', expires_in: 3600, token_type: 'bearer' })
  })
  vi.stubGlobal('fetch', upstream)
  await expect(exchange(env, 'pkce', { auth_code: 'code', code_verifier: 'verifier' })).resolves.toMatchObject({ accessToken: 'access-test' })
  upstream.mockImplementation(async () => new Response(null, { status: 302, headers: { Location: 'https://evil.example' } }))
  await expect(verifiedUser(env, 'access-test')).rejects.toThrow()
  expect(upstream).toHaveBeenCalledTimes(2)
})
