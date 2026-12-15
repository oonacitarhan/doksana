import { useId } from 'react'
import type { CSSProperties } from 'react'
import type { QuestionState } from '../shared/game'
import { shotMapMarkers } from './penalty'
import type { PenaltyView } from './penalty'
import { rarityLevel } from './rarity'
import PixelPitch, { PixelKeeper, PixelBall } from './PixelPitch'
import './penalty.css'

function shotFrames(x: number, y: number) {
  const arcX = (320 + x) / 2
  const arcY = Math.min(225, y - 24)
  const frames = []
  for (let frame = 1; frame <= 12; frame++) {
    const t = frame / 12
    const nextX = Math.round(((1 - t) ** 2 * 320 + 2 * (1 - t) * t * arcX + t ** 2 * x) / 4) * 4
    const nextY = Math.round(((1 - t) ** 2 * 272 + 2 * (1 - t) * t * arcY + t ** 2 * y) / 4) * 4
    frames.push({ x: frame === 12 ? x : nextX, y: frame === 12 ? y : nextY, scale: 1 - .4 * t })
  }
  return frames
}

export default function PenaltyScene({ view }: { view: PenaltyView }) {
  const titleId = useId()
  const destination = view.target
    ?? (view.kind === 'wrong' ? (view.miss ? { x: view.miss.x, y: view.miss.y } : { x: 602, y: 172 }) : { x: 320, y: 272 })
  const moving = view.kind === 'goal' || view.kind === 'wrong'
  const frames = moving ? shotFrames(destination.x, destination.y) : []
  const ballStyle = { '--ball-x': `${destination.x}px`, '--ball-y': `${destination.y}px`,
    '--ball-scale': moving ? '.6' : '1',
    ...Object.fromEntries(frames.map((frame, index) => [`--flight-${index + 1}`, `translate(${frame.x}px,${frame.y}px) scale(${frame.scale})`])),
  } as CSSProperties
  const keeperSide = view.kind === 'wrong' && view.miss?.keeperSide
    ? view.miss.keeperSide
    : view.target?.side === 'left' ? 'right' : 'left'
  const keeperStyle = { '--dive-x': keeperSide === 'right' ? '96px' : '-96px' } as CSSProperties
  const goal = view.kind === 'goal' ? view.goal : undefined
  const rarity = goal ? rarityLevel(goal.tier) : null
  return <figure className={`penalty-scene pixel-scene scene-${view.kind}`} data-kind={view.kind} data-tier={goal?.tier} data-miss={view.miss?.kind}
    style={rarity ? { '--rarity-color': rarity.color } as CSSProperties : undefined}>
    <div className="penalty-pitch">
    <svg className="scene-svg" preserveAspectRatio="xMidYMid slice" shapeRendering="crispEdges" viewBox="0 0 640 340" role="img" aria-labelledby={titleId}>
      <title id={titleId}>{`${view.position}. penaltı · ${view.title} · ${view.description}`}</title>
      <PixelPitch />
      {view.target && <path className="goal-target" transform={`translate(${view.target.x} ${view.target.y})`}
        d="M-20-8v-12h12M8-20h12v12M20 8v12H8M-8 20h-12V8" fill="none" stroke="#ffd166" strokeWidth="4" />}
      {moving && <path className="shot-trail" d={'M320 272' + frames.map(frame => `H${frame.x}V${frame.y}`).join('')}
        fill="none" stroke={view.kind === 'goal' ? '#ffd166' : '#e0b3b8'} strokeWidth="4" strokeDasharray="4 12" opacity=".5" />}
      <path key={`${view.key}-shadow`} className="keeper-shadow" style={keeperStyle} d="M284 236h72v4h-72z" fill="#0b2630" />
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
    <figcaption className={`shot-caption${['ready', 'active', 'pending'].includes(view.kind) ? ' sr-only' : ''}`} role="status" aria-live="polite" aria-atomic="true">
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
  const markers = shotMapMarkers(questions)
  return <figure className="shot-map pixel-scene">
    <svg shapeRendering="crispEdges" viewBox="0 0 640 340" role="img" aria-labelledby={titleId}>
      <title id={titleId}>{`Beş penaltının kale haritası. ${markers.length} gol; her gol ayrı bir nokta.`}</title>
      <PixelPitch />
      {markers.map(({ target, position, x, y }) => <g key={position} className="shot-map-marker" data-position={position}>
        <title>{`${position}. penaltı: ${target.label}, ${target.side === 'left' ? 'sol' : 'sağ'}.`}</title>
        <rect x={x - 7} y={y - 7} width="14" height="14" fill="#ffd166" stroke="#0b1420" strokeWidth="4" />
      </g>)}
    </svg>
    <figcaption>Beş penaltının haritası · Her gol ayrı bir nokta</figcaption>
  </figure>
}
