export type QuestionStatus = 'ready' | 'active' | 'goal' | 'expired'
export interface QuestionState {
  position: number
  status: QuestionStatus
  prompt: string | null
  scope_note: string | null
  started_at: string | null
  deadline: string | null
  points: number
  revision: number
  answer: string | null
  tier: number | null
  side: 'left' | 'right' | null
}
export interface PublicationInfo {
  publication_id: string
  publication_revision: number
  scoring_version: string
  is_demo: boolean
  play_date: string
  opens_at: string
  closes_at: string
  server_now: string
}
export type TodayInfo = { available: false } | ({ available: true; question_count: 5 } & PublicationInfo)
export interface GameState extends Omit<PublicationInfo, 'closes_at'> {
  closes_at: string | null
  id: string
  mode: 'official' | 'practice'
  status: 'in_progress' | 'completed'
  total_points: number
  completed_at: string | null
  revision: number
  questions: QuestionState[]
}
export type AnswerOutcome = 'wrong' | 'ambiguous' | 'goal' | 'expired' | 'finished'
export interface AnswerResult { outcome: AnswerOutcome; duplicate: boolean; state: GameState }

export const uuidPattern = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i
export function isRecord(value: unknown): value is Record<string, unknown> {
  return typeof value === 'object' && value !== null && !Array.isArray(value)
}
const date = (value: unknown): value is string => typeof value === 'string' && Number.isFinite(Date.parse(value))
const nullableText = (value: unknown): value is string | null => value === null || typeof value === 'string'
const integer = (value: unknown, min: number, max = Number.MAX_SAFE_INTEGER): value is number =>
  typeof value === 'number' && Number.isSafeInteger(value) && value >= min && value <= max

type RoundPublication = Omit<PublicationInfo, 'closes_at'> & { closes_at: string | null }
function parsePublication(value: Record<string, unknown>, practice = false): RoundPublication {
  if (typeof value.publication_id !== 'string' || !uuidPattern.test(value.publication_id)
    || !integer(value.publication_revision, 1) || typeof value.scoring_version !== 'string' || !value.scoring_version
    || typeof value.is_demo !== 'boolean' || typeof value.play_date !== 'string' || !/^\d{4}-\d{2}-\d{2}$/.test(value.play_date)
    || !date(value.opens_at) || !(practice ? value.closes_at === null : date(value.closes_at)) || !date(value.server_now)
    || (value.closes_at !== null && Date.parse(value.opens_at) >= Date.parse(String(value.closes_at)))) throw new Error('Geçersiz günlük yayın.')
  return { publication_id: value.publication_id, publication_revision: value.publication_revision,
    scoring_version: value.scoring_version, is_demo: value.is_demo, play_date: value.play_date,
    opens_at: value.opens_at, closes_at: value.closes_at as string | null, server_now: value.server_now }
}
export function parseToday(value: unknown): TodayInfo {
  if (!isRecord(value) || typeof value.available !== 'boolean') throw new Error('Geçersiz gün yanıtı.')
  if (!value.available) return { available: false }
  if (value.question_count !== 5) throw new Error('Eksik günlük beşli.')
  const publication = parsePublication(value)
  if (publication.closes_at === null) throw new Error('Gün kapanışı gerekli.')
  return { available: true, question_count: 5, ...publication, closes_at: publication.closes_at }
}

function parseQuestion(value: unknown, position: number, publication: RoundPublication): QuestionState {
  if (!isRecord(value) || value.position !== position || !['ready', 'active', 'goal', 'expired'].includes(String(value.status))
    || !nullableText(value.prompt) || !nullableText(value.scope_note) || !nullableText(value.answer)
    || !(value.started_at === null || date(value.started_at)) || !(value.deadline === null || date(value.deadline))
    || !integer(value.points, 0, 100) || value.points % 20 !== 0 || !integer(value.revision, 0)
    || !(value.tier === null || integer(value.tier, 1, 5))
    || ![null, 'left', 'right'].includes(value.side as string | null)) throw new Error('Geçersiz soru yanıtı.')
  if (value.started_at === null ? (value.deadline !== null || value.prompt !== null || value.scope_note !== null)
    : (!value.deadline || !value.prompt || Date.parse(value.deadline) <= Date.parse(value.started_at)
      || Date.parse(value.started_at) < Date.parse(publication.opens_at)
      || (publication.closes_at !== null && Date.parse(value.deadline) > Date.parse(publication.closes_at))
      || Date.parse(value.deadline) - Date.parse(value.started_at) > 30_000)) throw new Error('Tutarsız soru süresi.')
  if (value.status === 'ready' && value.started_at !== null) throw new Error('Başlamamış soru açığa çıkamaz.')
  if (['active', 'goal'].includes(String(value.status)) && !value.started_at) throw new Error('Başlangıç gerekli.')
  if (value.status === 'goal' ? (!value.answer || !value.tier || !value.side || value.points !== value.tier * 20)
    : (value.answer !== null || value.tier !== null || value.side !== null || value.points !== 0)) throw new Error('Tutarsız soru sonucu.')
  return { position, status: value.status as QuestionStatus, prompt: value.prompt, scope_note: value.scope_note,
    started_at: value.started_at, deadline: value.deadline, points: value.points, revision: value.revision,
    answer: value.answer, tier: value.tier, side: value.side as QuestionState['side'] }
}

/** RPC'den yalnız oyuncuya açık alanları alır; beşlinin toplam/durum bütünlüğünü doğrular. */
export function parseGameState(value: unknown): GameState {
  if (!isRecord(value) || typeof value.id !== 'string' || !uuidPattern.test(value.id) || !['official', 'practice'].includes(String(value.mode))
    || !['in_progress', 'completed'].includes(String(value.status)) || !integer(value.total_points, 0, 500)
    || value.total_points % 20 !== 0 || !integer(value.revision, 0)
    || !(value.completed_at === null || date(value.completed_at))
    || !Array.isArray(value.questions) || value.questions.length !== 5) throw new Error('Geçersiz tur yanıtı.')
  const publication = parsePublication(value, value.mode === 'practice')
  const questions = value.questions.map((q, index) => parseQuestion(q, index + 1, publication))
  const firstOpen = questions.findIndex((q) => q.status === 'ready' || q.status === 'active')
  if (firstOpen >= 0 && questions.slice(firstOpen + 1).some((q) => q.status !== 'ready')) throw new Error('Tutarsız soru sırası.')
  if ((value.status === 'completed') !== (firstOpen === -1)
    || (value.status === 'completed') !== (value.completed_at !== null)
    || questions.reduce((sum, q) => sum + q.points, 0) !== value.total_points) throw new Error('Tutarsız tur toplamı.')
  return { id: value.id, mode: value.mode as GameState['mode'], status: value.status as GameState['status'], ...publication,
    total_points: value.total_points, completed_at: value.completed_at, revision: value.revision, questions }
}

export interface AnswerPoolItem {
  display_name: string
  tier: number
  points: number
  player_answer: boolean
}
export interface QuestionAnswerPool {
  position: number
  prompt: string
  player_answer: string | null
  player_tier: number | null
  top_tier_count: number
  answers: AnswerPoolItem[]
}
export interface RoundAnswerReveal {
  round_id: string
  mode: 'official' | 'practice'
  play_date: string
  top_tier_locked: boolean
  top_tier_count: number
  unlocks_at: string | null
  server_now: string
  questions: QuestionAnswerPool[]
}

export function parseAnswerResult(value: unknown): AnswerResult {
  if (!isRecord(value) || !['wrong', 'ambiguous', 'goal', 'expired', 'finished'].includes(String(value.outcome))
    || typeof value.duplicate !== 'boolean') throw new Error('Geçersiz cevap yanıtı.')
  return { outcome: value.outcome as AnswerOutcome, duplicate: value.duplicate, state: parseGameState(value.state) }
}

function parseAnswerPoolItem(value: unknown, locked: boolean): AnswerPoolItem {
  if (!isRecord(value) || typeof value.display_name !== 'string' || !value.display_name.trim()
    || !integer(value.tier, 1, 5) || !integer(value.points, 20, 100) || value.points !== value.tier * 20
    || typeof value.player_answer !== 'boolean') throw new Error('Geçersiz cevap havuzu öğesi.')
  if (locked && value.tier === 5 && !value.player_answer) throw new Error('Kilitli 100 puanlık cevap sızamaz.')
  return { display_name: value.display_name, tier: value.tier, points: value.points, player_answer: value.player_answer }
}

function parseQuestionAnswerPool(value: unknown, position: number, locked: boolean): QuestionAnswerPool {
  if (!isRecord(value) || value.position !== position || typeof value.prompt !== 'string' || !value.prompt.trim()
    || !nullableText(value.player_answer) || (value.player_answer !== null && !value.player_answer.trim())
    || !(value.player_tier === null || integer(value.player_tier, 1, 5))
    || (value.player_answer === null) !== (value.player_tier === null)
    || !integer(value.top_tier_count, 0) || !Array.isArray(value.answers)) throw new Error('Geçersiz soru cevap havuzu.')
  const answers = value.answers.map((item) => parseAnswerPoolItem(item, locked))
  const playerItems = answers.filter((item) => item.player_answer)
  if (playerItems.length > 1) throw new Error('Tutarsız oyuncu cevabı.')
  if (value.player_answer !== null && playerItems.length === 1 && playerItems[0].display_name !== value.player_answer) {
    throw new Error('Tutarsız oyuncu cevabı.')
  }
  return {
    position, prompt: value.prompt, player_answer: value.player_answer, player_tier: value.player_tier,
    top_tier_count: value.top_tier_count, answers,
  }
}

export function parseRoundAnswerReveal(value: unknown): RoundAnswerReveal {
  if (!isRecord(value) || typeof value.round_id !== 'string' || !uuidPattern.test(value.round_id)
    || !['official', 'practice'].includes(String(value.mode))
    || typeof value.play_date !== 'string' || !/^\d{4}-\d{2}-\d{2}$/.test(value.play_date)
    || typeof value.top_tier_locked !== 'boolean' || !integer(value.top_tier_count, 0)
    || !(value.top_tier_locked ? date(value.unlocks_at) : value.unlocks_at === null)
    || !date(value.server_now) || !Array.isArray(value.questions) || value.questions.length !== 5) {
    throw new Error('Geçersiz cevap havuzu yanıtı.')
  }
  const locked = value.top_tier_locked
  const questions = value.questions.map((item, index) => parseQuestionAnswerPool(item, index + 1, locked))
  if (questions.reduce((sum, q) => sum + q.top_tier_count, 0) !== value.top_tier_count) {
    throw new Error('Tutarsız 100 puanlık cevap sayısı.')
  }
  return {
    round_id: value.round_id,
    mode: value.mode as RoundAnswerReveal['mode'],
    play_date: value.play_date,
    top_tier_locked: locked,
    top_tier_count: value.top_tier_count,
    unlocks_at: value.unlocks_at as string | null,
    server_now: value.server_now,
    questions,
  }
}
