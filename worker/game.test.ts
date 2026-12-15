import { beforeEach, afterEach, describe, expect, it, vi } from 'vitest'
import actualApp from './index'
import { parseGameState, parseRoundAnswerReveal } from '../shared/game'

const bindings = { DATABASE_RPC_URL: 'https://db.example.test/rpc', DATABASE_SERVICE_KEY: 'test-only-key', RATE_LIMIT_SECRET: 'r'.repeat(43) }
const app = { request: (url: string, init: RequestInit = {}, env: Record<string, string> = bindings) => actualApp.request(url, { ...init, headers: { 'CF-Connecting-IP': '203.0.113.7', ...init.headers } }, env) }
function stubUpstream(upstream: typeof fetch) { vi.stubGlobal('fetch', (url: string, options: RequestInit) => /doksana_(rate_check|actor_check)$/.test(url) ? Promise.resolve(Response.json({allowed:true,retry_after:0})) : upstream(url, options)) }
const state = { id: '00000000-0000-4000-8000-000000000001', mode: 'official', is_demo: true,
  publication_id: '93000000-0000-4000-8000-000000000001', publication_revision: 1, scoring_version: 'v1',
  play_date: '2026-11-06', status: 'in_progress', opens_at: '2026-11-05T21:00:00Z',
  closes_at: '2026-11-06T21:00:00Z', server_now: '2026-11-06T12:00:00Z', total_points: 0,
  completed_at: null, revision: 0, questions: Array.from({ length: 5 }, (_, index) => ({ position: index + 1,
    status: 'ready', prompt: null, scope_note: null, started_at: null, deadline: null,
    points: 0, revision: 0, answer: null, tier: null, side: null })) }
beforeEach(() => stubUpstream(vi.fn()))
afterEach(() => vi.unstubAllGlobals())

describe('Oyun HTTP sınırı', () => {
  it('yazma isteğinde farklı veya eksik Origin değerini reddeder', async () => {
    const fetcher = vi.fn(); stubUpstream( fetcher)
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
    stubUpstream( fetcher)
    const response = await app.request('https://doksana.example/api/turlar', {
      method: 'POST', headers: { Origin: 'https://doksana.example', 'Content-Type': 'application/json' }, body: '{}',
    }, bindings)
    expect(response.status).toBe(200)
    const cookie = response.headers.get('set-cookie')!
    expect(cookie).toContain('HttpOnly')
    expect(cookie).toContain('Secure')
    expect(cookie).toContain('SameSite=Strict')
    expect(cookie).toContain('Max-Age=2592000')
    const requestBody = JSON.parse(fetcher.mock.calls[0][1].body)
    expect(requestBody.p_hash).toMatch(/^[a-f0-9]{64}$/)
    expect(cookie).not.toContain(requestBody.p_hash)
    expect(await response.json()).toEqual(state)
  })

  it('mevcut misafir çerezini aynı kimlikle kalıcı yeniler; yenilemede yeni oyuncu üretmez', async () => {
    const fetcher = vi.fn().mockImplementation(() => Promise.resolve(Response.json(state)))
    stubUpstream(fetcher)
    const cookie = `__Host-doksana_guest=${'a'.repeat(43)}`
    for (let reload = 0; reload < 2; reload++) {
      const response = await app.request('https://doksana.example/api/turlar', {
        method: 'POST', headers: { Origin: 'https://doksana.example', Cookie: cookie },
      })
      expect(response.status).toBe(200)
      expect(response.headers.get('set-cookie')).toContain(`${cookie};`)
      expect(response.headers.get('set-cookie')).toContain('Max-Age=2592000')
    }
    expect(JSON.parse(fetcher.mock.calls[0][1].body).p_hash)
      .toBe(JSON.parse(fetcher.mock.calls[1][1].body).p_hash)
  })

  it('çerez olmadan tur okumaz ve istemciden puan/oyuncu kimliği kabul etmez', async () => {
    expect((await app.request(`https://doksana.example/api/turlar/${state.id}`, {}, bindings)).status).toBe(401)
    const response = await app.request(`https://doksana.example/api/turlar/${state.id}/cevaplar`, {
      method: 'POST', headers: { Origin: 'https://doksana.example', 'Content-Type': 'application/json',
        Cookie: `__Host-doksana_guest=${'a'.repeat(43)}` },
      body: JSON.stringify({ answer: 'Arda', requestId: crypto.randomUUID(), position: 1, points: 100, player_id: 'other' }),
    }, bindings)
    expect(response.status).toBe(400)
  })

  it('DB hatasını, SQL veya ayrıcalıklı anahtarı istemciye taşımaz', async () => {
    stubUpstream( vi.fn().mockResolvedValue(Response.json({ message: 'SQL private secret' }, { status: 500 })))
    const response = await app.request('https://doksana.example/api/turlar', {
      method: 'POST', headers: { Origin: 'https://doksana.example' },
    }, bindings)
    expect(response.status).toBe(503)
    expect(await response.text()).not.toMatch(/SQL|secret|test-only-key/)
  })

  it('büyük gövdeyi RPC çağırmadan reddeder', async () => {
    const fetcher = vi.fn(); stubUpstream( fetcher)
    const response = await app.request('https://doksana.example/api/turlar', {
      method: 'POST', headers: { Origin: 'https://doksana.example', 'Content-Type': 'application/json' },
      body: JSON.stringify({ oversized: 'x'.repeat(3000) }),
    }, bindings)
    expect(response.status).toBe(413)
    expect(fetcher).not.toHaveBeenCalled()
  })

  it('başlamamış sorunun metnini hatalı RPC yanıtından bile yayımlamaz', async () => {
    stubUpstream( vi.fn().mockResolvedValue(Response.json({ ...state, questions: state.questions.map((q) => q.position === 5 ? { ...q, prompt: 'Gelecek soru' } : q) })))
    const response = await app.request('https://doksana.example/api/turlar', {
      method: 'POST', headers: { Origin: 'https://doksana.example' },
    }, bindings)
    expect(response.status).toBe(503)
    expect(await response.text()).not.toContain('Gelecek soru')
  })

  it('istemciden gün veya yayın sürümü seçmez; soru konumunu 1–5 ile sınırlar', async () => {
    const fetcher = vi.fn(); stubUpstream( fetcher)
    const headers = { Origin: 'https://doksana.example', Cookie: `__Host-doksana_guest=${'a'.repeat(43)}`, 'Content-Type': 'application/json' }
    expect((await app.request('https://doksana.example/api/turlar', { method: 'POST', headers,
      body: JSON.stringify({ play_date: '2026-11-07', publication_id: state.publication_id }) }, bindings)).status).toBe(400)
    for (const position of [0, 6, 1.5, '1']) {
      expect((await app.request(`https://doksana.example/api/turlar/${state.id}/cevaplar`, { method: 'POST', headers,
        body: JSON.stringify({ position, answer: 'Arda', requestId: crypto.randomUUID() }) }, bindings)).status).toBe(400)
    }
    expect(fetcher).not.toHaveBeenCalled()
  })

  it('günün görünümünde yalnız bugünün yayın bilgilerini seçer', async () => {
    const today = { available: true, question_count: 5, ...state, questions: ['gizli'], answer_key: ['gizli'] }
    stubUpstream( vi.fn().mockResolvedValue(Response.json(today)))
    const response = await app.request('https://doksana.example/api/gun/bugun', {}, bindings)
    expect(response.status).toBe(200)
    const value = await response.json()
    expect(value).toMatchObject({ play_date: state.play_date })
    expect(value).not.toHaveProperty('questions')
    expect(value).not.toHaveProperty('answer_key')
    expect((await app.request('https://doksana.example/api/gun/bugun', {}, {})).status).toBe(200)
  })
})


describe('Beşli yanıt sözleşmesi', () => {
  it('eksik soru ve yanlış toplamı güven sınırında reddeder', () => {
    expect(() => parseGameState({ ...state, questions: state.questions.slice(0, 4) })).toThrow()
    expect(() => parseGameState({ ...state, total_points: 100 })).toThrow()
    expect(() => parseGameState({ ...state, status: 'completed', completed_at: state.server_now })).toThrow()
  })
  it('iki aktif soru veya kapanış sonrasına uzayan süreyi reddeder', () => {
    const active = { ...state.questions[0], status: 'active', prompt: 'Sentetik soru',
      scope_note: 'Sentetik kapsam', started_at: state.server_now, deadline: '2026-11-06T12:00:30Z' }
    expect(() => parseGameState({ ...state, questions: [active, { ...active, position: 2 }, ...state.questions.slice(2)] })).toThrow()
    expect(() => parseGameState({ ...state, questions: [{ ...active, deadline: '2026-11-07T12:00:30Z' }, ...state.questions.slice(1)] })).toThrow()
  })
})

it('arşiv turunda günlük kapanış yoktur; soru yine en fazla 30 saniyedir', () => {
  const practice = { ...state, mode: 'practice', closes_at: null }
  expect(parseGameState(practice).mode).toBe('practice')
  expect(() => parseGameState({ ...practice, mode: 'official' })).toThrow()
  expect(() => parseGameState({ ...practice, closes_at: state.closes_at })).toThrow()
  const started = { ...practice, questions: practice.questions.map((q, n) => n ? q : { ...q, status:'active',prompt:'Geçmiş gün sorusu',scope_note:'Sentetik',started_at:'2026-11-07T12:00:00Z',deadline:'2026-11-07T12:00:30Z' }) }
  expect(parseGameState(started).questions[0].status).toBe('active')
  expect(() => parseGameState({ ...started, questions: started.questions.map((q,n)=>n?q:{...q,deadline:'2026-11-07T12:00:31Z'}) })).toThrow()
})

describe('Cevap havuzu HTTP sınırı', () => {
  const reveal = {
    round_id: state.id,
    mode: 'official',
    play_date: state.play_date,
    top_tier_locked: true,
    top_tier_count: 5,
    unlocks_at: state.closes_at,
    server_now: state.server_now,
    questions: Array.from({ length: 5 }, (_, index) => ({
      position: index + 1,
      prompt: `Soru ${index + 1}`,
      player_answer: index === 0 ? 'İlhan Mansız' : null,
      player_tier: index === 0 ? 4 : null,
      top_tier_count: 1,
      answers: [{ display_name: 'İlhan Mansız', tier: 4, points: 80, player_answer: index === 0 }],
    })),
  }
  const cookie = `__Host-doksana_guest=${'a'.repeat(43)}`

  it('oturumsuz isteği 401, geçersiz UUID’yi 400 ve tamamlanmamış turu 403 ile reddeder', async () => {
    expect((await app.request(`https://doksana.example/api/turlar/${state.id}/cevaplar`, {}, bindings)).status).toBe(401)
    expect((await app.request('https://doksana.example/api/turlar/gecersiz/cevaplar', { headers: { Cookie: cookie } }, bindings)).status).toBe(400)

    stubUpstream(vi.fn().mockResolvedValue(Response.json({ message: 'Cevap havuzu yalnız tamamlanan turlarda açılır.' }, { status: 403 })))
    const forbidden = await app.request(`https://doksana.example/api/turlar/${state.id}/cevaplar`, { headers: { Cookie: cookie } }, bindings)
    expect(forbidden.status).toBe(403)
    const body = await forbidden.json() as { error: string }
    expect(body.error).toBe('Tur bulunamadı.')
    expect(JSON.stringify(body)).not.toContain('İlhan Mansız')
  })

  it('geçerli cevap havuzunda scope_note alanını ayıklar ve sızan kilitli 100 puanlık cevabı reddeder', async () => {
    stubUpstream(vi.fn().mockResolvedValue(Response.json({
      ...reveal,
      questions: reveal.questions.map((q) => ({ ...q, scope_note: 'K49 gizli kapsam' })),
    })))
    const ok = await app.request(`https://doksana.example/api/turlar/${state.id}/cevaplar`, { headers: { Cookie: cookie } }, bindings)
    expect(ok.status).toBe(200)
    const parsed = parseRoundAnswerReveal(await ok.json())
    expect(parsed.top_tier_locked).toBe(true)
    expect(JSON.stringify(parsed)).not.toContain('scope_note')

    const leaked = {
      ...reveal,
      questions: reveal.questions.map((q, idx) => idx === 0
        ? { ...q, answers: [{ display_name: 'Gizli 100', tier: 5, points: 100, player_answer: false }, ...q.answers] }
        : q),
    }
    stubUpstream(vi.fn().mockResolvedValue(Response.json(leaked)))
    const blocked = await app.request(`https://doksana.example/api/turlar/${state.id}/cevaplar`, { headers: { Cookie: cookie } }, bindings)
    expect(blocked.status).toBe(503)
    expect(await blocked.text()).not.toContain('Gizli 100')
  })
})
