import { useEffect, useState } from 'react'
import type { FormEvent } from 'react'
import { parseProfile } from '../shared/leaderboard'
import { request } from './api'
import FormField from './a11y/FormField'
import LiveMessage from './a11y/LiveMessage'

export default function Profile({ initialError = '', initialStatus = '' }: { initialError?: string; initialStatus?: string } = {}) {
  const [name, setName] = useState('')
  const [saved, setSaved] = useState<string | null>(null)
  const [busy, setBusy] = useState(true)
  const [status, setStatus] = useState(initialStatus)
  const [error, setError] = useState(initialError)
  const [revision, setRevision] = useState(0)

  useEffect(() => {
    let active = true
    request('/api/profil')
      .then(({ value }) => parseProfile(value))
      .then((profile) => {
        if (active) {
          setName(profile.nickname ?? '')
          setSaved(profile.nickname)
          setStatus('')
          setError('')
        }
      })
      .catch((err: unknown) => {
        if (active) {
          setStatus('')
          setError(err instanceof Error ? err.message : 'Profil yüklenemedi.')
        }
      })
      .finally(() => {
        if (active) setBusy(false)
      })
    return () => {
      active = false
    }
  }, [revision])

  async function save(event: FormEvent) {
    event.preventDefault()
    if (busy) return
    setBusy(true)
    setStatus('')
    setError('')
    try {
      const profile = parseProfile((await request('/api/profil/takma-ad', { nickname: name })).value)
      setName(profile.nickname ?? '')
      setSaved(profile.nickname)
      setStatus('Takma adın kaydedildi.')
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Kaydedilemedi.')
    } finally {
      setBusy(false)
    }
  }

  return (
    <section className="profile" aria-labelledby="nickname-title">
      <h2 id="nickname-title">Sahadaki adın</h2>
      <p>Bu takma ad kamu sıralamasında herkese açık olacak. E-posta adresin paylaşılmaz.</p>
      <form onSubmit={(event) => void save(event)}>
        <FormField
          id="nickname"
          label="Takma adın"
          help="3–24 karakter; Türkçe harf, rakam ve alt çizgi. Çağrı ile Cagri aynı ad sayılır. Sonradan değiştirebilirsin."
          helpId="nickname-rule"
          error={error}
        >
          {(fieldProps) => (
            <input
              {...fieldProps}
              name="nickname"
              value={name}
              onChange={(event) => {
                setName(event.target.value)
                if (error) setError('')
              }}
              minLength={3}
              maxLength={24}
              required
              disabled={busy}
              autoComplete="off"
            />
          )}
        </FormField>
        <button type="submit" disabled={busy || name === saved}>
          {busy ? 'Bekle…' : 'Takma adı kaydet'}
        </button>
      </form>
      <LiveMessage kind="status" message={status} />
      {(status || error) && !busy && (
        <button
          type="button"
          className="text-button"
          onClick={() => {
            setBusy(true)
            setRevision((n) => n + 1)
          }}
        >
          Profili yeniden yükle
        </button>
      )}
    </section>
  )
}
