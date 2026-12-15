import { Link } from './router'

export default function NotFound() {
  return (
    <section className="status-view" aria-labelledby="not-found-title">
      <div className="status-card">
        <p className="eyebrow">404 · SAYFA BULUNAMADI</p>
        <h1 id="not-found-title">Sayfa bulunamadı</h1>
        <p className="status-copy">
          Aradığın adres bulunamadı veya taşınmış olabilir. Günlük maça dönebilir ya da arşivden geçmiş soruları oynayabilirsin.
        </p>
        <div className="status-actions">
          <Link className="primary status-link" href="/">
            Günlük maça dön
          </Link>
          <Link className="secondary status-link" href="/arsiv">
            Arşive göz at
          </Link>
        </div>
      </div>
    </section>
  )
}
