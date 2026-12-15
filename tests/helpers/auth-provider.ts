import { createServer } from 'node:http'
import { createHash, randomUUID } from 'node:crypto'
import type { AddressInfo } from 'node:net'

/** Yalnız test: Auth ağ sınırını modeller; ürün içinde sahte giriş yolu yoktur. */
export async function authProvider() {
  const codes = new Map<string, { challenge: string; user: string }>()
  const access = new Map<string, string>(); const refresh = new Map<string, string>()
  let rotations = 0; let unavailable = false; let google = true; let refreshDelayMs = 150
  const tokens = (user: string) => {
    const a = randomUUID(); const r = randomUUID(); access.set(a, user); refresh.set(r, user)
    return { access_token: a, refresh_token: r, expires_in: 3600, token_type: 'bearer', provider_token: 'NEVER-STORE-GOOGLE-TOKEN', user: { id: 'UNTRUSTED' } }
  }
  const server = createServer(async (req, res) => {
    const url = new URL(req.url!, 'http://127.0.0.1')
    const send = (data: unknown, status = 200) => { res.writeHead(status, { 'Content-Type': 'application/json' }); res.end(JSON.stringify(data)) }
    if (unavailable) return send({}, 503)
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
      return send(tokens(code.user))
    }
    if (url.pathname === '/auth/v1/token' && url.searchParams.get('grant_type') === 'refresh_token') {
      const user = refresh.get(body.refresh_token); refresh.delete(body.refresh_token)
      if (!user) return send({}, 400)
      rotations++; await new Promise((resolve) => setTimeout(resolve, refreshDelayMs))
      return send(tokens(user))
    }
    if (url.pathname === '/auth/v1/logout') return send({})
    send({}, 404)
  })
  await new Promise<void>((resolve) => server.listen(0, '127.0.0.1', resolve))
  return {
    url: `http://127.0.0.1:${(server.address() as AddressInfo).port}`,
    code(authorize: URL, user: string) { const code = randomUUID(); codes.set(code, { challenge: authorize.searchParams.get('code_challenge')!, user }); return code },
    get rotations() { return rotations },
    unavailable(value: boolean) { unavailable = value }, google(value: boolean) { google = value },
    refreshDelay(ms: number) { refreshDelayMs = ms },
    revokeRefreshTokens() { refresh.clear() },
    close: () => new Promise<void>((resolve, reject) => server.close((error) => error ? reject(error) : resolve())),
  }
}
