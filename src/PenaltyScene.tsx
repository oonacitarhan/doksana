import { useId } from 'react'
import type { CSSProperties } from 'react'
import type { QuestionState } from '../shared/game'
import { goalGroups } from './penalty'
import type { PenaltyView } from './penalty'
import { rarityLevel } from './rarity'
import PixelPitch, { PixelKeeper, PixelBall } from './PixelPitch'
import './penalty.css'

function pixelTrail(x: number, y: number) {
  const arcX = (320 + x) / 2
  const arcY = Math.min(225, y - 24)
  let path = 'M320 300'
  for (let frame = 1; frame <= 12; frame++) {
    const t = frame / 12
    const nextX = Math.round(((1 - t) ** 2 * 320 + 2 * (1 - t) * t * arcX + t ** 2 * x) / 4) * 4
    const nextY = Math.round(((1 - t) ** 2 * 300 + 2 * (1 - t) * t * arcY + t ** 2 * y) / 4) * 4
    path += `H${nextX}V${nextY}`
  }
  return path
}

export default function PenaltyScene({ view }: { view: PenaltyView }) {
  const titleId = useId()
  const destination = view.target ?? (view.kind === 'wrong' ? { x: 602, y: 172 } : { x: 320, y: 300 })
  const moving = view.kind === 'goal' || view.kind === 'wrong'
  const ballStyle = { '--ball-x': `${destination.x}px`, '--ball-y': `${destination.y}px`,
    '--arc-x': `${(320 + destination.x) / 2}px`, '--arc-y': `${Math.min(225, destination.y - 24)}px`,
    '--ball-scale': moving ? '.6' : '1' } as CSSProperties
  const keeperSide = view.target?.side === 'left' ? 'right' : 'left'
  const keeperStyle = { '--dive-x': keeperSide === 'right' ? '70px' : '-70px' } as CSSProperties
  const goal = view.kind === 'goal' ? view.goal : undefined
  const rarity = goal ? rarityLevel(goal.tier) : null
  return <figure className={`penalty-scene pixel-scene scene-${view.kind}`} data-kind={view.kind} data-tier={goal?.tier}
    style={rarity ? { '--rarity-color': rarity.color } as CSSProperties : undefined}>
    <div className="penalty-pitch">
    <svg className="scene-svg" shapeRendering="crispEdges" viewBox="0 0 640 340" role="img" aria-labelledby={titleId}>
      <title id={titleId}>{`${view.position}. penaltı · ${view.title} · ${view.description}`}</title>
      <PixelPitch />
      {view.target && <path className="goal-target" transform={`translate(${view.target.x} ${view.target.y})`}
        d="M-20-8v-12h12M8-20h12v12M20 8v12H8M-8 20h-12V8" fill="none" stroke="#ffd166" strokeWidth="4" />}
      {moving && <path className="shot-trail" d={pixelTrail(destination.x, destination.y)}
        fill="none" stroke={view.kind === 'goal' ? '#ffd166' : '#e0b3b8'} strokeWidth="4" strokeDasharray="4 12" opacity=".5" />}
      <g key={`${view.key}-keeper`} className="keeper" style={keeperStyle}>
        <PixelKeeper side={keeperSide} />
      </g>
      <g key={view.key} className="shot-ball" style={ballStyle}>
        <PixelBall />
      </g>
    </svg>
    {goal && rarity && <div key={`${view.key}-celebration`} className="goal-celebration" aria-hidden="true">
      <div className="goal-flash"><span>{goal.tier === 5 ? 'DOKSANA!' : 'GOOOL!'}</span><strong>+{goal.points}</strong><small>{rarity.label.toLocaleUpperCase('tr-TR')} CEVAP</small></div>
      {Array.from({ length: 8 + goal.tier * 4 }, (_, i) => <i key={i} className="goal-confetti" style={{
        '--confetti-x': `${((i * 73) % 101) - 50}vw`, '--confetti-y': `${28 + (i * 31) % 90}px`,
        '--confetti-angle': `${(i % 4) * 90}deg`, '--confetti-delay': `${.45 + (i % 5) * .035}s`,
      } as CSSProperties} />)}
    </div>}
    </div>
    <figcaption className="shot-caption" role="status" aria-live="polite" aria-atomic="true">
      <span className="shot-number">{view.position}. PENALTI</span>
      {goal && rarity ? <>
        <div className="goal-summary"><div><p className="shot-verdict">{view.title}</p><p className="goal-rarity">{rarity.label} cevap</p></div>
          <p key={`${view.key}-points`} className="goal-points"><strong>+{goal.points}</strong><span>puan</span></p>
        </div>
        <p className="shot-description shot-answer" title={goal.answer}>{goal.answer}</p>
        <div className="rarity-meter" aria-label={`${rarity.label}, ${goal.points} puan`}>{[1, 2, 3, 4, 5].map(tier => <span key={tier} data-lit={tier <= goal.tier} />)}</div>
      </> : <><p className="shot-verdict">{view.title}</p>{view.description && <p className="shot-description">{view.description}</p>}</>}
    </figcaption>
  </figure>
}

export function ShotMap({ questions }: { questions: QuestionState[] }) {
  const titleId = useId()
  return <figure className="shot-map pixel-scene">
    <svg shapeRendering="crispEdges" viewBox="0 0 640 340" role="img" aria-labelledby={titleId}>
      <title id={titleId}>Beş penaltının kale haritası. Yalnız goller işaretlidir.</title>
      <PixelPitch />
      {goalGroups(questions).map(({ target }) => <g key={`${target.x}:${target.y}`}>
        <rect x={target.x - 6} y={target.y - 6} width="12" height="12" fill="#ffd166" stroke="#0b1420" strokeWidth="4" />
      </g>)}
    </svg>
    <figcaption>Beş penaltının haritası</figcaption>
  </figure>
}
