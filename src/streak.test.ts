import { describe, expect, it } from 'vitest'
import { formatCountdown } from './streak'

describe('formatCountdown', () => {
  it('saniyeyi HH:MM:SS biçiminde sıfır dolgulu döndürür', () => {
    expect(formatCountdown(0)).toBe('00:00:00')
    expect(formatCountdown(5)).toBe('00:00:05')
    expect(formatCountdown(65)).toBe('00:01:05')
    expect(formatCountdown(4 * 3600 + 18 * 60 + 22)).toBe('04:18:22')
    expect(formatCountdown(23 * 3600 + 59 * 60 + 59)).toBe('23:59:59')
  })

  it('negatif veya kesirli değerleri güvenli biçimde sınırlar', () => {
    expect(formatCountdown(-15)).toBe('00:00:00')
    expect(formatCountdown(3661.9)).toBe('01:01:01')
  })
})
