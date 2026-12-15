import { useEffect, useState } from 'react'
import { isRecord } from '../shared/game'
import { request } from './api'
import { actionErrorMessage } from './loadError'

export type DeleteAvailability = 'loading' | 'available' | 'unavailable' | 'error'

export function DeleteAccountStatus({
  availability,
  availabilityError,
  confirmation,
  busy,
  onConfirmationChange,
  onSubmit,
  onRetry,
}: {
  availability: DeleteAvailability
  availabilityError: string
  confirmation: string
  busy: boolean
  onConfirmationChange: (value: string) => void
  onSubmit: () => void
  onRetry: () => void
}) {
  if (availability === 'loading') {
    return <p role="status">Hesap silme durumu kontrol ediliyor…</p>
  }
  if (availability === 'available') {
    return (
      <form onSubmit={(event) => { event.preventDefault(); onSubmit() }}>
        <label>
          Onaylamak için HESABIMI SİL yaz
          <input value={confirmation} onChange={(event) => onConfirmationChange(event.target.value)} autoComplete="off" disabled={busy} />
        </label>
        <button type="submit" disabled={busy || confirmation !== 'HESABIMI SİL'}>
          {busy ? 'Silme isteği gönderiliyor…' : 'Hesabımı kalıcı olarak sil'}
        </button>
      </form>
    )
  }
  if (availability === 'unavailable') {
    return <p>Bu ortamda hesap silme henüz açılmadı.</p>
  }
  return (
    <div className="account-delete-error">
      <p role="alert">{availabilityError || 'Bağlantı kurulamadı. Yeniden deneyebilirsin.'}</p>
      <button type="button" className="account-delete-retry" onClick={onRetry}>Yeniden dene</button>
    </div>
  )
}

export default function DeleteAccount() {
  const [availability, setAvailability] = useState<DeleteAvailability>('loading')
  const [availabilityError, setAvailabilityError] = useState('')
  const [checkRevision, setCheckRevision] = useState(0)
  const [confirmation, setConfirmation] = useState('')
  const [busy, setBusy] = useState(false)
  const [accepted, setAccepted] = useState(false)
  const [error, setError] = useState('')
  useEffect(() => {
    const controller = new AbortController()
    request('/api/hesap/silme', undefined, 10000, { signal: controller.signal })
      .then(({ value }) => {
        if (controller.signal.aborted) return
        if (!isRecord(value) || typeof value.available !== 'boolean') {
          setAvailability('error')
          setAvailabilityError('Hesap silme durumu kontrol edilemedi. Yeniden deneyebilirsin.')
          return
        }
        setAvailabilityError('')
        setAvailability(value.available ? 'available' : 'unavailable')
      })
      .catch((err: unknown) => {
        if (controller.signal.aborted) return
        setAvailability('error')
        setAvailabilityError(actionErrorMessage(err, 'Bağlantı kurulamadı. Yeniden deneyebilirsin.'))
      })
    return () => controller.abort()
  }, [checkRevision])
  function retryAvailability() {
    setAvailability('loading')
    setAvailabilityError('')
    setCheckRevision((value) => value + 1)
  }
  async function remove() {
    setBusy(true); setError('')
    try {
      const response = await fetch('/api/hesap/silme', { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ confirmation }), signal: AbortSignal.timeout(15000) })
      if (response.status !== 202) throw new Error('Silme isteği doğrulanamadı. Hesap sayfasını yenileyerek durumu kontrol et.')
      setAccepted(true)
    } catch { setError('Yanıt alınamadı. İsteğin kaydedilmiş olabilir; hesap sayfasını yenileyerek durumu kontrol et.') }
    finally { setBusy(false) }
  }
  if (accepted) return <div role="status"><p>Silme isteğin kaydedildi. Tüm cihaz oturumların kapatıldı. Hesabın ve sonuçların düzenli temizlikte silinecek; bu sırada yeniden giriş yapma.</p><a href="/hesap">Hesap durumunu yenile</a></div>
  return <details className="account-delete"><summary>Hesabımı sil</summary>
    <p>Google bağlantın, takma adın, tüm resmî sonuçların ve antrenmanların kalıcı olarak silinir. Google hesabının kendisi silinmez. İşlem geri alınamaz.</p>
    <p>Silme isteği tüm cihaz oturumlarını kapatır. Sağlayıcıya ulaşılamazsa işlem bağlantı gelince yeniden denenir. Yedek kopyaları en fazla 7 günlük saklama süresi dolunca kaldırılır.</p>
    <DeleteAccountStatus
      availability={availability}
      availabilityError={availabilityError}
      confirmation={confirmation}
      busy={busy}
      onConfirmationChange={setConfirmation}
      onSubmit={() => { void remove() }}
      onRetry={retryAvailability}
    />
    {error && <p role="alert">{error}</p>}
  </details>
}
