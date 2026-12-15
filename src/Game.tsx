import { request, ApiError } from './api'
import { useCallback, useEffect, useRef, useState } from 'react'
import type { FormEvent } from 'react'
import { parseAnswerResult, parseGameState, parseToday } from '../shared/game'
import type { GameState } from '../shared/game'
import { parseRoundPercentile, performanceBand, performanceBands } from '../shared/performance'
import type { RoundPercentile } from '../shared/performance'
import ShareResult from './ShareResult'
import PenaltyScene, { ShotMap } from './PenaltyScene'
import { penaltyView } from './penalty'
import type { AttemptFeedback } from './penalty'
import { rarityColor } from './rarity'
import { usePlayViewport } from './usePlayViewport'
import { roundTransition } from './roundTransition'
import type { RoundTransition } from './roundTransition'

const currentQuestion = (state: GameState | null) => state?.questions.find((q) => q.status === 'ready' || q.status === 'active')
type Connection = { available: false } | { available: true; state: GameState; elapsed: number }
async function loadConnection(archiveRound: string | undefined, isAlive: () => boolean = () => true): Promise<Connection | null> {
  if (archiveRound) {
    const response = await request(`/api/turlar/${archiveRound}`)
    const state = parseGameState(response.value)
    if (state.mode !== 'practice') throw new Error('Arşiv turu bulunamadı.')
    return { available: true, state, elapsed: response.elapsed }
  }
  const config = parseToday((await request('/api/gun/bugun')).value)
  if (!isAlive()) return null
  if (!config.available) return { available: false }
  const response = await request('/api/turlar', {})
  return { available: true, state: parseGameState(response.value), elapsed: response.elapsed }
}

export function RoundSummary({
  state,
  percentile,
  archiveRound,
  dayEnded,
  busy,
  onReconnect,
}: {
  state: GameState
  percentile?: RoundPercentile | null
  archiveRound?: string
  dayEnded?: boolean
  busy?: boolean
  onReconnect?: () => void
}) {
  const band = performanceBand(state.total_points)
  return <div className="round-result">
    <p className="final-score">{state.total_points}<small> / 500 puan</small></p>
    <div className="performance-band">
      <p className="band-current">
        <span className="band-eyebrow">PERFORMANS KADEMESİ</span>
        <strong>{band.label}</strong>
        <small>{band.rangeLabel} puan</small>
      </p>
      <ol className="band-ladder" aria-label="Performans kademeleri">
        {performanceBands.map((item) => {
          const active = item.id === band.id
          return <li key={item.id} data-active={active || undefined} aria-current={active ? 'step' : undefined}>
            <span>{item.label}</span>
            <small>{item.rangeLabel}</small>
          </li>
        })}
      </ol>
    </div>
    {!state.is_demo && percentile?.available && (
      <p className="daily-percentile">
        {state.mode === 'practice' ? <><strong>Arşiv karşılaştırması:</strong> O günün oyuncularının <strong>%{percentile.percentile}’inden yüksek</strong></>
          : <>Bugünkü oyuncuların <strong>%{percentile.percentile}’inden yüksek</strong></>}
        <span> ({percentile.total_players} resmî tur)</span>
      </p>
    )}
    {!state.is_demo && percentile && !percentile.available && percentile.reason === 'insufficient_sample' && (
      <p className="daily-percentile is-muted">
        {state.mode === 'practice'
          ? `Bu gün için en az ${percentile.min_players} resmî tur kaydı olmadığından arşiv karşılaştırması gösterilmiyor.`
          : 'Günlük karşılaştırma, bugün daha fazla oyuncu turunu tamamladığında açılır.'}
      </p>
    )}
    <ul className="result-list">{state.questions.map((q) => {
      const color = rarityColor(q.status === 'goal' ? q.tier : null)
      return <li key={q.position}>
        <span className="result-dot" style={{ backgroundColor: color }} aria-hidden="true" />
        <span>{q.position}. soru · <strong style={{ color }}>{q.points} puan</strong>{q.answer ? ` · ${q.answer}` : ' · Süre doldu'}</span>
      </li>
    })}</ul>
    {archiveRound ? <p className="result-link"><a href="/arsiv">Yeni deneme için arşive dön →</a></p> : <>
      <p className="result-link"><a href="/siralama">Günlük sıralamayı gör →</a></p>
      {dayEnded ? <button disabled={busy} onClick={onReconnect}>Yeni günün oyununu aç</button> : <p className="result-next">Yeni oyun 00.00’da.</p>}
    </>}
  </div>
}

export default function Game({ archiveRound }: { archiveRound?: string }) {
  const Title = archiveRound ? 'h1' : 'h2'
  const [available, setAvailable] = useState(false)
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
  const [percentileState, setPercentileState] = useState<{ roundId: string; data: RoundPercentile } | null>(null)
  const starting = useRef(false)
  const pending = useRef<{ answer: string; position: number; requestId: string } | null>(null)
  const finishing = useRef(false)
  const input = useRef<HTMLInputElement>(null)
  const composing = useRef(false)
  const current = currentQuestion(state)
  const view = penaltyView(state, { feedback, submitting: busy, uncertain })
  const hasState = state !== null
  const dayEnded = !!state?.closes_at && Date.parse(state.server_now) >= Date.parse(state.closes_at)
  const resultsReady = state?.status === 'completed' && !transition
  const percentileRoundId = resultsReady && state && !state.is_demo ? state.id : null
  const percentile = percentileRoundId && percentileState?.roundId === percentileRoundId ? percentileState.data : null
  const running = state?.status === 'in_progress'
  const playing = available && engaged && (running || transition !== null)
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
    setAvailable(connection.available)
    if (connection.available) {
      apply(connection.state, connection.elapsed)
      setEngaged(connection.state.status === 'in_progress' && connection.state.questions.some(q => q.started_at !== null))
    }
    setMessage('')
    setBusy(false)
  }, [apply])
  const connectionError = useCallback((error: unknown) => {
    setMessage(error instanceof ApiError && error.status === 401 ? error.message : 'Bağlantı kurulamadı. Yeniden deneyebilirsin.')
    setBusy(false)
  }, [])
  const reconnect = () => {
    setBusy(true)
    void loadConnection(archiveRound).then(receiveConnection).catch(connectionError)
  }
  useEffect(() => {
    let alive = true
    loadConnection(archiveRound, () => alive).then((connection) => {
      if (alive) receiveConnection(connection)
    }).catch((error: unknown) => { if (alive) connectionError(error) })
    return () => { alive = false }
  }, [receiveConnection, connectionError, archiveRound])

  useEffect(() => {
    if (!percentileRoundId) return
    let alive = true
    void request(`/api/turlar/${percentileRoundId}/yuzdelik`)
      .then((response) => {
        if (alive) setPercentileState({ roundId: percentileRoundId, data: parseRoundPercentile(response.value) })
      })
      .catch(() => {})
    return () => { alive = false }
  }, [percentileRoundId])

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
    } catch (error) { setMessage(error instanceof Error ? error.message : 'Bağlantı kurulamadı.') }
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
    setBusy(true)
    try {
      const response = await request(`/api/turlar/${latest.current.id}/cevaplar`, submitted)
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
      if (currentQuestion(latest.current)?.position !== submitted.position) return
      if (error instanceof ApiError && error.status < 500) {
        pending.current = null
        setUncertain(false)
        setMessage(error.message)
      } else {
        setUncertain(true)
        setMessage(`Yanıt alınamadı. “${submitted.answer}” gönderimini Tekrar düğmesiyle yeniden dene.`)
      }
    } finally { setBusy(false) }
  }

  if (!available) return <div className="notice"><span className="badge">{busy ? 'HAZIRLANIYOR' : 'BUGÜNÜN BEŞLİSİ'}</span>
    <p>{busy ? 'Oyun durumu yükleniyor…' : 'Bugünün oyunu henüz hazır değil.'}</p>
    {message && <p role="status">{message}</p>}
    {!busy && <button onClick={reconnect}>Yeniden kontrol et</button>}
  </div>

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
    {message && !busy && <button className="secondary" onPointerDown={event => { if (document.activeElement === input.current) event.preventDefault() }} onClick={() => void refresh().catch(() => setMessage('Bağlantı kurulamadı.'))}>Yenile</button>}</div>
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
    {resultsReady && state && <RoundSummary state={state} percentile={percentile} archiveRound={archiveRound} dayEnded={dayEnded} busy={busy} onReconnect={reconnect} />}
    </div>
    {resultsReady && state && <><ShotMap questions={state.questions} /><ShareResult key={`${state.id}:${state.revision}`} state={state} percentile={percentile}/></>}
    <details className="tier-legend"><summary>Beş gol bölgesi</summary><ol>
      {['Ortaya', 'Açığa', 'Köşeye', 'Direk dibine', 'Doksana'].map((label, index) => <li key={label}><strong>{(index + 1) * 20}</strong> · {label}</li>)}
    </ol></details>

  </section>
}
