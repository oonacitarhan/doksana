import { Hono } from 'hono'
import { GameError, rpc, input, queryParam, type GameEnv } from './http'
import { accountIdentity } from './session'
import { parseArchive } from '../shared/archive'
import { validDay } from '../shared/day'
import { parseGameState, uuidPattern } from '../shared/game'
import type { Context } from 'hono'
async function account(c: Context<GameEnv>) {
  const owner = await accountIdentity(c)
  if (!owner) throw new GameError(401, 'Arşiv için Google ile giriş yapın.')
  return owner
}
const archive = new Hono<GameEnv>()
archive.get('/arsiv', async (c) => {
  const p_hash = await account(c)
  const before = queryParam(c, 'before', validDay, 'Arşiv tarihi geçersiz.')
  return c.json(parseArchive(await rpc(c, 'doksana_archive', { p_hash, p_before: before })))
})
archive.post('/arsiv/:day/turlar', async (c) => {
  const p_hash = await account(c); const p_day = c.req.param('day')
  if (!validDay(p_day)) throw new GameError(400, 'Arşiv tarihi geçersiz.')
  const body = await input(c, ['requestId'])
  if (typeof body.requestId!=='string' || !uuidPattern.test(body.requestId)) throw new GameError(400, 'İstek kimliği gerekli.')
  return c.json(parseGameState(await rpc(c, 'doksana_open_practice', { p_hash, p_day, p_request: body.requestId })))
})
export default archive
