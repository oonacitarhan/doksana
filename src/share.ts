import { parseGameState } from '../shared/game'
import type { GameState } from '../shared/game'
import { performanceBand } from '../shared/performance'
import type { PerformanceBand, RoundPercentile } from '../shared/performance'
import { goalTarget } from './penalty'
import { rarityEmoji } from './rarity'

export interface ShareShot {
  position: number
  points: number
  tier: number | null
  x: number | null
  y: number | null
  region: string
}

export interface ShareModel {
  total: number
  band: PerformanceBand
  percentileLine: string | null
  dateLabel: string
  label: string
  text: string
  url: string
  filename: string
  shots: ShareShot[]
}

export function percentileSummary(state: Pick<GameState, 'mode' | 'is_demo'>, percentile?: RoundPercentile | null): string | null {
  if (state.is_demo || !percentile?.available) return null
  return state.mode === 'practice'
    ? `Arşiv karşılaştırması: o günün oyuncularının %${percentile.percentile}’inden yüksek`
    : `Bugünkü oyuncuların %${percentile.percentile}’inden yüksek`
}

export function shareModel(value: GameState, address: string, percentile?: RoundPercentile | null): ShareModel {
  const state = parseGameState(value)
  if (state.status !== 'completed') throw new Error('Önce turu tamamla.')
  const site = new URL(address)
  if (site.username || site.password || !(site.protocol === 'https:' || site.protocol === 'http:' && ['localhost', '127.0.0.1'].includes(site.hostname))) {
    throw new Error('Paylaşım adresi geçersiz.')
  }
  const url = site.origin + '/'
  const dateLabel = new Intl.DateTimeFormat('tr-TR', { dateStyle: 'long', timeZone: 'Europe/Istanbul' }).format(new Date(state.play_date + 'T12:00:00Z'))
  const label = (state.is_demo ? 'SENTETİK DENEME · ' : '') + (state.mode === 'practice' ? 'ARŞİV ANTRENMANI' : 'GÜNLÜK MAÇ')
  const band = performanceBand(state.total_points)
  const percentileLine = percentileSummary(state, percentile)
  const shots: ShareShot[] = state.questions.map((q) => {
    const target = q.status === 'goal' && q.tier && q.side ? goalTarget(q.tier, q.side) : null
    return {
      position: q.position,
      points: q.points,
      tier: q.status === 'goal' ? q.tier : null,
      x: target?.x ?? null,
      y: target?.y ?? null,
      region: target ? `${target.side === 'left' ? 'Sol' : 'Sağ'} · ${target.label}` : 'Süre doldu',
    }
  })
  const lines = [
    `Doksana · ${dateLabel}`,
    label,
    `${state.total_points}/500 puan · ${band.label}`,
  ]
  if (percentileLine) lines.push(percentileLine)
  lines.push(shots.map((q) => `${rarityEmoji(q.tier)} ${q.points}`).join(' · '))
  if (state.mode === 'practice' || state.is_demo) lines.push('Resmî sıralamaya dahil değildir.')
  lines.push(url)
  return {
    total: state.total_points,
    band,
    percentileLine,
    dateLabel,
    label,
    text: lines.join('\n'),
    url,
    shots,
    filename: `doksana${state.mode === 'practice' ? '-antrenman' : ''}-${state.play_date}.png`,
  }
}
