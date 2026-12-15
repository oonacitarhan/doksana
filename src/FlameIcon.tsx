import { FLAME_PATH } from './streak'

export function FlameIcon({ size = 16, className = 'flame-icon' }: { size?: number; className?: string }) {
  return (
    <svg aria-hidden="true" className={className} width={size} height={size} viewBox="0 0 24 24" fill="currentColor">
      <path d={FLAME_PATH} />
    </svg>
  )
}
