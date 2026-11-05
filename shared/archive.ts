import { isRecord, uuidPattern } from './game'
export const dayPattern = /^\d{4}-\d{2}-\d{2}$/
export function validDay(value: string) {
  return dayPattern.test(value) && Number.isFinite(Date.parse(value)) && new Date(value).toISOString().slice(0,10) === value
}
export interface ScoreSummary { total_points: number; completed_at: string }
export interface ArchiveDay {
  play_date: string
  is_demo: boolean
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
export function parseArchive(value: unknown): ArchivePage {
  if (!isRecord(value) || !Array.isArray(value.days) || value.days.length>20 || !(value.next_before === null || typeof value.next_before==='string' && validDay(value.next_before))
    || typeof value.server_now!=='string' || !Number.isFinite(Date.parse(value.server_now))) throw new Error('Geçersiz arşiv listesi.')
  const days = value.days.map((day: unknown): ArchiveDay => {
    if (!isRecord(day) || typeof day.play_date!=='string' || !validDay(day.play_date) || typeof day.is_demo!=='boolean'
      || !(day.active_round_id === null || typeof day.active_round_id==='string' && uuidPattern.test(day.active_round_id))) throw new Error('Geçersiz arşiv günü.')
    return { play_date: day.play_date, is_demo: day.is_demo, active_round_id: day.active_round_id,
      official_result: score(day.official_result), best_practice: score(day.best_practice), last_practice: score(day.last_practice) }
  })
  if (days.some((day,n)=>n>0&&day.play_date>=days[n-1].play_date)
    || value.next_before !== null && (days.length!==20 || value.next_before!==days.at(-1)?.play_date)) throw new Error('Tutarsız arşiv sırası.')
  return { days, next_before: value.next_before, server_now: value.server_now }
}
