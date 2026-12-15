import { isRecord } from '../shared/game'

export class ApiError extends Error {
  constructor(public status: number, message: string, public retryAfter?: number) {
    super(message)
  }
}

export interface RequestOptions {
  signal?: AbortSignal
  retries?: number
  backoffMs?: number
}

const DEFAULT_MAX_RETRIES = 2
const DEFAULT_BACKOFF_MS = 200
const MIN_ATTEMPT_BUDGET_MS = 50

export function parseRetryAfter(header: string | null): number | undefined {
  if (!header) return undefined
  const trimmed = header.trim()
  if (!trimmed) return undefined
  if (/^\d+$/.test(trimmed)) {
    const seconds = Number(trimmed)
    return Number.isSafeInteger(seconds) && seconds > 0 ? seconds : undefined
  }
  const timestamp = Date.parse(trimmed)
  if (!Number.isFinite(timestamp)) return undefined
  const seconds = Math.ceil((timestamp - Date.now()) / 1000)
  return seconds > 0 ? seconds : undefined
}

function isRetryableRequest(body?: object): boolean {
  if (body === undefined) return true
  return isRecord(body) && typeof body.requestId === 'string' && body.requestId.length > 0
}

function abortError(signal: AbortSignal): Error {
  if (signal.reason instanceof Error) return signal.reason
  return new DOMException('The operation was aborted.', 'AbortError')
}

function sleep(ms: number, signal?: AbortSignal): Promise<void> {
  if (signal?.aborted) return Promise.reject(abortError(signal))
  return new Promise((resolve, reject) => {
    const onAbort = () => {
      clearTimeout(timer)
      reject(abortError(signal!))
    }
    const timer = setTimeout(() => {
      signal?.removeEventListener('abort', onAbort)
      resolve()
    }, ms)
    signal?.addEventListener('abort', onAbort, { once: true })
  })
}

export async function request(path: string, body?: object, timeout = 10000, options?: RequestOptions) {
  const started = performance.now()
  const deadline = started + timeout
  const externalSignal = options?.signal
  const maxRetries = isRetryableRequest(body) ? (options?.retries ?? DEFAULT_MAX_RETRIES) : 0
  const baseBackoff = options?.backoffMs ?? DEFAULT_BACKOFF_MS

  if (externalSignal?.aborted) throw abortError(externalSignal)

  for (let attempt = 0; ; attempt++) {
    const remaining = Math.floor(deadline - performance.now())
    if (remaining <= 0) throw new ApiError(503, 'Bağlantı kurulamadı. Yeniden deneyebilirsin.')
    const attemptTimeout = AbortSignal.timeout(remaining)
    const signal = externalSignal ? AbortSignal.any([externalSignal, attemptTimeout]) : attemptTimeout

    try {
      const response = await fetch(
        path,
        body === undefined
          ? { cache: 'no-store', signal }
          : { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(body), signal },
      )
      if (!response.ok) {
        let value: unknown = null
        try { value = await response.json() } catch { value = null }
        const retryAfter = parseRetryAfter(response.headers.get('Retry-After'))
        const message = isRecord(value) && typeof value.error === 'string' ? value.error : 'Bağlantı kurulamadı.'
        throw new ApiError(response.status, message, retryAfter)
      }
      const value: unknown = await response.json()
      return { value, elapsed: performance.now() - started }
    } catch (error) {
      if (externalSignal?.aborted) throw abortError(externalSignal)

      const apiError = error instanceof ApiError
        ? error
        : new ApiError(503, 'Bağlantı kurulamadı. Yeniden deneyebilirsin.')

      const canRetry = attempt < maxRetries && apiError.status >= 500
      if (!canRetry) throw apiError

      const delay = baseBackoff * 2 ** attempt
      const leftAfterDelay = deadline - performance.now() - delay
      if (leftAfterDelay < MIN_ATTEMPT_BUDGET_MS) throw apiError

      await sleep(delay, externalSignal)
    }
  }
}
