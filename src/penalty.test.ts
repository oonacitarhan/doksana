import { describe, expect, it } from 'vitest'
import type { GameState, QuestionState } from '../shared/game'
import { goalTarget, goalGroups, missVariant, penaltyView, shotMapMarkers, shouldSelectRejectedAnswer, timerState } from './penalty'

const ready = (position: number): QuestionState => ({ position, status: 'ready', prompt: null, scope_note: null,
  started_at: null, deadline: null, points: 0, revision: 0, answer: null, tier: null, side: null })
const active: QuestionState = { ...ready(1), status: 'active', prompt: 'Sentetik', scope_note: 'Deneme',
  started_at: '2026-11-06T10:00:00Z', deadline: '2026-11-06T10:00:30Z', revision: 1 }
function round(questions: QuestionState[]): GameState {
  return { id: '00000000-0000-4000-8000-000000000001', mode: 'official', is_demo: true,
    publication_id: '00000000-0000-4000-8000-000000000002', publication_revision: 1, scoring_version: 'v1',
    play_date: '2026-11-06', opens_at: '2026-11-05T21:00:00Z', closes_at: '2026-11-06T21:00:00Z',
    server_now: '2026-11-06T10:00:01Z', status: 'in_progress', total_points: 0, completed_at: null,
    revision: 1, questions }
}

describe('Sunucu sonucundan penaltı görünümü', () => {
  it('her kademeyi kale içinde tutar; nadirlik arttıkça merkezden üst köşeye ilerler', () => {
    const left = [1, 2, 3, 4, 5].map((tier) => goalTarget(tier, 'left'))
    expect(left.every((target) => target.x > 88 && target.x < 320 && target.y > 52 && target.y < 234)).toBe(true)
    expect(left.slice(1).every((target, index) => target.x < left[index].x && target.y < left[index].y)).toBe(true)
    expect(left[4]).toMatchObject({ label: 'Doksana', x: 104, y: 68 })
    for (const [index, target] of left.entries()) {
      const right = goalTarget(index + 1, 'right')
      expect(right.x + target.x).toBe(640)
      expect(right.y).toBe(target.y)
    }
  })

  it('her doğruda sunucunun kademesini ve tarafını gol olarak gösterir', () => {
    for (const tier of [1, 2, 3, 4, 5]) for (const side of ['left', 'right'] as const) {
      const goal: QuestionState = { ...active, status: 'goal', answer: 'Sentetik oyuncu', tier, side, points: tier * 20, revision: 2 }
      const view = penaltyView(round([goal, ready(2), ready(3), ready(4), ready(5)]))
      expect(view.kind).toBe('goal')
      expect(view.target).toEqual(goalTarget(tier, side))
      expect(view.description).toContain(`${tier * 20} puan`)
    }
  })

  it('eski yanlış geri bildirimi ve belirsiz ağ yanıtı kaydedilmiş golü değiştiremez', () => {
    const goal: QuestionState = { ...active, status: 'goal', answer: 'Sentetik oyuncu', tier: 5, side: 'right', points: 100, revision: 3 }
    const state = round([goal, ready(2)])
    const previous = { roundId: state.id, position: 1, revision: 2, outcome: 'wrong' as const, requestId: 'eski' }
    expect(penaltyView(state, { feedback: previous, uncertain: true, submitting: true }).kind).toBe('goal')
    expect(penaltyView(structuredClone(state)).key).toBe(penaltyView(state).key)
  })

  it('yanlış ve belirsiz gönderimi yalnız ait olduğu aktif soruda gösterir', () => {
    const state = round([{ ...active, revision: 2 }, ready(2)])
    const feedback = { roundId: state.id, position: 1, revision: 2, outcome: 'wrong' as const, requestId: 'bir' }
    expect(penaltyView(state, { feedback }).kind).toBe('wrong')
    expect(penaltyView(state, { feedback: { ...feedback, outcome: 'ambiguous' } }).kind).toBe('ambiguous')
    expect(penaltyView(state, { feedback: { ...feedback, roundId: 'baska' } }).kind).toBe('active')
    expect(penaltyView(state, { feedback: { ...feedback, revision: 1 } }).kind).toBe('active')
    expect(penaltyView(round([{ ...active, position: 2 }]), { feedback }).kind).toBe('active')
  })

  it('bekleyen veya ağda belirsiz gönderimi gol ilan etmez; yalnız DB kapanışı süre doldu olur', () => {
    const state = round([active, ready(2)])
    expect(penaltyView(state, { submitting: true }).kind).toBe('pending')
    expect(penaltyView(state, { uncertain: true }).kind).toBe('unconfirmed')
    const expired = { ...active, status: 'expired' as const, revision: 2 }
    expect(penaltyView(round([expired, ready(2)]), { submitting: true }).kind).toBe('expired')
    expect(penaltyView(round([ready(1), ready(2)])).kind).toBe('ready')
  })

  it('sonuç haritasında aynı hedefe giden iki vuruşun numaralarını korur; bekleyen/sıfır soruya gol çizmez', () => {
    const goal: QuestionState = { ...active, status: 'goal', answer: 'Sentetik oyuncu', tier: 5, side: 'left', points: 100 }
    const groups = goalGroups([goal, { ...goal, position: 2 }, { ...active, position: 3, status: 'expired' }, ready(4), ready(5)])
    expect(groups).toHaveLength(1)
    expect(groups[0].positions).toEqual([1, 2])
    expect(groups[0].target).toEqual(goalTarget(5, 'left'))
  })

  it('beş gol aynı köşeye gitse de ayrı görünür; yakın merkezler ve sınırlar çakışmaz', () => {
    for (const side of ['left', 'right'] as const) for (const tier of [1, 2, 3, 4, 5]) {
      const questions = [1, 2, 3, 4, 5].map(position => ({ ...active, position, status: 'goal' as const, tier, side, points: tier * 20 }))
      // Sol/sağ 20 puan hedefleri birbirine en yakın iki farklı bölgedir.
      for (const mixed of [false, true]) {
        const input = questions.map(q => mixed && q.position > 2 ? { ...q, side: side === 'left' ? 'right' as const : 'left' as const } : q)
        const markers = shotMapMarkers(input)
        expect(markers).toHaveLength(5)
        expect(shotMapMarkers([...input].reverse())).toEqual(markers)
        for (const [index, marker] of markers.entries()) {
          expect(marker.target).toEqual(goalTarget(tier, input[index].side))
          expect(marker.x >= 100 && marker.x <= 540 && marker.y >= 64 && marker.y <= 224).toBe(true)
          expect(markers.slice(index + 1).every(other => Math.hypot(marker.x - other.x, marker.y - other.y) >= 24)).toBe(true)
        }
      }
    }
  })

  it('yanlış şut varyantını istek kimliğine göre deterministik seçer ve hedefi null tutar', () => {
    const seen = new Map<string, { id: string; variant: ReturnType<typeof missVariant> }>()
    for (let i = 0; i < 64; i++) {
      const id = `req-${i}`
      const first = missVariant(id)
      expect(missVariant(id)).toEqual(first)
      if (!seen.has(first.kind)) seen.set(first.kind, { id, variant: first })
    }
    expect([...seen.keys()].sort()).toEqual(['keeper-save', 'over-bar', 'wide-left', 'wide-right'])
    expect(seen.get('wide-right')?.variant).toMatchObject({ title: 'Sağdan auta', keeperSide: null })
    expect(seen.get('wide-left')?.variant).toMatchObject({ title: 'Soldan auta', keeperSide: null })
    expect(seen.get('over-bar')?.variant).toMatchObject({ title: 'Üstten auta', keeperSide: null })
    expect(seen.get('keeper-save')?.variant.title).toBe('Kaleci çıkardı')
    expect(['left', 'right']).toContain(seen.get('keeper-save')?.variant.keeperSide)

    const state = round([{ ...active, revision: 2 }, ready(2)])
    for (const { id, variant } of seen.values()) {
      const view = penaltyView(state, { feedback: { roundId: state.id, position: 1, revision: 2, outcome: 'wrong', requestId: id } })
      expect(view.kind).toBe('wrong')
      expect(view.target).toBeNull()
      expect(view.title).toBe(variant.title)
      expect(view.miss).toEqual(variant)
    }
  })

  it('süre çubuğu yüzdesini sınırlar ve yalnız aktif sorunun son 5 saniyesinde acil durumu açar', () => {
    expect(timerState({ status: 'ready', remainingMs: 0, transition: false })).toEqual({ seconds: 30, percent: 100, urgent: false })
    expect(timerState({ status: 'active', remainingMs: 30_000, transition: false })).toEqual({ seconds: 30, percent: 100, urgent: false })
    expect(timerState({ status: 'active', remainingMs: 35_000, transition: false })).toEqual({ seconds: 30, percent: 100, urgent: false })
    expect(timerState({ status: 'active', remainingMs: 5_001, transition: false }).urgent).toBe(false)
    expect(timerState({ status: 'active', remainingMs: 5_000, transition: false })).toMatchObject({ seconds: 5, urgent: true })
    const fourSec = timerState({ status: 'active', remainingMs: 4_000, transition: false })
    expect(fourSec.seconds).toBe(4)
    expect(fourSec.urgent).toBe(true)
    expect(fourSec.percent).toBeCloseTo(13.333, 2)
    expect(timerState({ status: 'active', remainingMs: 1, transition: false })).toMatchObject({ seconds: 1, urgent: true })
    expect(timerState({ status: 'active', remainingMs: 0, transition: false })).toEqual({ seconds: 0, percent: 0, urgent: false })
    expect(timerState({ status: 'active', remainingMs: -500, transition: false })).toEqual({ seconds: 0, percent: 0, urgent: false })
    expect(timerState({ status: 'active', remainingMs: 3_000, transition: true })).toEqual({ seconds: 0, percent: 0, urgent: false })
    expect(timerState({ status: 'expired', remainingMs: 3_000, transition: false })).toEqual({ seconds: 0, percent: 0, urgent: false })
  })

  it('reddedilen girdi seçimini yalnızca aktif soruda, aynı taslakta ve IME yokken etkinleştirir', () => {
    const base = { outcome: 'wrong' as const, sameDraft: true, duplicate: false, composing: false, questionStatus: 'active' as const }
    expect(shouldSelectRejectedAnswer(base)).toBe(true)
    expect(shouldSelectRejectedAnswer({ ...base, outcome: 'ambiguous' })).toBe(true)
    expect(shouldSelectRejectedAnswer({ ...base, outcome: 'goal' })).toBe(false)
    expect(shouldSelectRejectedAnswer({ ...base, outcome: 'expired' })).toBe(false)
    expect(shouldSelectRejectedAnswer({ ...base, sameDraft: false })).toBe(false)
    expect(shouldSelectRejectedAnswer({ ...base, duplicate: true })).toBe(false)
    expect(shouldSelectRejectedAnswer({ ...base, composing: true })).toBe(false)
    expect(shouldSelectRejectedAnswer({ ...base, questionStatus: 'expired' })).toBe(false)
    expect(shouldSelectRejectedAnswer({ ...base, questionStatus: 'ready' })).toBe(false)
    expect(shouldSelectRejectedAnswer({ ...base, questionStatus: undefined })).toBe(false)
  })
})
