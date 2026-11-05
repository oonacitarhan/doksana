import { afterAll, afterEach, beforeAll, describe, expect, it, vi } from 'vitest'
import { createLocalGame } from '../../scripts/local-game'
import app from '../../worker/index'

let game: Awaited<ReturnType<typeof createLocalGame>>
beforeAll(async () => { game = await createLocalGame() })
afterAll(() => game?.close())
afterEach(() => vi.unstubAllGlobals())

describe('Hono → gerçek PostgREST → PostgreSQL', () => {
  it('çerezli yanlış→doğru akışında yenileme ve tekrarı korur; RPC anonim çağrılamaz', async () => {
    const env = { DATABASE_RPC_URL: game.rpcUrl, DATABASE_SERVICE_KEY: game.serviceKey, LOCAL_PROTOTYPE: 'true' }
    const origin = 'https://doksana.example'
    const create = await app.request(`${origin}/api/turlar`, {
      method: 'POST', headers: { Origin: origin },
    }, env)
    expect(create.status).toBe(200)
    const ready = await create.json()
    const cookie = create.headers.get('set-cookie')!.split(';')[0]
    const headers = { Origin: origin, Cookie: cookie, 'Content-Type': 'application/json' }
    const started = await (await app.request(`${origin}/api/turlar/${ready.id}/baslat`, { method: 'POST', headers }, env)).json()
    const again = await (await app.request(`${origin}/api/turlar`, { method: 'POST', headers }, env)).json()
    expect(again.deadline).toBe(started.deadline)
    const requestId = crypto.randomUUID()
    const send = (answer: string, id: string) => app.request(`${origin}/api/turlar/${ready.id}/cevaplar`, {
      method: 'POST', headers, body: JSON.stringify({ answer, requestId: id }),
    }, env)
    expect((await (await send('Yanlış', crypto.randomUUID())).json()).outcome).toBe('wrong')
    const goal = await (await send('Arda Guler', requestId)).json()
    expect(goal.state.status).toBe('goal')
    expect(goal.state.points).toBe(100)
    expect((await (await send('Arda Guler', requestId)).json()).duplicate).toBe(true)
    const anonymous = await fetch(`${game.rpcUrl}/doksana_open_round`, {
      method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ p_hash: 'a'.repeat(64) }),
    })
    expect(anonymous.ok).toBe(false)
  })

  it('DB golü yazdıktan sonra yanıt kaybolursa aynı istekle önceki sonucu döndürür', async () => {
    const env = { DATABASE_RPC_URL: game.rpcUrl, DATABASE_SERVICE_KEY: game.serviceKey, LOCAL_PROTOTYPE: 'true' }
    const origin = 'https://doksana.example'
    const create = await app.request(`${origin}/api/turlar`, { method: 'POST', headers: { Origin: origin } }, env)
    const round = await create.json()
    const headers = { Origin: origin, Cookie: create.headers.get('set-cookie')!.split(';')[0], 'Content-Type': 'application/json' }
    await app.request(`${origin}/api/turlar/${round.id}/baslat`, { method: 'POST', headers }, env)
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
    const body = JSON.stringify({ answer: 'İlhan Mansız', requestId: crypto.randomUUID() })
    const send = () => app.request(`${origin}/api/turlar/${round.id}/cevaplar`, { method: 'POST', headers, body }, env)
    expect((await send()).status).toBe(503)
    const retry = await (await send()).json()
    expect(retry.duplicate).toBe(true)
    expect(retry.state.status).toBe('goal')
    expect(retry.state.points).toBe(80)
    expect(game.db.sql(`select count(*) from doksana_game.submissions where round_id = '${round.id}';`)).toBe('1')
  })
})
