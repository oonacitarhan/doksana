export const FLAME_PATH =
  'M12.75 2.25c.38 2.46-.45 4.41-1.95 5.91-.72.72-1.26 1.56-1.55 2.52-.23-.84-.22-1.73.06-2.61.12-.38-.29-.7-.63-.49C6.11 9.15 4.5 11.96 4.5 15a7.5 7.5 0 0 0 15 0c0-3.36-1.84-6.37-4.5-8.46-.75-.59-1.55-1.13-2.25-4.29ZM12 19.5a3.75 3.75 0 0 1-3.75-3.75c0-1.38.75-2.63 1.88-3.35.14.96.65 1.82 1.42 2.42.16.12.39.04.43-.16.16-.84.61-1.6 1.28-2.16.95.92 1.49 2.18 1.49 3.25A3.75 3.75 0 0 1 12 19.5Z'

export function formatCountdown(totalSeconds: number): string {
  const clamped = Math.max(0, Math.floor(totalSeconds))
  const hours = Math.floor(clamped / 3600)
  const minutes = Math.floor((clamped % 3600) / 60)
  const seconds = clamped % 60
  return `${String(hours).padStart(2, '0')}:${String(minutes).padStart(2, '0')}:${String(seconds).padStart(2, '0')}`
}
