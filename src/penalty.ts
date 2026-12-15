import type { AnswerOutcome, GameState, QuestionState, QuestionStatus } from '../shared/game'

export const QUESTION_DURATION_MS = 30_000

export interface GoalTarget { x: number; y: number; label: string; side: 'left' | 'right' }
export type MissKind = 'wide-right' | 'wide-left' | 'over-bar' | 'keeper-save'
export interface MissVariant {
  kind: MissKind
  title: string
  x: number
  y: number
  keeperSide: 'left' | 'right' | null
}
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
  miss?: MissVariant
}
export interface TimerState {
  seconds: number
  percent: number
  urgent: boolean
}
const missPresets: readonly Omit<MissVariant, 'keeperSide'>[] = [
  { kind: 'wide-right', title: 'Sağdan auta', x: 602, y: 172 },
  { kind: 'wide-left', title: 'Soldan auta', x: 38, y: 172 },
  { kind: 'over-bar', title: 'Üstten auta', x: 336, y: 24 },
  { kind: 'keeper-save', title: 'Kaleci çıkardı', x: 448, y: 196 },
]
const regions = [
  { x: 308, y: 210, label: 'Ortaya' },
  { x: 252, y: 194, label: 'Açığa' },
  { x: 184, y: 166, label: 'Köşeye' },
  { x: 118, y: 123, label: 'Direk dibine' },
  { x: 104, y: 68, label: 'Doksana' },
]

/** İstek kimliğine göre deterministik kaçan şut varyantı üretir. */
export function missVariant(requestId: string): MissVariant {
  let hash = 2166136261
  for (let i = 0; i < requestId.length; i++) {
    hash ^= requestId.charCodeAt(i)
    hash = Math.imul(hash, 16777619)
  }
  const preset = missPresets[(hash >>> 0) % missPresets.length]
  if (preset.kind === 'keeper-save') {
    const side: 'left' | 'right' = ((hash >>> 2) & 1) === 0 ? 'right' : 'left'
    return { ...preset, x: side === 'right' ? 448 : 192, keeperSide: side }
  }
  return { ...preset, keeperSide: null }
}

/** Aktif soru süresinden kalan saniye, çubuk genişliği ve son 5 saniye aciliyetini hesaplar. */
export function timerState(params: {
  status: QuestionStatus | undefined
  remainingMs: number
  transition: boolean
}): TimerState {
  if (params.transition) return { seconds: 0, percent: 0, urgent: false }
  if (params.status === 'ready') return { seconds: 30, percent: 100, urgent: false }
  if (params.status !== 'active') return { seconds: 0, percent: 0, urgent: false }
  const clampedMs = Math.max(0, Math.min(QUESTION_DURATION_MS, params.remainingMs))
  const seconds = Math.ceil(clampedMs / 1000)
  return { seconds, percent: (clampedMs / QUESTION_DURATION_MS) * 100, urgent: seconds > 0 && seconds <= 5 }
}

/** Reddedilen cevabın tek tuşla üzerine yazılmak üzere seçilip seçilmeyeceğini belirler. */
export function shouldSelectRejectedAnswer(params: {
  outcome: AnswerOutcome
  sameDraft: boolean
  duplicate: boolean
  composing: boolean
  questionStatus: QuestionStatus | undefined
}): boolean {
  return params.sameDraft
    && !params.duplicate
    && !params.composing
    && params.questionStatus === 'active'
    && (params.outcome === 'wrong' || params.outcome === 'ambiguous')
}

/** Yalnız çizim koordinatı üretir; puan ve gol kararı sunucuda kalır. */
export function goalTarget(tier: number, side: 'left' | 'right'): GoalTarget {
  if (!Number.isInteger(tier) || tier < 1 || tier > 5 || !['left', 'right'].includes(side)) throw new Error('Geçersiz gol bölgesi.')
  const region = regions[tier - 1]
  return { ...region, x: side === 'left' ? region.x : 640 - region.x, side }
}

export function goalGroups(questions: QuestionState[]) {
  const groups = new Map<string, { target: GoalTarget; positions: number[] }>()
  for (const question of questions) {
    if (question.status !== 'goal' || question.tier === null || question.side === null) continue
    const target = goalTarget(question.tier, question.side)
    const key = `${target.x}:${target.y}`
    const group = groups.get(key) ?? { target, positions: [] }
    group.positions.push(question.position)
    groups.set(key, group)
  }
  return [...groups.values()]
}

/** Yalnız harita çizimi: her gol ayrı kalır; gerçek hedef koordinatı değiştirilmez. */
export function shotMapMarkers(questions: QuestionState[]) {
  const shots = goalGroups(questions).flatMap(({ target, positions }) => [...positions].sort((a, b) => a - b).map((position, repeat) => ({ target, position, repeat })))
    .sort((a, b) => a.repeat - b.repeat || a.position - b.position)
  const placed: { target: GoalTarget; position: number; x: number; y: number }[] = []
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
    placed.push({ target: shot.target, position: shot.position, ...point })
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
  if (kind === 'wrong') {
    const miss = missVariant(feedback?.requestId ?? key)
    return {
      kind,
      key: `${key}:${feedback?.requestId}`,
      position,
      title: miss.title,
      description: 'Yanlış cevap. Süren devam ediyor.',
      target: null,
      miss,
    }
  }
  const descriptions = {
    ready: ['Sıra sende', ''],
    active: ['Top sende', 'Cevabını yaz. Her doğru cevap gol.'],
    pending: ['Kontrol ediliyor', 'Gönderimin sonucu bekleniyor.'],
    unconfirmed: ['Yanıt bekleniyor', 'Aynı gönderimi yeniden deneyebilirsin.'],
    ambiguous: ['Ad ve soyadını yaz', 'Bu kısa ad birden fazla cevaba uyuyor.'],
  }
  const [title, description] = descriptions[kind]
  return { kind, key: `${key}:${kind}`, position, title, description, target: null }
}
