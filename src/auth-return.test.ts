import { describe, it, expect } from 'vitest'
import { isReturnPath, resolveReturnPath } from '../shared/auth'

describe('OAuth dönüş yolu doğrulaması', () => {
  it('yalnızca izinli sabit iç yolları kabul eder', () => {
    for (const path of ['/', '/hesap', '/arsiv', '/siralama']) {
      expect(isReturnPath(path)).toBe(true)
      expect(resolveReturnPath(path, '/hesap')).toBe(path)
    }
  })

  it('harici adresleri ve izinli olmayan yolları reddedip yedek yola döner', () => {
    for (const invalid of [null, undefined, '', 'https://evil.example', '//evil.example', '/yonetim', '/arsiv/tur/123', '/arsiv?x=1']) {
      expect(isReturnPath(invalid)).toBe(false)
      expect(resolveReturnPath(invalid, '/hesap')).toBe('/hesap')
      expect(resolveReturnPath(invalid, '/')).toBe('/')
    }
  })
})
