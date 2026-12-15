import { lazy, Suspense, useState } from 'react'
import Game from './Game'
import Account from './Account'
import Archive from './Archive'
import ErrorBoundary from './ErrorBoundary'
import Leaderboard from './Leaderboard'
import NotFound from './NotFound'
import RarityGuide from './RarityGuide'
import { Link, matchRoute, usePathname } from './router'
import { uuidPattern } from '../shared/game'
import './archive.css'

function createLazyAdmin() {
  return lazy(() => import('./admin/Admin'))
}

export default function App() {
  const path = usePathname()
  const route = matchRoute(path)
  const [AdminView, setAdminView] = useState(createLazyAdmin)
  const accountPage = route.kind === 'account'
  const leaderboardPage = route.kind === 'leaderboard'
  const archiveActive = route.kind === 'archive' || route.kind === 'archive-round'

  return (
    <main className="stadium">
      <header className="masthead">
        <div className="brand"><Link className="wordmark" href="/" aria-label="Doksana ana sayfa">doksana<span>.</span></Link>
          <span className="edition">GÜNLÜK FUTBOL BİLMECESİ</span></div>
        {!accountPage && <Account compact />}
      </header>

      <nav className="page-nav" aria-label="Ana menü">
        <Link href="/" aria-current={route.kind === 'home' ? 'page' : undefined}>Günlük maç</Link>
        <Link href="/arsiv" aria-current={archiveActive ? 'page' : undefined}>Arşiv</Link>
        <Link href="/siralama" aria-current={leaderboardPage ? 'page' : undefined}>Sıralama</Link>
        <Link href="/hesap" aria-current={accountPage ? 'page' : undefined}>Hesabım</Link>
      </nav>
      <ErrorBoundary
        resetKey={path}
        onReset={() => {
          if (route.kind === 'admin') setAdminView(() => createLazyAdmin())
        }}
      >
        {route.kind === 'admin' ? (
          <Suspense fallback={<p>Yönetim yükleniyor…</p>}><AdminView /></Suspense>
        ) : route.kind === 'account' ? (
          <Account page />
        ) : route.kind === 'leaderboard' ? (
          <Leaderboard />
        ) : route.kind === 'archive' ? (
          <Archive />
        ) : route.kind === 'archive-round' ? (
          <section className="archive-play" aria-label="Arşiv antrenmanı">
            <p><Link href="/arsiv">← Arşive dön</Link></p>
            {uuidPattern.test(route.roundId) ? <Game key={route.roundId} archiveRound={route.roundId} /> : <p>Arşiv turu bulunamadı.</p>}
          </section>
        ) : route.kind === 'home' ? (
          <section className="hero" aria-labelledby="title">
            <p className="eyebrow">BİLDİĞİN FUTBOL. BEKLENMEDİK CEVAPLAR.</p>
            <h1 id="title">Futbol hafızanı<br /><em>doksana gönder.</em></h1>
            <p className="intro">Her gün beş soru. Her doğru cevap gol.<br />Cevabın ne kadar nadirse puanın o kadar yüksek.</p>

            <div className="rules" aria-label="Oyunun temel kuralları">
              <p><strong>5</strong><span>günlük soru</span></p>
              <p><strong>30 <small>sn</small></strong><span>her soru için</span></p>
              <p><strong>500</strong><span>en yüksek puan</span></p>
            </div>

            <RarityGuide />
            <p className="content-cutoff">Sorular 2025–26 sezonu sonuna kadarki bilgileri kapsar.</p>
            <Game />
          </section>
        ) : (
          <NotFound />
        )}
      </ErrorBoundary>

      <footer>Türk futbolundan beş soru. <span>Her gün yeni bir maç.</span></footer>
    </main>
  )
}
