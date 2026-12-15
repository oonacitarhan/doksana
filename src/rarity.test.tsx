import { describe, expect, it } from 'vitest'
import { renderToStaticMarkup } from 'react-dom/server'
import RarityGuide from './RarityGuide'
import { goalTarget } from './penalty'
import { rarityLevels } from './rarity'

describe('Birleşik nadirlik ve gol bölgesi ölçeği', () => {
  it('beş kademenin puan, nadirlik ve gol bölgesi etiketlerini tek kaynakta tutar', () => {
    expect(rarityLevels).toHaveLength(5)
    for (const level of rarityLevels) {
      expect(level.points).toBe(level.tier * 20)
      expect(goalTarget(level.tier, 'left').label).toBe(level.zone)
      expect(goalTarget(level.tier, 'right').label).toBe(level.zone)
    }
  })

  it('RarityGuide kartında tüm nadirlik ve gol bölgesi etiketlerini birlikte gösterir', () => {
    const markup = renderToStaticMarkup(<RarityGuide />)
    for (const level of rarityLevels) {
      expect(markup).toContain(`>${level.points}<`)
      expect(markup).toContain(level.label)
      expect(markup).toContain(level.zone)
    }
  })
})
