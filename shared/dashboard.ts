import { isRecord } from './game'
import { validDay } from './day'

export const scoreBands = ['0', '1–100', '101–200', '201–300', '301–400', '401–500'] as const
const invalid = () => new Error('Gösterge paneli raporu geçersiz.')
function counter(value: unknown) {
  if (typeof value !== 'number' || !Number.isSafeInteger(value) || value < 0) throw invalid()
  return value
}
function score(value: unknown, maximum: number) {
  if (value === null) return null
  if (typeof value !== 'number' || !Number.isFinite(value) || value < 0 || value > maximum) throw invalid()
  return value
}
export function parseDashboard(value: unknown) {
  if (!isRecord(value) || typeof value.checked_at !== 'string' || !Number.isFinite(Date.parse(value.checked_at))
    || typeof value.today !== 'string' || !validDay(value.today)
    || typeof value.play_date !== 'string' || !validDay(value.play_date) || value.play_date > value.today
    || !isRecord(value.totals) || !isRecord(value.daily) || !isRecord(value.scores)) throw invalid()
  const t = value.totals, d = value.daily, s = value.scores
  const totals = {
    registered_users: counter(t.registered_users), guest_players: counter(t.guest_players), games_started: counter(t.games_started),
    official_started: counter(t.official_started), practice_started: counter(t.practice_started),
  }
  const daily = {
    registered_players: counter(d.registered_players), guest_players: counter(d.guest_players), new_registrations: counter(d.new_registrations),
    opened: counter(d.opened), started: counter(d.started), completed: counter(d.completed), in_progress: counter(d.in_progress), practice_started: counter(d.practice_started),
  }
  const scores = { total: counter(s.total), average: score(s.average, 500), minimum: score(s.minimum, 500), maximum: score(s.maximum, 500) }
  if (totals.games_started !== totals.official_started + totals.practice_started
    || daily.opened < daily.started || daily.started !== daily.completed + daily.in_progress
    || (daily.completed === 0 ? scores.total !== 0 || scores.average !== null || scores.minimum !== null || scores.maximum !== null
      : scores.average === null || scores.minimum === null || scores.maximum === null || scores.minimum > scores.average || scores.average > scores.maximum)
    || scores.total > daily.completed * 500) throw invalid()
  if (!Array.isArray(value.distribution) || value.distribution.length !== scoreBands.length
    || !Array.isArray(value.questions) || ![0, 5].includes(value.questions.length)) throw invalid()
  const distribution = value.distribution.map((v, index) => {
    if (!isRecord(v) || v.label !== scoreBands[index]) throw invalid()
    return { label: scoreBands[index], count: counter(v.count) }
  })
  if (distribution.reduce((sum, v) => sum + v.count, 0) !== daily.completed) throw invalid()
  const questions = value.questions.map((v, index) => {
    if (!isRecord(v) || v.position !== index + 1 || typeof v.prompt !== 'string' || !v.prompt.length || v.prompt.length > 2000) throw invalid()
    const row = {
      position: index + 1, prompt: v.prompt, started: counter(v.started), finalized: counter(v.finalized),
      goals: counter(v.goals), points: counter(v.points), average: score(v.average, 100),
    }
    if (row.started > daily.started || row.finalized > daily.started || row.goals > row.started || row.goals > row.finalized
      || row.points > row.goals * 100 || (row.finalized === 0) !== (row.average === null)) throw invalid()
    return row
  })
  return { checked_at: value.checked_at, today: value.today, play_date: value.play_date, totals, daily, scores, distribution, questions }
}
export type Dashboard = ReturnType<typeof parseDashboard>
