import { describe, it, expect } from 'vitest'
import { formatTurkishDay, istanbulDay, shiftDay, validDay } from './day'

describe('shared/day yardımcıları', () => {
  it('validDay takvim sınırlarını doğrular', () => {
    expect(validDay('2026-11-06')).toBe(true)
    expect(validDay('2024-02-29')).toBe(true)
    expect(validDay('2026-02-29')).toBe(false)
    expect(validDay('2026-11-6')).toBe(false)
  })

  it('shiftDay UTC takvim aritmetiğiyle ay, yıl ve artık yıl sınırlarını doğru kaydırır', () => {
    expect(shiftDay('2026-11-06', -1)).toBe('2026-11-05')
    expect(shiftDay('2026-11-06', 1)).toBe('2026-11-07')
    expect(shiftDay('2026-01-01', -1)).toBe('2025-12-31')
    expect(shiftDay('2024-02-28', 1)).toBe('2024-02-29')
    expect(shiftDay('2024-03-01', -1)).toBe('2024-02-29')
    expect(() => shiftDay('2026-02-30', 1)).toThrow()
    expect(() => shiftDay('2026-11-06', 1.5)).toThrow()
  })

  it('istanbulDay sunucu zamanını Europe/Istanbul gününe çevirir', () => {
    expect(istanbulDay('2026-11-06T20:59:59Z')).toBe('2026-11-06')
    expect(istanbulDay('2026-11-06T21:00:00Z')).toBe('2026-11-07')
    expect(istanbulDay(new Date('2026-12-31T21:30:00Z'))).toBe('2027-01-01')
    expect(() => istanbulDay('gecersiz')).toThrow()
  })

  it('formatTurkishDay tarihi Türkçe uzun biçimde gösterir', () => {
    expect(formatTurkishDay('2026-11-06')).toBe('6 Kasım 2026')
    expect(formatTurkishDay('2026-01-01')).toBe('1 Ocak 2026')
    expect(() => formatTurkishDay('2026-02-30')).toThrow()
  })
})
