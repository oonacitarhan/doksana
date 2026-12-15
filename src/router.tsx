/* eslint-disable react-refresh/only-export-components */
import { useEffect, useSyncExternalStore } from 'react'
import type { AnchorHTMLAttributes, MouseEvent } from 'react'

export type AppRoute =
  | { kind: 'home' }
  | { kind: 'archive' }
  | { kind: 'archive-round'; roundId: string }
  | { kind: 'leaderboard' }
  | { kind: 'account' }
  | { kind: 'admin' }
  | { kind: 'not-found'; path: string }

const listeners = new Set<() => void>()

function emitChange() {
  for (const listener of listeners) listener()
}

export function normalizePathname(pathname: string): string {
  if (!pathname) return '/'
  const withLeadingSlash = pathname.startsWith('/') ? pathname : `/${pathname}`
  const trimmed = withLeadingSlash.replace(/\/+$/, '')
  return trimmed || '/'
}

export function isDocumentRoute(pathname: string): boolean {
  const normalized = normalizePathname(pathname)
  return (
    normalized === '/yonetim' ||
    normalized.startsWith('/yonetim/') ||
    normalized === '/api' ||
    normalized.startsWith('/api/')
  )
}

export function matchRoute(pathname: string): AppRoute {
  const path = normalizePathname(pathname)
  if (path === '/') return { kind: 'home' }
  if (path === '/arsiv') return { kind: 'archive' }
  if (path.startsWith('/arsiv/tur/')) {
    return { kind: 'archive-round', roundId: path.slice('/arsiv/tur/'.length) }
  }
  if (path === '/siralama') return { kind: 'leaderboard' }
  if (path === '/hesap') return { kind: 'account' }
  if (path === '/yonetim') return { kind: 'admin' }
  return { kind: 'not-found', path }
}

function getCurrentPathname(): string {
  if (typeof window === 'undefined') return '/'
  return normalizePathname(window.location.pathname)
}

function subscribe(listener: () => void): () => void {
  listeners.add(listener)
  const onPopState = () => listener()
  if (typeof window !== 'undefined') {
    window.addEventListener('popstate', onPopState)
  }
  return () => {
    listeners.delete(listener)
    if (typeof window !== 'undefined') {
      window.removeEventListener('popstate', onPopState)
    }
  }
}

export function navigate(to: string, options?: { replace?: boolean }): void {
  if (typeof window === 'undefined') return
  const target = new URL(to, window.location.origin)
  if (target.origin !== window.location.origin) {
    window.location.assign(target.href)
    return
  }
  const normalizedPath = normalizePathname(target.pathname)
  const nextUrl = `${normalizedPath}${target.search}${target.hash}`
  if (isDocumentRoute(normalizedPath)) {
    window.location.assign(nextUrl)
    return
  }
  const currentUrl = `${window.location.pathname}${window.location.search}${window.location.hash}`
  const pathChanged = normalizePathname(window.location.pathname) !== normalizedPath
  if (options?.replace) {
    window.history.replaceState(null, '', nextUrl)
  } else if (currentUrl !== nextUrl) {
    window.history.pushState(null, '', nextUrl)
  }
  emitChange()
  if (pathChanged && typeof window.scrollTo === 'function') {
    window.scrollTo(0, 0)
  }
}

export function usePathname(): string {
  const pathname = useSyncExternalStore(subscribe, getCurrentPathname, () => '/')

  useEffect(() => {
    if (typeof window === 'undefined') return
    const normalized = normalizePathname(window.location.pathname)
    if (window.location.pathname !== normalized) {
      window.history.replaceState(
        window.history.state,
        '',
        `${normalized}${window.location.search}${window.location.hash}`,
      )
    }
  }, [pathname])

  return pathname
}

export function shouldHandleLinkClick(
  event: Pick<MouseEvent<HTMLAnchorElement>, 'defaultPrevented' | 'button' | 'metaKey' | 'ctrlKey' | 'shiftKey' | 'altKey'>,
  href: string,
  target?: string,
  download?: unknown,
): boolean {
  if (
    event.defaultPrevented ||
    event.button !== 0 ||
    event.metaKey ||
    event.ctrlKey ||
    event.shiftKey ||
    event.altKey ||
    (target && target !== '_self') ||
    download !== undefined
  ) {
    return false
  }
  if (!href.startsWith('/') || href.startsWith('//')) return false
  const parsed = new URL(href, 'http://localhost')
  return !isDocumentRoute(parsed.pathname)
}

export type LinkProps = Omit<AnchorHTMLAttributes<HTMLAnchorElement>, 'href'> & {
  href: string
}

export function Link({ href, onClick, target, download, ...rest }: LinkProps) {
  function handleClick(event: MouseEvent<HTMLAnchorElement>) {
    onClick?.(event)
    if (!shouldHandleLinkClick(event, href, target, download)) return
    event.preventDefault()
    navigate(href)
  }

  return <a href={href} target={target} download={download} onClick={handleClick} {...rest} />
}
