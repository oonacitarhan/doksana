export const RETURN_PATHS = ['/', '/hesap', '/arsiv', '/siralama'] as const
export type ReturnPath = (typeof RETURN_PATHS)[number]

export function isReturnPath(value: string | null | undefined): value is ReturnPath {
  return typeof value === 'string' && (RETURN_PATHS as readonly string[]).includes(value)
}

export function resolveReturnPath(value: string | null | undefined, fallback: ReturnPath): ReturnPath {
  return isReturnPath(value) ? value : fallback
}
