import { Hono } from 'hono'
import type { Context } from 'hono'
import { getCookie, setCookie } from 'hono/cookie'
import { bodyLimit } from 'hono/body-limit'
import { isRecord, parseAnswerResult, parseGameState, parseToday, uuidPattern } from '../shared/game'

export type GameBindings = {
  DATABASE_RPC_URL?: string
  DATABASE_SERVICE_KEY?: string
  LOCAL_PROTOTYPE?: string
}
type GameEnv = { Bindings: GameBindings }
class GameError extends Error {
  constructor(public status: 400 | 401 | 403 | 409 | 503, message: string) { super(message) }
}

function local(c: Context<GameEnv>) {
  const url = new URL(c.req.url)
  return c.env.LOCAL_PROTOTYPE === 'true' && url.protocol === 'http:' && ['127.0.0.1', 'localhost'].includes(url.hostname)
}

async function identity(c: Context<GameEnv>, create = false) {
  const cookieName = local(c) ? 'doksana_guest' : '__Host-doksana_guest'
  let token = getCookie(c, cookieName)
  if (!token || !/^[A-Za-z0-9_-]{43}$/.test(token)) {
    if (!create) throw new GameError(401, 'Misafir oturumu bulunamadı.')
    token = btoa(String.fromCharCode(...crypto.getRandomValues(new Uint8Array(32))))
      .replaceAll('+', '-').replaceAll('/', '_').replace(/=+$/, '')
    setCookie(c, cookieName, token, { httpOnly: true, secure: !local(c), sameSite: 'Strict', path: '/' })
  }
  const hash = await crypto.subtle.digest('SHA-256', new TextEncoder().encode(token))
  return Array.from(new Uint8Array(hash), (byte) => byte.toString(16).padStart(2, '0')).join('')
}

async function rpc(c: Context<GameEnv>, method: string, parameters: Record<string, string | number>) {
  const { DATABASE_RPC_URL: base, DATABASE_SERVICE_KEY: key } = c.env
  if (!base || !key) throw new GameError(503, 'Bugünün oyunu şu anda hazır değil.')
  const url = new URL(base)
  if (url.protocol !== 'https:' && !(c.env.LOCAL_PROTOTYPE === 'true' && url.protocol === 'http:'
    && ['127.0.0.1', 'localhost'].includes(url.hostname))) throw new GameError(503, 'Oyun bağlantısı hazır değil.')
  const response = await fetch(`${base.replace(/\/$/, '')}/${method}`, {
    method: 'POST', signal: AbortSignal.timeout(5000),
    headers: { 'Content-Type': 'application/json', Authorization: `Bearer ${key}`, apikey: key },
    body: JSON.stringify(parameters),
  })
  if (!response.ok) {
    if (response.status === 403 || response.status === 404) throw new GameError(403, 'Tur bulunamadı.')
    if (response.status === 409) throw new GameError(409, 'İşlem güncel turla çakıştı. Durumu yenileyin.')
    if (response.status === 400) throw new GameError(400, 'Gönderim geçersiz.')
    throw new GameError(503, 'Oyun hizmetine ulaşılamadı. Yeniden deneyin.')
  }
  return response.json() as Promise<unknown>
}

async function input(c: Context<GameEnv>, keys: string[]) {
  const text = await c.req.text()
  let value: unknown = {}
  if (text) {
    if (c.req.header('Content-Type')?.split(';')[0].trim().toLowerCase() !== 'application/json') throw new GameError(400, 'JSON gönderimi gerekli.')
    try { value = JSON.parse(text) } catch { throw new GameError(400, 'JSON okunamadı.') }
  }
  if (!isRecord(value) || Object.keys(value).some((key) => !keys.includes(key))) throw new GameError(400, 'Gönderim alanları geçersiz.')
  return value
}
function roundId(c: Context<GameEnv>) {
  const id = c.req.param('id')
  if (!id || !uuidPattern.test(id)) throw new GameError(400, 'Tur kimliği geçersiz.')
  return id
}

function position(c: Context<GameEnv>) {
  const value = c.req.param('position')
  if (!value || !/^[1-5]$/.test(value)) throw new GameError(400, 'Soru sırası geçersiz.')
  return Number(value)
}

const game = new Hono<GameEnv>()
game.use('*', async (c, next) => {
  c.header('Cache-Control', 'no-store')
  c.header('X-Content-Type-Options', 'nosniff')
  if (!['GET', 'HEAD', 'OPTIONS'].includes(c.req.method) && c.req.header('Origin') !== new URL(c.req.url).origin) {
    throw new GameError(403, 'İstek kaynağı doğrulanamadı.')
  }
  await next()
})
game.use('*', bodyLimit({ maxSize: 2048, onError: (c) => c.json({ error: 'Gönderim çok büyük.' }, 413) }))
game.onError((error, c) => error instanceof GameError
  ? c.json({ error: error.message }, error.status)
  : c.json({ error: 'Oyun hizmetine ulaşılamadı. Yeniden deneyin.' }, 503))

game.get('/gun/bugun', async (c) => {
  if (!c.env.DATABASE_RPC_URL || !c.env.DATABASE_SERVICE_KEY) return c.json({ available: false })
  return c.json(parseToday(await rpc(c, 'doksana_today', {})))
})
game.post('/turlar', async (c) => {
  await input(c, [])
  const p_hash = await identity(c, true)
  return c.json(parseGameState(await rpc(c, 'doksana_open_round', { p_hash })))
})
game.get('/turlar/:id', async (c) => {
  const p_round = roundId(c); const p_hash = await identity(c)
  return c.json(parseGameState(await rpc(c, 'doksana_get_round', { p_hash, p_round })))
})
game.get('/turlar/:id/sonuc', async (c) => {
  const p_round = roundId(c); const p_hash = await identity(c)
  return c.json(parseGameState(await rpc(c, 'doksana_get_round', { p_hash, p_round })))
})
game.post('/turlar/:id/sorular/:position/baslat', async (c) => {
  await input(c, [])
  const p_round = roundId(c); const p_hash = await identity(c)
  return c.json(parseGameState(await rpc(c, 'doksana_start_round', { p_hash, p_round, p_position: position(c) })))
})
game.post('/turlar/:id/sorular/:position/bitir', async (c) => {
  await input(c, [])
  const p_round = roundId(c); const p_hash = await identity(c)
  return c.json(parseGameState(await rpc(c, 'doksana_finish_round', { p_hash, p_round, p_position: position(c) })))
})
game.post('/turlar/:id/cevaplar', async (c) => {
  const body = await input(c, ['answer', 'requestId', 'position'])
  if (typeof body.answer !== 'string' || body.answer.trim().length === 0 || [...body.answer].length > 120
    || !Number.isInteger(body.position) || Number(body.position) < 1 || Number(body.position) > 5
    || typeof body.requestId !== 'string' || !uuidPattern.test(body.requestId)) throw new GameError(400, 'Cevap ve istek kimliği gerekli.')
  const p_round = roundId(c); const p_hash = await identity(c)
  return c.json(parseAnswerResult(await rpc(c, 'doksana_answer', {
    p_hash, p_round, p_position: body.position as number, p_input: body.answer, p_request: body.requestId,
  })))
})

export default game
