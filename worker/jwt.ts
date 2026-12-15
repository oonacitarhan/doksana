import { isRecord, uuidPattern } from '../shared/game'
import { ProviderError, verifiedUser, type AuthConfig } from './provider'

type SupportedAlg = 'ES256' | 'RS256'
type CachedKey = { kid?: string; alg?: SupportedAlg; kty: string; key: CryptoKey }
type JwksEntry = { keys: CachedKey[]; fetchedAt: number }

const JWKS_TTL_MS = 10 * 60 * 1000
const jwksCache = new Map<string, JwksEntry>()
const base64urlPattern = /^[A-Za-z0-9_-]+$/

export function clearJwksCache() {
  jwksCache.clear()
}

function decodeBase64url(value: string): Uint8Array<ArrayBuffer> {
  if (!value || !base64urlPattern.test(value)) throw new ProviderError(true)
  const padded = value.replaceAll('-', '+').replaceAll('_', '/').padEnd(Math.ceil(value.length / 4) * 4, '=')
  let binary: string
  try { binary = atob(padded) } catch { throw new ProviderError(true) }
  const buffer = new ArrayBuffer(binary.length)
  const bytes = new Uint8Array(buffer)
  for (let i = 0; i < binary.length; i++) bytes[i] = binary.charCodeAt(i)
  return bytes
}

function parseJsonPart(segment: string): Record<string, unknown> {
  let parsed: unknown
  try { parsed = JSON.parse(new TextDecoder().decode(decodeBase64url(segment))) } catch { throw new ProviderError(true) }
  if (!isRecord(parsed)) throw new ProviderError(true)
  return parsed
}

async function importJwk(raw: unknown): Promise<CachedKey | null> {
  if (!isRecord(raw) || typeof raw.kty !== 'string') return null
  if (raw.use !== undefined && raw.use !== 'sig') return null
  const kid = typeof raw.kid === 'string' && raw.kid.length > 0 ? raw.kid : undefined
  try {
    if (raw.kty === 'EC' && raw.crv === 'P-256' && (raw.alg === undefined || raw.alg === 'ES256')) {
      const key = await crypto.subtle.importKey('jwk', raw as unknown as JsonWebKey, { name: 'ECDSA', namedCurve: 'P-256' }, false, ['verify'])
      return { kid, alg: 'ES256', kty: 'EC', key }
    }
    if (raw.kty === 'RSA' && (raw.alg === undefined || raw.alg === 'RS256')) {
      const key = await crypto.subtle.importKey('jwk', raw as unknown as JsonWebKey, { name: 'RSASSA-PKCS1-v1_5', hash: 'SHA-256' }, false, ['verify'])
      return { kid, alg: 'RS256', kty: 'RSA', key }
    }
  } catch {
    return null
  }
  return null
}

async function fetchJwks(env: Pick<AuthConfig, 'SUPABASE_URL' | 'AUTH_PUBLISHABLE_KEY'>, forceRefresh: boolean): Promise<CachedKey[]> {
  const cached = jwksCache.get(env.SUPABASE_URL)
  if (!forceRefresh && cached && Date.now() - cached.fetchedAt < JWKS_TTL_MS) return cached.keys
  let response: Response
  try {
    response = await fetch(`${env.SUPABASE_URL}/auth/v1/.well-known/jwks.json`, {
      method: 'GET',
      signal: AbortSignal.timeout(5000),
      redirect: 'manual',
      headers: { apikey: env.AUTH_PUBLISHABLE_KEY },
    })
  } catch {
    throw new ProviderError(false, undefined, 'network')
  }
  if (!response.ok) throw new ProviderError(false, response.status, 'http')
  let payload: unknown
  try { payload = await response.json() } catch { throw new ProviderError(false) }
  if (!isRecord(payload) || !Array.isArray(payload.keys)) throw new ProviderError(false)
  const imported = (await Promise.all(payload.keys.map(importJwk))).filter((item): item is CachedKey => item !== null)
  jwksCache.set(env.SUPABASE_URL, { keys: imported, fetchedAt: Date.now() })
  return imported
}

function matchingKeys(keys: CachedKey[], alg: SupportedAlg, kid?: string) {
  return keys.filter((item) => {
    if (item.alg && item.alg !== alg) return false
    if (kid !== undefined) return item.kid === kid
    return true
  })
}

async function verifySignature(alg: SupportedAlg, key: CryptoKey, signingInput: BufferSource, signature: BufferSource) {
  if (alg === 'ES256') {
    return crypto.subtle.verify({ name: 'ECDSA', hash: 'SHA-256' }, key, signature, signingInput)
  }
  return crypto.subtle.verify('RSASSA-PKCS1-v1_5', key, signature, signingInput)
}

function validateClaims(payload: Record<string, unknown>, env: Pick<AuthConfig, 'SUPABASE_URL'>, expectedUserId: string) {
  const now = Math.floor(Date.now() / 1000)
  if (typeof payload.sub !== 'string' || !uuidPattern.test(payload.sub) || payload.sub !== expectedUserId) throw new ProviderError(true)
  if (payload.iss !== `${env.SUPABASE_URL}/auth/v1`) throw new ProviderError(true)
  const aud = payload.aud
  const validAud = aud === 'authenticated' || (Array.isArray(aud) && aud.includes('authenticated'))
  if (!validAud) throw new ProviderError(true)
  if (typeof payload.exp !== 'number' || !Number.isFinite(payload.exp) || payload.exp <= now) throw new ProviderError(true)
  if (payload.nbf !== undefined && (typeof payload.nbf !== 'number' || !Number.isFinite(payload.nbf) || payload.nbf > now)) throw new ProviderError(true)
}

export async function verifyAccessToken(
  env: Pick<AuthConfig, 'SUPABASE_URL' | 'AUTH_PUBLISHABLE_KEY'>,
  accessToken: string,
  expectedUserId: string,
): Promise<string> {
  const parts = accessToken.split('.')
  if (parts.length !== 3 || parts.some((part) => !part)) throw new ProviderError(true)
  const [headerPart, payloadPart, signaturePart] = parts
  const header = parseJsonPart(headerPart)
  const alg = header.alg
  if (typeof alg !== 'string' || alg.toLowerCase() === 'none') throw new ProviderError(true)

  // Desteklenmeyen simetrik/eski algoritmalarda doğrulamayı atlama; canlı /auth/v1/user yoluna düş.
  if (alg !== 'ES256' && alg !== 'RS256') {
    if (await verifiedUser(env, accessToken) !== expectedUserId) throw new ProviderError(true)
    return expectedUserId
  }

  const payload = parseJsonPart(payloadPart)
  validateClaims(payload, env, expectedUserId)

  const signature = decodeBase64url(signaturePart)
  const signingInput = new TextEncoder().encode(`${headerPart}.${payloadPart}`)
  const kid = typeof header.kid === 'string' && header.kid.length > 0 ? header.kid : undefined

  let keys = await fetchJwks(env, false)
  let candidates = matchingKeys(keys, alg, kid)

  // Bilinmeyen kid (anahtar rotasyonu) durumunda JWKS önbelleğini yalnızca bir kez yenile.
  if (candidates.length === 0) {
    keys = await fetchJwks(env, true)
    candidates = matchingKeys(keys, alg, kid)
    if (candidates.length === 0) throw new ProviderError(true)
  }

  for (const candidate of candidates) {
    if (await verifySignature(alg, candidate.key, signingInput, signature)) return expectedUserId
  }

  // kid olmadan gelen token önbellekteki eski anahtarla doğrulanmadıysa bir kez yenileyip tekrar dene.
  if (kid === undefined) {
    keys = await fetchJwks(env, true)
    candidates = matchingKeys(keys, alg, undefined)
    for (const candidate of candidates) {
      if (await verifySignature(alg, candidate.key, signingInput, signature)) return expectedUserId
    }
  }

  throw new ProviderError(true)
}
