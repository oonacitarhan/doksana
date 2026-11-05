const encoder = new TextEncoder()
const base64url = (bytes: Uint8Array) => btoa(String.fromCharCode(...bytes)).replaceAll('+', '-').replaceAll('/', '_').replace(/=+$/, '')
const decode = (value: string) => Uint8Array.from(atob(value.replaceAll('-', '+').replaceAll('_', '/')), (char) => char.charCodeAt(0))
export const randomToken = () => base64url(crypto.getRandomValues(new Uint8Array(32)))
export async function tokenHash(value: string) {
  const bytes = new Uint8Array(await crypto.subtle.digest('SHA-256', encoder.encode(value)))
  return Array.from(bytes, (byte) => byte.toString(16).padStart(2, '0')).join('')
}
export async function pkceChallenge(verifier: string) {
  return base64url(new Uint8Array(await crypto.subtle.digest('SHA-256', encoder.encode(verifier))))
}
async function encryptionKey(value: string) {
  if (!/^[A-Za-z0-9_-]{43}$/.test(value)) throw new Error('Oturum şifreleme ayarı geçersiz.')
  const bytes = decode(value)
  if (bytes.length !== 32) throw new Error('Oturum şifreleme ayarı geçersiz.')
  return crypto.subtle.importKey('raw', bytes, 'AES-GCM', false, ['encrypt', 'decrypt'])
}
export async function seal(key: string, context: string, value: unknown) {
  const data = encoder.encode(JSON.stringify(value))
  if (data.length > 24_000) throw new Error('Oturum kaydı çok büyük.')
  const iv = crypto.getRandomValues(new Uint8Array(12))
  const encrypted = await crypto.subtle.encrypt({ name: 'AES-GCM', iv, additionalData: encoder.encode(context) }, await encryptionKey(key), data)
  return `v1.${base64url(iv)}.${base64url(new Uint8Array(encrypted))}`
}
export async function unseal(key: string, context: string, value: string): Promise<unknown> {
  if (value.length > 33_000) throw new Error('Geçersiz oturum kaydı.')
  const [version, nonce, ciphertext, extra] = value.split('.')
  if (version !== 'v1' || !nonce || !ciphertext || extra || !/^[A-Za-z0-9_-]{16}$/.test(nonce)) throw new Error('Geçersiz oturum kaydı.')
  const data = await crypto.subtle.decrypt({ name: 'AES-GCM', iv: decode(nonce), additionalData: encoder.encode(context) },
    await encryptionKey(key), decode(ciphertext))
  return JSON.parse(new TextDecoder().decode(data)) as unknown
}
