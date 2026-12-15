import { describe, it, expect } from 'vitest'
import { renderToStaticMarkup } from 'react-dom/server'
import PenaltyScene, { ShotMap } from './PenaltyScene'
import { goalTarget } from './penalty'
import type { PenaltyView } from './penalty'
import type { QuestionState } from '../shared/game'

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

  it('kaçan şut varyantlarında farklı top hedefleri ve yalnız kaleci kurtarışında uzanma yönü üretir', () => {
    const wideLeft: PenaltyView = {
      kind: 'wrong', key: 'kacis-1', position: 1, title: 'Soldan auta',
      description: 'Yanlış cevap. Süren devam ediyor.', target: null,
      miss: { kind: 'wide-left', title: 'Soldan auta', x: 38, y: 172, keeperSide: null },
    }
    const overBar: PenaltyView = {
      kind: 'wrong', key: 'kacis-2', position: 1, title: 'Üstten auta',
      description: 'Yanlış cevap. Süren devam ediyor.', target: null,
      miss: { kind: 'over-bar', title: 'Üstten auta', x: 336, y: 24, keeperSide: null },
    }
    const keeperSaveRight: PenaltyView = {
      kind: 'wrong', key: 'kacis-3', position: 1, title: 'Kaleci çıkardı',
      description: 'Yanlış cevap. Süren devam ediyor.', target: null,
      miss: { kind: 'keeper-save', title: 'Kaleci çıkardı', x: 448, y: 196, keeperSide: 'right' },
    }
    const keeperSaveLeft: PenaltyView = {
      kind: 'wrong', key: 'kacis-4', position: 1, title: 'Kaleci çıkardı',
      description: 'Yanlış cevap. Süren devam ediyor.', target: null,
      miss: { kind: 'keeper-save', title: 'Kaleci çıkardı', x: 192, y: 196, keeperSide: 'left' },
    }

    const leftMarkup = renderToStaticMarkup(<PenaltyScene view={wideLeft} />)
    expect(leftMarkup).toContain('data-miss="wide-left"')
    expect(leftMarkup).toContain('Soldan auta')
    expect(leftMarkup).toContain('--ball-x:38px')
    expect(leftMarkup).toContain('--ball-y:172px')
    expect(leftMarkup).not.toContain('goal-target')
    expect(leftMarkup).not.toContain('goal-celebration')

    const barMarkup = renderToStaticMarkup(<PenaltyScene view={overBar} />)
    expect(barMarkup).toContain('data-miss="over-bar"')
    expect(barMarkup).toContain('Üstten auta')
    expect(barMarkup).toContain('--ball-x:336px')
    expect(barMarkup).toContain('--ball-y:24px')

    const saveRightMarkup = renderToStaticMarkup(<PenaltyScene view={keeperSaveRight} />)
    expect(saveRightMarkup).toContain('data-miss="keeper-save"')
    expect(saveRightMarkup).toContain('Kaleci çıkardı')
    expect(saveRightMarkup).toContain('--ball-x:448px')
    expect(saveRightMarkup).toContain('--ball-y:196px')
    expect(saveRightMarkup).toContain('--dive-x:96px')

    const saveLeftMarkup = renderToStaticMarkup(<PenaltyScene view={keeperSaveLeft} />)
    expect(saveLeftMarkup).toContain('data-miss="keeper-save"')
    expect(saveLeftMarkup).toContain('--ball-x:192px')
    expect(saveLeftMarkup).toContain('--dive-x:-96px')
  })
})
