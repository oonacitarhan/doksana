export const dayPattern = /^\d{4}-\d{2}-\d{2}$/
const istanbulDayFormat = new Intl.DateTimeFormat('en-CA', {
  timeZone: 'Europe/Istanbul',
  year: 'numeric',
  month: '2-digit',
  day: '2-digit',
})
const turkishDayFormat = new Intl.DateTimeFormat('tr-TR', {
  timeZone: 'Europe/Istanbul',
  day: 'numeric',
  month: 'long',
  year: 'numeric',
})
export function validDay(value: string) {
  return dayPattern.test(value) && Number.isFinite(Date.parse(value)) && new Date(value).toISOString().slice(0,10) === value
}
export function shiftDay(day: string, delta: number) {
  if (!validDay(day) || !Number.isSafeInteger(delta)) throw new Error('Geçersiz tarih kaydırması.')
  const [year, month, date] = day.split('-').map(Number)
  return new Date(Date.UTC(year, month - 1, date + delta)).toISOString().slice(0, 10)
}
export function istanbulDay(value: string | Date) {
  const date = typeof value === 'string' ? new Date(value) : value
  if (!Number.isFinite(date.getTime())) throw new Error('Geçersiz zaman damgası.')
  const parts = Object.fromEntries(istanbulDayFormat.formatToParts(date).map(part => [part.type, part.value]))
  return `${parts.year}-${parts.month}-${parts.day}`
}
export function formatTurkishDay(day: string) {
  if (!validDay(day)) throw new Error('Geçersiz gün.')
  const [year, month, date] = day.split('-').map(Number)
  return turkishDayFormat.format(new Date(Date.UTC(year, month - 1, date, 12)))
}
