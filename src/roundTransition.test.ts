import { describe, expect, it } from 'vitest'
import type { GameState, QuestionState } from '../shared/game'
import { EXPIRED_PRESENTATION_MS, GOAL_PRESENTATION_MS, roundTransition, shouldAutoAdvance } from './roundTransition'

const question = (position: number, status: QuestionState['status']): QuestionState => ({ position, status,
  prompt: null, scope_note: null, started_at: null, deadline: null, points: status === 'goal' ? 100 : 0,
  revision: 1, answer: status === 'goal' ? 'Sentetik' : null, tier: status === 'goal' ? 5 : null, side: status === 'goal' ? 'left' : null })
function round(active: number): GameState {
  return { id: '00000000-0000-4000-8000-000000000001', mode: 'official', is_demo: true,
    publication_id: '00000000-0000-4000-8000-000000000002', publication_revision: 1, scoring_version: 'v1',
    play_date: '2026-11-07', opens_at: '2026-11-06T21:00:00Z', closes_at: '2026-11-07T21:00:00Z',
    server_now: '2026-11-07T10:00:00Z', status: 'in_progress', total_points: 0, completed_at: null, revision: 1,
    questions: [1, 2, 3, 4, 5].map(position => question(position, position < active ? 'goal' : position === active ? 'active' : 'ready')) }
}

describe('Sorular arasındaki sonuç sunumu', () => {
  it('son golde de kutlamanın tamamını bekler; yinelenen sunucu yanıtı beklemeyi yeniden başlatmaz', () => {
    for (const position of [1, 5]) {
      const previous = round(position)
      const next = structuredClone(previous)
      next.questions[position - 1] = question(position, 'goal')
      if (position === 5) next.status = 'completed'
      expect(roundTransition(previous, next, 100)).toEqual({ roundId: next.id, position, until: 100 + GOAL_PRESENTATION_MS })
      expect(roundTransition(next, next, 900)).toBeNull()
    }
  })
  it('yanlış cevap aktif soruyu kesmez; sunucunun süre doldu sonucu kısa sunum açar', () => {
    const previous = round(3), next = structuredClone(previous)
    expect(roundTransition(previous, next, 0)).toBeNull()
    next.questions[2] = question(3, 'expired')
    expect(roundTransition(previous, next, 500)?.until).toBe(500 + EXPIRED_PRESENTATION_MS)
  })
  it('yüklenen eski sonuç veya başka tur kutlamayı/geçişi yeniden tetiklemez', () => {
    const previous = round(5), completed = structuredClone(previous)
    completed.questions[4] = question(5, 'goal'); completed.status = 'completed'
    expect(roundTransition(null, completed, 0)).toBeNull()
    expect(roundTransition(previous, { ...completed, id: 'baska-tur' }, 0)).toBeNull()
  })
  it('otomatik geçiş kapalıyken bir sonraki soruyu kendiliğinden başlatmaz', () => {
    const previous = round(1), next = structuredClone(previous)
    next.questions[0] = question(1, 'goal')
    const transition = roundTransition(previous, next, 100)
    expect(shouldAutoAdvance(transition, next, false)).toBe(false)
  })
  it('otomatik geçiş açıkken yalnızca sıradaki soru hazırsa otomatik başlatır', () => {
    const previous = round(2), next = structuredClone(previous)
    next.questions[1] = question(2, 'goal')
    const transition = roundTransition(previous, next, 100)
    expect(shouldAutoAdvance(transition, next, true)).toBe(true)
    const alreadyActive = structuredClone(next)
    alreadyActive.questions[2] = question(3, 'active')
    expect(shouldAutoAdvance(transition, alreadyActive, true)).toBe(false)
    expect(shouldAutoAdvance(null, next, true)).toBe(false)
    expect(shouldAutoAdvance(transition, null, true)).toBe(false)
    expect(shouldAutoAdvance(transition, { ...next, id: 'baska-tur' }, true)).toBe(false)
  })
  it('beşinci soru turu tamamladığında otomatik geçiş açık olsa bile false döner', () => {
    const previous = round(5), completed = structuredClone(previous)
    completed.questions[4] = question(5, 'goal')
    completed.status = 'completed'
    const transition = roundTransition(previous, completed, 100)
    expect(shouldAutoAdvance(transition, completed, true)).toBe(false)
    expect(shouldAutoAdvance(transition, completed, false)).toBe(false)
  })
})
