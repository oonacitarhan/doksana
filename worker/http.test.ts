import { afterEach, it, expect, vi } from 'vitest'
import { api } from './api'
import { isLoopbackHttp, rpc, supabaseHeaders } from './http'
afterEach(() => vi.unstubAllGlobals())
it('isLoopbackHttp yalnız 127.0.0.1 ve localhost HTTP adreslerini kabul eder', () => {
  expect(isLoopbackHttp(new URL('http://127.0.0.1/'))).toBe(true)
  expect(isLoopbackHttp(new URL('http://127.0.0.1:8787/api'))).toBe(true)
  expect(isLoopbackHttp(new URL('http://localhost/'))).toBe(true)
  expect(isLoopbackHttp(new URL('http://localhost:54321/rest/v1/rpc'))).toBe(true)
  expect(isLoopbackHttp(new URL('https://127.0.0.1/'))).toBe(false)
  expect(isLoopbackHttp(new URL('https://localhost/'))).toBe(false)
  expect(isLoopbackHttp(new URL('http://127.0.0.2/'))).toBe(false)
  expect(isLoopbackHttp(new URL('http://doksana.example/'))).toBe(false)
})
it('supabaseHeaders eski anahtarda Bearer ekler, sb_secret_ anahtarında Authorization göndermez', () => {
  expect(supabaseHeaders('legacy-service-role-key')).toEqual({
    'Content-Type': 'application/json',
    apikey: 'legacy-service-role-key',
    Authorization: 'Bearer legacy-service-role-key',
  })
  expect(supabaseHeaders('sb_secret_test-only')).toEqual({
    'Content-Type': 'application/json',
    apikey: 'sb_secret_test-only',
  })
})
it('eski servis anahtarı rpc isteğinde hem apikey hem Bearer başlığıyla gönderilir', async () => {
  const upstream = vi.fn().mockResolvedValue(Response.json({ ok: true }))
  vi.stubGlobal('fetch', upstream)
  const app = api(); app.get('/', async (c) => c.json(await rpc(c, 'doksana_today', {})))
  const env = { DATABASE_RPC_URL: 'https://project.supabase.co/rest/v1/rpc', DATABASE_SERVICE_KEY: 'legacy-service-key' }
  expect((await app.request('https://doksana.example/', {}, env)).status).toBe(200)
  const options = upstream.mock.calls[0][1]
  expect(options.headers).toEqual({
    'Content-Type': 'application/json',
    apikey: 'legacy-service-key',
    Authorization: 'Bearer legacy-service-key',
  })
})
it('yeni Supabase secret anahtarı yalnız apikey başlığındadır; yönlendirmeyi izlemez', async () => {
  const upstream = vi.fn().mockResolvedValue(Response.json({ ok: true }))
  vi.stubGlobal('fetch', upstream)
  const app = api(); app.get('/', async (c) => c.json(await rpc(c, 'doksana_today', {})))
  const env = { DATABASE_RPC_URL: 'https://project.supabase.co/rest/v1/rpc', DATABASE_SERVICE_KEY: 'sb_secret_test-only' }
  expect((await app.request('https://doksana.example/', {}, env)).status).toBe(200)
  const options = upstream.mock.calls[0][1]
  expect(options.headers.apikey).toBe(env.DATABASE_SERVICE_KEY)
  expect(options.headers.Authorization).toBeUndefined()
  expect(options.redirect).toBe('manual')
  upstream.mockResolvedValue(new Response(null, { status: 302, headers: { Location: 'https://evil.example' } }))
  expect((await app.request('https://doksana.example/', {}, env)).status).toBe(503)
  expect(upstream).toHaveBeenCalledTimes(2)
})
