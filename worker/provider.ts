import type { Context } from 'hono'
import { isRecord, uuidPattern } from '../shared/game'
import { GameError, local, type GameEnv, type GameBindings } from './http'
import { tokenPattern } from './guest'

export function config(c: Context<GameEnv>) {
  const { SUPABASE_URL, AUTH_PUBLISHABLE_KEY, APP_ORIGIN, SESSION_ENCRYPTION_KEY } = c.env
  if (!SUPABASE_URL || !AUTH_PUBLISHABLE_KEY || !APP_ORIGIN || !SESSION_ENCRYPTION_KEY || !tokenPattern.test(SESSION_ENCRYPTION_KEY)) {
    throw new GameError(503, 'Google ile giriş henüz hazır değil.')
  }
  const provider = new URL(SUPABASE_URL); const origin = new URL(APP_ORIGIN)
  const valid = (url: URL) => url.protocol === 'https:' || (local(c) && url.protocol === 'http:' && ['127.0.0.1', 'localhost'].includes(url.hostname))
  if (!valid(provider) || !valid(origin) || provider.username || provider.password || origin.username || origin.password
    || provider.pathname !== '/' || provider.search || provider.hash || origin.pathname !== '/' || origin.search || origin.hash
    || origin.origin !== new URL(c.req.url).origin) throw new GameError(503, 'Giriş bağlantısı hazır değil.')
  return { SUPABASE_URL: provider.origin, AUTH_PUBLISHABLE_KEY, APP_ORIGIN: origin.origin, SESSION_ENCRYPTION_KEY }
}
export type AuthConfig = ReturnType<typeof config>
export const authAvailable = (env: GameBindings) => Boolean(env.SUPABASE_URL && env.AUTH_PUBLISHABLE_KEY && env.SESSION_ENCRYPTION_KEY && env.APP_ORIGIN)
export class ProviderError extends Error {
  constructor(public invalid: boolean, public status?: number, public kind: 'network' | 'payload' | 'http' = 'payload') { super('Giriş sağlayıcısına ulaşılamadı.') }
}
async function request(env: Pick<AuthConfig, 'SUPABASE_URL' | 'AUTH_PUBLISHABLE_KEY'>, path: string, access?: string, body?: Record<string, string>) {
  let response: Response
  try {
    response = await fetch(`${env.SUPABASE_URL}/auth/v1/${path}`, {
      method: body ? 'POST' : 'GET', signal: AbortSignal.timeout(5000), redirect: 'manual',
      headers: { apikey: env.AUTH_PUBLISHABLE_KEY, ...(access ? { Authorization: `Bearer ${access}` } : {}), 'Content-Type': 'application/json' },
      ...(body ? { body: JSON.stringify(body) } : {}),
    })
  } catch { throw new ProviderError(false, undefined, 'network') }
  if (!response.ok) throw new ProviderError([400, 401, 403, 422].includes(response.status), response.status, 'http')
  try { return await response.json() as unknown } catch { throw new ProviderError(false) }
}
export async function verifiedUser(env: Pick<AuthConfig, 'SUPABASE_URL' | 'AUTH_PUBLISHABLE_KEY'>, access: string) {
  const user = await request(env, 'user', access)
  if (!isRecord(user) || typeof user.id !== 'string' || !uuidPattern.test(user.id) || !Array.isArray(user.identities)
    || !user.identities.some((id: unknown) => isRecord(id) && id.provider === 'google')) throw new ProviderError(true)
  return user.id
}
export type Tokens = { accessToken: string; refreshToken: string; expiresIn: number }
export function parseTokens(value: unknown): Tokens {
  if (!isRecord(value) || typeof value.accessToken !== 'string' || value.accessToken.length < 8 || value.accessToken.length > 16000
    || typeof value.refreshToken !== 'string' || value.refreshToken.length < 8 || value.refreshToken.length > 4000
    || !Number.isInteger(value.expiresIn) || Number(value.expiresIn) < 1 || Number(value.expiresIn) > 86400) throw new ProviderError(true)
  return { accessToken: value.accessToken, refreshToken: value.refreshToken, expiresIn: Number(value.expiresIn) }
}
export async function exchange(env: Pick<AuthConfig, 'SUPABASE_URL' | 'AUTH_PUBLISHABLE_KEY'>, grant: 'pkce' | 'refresh_token', body: Record<string, string>) {
  const data = await request(env, `token?grant_type=${grant}`, undefined, body)
  if (!isRecord(data) || data.token_type !== 'bearer') throw new ProviderError(true)
  return parseTokens({ accessToken: data.access_token, refreshToken: data.refresh_token, expiresIn: data.expires_in })
}
export async function revokeProvider(env: AuthConfig, access: string) {
  // Yerel iptal DB'de zaten tamamlanmıştır; sağlayıcıya yalnız bu cihazın oturumu bildirilir.
  await request(env, 'logout?scope=local', access, {}).catch(() => undefined)
}
