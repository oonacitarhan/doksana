import { lazy, Suspense } from 'react'
import Game from './Game'
import Account from './Account'
import Archive from './Archive'
import Leaderboard from './Leaderboard'
import PageShell from './PageShell'
import RarityGuide from './RarityGuide'
import { resolveRoute } from './routes'
import { uuidPattern } from '../shared/game'
import './archive.css'

const Admin = lazy(() => import('./admin/Admin'))

export default function App() {
  const path = window.location.pathname
  const route = resolveRoute(path)
  const round = route.id === 'archiveRound' ? path.slice('/arsiv/tur/'.length) : null
  return (
    <PageShell route={route}>
      {route.id === 'admin' ? <><Suspense fallback={<p>Yönetim yükleniyor…</p>}><Admin /></Suspense></> : route.id === 'account' ? <Account page /> : route.id === 'leaderboard' ? <><Leaderboard /></> : route.id === 'archive' ? <><Archive /></> : round !== null ? <>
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
    </PageShell>
  )
}
