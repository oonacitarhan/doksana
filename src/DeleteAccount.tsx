import { useEffect, useState } from 'react'
import { isRecord } from '../shared/game'
import { ApiError, request } from './api'

type Availability = 'loading' | 'available' | 'unavailable' | 'error'

export default function DeleteAccount() {
  const [availability, setAvailability] = useState<Availability>('loading')
  const [revision, setRevision] = useState(0)
  const [confirmation, setConfirmation] = useState('')
  const [busy, setBusy] = useState(false)
  const [accepted, setAccepted] = useState(false)
  const [error, setError] = useState('')
  useEffect(() => {
    const controller = new AbortController()
    fetch('/api/hesap/silme', { cache: 'no-store', signal: controller.signal })
      .then(async (response) => {
        const body: unknown = await response.json()
        if (controller.signal.aborted) return
        if (response.ok && isRecord(body) && typeof body.available === 'boolean') {
          setAvailability(body.available ? 'available' : 'unavailable')
        } else {
          setAvailability('error')
        }
      })
      .catch(() => {
        if (!controller.signal.aborted) setAvailability('error')
      })
    return () => controller.abort()
  }, [revision])
  async function remove() {
    setBusy(true); setError('')
    try {
      const { status } = await request('/api/hesap/silme', { confirmation }, 15000)
      if (status !== 202) {
        setError('Silme isteği doğrulanamadı. Hesap sayfasını yenileyerek durumu kontrol et.')
        return
      }
      setAccepted(true)
    } catch (caught) {
      setError(caught instanceof ApiError ? caught.message : 'Bağlantı kurulamadı. Yeniden deneyebilirsin.')
    } finally { setBusy(false) }
  }
  if (accepted) return <div role="status"><p>Silme isteğin kaydedildi. Tüm cihaz oturumların kapatıldı. Hesabın ve sonuçların düzenli temizlikte silinecek; bu sırada yeniden giriş yapma.</p><a href="/hesap">Hesap durumunu yenile</a></div>
  return <details className="account-delete"><summary>Hesabımı sil</summary>
    <p>Google bağlantın, takma adın, tüm resmî sonuçların ve antrenmanların kalıcı olarak silinir. Google hesabının kendisi silinmez. İşlem geri alınamaz.</p>
    <p>Silme isteği tüm cihaz oturumlarını kapatır. Bağlantı geçici olarak kesilirse silme işlemi daha sonra otomatik olarak tamamlanır. Yedek kopyaları en fazla 7 günlük saklama süresi dolunca kaldırılır.</p>
    {availability === 'loading' ? <p role="status">Hesap silme durumu kontrol ediliyor…</p>
      : availability === 'available' ? <form onSubmit={(event) => { event.preventDefault(); void remove() }}>
        <label>Onaylamak için HESABIMI SİL yaz<input value={confirmation} onChange={(event) => setConfirmation(event.target.value)} autoComplete="off" disabled={busy} /></label>
        <button type="submit" disabled={busy || confirmation !== 'HESABIMI SİL'}>{busy ? 'Silme isteği gönderiliyor…' : 'Hesabımı kalıcı olarak sil'}</button>
      </form>
        : availability === 'unavailable' ? <p>Hesap silme işlemi şu anda kullanılamıyor.</p>
          : <div><p role="alert">Hesap silme durumu kontrol edilemedi. Yeniden deneyebilirsin.</p>
            <button type="button" onClick={() => { setAvailability('loading'); setRevision((value) => value + 1) }}>Yeniden dene</button></div>}
    {error && <p role="alert">{error}</p>}
  </details>
}
