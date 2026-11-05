import Game from './Game'

export default function App() {
  return (
    <main className="stadium">
      <header className="masthead">
        <a className="wordmark" href="/" aria-label="Doksana ana sayfa">doksana<span>.</span></a>
        <span className="edition">GÜNLÜK FUTBOL HAFIZASI</span>
      </header>

      <section className="hero" aria-labelledby="title">
        <p className="eyebrow">BİLDİĞİN FUTBOL. BEKLENMEDİK CEVAPLAR.</p>
        <h1 id="title">Futbol hafızanı<br /><em>doksana gönder.</em></h1>
        <p className="intro">Her gün beş soru. Her doğru cevap gol.<br />En nadir cevapla üst köşeyi bul.</p>

        <div className="rules" aria-label="Oyunun temel kuralları">
          <p><strong>5</strong><span>günlük soru</span></p>
          <p><strong>30 <small>sn</small></strong><span>her soru için</span></p>
          <p><strong>500</strong><span>en yüksek puan</span></p>
        </div>

        <Game />
      </section>

      <footer>Türk futbolundan beş soru. <span>Her gün yeni bir maç.</span></footer>
    </main>
  )
}
