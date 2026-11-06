import { beforeAll, afterAll, it, expect } from 'vitest'
import { createLocalGame } from '../../scripts/local-game'
import app from '../../worker/index'
import { randomToken } from '../../worker/credentials'
let game: Awaited<ReturnType<typeof createLocalGame>>
let env: { DATABASE_RPC_URL: string; DATABASE_SERVICE_KEY: string; LOCAL_PROTOTYPE: string; RATE_LIMIT_SECRET: string }
const origin = 'http://127.0.0.1:5173'
beforeAll(async () => { game = await createLocalGame(); env = {DATABASE_RPC_URL:game.rpcUrl,DATABASE_SERVICE_KEY:game.serviceKey,LOCAL_PROTOTYPE:'true',RATE_LIMIT_SECRET:randomToken()} })
afterAll(() => game?.close())
it('100 sentetik oyuncunun aynı ağdaki normal tur açılışını engellemez; aşırı ağ isteğini 429 ile durdurur', async () => {
  const times: number[] = []; const responses: Response[] = []
  for (let batch = 0; batch < 10; batch++) await Promise.all(Array.from({length:10},async () => {
    const start = performance.now()
    const response = await app.request(`${origin}/api/turlar`, {method:'POST',headers:{Origin:origin}}, env)
    times.push(performance.now()-start); responses.push(response)
  }))
  expect(responses.every(r => r.status===200)).toBe(true)
  expect(new Set(await Promise.all(responses.map(async r => (await r.clone().json()).id))).size).toBe(100)
  times.sort((a,b)=>a-b)
  console.log(JSON.stringify({measurement:'local_rate_100',players:100,concurrency:10,p50_ms:Math.round(times[49]),p95_ms:Math.round(times[94])}))
  game.db.sql("update doksana_ops.rate_buckets set count=5999 where scope='network';")
  expect((await app.request(`${origin}/api/gun/bugun`,{},env)).status).toBe(200)
  const blocked=await app.request(`${origin}/api/gun/bugun`,{},env)
  expect(blocked.status).toBe(429);expect(Number(blocked.headers.get('Retry-After'))).toBeGreaterThan(0)
  expect((await app.request(`${origin}/api/health`,{},env)).status).toBe(200)
})
