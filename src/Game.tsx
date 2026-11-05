import { useCallback, useEffect, useRef, useState } from 'react'
import type { FormEvent } from 'react'
import { isRecord, parseAnswerResult, parseGameState, parseToday } from '../shared/game'
import type { GameState } from '../shared/game'

class ApiError extends Error {
  constructor(public status: number, message: string) { super(message) }
}
async function request(path: string, body?: object) {
  const started = performance.now()
  const response = await fetch(path, body === undefined ? { cache: 'no-store', signal: AbortSignal.timeout(10000) } : {
    method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(body), signal: AbortSignal.timeout(10000),
  })
  const value: unknown = await response.json()
  if (!response.ok) throw new ApiError(response.status,
    isRecord(value) && typeof value.error === 'string' ? value.error : 'Bağlantı kurulamadı.')
  return { value, elapsed: performance.now() - started }
}
const currentQuestion = (state: GameState | null) => state?.questions.find((q) => q.status === 'ready' || q.status === 'active')
type Connection = { available: false } | { available: true; state: GameState; elapsed: number }
async function loadConnection(isAlive: () => boolean = () => true): Promise<Connection | null> {
  const config = parseToday((await request('/api/gun/bugun')).value)
  if (!isAlive()) return null
  if (!config.available) return { available: false }
  const response = await request('/api/turlar', {})
  return { available: true, state: parseGameState(response.value), elapsed: response.elapsed }
}

export default function Game() {
  const [available, setAvailable] = useState(false)
  const [state, setState] = useState<GameState | null>(null)
  const latest = useRef<GameState | null>(null)
  const timing = useRef({ remaining: 0, received: 0 })
  const [remaining, setRemaining] = useState(0)
  const [answer, setAnswer] = useState('')
  const [message, setMessage] = useState('')
  const [busy, setBusy] = useState(true)
  const [uncertain, setUncertain] = useState(false)
  const pending = useRef<{ answer: string; position: number; requestId: string } | null>(null)
  const finishing = useRef(false)
  const input = useRef<HTMLInputElement>(null)
  const panel = useRef<HTMLElement>(null)
  const current = currentQuestion(state)
  const hasState = state !== null
  const dayEnded = !!state && Date.parse(state.server_now) >= Date.parse(state.closes_at)

  const apply = useCallback((next: GameState, elapsed: number) => {
    if (latest.current && (latest.current.play_date > next.play_date || (latest.current.id === next.id
      && (latest.current.revision > next.revision || (latest.current.revision === next.revision
        && Date.parse(latest.current.server_now) > Date.parse(next.server_now)))))) return
    const question = currentQuestion(next)
    const changed = currentQuestion(latest.current)?.position !== question?.position || latest.current?.id !== next.id
    latest.current = next
    timing.current = {
      remaining: Math.max(0, Date.parse(question?.deadline ?? next.closes_at) - Date.parse(next.server_now) - elapsed),
      received: performance.now(),
    }
    setState(next)
    setRemaining(Math.ceil(timing.current.remaining / 1000))
    if (changed || next.status === 'completed') {
      pending.current = null
      setAnswer('')
      setUncertain(false)
      setMessage('')
    }
  }, [])

  const receiveConnection = useCallback((connection: Connection | null) => {
    if (!connection) return
    setAvailable(connection.available)
    if (connection.available) apply(connection.state, connection.elapsed)
    setMessage('')
    setBusy(false)
  }, [apply])
  const connectionError = useCallback(() => {
    setMessage('Bağlantı kurulamadı. Yeniden deneyebilirsin.')
    setBusy(false)
  }, [])
  const reconnect = () => {
    setBusy(true)
    void loadConnection().then(receiveConnection).catch(connectionError)
  }
  useEffect(() => {
    let alive = true
    loadConnection(() => alive).then((connection) => {
      if (alive) receiveConnection(connection)
    }).catch(() => { if (alive) connectionError() })
    return () => { alive = false }
  }, [receiveConnection, connectionError])

  const refresh = useCallback(async () => {
    if (!latest.current) return
    const response = await request(`/api/turlar/${latest.current.id}`)
    apply(parseGameState(response.value), response.elapsed)
  }, [apply])
  useEffect(() => {
    const onFocus = () => { void refresh().catch(() => setMessage('Durum yenilenemedi. Yeniden deneyebilirsin.')) }
    window.addEventListener('focus', onFocus)
    return () => window.removeEventListener('focus', onFocus)
  }, [refresh])

  const finish = useCallback(async () => {
    if (finishing.current || !latest.current) return
    finishing.current = true
    try {
      const question = currentQuestion(latest.current)
      if (question) {
        const response = await request(`/api/turlar/${latest.current.id}/sorular/${question.position}/bitir`, {})
        apply(parseGameState(response.value), response.elapsed)
      } else await refresh()
    } catch {
      try { await refresh() } catch { setMessage('Sonuç henüz alınamadı. Süre sunucuda kontrol ediliyor.') }
    } finally { finishing.current = false }
  }, [apply, refresh])
  useEffect(() => {
    if (!hasState || dayEnded) return
    let nextCheck = 0
    const timer = window.setInterval(() => {
      const left = Math.max(0, timing.current.remaining - (performance.now() - timing.current.received))
      setRemaining(Math.ceil(left / 1000))
      if (left === 0 && performance.now() >= nextCheck) {
        nextCheck = performance.now() + 1000
        void finish()
      }
    }, 200)
    return () => window.clearInterval(timer)
    // Sayaç monotonic saatle ilerler; soru ve İstanbul gün kapanışını API kesinleştirir.
  }, [finish, hasState, dayEnded])

  useEffect(() => {
    if (current?.status === 'active') {
      panel.current?.scrollIntoView({ block: 'start' })
      input.current?.focus({ preventScroll: true })
    }
  }, [current?.status, current?.position])

  async function start() {
    const question = currentQuestion(latest.current)
    if (!latest.current || !question || busy) return
    setBusy(true)
    try {
      const response = await request(`/api/turlar/${latest.current.id}/sorular/${question.position}/baslat`, {})
      apply(parseGameState(response.value), response.elapsed)
      setMessage('')
    } catch (error) { setMessage(error instanceof Error ? error.message : 'Bağlantı kurulamadı.') }
    finally { setBusy(false) }
  }

  async function submit(event?: FormEvent) {
    event?.preventDefault()
    const question = currentQuestion(latest.current)
    if (!latest.current || busy || question?.status !== 'active') return
    if (!pending.current) {
      if (!answer.trim()) return
      pending.current = { answer, position: question.position, requestId: crypto.randomUUID() }
    }
    const submitted = pending.current
    setBusy(true)
    try {
      const response = await request(`/api/turlar/${latest.current.id}/cevaplar`, submitted)
      const result = parseAnswerResult(response.value)
      apply(result.state, response.elapsed)
      pending.current = null
      setUncertain(false)
      const now = currentQuestion(latest.current)
      setMessage(now?.status !== 'active' || now.position !== submitted.position ? ''
        : result.outcome === 'wrong' ? 'Bu cevap geçerli değil. Süren devam ediyor.'
          : result.outcome === 'ambiguous' ? 'Ad ve soyadını yaz.' : '')
      if (now?.status === 'active') input.current?.focus()
    } catch (error) {
      if (currentQuestion(latest.current)?.position !== submitted.position) return
      if (error instanceof ApiError && error.status < 500) {
        pending.current = null
        setUncertain(false)
        setMessage(error.message)
      } else {
        setUncertain(true)
        setMessage('Yanıt alınamadı. Aynı gönderimi yeniden deneyebilirsin.')
      }
    } finally { setBusy(false) }
  }

  if (!available) return <div className="notice"><span className="badge">{busy ? 'HAZIRLANIYOR' : 'BUGÜNÜN BEŞLİSİ'}</span>
    <p>{busy ? 'Oyun durumu yükleniyor…' : 'Bugünün oyunu henüz hazır değil.'}</p>
    {message && <p role="status">{message}</p>}
    {!busy && <button onClick={reconnect}>Yeniden kontrol et</button>}
  </div>

  return <section className="game-panel" ref={panel} aria-labelledby="game-title">
    <span className="badge">{state?.is_demo ? 'SENTETİK BEŞLİ DENEMESİ' : 'BUGÜNÜN BEŞLİSİ'}</span>
    <h2 id="game-title">{state?.status === 'completed' ? 'Bugünün sonucu' : `Soru ${current?.position ?? 1} / 5`}</h2>
    <p className="game-description">{state?.is_demo ? 'Örnek kadrolarla yerel deneme. Kamu sıralamasına yazılmaz.'
      : 'Her gün tek resmî tur. Her soruyu sen başlatırsın.'}</p>
    {state && <>
      <p className="game-date">{new Intl.DateTimeFormat('tr-TR', { timeZone: 'Europe/Istanbul', dateStyle: 'long' }).format(new Date(state.opens_at))} · İstanbul günü</p>
      <ol className="question-progress" aria-label="Beş sorunun durumu">
        {state.questions.map((q) => <li key={q.position} aria-current={q.position === current?.position ? 'step' : undefined}
          className={q.status === 'goal' ? 'scored' : q.status === 'expired' ? 'missed' : ''}>
          <span>{q.position}. soru</span><strong>{q.status === 'goal' || q.status === 'expired' ? `${q.points} puan` : q.status === 'active' ? 'Şimdi' : 'Bekliyor'}</strong>
        </li>)}
      </ol>
      <p className="total-score">Toplam <strong>{state.total_points} / 500</strong></p>
    </>}
    {current?.status === 'ready' && <>
      {state?.questions[current.position - 2] && <p className="last-shot">
        {state.questions[current.position - 2].status === 'goal' ? 'Gol!' : 'Süre doldu.'} Önceki soru: {state.questions[current.position - 2].points} puan.
      </p>}
      <p>Hazır olduğunda başlat. 30 saniyen var; yanlış cevapta yeniden deneyebilirsin.</p>
      <button className="primary" disabled={busy} onClick={() => void start()}>{current.position}. soruyu başlat</button>
    </>}
    {current?.status === 'active' && <>
      <div className="game-score"><span role="timer" aria-label="Kalan süre">{remaining} sn</span><span>Bu soru: {current.points} / 100</span></div>
      <p className="question">{current.prompt}</p>
      <form onSubmit={(event) => void submit(event)}>
        <label htmlFor="answer">Cevabın</label>
        <input ref={input} id="answer" autoComplete="off" maxLength={120} value={answer}
          readOnly={busy || uncertain} onChange={(event) => setAnswer(event.target.value)} />
        <button className="primary" disabled={busy || (!uncertain && !answer.trim())} type="submit">
          {busy ? 'Kontrol ediliyor…' : uncertain ? 'Aynı gönderimi yeniden dene' : 'Vur'}</button>
      </form>
      <details><summary>Sorunun kapsamı</summary><p>{current.scope_note}</p></details>
    </>}
    {state?.status === 'completed' && <>
      <p className="final-score">{state.total_points}<small> / 500 puan</small></p>
      <ul className="result-list">{state.questions.map((q) => <li key={q.position}>
        {q.position}. soru · {q.points} puan{q.answer ? ` · ${q.answer}` : ' · Süre doldu'}
      </li>)}</ul>
      <p>Tur tamamlandı. Sayfayı yenilemek sonucu veya süreleri değiştirmez.</p>
      {dayEnded ? <button disabled={busy} onClick={reconnect}>Yeni günün oyununu aç</button>
        : <p>Yeni oyun İstanbul saatiyle 00.00’da.</p>}
    </>}
    <p className="game-message" role="status">{message}</p>
    {message && !busy && <button className="secondary" onClick={() => void refresh().catch(() => setMessage('Bağlantı kurulamadı.'))}>Durumu yenile</button>}
  </section>
}
