import { actorScope, ensureNetworkGuard, executeRequestGuard, rateBucket } from './rate-limit'
import type { Context } from 'hono'
import { getCookie } from 'hono/cookie'
import { isRecord, uuidPattern } from '../shared/game'
import { GameError, rpc, type GameEnv } from './http'
import { cookieName, resolveGuest, setGuestCookie, tokenPattern } from './guest'
import { tokenHash, seal, unseal } from './credentials'
import { config, exchange, verifiedUser, parseTokens, ProviderError, type AuthConfig } from './provider'
import { verifyAccessToken } from './jwt'

type Session = { user_id: string; owner_hash: string; token_cipher: string; version: number; needs_refresh: boolean }
const ended = () => new GameError(401, 'Hesap oturumu sona erdi. Google ile yeniden giriş yapın.')
function parseSession(value: unknown): Session {
  if (!isRecord(value) || typeof value.user_id !== 'string' || !uuidPattern.test(value.user_id)
    || typeof value.owner_hash !== 'string' || !/^[a-f0-9]{64}$/.test(value.owner_hash)
    || typeof value.token_cipher !== 'string' || !Number.isInteger(value.version) || typeof value.needs_refresh !== 'boolean') throw ended()
  return value as Session
}
async function refresh(c: Context<GameEnv>, env: AuthConfig, hash: string, initial: Session) {
  let current = initial
  for (let count = 0; count < 20; count++) {
    if (!current.needs_refresh) return current
    const lease = crypto.randomUUID()
    const locked = await rpc(c, 'doksana_begin_refresh', { p_hash: hash, p_version: current.version, p_lease: lease })
    if (isRecord(locked) && locked.acquired === true) {
      try {
        const old = parseTokens(await unseal(env.SESSION_ENCRYPTION_KEY, `session:${hash}`, current.token_cipher))
        const tokens = await exchange(env, 'refresh_token', { refresh_token: old.refreshToken })
        if (await verifiedUser(env, tokens.accessToken) !== current.user_id) throw new ProviderError(true)
        await rpc(c, 'doksana_finish_refresh', { p_hash: hash, p_lease: lease, p_user: current.user_id,
          p_token_cipher: await seal(env.SESSION_ENCRYPTION_KEY, `session:${hash}`, tokens),
          p_access_expires: new Date(Date.now() + tokens.expiresIn * 1000).toISOString() })
        return parseSession(await rpc(c, 'doksana_get_session', { p_hash: hash }))
      } catch (error) {
        if (error instanceof ProviderError && error.invalid) {
          await rpc(c, 'doksana_drop_session', { p_hash: hash, p_lease: lease })
          throw ended()
        }
        await rpc(c, 'doksana_release_refresh', { p_hash: hash, p_lease: lease })
        throw new GameError(503, 'Oturum yenilenemedi. Biraz sonra yeniden deneyin.')
      }
    }
    await new Promise((resolve) => setTimeout(resolve, 100))
    current = parseSession(await rpc(c, 'doksana_get_session', { p_hash: hash }))
  }
  throw new GameError(503, 'Oturum başka bir istekte yenileniyor. Yeniden deneyin.')
}
export async function accountIdentity(c: Context<GameEnv>, options?: { live?: boolean }) {
  const token = getCookie(c, cookieName(c, 'session'))
  if (token === undefined) {
    await ensureNetworkGuard(c)
    return null
  }
  if (!tokenPattern.test(token)) throw ended()
  const env = config(c); const hash = await tokenHash(token)
  const scope = actorScope(c)
  const actorBucket = await rateBucket(c, scope, hash)
  const guard = await executeRequestGuard(c, { sessionHash: hash, actorScope: scope, actorBucket })
  let session = parseSession(guard.session)
  session = await refresh(c, env, hash, session)
  try {
    const tokens = parseTokens(await unseal(env.SESSION_ENCRYPTION_KEY, `session:${hash}`, session.token_cipher))
    if (options?.live) {
      if (await verifiedUser(env, tokens.accessToken) !== session.user_id) throw new ProviderError(true)
    } else {
      await verifyAccessToken(env, tokens.accessToken, session.user_id)
    }
  } catch (error) {
    if (error instanceof ProviderError && error.invalid) throw ended()
    throw new GameError(503, 'Hesap doğrulanamadı. Yeniden deneyin.')
  }
  return session.owner_hash
}
export async function identity(c: Context<GameEnv>, create = false) {
  if (getCookie(c, cookieName(c, 'session')) !== undefined) {
    const account = await accountIdentity(c)
    if (account) return account
  }
  const resolved = await resolveGuest(c, create)
  if (!resolved) {
    await ensureNetworkGuard(c)
    throw new GameError(401, 'Misafir oturumu bulunamadı.')
  }
  const scope = actorScope(c)
  const actorBucket = await rateBucket(c, scope, resolved.hash)
  await executeRequestGuard(c, { guestHash: resolved.hash, actorScope: scope, actorBucket })
  if (create) setGuestCookie(c, resolved.token)
  return resolved.hash
}
