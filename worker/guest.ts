import type { Context } from 'hono'
import { getCookie, setCookie, deleteCookie } from 'hono/cookie'
import { local, GameError, type GameEnv } from './http'
import { randomToken, tokenHash } from './credentials'

export const tokenPattern = /^[A-Za-z0-9_-]{43}$/
export const cookieName = (c: Context<GameEnv>, name: string) => `${local(c) ? '' : '__Host-'}doksana_${name}`
export function clearCookie(c: Context<GameEnv>, name: string) {
  deleteCookie(c, cookieName(c, name), { path: '/', secure: !local(c), httpOnly: true, sameSite: 'Lax' })
}
export function setGuestCookie(c: Context<GameEnv>, token: string) {
  // Eski oturum çerezini de aynı kimlikle kalıcı yap; tur/süre sunucuda korunur.
  setCookie(c, cookieName(c, 'guest'), token, {
    httpOnly: true, secure: !local(c), sameSite: 'Strict', path: '/', maxAge: 30 * 86400,
  })
}
export async function resolveGuest(c: Context<GameEnv>, create = false): Promise<{ token: string; hash: string } | null> {
  let token = getCookie(c, cookieName(c, 'guest'))
  if (!token || !tokenPattern.test(token)) {
    if (!create) return null
    token = randomToken()
  }
  return { token, hash: await tokenHash(token) }
}
export async function guestIdentity(c: Context<GameEnv>, create = false): Promise<string | null> {
  const resolved = await resolveGuest(c, create)
  if (!resolved) return null
  if (create) setGuestCookie(c, resolved.token)
  return resolved.hash
}
export async function requiredGuest(c: Context<GameEnv>, create = false) {
  const hash = await guestIdentity(c, create)
  if (!hash) throw new GameError(401, 'Misafir oturumu bulunamadı.')
  return hash
}
