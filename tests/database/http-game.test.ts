import { afterAll, afterEach, beforeAll, describe, expect, it, vi } from 'vitest'
import { createLocalGame } from '../../scripts/local-game'
import actualApp from '../../worker/index'
const app = { request: (url: string, init: RequestInit = {}, env: Parameters<typeof actualApp.request>[2]) => actualApp.request(url, { ...init, headers: { 'CF-Connecting-IP': '203.0.113.7', ...init.headers } }, env) }

let game: Awaited<ReturnType<typeof createLocalGame>>
beforeAll(async () => { game = await createLocalGame() })
afterAll(() => game?.close())
afterEach(() => vi.unstubAllGlobals())

describe('Hono → gerçek PostgREST → PostgreSQL', () => {
  it('çerezli yanlış→doğru akışında yenileme ve tekrarı korur; RPC anonim çağrılamaz', async () => {
    const env = { DATABASE_RPC_URL: game.rpcUrl, DATABASE_SERVICE_KEY: game.serviceKey, LOCAL_PROTOTYPE: 'true', RATE_LIMIT_SECRET: 'r'.repeat(43) }
    const origin = 'https://doksana.example'
    const create = await app.request(`${origin}/api/turlar`, {
      method: 'POST', headers: { Origin: origin },
    }, env)
    expect(create.status).toBe(200)
    expect(create.headers.get('set-cookie')).toContain('Max-Age=2592000')
    const ready = await create.json()
    const cookie = create.headers.get('set-cookie')!.split(';')[0]
    const headers = { Origin: origin, Cookie: cookie, 'Content-Type': 'application/json' }
    const started = await (await app.request(`${origin}/api/turlar/${ready.id}/sorular/1/baslat`, { method: 'POST', headers }, env)).json()
    const again = await (await app.request(`${origin}/api/turlar`, { method: 'POST', headers }, env)).json()
    expect(again.id).toBe(ready.id)
    expect(again.questions[0].deadline).toBe(started.questions[0].deadline)
    const requestId = crypto.randomUUID()
    const send = (answer: string, id: string) => app.request(`${origin}/api/turlar/${ready.id}/cevaplar`, {
      method: 'POST', headers, body: JSON.stringify({ answer, position: 1, requestId: id }),
    }, env)
    expect((await (await send('Yanlış', crypto.randomUUID())).json()).outcome).toBe('wrong')
    const goal = await (await send('Arda Guler', requestId)).json()
    expect(goal.state.questions[0].status).toBe('goal')
    expect(goal.state.total_points).toBe(100)
    expect((await (await send('Arda Guler', requestId)).json()).duplicate).toBe(true)
    const anonymous = await fetch(`${game.rpcUrl}/doksana_open_round`, {
      method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ p_hash: 'a'.repeat(64) }),
    })
    expect(anonymous.ok).toBe(false)
  })

  it('DB golü yazdıktan sonra yanıt kaybolursa aynı istekle önceki sonucu döndürür', async () => {
    const env = { DATABASE_RPC_URL: game.rpcUrl, DATABASE_SERVICE_KEY: game.serviceKey, LOCAL_PROTOTYPE: 'true', RATE_LIMIT_SECRET: 'r'.repeat(43) }
    const origin = 'https://doksana.example'
    const create = await app.request(`${origin}/api/turlar`, { method: 'POST', headers: { Origin: origin } }, env)
    const round = await create.json()
    const headers = { Origin: origin, Cookie: create.headers.get('set-cookie')!.split(';')[0], 'Content-Type': 'application/json' }
    await app.request(`${origin}/api/turlar/${round.id}/sorular/1/baslat`, { method: 'POST', headers }, env)
    const realFetch = globalThis.fetch
    let loseResponse = true
    vi.stubGlobal('fetch', async (...args: Parameters<typeof fetch>) => {
      const response = await realFetch(...args)
      if (String(args[0]).endsWith('/doksana_answer') && loseResponse) {
        loseResponse = false
        throw new Error('Test: yanıt kayboldu.')
      }
      return response
    })
    const body = JSON.stringify({ answer: 'İlhan Mansız', position: 1, requestId: crypto.randomUUID() })
    const send = () => app.request(`${origin}/api/turlar/${round.id}/cevaplar`, { method: 'POST', headers, body }, env)
    expect((await send()).status).toBe(503)
    const retry = await (await send()).json()
    expect(retry.duplicate).toBe(true)
    expect(retry.state.questions[0].status).toBe('goal')
    expect(retry.state.total_points).toBe(80)
    expect(game.db.sql(`select count(*) from doksana_game.submissions where round_id = '${round.id}';`)).toBe('1')
  })

  it('iki sekme aynı beşliyi sürdürür; eski soruya cevap yeni soruya yazılmaz ve sonuç 500 olur', async () => {
    const env = { DATABASE_RPC_URL: game.rpcUrl, DATABASE_SERVICE_KEY: game.serviceKey, LOCAL_PROTOTYPE: 'true', RATE_LIMIT_SECRET: 'r'.repeat(43) }
    const origin = 'https://doksana.example'
    const create = await app.request(`${origin}/api/turlar`, { method: 'POST', headers: { Origin: origin } }, env)
    const round = await create.json()
    const headers = { Origin: origin, Cookie: create.headers.get('set-cookie')!.split(';')[0], 'Content-Type': 'application/json' }
    const path = `${origin}/api/turlar/${round.id}`
    const firstView = await (await app.request(`${path}/sonuc`, { headers }, env)).json()
    expect(firstView.questions.every((q: { prompt: unknown }) => q.prompt === null)).toBe(true)
    for (const [index, answer] of ['Arda Güler', 'Rüştü Reçber', 'İlhan Mansız', 'Arda Turan', 'Arda Güler'].entries()) {
      const position = index + 1
      const startPath = `${path}/sorular/${position}/baslat`
      const first = await (await app.request(startPath, { method: 'POST', headers }, env)).json()
      const secondTab = await (await app.request(startPath, { method: 'POST', headers }, env)).json()
      expect(secondTab.questions[index].deadline).toBe(first.questions[index].deadline)
      if (position > 1) {
        const stale = await (await app.request(`${path}/cevaplar`, { method: 'POST', headers,
          body: JSON.stringify({ answer, position: position - 1, requestId: crypto.randomUUID() }) }, env)).json()
        expect(stale.state.questions[index].status).toBe('active')
        expect(stale.state.total_points).toBe(index * 100)
      }
      const result = await app.request(`${path}/cevaplar`, { method: 'POST', headers,
        body: JSON.stringify({ answer, position, requestId: crypto.randomUUID() }) }, env)
      expect(result.status).toBe(200)
    }
    const result = await (await app.request(`${path}/sonuc`, { headers }, env)).json()
    expect(result.status).toBe('completed')
    expect(result.total_points).toBe(500)
    const reopened = await app.request(`${origin}/api/turlar`, { method: 'POST', headers }, env)
    expect(reopened.status).toBe(200)
    const reloaded = await reopened.json()
    expect(reloaded.id).toBe(round.id)
    expect(reloaded.status).toBe('completed')
    expect(reloaded.total_points).toBe(500)
    expect(reloaded.questions).toEqual(result.questions)
    expect(game.db.sql(`select count(*) from doksana_game.rounds where guest_id=(select guest_id from doksana_game.rounds where id='${round.id}') and mode='official';`)).toBe('1')
    expect((await app.request(`${path}/sonuc`, {
      headers: { Cookie: `__Host-doksana_guest=${'x'.repeat(43)}` },
    }, env)).status).toBe(403)
  })

  it('bağlantı veya bugünün yayını yoksa çerez ve yetim misafir yazmadan { available: false } döndürür; gerçek DB hatasında 503 verir', async () => {
    const env = { DATABASE_RPC_URL: game.rpcUrl, DATABASE_SERVICE_KEY: game.serviceKey, LOCAL_PROTOTYPE: 'true', RATE_LIMIT_SECRET: 'r'.repeat(43) }
    const origin = 'https://doksana.example'

    const missingBindings = await app.request(`${origin}/api/turlar`, { method: 'POST', headers: { Origin: origin } }, {})
    expect(missingBindings.status).toBe(200)
    expect(missingBindings.headers.get('set-cookie')).toBeNull()
    expect(await missingBindings.json()).toEqual({ available: false })

    const guestsBefore = game.db.sql('select count(*) from doksana_game.guests;')
    game.db.sql(`alter table doksana_game.daily_publications disable trigger guard_daily_publication;
      update doksana_game.daily_publications set status = 'draft', published_at = null where play_date = (clock_timestamp() at time zone 'Europe/Istanbul')::date;`)
    try {
      const unavailable = await app.request(`${origin}/api/turlar`, { method: 'POST', headers: { Origin: origin } }, env)
      expect(unavailable.status).toBe(200)
      expect(unavailable.headers.get('set-cookie')).toBeNull()
      expect(await unavailable.json()).toEqual({ available: false })
      expect(game.db.sql('select count(*) from doksana_game.guests;')).toBe(guestsBefore)
    } finally {
      game.db.sql(`update doksana_game.daily_publications set status = 'published', published_at = clock_timestamp() where play_date = (clock_timestamp() at time zone 'Europe/Istanbul')::date;
        alter table doksana_game.daily_publications enable trigger guard_daily_publication;`)
    }

    const realFetch = globalThis.fetch
    vi.stubGlobal('fetch', async (...args: Parameters<typeof fetch>) => {
      if (String(args[0]).endsWith('/doksana_open_round')) {
        return Response.json({ code: 'PGRST000', message: 'db down' }, { status: 503 })
      }
      return realFetch(...args)
    })
    const outage = await app.request(`${origin}/api/turlar`, { method: 'POST', headers: { Origin: origin } }, env)
    expect(outage.status).toBe(503)
    expect(outage.headers.get('set-cookie')).toBeNull()
  })
})
