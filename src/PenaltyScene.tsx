import { useId } from 'react'
import type { CSSProperties } from 'react'
import type { QuestionState } from '../shared/game'
import { goalGroups } from './penalty'
import type { PenaltyView } from './penalty'
import { rarityLevel } from './rarity'
import './penalty.css'

function GoalBackground() {
  const id = useId()
  return <>
    <defs>
      <linearGradient id={`${id}-night`} x2="0" y2="1"><stop stopColor="#0b1420" /><stop offset="1" stopColor="#243e50" /></linearGradient>
      <linearGradient id={`${id}-grass`} x2="0" y2="1"><stop stopColor="#193b3e" /><stop offset="1" stopColor="#102b30" /></linearGradient>
      <pattern id={`${id}-net`} width="18" height="18" patternUnits="userSpaceOnUse"><path d="M18 0H0V18" fill="none" stroke="#a0bdd3" strokeOpacity=".2" strokeWidth="1" /></pattern>
    </defs>
    <rect width="640" height="340" rx="16" fill={`url(#${id}-night)`} />
    <path d="M0 85Q320 15 640 85V170H0Z" fill="#152a3a" />
    <path d="M0 101Q320 38 640 101M0 126Q320 65 640 126M0 151Q320 91 640 151" fill="none" stroke="#7895a8" strokeOpacity=".16" strokeWidth="4" />
    <path d="M0 240H640V340H0Z" fill={`url(#${id}-grass)`} />
    <path d="M20 340L140 240M620 340L500 240M0 266H640M240 340Q320 312 400 340" fill="none" stroke="#86b6bb" strokeOpacity=".25" strokeWidth="2" />
    <path d="M46 22L160 240H12ZM594 22L480 240H628Z" fill="#f3f4f6" opacity=".025" />
    <path d="M26 18H67M573 18H614" stroke="#f3f4f6" strokeWidth="4" strokeDasharray="6 3" />
    <path d="M88 234L108 68H532L552 234Z" fill="#07111a" fillOpacity=".5" />
    <rect x="88" y="52" width="464" height="182" fill={`url(#${id}-net)`} />
    <path d="M88 234H552M108 68H532M108 68L88 52M532 68L552 52" fill="none" stroke="#a0bdd3" strokeOpacity=".35" />
    <path d="M88 235V52H552V235" fill="none" stroke="#f3f4f6" strokeWidth="5" strokeLinejoin="round" />
    <ellipse cx="320" cy="302" rx="16" ry="4" fill="#081d21" />
  </>
}

export default function PenaltyScene({ view }: { view: PenaltyView }) {
  const titleId = useId()
  const destination = view.target ?? (view.kind === 'wrong' ? { x: 602, y: 172 } : { x: 320, y: 300 })
  const moving = view.kind === 'goal' || view.kind === 'wrong'
  const ballStyle = { '--ball-x': `${destination.x}px`, '--ball-y': `${destination.y}px`,
    '--arc-x': `${(320 + destination.x) / 2}px`, '--arc-y': `${Math.min(225, destination.y - 24)}px`,
    '--ball-scale': moving ? '.6' : '1' } as CSSProperties
  const keeperStyle = { '--dive-x': view.target?.side === 'left' ? '70px' : '-70px',
    '--dive-angle': view.target?.side === 'left' ? '24deg' : '-24deg' } as CSSProperties
  const goal = view.kind === 'goal' ? view.goal : undefined
  const rarity = goal ? rarityLevel(goal.tier) : null
  return <figure className={`penalty-scene scene-${view.kind}`} data-kind={view.kind} data-tier={goal?.tier}
    style={rarity ? { '--rarity-color': rarity.color } as CSSProperties : undefined}>
    <div className="penalty-pitch">
    <svg className="scene-svg" viewBox="0 0 640 340" role="img" aria-labelledby={titleId}>
      <title id={titleId}>{`${view.position}. penaltı · ${view.title} · ${view.description}`}</title>
      <GoalBackground />
      {view.target && <circle className="goal-target" cx={view.target.x} cy={view.target.y} r="21" fill="#ffd166" fillOpacity=".18" stroke="#ffd166" strokeOpacity=".45" />}
      {moving && <path className="shot-trail" d={`M320 300Q${(320 + destination.x) / 2} ${Math.min(225, destination.y - 24)} ${destination.x} ${destination.y}`}
        fill="none" stroke={view.kind === 'goal' ? '#ffd166' : '#e0b3b8'} strokeWidth="2" strokeDasharray="4 7" opacity=".55" />}
      <g key={`${view.key}-keeper`} className="keeper" style={keeperStyle}>
        <ellipse cx="320" cy="235" rx="29" ry="5" fill="#07111a" opacity=".6" />
        <path d="M310 194L300 231M330 194L341 231" stroke="#e1e9ef" strokeWidth="10" strokeLinecap="round" />
        <path d="M302 168L282 186M338 168L358 186" stroke="#e1e9ef" strokeWidth="9" strokeLinecap="round" />
        <path d="M302 168Q320 159 338 168L333 201H307Z" fill="#d72638" />
        <circle cx="320" cy="150" r="12" fill="#c1cdd7" />
        <path d="M278 188L284 182M355 183L361 189" stroke="#ffd166" strokeWidth="9" strokeLinecap="round" />
        <path d="M315 176H325" stroke="#f3f4f6" strokeWidth="3" />
      </g>
      <g key={view.key} className="shot-ball" style={ballStyle}>
        <circle r="11" fill="#f3f4f6" stroke="#102331" strokeWidth="1" />
        <path d="M-5-3L1-7L7-1L3 6L-5 5Z" fill="#0b1420" />
      </g>
    </svg>
    {goal && rarity && <div key={`${view.key}-celebration`} className="goal-celebration" aria-hidden="true">
      <div className="goal-flash"><span>{goal.tier === 5 ? 'DOKSANA!' : 'GOOOL!'}</span><strong>+{goal.points}</strong><small>{rarity.label.toLocaleUpperCase('tr-TR')} CEVAP</small></div>
      {Array.from({ length: 8 + goal.tier * 4 }, (_, i) => <i key={i} className="goal-confetti" style={{
        '--confetti-x': `${((i * 73) % 101) - 50}vw`, '--confetti-y': `${28 + (i * 31) % 90}px`,
        '--confetti-angle': `${i * 67}deg`, '--confetti-delay': `${.45 + (i % 5) * .035}s`,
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
  return <figure className="shot-map">
    <svg viewBox="0 0 640 340" role="img" aria-labelledby={titleId}>
      <title id={titleId}>Beş penaltının kale haritası. Yalnız goller işaretlidir.</title>
      <GoalBackground />
      {goalGroups(questions).map(({ target }) => <g key={`${target.x}:${target.y}`}>
        <circle cx={target.x} cy={target.y} r="7" fill="#ffd166" stroke="#0b1420" strokeWidth="2" />
      </g>)}
    </svg>
    <figcaption>Beş penaltının haritası</figcaption>
  </figure>
}
