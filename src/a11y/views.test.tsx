import { describe, expect, it } from 'vitest'
import { renderToStaticMarkup } from 'react-dom/server'
import Game from '../Game'
import Profile from '../Profile'
import DeleteAccount from '../DeleteAccount'
import Admin from '../admin/Admin'
import VersionEditor from '../admin/VersionEditor'
import type { GameState } from '../../shared/game'
import type { AdminVersion, Page, VersionRow } from '../../shared/admin'

function makeGameState(): GameState {
  const id = crypto.randomUUID()
  return {
    id,
    play_date: '2026-12-15',
    mode: 'official',
    is_demo: false,
    status: 'in_progress',
    completed_at: null,
    publication_id: crypto.randomUUID(),
    publication_revision: 1,
    scoring_version: 'v1',
    total_points: 0,
    revision: 1,
    opens_at: '2026-12-15T00:00:00+03:00',
    closes_at: '2026-12-16T00:00:00+03:00',
    server_now: '2026-12-15T12:00:00+03:00',
    questions: [1, 2, 3, 4, 5].map((position) => ({
      position,
      status: position === 1 ? 'active' : 'ready',
      prompt: position === 1 ? 'Test sorusu' : null,
      scope_note: null,
      started_at: position === 1 ? '2026-12-15T11:59:50+03:00' : null,
      deadline: position === 1 ? '2026-12-15T12:00:20+03:00' : null,
      points: 0,
      revision: 1,
      answer: null,
      tier: null,
      side: null,
    })),
  }
}

describe('Güncellenen görünümlerin erişilebilirlik sözleşmeleri', () => {
  it('Game belirsiz ve yanlış cevaplarda aria-invalid="true" verir ve ikinci alert eklemez', () => {
    const state = makeGameState()
    const ambiguousHtml = renderToStaticMarkup(
      <Game
        initial={{
          state,
          feedback: { roundId: state.id, position: 1, revision: 1, outcome: 'ambiguous', requestId: 'req-1' },
          message: 'Ad ve soyadını yaz.',
        }}
      />,
    )
    expect(ambiguousHtml).toContain('id="answer"')
    expect(ambiguousHtml).toContain('aria-invalid="true"')
    expect(ambiguousHtml).toContain('aria-describedby="game-feedback play-input-hint"')
    expect(ambiguousHtml).not.toContain('role="alert"')

    const wrongHtml = renderToStaticMarkup(
      <Game
        initial={{
          state,
          feedback: { roundId: state.id, position: 1, revision: 1, outcome: 'wrong', requestId: 'req-2' },
          message: 'Bu cevap geçerli değil. Süren devam ediyor.',
        }}
      />,
    )
    expect(wrongHtml).toContain('aria-invalid="true"')
    expect(wrongHtml).not.toContain('role="alert"')

    const activeHtml = renderToStaticMarkup(<Game initial={{ state }} />)
    expect(activeHtml).toContain('aria-invalid="false"')
  })

  it('Profile hata ve durum mesajlarını ayırır ve #nickname alanını hata ile bağlar', () => {
    const errorHtml = renderToStaticMarkup(<Profile initialError="Bu takma ad kullanılıyor." />)
    const errorMatch = errorHtml.match(/<p id="([^"]+)" role="alert"[^>]*>Bu takma ad kullanılıyor\.<\/p>/)
    expect(errorMatch).not.toBeNull()
    const errorId = errorMatch![1]
    expect(errorHtml).toContain('id="nickname"')
    expect(errorHtml).toContain('aria-invalid="true"')
    expect(errorHtml).toContain(`aria-describedby="nickname-rule ${errorId}"`)
    expect(errorHtml).toContain('role="status"')

    const okHtml = renderToStaticMarkup(<Profile initialStatus="Takma adın kaydedildi." />)
    expect(okHtml).toContain('role="status"')
    expect(okHtml).toContain('Takma adın kaydedildi.')
    expect(okHtml).toContain('aria-describedby="nickname-rule"')
    expect(okHtml).not.toContain('aria-invalid="true"')
  })

  it('DeleteAccount onay alanını aria-invalid ve role="alert" ile bağlar', () => {
    const html = renderToStaticMarkup(
      <DeleteAccount initialAvailable initialError="Yanıt alınamadı." />,
    )
    const errorMatch = html.match(/<p id="([^"]+)" role="alert"[^>]*>Yanıt alınamadı\.<\/p>/)
    expect(errorMatch).not.toBeNull()
    const errorId = errorMatch![1]
    expect(html).toContain('aria-invalid="true"')
    expect(html).toContain(`aria-describedby="${errorId}"`)
  })

  it('Admin beş sekmeli tablist ve erişilebilir işlem gerekçesi alanını oluşturur', () => {
    const list: Page<VersionRow> = { items: [], next: null }
    const html = renderToStaticMarkup(
      <Admin
        initialList={list}
        initialTab="questions"
        initialReasonError="İşlem gerekçesi en az 3 karakter olmalıdır."
      />,
    )
    expect(html).toContain('role="tablist"')
    expect(html).toContain('aria-label="Yönetim bölümleri"')
    expect(html.match(/role="tab"/g)).toHaveLength(5)
    expect(html).toContain('role="tabpanel"')
    expect(html).toContain('aria-required="true"')
    expect(html).toContain('aria-invalid="true"')

    const helpMatch = html.match(/<p id="([^"]+)" class="a11y-help">Kaydetme, sürüm oluşturma ve yayın için en az 3 karakterlik gerekçe gir\.<\/p>/)
    const errMatch = html.match(/<p id="([^"]+)" role="alert"[^>]*>İşlem gerekçesi en az 3 karakter olmalıdır\.<\/p>/)
    expect(helpMatch).not.toBeNull()
    expect(errMatch).not.toBeNull()
    expect(html).toContain(`aria-describedby="${helpMatch![1]} ${errMatch![1]}"`)
  })

  it('VersionEditor elle kısa adlar metin alanında yardım metnini etiket dışında bağlar', () => {
    const version: AdminVersion = {
      id: crypto.randomUUID(),
      key: 'TEST',
      topic: 'Test',
      pool_group: 'primary',
      revision: 1,
      editor_revision: 0,
      status: 'draft',
      prompt: 'Test sorusu',
      scope_note: 'Test kapsamı',
      editor_note: '',
      checks: { scope: true, answers: true, aliases: true, evidence: true },
      answers: [
        {
          id: crypto.randomUUID(),
          kind: 'futbolcu',
          entity_name: 'Gheorghe Hagi',
          display_name: 'Gheorghe Hagi',
          tier: 5,
          rationale: null,
          confidence: null,
          side: 'left',
          spellings: [],
          sources: [],
          short_forms: ['Hagi'],
        },
      ],
      sources: [],
      issues: [],
      versions: [],
    }
    const html = renderToStaticMarkup(
      <VersionEditor version={version} disabled={false} command={async () => {}} onDirty={() => {}} />,
    )
    const labelMatch = html.match(/<label for="([^"]+)">Elle kabul edilen kısa adlar<\/label>/)
    expect(labelMatch).not.toBeNull()
    const textareaId = labelMatch![1]

    const helpMatch = html.match(
      /<p id="([^"]+)" class="a11y-help">Her satıra bir ad, en fazla 20 ad\. Boş bırakmak otomatik kısa adları kapatır\. Tam cevap ve ayrıca tanımladığın alias yazımları korunur\.<\/p>/,
    )
    expect(helpMatch).not.toBeNull()
    const helpId = helpMatch![1]

    expect(html).toContain(`<textarea id="${textareaId}" aria-describedby="${helpId}"`)
  })
})
