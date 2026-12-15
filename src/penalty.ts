import type { GameState, QuestionState } from '../shared/game'

export interface GoalTarget { x: number; y: number; label: string; side: 'left' | 'right' }
export interface AttemptFeedback {
  roundId: string
  position: number
  revision: number
  outcome: 'wrong' | 'ambiguous'
  requestId: string
}
export interface PenaltyView {
  kind: 'ready' | 'active' | 'pending' | 'unconfirmed' | 'wrong' | 'ambiguous' | 'goal' | 'expired'
  key: string
  position: number
  title: string
  description: string
  target: GoalTarget | null
  goal?: { points: number; tier: number; answer: string }
}
const regions = [
  { x: 308, y: 210, label: 'Ortaya' },
  { x: 252, y: 194, label: 'Açığa' },
  { x: 184, y: 166, label: 'Köşeye' },
  { x: 118, y: 123, label: 'Direk dibine' },
  { x: 104, y: 68, label: 'Doksana' },
]

/** Yalnız çizim koordinatı üretir; puan ve gol kararı sunucuda kalır. */
export function goalTarget(tier: number, side: 'left' | 'right'): GoalTarget {
  if (!Number.isInteger(tier) || tier < 1 || tier > 5 || !['left', 'right'].includes(side)) throw new Error('Geçersiz gol bölgesi.')
  const region = regions[tier - 1]
  return { ...region, x: side === 'left' ? region.x : 640 - region.x, side }
}

export function goalGroups(questions: QuestionState[]) {
  const groups = new Map<string, { target: GoalTarget; tier: number; positions: number[] }>()
  for (const question of questions) {
    if (question.status !== 'goal' || question.tier === null || question.side === null) continue
    const target = goalTarget(question.tier, question.side)
    const key = `${target.x}:${target.y}`
    const group = groups.get(key) ?? { target, tier: question.tier, positions: [] }
    group.positions.push(question.position)
    groups.set(key, group)
  }
  return [...groups.values()]
}

/** Yalnız harita çizimi: her gol ayrı kalır; gerçek hedef koordinatı değiştirilmez. */
export function shotMapMarkers(questions: QuestionState[]) {
  const shots = goalGroups(questions).flatMap(({ target, tier, positions }) => [...positions].sort((a, b) => a - b).map((position, repeat) => ({ target, tier, position, repeat })))
    .sort((a, b) => a.repeat - b.repeat || a.position - b.position)
  const placed: { target: GoalTarget; tier: number; position: number; x: number; y: number }[] = []
  const offsets = [[0, 0]]
  for (const radius of [24, 48, 72]) offsets.push(
    [radius, 0], [-radius, 0], [0, radius], [0, -radius],
    [radius, radius], [-radius, radius], [radius, -radius], [-radius, -radius])
  for (const shot of shots) {
    const point = offsets.map(([dx, dy]) => ({
      x: Math.max(100, Math.min(540, shot.target.x + dx)),
      y: Math.max(64, Math.min(224, shot.target.y + dy)),
    })).find(candidate => placed.every(marker => Math.hypot(candidate.x - marker.x, candidate.y - marker.y) >= 24))
    if (!point) throw new Error('Penaltı haritasında boş nokta bulunamadı.')
    placed.push({ target: shot.target, tier: shot.tier, position: shot.position, ...point })
  }
  return placed.sort((a, b) => a.position - b.position)
}

export function penaltyView(state: GameState | null, options: {
  feedback?: AttemptFeedback | null; submitting?: boolean; uncertain?: boolean
} = {}): PenaltyView {
  const question = state?.questions.find((q) => q.status === 'active')
    ?? state?.questions.slice().reverse().find((q) => q.status === 'goal' || q.status === 'expired')
    ?? state?.questions[0]
  const position = question?.position ?? 1
  const key = `${state?.id ?? 'idle'}:${position}:${question?.revision ?? 0}`
  if (question?.status === 'goal') {
    if (question.tier === null || question.side === null) throw new Error('Eksik gol sonucu.')
    const target = goalTarget(question.tier, question.side)
    return { kind: 'goal', key: `${key}:goal`, position, target, goal: { points: question.points, tier: question.tier, answer: question.answer ?? '' },
      title: question.tier === 5 ? 'Doksana!' : 'Gol!',
      description: `${question.answer} · ${target.label} · ${target.side === 'left' ? 'Sol' : 'Sağ'} · ${question.points} puan` }
  }
  if (question?.status === 'expired') return { kind: 'expired', key: `${key}:expired`, position,
    title: 'Süre doldu', description: 'Bu soru 0 puanla kapandı.', target: null }
  let kind: PenaltyView['kind'] = question?.status === 'active' ? 'active' : 'ready'
  const feedback = options.feedback
  if (kind === 'active') {
    if (options.uncertain) kind = 'unconfirmed'
    else if (options.submitting) kind = 'pending'
    else if (feedback?.roundId === state?.id && feedback?.position === position && feedback?.revision === question?.revision) kind = feedback.outcome
  }
  const descriptions = {
    ready: ['Sıra sende', ''],
    active: ['Top sende', 'Cevabını yaz. Her doğru cevap gol.'],
    pending: ['Kontrol ediliyor', 'Gönderimin sonucu bekleniyor.'],
    unconfirmed: ['Yanıt bekleniyor', 'Aynı gönderimi yeniden deneyebilirsin.'],
    wrong: ['Kale dışı', 'Yanlış cevap. Süren devam ediyor.'],
    ambiguous: ['Ad ve soyadını yaz', 'Bu kısa ad birden fazla cevaba uyuyor.'],
  }
  const [title, description] = descriptions[kind]
  return { kind, key: kind === 'wrong' ? `${key}:${feedback?.requestId}` : `${key}:${kind}`,
    position, title, description, target: null }
}
