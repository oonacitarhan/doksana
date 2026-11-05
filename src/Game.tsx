import { useCallback, useEffect, useRef, useState } from 'react'
import type { FormEvent } from 'react'
import { isRecord, parseAnswerResult, parseGameState } from '../shared/game'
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

type Connection = { available: false } | { available: true; state: GameState; elapsed: number }
async function loadConnection(isAlive: () => boolean = () => true): Promise<Connection | null> {
  const config = await request('/api/prototip')
  if (!isAlive()) return null
  if (!isRecord(config.value) || typeof config.value.available !== 'boolean'
    || config.value.mode !== 'prototype') throw new Error('Oyun durumu okunamadı.')
  if (!config.value.available) return { available: false }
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
  const pending = useRef<{ answer: string; requestId: string } | null>(null)
  const finishing = useRef(false)
  const input = useRef<HTMLInputElement>(null)
  const panel = useRef<HTMLElement>(null)

  const apply = useCallback((next: GameState, elapsed: number) => {
    if (latest.current?.id === next.id && (latest.current.revision > next.revision
      || (latest.current.revision === next.revision && Date.parse(latest.current.server_now) > Date.parse(next.server_now)))) return
    latest.current = next
    timing.current = {
      remaining: next.deadline ? Math.max(0, Date.parse(next.deadline) - Date.parse(next.server_now) - elapsed) : 0,
      received: performance.now(),
    }
    setState(next)
    setRemaining(Math.ceil(timing.current.remaining / 1000))
    if (next.status === 'goal' || next.status === 'expired') {
      pending.current = null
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
  const connect = () => loadConnection().then(receiveConnection).catch(connectionError)
  const reconnect = () => { setBusy(true); void connect() }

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

  const finish = useCallback(async () => {
    if (finishing.current || !latest.current || latest.current.status !== 'active') return
    finishing.current = true
    try {
      const response = await request(`/api/turlar/${latest.current.id}/bitir`, {})
      apply(parseGameState(response.value), response.elapsed)
    } catch {
      try { await refresh() } catch { setMessage('Sonuç henüz alınamadı. Süre sunucuda kontrol ediliyor.') }
    } finally { finishing.current = false }
  }, [apply, refresh])

  useEffect(() => {
    if (state?.status !== 'active') return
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
    // Süre görüntüsü monotonic saatle ilerler; sonucu yalnız API kesinleştirir.
  }, [finish, state?.status])

  useEffect(() => {
    if (state?.status === 'active') {
      panel.current?.scrollIntoView({ block: 'start' })
      input.current?.focus({ preventScroll: true })
    }
  }, [state?.status])

  async function start() {
    if (!state) return
    setBusy(true)
    try {
      const response = await request(`/api/turlar/${state.id}/baslat`, {})
      apply(parseGameState(response.value), response.elapsed)
      setMessage('')
    } catch (error) { setMessage(error instanceof Error ? error.message : 'Bağlantı kurulamadı.') }
    finally { setBusy(false) }
  }

  async function submit(event?: FormEvent) {
    event?.preventDefault()
    if (!latest.current || busy || latest.current.status !== 'active') return
    if (!pending.current) {
      if (!answer.trim()) return
      pending.current = { answer, requestId: crypto.randomUUID() }
    }
    setBusy(true)
    try {
      const response = await request(`/api/turlar/${latest.current.id}/cevaplar`, pending.current)
      const result = parseAnswerResult(response.value)
      apply(result.state, response.elapsed)
      pending.current = null
      setUncertain(false)
      setMessage(latest.current?.status !== 'active' ? '' : result.outcome === 'wrong' ? 'Bu cevap geçerli değil. Süren devam ediyor.'
        : result.outcome === 'ambiguous' ? 'Ad ve soyadını yaz.' : '')
      if (result.state.status === 'active') input.current?.focus()
    } catch (error) {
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

  if (!available) return <div className="notice"><span className="badge">{busy ? 'HAZIRLANIYOR' : 'YAKINDA SAHADA'}</span>
    <p>{busy ? 'Oyun durumu yükleniyor…' : 'İlk düdük için hazırlanıyoruz. Günlük oyun henüz açılmadı.'}</p>
    {message && <><p role="status">{message}</p><button disabled={busy} onClick={reconnect}>Yeniden bağlan</button></>}
  </div>

  return <section className="game-panel" ref={panel} aria-labelledby="game-title">
    <span className="badge">TEK SORULUK DENEME</span>
    <h2 id="game-title">{state?.status === 'goal' ? 'Gol!' : state?.status === 'expired' ? 'Süre doldu' : 'Hafızanı sahaya çıkar'}</h2>
    <p className="game-description">Sentetik örnek kadro. Bu deneme resmî günlük sonuca yazılmaz.</p>
    {!state && <p>Deneme yükleniyor…</p>}
    {state?.status === 'ready' && <>
      <p>Soruyu sen başlatırsın. 30 saniyen var; yanlış cevapta yeniden deneyebilirsin.</p>
      <button className="primary" disabled={busy} onClick={() => void start()}>Deneme sorusunu başlat</button>
    </>}
    {state?.status === 'active' && <>
      <div className="game-score"><span role="timer" aria-label="Kalan süre">{remaining} sn</span><span>{state.points} / 100 puan</span></div>
      <p className="question">{state.prompt}</p>
      <form onSubmit={(event) => void submit(event)}>
        <label htmlFor="answer">Cevabın</label>
        <input ref={input} id="answer" autoComplete="off" maxLength={120} value={answer}
          readOnly={busy || uncertain} onChange={(event) => setAnswer(event.target.value)} />
        <button className="primary" disabled={busy || (!uncertain && !answer.trim())} type="submit">
          {busy ? 'Kontrol ediliyor…' : uncertain ? 'Aynı gönderimi yeniden dene' : 'Vur'}</button>
      </form>
      <details><summary>Deneme kapsamı</summary><p>{state.scope_note}</p></details>
    </>}
    {(state?.status === 'goal' || state?.status === 'expired') && <>
      <p className="final-score">{state.points}<small> / 100 puan</small></p>
      {state.answer && <p>{state.answer} · {['', 'Ortaya', 'Açığa', 'Köşeye', 'Direk dibine', 'Doksana'][state.tier ?? 0]}</p>}
      <p>Deneme tamamlandı. Sayfayı yenilemek bu sonucu veya süreyi değiştirmez.</p>
    </>}
    <p className="game-message" role="status">{message}</p>
    {message && !busy && <button className="secondary" onClick={() => { if (state) void refresh().catch(() => setMessage('Bağlantı kurulamadı.')); else reconnect() }}>Durumu yenile</button>}
  </section>
}
