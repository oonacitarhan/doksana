import { it, expect } from 'vitest'
import { seal, unseal, randomToken, tokenHash, pkceChallenge } from './credentials'

it('PKCE S256 değeri RFC 7636 örneğiyle aynıdır; opak token 256 bit rastgeledir', async () => {
  expect(await pkceChallenge('dBjftJeZ4CVP-mB92K27uhbUJU1p1r_wW1gFWFOEjXk'))
    .toBe('E9Melhoa2OwvFrEMTJguCHaoeK1t8URWbuGJSstw-cM')
  const first = randomToken(); const second = randomToken()
  expect(first).toMatch(/^[A-Za-z0-9_-]{43}$/)
  expect(first).not.toBe(second)
  expect(await tokenHash(first)).toMatch(/^[a-f0-9]{64}$/)
})

it('tokenları ayrı rastgele IV ile şifreler; kayıt bağlamı/anahtar değişince açmaz', async () => {
  const key = randomToken(); const data = { accessToken: 'test-access', refreshToken: 'test-refresh' }
  const first = await seal(key, 'session:one', data)
  const second = await seal(key, 'session:one', data)
  expect(first).not.toBe(second)
  expect(first).not.toContain('test-refresh')
  expect(await unseal(key, 'session:one', first)).toEqual(data)
  await expect(unseal(key, 'session:other', first)).rejects.toThrow()
  await expect(unseal(randomToken(), 'session:one', first)).rejects.toThrow()
  await expect(unseal(key, 'session:one', first.slice(0, -5) + 'AAAAA')).rejects.toThrow()
})

it('eksik anahtar veya bozuk şifreli kaydı kabul etmez', async () => {
  await expect(seal('bad', 'oauth:test', {})).rejects.toThrow()
  await expect(unseal(randomToken(), 'oauth:test', 'v0.invalid.invalid')).rejects.toThrow()
})
