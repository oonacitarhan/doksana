import { afterEach, it, expect, vi } from 'vitest'
import { api } from './api'
import { rpc } from './http'
afterEach(() => vi.unstubAllGlobals())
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
