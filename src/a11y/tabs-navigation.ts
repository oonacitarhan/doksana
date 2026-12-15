export interface TabItem<T extends string = string> {
  id: T
  label: string
  disabled?: boolean
}

export function resolveTabKey<T extends string>(
  tabs: readonly TabItem<T>[],
  currentId: T,
  key: string,
  allDisabled = false,
): T | null {
  if (allDisabled) return null
  const enabled = tabs.filter((tab) => !tab.disabled)
  if (enabled.length === 0) return null
  const currentIndex = enabled.findIndex((tab) => tab.id === currentId)

  if (key === 'Home') return enabled[0].id
  if (key === 'End') return enabled[enabled.length - 1].id
  if (key === 'ArrowRight') {
    const nextIndex = currentIndex === -1 ? 0 : (currentIndex + 1) % enabled.length
    return enabled[nextIndex].id
  }
  if (key === 'ArrowLeft') {
    const prevIndex = currentIndex === -1 ? enabled.length - 1 : (currentIndex - 1 + enabled.length) % enabled.length
    return enabled[prevIndex].id
  }
  return null
}
