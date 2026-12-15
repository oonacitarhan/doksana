import { useEffect, useState } from 'react'
import { isRecord } from '../shared/game'
import { resolveReturnPath } from '../shared/auth'
import './account.css'
import Profile from './Profile'
import DeleteAccount from './DeleteAccount'
import './leaderboard.css'

type Status = { signedIn: boolean; googleAvailable: boolean; provider: 'google' | null }
export default function Account({ page = false, compact = false }: { page?: boolean; compact?: boolean }) {
  const [status, setStatus] = useState<Status | null>(null)
  const [error, setError] = useState('')
  const [revision, setRevision] = useState(0)
  const [expired, setExpired] = useState(false)
  useEffect(() => {
    let alive = true
    fetch('/api/hesap', { cache: 'no-store', signal: AbortSignal.timeout(15000) }).then(async (response) => {
      if (response.status === 401) {
        if (alive) { setStatus(null); setExpired(true); setError('Hesap oturumun sona erdi. Yeniden giriş yapabilirsin.') }
        return
      }
      const data: unknown = await response.json()
      if (!response.ok || !isRecord(data) || typeof data.signedIn !== 'boolean' || typeof data.googleAvailable !== 'boolean'
        || ![null, 'google'].includes(data.provider as null | string)) throw new Error('Hesap bilgisi alınamadı.')
      if (alive) { setStatus(data as Status); setError(''); setExpired(false) }
    }).catch(() => { if (alive) setError('Hesap bağlantısı kurulamadı. Yeniden deneyebilirsin.') })
    return () => { alive = false }
  }, [revision])
  const params = new URLSearchParams(window.location.search)
  const returnTo = page ? resolveReturnPath(params.get('donus'), '/hesap') : resolveReturnPath(window.location.pathname, '/')
  const result = params.get('giris')
  const message = result === 'basarili' ? 'Google hesabın bağlandı.' : result === 'iptal' ? 'Google ile giriş iptal edildi.'
    : result === 'basarisiz' ? 'Giriş tamamlanamadı. Google ile yeniden deneyebilirsin.' : params.get('cikis') === 'tamam' ? 'Bu cihazdaki oturumun kapatıldı.' : ''
  return (
    <section className={`account ${page ? 'account-page' : compact ? 'account-compact' : ''}`} aria-label="Hesap bağlantısı">
      {page && <><p className="eyebrow">DOKSANA HESABIN</p><h1>Maçına her yerden<br /><em>devam et.</em></h1></>}
      {message && <p role="status">{message}</p>}
      {params.get('tur') === 'hesap_korundu' && <p>Hesabında bugünün turu zaten vardı. Hesabındaki tur korundu; misafir puanı eklenmedi.</p>}
      {error && <p role="alert">{error}</p>}
      {status?.signedIn ? compact ? <a className="account-link" href="/hesap">Hesabım</a> : (
        <div className="account-actions"><span className="account-connected">Google hesabın bağlı</span>
          {!page && <a href="/hesap">Hesabım</a>}
          <form action="/api/auth/cikis" method="post"><button className="text-button" type="submit">Çıkış yap</button></form>
        </div>
      ) : status?.googleAvailable || expired ? (
        <><form action="/api/auth/google" method="post">
          <input type="hidden" name="returnTo" value={returnTo} />
          <button className="google-button" type="submit">Google ile giriş yap</button>
        </form></>
      ) : error ? <button className="text-button" type="button" onClick={() => setRevision((value) => value + 1)}>Bağlantıyı yeniden dene</button>
        : <p className="account-note">{compact ? (status ? 'Misafir oyun açık' : 'Bağlanıyor…') : status ? 'Google ile giriş henüz açılmadı. Misafir olarak oynayabilirsin.' : 'Hesap bağlantısı kontrol ediliyor…'}</p>}
      {page && status?.signedIn && <><Profile /><DeleteAccount /><p><a href="/yonetim">İçerik yönetimi · Yetkili hesaplar</a></p></>}
      {expired && <form action="/api/auth/cikis" method="post"><button className="text-button" type="submit">Oturumu kapat ve misafir olarak devam et</button></form>}
      {page && <><p className="account-note">Hesabında bugünün resmî turu varsa o tur korunur. Yoksa bu cihazdaki misafir turun süre ve sonuçlarıyla hesabına taşınır.</p>
        <p className="account-note">Çıkış yalnız bu cihazın oturumunu kapatır. Diğer cihazlarda hesabın açık kalır.</p>
        <a className="back-to-game" href="/">Günlük maça dön →</a></>}
    </section>
  )
}
