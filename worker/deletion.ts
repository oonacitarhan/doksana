import { Hono } from 'hono'
import { databaseRpc, GameError, input, rpc, type GameBindings, type GameEnv } from './http'
import { accountIdentity } from './session'
import { clearCookie } from './guest'
import { isRecord, uuidPattern } from '../shared/game'

function settings(env: GameBindings) {
  if (!env.SUPABASE_URL || !env.DATABASE_RPC_URL || !env.AUTH_ADMIN_KEY) return null
  try {
    const provider = new URL(env.SUPABASE_URL), database = new URL(env.DATABASE_RPC_URL)
    const loopback = (url: URL) => url.protocol === 'http:' && ['127.0.0.1','localhost'].includes(url.hostname)
    const test = env.LOCAL_PROTOTYPE === 'true' && loopback(provider) && loopback(database)
    if ((!test && (provider.protocol !== 'https:' || provider.origin !== database.origin))
      || provider.pathname !== '/' || provider.search || provider.hash || provider.username || provider.password) return null
    return { url: provider.origin, key: env.AUTH_ADMIN_KEY }
  } catch { return null }
}
export const deletionAvailable = (env: GameBindings) => Boolean(settings(env))
export async function runDeletions(env: GameBindings) {
  const config = settings(env)
  if (!config) return { ok: true, disabled: true, processed: 0 }
  const lease = crypto.randomUUID()
  let processed = 0, ok = true
  try {
    const jobs = await databaseRpc(env, 'doksana_claim_deletions', { p_lease: lease })
    if (!Array.isArray(jobs) || jobs.length > 5) throw new Error('Geçersiz silme listesi.')
    for (const item of jobs) {
      try {
        if (!isRecord(item) || typeof item.job !== 'string' || !uuidPattern.test(item.job)
          || typeof item.user_id !== 'string' || !uuidPattern.test(item.user_id)) throw new Error('Geçersiz silme işi.')
        const response = await fetch(`${config.url}/auth/v1/admin/users/${item.user_id}`, {
          method: 'DELETE', redirect: 'manual', signal: AbortSignal.timeout(5000),
          headers: { apikey: config.key, 'Content-Type': 'application/json',
            ...(config.key.startsWith('sb_secret_') ? {} : {Authorization:`Bearer ${config.key}`}) },
          body: JSON.stringify({should_soft_delete:false}),
        })
        // Yanıt kaybından sonraki tekrar: yalnız Auth'un açık user_not_found yanıtı yokluk sayılır.
        if (!response.ok) {
          const body: unknown = response.status === 404 ? await response.json() : null
          if (!isRecord(body) || (typeof body.code === 'string' ? body.code : body.error_code) !== 'user_not_found') throw new Error('Auth silmesi tamamlanamadı.')
        }
        await databaseRpc(env, 'doksana_finish_deletion', { p_job: item.job, p_lease: lease })
        processed++
      } catch { ok = false }
    }
  } catch { ok = false }
  return { ok, disabled: false, processed }
}
const deletion = new Hono<GameEnv>()
deletion.get('/hesap/silme', async c => {
  if (!await accountIdentity(c)) throw new GameError(401, 'Google ile giriş gerekli.')
  return c.json({available:deletionAvailable(c.env)})
})
deletion.post('/hesap/silme', async c => {
  const value = await input(c, ['confirmation'])
  if (value.confirmation !== 'HESABIMI SİL') throw new GameError(400, 'Silme onayı geçersiz.')
  if (!deletionAvailable(c.env)) throw new GameError(503, 'Hesap silme bağlantısı henüz hazır değil.')
  const owner = await accountIdentity(c, { live: true })
  if (!owner) throw new GameError(401, 'Google ile giriş gerekli.')
  await rpc(c, 'doksana_request_deletion', {p_hash:owner})
  clearCookie(c,'session');clearCookie(c,'guest');clearCookie(c,'oauth')
  return c.json({accepted:true},202)
})
export default deletion
