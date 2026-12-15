import { ApiError } from './api'

export type LoadStatus = 'loading' | 'ready' | 'unavailable' | 'error'
export type LoadErrorKind = 'network' | 'rate_limit' | 'auth'

export interface LoadError {
  kind: LoadErrorKind
  message: string
  retryAfter?: number
}

export function classifyLoadError(error: unknown): LoadError {
  if (error instanceof ApiError && error.status === 401) {
    return { kind: 'auth', message: error.message }
  }
  if (error instanceof ApiError && error.status === 429) {
    return { kind: 'rate_limit', message: error.message, retryAfter: error.retryAfter }
  }
  return { kind: 'network', message: 'Bağlantı kurulamadı. Yeniden deneyebilirsin.' }
}

export function loadErrorBadge(kind: LoadErrorKind): string {
  if (kind === 'rate_limit') return 'ÇOK SIK DENEME'
  if (kind === 'auth') return 'OTURUM GEREKLİ'
  return 'BAĞLANTI HATASI'
}

export function actionErrorMessage(error: unknown, fallback: string): string {
  if (error instanceof ApiError && error.status === 429) {
    return error.retryAfter
      ? `${error.message} (${error.retryAfter} saniye sonra yeniden deneyebilirsin.)`
      : error.message
  }
  if (error instanceof ApiError && error.status === 401) {
    return error.message
  }
  return fallback
}
