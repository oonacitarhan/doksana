import { describe, expect, it } from 'vitest'
import { renderToStaticMarkup } from 'react-dom/server'
import { QuestionScope, RoundResultList } from './GameSummary'
import type { QuestionState } from '../shared/game'

describe('Aktif soru kapsam notu ve tur sonu özet kartları', () => {
  it('uzun kapsam notu için erişilebilir aç/kapa düğmesi üretir; boş notta boş döner', () => {
    const longScope = 'Yalnız 2000–2026 yılları arasındaki Süper Lig ve Türkiye Kupası resmî maçlarında forma giyen oyuncular dahildir; hazırlık maçları hariçtir.'
    const collapsed = renderToStaticMarkup(
      <QuestionScope scopeNote={longScope} expanded={false} onToggle={() => {}} />,
    )
    expect(collapsed).toContain(longScope)
    expect(collapsed).toContain('aria-expanded="false"')
    expect(collapsed).toContain('aria-controls="question-scope-note"')
    expect(collapsed).toContain('Kapsamı gör')

    const expanded = renderToStaticMarkup(
      <QuestionScope scopeNote={longScope} expanded={true} onToggle={() => {}} />,
    )
    expect(expanded).toContain('aria-expanded="true"')
    expect(expanded).toContain('Daha az göster')

    expect(renderToStaticMarkup(<QuestionScope scopeNote="   " expanded={false} onToggle={() => {}} />)).toBe('')
  })

  it('tamamlanan turda beş kartı soru, nadirlik etiketi, oyuncu cevabı ve örnek cevaplarla gösterir', () => {
    const questions: QuestionState[] = [
      {
        position: 1,
        status: 'goal',
        prompt: 'Galatasaray ile Şampiyonlar Ligi golü atan Türk futbolcu',
        scope_note: '1993–2026 sezonları dahildir.',
        started_at: '2026-11-06T10:00:00Z',
        deadline: '2026-11-06T10:00:30Z',
        points: 100,
        revision: 2,
        answer: 'Arda Turan',
        tier: 5,
        side: 'left',
        sample_answers: [
          { display_name: 'Hakan Şükür', tier: 1 },
          { display_name: 'Arda Turan', tier: 5 },
          { display_name: 'Hasan Şaş', tier: 4 },
        ],
      },
      {
        position: 2,
        status: 'expired',
        prompt: 'Fenerbahçe formasıyla Avrupa kupalarında hat-trick yapan oyuncu',
        scope_note: 'Ön elemeler dahil resmî UEFA maçları.',
        started_at: '2026-11-06T10:01:00Z',
        deadline: '2026-11-06T10:01:30Z',
        points: 0,
        revision: 2,
        answer: null,
        tier: null,
        side: null,
        sample_answers: [
          { display_name: 'Alex de Souza', tier: 1 },
          { display_name: 'Tuncay Şanlı', tier: 4 },
          { display_name: 'Semih Şentürk', tier: 5 },
        ],
      },
      ...[3, 4, 5].map((position): QuestionState => ({
        position,
        status: 'goal',
        prompt: `Örnek soru ${position}`,
        scope_note: 'Süper Lig tarihi.',
        started_at: '2026-11-06T10:02:00Z',
        deadline: '2026-11-06T10:02:30Z',
        points: 60,
        revision: 2,
        answer: `Oyuncu ${position}`,
        tier: 3,
        side: 'right',
        sample_answers: [{ display_name: `Nadir ${position}`, tier: 5 }],
      })),
    ]

    const markup = renderToStaticMarkup(<RoundResultList questions={questions} />)
    expect(markup.match(/class="result-card /g)).toHaveLength(5)
    expect(markup).toContain('Galatasaray ile Şampiyonlar Ligi golü atan Türk futbolcu')
    expect(markup).toContain('1993–2026 sezonları dahildir.')
    expect(markup).toContain('En nadir')
    expect(markup).toContain('Arda Turan')
    expect(markup).toContain('Süre doldu')
    expect(markup).toContain('Geçerli örnek cevaplar')
    expect(markup).toContain('Alex de Souza')
    expect(markup).toContain('Tuncay Şanlı')
    expect(markup).toContain('Semih Şentürk')
    expect(markup).toContain('Yaygın')
    expect(markup).toContain('Çok nadir')
    expect(markup).toContain('Nadir örnekler')
  })
})
