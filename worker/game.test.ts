import { afterEach, describe, expect, it, vi } from 'vitest'
import app from './index'

const bindings = { DATABASE_RPC_URL: 'https://db.example.test/rpc', DATABASE_SERVICE_KEY: 'test-only-key' }
const state = { id: '00000000-0000-4000-8000-000000000001', mode: 'prototype', status: 'ready', prompt: null,
  scope_note: null, started_at: null, deadline: null, closes_at: '2026-11-06T21:00:00Z',
  server_now: '2026-11-06T12:00:00Z', points: 0, revision: 0, answer: null, tier: null, side: null }
afterEach(() => vi.unstubAllGlobals())

describe('Oyun HTTP sınırı', () => {
  it('yazma isteğinde farklı veya eksik Origin değerini reddeder', async () => {
    const fetcher = vi.fn(); vi.stubGlobal('fetch', fetcher)
    for (const origin of [undefined, 'https://baska.example']) {
      const response = await app.request('https://doksana.example/api/turlar', {
        method: 'POST', headers: origin ? { Origin: origin } : {},
      }, bindings)
      expect(response.status).toBe(403)
    }
    expect(fetcher).not.toHaveBeenCalled()
  })

  it('misafir tokenını HttpOnly/Secure çerezde tutar; DB’ye yalnız özetini gönderir', async () => {
    const fetcher = vi.fn().mockResolvedValue(Response.json({ ...state, answer_key: ['sızmamalı'] }))
    vi.stubGlobal('fetch', fetcher)
    const response = await app.request('https://doksana.example/api/turlar', {
      method: 'POST', headers: { Origin: 'https://doksana.example', 'Content-Type': 'application/json' }, body: '{}',
    }, bindings)
    expect(response.status).toBe(200)
    const cookie = response.headers.get('set-cookie')!
    expect(cookie).toContain('HttpOnly')
    expect(cookie).toContain('Secure')
    expect(cookie).toContain('SameSite=Strict')
    const requestBody = JSON.parse(fetcher.mock.calls[0][1].body)
    expect(requestBody.p_hash).toMatch(/^[a-f0-9]{64}$/)
    expect(cookie).not.toContain(requestBody.p_hash)
    expect(await response.json()).toEqual(state)
  })

  it('çerez olmadan tur okumaz ve istemciden puan/oyuncu kimliği kabul etmez', async () => {
    expect((await app.request(`https://doksana.example/api/turlar/${state.id}`, {}, bindings)).status).toBe(401)
    const response = await app.request(`https://doksana.example/api/turlar/${state.id}/cevaplar`, {
      method: 'POST', headers: { Origin: 'https://doksana.example', 'Content-Type': 'application/json',
        Cookie: `__Host-doksana_guest=${'a'.repeat(43)}` },
      body: JSON.stringify({ answer: 'Arda', requestId: crypto.randomUUID(), points: 100, player_id: 'other' }),
    }, bindings)
    expect(response.status).toBe(400)
  })

  it('DB hatasını, SQL veya ayrıcalıklı anahtarı istemciye taşımaz', async () => {
    vi.stubGlobal('fetch', vi.fn().mockResolvedValue(Response.json({ message: 'SQL private secret' }, { status: 500 })))
    const response = await app.request('https://doksana.example/api/turlar', {
      method: 'POST', headers: { Origin: 'https://doksana.example' },
    }, bindings)
    expect(response.status).toBe(503)
    expect(await response.text()).not.toMatch(/SQL|secret|test-only-key/)
  })

  it('büyük gövdeyi RPC çağırmadan reddeder', async () => {
    const fetcher = vi.fn(); vi.stubGlobal('fetch', fetcher)
    const response = await app.request('https://doksana.example/api/turlar', {
      method: 'POST', headers: { Origin: 'https://doksana.example', 'Content-Type': 'application/json' },
      body: JSON.stringify({ oversized: 'x'.repeat(3000) }),
    }, bindings)
    expect(response.status).toBe(413)
    expect(fetcher).not.toHaveBeenCalled()
  })

  it('başlamamış sorunun metnini hatalı RPC yanıtından bile yayımlamaz', async () => {
    vi.stubGlobal('fetch', vi.fn().mockResolvedValue(Response.json({ ...state, prompt: 'Gelecek soru' })))
    const response = await app.request('https://doksana.example/api/turlar', {
      method: 'POST', headers: { Origin: 'https://doksana.example' },
    }, bindings)
    expect(response.status).toBe(503)
    expect(await response.text()).not.toContain('Gelecek soru')
  })
})
