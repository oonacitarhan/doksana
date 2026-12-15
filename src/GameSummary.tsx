import { useEffect, useRef, useState } from 'react'
import type { CSSProperties, PointerEvent } from 'react'
import type { QuestionState } from '../shared/game'
import { rarityLevel } from './rarity'

interface QuestionScopeProps {
  scopeNote: string
  expanded: boolean
  onToggle: () => void
  onPreserveFocus?: (event: PointerEvent<HTMLButtonElement>) => void
}

const LONG_SCOPE_THRESHOLD = 80

export function QuestionScope({ scopeNote, expanded, onToggle, onPreserveFocus }: QuestionScopeProps) {
  const textRef = useRef<HTMLParagraphElement>(null)
  const [overflows, setOverflows] = useState(false)

  useEffect(() => {
    const element = textRef.current
    if (!element || expanded) return
    const measure = () => {
      setOverflows(element.scrollHeight > element.clientHeight + 1)
    }
    measure()
    if (typeof ResizeObserver === 'undefined') return
    const observer = new ResizeObserver(measure)
    observer.observe(element)
    return () => observer.disconnect()
  }, [scopeNote, expanded])

  const trimmed = scopeNote.trim()
  if (!trimmed) return null
  const showToggle = expanded || overflows || trimmed.length > LONG_SCOPE_THRESHOLD

  return (
    <div className="question-scope" data-expanded={expanded}>
      <p ref={textRef} id="question-scope-note" className="question-scope-text">
        {trimmed}
      </p>
      {showToggle && (
        <button
          type="button"
          className="scope-toggle"
          aria-expanded={expanded}
          aria-controls="question-scope-note"
          onPointerDown={onPreserveFocus}
          onClick={onToggle}
        >
          {expanded ? 'Daha az göster' : 'Kapsamı gör'}
        </button>
      )}
    </div>
  )
}

export function RoundResultList({ questions }: { questions: QuestionState[] }) {
  return (
    <ul className="result-list">
      {questions.map((q) => {
        const goalRarity = q.status === 'goal' && q.tier !== null ? rarityLevel(q.tier) : null
        const samples = q.sample_answers ?? []
        const rareSamples = samples.filter((item) => item.tier >= 4)
        const revealed = q.status === 'expired' ? samples : (rareSamples.length > 0 ? rareSamples : samples)

        return (
          <li
            key={q.position}
            className={`result-card ${q.status === 'goal' ? 'is-goal' : 'is-expired'}`}
            style={goalRarity ? ({ '--rarity-color': goalRarity.color } as CSSProperties) : undefined}
          >
            <div className="result-card-head">
              <span className="result-card-position">{q.position}. soru</span>
              <div className="result-card-meta">
                {goalRarity && <span className="result-tier">{goalRarity.label}</span>}
                <strong className="result-points">{q.points} puan</strong>
              </div>
            </div>
            <p className={`result-prompt${q.prompt ? '' : ' is-unstarted'}`}>
              {q.prompt ?? 'Soru başlatılmadan gün kapandı.'}
            </p>
            {q.scope_note && q.scope_note.trim() && (
              <p className="result-scope">{q.scope_note}</p>
            )}
            <p className={`result-answer${q.answer ? '' : ' is-missed'}`}>
              {q.answer ? <>Cevabın: <strong>{q.answer}</strong></> : 'Süre doldu'}
            </p>
            {revealed.length > 0 && (
              <div className="result-samples">
                <span className="result-samples-label">
                  {q.status === 'expired' ? 'Geçerli örnek cevaplar' : 'Nadir örnekler'}
                </span>
                <ul className="sample-answer-list">
                  {revealed.map((sample) => {
                    const level = rarityLevel(sample.tier)
                    return (
                      <li
                        key={`${sample.display_name}-${sample.tier}`}
                        className="sample-answer"
                        style={{ '--sample-color': level.color } as CSSProperties}
                      >
                        <span className="sample-name">{sample.display_name}</span>
                        <span className="sample-tier">{level.label}</span>
                      </li>
                    )
                  })}
                </ul>
              </div>
            )}
          </li>
        )
      })}
    </ul>
  )
}
