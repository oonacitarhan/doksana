import { describe, expect, it, vi } from 'vitest'
import { renderToStaticMarkup } from 'react-dom/server'
import ErrorBoundary from './ErrorBoundary'
import NotFound from './NotFound'

describe('ErrorBoundary', () => {
  it('hata olmadığında alt bileşenleri doğrudan işler', () => {
    const markup = renderToStaticMarkup(
      <ErrorBoundary resetKey="/">
        <p>Günlük maç hazır</p>
      </ErrorBoundary>,
    )
    expect(markup).toContain('Günlük maç hazır')
    expect(markup).not.toContain('Bir şeyler ters gitti')
  })

  it('rota düzeyinde hata yakalandığında Türkçe kurtarma ekranı sunar ve Yeniden dene ile sıfırlanır', () => {
    const onReset = vi.fn()
    const boundary = new ErrorBoundary({ children: <p>İçerik</p>, resetKey: '/arsiv', onReset })
    boundary.setState = vi.fn((update) => {
      const next = typeof update === 'function' ? update(boundary.state, boundary.props) : update
      if (next) boundary.state = { ...boundary.state, ...next }
    })

    boundary.state = ErrorBoundary.getDerivedStateFromError()
    const fallback = boundary.render()
    const markup = renderToStaticMarkup(fallback)
    expect(markup).toContain('Bir şeyler ters gitti.')
    expect(markup).toContain('Yeniden dene')
    expect(markup).toContain('Günlük maça dön')
    expect(markup).toContain('href="/"')
    expect(markup).not.toContain('Error:')

    boundary.reset()
    expect(onReset).toHaveBeenCalledTimes(1)
    expect(boundary.state.hasError).toBe(false)
    expect(renderToStaticMarkup(boundary.render())).toContain('İçerik')
  })

  it('resetKey değiştiğinde rota hata durumunu otomatik olarak temizler', () => {
    const boundary = new ErrorBoundary({ children: <p>Yeni rota</p>, resetKey: '/siralama' })
    boundary.setState = vi.fn((update) => {
      const next = typeof update === 'function' ? update(boundary.state, boundary.props) : update
      if (next) boundary.state = { ...boundary.state, ...next }
    })

    boundary.state = ErrorBoundary.getDerivedStateFromError()
    expect(boundary.state.hasError).toBe(true)

    boundary.componentDidUpdate({ children: <p>Eski rota</p>, resetKey: '/arsiv' })
    expect(boundary.state.hasError).toBe(false)
    expect(renderToStaticMarkup(boundary.render())).toContain('Yeni rota')
  })

  it('kök düzeyde hata yakalandığında bağımsız yenileme kartı gösterir', () => {
    const boundary = new ErrorBoundary({ children: <p>Uygulama</p>, level: 'root' })
    boundary.state = ErrorBoundary.getDerivedStateFromError()
    const markup = renderToStaticMarkup(boundary.render())
    expect(markup).toContain('Uygulama yüklenemedi.')
    expect(markup).toContain('Sayfayı yenile')
    expect(markup).toContain('status-root')
  })
})

describe('NotFound', () => {
  it('Türkçe 404 mesajı ile günlük maç ve arşiv bağlantılarını gösterir', () => {
    const markup = renderToStaticMarkup(<NotFound />)
    expect(markup).toContain('Sayfa bulunamadı')
    expect(markup).toContain('Günlük maça dön')
    expect(markup).toContain('href="/"')
    expect(markup).toContain('Arşive göz at')
    expect(markup).toContain('href="/arsiv"')
  })
})
