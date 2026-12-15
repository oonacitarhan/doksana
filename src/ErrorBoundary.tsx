import { Component } from 'react'
import type { ReactNode } from 'react'
import { Link } from './router'

export type ErrorBoundaryProps = {
  children: ReactNode
  level?: 'root' | 'route'
  resetKey?: string
  onReset?: () => void
}

type ErrorBoundaryState = {
  hasError: boolean
}

export default class ErrorBoundary extends Component<ErrorBoundaryProps, ErrorBoundaryState> {
  state: ErrorBoundaryState = { hasError: false }

  static getDerivedStateFromError(): ErrorBoundaryState {
    return { hasError: true }
  }

  componentDidUpdate(prevProps: ErrorBoundaryProps) {
    if (this.state.hasError && prevProps.resetKey !== this.props.resetKey) {
      this.setState({ hasError: false })
    }
  }

  reset = () => {
    this.props.onReset?.()
    this.setState({ hasError: false })
  }

  render() {
    if (!this.state.hasError) return this.props.children

    if (this.props.level === 'root') {
      return (
        <main className="stadium status-root">
          <section className="status-card" role="alert" aria-labelledby="root-error-title">
            <p className="wordmark" aria-hidden="true">doksana<span>.</span></p>
            <p className="eyebrow">BEKLENMEYEN HATA</p>
            <h1 id="root-error-title">Uygulama yüklenemedi.</h1>
            <p className="status-copy">
              Beklenmeyen bir hata oluştu. Sayfayı yenileyerek tekrar deneyebilirsin.
            </p>
            <div className="status-actions">
              <button type="button" className="primary" onClick={() => window.location.reload()}>
                Sayfayı yenile
              </button>
            </div>
          </section>
        </main>
      )
    }

    return (
      <section className="status-view" role="alert" aria-labelledby="route-error-title">
        <div className="status-card">
          <p className="eyebrow">BEKLENMEYEN HATA</p>
          <h1 id="route-error-title">Bir şeyler ters gitti.</h1>
          <p className="status-copy">
            Bu ekran yüklenirken beklenmeyen bir hata oluştu. Yeniden deneyebilir veya günlük maça dönebilirsin.
          </p>
          <div className="status-actions">
            <button type="button" className="primary" onClick={this.reset}>
              Yeniden dene
            </button>
            <Link className="secondary status-link" href="/" onClick={this.reset}>
              Günlük maça dön
            </Link>
          </div>
        </div>
      </section>
    )
  }
}
