export const dayPattern = /^\d{4}-\d{2}-\d{2}$/
export function validDay(value: string) {
  return dayPattern.test(value) && Number.isFinite(Date.parse(value)) && new Date(value).toISOString().slice(0,10) === value
}
