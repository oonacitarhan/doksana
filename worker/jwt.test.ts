import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest'
import { clearJwksCache, verifyAccessToken } from './jwt'
import { ProviderError } from './provider'

const env = { SUPABASE_URL: 'https://project.supabase.co', AUTH_PUBLISHABLE_KEY: 'publishable-test' }
const userId = 'a0000000-0000-4000-8000-000000000001'
const b64url = (data: Uint8Array | string) => Buffer.from(data).toString('base64url')

async function makeEcKey(kid: string) {
  const pair = await crypto.subtle.generateKey({ name: 'ECDSA', namedCurve: 'P-256' }, true, ['sign', 'verify']) as CryptoKeyPair
  const pub = await crypto.subtle.exportKey('jwk', pair.publicKey)
  return { kid, privateKey: pair.privateKey, jwk: { ...pub, kid, alg: 'ES256', use: 'sig' } }
}

async function makeRsaKey(kid: string) {
  const pair = await crypto.subtle.generateKey(
    { name: 'RSASSA-PKCS1-v1_5', modulusLength: 2048, publicExponent: new Uint8Array([1, 0, 1]), hash: 'SHA-256' },
    true,
    ['sign', 'verify'],
  ) as CryptoKeyPair
  const pub = await crypto.subtle.exportKey('jwk', pair.publicKey)
  return { kid, privateKey: pair.privateKey, jwk: { ...pub, kid, alg: 'RS256', use: 'sig' } }
}

async function signJwt(
  key: CryptoKey,
  alg: 'ES256' | 'RS256',
  kid: string,
  claims: Record<string, unknown>,
) {
  const header = b64url(JSON.stringify({ alg, typ: 'JWT', kid }))
  const payload = b64url(JSON.stringify(claims))
  const input = new TextEncoder().encode(`${header}.${payload}`)
  const sig = new Uint8Array(await crypto.subtle.sign(
    alg === 'ES256' ? { name: 'ECDSA', hash: 'SHA-256' } : 'RSASSA-PKCS1-v1_5',
    key,
    input,
  ))
  return `${header}.${payload}.${b64url(sig)}`
}

function validClaims(overrides: Record<string, unknown> = {}) {
  const now = Math.floor(Date.now() / 1000)
  return { sub: userId, iss: `${env.SUPABASE_URL}/auth/v1`, aud: 'authenticated', iat: now, exp: now + 3600, ...overrides }
}

beforeEach(() => clearJwksCache())
afterEach(() => vi.unstubAllGlobals())

describe('Yerel Web Crypto JWT doğrulaması', () => {
  it('ES256 ve RS256 tokenları önbellekli JWKS ile yerel doğrular; sonraki çağrılarda ağ isteği yapmaz', async () => {
    const ec = await makeEcKey('ec-1')
    const rsa = await makeRsaKey('rsa-1')
    const upstream = vi.fn().mockResolvedValue(Response.json({ keys: [ec.jwk, rsa.jwk] }))
    vi.stubGlobal('fetch', upstream)

    const ecToken = await signJwt(ec.privateKey, 'ES256', 'ec-1', validClaims())
    const rsaToken = await signJwt(rsa.privateKey, 'RS256', 'rsa-1', validClaims())

    expect(await verifyAccessToken(env, ecToken, userId)).toBe(userId)
    expect(await verifyAccessToken(env, rsaToken, userId)).toBe(userId)
    expect(await verifyAccessToken(env, ecToken, userId)).toBe(userId)
    expect(upstream).toHaveBeenCalledTimes(1)
    expect(upstream.mock.calls[0][0]).toBe(`${env.SUPABASE_URL}/auth/v1/.well-known/jwks.json`)
  })

  it('süresi dolmuş, tahrif edilmiş, yanlış sub/iss/aud veya alg=none tokenları yerel reddeder', async () => {
    const ec = await makeEcKey('ec-1')
    const upstream = vi.fn().mockResolvedValue(Response.json({ keys: [ec.jwk] }))
    vi.stubGlobal('fetch', upstream)

    const valid = await signJwt(ec.privateKey, 'ES256', 'ec-1', validClaims())
    expect(await verifyAccessToken(env, valid, userId)).toBe(userId)
    expect(upstream).toHaveBeenCalledTimes(1)

    const expired = await signJwt(ec.privateKey, 'ES256', 'ec-1', validClaims({ exp: Math.floor(Date.now() / 1000) - 5 }))
    const wrongSub = await signJwt(ec.privateKey, 'ES256', 'ec-1', validClaims({ sub: 'a0000000-0000-4000-8000-000000000099' }))
    const wrongIss = await signJwt(ec.privateKey, 'ES256', 'ec-1', validClaims({ iss: 'https://evil.example/auth/v1' }))
    const wrongAud = await signJwt(ec.privateKey, 'ES256', 'ec-1', validClaims({ aud: 'other' }))
    const parts = valid.split('.')
    const tampered = `${parts[0]}.${parts[1]}.${parts[2].slice(0, -2)}AA`
    const algNone = `${b64url(JSON.stringify({ alg: 'none', typ: 'JWT' }))}.${b64url(JSON.stringify(validClaims()))}.sig`

    for (const bad of [expired, wrongSub, wrongIss, wrongAud, tampered, algNone, 'not-a-jwt']) {
      await expect(verifyAccessToken(env, bad, userId)).rejects.toMatchObject({ invalid: true })
    }
    expect(upstream).toHaveBeenCalledTimes(1)
  })

  it('bilinmeyen kid (anahtar rotasyonu) JWKS önbelleğini yalnızca bir kez yeniler', async () => {
    const key1 = await makeEcKey('k1')
    const key2 = await makeEcKey('k2')
    let activeJwks = [key1.jwk]
    const upstream = vi.fn(async () => Response.json({ keys: activeJwks }))
    vi.stubGlobal('fetch', upstream)

    const token1 = await signJwt(key1.privateKey, 'ES256', 'k1', validClaims())
    expect(await verifyAccessToken(env, token1, userId)).toBe(userId)
    expect(upstream).toHaveBeenCalledTimes(1)

    // Anahtar rotasyonu: yeni kid ile gelen token tek bir JWKS yenilemesi tetikler.
    activeJwks = [key2.jwk]
    const token2 = await signJwt(key2.privateKey, 'ES256', 'k2', validClaims())
    expect(await verifyAccessToken(env, token2, userId)).toBe(userId)
    expect(upstream).toHaveBeenCalledTimes(2)

    // Hâlâ bilinmeyen kid: tek yenileme sonrası reddedilir, sonsuz yenileme yapmaz.
    const key3 = await makeEcKey('k3')
    const unknownToken = await signJwt(key3.privateKey, 'ES256', 'k3', validClaims())
    await expect(verifyAccessToken(env, unknownToken, userId)).rejects.toMatchObject({ invalid: true })
    expect(upstream).toHaveBeenCalledTimes(3)
  })

  it('desteklenmeyen algoritmada doğrulamayı atlamaz; canlı /auth/v1/user yoluna düşer', async () => {
    const hsToken = `${b64url(JSON.stringify({ alg: 'HS256', typ: 'JWT' }))}.${b64url(JSON.stringify(validClaims()))}.${b64url('sig')}`
    const upstream = vi.fn().mockResolvedValue(Response.json({ id: userId, identities: [{ provider: 'google' }] }))
    vi.stubGlobal('fetch', upstream)
    expect(await verifyAccessToken(env, hsToken, userId)).toBe(userId)
    expect(upstream).toHaveBeenCalledTimes(1)
    expect(upstream.mock.calls[0][0]).toBe(`${env.SUPABASE_URL}/auth/v1/user`)
  })

  it('JWKS erişilemezse 503’e yol açacak şekilde fail-closed hata fırlatır', async () => {
    const ec = await makeEcKey('ec-1')
    const token = await signJwt(ec.privateKey, 'ES256', 'ec-1', validClaims())
    vi.stubGlobal('fetch', vi.fn().mockResolvedValue(new Response('', { status: 500 })))
    await expect(verifyAccessToken(env, token, userId)).rejects.toSatisfy((e: unknown) => e instanceof ProviderError && !e.invalid)
  })
})
