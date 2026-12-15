import { useEffect, useState } from 'react'
import { isRecord } from '../shared/game'
import FormField from './a11y/FormField'

export default function DeleteAccount({ initialAvailable = false, initialError = '' }: { initialAvailable?: boolean; initialError?: string } = {}) {
  const [available, setAvailable] = useState(initialAvailable)
  const [confirmation, setConfirmation] = useState('')
  const [busy, setBusy] = useState(false)
  const [accepted, setAccepted] = useState(false)
  const [error, setError] = useState(initialError)
  useEffect(() => {
    const controller = new AbortController()
    fetch('/api/hesap/silme', { cache: 'no-store', signal: controller.signal })
      .then(async (response) => {
        const body: unknown = await response.json()
        if (response.ok && isRecord(body)) setAvailable(body.available === true)
      })
      .catch(() => {})
    return () => controller.abort()
  }, [])
  async function remove() {
    setBusy(true)
    setError('')
    try {
      const response = await fetch('/api/hesap/silme', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ confirmation }),
        signal: AbortSignal.timeout(15000),
      })
      if (response.status !== 202) throw new Error('Silme isteği doğrulanamadı. Hesap sayfasını yenileyerek durumu kontrol et.')
      setAccepted(true)
    } catch {
      setError('Yanıt alınamadı. İsteğin kaydedilmiş olabilir; hesap sayfasını yenileyerek durumu kontrol et.')
    } finally {
      setBusy(false)
    }
  }
  if (accepted) return <div role="status"><p>Silme isteğin kaydedildi. Tüm cihaz oturumların kapatıldı. Hesabın ve sonuçların düzenli temizlikte silinecek; bu sırada yeniden giriş yapma.</p><a href="/hesap">Hesap durumunu yenile</a></div>
  return <details className="account-delete"><summary>Hesabımı sil</summary>
    <p>Google bağlantın, takma adın, tüm resmî sonuçların ve antrenmanların kalıcı olarak silinir. Google hesabının kendisi silinmez. İşlem geri alınamaz.</p>
    <p>Silme isteği tüm cihaz oturumlarını kapatır. Sağlayıcıya ulaşılamazsa işlem bağlantı gelince yeniden denenir. Yedek kopyaları en fazla 7 günlük saklama süresi dolunca kaldırılır.</p>
    {available ? <form onSubmit={(event) => { event.preventDefault(); void remove() }}>
      <FormField label="Onaylamak için HESABIMI SİL yaz" error={error}>
        {(fieldProps) => (
          <input
            {...fieldProps}
            value={confirmation}
            onChange={(event) => {
              setConfirmation(event.target.value)
              if (error) setError('')
            }}
            autoComplete="off"
            disabled={busy}
          />
        )}
      </FormField>
      <button type="submit" disabled={busy || confirmation !== 'HESABIMI SİL'}>{busy ? 'Silme isteği gönderiliyor…' : 'Hesabımı kalıcı olarak sil'}</button>
    </form> : <p>Bu ortamda hesap silme henüz açılmadı.</p>}
  </details>
}
