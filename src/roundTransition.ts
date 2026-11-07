import type { GameState } from '../shared/game'

// En uzun kutlama 2,1 sn; ardından 0,5 sn okunabilir sonuç beklenir.
export const GOAL_PRESENTATION_MS = 2600
export const EXPIRED_PRESENTATION_MS = 1200
export type RoundTransition = { roundId: string; position: number; until: number }

/** Yalnız yeni sunucu sonucu sunulur; yüklenen eski sonuç tekrar oynatılmaz. */
export function roundTransition(previous: GameState | null, next: GameState, now: number): RoundTransition | null {
  if (!previous || previous.id !== next.id) return null
  const active = previous.questions.find(question => question.status === 'active')
  const closed = active && next.questions.find(question => question.position === active.position)
  if (!closed || !['goal', 'expired'].includes(closed.status)) return null
  return { roundId: next.id, position: closed.position,
    until: now + (closed.status === 'goal' ? GOAL_PRESENTATION_MS : EXPIRED_PRESENTATION_MS) }
}
