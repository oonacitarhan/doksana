export type RouteId = 'home' | 'archive' | 'archiveRound' | 'leaderboard' | 'account' | 'admin'

export interface RouteMeta {
  id: RouteId
  path: string
  pageTitle: string
  title: string
}

export const SITE_NAME = 'Doksana'

export const ROUTES: Record<RouteId, RouteMeta> = {
  home: { id: 'home', path: '/', pageTitle: 'Günlük maç', title: `Günlük maç — ${SITE_NAME}` },
  archive: { id: 'archive', path: '/arsiv', pageTitle: 'Arşiv', title: `Arşiv — ${SITE_NAME}` },
  archiveRound: { id: 'archiveRound', path: '/arsiv/tur/:uuid', pageTitle: 'Arşiv antrenmanı', title: `Arşiv antrenmanı — ${SITE_NAME}` },
  leaderboard: { id: 'leaderboard', path: '/siralama', pageTitle: 'Sıralama', title: `Sıralama — ${SITE_NAME}` },
  account: { id: 'account', path: '/hesap', pageTitle: 'Hesabım', title: `Hesabım — ${SITE_NAME}` },
  admin: { id: 'admin', path: '/yonetim', pageTitle: 'Yönetim', title: `Yönetim — ${SITE_NAME}` },
}

export function resolveRoute(pathname: string): RouteMeta {
  if (pathname === '/yonetim') return ROUTES.admin
  if (pathname === '/hesap') return ROUTES.account
  if (pathname === '/siralama') return ROUTES.leaderboard
  if (pathname === '/arsiv') return ROUTES.archive
  if (pathname.startsWith('/arsiv/tur/')) return ROUTES.archiveRound
  return ROUTES.home
}
