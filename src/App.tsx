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

        <div className="pitch" aria-hidden="true">
          <svg viewBox="0 0 640 260" fill="none">
            <defs>
              <pattern id="net" width="22" height="20" patternUnits="userSpaceOnUse">
                <path d="M22 0H0V20" stroke="#a0bdd3" strokeOpacity=".22" />
              </pattern>
              <radialGradient id="glow"><stop stopColor="#ffd166" stopOpacity=".6" /><stop offset="1" stopColor="#ffd166" stopOpacity="0" /></radialGradient>
            </defs>
            <path d="M0 220H640M65 260L125 167H515L575 260" stroke="#53d6f4" strokeOpacity=".2" />
            <path d="M105 195L135 38H505L535 195Z" fill="url(#net)" stroke="#a0bdd3" strokeOpacity=".25" />
            <path d="M105 195V25H535V195" stroke="#f3f4f6" strokeWidth="5" strokeLinejoin="round" />
            <circle cx="511" cy="49" r="45" fill="url(#glow)" />
            <path d="M319 223Q410 178 511 49" stroke="#ffd166" strokeWidth="2" strokeDasharray="5 8" />
            <circle cx="511" cy="49" r="8" fill="#ffd166" />
            <circle cx="319" cy="223" r="11" fill="#f3f4f6" />
            <path d="M314 219L321 216L326 222L322 229L315 227Z" fill="#0b1420" />
          </svg>
        </div>

        <div className="rules" aria-label="Oyunun temel kuralları">
          <p><strong>5</strong><span>günlük soru</span></p>
          <p><strong>30 <small>sn</small></strong><span>her soru için</span></p>
          <p><strong>500</strong><span>en yüksek puan</span></p>
        </div>

        <div className="notice">
          <span className="badge">YAKINDA SAHADA</span>
          <p>İlk düdük için hazırlanıyoruz. Günlük oyun henüz açılmadı.</p>
        </div>
      </section>

      <footer>Türk futbolundan beş soru. <span>Her gün yeni bir maç.</span></footer>
    </main>
  )
}
