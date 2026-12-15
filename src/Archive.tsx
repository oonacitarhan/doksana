import { useEffect, useRef, useState } from 'react'
import { parseArchive, parseArchivePreview } from '../shared/archive'
import type { ArchiveDay, ArchivePreviewDay } from '../shared/archive'
import { parseGameState } from '../shared/game'
import './archive.css'
import { request, ApiError } from './api'

type ArchiveState =
  | { mode: 'auth'; days: ArchiveDay[]; next_before: string | null }
  | { mode: 'preview'; days: ArchivePreviewDay[]; next_before: string | null }

const dateLabel = (day: string) => new Intl.DateTimeFormat('tr-TR', { dateStyle: 'long', timeZone: 'Europe/Istanbul' }).format(new Date(`${day}T12:00:00Z`))

export default function Archive() {
  const [archive, setArchive] = useState<ArchiveState | null>(null)
  const [busy, setBusy] = useState(true)
  const [opening, setOpening] = useState<string | null>(null)
  const [message, setMessage] = useState('')
  const [expired, setExpired] = useState(false)
  const [revision, setRevision] = useState(0)
  const [retryDays, setRetryDays] = useState<string[]>([])
  const pending = useRef(new Map<string, string>())
  const alive = useRef(true)

  useEffect(() => {
    let active = true; alive.current = true
    async function load() {
      try {
        const { value } = await request('/api/arsiv', undefined, 15000)
        const data = parseArchive(value)
        if (active) {
          setArchive({ mode: 'auth', days: data.days, next_before: data.next_before })
          setExpired(false)
          setMessage('')
        }
      } catch (error: unknown) {
        if (error instanceof ApiError && error.status === 401) {
          const isExpired = error.message.includes('sona erdi')
          try {
            const { value } = await request('/api/arsiv/onizleme', undefined, 15000)
            const data = parseArchivePreview(value)
            if (active) {
              setArchive({ mode: 'preview', days: data.days, next_before: data.next_before })
              setExpired(isExpired)
              setMessage('')
            }
          } catch (previewError: unknown) {
            if (active) {
              setExpired(isExpired)
              setMessage(previewError instanceof Error ? previewError.message : 'Arşiv yüklenemedi.')
            }
          }
          return
        }
        if (active) {
          setExpired(false)
          setMessage(error instanceof Error ? error.message : 'Arşiv yüklenemedi.')
        }
      } finally {
        if (active) setBusy(false)
      }
    }
    void load()
    return () => { active = false; alive.current = false }
  }, [revision])

  async function more() {
    if (!archive?.next_before || busy) return
    setBusy(true); setMessage('')
    try {
      if (archive.mode === 'preview') {
        const data = parseArchivePreview((await request(`/api/arsiv/onizleme?before=${archive.next_before}`, undefined, 15000)).value)
        if (!alive.current) return
        setArchive((current) => current && current.mode === 'preview' ? {
          mode: 'preview',
          days: Array.from(new Map([...current.days, ...data.days].map((day) => [day.play_date, day])).values()),
          next_before: data.next_before,
        } : current)
      } else {
        const data = parseArchive((await request(`/api/arsiv?before=${archive.next_before}`, undefined, 15000)).value)
        if (!alive.current) return
        setArchive((current) => current && current.mode === 'auth' ? {
          mode: 'auth',
          days: Array.from(new Map([...current.days, ...data.days].map((day) => [day.play_date, day])).values()),
          next_before: data.next_before,
        } : current)
      }
    } catch (error) {
      if (alive.current) setMessage(error instanceof Error ? error.message : 'Arşiv yüklenemedi.')
    } finally {
      if (alive.current) setBusy(false)
    }
  }

  async function practice(day: string) {
    if (opening) return
    setOpening(day); setMessage('')
    const requestId = pending.current.get(day) ?? crypto.randomUUID(); pending.current.set(day, requestId)
    try {
      const state = parseGameState((await request(`/api/arsiv/${day}/turlar`, { requestId }, 15000)).value)
      if (state.mode !== 'practice' || state.play_date !== day) throw new Error('Antrenman yanıtı geçersiz.')
      if (alive.current) window.location.assign(`/arsiv/tur/${state.id}`)
    } catch (error) {
      if (alive.current) {
        setMessage(error instanceof Error ? error.message : 'Tur açılamadı. Aynı isteği yeniden deneyebilirsin.')
        setRetryDays((current) => current.includes(day) ? current : [...current, day])
      }
    } finally {
      if (alive.current) setOpening(null)
    }
  }

  const params = new URLSearchParams(window.location.search)
  const loginResult = params.get('giris')
  const authMessage = loginResult === 'basarili'
    ? 'Google hesabın bağlandı.'
    : loginResult === 'iptal'
      ? 'Google ile giriş iptal edildi.'
      : loginResult === 'basarisiz'
        ? 'Giriş tamamlanamadı. Google ile yeniden deneyebilirsin.'
        : ''
  const roundKept = params.get('tur') === 'hesap_korundu'

  return <section className="archive" aria-labelledby="archive-title">
    <p className="eyebrow">FUTBOL HAFIZASINA ANTRENMAN</p><h1 id="archive-title">Geçmiş maçlar.<br /><em>Yeni denemeler.</em></h1>
    <p>Her tekrar ayrı bir antrenman. Resmî sonucun değişmez.<br />Her soruyu sen başlatırsın; soru başına 30 saniyen var.</p>
    {authMessage && <p className="archive-feedback" role="status">{authMessage}</p>}
    {roundKept && <p className="archive-feedback">Hesabında bugünün turu zaten vardı. Hesabındaki tur korundu; misafir puanı eklenmedi.</p>}
    {busy && !archive && <p role="status">Geçmiş günler yükleniyor…</p>}
    {expired && <p role="alert">Hesap oturumun sona erdi. Antrenmana devam etmek için Google ile yeniden giriş yap.</p>}
    {message && <p role="alert">{message}</p>}
    {archive?.mode === 'preview' && (
      <div className="archive-guest-banner">
        <div>
          <p className="archive-guest-title">Geçmiş günleri önizliyorsun</p>
          <p className="archive-guest-copy">Konuları inceleyebilirsin. Antrenman başlatmak ve skorlarını saklamak için Google ile giriş yap.</p>
        </div>
        <form action="/api/auth/google" method="post">
          <input type="hidden" name="returnTo" value="/arsiv" />
          <button className="google-button" type="submit">Google ile giriş yap</button>
        </form>
      </div>
    )}
    {!busy && archive && archive.days.length === 0 && <p>Henüz bitmiş bir yayın günü yok. İlk maç gününden sonra burada olacak.</p>}
    {archive && archive.days.length > 0 && (
      <ol className="archive-days">{archive.mode === 'auth' ? archive.days.map((day) => <li key={day.play_date}>
        <header><h2><time dateTime={day.play_date}>{dateLabel(day.play_date)}</time></h2>{day.is_demo && <span className="badge">SENTETİK DENEME</span>}</header>
        {day.topics.length > 0 && <ul className="archive-topics" aria-label="Günün konuları">{day.topics.map((topic, index) => <li key={`${day.play_date}-${index}`}>{topic}</li>)}</ul>}
        <dl>{([['Resmî sonuç', day.official_result], ['Son antrenman', day.last_practice], ['En iyi antrenman', day.best_practice]] as const).map(([label, result]) => <div key={label}>
          <dt>{label}</dt><dd>{result ? `${result.total_points} / 500` : '—'}</dd>
        </div>)}</dl>
        <div className="archive-actions">
          {day.active_round_id && <a className="continue-practice" href={`/arsiv/tur/${day.active_round_id}`}>Yarım antrenmana devam et</a>}
          <button type="button" disabled={opening !== null} onClick={() => void practice(day.play_date)}>
            {opening === day.play_date ? 'Tur açılıyor…' : retryDays.includes(day.play_date) ? 'Aynı açma isteğini yeniden dene' : 'Yeni antrenman'}
          </button>
        </div>
      </li>) : archive.days.map((day) => <li key={day.play_date}>
        <header><h2><time dateTime={day.play_date}>{dateLabel(day.play_date)}</time></h2>{day.is_demo && <span className="badge">SENTETİK DENEME</span>}</header>
        {day.topics.length > 0 && <ul className="archive-topics" aria-label="Günün konuları">{day.topics.map((topic, index) => <li key={`${day.play_date}-${index}`}>{topic}</li>)}</ul>}
        <div className="archive-actions archive-actions-locked">
          <button type="button" disabled data-locked="true">Yeni antrenman</button>
          <span className="archive-lock-hint">Antrenman için Google ile giriş yap</span>
        </div>
      </li>)}</ol>
    )}
    {archive?.next_before && <button type="button" disabled={busy} onClick={() => void more()}>{busy ? 'Yükleniyor…' : 'Daha eski günler'}</button>}
    {message && !busy && <button type="button" onClick={() => { setBusy(true); setRevision((value) => value + 1) }}>Listeyi yeniden yükle</button>}
    <p className="archive-note">Yalnız İstanbul’da günü bitmiş yayınlar açılır. Son ve en iyi antrenman özetlerin hesabın boyunca saklanır. Normalize gönderimler 30 gün sonra silinir; daha eski içerik düzeltmelerinde bütün yanlış denemeler yeniden değerlendirilemez.</p>
    <a href="/">Bugünün maçına dön →</a>
  </section>
}
