import { afterEach, describe, expect, it, vi } from 'vitest'
import app from './index'
import { accountIdentity } from './session'

vi.mock('./session', () => ({ accountIdentity: vi.fn(), identity: vi.fn() }))

afterEach(() => {
  vi.unstubAllGlobals()
  vi.resetAllMocks()
})

const origin = 'http://127.0.0.1:5173'
const env = {
  DATABASE_RPC_URL: 'http://127.0.0.1:54321/rest/v1/rpc',
  DATABASE_SERVICE_KEY: 'TEST_ONLY',
  LOCAL_PROTOTYPE: 'true',
}

describe('GET /api/hesap isAdmin bayrağı', () => {
  it('misafir kullanıcıda isAdmin: false döndürür ve yönetici sorgusu yapmaz', async () => {
    vi.mocked(accountIdentity).mockResolvedValue(null)
    const upstream = vi.fn()
    vi.stubGlobal('fetch', upstream)

    const response = await app.request(`${origin}/api/hesap`, {}, env)
    expect(response.status).toBe(200)
    expect(await response.json()).toEqual({ signedIn: false, googleAvailable: false, provider: null, isAdmin: false })
    expect(upstream).not.toHaveBeenCalled()
  })

  it('giriş yapmış yönetici olmayan kullanıcıda isAdmin: false döndürür', async () => {
    vi.mocked(accountIdentity).mockResolvedValue('a'.repeat(64))
    vi.stubGlobal('fetch', vi.fn(async () => new Response('', { status: 403 })))

    const response = await app.request(`${origin}/api/hesap`, {}, env)
    expect(response.status).toBe(200)
    expect(await response.json()).toEqual({ signedIn: true, googleAvailable: false, provider: 'google', isAdmin: false })
  })

  it('yetkili yöneticide isAdmin: true döndürür', async () => {
    vi.mocked(accountIdentity).mockResolvedValue('a'.repeat(64))
    vi.stubGlobal('fetch', vi.fn(async () => Response.json({ admin: true })))

    const response = await app.request(`${origin}/api/hesap`, {}, env)
    expect(response.status).toBe(200)
    expect(await response.json()).toEqual({ signedIn: true, googleAvailable: false, provider: 'google', isAdmin: true })
  })

  it('geçici yönetici doğrulama hatasında hesap yanıtını bozmaz ve isAdmin: false döndürür', async () => {
    vi.mocked(accountIdentity).mockResolvedValue('a'.repeat(64))
    vi.stubGlobal('fetch', vi.fn(async () => new Response('', { status: 500 })))

    const response = await app.request(`${origin}/api/hesap`, {}, env)
    expect(response.status).toBe(200)
    expect(await response.json()).toEqual({ signedIn: true, googleAvailable: false, provider: 'google', isAdmin: false })
  })
})
