import { lazy, Suspense } from 'react'
import Game from './Game'
import Account from './Account'
import RarityGuide from './RarityGuide'
import { uuidPattern } from '../shared/game'

const Admin = lazy(() => import('./admin/Admin'))
const Archive = lazy(() => import('./Archive'))
const Leaderboard = lazy(() => import('./Leaderboard'))

export default function App() {
  const path = window.location.pathname
  const adminPage = path === '/yonetim'
  const accountPage = path === '/hesap'
  const leaderboardPage = path === '/siralama'
  const archivePage = path === '/arsiv'
  const round = path.startsWith('/arsiv/tur/') ? path.slice('/arsiv/tur/'.length) : null
  return (
    <main className="stadium">
      <header className="masthead">
        <div className="brand"><a className="wordmark" href="/" aria-label="Doksana ana sayfa">doksana<span>.</span></a>
          <span className="edition">GÜNLÜK FUTBOL BİLMECESİ</span></div>
        {!accountPage && <Account compact />}
      </header>

      <nav className="page-nav" aria-label="Ana menü">
        <a href="/" aria-current={path==='/'?'page':undefined}>Günlük maç</a>
        <a href="/arsiv" aria-current={path.startsWith('/arsiv')?'page':undefined}>Arşiv</a>
        <a href="/siralama" aria-current={leaderboardPage?'page':undefined}>Sıralama</a>
        <a href="/hesap" aria-current={accountPage?'page':undefined}>Hesabım</a>
      </nav>
      {adminPage ? <><Suspense fallback={<p>Yönetim yükleniyor…</p>}><Admin /></Suspense></> : accountPage ? <Account page /> : leaderboardPage ? <><Suspense fallback={<p role="status">Sıralama yükleniyor…</p>}><Leaderboard /></Suspense></> : archivePage ? <><Suspense fallback={<p role="status">Geçmiş günler yükleniyor…</p>}><Archive /></Suspense></> : round !== null ? <>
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
        <Game />
      </section></>}

      <footer>Türk futbolundan beş soru. <span>Her gün yeni bir maç.</span></footer>
    </main>
  )
}
