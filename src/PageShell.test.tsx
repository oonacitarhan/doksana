import { describe, it, expect, beforeEach, afterEach, vi } from 'vitest'
import { renderToStaticMarkup } from 'react-dom/server'
import PageShell from './PageShell'
import { ROUTES, resolveRoute } from './routes'

describe('Rota başlıkları ve sayfa kabuğu', () => {
  beforeEach(() => {
    vi.stubGlobal('window', { location: { search: '' } })
  })

  afterEach(() => {
    vi.unstubAllGlobals()
  })
  it('altı rota için tanımlı Türkçe başlıkları çözümler', () => {
    expect(resolveRoute('/').title).toBe('Günlük maç — Doksana')
    expect(resolveRoute('/arsiv').title).toBe('Arşiv — Doksana')
    expect(resolveRoute('/arsiv/tur/00000000-0000-4000-8000-000000000000').title).toBe('Arşiv antrenmanı — Doksana')
    expect(resolveRoute('/siralama').title).toBe('Sıralama — Doksana')
    expect(resolveRoute('/hesap').title).toBe('Hesabım — Doksana')
    expect(resolveRoute('/yonetim').title).toBe('Yönetim — Doksana')
    expect(resolveRoute('/bilinmeyen')).toEqual(ROUTES.home)
  })

  it('atlama bağlantısı ve üst düzey dönüm noktalarını kardeş öğeler olarak üretir', () => {
    const markup = renderToStaticMarkup(
      <PageShell route={ROUTES.archive}>
        <section>Arşiv içeriği</section>
      </PageShell>,
    )

    expect(markup.startsWith('<div class="stadium">')).toBe(true)
    expect(markup).not.toContain('<main class="stadium">')

    const skipIndex = markup.indexOf('<a class="skip-link" href="#main-content">İçeriğe geç</a>')
    const headerIndex = markup.indexOf('<header class="masthead">')
    const headerEnd = markup.indexOf('</header>')
    const navIndex = markup.indexOf('<nav class="page-nav" aria-label="Ana menü">')
    const navEnd = markup.indexOf('</nav>')
    const mainIndex = markup.indexOf('<main id="main-content" tabindex="-1">')
    const mainEnd = markup.indexOf('</main>')
    const footerIndex = markup.indexOf('<footer>')

    expect(skipIndex).toBeGreaterThan(-1)
    expect(headerIndex).toBeGreaterThan(skipIndex)
    expect(navIndex).toBeGreaterThan(headerEnd)
    expect(mainIndex).toBeGreaterThan(navEnd)
    expect(footerIndex).toBeGreaterThan(mainEnd)

    expect(markup.match(/<main\b/g)).toHaveLength(1)
    const mainInner = markup.slice(mainIndex, mainEnd)
    expect(mainInner).toContain('<section>Arşiv içeriği</section>')
    expect(mainInner).not.toContain('<header')
    expect(mainInner).not.toContain('<nav')
    expect(mainInner).not.toContain('<footer')
  })

  it('aktif rotayı aria-current ile işaretler ve hesap sayfasında kompakt hesabı gizler', () => {
    const archiveRoundMarkup = renderToStaticMarkup(
      <PageShell route={ROUTES.archiveRound}>
        <p>Tur</p>
      </PageShell>,
    )
    expect(archiveRoundMarkup).toContain('<a href="/arsiv" aria-current="page">Arşiv</a>')
    expect(archiveRoundMarkup).toContain('class="account account-compact"')

    const accountMarkup = renderToStaticMarkup(
      <PageShell route={ROUTES.account}>
        <p>Hesap</p>
      </PageShell>,
    )
    expect(accountMarkup).toContain('<a href="/hesap" aria-current="page">Hesabım</a>')
    expect(accountMarkup).not.toContain('account-compact')
  })
})
