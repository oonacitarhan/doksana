import { Hono } from 'hono'
import { GameError, rpc, input, type GameEnv } from './http'
import { accountIdentity } from './session'
import { parseArchive, parseArchivePreview } from '../shared/archive'
import { validDay } from '../shared/day'
import { parseGameState, uuidPattern } from '../shared/game'
import type { Context } from 'hono'
async function account(c: Context<GameEnv>) {
  const owner = await accountIdentity(c)
  if (!owner) throw new GameError(401, 'Arşiv için Google ile giriş yapın.')
  return owner
}
function archiveBefore(c: Context<GameEnv>) {
  const params = new URL(c.req.url).searchParams; const before = params.get('before')
  if (Array.from(params.keys()).some(k=>k!=='before') || params.getAll('before').length>1 || before!==null&&!validDay(before)) throw new GameError(400, 'Arşiv tarihi geçersiz.')
  return before
}
const archive = new Hono<GameEnv>()
archive.get('/arsiv/onizleme', async (c) => {
  return c.json(parseArchivePreview(await rpc(c, 'doksana_archive_preview', { p_before: archiveBefore(c) })))
})
archive.get('/arsiv', async (c) => {
  const p_hash = await account(c)
  return c.json(parseArchive(await rpc(c, 'doksana_archive', { p_hash, p_before: archiveBefore(c) })))
})
archive.post('/arsiv/:day/turlar', async (c) => {
  const p_hash = await account(c); const p_day = c.req.param('day')
  if (!validDay(p_day)) throw new GameError(400, 'Arşiv tarihi geçersiz.')
  const body = await input(c, ['requestId'])
  if (typeof body.requestId!=='string' || !uuidPattern.test(body.requestId)) throw new GameError(400, 'İstek kimliği gerekli.')
  return c.json(parseGameState(await rpc(c, 'doksana_open_practice', { p_hash, p_day, p_request: body.requestId })))
})
export default archive
