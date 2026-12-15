import { useId, useRef } from 'react'
import type { KeyboardEvent, ReactNode } from 'react'
import { resolveTabKey } from './tabs-navigation'
import type { TabItem } from './tabs-navigation'

export interface TabsProps<T extends string> {
  label: string
  tabs: readonly TabItem<T>[]
  active: T
  onChange: (id: T) => void
  disabled?: boolean
  className?: string
  panelClassName?: string
  children: ReactNode
}

export default function Tabs<T extends string>({
  label,
  tabs,
  active,
  onChange,
  disabled = false,
  className,
  panelClassName,
  children,
}: TabsProps<T>) {
  const baseId = useId()
  const buttonRefs = useRef<Partial<Record<T, HTMLButtonElement | null>>>({})
  const panelId = `${baseId}-panel`
  const activeTabId = `${baseId}-tab-${active}`

  function handleKeyDown(event: KeyboardEvent<HTMLButtonElement>, currentId: T) {
    const nextId = resolveTabKey(tabs, currentId, event.key, disabled)
    if (!nextId) return
    event.preventDefault()
    if (nextId !== active) onChange(nextId)
    buttonRefs.current[nextId]?.focus()
  }

  return (
    <>
      <div role="tablist" aria-label={label} className={className}>
        {tabs.map((tab) => {
          const isSelected = tab.id === active
          const isDisabled = disabled || Boolean(tab.disabled)
          const tabId = `${baseId}-tab-${tab.id}`
          return (
            <button
              key={tab.id}
              ref={(node) => {
                buttonRefs.current[tab.id] = node
              }}
              type="button"
              role="tab"
              id={tabId}
              aria-selected={isSelected}
              aria-controls={panelId}
              tabIndex={isSelected ? 0 : -1}
              disabled={isDisabled}
              onClick={() => {
                if (!isDisabled) onChange(tab.id)
              }}
              onKeyDown={(event) => handleKeyDown(event, tab.id)}
            >
              {tab.label}
            </button>
          )
        })}
      </div>
      <div role="tabpanel" id={panelId} aria-labelledby={activeTabId} className={panelClassName}>
        {children}
      </div>
    </>
  )
}
