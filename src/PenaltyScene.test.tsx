import { describe, it, expect } from 'vitest'
import { renderToStaticMarkup } from 'react-dom/server'
import PenaltyScene from './PenaltyScene'
import { goalTarget } from './penalty'
import type { PenaltyView } from './penalty'

describe('Penaltı sahnesinin görünür sonucu', () => {
  it('sunucudaki golü metin, puan ve sabit hedefle birlikte gösterir', () => {
    const view: PenaltyView = { kind: 'goal', key: 'gol', position: 2, title: 'Gol!',
      description: 'Sentetik oyuncu · Direk dibine · Sağ · 80 puan', target: goalTarget(4, 'right'), goal: { points: 80, tier: 4, answer: 'Sentetik oyuncu' } }
    const markup = renderToStaticMarkup(<PenaltyScene view={view} />)
    expect(markup).toContain('80 puan')
    expect(markup).toContain('Direk dibine')
    expect(markup).toContain('role="status"')
    expect(markup).toContain('--ball-x:522px')
    expect(markup).toContain('--ball-y:123px')
    expect(markup).toContain('+80')
    expect(markup).toContain('Çok nadir cevap')
    expect(markup.match(/data-lit="true"/g)).toHaveLength(4)
  })

  it('ağda sonucu bilinmeyen cevaba gol veya hedef atamaz', () => {
    const markup = renderToStaticMarkup(<PenaltyScene view={{ kind: 'unconfirmed', key: 'bekle', position: 1,
      title: 'Yanıt bekleniyor', description: 'Aynı gönderimi yeniden deneyebilirsin.', target: null }} />)
    expect(markup).toContain('Yanıt bekleniyor')
    expect(markup).not.toContain('goal-target')
    expect(markup).not.toContain('Gol!')
    expect(markup).not.toContain('goal-celebration')
  })
})
