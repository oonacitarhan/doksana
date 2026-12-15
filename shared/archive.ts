import { isRecord, uuidPattern } from './game'
import { validDay } from './day'
export interface ScoreSummary { total_points: number; completed_at: string }
export interface ArchivePreviewDay {
  play_date: string
  is_demo: boolean
  topics: string[]
}
export interface ArchivePreviewPage { days: ArchivePreviewDay[]; next_before: string | null; server_now: string }
export interface ArchiveDay extends ArchivePreviewDay {
  official_result: ScoreSummary | null
  best_practice: ScoreSummary | null
  last_practice: ScoreSummary | null
  active_round_id: string | null
}
export interface ArchivePage { days: ArchiveDay[]; next_before: string | null; server_now: string }
function score(value: unknown): ScoreSummary | null {
  if (value === null) return null
  if (!isRecord(value) || !Number.isInteger(value.total_points) || Number(value.total_points)<0 || Number(value.total_points)>500
    || Number(value.total_points)%20!==0 || typeof value.completed_at!=='string' || !Number.isFinite(Date.parse(value.completed_at))) throw new Error('Geçersiz arşiv özeti.')
  return { total_points: Number(value.total_points), completed_at: value.completed_at }
}
function parseTopics(value: unknown): string[] {
  if (!Array.isArray(value) || value.length > 5) throw new Error('Geçersiz arşiv konuları.')
  return value.map((item: unknown) => {
    if (typeof item !== 'string') throw new Error('Geçersiz arşiv konusu.')
    const trimmed = item.trim()
    if (!trimmed) throw new Error('Geçersiz arşiv konusu.')
    return trimmed
  })
}
function parseEnvelope<T extends ArchivePreviewDay>(value: unknown, mapDay: (day: Record<string, unknown>, base: ArchivePreviewDay) => T): { days: T[]; next_before: string | null; server_now: string } {
  if (!isRecord(value) || !Array.isArray(value.days) || value.days.length>20 || !(value.next_before === null || typeof value.next_before==='string' && validDay(value.next_before))
    || typeof value.server_now!=='string' || !Number.isFinite(Date.parse(value.server_now))) throw new Error('Geçersiz arşiv listesi.')
  const days = value.days.map((day: unknown): T => {
    if (!isRecord(day) || typeof day.play_date!=='string' || !validDay(day.play_date) || typeof day.is_demo!=='boolean') throw new Error('Geçersiz arşiv günü.')
    const base: ArchivePreviewDay = { play_date: day.play_date, is_demo: day.is_demo, topics: parseTopics(day.topics) }
    return mapDay(day, base)
  })
  if (days.some((day,n)=>n>0&&day.play_date>=days[n-1].play_date)
    || value.next_before !== null && (days.length!==20 || value.next_before!==days.at(-1)?.play_date)) throw new Error('Tutarsız arşiv sırası.')
  return { days, next_before: value.next_before, server_now: value.server_now }
}
export function parseArchivePreview(value: unknown): ArchivePreviewPage {
  return parseEnvelope(value, (_day, base) => base)
}
export function parseArchive(value: unknown): ArchivePage {
  return parseEnvelope(value, (day, base): ArchiveDay => {
    if (!(day.active_round_id === null || typeof day.active_round_id==='string' && uuidPattern.test(day.active_round_id))) throw new Error('Geçersiz arşiv günü.')
    return { ...base, active_round_id: day.active_round_id,
      official_result: score(day.official_result), best_practice: score(day.best_practice), last_practice: score(day.last_practice) }
  })
}
