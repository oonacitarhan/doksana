import type { Context, Next } from 'hono'
import { GameError, local, rpc, type GameEnv } from './http'
import { isRecord } from '../shared/game'

export type Scope = 'network' | 'login' | 'play' | 'account' | 'admin'
export type ActorScope = 'play' | 'account' | 'admin'
export type GuardResult = { allowed: boolean; retry_after: number; session: unknown }

const identityRoutePattern = /^\/api\/(turlar(\/|$)|arsiv(\/|$)|hesap(\/|$)|profil(\/|$)|siralama\/ben$|yonetim\/)/

export async function rateBucket(c: Context<GameEnv>, scope: Scope, identity: string) {
  const secret = c.env.RATE_LIMIT_SECRET
  if (!secret || secret.length < 43) {
    if (local(c)) return null
    throw new GameError(503, 'İstek denetimi hazır değil.')
  }
  const key = await crypto.subtle.importKey('raw', new TextEncoder().encode(secret), { name: 'HMAC', hash: 'SHA-256' }, false, ['sign'])
  const day = new Date().toLocaleDateString('en-CA', { timeZone: 'Europe/Istanbul' })
  const signature = await crypto.subtle.sign('HMAC', key, new TextEncoder().encode(`${scope}:${day}:${identity}`))
  return Array.from(new Uint8Array(signature), byte => byte.toString(16).padStart(2, '0')).join('')
}

export function actorScope(c: Context<GameEnv>): ActorScope {
  return c.req.path.startsWith('/api/yonetim') || c.req.path.startsWith('/yonetim')
    ? 'admin'
    : /^\/api\/(turlar|arsiv)/.test(c.req.path) ? 'play' : 'account'
}

function check(c: Context<GameEnv>, value: unknown): GuardResult {
  if (!isRecord(value) || typeof value.allowed !== 'boolean' || !Number.isSafeInteger(value.retry_after) || (value.retry_after as number) < 0) {
    throw new GameError(503, 'İstek denetimi tamamlanamadı.')
  }
  if (!value.allowed) {
    c.header('Retry-After', String(Math.max(1, value.retry_after as number)))
    throw new GameError(429, 'Çok sık deneme. Biraz sonra yeniden deneyin.')
  }
  return { allowed: true, retry_after: value.retry_after as number, session: value.session ?? null }
}

export async function executeRequestGuard(
  c: Context<GameEnv>,
  options: { sessionHash?: string; guestHash?: string; actorScope?: ActorScope; actorBucket?: string | null } = {},
): Promise<GuardResult> {
  const state = c.get('guard')
  const networkBucket = state && !state.executed ? state.networkBucket : null
  const loginBucket = state && !state.executed ? state.loginBucket : null
  if (state) state.executed = true
  const hasActorOrSession = Boolean(options.sessionHash || options.guestHash)
  if (!networkBucket && !loginBucket && !hasActorOrSession) {
    return { allowed: true, retry_after: 0, session: null }
  }
  const result = await rpc(c, 'doksana_request_guard', {
    p_network_bucket: networkBucket,
    p_login_bucket: loginBucket,
    p_session_hash: options.sessionHash ?? null,
    p_guest_hash: options.guestHash ?? null,
    p_actor_scope: options.actorScope ?? null,
    p_actor_bucket: options.actorBucket ?? null,
  })
  return check(c, result)
}

export async function ensureNetworkGuard(c: Context<GameEnv>) {
  const state = c.get('guard')
  if (state && !state.executed) {
    await executeRequestGuard(c)
  }
}

export async function networkRate(c: Context<GameEnv>, next: Next) {
  if (!c.req.path.startsWith('/api/') || c.req.path === '/api/health' || !c.env?.DATABASE_RPC_URL) return next()
  if (c.req.header('CF-Worker')) throw new GameError(403, 'İstek kaynağı doğrulanamadı.')
  const ip = local(c) ? 'local' : c.req.header('CF-Connecting-IP')
  if (!ip || ip.length > 45 || (!local(c) && !/^[a-fA-F0-9:.]+$/.test(ip))) throw new GameError(503, 'İstek denetimi hazır değil.')
  const networkBucket = await rateBucket(c, 'network', ip)
  const loginBucket = ['/api/auth/google', '/api/auth/callback'].includes(c.req.path) ? await rateBucket(c, 'login', ip) : null
  c.set('guard', { networkBucket, loginBucket, executed: false })
  if (!identityRoutePattern.test(c.req.path)) {
    await executeRequestGuard(c)
  }
  await next()
}

export async function actorRate(c: Context<GameEnv>, owner: string) {
  const scope = actorScope(c)
  const hash = await rateBucket(c, scope, owner)
  await executeRequestGuard(c, { guestHash: owner, actorScope: scope, actorBucket: hash })
}
