import './a11y.css'

export interface LiveMessageProps {
  id?: string
  kind?: 'status' | 'error'
  message: string
  className?: string
}

export default function LiveMessage({ id, kind = 'status', message, className }: LiveMessageProps) {
  const role = kind === 'error' ? 'alert' : 'status'
  const classes = ['a11y-live', kind === 'error' ? 'a11y-live-error' : '', className ?? ''].filter(Boolean).join(' ')
  return (
    <p id={id} role={role} className={classes} data-empty={!message || undefined}>
      {message}
    </p>
  )
}
