import { describe, expect, it } from 'vitest'
import { renderToStaticMarkup } from 'react-dom/server'
import { ScrollRegion } from './ScrollRegion'
import { RankTable } from './Leaderboard'

describe('ScrollRegion erişilebilir yatay kaydırma alanı', () => {
  it('role, aria-label, tabIndex ve sınıf adlarını doğru üretir', () => {
    const markup = renderToStaticMarkup(
      <ScrollRegion className="custom-wrap" label="Örnek tablo; yatay kaydırılabilir">
        <table><tbody><tr><td>Veri</td></tr></tbody></table>
      </ScrollRegion>,
    )
    expect(markup).toContain('class="scroll-region custom-wrap"')
    expect(markup).toContain('role="region"')
    expect(markup).toContain('aria-label="Örnek tablo; yatay kaydırılabilir"')
    expect(markup).toContain('tabindex="0"')
    expect(markup).toContain('<td>Veri</td>')
  })

  it('ek sınıf verilmediğinde yalnız scroll-region sınıfını kullanır', () => {
    const markup = renderToStaticMarkup(
      <ScrollRegion label="Sade kaydırma alanı"><span>İçerik</span></ScrollRegion>,
    )
    expect(markup).toContain('class="scroll-region"')
    expect(markup).toContain('role="region"')
    expect(markup).toContain('tabindex="0"')
  })

  it('RankTable bileşeni tabloyu adlandırılmış ve odaklanabilir ScrollRegion içinde sunar', () => {
    const markup = renderToStaticMarkup(
      <RankTable entries={[{ rank: 1, nickname: 'Hagi10', total_points: 460 }]} />,
    )
    expect(markup).toContain('class="scroll-region rank-scroll"')
    expect(markup).toContain('role="region"')
    expect(markup).toContain('aria-label="Günlük sıralama tablosu; dar ekranda yatay kaydırılabilir"')
    expect(markup).toContain('tabindex="0"')
    expect(markup).toContain('Hagi10')
  })
})
