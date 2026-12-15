import { rateBucket } from './rate-limit'
import { getCookie, setCookie } from 'hono/cookie'
import { Hono } from 'hono'
import { GameError, local, rpc, type GameEnv } from './http'
import { cookieName, clearCookie, guestIdentity, tokenPattern } from './guest'
import { randomToken, tokenHash, pkceChallenge, seal, unseal } from './credentials'
import { config, authAvailable, exchange, verifiedUser, revokeProvider, parseTokens, ProviderError } from './provider'
import { accountIdentity } from './session'
import { isRecord } from '../shared/game'

const auth = new Hono<GameEnv>()
auth.get('/hesap', async (c) => {
  const owner = await accountIdentity(c)
  let isAdmin = false
  if (owner) {
    try {
      const status = await rpc(c, 'doksana_admin_read', { p_hash: owner, p_view: 'status', p_id: null, p_cursor: null })
      isAdmin = isRecord(status) && status.admin === true
    } catch {
      isAdmin = false
    }
  }
  return c.json({ signedIn: Boolean(owner), googleAvailable: authAvailable(c.env), provider: owner ? 'google' : null, isAdmin })
})
auth.post('/auth/google', async (c) => {
  const env = config(c)
  if (c.req.header('Content-Type')?.split(';')[0].trim() !== 'application/x-www-form-urlencoded') throw new GameError(400, 'Giriş formu geçersiz.')
  const fields = new URLSearchParams(await c.req.text())
  const path = fields.get('returnTo') ?? '/hesap'
  if (!['/', '/hesap'].includes(path) || Array.from(fields.keys()).some((key) => key !== 'returnTo') || fields.getAll('returnTo').length > 1) throw new GameError(400, 'Dönüş yolu geçersiz.')
  const state = randomToken(); const browser = randomToken(); const verifier = randomToken()
  const stateHash = await tokenHash(state)
  const address = c.req.header('CF-Connecting-IP')
  if (!address && !local(c)) throw new GameError(503, 'Giriş bağlantısı hazır değil.')
  // Üretimde bağımsız günlük HMAC; açık loopback prototipinde sabit sentetik ağ.
  const rateHash = await rateBucket(c, 'login', local(c) ? 'local' : address!) ?? await tokenHash('local-prototype-network')
  await rpc(c, 'doksana_begin_oauth', { p_state_hash: stateHash, p_browser_hash: await tokenHash(browser),
    p_verifier_cipher: await seal(env.SESSION_ENCRYPTION_KEY, `oauth:${stateHash}`, verifier),
    p_rate_hash: rateHash, p_guest_hash: await guestIdentity(c), p_return_path: path })
  setCookie(c, cookieName(c, 'oauth'), browser, { httpOnly: true, secure: !local(c), sameSite: 'Lax', path: '/', maxAge: 600 })
  const callback = new URL('/api/auth/callback', env.APP_ORIGIN); callback.searchParams.set('state', state)
  const authorize = new URL('/auth/v1/authorize', env.SUPABASE_URL)
  authorize.searchParams.set('provider', 'google'); authorize.searchParams.set('redirect_to', callback.href)
  authorize.searchParams.set('scopes', 'openid email profile')
  authorize.searchParams.set('code_challenge', await pkceChallenge(verifier)); authorize.searchParams.set('code_challenge_method', 's256')
  return c.redirect(authorize.href, 303)
})
auth.get('/auth/callback', async (c) => {
  const env = config(c); const query = new URL(c.req.url).searchParams
  const state = query.get('state'); const browser = getCookie(c, cookieName(c, 'oauth'))
  if (!state || !browser || !tokenPattern.test(state) || !tokenPattern.test(browser) || query.getAll('state').length !== 1) {
    return c.redirect('/hesap?giris=basarisiz', 303)
  }
  let phase = 'state'
  try {
    const stateHash = await tokenHash(state); const browserHash = await tokenHash(browser)
    const attempt = await rpc(c, 'doksana_consume_oauth', { p_state_hash: stateHash, p_browser_hash: browserHash })
    if (!isRecord(attempt) || typeof attempt.verifier_cipher !== 'string' || !['/', '/hesap'].includes(String(attempt.return_path))) throw new Error('Giriş kaydı geçersiz.')
    clearCookie(c, 'oauth')
    if (query.has('error')) return c.redirect('/hesap?giris=iptal', 303)
    const code = query.get('code')
    if (!code || code.length > 2048 || query.getAll('code').length !== 1) throw new Error('Kod geçersiz.')
    const verifier = await unseal(env.SESSION_ENCRYPTION_KEY, `oauth:${stateHash}`, attempt.verifier_cipher)
    if (typeof verifier !== 'string' || !tokenPattern.test(verifier)) throw new Error('PKCE geçersiz.')
    phase = 'pkce'
    const tokens = await exchange(env, 'pkce', { auth_code: code, code_verifier: verifier })
    phase = 'identity'
    const user = await verifiedUser(env, tokens.accessToken)
    const session = randomToken(); const hash = await tokenHash(session)
    phase = 'session'
    const linked = await rpc(c, 'doksana_complete_login', { p_state_hash: stateHash, p_browser_hash: browserHash,
      p_user: user, p_session_hash: hash, p_token_cipher: await seal(env.SESSION_ENCRYPTION_KEY, `session:${hash}`, tokens),
      p_access_expires: new Date(Date.now() + tokens.expiresIn * 1000).toISOString() })
    // Önceki cihaz oturumu ancak yeni giriş DB'de tamamlandıktan sonra bırakılır.
    const previous = getCookie(c, cookieName(c, 'session'))
    if (previous && tokenPattern.test(previous)) await rpc(c, 'doksana_drop_session', { p_hash: await tokenHash(previous), p_lease: null }).catch(() => undefined)
    setCookie(c, cookieName(c, 'session'), session, { httpOnly: true, secure: !local(c), sameSite: 'Lax', path: '/', maxAge: 30 * 86400 })
    clearCookie(c, 'guest')
    const kept = isRecord(linked) && linked.claim === 'account_kept'
    return c.redirect(`${attempt.return_path}?giris=basarili${kept ? '&tur=hesap_korundu' : ''}`, 303)
  } catch (error) {
    console.warn('Google dönüşü tamamlanamadı.', { phase, providerStatus: error instanceof ProviderError ? error.status : undefined, kind: error instanceof ProviderError ? error.kind : 'internal' })
    return c.redirect('/hesap?giris=basarisiz', 303)
  }
})
auth.post('/auth/cikis', async (c) => {
  const token = getCookie(c, cookieName(c, 'session'))
  if (token && tokenPattern.test(token)) {
    const hash = await tokenHash(token)
    const session = await rpc(c, 'doksana_get_session', { p_hash: hash })
    await rpc(c, 'doksana_drop_session', { p_hash: hash, p_lease: null })
    if (isRecord(session) && typeof session.token_cipher === 'string' && authAvailable(c.env)) {
      try {
        const env = config(c)
        const tokens = parseTokens(await unseal(env.SESSION_ENCRYPTION_KEY, `session:${hash}`, session.token_cipher))
        await revokeProvider(env, tokens.accessToken)
      } catch { /* Yerel oturum iptal edildi; sağlayıcı hatası tokenı geri getirmez. */ }
    }
  }
  clearCookie(c, 'session'); clearCookie(c, 'guest'); clearCookie(c, 'oauth')
  return c.redirect('/hesap?cikis=tamam', 303)
})
export default auth
