import { afterEach, it, expect, vi } from 'vitest'
import { api } from './api'
import { queryParam, rpc } from './http'
import { validDay } from '../shared/day'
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
it('queryParam eksik ve geçerli değeri döndürür; bilinmeyen, yinelenen, boş ve geçersiz sorguyu 400 ile reddeder', async () => {
  const message = 'Sorgu tarihi geçersiz.'
  const app = api()
  app.get('/q', (c) => c.json({ day: queryParam(c, 'day', validDay, message) }))
  const missing = await app.request('https://doksana.example/q')
  expect(missing.status).toBe(200)
  expect(await missing.json()).toEqual({ day: null })
  const valid = await app.request('https://doksana.example/q?day=2026-11-06')
  expect(valid.status).toBe(200)
  expect(await valid.json()).toEqual({ day: '2026-11-06' })
  for (const query of ['?other=2026-11-06', '?day=2026-11-06&other=1', '?day=2026-11-06&day=2026-11-07', '?day=', '?day', '?day=2026-02-30']) {
    const response = await app.request(`https://doksana.example/q${query}`)
    expect(response.status).toBe(400)
    expect(await response.json()).toEqual({ error: message })
  }
})
