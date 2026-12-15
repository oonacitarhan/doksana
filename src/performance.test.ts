import { describe, expect, it } from 'vitest'
import { MIN_PERCENTILE_PLAYERS, parseRoundPercentile, performanceBand, performanceBands } from '../shared/performance'

describe('Performans kademeleri', () => {
  it('0–500 ölçeğini beş Türk futbolu kademesine eksiksiz böler', () => {
    expect(performanceBands.map((b) => b.label)).toEqual([
      'Halı Saha',
      'Amatör Lig',
      '1. Lig',
      'Süper Lig',
      'Doksana Efsanesi',
    ])
    expect(performanceBand(0).label).toBe('Halı Saha')
    expect(performanceBand(99).label).toBe('Halı Saha')
    expect(performanceBand(100).label).toBe('Amatör Lig')
    expect(performanceBand(199).label).toBe('Amatör Lig')
    expect(performanceBand(200).label).toBe('1. Lig')
    expect(performanceBand(299).label).toBe('1. Lig')
    expect(performanceBand(300).label).toBe('Süper Lig')
    expect(performanceBand(320).label).toBe('Süper Lig')
    expect(performanceBand(399).label).toBe('Süper Lig')
    expect(performanceBand(400).label).toBe('Doksana Efsanesi')
    expect(performanceBand(500).label).toBe('Doksana Efsanesi')
    expect(() => performanceBand(-20)).toThrow()
    expect(() => performanceBand(520)).toThrow()
    expect(() => performanceBand(100.5)).toThrow()
  })
})

describe('Günlük yüzdelik yanıt ayrıştırıcı', () => {
  it('geçerli yüzdelik yanıtını alır ve kişisel alanları dışarıda bırakır', () => {
    const parsed = parseRoundPercentile({
      available: true,
      mode: 'official',
      play_date: '2026-11-06',
      percentile: 75,
      total_players: 40,
      nickname: 'GIZLI_AD',
      player_id: 'SECRET_ID',
    })
    expect(parsed).toEqual({
      available: true,
      mode: 'official',
      play_date: '2026-11-06',
      percentile: 75,
      total_players: 40,
    })
    expect(JSON.stringify(parsed)).not.toMatch(/GIZLI|SECRET|nickname|player_id/)
  })

  it('20 oyuncunun altındaki yapısal durumu ve demo/tamamlanmamış durumları destekler', () => {
    expect(parseRoundPercentile({
      available: false,
      reason: 'insufficient_sample',
      mode: 'official',
      play_date: '2026-11-06',
      min_players: MIN_PERCENTILE_PLAYERS,
    })).toEqual({
      available: false,
      reason: 'insufficient_sample',
      mode: 'official',
      play_date: '2026-11-06',
      min_players: 20,
    })
    expect(parseRoundPercentile({
      available: false,
      reason: 'demo',
      mode: 'official',
      play_date: '2026-11-06',
    })).toEqual({
      available: false,
      reason: 'demo',
      mode: 'official',
      play_date: '2026-11-06',
    })
    expect(parseRoundPercentile({
      available: false,
      reason: 'not_completed',
      mode: 'practice',
      play_date: '2026-11-05',
    })).toEqual({
      available: false,
      reason: 'not_completed',
      mode: 'practice',
      play_date: '2026-11-05',
    })
  })

  it('geçersiz eşik, aralık dışı yüzdelik veya bilinmeyen nedeni reddeder', () => {
    expect(() => parseRoundPercentile({ available: true, mode: 'official', play_date: '2026-11-06', percentile: 50, total_players: 19 })).toThrow()
    expect(() => parseRoundPercentile({ available: true, mode: 'official', play_date: '2026-11-06', percentile: 101, total_players: 20 })).toThrow()
    expect(() => parseRoundPercentile({ available: false, reason: 'insufficient_sample', mode: 'official', play_date: '2026-11-06', min_players: 5 })).toThrow()
    expect(() => parseRoundPercentile({ available: false, reason: 'unknown', mode: 'official', play_date: '2026-11-06' })).toThrow()
  })
})
