import type { Context } from 'hono'
import { isRecord } from '../shared/game'

export type GameBindings = {
  DATABASE_RPC_URL?: string
  DATABASE_SERVICE_KEY?: string
  LOCAL_PROTOTYPE?: string
  SUPABASE_URL?: string
  AUTH_PUBLISHABLE_KEY?: string
  SESSION_ENCRYPTION_KEY?: string
  DB_SIZE_WARNING_BYTES?: string
  AUTH_ADMIN_KEY?: string
  RATE_LIMIT_SECRET?: string
  ASSETS?: {fetch(request:Request):Promise<Response>}
  APP_ORIGIN?: string
}
export type GameEnv = { Bindings: GameBindings }
export class GameError extends Error {
  constructor(public status: 400 | 401 | 403 | 409 | 429 | 503, message: string) { super(message) }
}

export function local(c: Context<GameEnv>) {
  const url = new URL(c.req.url)
  return c.env.LOCAL_PROTOTYPE === 'true' && url.protocol === 'http:' && ['127.0.0.1', 'localhost'].includes(url.hostname)
}

export async function rpc(c: Context<GameEnv>, method: string, parameters: Record<string, unknown>) {
  return databaseRpc(c.env, method, parameters)
}

export async function databaseRpc(env: GameBindings, method: string, parameters: Record<string, unknown>) {
  const { DATABASE_RPC_URL: base, DATABASE_SERVICE_KEY: key } = env
  if (!base || !key) throw new GameError(503, 'Bugünün oyunu şu anda hazır değil.')
  const url = new URL(base)
  if (url.protocol !== 'https:' && !(env.LOCAL_PROTOTYPE === 'true' && url.protocol === 'http:'
    && ['127.0.0.1', 'localhost'].includes(url.hostname))) throw new GameError(503, 'Oyun bağlantısı hazır değil.')
  const response = await fetch(`${base.replace(/\/$/, '')}/${method}`, {
    method: 'POST', redirect: 'manual', signal: AbortSignal.timeout(5000),
    headers: { 'Content-Type': 'application/json', apikey: key,
      ...(key.startsWith('sb_secret_') ? {} : { Authorization: `Bearer ${key}` }) },
    body: JSON.stringify(parameters),
  })
  if (!response.ok) {
    if (response.status === 429) throw new GameError(429, 'Çok sık deneme. Biraz sonra yeniden deneyin.')
    if (response.status === 403 || response.status === 404) throw new GameError(403, 'Tur bulunamadı.')
    if (response.status === 409) throw new GameError(409, 'İşlem güncel turla çakıştı. Durumu yenileyin.')
    if (response.status === 400) throw new GameError(400, 'Gönderim geçersiz.')
    throw new GameError(503, 'Oyun hizmetine ulaşılamadı. Yeniden deneyin.')
  }
  return response.status === 204 ? null : response.json() as Promise<unknown>
}

export async function input(c: Context<GameEnv>, keys: string[]) {
  const text = await c.req.text()
  let value: unknown = {}
  if (text) {
    if (c.req.header('Content-Type')?.split(';')[0].trim().toLowerCase() !== 'application/json') throw new GameError(400, 'JSON gönderimi gerekli.')
    try { value = JSON.parse(text) } catch { throw new GameError(400, 'JSON okunamadı.') }
  }
  if (!isRecord(value) || Object.keys(value).some((key) => !keys.includes(key))) throw new GameError(400, 'Gönderim alanları geçersiz.')
  return value
}

export function queryParam(c: Context<GameEnv>, key: string, valid: (value: string) => boolean, message: string) {
  const query = new URL(c.req.url).searchParams
  const value = query.get(key)
  if ([...query.keys()].some((k) => k !== key) || query.getAll(key).length > 1 || (value !== null && !valid(value))) {
    throw new GameError(400, message)
  }
  return value
}
