import { Hono } from 'hono'
import { GameError, rpc, input, type GameEnv } from './http'
import { identity } from './session'
import type { Context } from 'hono'
import { parseAnswerResult, parseGameState, parseStreakSummary, parseToday, uuidPattern } from '../shared/game'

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
game.get('/gun/bugun', async (c) => {
  if (!c.env.DATABASE_RPC_URL || !c.env.DATABASE_SERVICE_KEY) return c.json({ available: false })
  return c.json(parseToday(await rpc(c, 'doksana_today', {})))
})
game.get('/seri', async (c) => {
  if (!c.env.DATABASE_RPC_URL || !c.env.DATABASE_SERVICE_KEY) {
    return c.json({ current_streak: 0, best_streak: 0, last_play_date: null })
  }
  let p_hash: string
  try {
    p_hash = await identity(c, false)
  } catch (error) {
    if (error instanceof GameError && error.status === 401 && error.message === 'Misafir oturumu bulunamadı.') {
      return c.json({ current_streak: 0, best_streak: 0, last_play_date: null })
    }
    throw error
  }
  return c.json(parseStreakSummary(await rpc(c, 'doksana_streak', { p_hash })))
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
