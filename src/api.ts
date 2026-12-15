import { isRecord } from '../shared/game'

export class ApiError extends Error {
  constructor(public status: number, message: string) { super(message) }
}
export async function request(path: string, body?: object, timeout = 10000) {
  const started = performance.now()
  try {
    const response = await fetch(path, body === undefined ? { cache: 'no-store', signal: AbortSignal.timeout(timeout) } : {
      method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(body), signal: AbortSignal.timeout(timeout),
    })
    const value: unknown = await response.json()
    if (!response.ok) throw new ApiError(response.status,
      isRecord(value) && typeof value.error === 'string' ? value.error : 'Bağlantı kurulamadı.')
    return { value, elapsed: performance.now() - started, status: response.status }
  } catch (error) {
    if (error instanceof ApiError) throw error
    throw new ApiError(503, 'Bağlantı kurulamadı. Yeniden deneyebilirsin.')
  }
}
