export type RoundStatus = 'ready' | 'active' | 'goal' | 'expired'
export interface GameState {
  id: string
  mode: 'prototype'
  status: RoundStatus
  prompt: string | null
  scope_note: string | null
  started_at: string | null
  deadline: string | null
  closes_at: string
  server_now: string
  points: number
  revision: number
  answer: string | null
  tier: number | null
  side: 'left' | 'right' | null
}
export type AnswerOutcome = 'wrong' | 'ambiguous' | 'goal' | 'expired' | 'finished'
export interface AnswerResult { outcome: AnswerOutcome; duplicate: boolean; state: GameState }

export const uuidPattern = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i
export function isRecord(value: unknown): value is Record<string, unknown> {
  return typeof value === 'object' && value !== null && !Array.isArray(value)
}
const date = (value: unknown): value is string => typeof value === 'string' && Number.isFinite(Date.parse(value))
const nullableText = (value: unknown): value is string | null => value === null || typeof value === 'string'

/** Harici RPC yanıtından yalnız oyuncuya açık alanları alır. */
export function parseGameState(value: unknown): GameState {
  if (!isRecord(value) || typeof value.id !== 'string' || !uuidPattern.test(value.id)
    || value.mode !== 'prototype' || !['ready', 'active', 'goal', 'expired'].includes(String(value.status))
    || !nullableText(value.prompt) || !nullableText(value.scope_note) || !nullableText(value.answer)
    || !(value.started_at === null || date(value.started_at)) || !(value.deadline === null || date(value.deadline))
    || !date(value.closes_at) || !date(value.server_now)
    || typeof value.points !== 'number' || value.points < 0 || value.points > 100 || value.points % 20 !== 0
    || typeof value.revision !== 'number' || !Number.isSafeInteger(value.revision) || value.revision < 0
    || !(value.tier === null || (typeof value.tier === 'number' && Number.isInteger(value.tier) && value.tier >= 1 && value.tier <= 5))
    || ![null, 'left', 'right'].includes(value.side as string | null)) throw new Error('Geçersiz tur yanıtı.')
  if (value.status === 'active' && (!value.started_at || !value.deadline || !value.prompt)) throw new Error('Eksik aktif soru.')
  if (value.status === 'ready' && (value.prompt !== null || value.scope_note !== null
    || value.started_at !== null || value.deadline !== null)) throw new Error('Başlamamış soru açığa çıkamaz.')
  if (value.status === 'goal' ? (!value.answer || !value.tier || !value.side || value.points !== value.tier * 20)
    : (value.answer !== null || value.tier !== null || value.side !== null || value.points !== 0)) throw new Error('Tutarsız sonuç.')
  return {
    id: value.id, mode: 'prototype', status: value.status as RoundStatus,
    prompt: value.prompt, scope_note: value.scope_note, started_at: value.started_at,
    deadline: value.deadline, closes_at: value.closes_at, server_now: value.server_now,
    points: value.points, revision: value.revision, answer: value.answer,
    tier: value.tier, side: value.side as GameState['side'],
  }
}

export function parseAnswerResult(value: unknown): AnswerResult {
  if (!isRecord(value) || !['wrong', 'ambiguous', 'goal', 'expired', 'finished'].includes(String(value.outcome))
    || typeof value.duplicate !== 'boolean') throw new Error('Geçersiz cevap yanıtı.')
  return { outcome: value.outcome as AnswerOutcome, duplicate: value.duplicate, state: parseGameState(value.state) }
}
