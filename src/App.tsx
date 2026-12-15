import { lazy, Suspense, useEffect, useState } from 'react'
import Game from './Game'
import Account from './Account'
import Archive from './Archive'
import Leaderboard from './Leaderboard'
import RarityGuide from './RarityGuide'
import { FlameIcon } from './FlameIcon'
import { request } from './api'
import { parseStreakSummary, uuidPattern } from '../shared/game'
import type { StreakSummary } from '../shared/game'
import './archive.css'

const Admin = lazy(() => import('./admin/Admin'))

export default function App() {
  const path = window.location.pathname
  const adminPage = path === '/yonetim'
  const accountPage = path === '/hesap'
  const leaderboardPage = path === '/siralama'
  const archivePage = path === '/arsiv'
  const round = path.startsWith('/arsiv/tur/') ? path.slice('/arsiv/tur/'.length) : null
  const [streak, setStreak] = useState<StreakSummary | null>(null)
  useEffect(() => {
    let alive = true
    request('/api/seri')
      .then(({ value }) => parseStreakSummary(value))
      .then((summary) => { if (alive) setStreak(summary) })
      .catch(() => undefined)
    return () => { alive = false }
  }, [])
  return (
    <main className="stadium">
      <header className="masthead">
        <div className="brand"><a className="wordmark" href="/" aria-label="Doksana ana sayfa">doksana<span>.</span></a>
          <span className="edition">GÜNLÜK FUTBOL BİLMECESİ</span></div>
        <div className="masthead-actions">
          {streak && streak.current_streak > 0 && (
            <div className="header-streak" role="status"
              aria-label={`${streak.current_streak} günlük seri, en iyi seri ${streak.best_streak} gün`}
              title={`En iyi seri: ${streak.best_streak} gün`}>
              <FlameIcon size={16} />
              <span>{streak.current_streak} günlük seri</span>
            </div>
          )}
          {!accountPage && <Account compact />}
        </div>
      </header>

      <nav className="page-nav" aria-label="Ana menü">
        <a href="/" aria-current={path==='/'?'page':undefined}>Günlük maç</a>
        <a href="/arsiv" aria-current={path.startsWith('/arsiv')?'page':undefined}>Arşiv</a>
        <a href="/siralama" aria-current={leaderboardPage?'page':undefined}>Sıralama</a>
        <a href="/hesap" aria-current={accountPage?'page':undefined}>Hesabım</a>
      </nav>
      {adminPage ? <><Suspense fallback={<p>Yönetim yükleniyor…</p>}><Admin /></Suspense></> : accountPage ? <Account page /> : leaderboardPage ? <><Leaderboard /></> : archivePage ? <><Archive /></> : round !== null ? <>
        <section className="archive-play" aria-label="Arşiv antrenmanı"><p><a href="/arsiv">← Arşive dön</a></p>
          {uuidPattern.test(round)?<Game archiveRound={round}/>:<p>Arşiv turu bulunamadı.</p>}
        </section>
      </> : <>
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
        <Game onStreakChange={setStreak} />
      </section></>}

      <footer>Türk futbolundan beş soru. <span>Her gün yeni bir maç.</span></footer>
    </main>
  )
}
