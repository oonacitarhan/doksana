import type { Context } from 'hono'
import { getCookie, setCookie, deleteCookie } from 'hono/cookie'
import { local, GameError, type GameEnv } from './http'
import { randomToken, tokenHash } from './credentials'

export const tokenPattern = /^[A-Za-z0-9_-]{43}$/
export const cookieName = (c: Context<GameEnv>, name: string) => `${local(c) ? '' : '__Host-'}doksana_${name}`
export function clearCookie(c: Context<GameEnv>, name: string) {
  deleteCookie(c, cookieName(c, name), { path: '/', secure: !local(c), httpOnly: true, sameSite: 'Lax' })
}
export async function prepareGuest(c: Context<GameEnv>): Promise<{ hash: string; commit: () => void }> {
  let token = getCookie(c, cookieName(c, 'guest'))
  if (!token || !tokenPattern.test(token)) token = randomToken()
  const hash = await tokenHash(token)
  // Eski oturum çerezini de aynı kimlikle kalıcı yap; tur/süre sunucuda korunur.
  const commit = () => setCookie(c, cookieName(c, 'guest'), token, {
    httpOnly: true, secure: !local(c), sameSite: 'Strict', path: '/', maxAge: 30 * 86400,
  })
  return { hash, commit }
}
export async function guestIdentity(c: Context<GameEnv>, create = false): Promise<string | null> {
  if (create) {
    const guest = await prepareGuest(c)
    guest.commit()
    return guest.hash
  }
  const token = getCookie(c, cookieName(c, 'guest'))
  if (!token || !tokenPattern.test(token)) return null
  return tokenHash(token)
}
export async function requiredGuest(c: Context<GameEnv>, create = false) {
  const hash = await guestIdentity(c, create)
  if (!hash) throw new GameError(401, 'Misafir oturumu bulunamadı.')
  return hash
}
