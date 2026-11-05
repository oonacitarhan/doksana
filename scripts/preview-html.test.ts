import { describe, expect, it } from 'vitest'
import { renderReview } from './preview-html'

describe('İnceleme önizlemesi', () => {
  it('kaynak veya soru metnini HTML olarak çalıştırmaz ve eksik puanı açık gösterir', () => {
    const html = renderReview([{
      key: 'Q01', revision: 1, prompt: '<script>alert(1)</script>', scope_note: 'Tarih sınırı',
      editor_note: '', issues: ['İnceleme eksik.'], collisions: [],
      answers: [{ display_name: '<img src=x>', points: null, spellings: [] }],
      evidence: [{ title: 'Test', url: 'javascript:alert(1)', checked_on: '2026-11-05', review_note: 'Taslak' }],
    }])
    expect(html).not.toContain('<script>')
    expect(html).not.toContain('<img src=x>')
    expect(html).not.toContain('href="javascript:')
    expect(html).toContain('&lt;script&gt;')
    expect(html).toContain('Atanmadı')
    expect(html).toContain('1 soru · 1 cevap kaydı')
  })
})
