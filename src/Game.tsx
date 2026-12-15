import { request, ApiError } from './api'
import { useCallback, useEffect, useRef, useState } from 'react'
import type { FormEvent } from 'react'
import { parseAnswerResult, parseGameState, parseToday } from '../shared/game'
import type { GameState } from '../shared/game'
import ShareResult from './ShareResult'
import PenaltyScene, { ShotMap } from './PenaltyScene'
import { penaltyView } from './penalty'
import type { AttemptFeedback } from './penalty'
import { usePlayViewport } from './usePlayViewport'
import { roundTransition } from './roundTransition'
import type { RoundTransition } from './roundTransition'
import { actionErrorMessage, classifyLoadError, loadErrorBadge } from './loadError'
import type { LoadError, LoadStatus } from './loadError'

const currentQuestion = (state: GameState | null) => state?.questions.find((q) => q.status === 'ready' || q.status === 'active')
type Connection = { available: false } | { available: true; state: GameState; elapsed: number }
async function loadConnection(archiveRound: string | undefined, signal?: AbortSignal): Promise<Connection | null> {
  if (archiveRound) {
    const response = await request(`/api/turlar/${archiveRound}`, undefined, 10000, { signal })
    if (signal?.aborted) return null
    const state = parseGameState(response.value)
    if (state.mode !== 'practice') throw new Error('Arşiv turu bulunamadı.')
    return { available: true, state, elapsed: response.elapsed }
  }
  const config = parseToday((await request('/api/gun/bugun', undefined, 10000, { signal })).value)
  if (signal?.aborted) return null
  if (!config.available) return { available: false }
  const response = await request('/api/turlar', {}, 10000, { signal })
  if (signal?.aborted) return null
  return { available: true, state: parseGameState(response.value), elapsed: response.elapsed }
}

export function GameNotice({
  status,
  error,
  cooldown,
  onRetry,
}: {
  status: Exclude<LoadStatus, 'ready'>
  error: LoadError | null
  cooldown: number
  onRetry: () => void
}) {
  if (status === 'loading') {
    return (
      <div className="notice">
        <span className="badge">HAZIRLANIYOR</span>
        <p role="status">Oyun durumu yükleniyor…</p>
      </div>
    )
  }
  if (status === 'unavailable') {
    return (
      <div className="notice">
        <span className="badge">BUGÜNÜN BEŞLİSİ</span>
        <p>Bugünün oyunu henüz hazır değil.</p>
        <button className="notice-retry" type="button" onClick={onRetry}>Yeniden kontrol et</button>
      </div>
    )
  }
  const details = error ?? { kind: 'network' as const, message: 'Bağlantı kurulamadı. Yeniden deneyebilirsin.' }
  const coolingDown = details.kind === 'rate_limit' && cooldown > 0
  return (
    <div className="notice notice-error" data-error-kind={details.kind}>
      <span className="badge badge-pill">{loadErrorBadge(details.kind)}</span>
      <p className="notice-message" role="alert">{details.message}</p>
      {coolingDown && <p className="notice-countdown">{cooldown} saniye sonra yeniden deneyebilirsin.</p>}
      <button className="notice-retry" type="button" disabled={coolingDown} onClick={onRetry}>
        {coolingDown ? `Yeniden dene (${cooldown} sn)` : 'Yeniden dene'}
      </button>
    </div>
  )
}

export default function Game({ archiveRound }: { archiveRound?: string }) {
  const Title = archiveRound ? 'h1' : 'h2'
  const [loadStatus, setLoadStatus] = useState<LoadStatus>('loading')
  const [loadError, setLoadError] = useState<LoadError | null>(null)
  const [cooldownUntil, setCooldownUntil] = useState<number | null>(null)
  const [cooldown, setCooldown] = useState(0)
  const [state, setState] = useState<GameState | null>(null)
  const latest = useRef<GameState | null>(null)
  const timing = useRef({ remaining: 0, received: 0 })
  const [remaining, setRemaining] = useState(0)
  const [answer, setAnswer] = useState('')
  const [message, setMessage] = useState('')
  const [busy, setBusy] = useState(true)
  const [uncertain, setUncertain] = useState(false)
  const [feedback, setFeedback] = useState<AttemptFeedback | null>(null)
  const [engaged, setEngaged] = useState(false)
  const [transition, setTransition] = useState<RoundTransition | null>(null)
  const starting = useRef(false)
  const pending = useRef<{ answer: string; position: number; requestId: string } | null>(null)
  const finishing = useRef(false)
  const input = useRef<HTMLInputElement>(null)
  const composing = useRef(false)
  const loadController = useRef<AbortController | null>(null)
  const submitController = useRef<AbortController | null>(null)
  const current = currentQuestion(state)
  const view = penaltyView(state, { feedback, submitting: busy, uncertain })
  const hasState = state !== null
  const dayEnded = !!state?.closes_at && Date.parse(state.server_now) >= Date.parse(state.closes_at)
  const resultsReady = state?.status === 'completed' && !transition
  const running = state?.status === 'in_progress'
  const playing = loadStatus === 'ready' && engaged && (running || transition !== null)
  const panel = usePlayViewport(playing)

  const apply = useCallback((next: GameState, elapsed: number) => {
    if (latest.current && (latest.current.play_date > next.play_date || (latest.current.id === next.id
      && (latest.current.revision > next.revision || (latest.current.revision === next.revision
        && Date.parse(latest.current.server_now) > Date.parse(next.server_now)))))) return
    const question = currentQuestion(next)
    const presentation = roundTransition(latest.current, next, performance.now())
    if (presentation) setTransition(presentation)
    else if (latest.current?.id !== next.id || question?.status === 'active') setTransition(null)
    const changed = currentQuestion(latest.current)?.position !== question?.position || latest.current?.id !== next.id
    latest.current = next
    const deadline = question?.deadline ?? next.closes_at
    timing.current = {
      remaining: deadline ? Math.max(0, Date.parse(deadline) - Date.parse(next.server_now) - elapsed) : 0,
      received: performance.now(),
    }
    setState(next)
    setRemaining(Math.ceil(timing.current.remaining / 1000))
    if (changed || next.status === 'completed') {
      submitController.current?.abort()
      submitController.current = null
      pending.current = null
      composing.current = false
      setAnswer('')
      setFeedback(null)
      setUncertain(false)
      setMessage('')
    }
  }, [])

  const receiveConnection = useCallback((connection: Connection | null) => {
    if (!connection) return
    setLoadError(null)
    setCooldownUntil(null)
    setCooldown(0)
    if (connection.available) {
      setLoadStatus('ready')
      apply(connection.state, connection.elapsed)
      setEngaged(connection.state.status === 'in_progress' && connection.state.questions.some(q => q.started_at !== null))
    } else {
      setLoadStatus('unavailable')
    }
    setMessage('')
    setBusy(false)
  }, [apply])
  const connectionError = useCallback((error: unknown) => {
    const details = classifyLoadError(error)
    setLoadError(details)
    setLoadStatus('error')
    if (details.kind === 'rate_limit' && details.retryAfter) {
      setCooldownUntil(Date.now() + details.retryAfter * 1000)
      setCooldown(details.retryAfter)
    } else {
      setCooldownUntil(null)
      setCooldown(0)
    }
    setMessage('')
    setBusy(false)
  }, [])
  const reconnect = () => {
    loadController.current?.abort()
    const controller = new AbortController()
    loadController.current = controller
    setLoadStatus('loading')
    setLoadError(null)
    setCooldownUntil(null)
    setCooldown(0)
    setBusy(true)
    void loadConnection(archiveRound, controller.signal)
      .then((connection) => { if (!controller.signal.aborted) receiveConnection(connection) })
      .catch((error: unknown) => { if (!controller.signal.aborted) connectionError(error) })
  }
  useEffect(() => {
    loadController.current?.abort()
    const controller = new AbortController()
    loadController.current = controller
    loadConnection(archiveRound, controller.signal).then((connection) => {
      if (!controller.signal.aborted) receiveConnection(connection)
    }).catch((error: unknown) => { if (!controller.signal.aborted) connectionError(error) })
    return () => { controller.abort() }
  }, [receiveConnection, connectionError, archiveRound])
  useEffect(() => () => { submitController.current?.abort() }, [])
  useEffect(() => {
    if (cooldownUntil === null) return
    const timer = window.setInterval(() => {
      const left = Math.max(0, Math.ceil((cooldownUntil - Date.now()) / 1000))
      setCooldown(left)
      if (left === 0) window.clearInterval(timer)
    }, 250)
    return () => window.clearInterval(timer)
  }, [cooldownUntil])

  const refresh = useCallback(async () => {
    if (!latest.current) return
    const response = await request(`/api/turlar/${latest.current.id}`)
    apply(parseGameState(response.value), response.elapsed)
  }, [apply])
  useEffect(() => {
    const onFocus = () => {
      void refresh().catch((error: unknown) => setMessage(actionErrorMessage(error, 'Durum yenilenemedi. Yeniden deneyebilirsin.')))
    }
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
    if (!hasState || !running || dayEnded) return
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
  }, [finish, hasState, running, dayEnded])

  const start = useCallback(async (automatic = false) => {
    const question = currentQuestion(latest.current)
    if (!latest.current || question?.status !== 'ready' || busy || starting.current || (automatic && document.hidden)) return
    starting.current = true
    // iOS klavyesi için odak ağ yanıtından önce, kullanıcının dokunuşunda verilir.
    if (!automatic) input.current?.focus({ preventScroll: true })
    setEngaged(true)
    setAnswer('')
    setBusy(true)
    try {
      const response = await request(`/api/turlar/${latest.current.id}/sorular/${question.position}/baslat`, {})
      apply(parseGameState(response.value), response.elapsed)
      setMessage('')
    } catch (error) { setMessage(actionErrorMessage(error, error instanceof Error ? error.message : 'Bağlantı kurulamadı.')) }
    finally { starting.current = false; setBusy(false) }
  }, [apply, busy])

  useEffect(() => {
    if (!transition || busy || (!engaged && latest.current?.status !== 'completed')) return
    let timer = 0
    let due = transition.until
    const advance = () => {
      if (document.hidden || latest.current?.id !== transition.roundId) return
      setTransition(null)
      if (latest.current.status === 'completed') {
        setEngaged(false)
        if (engaged) window.requestAnimationFrame(() => panel.current?.scrollIntoView({ block: 'start' }))
      } else if (currentQuestion(latest.current)?.position === transition.position + 1) void start(true)
    }
    const schedule = () => {
      window.clearTimeout(timer)
      if (!document.hidden) timer = window.setTimeout(advance, Math.max(0, due - performance.now()))
    }
    const visibility = () => {
      if (!document.hidden) due = Math.max(due, performance.now() + 800)
      schedule()
    }
    schedule()
    document.addEventListener('visibilitychange', visibility)
    return () => { window.clearTimeout(timer); document.removeEventListener('visibilitychange', visibility) }
  }, [transition, engaged, busy, start, panel])

  async function submit(event?: FormEvent) {
    event?.preventDefault()
    const question = currentQuestion(latest.current)
    if (!latest.current || busy || transition || composing.current || question?.status !== 'active') return
    input.current?.focus({ preventScroll: true })
    if (!pending.current) {
      if (!answer.trim()) return
      pending.current = { answer, position: question.position, requestId: crypto.randomUUID() }
    }
    const submitted = pending.current
    const controller = new AbortController()
    submitController.current?.abort()
    submitController.current = controller
    setBusy(true)
    try {
      const response = await request(`/api/turlar/${latest.current.id}/cevaplar`, submitted, 10000, { signal: controller.signal })
      if (controller.signal.aborted) return
      const result = parseAnswerResult(response.value)
      apply(result.state, response.elapsed)
      pending.current = null
      setUncertain(false)
      const now = currentQuestion(latest.current)
      const recorded = result.state.questions[submitted.position - 1]
      const sameDraft = input.current?.value === submitted.answer
      setFeedback(sameDraft && !result.duplicate && recorded.status === 'active' && ['wrong', 'ambiguous'].includes(result.outcome)
        ? { roundId: result.state.id, position: submitted.position, revision: recorded.revision,
          outcome: result.outcome as AttemptFeedback['outcome'], requestId: submitted.requestId } : null)
      setMessage(now?.status !== 'active' || now.position !== submitted.position ? ''
        : result.outcome === 'wrong' ? sameDraft ? 'Bu cevap geçerli değil. Süren devam ediyor.' : 'Önceki cevap geçerli değildi. Yeni cevabını gönderebilirsin.'
          : result.outcome === 'ambiguous' ? sameDraft ? 'Ad ve soyadını yaz.' : 'Önceki kısa ad belirsizdi. Yeni cevabını gönderebilirsin.' : '')
    } catch (error) {
      if (controller.signal.aborted || currentQuestion(latest.current)?.position !== submitted.position) return
      if (error instanceof ApiError && error.status < 500) {
        pending.current = null
        setUncertain(false)
        setMessage(actionErrorMessage(error, error.message))
      } else {
        setUncertain(true)
        setMessage(`Yanıt alınamadı. “${submitted.answer}” gönderimini Tekrar düğmesiyle yeniden dene.`)
      }
    } finally {
      if (submitController.current === controller) submitController.current = null
      setBusy(false)
    }
  }

  if (loadStatus !== 'ready') return <GameNotice status={loadStatus} error={loadError} cooldown={cooldown} onRetry={reconnect} />

  return <section ref={panel} className={`game-panel${playing ? ' is-playing' : ''}`} aria-labelledby="game-title" data-last-goal={view.kind === 'goal'}>
    <div className="game-panel-heading"><div>
    <span className="badge">{archiveRound ? (state?.is_demo ? 'SENTETİK ARŞİV ANTRENMANI' : 'ARŞİV ANTRENMANI') : state?.is_demo ? 'SENTETİK BEŞLİ DENEMESİ' : 'BUGÜNÜN BEŞLİSİ'}</span>
    <Title id="game-title">{resultsReady ? (archiveRound ? 'Antrenman sonucu' : 'Bugünün sonucu') : `Soru ${transition?.position ?? current?.position ?? 1} / 5`}</Title>
    </div><span className="focused-total" aria-label={`Toplam ${state?.total_points ?? 0} / 500 puan`}>{state?.total_points ?? 0}<small> / 500</small></span>
    {(running || transition) && (playing || state?.questions.some(q => q.started_at !== null)) && <button className="play-focus-toggle" type="button"
      aria-label={playing ? 'Sayfaya dön; başlamış sorunun süresi devam eder' : 'Oyuna odaklan'}
      onClick={() => {
        if (playing) { input.current?.blur(); setEngaged(false); window.requestAnimationFrame(() => panel.current?.scrollIntoView({ block: 'start' })) }
        else { input.current?.focus({ preventScroll: true }); setEngaged(true) }
      }}>{playing ? 'Küçült' : 'Odaklan'}</button>}</div>
    {(archiveRound || state?.is_demo) && <p className="game-description">{archiveRound ? 'Bu deneme resmî puanını değiştirmez.'
      : 'Örnek kadrolarla yerel deneme. Kamu sıralamasına yazılmaz.'}</p>}
    {state && <>
      <p className="game-date">{new Intl.DateTimeFormat('tr-TR', { timeZone: 'Europe/Istanbul', dateStyle: 'long' }).format(new Date(state.opens_at))}</p>
      <div className="match-summary"><ol className="question-progress" aria-label="Beş sorunun durumu">
        {state.questions.map((q) => <li key={q.position} data-position={q.position} aria-current={q.position === (transition?.position ?? current?.position) ? 'step' : undefined}
          aria-label={`${q.position}. soru: ${q.status === 'goal' || q.status === 'expired' ? `${q.points} puan` : q.status === 'active' ? 'Şimdi' : 'Bekliyor'}`}
          className={q.status === 'goal' ? 'scored' : q.status === 'expired' ? 'missed' : ''}>
          <span>{q.position}. soru</span><strong>{q.status === 'goal' || q.status === 'expired' ? `${q.points} puan` : q.status === 'active' ? 'Şimdi' : 'Bekliyor'}</strong>
        </li>)}
      </ol>
      <p className="total-score">Toplam <strong key={state.total_points}>{state.total_points} / 500</strong></p></div>
    </>}
    <div className="game-feedback" data-empty={!message}><p className="game-message" id="game-feedback" role={['wrong', 'ambiguous', 'unconfirmed'].includes(view.kind) ? undefined : 'status'}>{message}</p>
    {message && !busy && <button className="secondary" onPointerDown={event => { if (document.activeElement === input.current) event.preventDefault() }} onClick={() => void refresh().catch((error: unknown) => setMessage(actionErrorMessage(error, 'Bağlantı kurulamadı.')))}>Yenile</button>}</div>
    <div className={`penalty-play${current?.status !== 'active' && !resultsReady ? ' is-ready' : ''}`}>
    {(current?.status === 'active' || resultsReady) && <div className="question-card" aria-live="polite" aria-atomic="true">
    {current?.status === 'active' && <p className="question">{current.prompt}</p>}
    {resultsReady && <p className="question">Beş vuruş tamamlandı. İşte maçın.</p>}
    </div>}
    <PenaltyScene view={view} />
    {(running || transition) && <form className="answer-form" autoComplete="off" onSubmit={(event) => {
      event.preventDefault()
      if (transition) return
      if (current?.status === 'ready') void start()
      else void submit()
    }}>
        <div className="game-score"><span role={current?.status === 'active' ? 'timer' : undefined} aria-label={current?.status === 'active' ? 'Kalan süre' : 'Soru süresi'}>{transition ? '—' : `${current?.status === 'active' ? remaining : 30} sn`}</span>
          <span>{transition ? (state?.status === 'completed' ? 'Maç tamamlandı.' : 'Sıradaki soru geliyor…') : uncertain ? 'Yanıt bekleniyor' : busy ? 'Kontrol ediliyor…' : current?.status === 'active' ? 'Nadir cevabı bul.' : 'Süre başlatınca başlar.'}</span></div>
        <label className="sr-only" htmlFor="answer">Cevabın</label>
        <input ref={input} id="answer" name="game-answer" type="search" inputMode="text" enterKeyHint="send" autoComplete="off" aria-autocomplete="none"
          autoCapitalize="words" autoCorrect="off" spellCheck={false} maxLength={120} value={answer}
          placeholder={transition ? 'Sonucun…' : current?.status === 'active' ? 'Cevabını yaz…' : 'Soruyu başlat, sonra yaz…'}
          aria-invalid={view.kind === 'wrong'} aria-describedby="game-feedback play-input-hint"
          onCompositionStart={() => { composing.current = true }} onCompositionEnd={() => { composing.current = false }}
          onKeyDown={(event) => {
            if (event.key !== 'Enter') return
            event.preventDefault()
            if (transition || composing.current || event.nativeEvent.isComposing || event.repeat) return
            if (current?.status === 'ready') void start()
            else void submit()
          }}
          onChange={(event) => { setAnswer(event.target.value); setFeedback(null); if (!uncertain) setMessage('') }} />
        <button className="primary" disabled={!!transition || busy || !current || (current.status === 'active' && !uncertain && !answer.trim())} type="submit"
          aria-label={transition ? 'Sonuç gösteriliyor' : current?.status === 'ready' ? `${current.position}. soruyu başlat` : uncertain ? 'Aynı gönderimi yeniden dene' : 'Cevabı gönder'}
          onPointerDown={(event) => { if (document.activeElement === input.current) event.preventDefault() }}>
          {transition || busy ? 'Bekle…' : current?.status === 'ready' ? 'Başlat' : uncertain ? 'Tekrar' : 'Gönder'}</button>
        <p className="sr-only" id="play-input-hint">{transition ? 'Sonuç gösterimi tamamlanınca oyun kendiliğinden devam eder.' : uncertain ? 'Önceki gönderimin sonucu bekleniyor. Tekrar düğmesi önceki cevabı yeniden gönderir; yeni yazdığın metni göndermez.'
          : current?.status === 'ready' ? 'Başlat düğmesi veya Enter soruyu açar. Süre sen başlatınca başlar.' : 'Cevabını yazıp Gönder düğmesine veya Enter tuşuna bas.'}</p>
      </form>}
    {resultsReady && <div className="round-result">
      <p className="final-score">{state.total_points}<small> / 500 puan</small></p>
      <ul className="result-list">{state.questions.map((q) => <li key={q.position}>
        {q.position}. soru · {q.points} puan{q.answer ? ` · ${q.answer}` : ' · Süre doldu'}
      </li>)}</ul>
      {archiveRound ? <p><a href="/arsiv">Yeni deneme için arşive dön →</a></p> : dayEnded ? <button disabled={busy} onClick={reconnect}>Yeni günün oyununu aç</button>
        : <p>Yeni oyun 00.00’da.</p>}
    </div>}
    </div>
    {resultsReady && state && <><ShotMap questions={state.questions} /><ShareResult key={`${state.id}:${state.revision}`} state={state}/></>}
    <details className="tier-legend"><summary>Beş gol bölgesi</summary><ol>
      {['Ortaya', 'Açığa', 'Köşeye', 'Direk dibine', 'Doksana'].map((label, index) => <li key={label}><strong>{(index + 1) * 20}</strong> · {label}</li>)}
    </ol></details>

  </section>
}
