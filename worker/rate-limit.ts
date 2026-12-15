import type { Context, Next } from 'hono'
import { GameError, local, rpc, type GameEnv } from './http'
import { isRecord } from '../shared/game'

type Scope = 'network' | 'login' | 'play' | 'account' | 'admin'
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
function check(c: Context<GameEnv>, value: unknown) {
  if (!isRecord(value) || typeof value.allowed !== 'boolean' || !Number.isSafeInteger(value.retry_after) || (value.retry_after as number) < 0) throw new GameError(503, 'İstek denetimi tamamlanamadı.')
  if (!value.allowed) {
    c.header('Retry-After', String(Math.max(1, value.retry_after as number)))
    throw new GameError(429, 'Çok sık deneme. Biraz sonra yeniden deneyin.')
  }
}
function isAdminPagePath(path: string) {
  return path === '/yonetim' || path.startsWith('/yonetim/')
}
export async function networkRate(c: Context<GameEnv>, next: Next) {
  if ((!c.req.path.startsWith('/api/') && !isAdminPagePath(c.req.path)) || c.req.path === '/api/health' || !c.env?.DATABASE_RPC_URL) return next()
  if (c.req.header('CF-Worker')) throw new GameError(403, 'İstek kaynağı doğrulanamadı.')
  const ip = local(c) ? 'local' : c.req.header('CF-Connecting-IP')
  if (!ip || ip.length > 45 || (!local(c) && !/^[a-fA-F0-9:.]+$/.test(ip))) throw new GameError(503, 'İstek denetimi hazır değil.')
  for (const scope of ['/api/auth/google', '/api/auth/callback'].includes(c.req.path) ? ['network', 'login'] as const : ['network'] as const) {
    const hash = await rateBucket(c, scope, ip)
    if (hash) check(c, await rpc(c, 'doksana_rate_check', { p_bucket: hash, p_scope: scope }))
  }
  await next()
}
export async function actorRate(c: Context<GameEnv>, owner: string) {
  const scope: Scope = c.req.path.startsWith('/api/yonetim') || isAdminPagePath(c.req.path) ? 'admin' : /^\/api\/(turlar|arsiv)/.test(c.req.path) ? 'play' : 'account'
  const hash = await rateBucket(c, scope, owner)
  check(c, await rpc(c, 'doksana_actor_check', { p_hash: owner, p_scope: scope, p_bucket: hash }))
}
