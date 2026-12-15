import { useEffect, useRef, useState } from 'react'
import type { CSSProperties } from 'react'
import { createPortal } from 'react-dom'
import { ApiError } from './api'
import type { RoundAnswerReveal } from '../shared/game'
import { rarityLevels } from './rarity'
import { fetchRoundAnswers, getCachedRoundAnswers, handleDialogKeyDown } from './answerSheet'
import './answer-sheet.css'

const descendingRarity = [...rarityLevels].reverse()

export interface AnswerSheetDialogProps {
  roundId: string
  initialPosition: number
  onClose: () => void
  onReturnFocus?: () => void
  initialReveal?: RoundAnswerReveal | null
}

export default function AnswerSheetDialog({
  roundId,
  initialPosition,
  onClose,
  onReturnFocus,
  initialReveal,
}: AnswerSheetDialogProps) {
  const [position, setPosition] = useState(initialPosition)
  const [fetchedReveal, setFetchedReveal] = useState<RoundAnswerReveal | null>(null)
  const [error, setError] = useState('')
  const [attempt, setAttempt] = useState(0)
  const dialogRef = useRef<HTMLDivElement>(null)
  const closeButtonRef = useRef<HTMLButtonElement>(null)
  const returnFocusRef = useRef(onReturnFocus)

  const reveal = initialReveal ?? getCachedRoundAnswers(roundId) ?? fetchedReveal
  const loading = !reveal && !error

  useEffect(() => {
    returnFocusRef.current = onReturnFocus
  }, [onReturnFocus])

  useEffect(() => {
    if (initialReveal || getCachedRoundAnswers(roundId)) return
    let alive = true
    fetchRoundAnswers(roundId)
      .then((data) => {
        if (!alive) return
        setFetchedReveal(data)
        setError('')
      })
      .catch((err: unknown) => {
        if (!alive) return
        setError(
          err instanceof ApiError
            ? err.message
            : 'Cevap havuzu yüklenemedi. Yeniden deneyebilirsin.',
        )
      })
    return () => {
      alive = false
    }
  }, [roundId, initialReveal, attempt])

  useEffect(() => {
    const previousOverflow = document.body.style.overflow
    document.body.style.overflow = 'hidden'
    closeButtonRef.current?.focus({ preventScroll: true })

    const onKeyDown = (event: KeyboardEvent) => {
      handleDialogKeyDown(event, dialogRef.current, document.activeElement, onClose)
    }

    document.addEventListener('keydown', onKeyDown)
    return () => {
      document.removeEventListener('keydown', onKeyDown)
      document.body.style.overflow = previousOverflow
      returnFocusRef.current?.()
    }
  }, [onClose])

  const activeQuestion = reveal?.questions.find((q) => q.position === position) ?? reveal?.questions[0] ?? null

  const content = (
    <div
      className="answer-sheet-backdrop"
      onClick={(event) => {
        if (event.target === event.currentTarget) onClose()
      }}
    >
      <div
        ref={dialogRef}
        className="answer-sheet-dialog"
        role="dialog"
        aria-modal="true"
        aria-labelledby="answer-sheet-title"
        tabIndex={-1}
      >
        <div className="answer-sheet-header">
          <div>
            <span className="badge">CEVAP HAVUZU</span>
            <h2 id="answer-sheet-title">
              {activeQuestion ? `${activeQuestion.position}. soru` : 'Cevap havuzu'}
            </h2>
          </div>
          <button
            ref={closeButtonRef}
            type="button"
            className="answer-sheet-close"
            aria-label="Cevap havuzunu kapat"
            onClick={onClose}
          >
            Kapat
          </button>
        </div>

        {reveal && (
          <nav className="answer-sheet-tabs" aria-label="Soru seçimi">
            {reveal.questions.map((q) => (
              <button
                key={q.position}
                type="button"
                className={q.position === activeQuestion?.position ? 'is-active' : undefined}
                aria-pressed={q.position === activeQuestion?.position}
                onClick={() => setPosition(q.position)}
              >
                {q.position}. soru
              </button>
            ))}
          </nav>
        )}

        <div className="answer-sheet-body">
          {loading && <p className="answer-sheet-status" role="status">Cevap havuzu yükleniyor…</p>}

          {!loading && error && (
            <div className="answer-sheet-error" role="alert">
              <p>{error}</p>
              <button
                type="button"
                className="secondary"
                onClick={() => {
                  setError('')
                  setAttempt((n) => n + 1)
                }}
              >
                Tekrar dene
              </button>
            </div>
          )}

          {!loading && !error && reveal && activeQuestion && (
            <>
              <p className="answer-sheet-prompt">{activeQuestion.prompt}</p>
              <p className="answer-sheet-player-summary">
                {activeQuestion.player_answer
                  ? `Senin cevabın: ${activeQuestion.player_answer} (${(activeQuestion.player_tier ?? 0) * 20} puan)`
                  : 'Senin cevabın: Süre doldu (0 puan)'}
              </p>

              <div className="answer-tier-list">
                {descendingRarity.map((level) => {
                  const tierAnswers = activeQuestion.answers.filter((item) => item.tier === level.tier)
                  const isLockedTopTier = level.tier === 5 && reveal.top_tier_locked
                  if (!isLockedTopTier && tierAnswers.length === 0) return null
                  if (isLockedTopTier && activeQuestion.top_tier_count === 0 && tierAnswers.length === 0) return null
                  const hiddenCount = isLockedTopTier
                    ? Math.max(0, activeQuestion.top_tier_count - tierAnswers.length)
                    : 0
                  const displayCount = isLockedTopTier ? activeQuestion.top_tier_count : tierAnswers.length

                  return (
                    <section
                      key={level.tier}
                      className="answer-tier-group"
                      style={{ '--tier-color': level.color } as CSSProperties}
                      data-tier={level.tier}
                      data-locked={isLockedTopTier ? 'true' : undefined}
                    >
                      <header className="answer-tier-heading">
                        <strong>{level.points} puan</strong>
                        <span>{level.label}</span>
                        <small>{displayCount} cevap</small>
                      </header>

                      {tierAnswers.length > 0 && (
                        <ul className="answer-chip-list">
                          {tierAnswers.map((item) => (
                            <li
                              key={item.display_name}
                              className={item.player_answer ? 'answer-chip is-player' : 'answer-chip'}
                              data-player-answer={item.player_answer ? 'true' : undefined}
                            >
                              <span>{item.display_name}</span>
                              {item.player_answer && <span className="answer-player-tag">Senin cevabın</span>}
                            </li>
                          ))}
                        </ul>
                      )}

                      {isLockedTopTier && hiddenCount > 0 && (
                        <p className="answer-lock-notice" role="note">
                          {tierAnswers.length > 0
                            ? `Diğer ${hiddenCount} adet 100 puanlık cevap 00.00’da (İstanbul) açılır.`
                            : `${hiddenCount} adet 100 puanlık cevap 00.00’da (İstanbul) açılır.`}
                        </p>
                      )}

                      {isLockedTopTier && hiddenCount === 0 && tierAnswers.length > 0 && (
                        <p className="answer-lock-notice is-complete">
                          Bu sorudaki tüm 100 puanlık cevapları buldun.
                        </p>
                      )}
                    </section>
                  )
                })}
              </div>
            </>
          )}
        </div>
      </div>
    </div>
  )

  return typeof document !== 'undefined' ? createPortal(content, document.body) : content
}
