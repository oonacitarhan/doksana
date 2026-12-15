import { createServer } from 'node:http'
import { createHash, randomUUID } from 'node:crypto'
import type { AddressInfo } from 'node:net'

const b64url = (data: Uint8Array | string) => Buffer.from(data).toString('base64url')

async function makeKey(kid: string) {
  const pair = await crypto.subtle.generateKey({ name: 'ECDSA', namedCurve: 'P-256' }, true, ['sign', 'verify'])
  const pub = await crypto.subtle.exportKey('jwk', pair.publicKey)
  return { kid, privateKey: pair.privateKey, jwk: { ...pub, kid, alg: 'ES256', use: 'sig' } }
}

/** Yalnız test: Auth ağ sınırını modeller; ürün içinde sahte giriş yolu yoktur. */
export async function authProvider() {
  const codes = new Map<string, { challenge: string; user: string }>()
  const access = new Map<string, string>(); const refresh = new Map<string, string>()
  let rotations = 0; let unavailable = false; let google = true
  let activeKey = await makeKey('key-1')
  let jwks: Record<string, unknown>[] = [activeKey.jwk]
  let issuer = ''

  const signJwt = async (user: string, expiresIn = 3600) => {
    const now = Math.floor(Date.now() / 1000)
    const header = b64url(JSON.stringify({ alg: 'ES256', typ: 'JWT', kid: activeKey.kid }))
    const payload = b64url(JSON.stringify({ sub: user, iss: `${issuer}/auth/v1`, aud: 'authenticated', iat: now, exp: now + expiresIn, jti: randomUUID() }))
    const sig = new Uint8Array(await crypto.subtle.sign({ name: 'ECDSA', hash: 'SHA-256' }, activeKey.privateKey, new TextEncoder().encode(`${header}.${payload}`)))
    return `${header}.${payload}.${b64url(sig)}`
  }

  const tokens = async (user: string) => {
    const a = await signJwt(user); const r = randomUUID(); access.set(a, user); refresh.set(r, user)
    return { access_token: a, refresh_token: r, expires_in: 3600, token_type: 'bearer', provider_token: 'NEVER-STORE-GOOGLE-TOKEN', user: { id: 'UNTRUSTED' } }
  }

  const server = createServer(async (req, res) => {
    const url = new URL(req.url!, 'http://127.0.0.1')
    const send = (data: unknown, status = 200) => { res.writeHead(status, { 'Content-Type': 'application/json' }); res.end(JSON.stringify(data)) }
    if (unavailable) return send({}, 503)
    if (url.pathname === '/auth/v1/.well-known/jwks.json') return send({ keys: jwks })
    if(req.method==='DELETE'&&url.pathname.startsWith('/auth/v1/admin/users/')) {
      if(req.headers.apikey!=='test-admin')return send({},401)
      const id=url.pathname.split('/').at(-1)
      for(const [key,value] of access)if(value===id)access.delete(key)
      for(const [key,value] of refresh)if(value===id)refresh.delete(key)
      return send({})
    }
    if (req.headers.apikey !== 'test-publishable') return send({}, 401)
    if (url.pathname === '/auth/v1/user') {
      const user = access.get(req.headers.authorization?.replace('Bearer ', '') ?? '')
      return user ? send({ id: user, identities: [{ provider: google ? 'google' : 'email' }] }) : send({}, 401)
    }
    const chunks = []; for await (const chunk of req) chunks.push(Buffer.from(chunk))
    const body = JSON.parse(Buffer.concat(chunks).toString() || '{}')
    if (url.pathname === '/auth/v1/token' && url.searchParams.get('grant_type') === 'pkce') {
      const code = codes.get(body.auth_code); codes.delete(body.auth_code)
      if (!code || createHash('sha256').update(body.code_verifier).digest('base64url') !== code.challenge) return send({}, 400)
      return send(await tokens(code.user))
    }
    if (url.pathname === '/auth/v1/token' && url.searchParams.get('grant_type') === 'refresh_token') {
      const user = refresh.get(body.refresh_token); refresh.delete(body.refresh_token)
      if (!user) return send({}, 400)
      rotations++; await new Promise((resolve) => setTimeout(resolve, 150))
      return send(await tokens(user))
    }
    if (url.pathname === '/auth/v1/logout') return send({})
    send({}, 404)
  })
  await new Promise<void>((resolve) => server.listen(0, '127.0.0.1', resolve))
  issuer = `http://127.0.0.1:${(server.address() as AddressInfo).port}`
  return {
    url: issuer,
    code(authorize: URL, user: string) { const code = randomUUID(); codes.set(code, { challenge: authorize.searchParams.get('code_challenge')!, user }); return code },
    get rotations() { return rotations },
    async rotateKey(kid = `key-${Date.now()}`) { activeKey = await makeKey(kid); jwks = [activeKey.jwk] },
    unavailable(value: boolean) { unavailable = value }, google(value: boolean) { google = value },
    close: () => new Promise<void>((resolve, reject) => server.close((error) => error ? reject(error) : resolve())),
  }
}
