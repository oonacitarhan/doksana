import { useEffect, type ReactNode } from 'react'
import Account from './Account'
import type { RouteMeta } from './routes'

interface PageShellProps {
  route: RouteMeta
  children: ReactNode
}

export default function PageShell({ route, children }: PageShellProps) {
  useEffect(() => {
    document.title = route.title
  }, [route.title])

  const accountPage = route.id === 'account'
  const archiveSection = route.id === 'archive' || route.id === 'archiveRound'

  return (
    <div className="stadium">
      <a className="skip-link" href="#main-content">İçeriğe geç</a>
      <header className="masthead">
        <div className="brand">
          <a className="wordmark" href="/" aria-label="Doksana ana sayfa">doksana<span>.</span></a>
          <span className="edition">GÜNLÜK FUTBOL BİLMECESİ</span>
        </div>
        {!accountPage && <Account compact />}
      </header>

      <nav className="page-nav" aria-label="Ana menü">
        <a href="/" aria-current={route.id === 'home' ? 'page' : undefined}>Günlük maç</a>
        <a href="/arsiv" aria-current={archiveSection ? 'page' : undefined}>Arşiv</a>
        <a href="/siralama" aria-current={route.id === 'leaderboard' ? 'page' : undefined}>Sıralama</a>
        <a href="/hesap" aria-current={accountPage ? 'page' : undefined}>Hesabım</a>
      </nav>

      <main id="main-content" tabIndex={-1}>
        {children}
      </main>

      <footer>Türk futbolundan beş soru. <span>Her gün yeni bir maç.</span></footer>
    </div>
  )
}
