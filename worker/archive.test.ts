import { it, expect } from 'vitest'
import { parseArchive, parseArchivePreview } from '../shared/archive'
import { validDay } from '../shared/day'

it('arşiv yanıtından yalnız izinli alanları seçer; sıralama/imleç, konu ve puan bozukluğunu reddeder', () => {
  const day = {
    play_date: '2026-11-05',
    is_demo: true,
    topics: ['Süper Lig', 'Millî Takım'],
    active_round_id: null,
    official_result: null,
    last_practice: { total_points: 100, completed_at: '2026-11-06T00:00:00Z', secret: 'saklı' },
    best_practice: null,
    answer_key: ['saklı'],
    scope_note: 'gizli-kapsam',
  }
  const page = { days: [day], next_before: null, server_now: '2026-11-06T00:00:00Z' }
  const parsed = parseArchive(page)
  expect(parsed.days[0].topics).toEqual(['Süper Lig', 'Millî Takım'])
  expect(JSON.stringify(parsed)).not.toContain('saklı')
  expect(JSON.stringify(parsed)).not.toContain('gizli-kapsam')
  expect(() => parseArchive({ ...page, days: [day, day] })).toThrow()
  expect(() => parseArchive({ ...page, next_before: '2026-11-05' })).toThrow()
  expect(() => parseArchive({ ...page, days: [{ ...day, last_practice: { ...day.last_practice, total_points: 550 } }] })).toThrow()
  expect(() => parseArchive({ ...page, days: [{ ...day, topics: [123] }] })).toThrow()
  expect(() => parseArchive({ ...page, days: [{ ...day, topics: [''] }] })).toThrow()
  expect(() => parseArchive({ ...page, days: [{ ...day, topics: ['1', '2', '3', '4', '5', '6'] }] })).toThrow()
})

it('arşiv önizleme yanıtını sıkı doğrular; fazladan alanları ayıklar', () => {
  const day = {
    play_date: '2026-11-05',
    is_demo: false,
    topics: [' Süper Lig ', 'Avrupa Kupaları'],
    official_result: { total_points: 500, completed_at: '2026-11-05T12:00:00Z' },
    answer_key: ['saklı-cevap'],
    prompt: 'gizli-soru',
    scope_note: 'gizli-kapsam',
  }
  const page = { days: [day], next_before: null, server_now: '2026-11-06T00:00:00Z', extra: 'saklı' }
  const parsed = parseArchivePreview(page)
  expect(parsed).toEqual({
    days: [{ play_date: '2026-11-05', is_demo: false, topics: ['Süper Lig', 'Avrupa Kupaları'] }],
    next_before: null,
    server_now: '2026-11-06T00:00:00Z',
  })
  expect(JSON.stringify(parsed)).not.toMatch(/saklı|gizli|official_result/)
  expect(() => parseArchivePreview({ ...page, days: [{ ...day, play_date: '2026-02-30' }] })).toThrow()
  expect(() => parseArchivePreview({ ...page, days: [day, { ...day, play_date: '2026-11-06' }] })).toThrow()
  expect(() => parseArchivePreview({ ...page, next_before: '2026-11-05' })).toThrow()
  expect(() => parseArchivePreview({ ...page, days: [{ ...day, topics: ['Süper Lig', null] }] })).toThrow()
  expect(() => parseArchivePreview({ ...page, days: [{ ...day, topics: 'Süper Lig' }] })).toThrow()
})

it('ISO tarihini takvimle doğrular; URL ve taşmış gün kabul etmez', () => {
  expect(validDay('2026-02-28')).toBe(true)
  for (const value of ['2026-02-30', '2026-13-01', '//evil.example', '2026-1-01', '0000-00-00']) expect(validDay(value)).toBe(false)
})
