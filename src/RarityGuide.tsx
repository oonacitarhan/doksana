import { rarityLevels } from './rarity'

export default function RarityGuide() {
  return <section className="rarity-guide" aria-labelledby="rarity-guide-title">
    <p className="eyebrow">AYNI SORU. DAHA NADİR CEVAP. DAHA ÇOK PUAN.</p>
    <h2 id="rarity-guide-title">Doğru cevap gol.<br /><em>Nadir cevap fark yaratır.</em></h2>
    <p>Her geçerli cevabın bir nadirlik seviyesi var. Yaygın bir cevap <strong>20</strong>, en nadir cevap <strong>100 puan</strong> kazandırır.</p>
    <ol aria-label="Cevapların nadirlik ve puan ölçeği">{rarityLevels.map(level => <li key={level.tier} style={{ borderColor: level.color }}>
      <strong style={{ color: level.color }}>{level.points}</strong><span>{level.label}</span>
    </li>)}</ol>
    <p className="rarity-guide-tip">Göndermeden önce düşün: daha az akla gelen cevap, daha çok puan.</p>
  </section>
}
