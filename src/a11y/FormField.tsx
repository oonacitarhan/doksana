import { useId } from 'react'
import type { ReactNode } from 'react'
import LiveMessage from './LiveMessage'
import './a11y.css'

export interface FormFieldControlProps {
  id: string
  'aria-describedby'?: string
  'aria-invalid'?: true
  'aria-required'?: true
}

export interface FormFieldProps {
  id?: string
  label: string
  help?: string
  helpId?: string
  error?: string
  errorId?: string
  invalid?: boolean
  required?: boolean
  className?: string
  children: (controlProps: FormFieldControlProps) => ReactNode
}

export default function FormField({
  id,
  label,
  help,
  helpId,
  error,
  errorId,
  invalid = false,
  required = false,
  className,
  children,
}: FormFieldProps) {
  const generatedId = useId()
  const inputId = id ?? `${generatedId}-control`
  const resolvedHelpId = helpId ?? `${inputId}-help`
  const resolvedErrorId = errorId ?? `${inputId}-error`
  const hasError = Boolean(error)
  const isInvalid = invalid || hasError
  const describedBy = [help ? resolvedHelpId : '', hasError ? resolvedErrorId : ''].filter(Boolean).join(' ') || undefined

  const controlProps: FormFieldControlProps = {
    id: inputId,
    ...(describedBy ? { 'aria-describedby': describedBy } : {}),
    ...(isInvalid ? { 'aria-invalid': true } : {}),
    ...(required ? { 'aria-required': true } : {}),
  }

  return (
    <div className={className ? `a11y-field ${className}` : 'a11y-field'}>
      <label htmlFor={inputId}>{label}</label>
      {children(controlProps)}
      {help && (
        <p id={resolvedHelpId} className="a11y-help">
          {help}
        </p>
      )}
      {error !== undefined && <LiveMessage id={resolvedErrorId} kind="error" message={error} />}
    </div>
  )
}
