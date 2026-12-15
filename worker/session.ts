import { actorRate } from './rate-limit'
import type { Context } from 'hono'
import { getCookie } from 'hono/cookie'
import { isRecord, uuidPattern } from '../shared/game'
import { GameError, rpc, type GameEnv } from './http'
import { cookieName, requiredGuest, tokenPattern } from './guest'
import { tokenHash, seal, unseal } from './credentials'
import { config, exchange, verifiedUser, parseTokens, ProviderError, type AuthConfig } from './provider'

type Session = {
  user_id: string
  owner_hash: string
  token_cipher: string
  version: number
  needs_refresh: boolean
  refresh_in_progress: boolean
}
type RefreshResult = { session: Session; verified: boolean }
const refreshBackoffMs = [150, 300, 600, 1000, 1500, 1500] as const
const inFlightRefreshes = new Map<string, Promise<RefreshResult>>()
const ended = () => new GameError(401, 'Hesap oturumu sona erdi. Google ile yeniden giriş yapın.')
function parseSession(value: unknown): Session {
  if (!isRecord(value) || typeof value.user_id !== 'string' || !uuidPattern.test(value.user_id)
    || typeof value.owner_hash !== 'string' || !/^[a-f0-9]{64}$/.test(value.owner_hash)
    || typeof value.token_cipher !== 'string' || typeof value.version !== 'number' || !Number.isInteger(value.version)
    || typeof value.needs_refresh !== 'boolean'
    || (value.refresh_in_progress !== undefined && typeof value.refresh_in_progress !== 'boolean')) throw ended()
  return {
    user_id: value.user_id,
    owner_hash: value.owner_hash,
    token_cipher: value.token_cipher,
    version: value.version,
    needs_refresh: value.needs_refresh,
    refresh_in_progress: value.refresh_in_progress === true,
  }
}
function backoffDelay(baseMs: number) {
  return baseMs + Math.floor(Math.random() * Math.max(15, Math.round(baseMs * 0.1)))
}
async function performRefresh(c: Context<GameEnv>, env: AuthConfig, hash: string, initial: Session): Promise<RefreshResult> {
  let current = initial
  let beginAttempts = 0
  for (let step = 0; step <= refreshBackoffMs.length; step++) {
    if (!current.needs_refresh) return { session: current, verified: false }
    if (!current.refresh_in_progress && beginAttempts < 2) {
      beginAttempts++
      const lease = crypto.randomUUID()
      const locked = await rpc(c, 'doksana_begin_refresh', { p_hash: hash, p_version: current.version, p_lease: lease })
      if (isRecord(locked) && locked.acquired === true) {
        try {
          const old = parseTokens(await unseal(env.SESSION_ENCRYPTION_KEY, `session:${hash}`, current.token_cipher))
          const tokens = await exchange(env, 'refresh_token', { refresh_token: old.refreshToken })
          if (await verifiedUser(env, tokens.accessToken) !== current.user_id) throw new ProviderError(true)
          const tokenCipher = await seal(env.SESSION_ENCRYPTION_KEY, `session:${hash}`, tokens)
          const updated = parseSession(await rpc(c, 'doksana_finish_refresh', {
            p_hash: hash,
            p_lease: lease,
            p_user: current.user_id,
            p_token_cipher: tokenCipher,
            p_access_expires: new Date(Date.now() + tokens.expiresIn * 1000).toISOString(),
          }))
          return { session: updated, verified: updated.token_cipher === tokenCipher }
        } catch (error) {
          if (error instanceof ProviderError && error.invalid) {
            await rpc(c, 'doksana_drop_session', { p_hash: hash, p_lease: lease })
            throw ended()
          }
          await rpc(c, 'doksana_release_refresh', { p_hash: hash, p_lease: lease })
          throw new GameError(503, 'Oturum yenilenemedi. Biraz sonra yeniden deneyin.')
        }
      }
      if (isRecord(locked) && locked.session !== undefined) {
        current = parseSession(locked.session)
        if (!current.needs_refresh) return { session: current, verified: false }
      }
    }
    if (step === refreshBackoffMs.length) break
    await new Promise((resolve) => setTimeout(resolve, backoffDelay(refreshBackoffMs[step])))
    current = parseSession(await rpc(c, 'doksana_get_session', { p_hash: hash }))
  }
  throw new GameError(503, 'Oturum başka bir istekte yenileniyor. Yeniden deneyin.')
}
function refresh(c: Context<GameEnv>, env: AuthConfig, hash: string, initial: Session): Promise<RefreshResult> {
  if (!initial.needs_refresh) return Promise.resolve({ session: initial, verified: false })
  const existing = inFlightRefreshes.get(hash)
  if (existing) return existing
  const promise = performRefresh(c, env, hash, initial).finally(() => {
    if (inFlightRefreshes.get(hash) === promise) inFlightRefreshes.delete(hash)
  })
  inFlightRefreshes.set(hash, promise)
  return promise
}
export async function accountIdentity(c: Context<GameEnv>) {
  const token = getCookie(c, cookieName(c, 'session'))
  if (token === undefined) return null
  if (!tokenPattern.test(token)) throw ended()
  const env = config(c); const hash = await tokenHash(token)
  const initial = parseSession(await rpc(c, 'doksana_get_session', { p_hash: hash }))
  const { session, verified } = await refresh(c, env, hash, initial)
  if (!verified) {
    try {
      const tokens = parseTokens(await unseal(env.SESSION_ENCRYPTION_KEY, `session:${hash}`, session.token_cipher))
      if (await verifiedUser(env, tokens.accessToken) !== session.user_id) throw new ProviderError(true)
    } catch (error) {
      if (error instanceof ProviderError && error.invalid) throw ended()
      throw new GameError(503, 'Hesap doğrulanamadı. Yeniden deneyin.')
    }
  }
  await actorRate(c, session.owner_hash)
  return session.owner_hash
}
export async function identity(c: Context<GameEnv>, create = false) {
  const account = await accountIdentity(c)
  if (account) return account
  const guest = await requiredGuest(c, create)
  await actorRate(c, guest)
  return guest
}
