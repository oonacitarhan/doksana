import { isRecord } from './game'
import { validDay } from './day'

export interface PerformanceBand {
  readonly id: 'hali_saha' | 'amator_lig' | 'birinci_lig' | 'super_lig' | 'doksana_efsanesi'
  readonly label: string
  readonly min: number
  readonly max: number
  readonly rangeLabel: string
}

export const performanceBands: readonly PerformanceBand[] = [
  { id: 'hali_saha', label: 'Halı Saha', min: 0, max: 99, rangeLabel: '0–99' },
  { id: 'amator_lig', label: 'Amatör Lig', min: 100, max: 199, rangeLabel: '100–199' },
  { id: 'birinci_lig', label: '1. Lig', min: 200, max: 299, rangeLabel: '200–299' },
  { id: 'super_lig', label: 'Süper Lig', min: 300, max: 399, rangeLabel: '300–399' },
  { id: 'doksana_efsanesi', label: 'Doksana Efsanesi', min: 400, max: 500, rangeLabel: '400–500' },
] as const

export const MIN_PERCENTILE_PLAYERS = 20

export function performanceBand(points: number): PerformanceBand {
  if (!Number.isSafeInteger(points) || points < 0 || points > 500) {
    throw new Error('Geçersiz toplam puan.')
  }
  const band = performanceBands.find((item) => points >= item.min && points <= item.max)
  if (!band) throw new Error('Performans kademesi bulunamadı.')
  return band
}

export type RoundMode = 'official' | 'practice'

export type RoundPercentile =
  | {
      available: true
      mode: RoundMode
      play_date: string
      percentile: number
      total_players: number
    }
  | {
      available: false
      reason: 'insufficient_sample'
      mode: RoundMode
      play_date: string
      min_players: number
    }
  | {
      available: false
      reason: 'demo' | 'not_completed'
      mode: RoundMode
      play_date: string
    }

const integer = (value: unknown, min: number, max = Number.MAX_SAFE_INTEGER): value is number =>
  typeof value === 'number' && Number.isSafeInteger(value) && value >= min && value <= max

/** Yüzdelik RPC yanıtından yalnız güvenli alanları alır; oyuncu kimliği veya takma ad taşımaz. */
export function parseRoundPercentile(value: unknown): RoundPercentile {
  if (
    !isRecord(value)
    || typeof value.available !== 'boolean'
    || (value.mode !== 'official' && value.mode !== 'practice')
    || typeof value.play_date !== 'string'
    || !validDay(value.play_date)
  ) {
    throw new Error('Geçersiz yüzdelik yanıtı.')
  }
  const mode: RoundMode = value.mode
  const play_date = value.play_date
  if (value.available) {
    if (!integer(value.percentile, 0, 100) || !integer(value.total_players, MIN_PERCENTILE_PLAYERS)) {
      throw new Error('Geçersiz yüzdelik değeri.')
    }
    return {
      available: true,
      mode,
      play_date,
      percentile: value.percentile,
      total_players: value.total_players,
    }
  }
  if (value.reason === 'insufficient_sample') {
    if (!integer(value.min_players, MIN_PERCENTILE_PLAYERS)) {
      throw new Error('Geçersiz örneklem eşiği.')
    }
    return {
      available: false,
      reason: 'insufficient_sample',
      mode,
      play_date,
      min_players: value.min_players,
    }
  }
  if (value.reason === 'demo' || value.reason === 'not_completed') {
    return {
      available: false,
      reason: value.reason,
      mode,
      play_date,
    }
  }
  throw new Error('Geçersiz yüzdelik durumu.')
}
