import { describe, it, expect } from 'vitest'
import { renderToStaticMarkup } from 'react-dom/server'
import PenaltyScene, { ShotMap } from './PenaltyScene'
import { goalTarget } from './penalty'
import type { PenaltyView } from './penalty'
import type { QuestionState } from '../shared/game'
import { rarityLevels } from './rarity'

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

  it('aynı hedefte beş golü beş ayrı işaretle çizer; süre dolan soruya gol eklemez', () => {
    const questions: QuestionState[] = [1, 2, 3, 4, 5].map(position => ({ position, status: 'goal',
      prompt: null, scope_note: null, started_at: null, deadline: null, points: 100, revision: 1,
      answer: 'Sentetik', tier: 5, side: 'left' }))
    expect(renderToStaticMarkup(<ShotMap questions={questions} />).match(/class="shot-map-marker"/g)).toHaveLength(5)
    const mixed = questions.map(q => q.position < 3 ? { ...q, status: 'expired' as const, tier: null, side: null, points: 0 } : q)
    expect(renderToStaticMarkup(<ShotMap questions={mixed} />).match(/class="shot-map-marker"/g)).toHaveLength(3)
    expect(renderToStaticMarkup(<ShotMap questions={[]} />)).not.toContain('class="shot-map-marker"')
  })

  it('ShotMap işaretlerini src/rarity.ts kademe renkleriyle boyar', () => {
    const questions: QuestionState[] = [1, 2, 3, 4, 5].map(tier => ({
      position: tier, status: 'goal', prompt: null, scope_note: null, started_at: null, deadline: null,
      points: tier * 20, revision: 1, answer: 'Sentetik', tier, side: tier % 2 ? 'left' : 'right',
    }))
    const markup = renderToStaticMarkup(<ShotMap questions={questions} />)
    for (const level of rarityLevels) {
      expect(markup).toContain(`fill="${level.color}"`)
    }
  })
})
