import { useEffect, useLayoutEffect, useRef } from 'react'

export const MOBILE_PLAY_MEDIA = '(max-width: 700px)'

export interface PlayEscapeTarget {
  addEventListener: (type: 'keydown', listener: (event: KeyboardEvent) => void) => void
  removeEventListener: (type: 'keydown', listener: (event: KeyboardEvent) => void) => void
  matchMedia?: (query: string) => { matches: boolean }
}

/** Dar ekrandaki tam ekran oyun modundan Escape ile güvenli çıkış bağlar. */
export function bindPlayEscape(target: PlayEscapeTarget, onExit: () => void) {
  const onKeyDown = (event: KeyboardEvent) => {
    if (event.key !== 'Escape' || event.isComposing || event.defaultPrevented) return
    if (target.matchMedia && !target.matchMedia(MOBILE_PLAY_MEDIA).matches) return
    event.preventDefault()
    onExit()
  }
  target.addEventListener('keydown', onKeyDown)
  return () => { target.removeEventListener('keydown', onKeyDown) }
}

/** Mobil oyun alanını klavye üstündeki gerçek görünür alana bağlar. */
export function usePlayViewport(active: boolean, onExit?: () => void) {
  const panel = useRef<HTMLElement>(null)
  const exitRef = useRef(onExit)
  const hasExit = onExit !== undefined

  useLayoutEffect(() => {
    exitRef.current = onExit
  }, [onExit])

  useLayoutEffect(() => {
    const element = panel.current
    if (!active || !element) return
    const viewport = window.visualViewport
    let frame = 0
    const update = () => {
      const height = viewport?.height ?? window.innerHeight
      element.style.setProperty('--play-height', `${height}px`)
      element.style.setProperty('--play-top', `${viewport?.offsetTop ?? 0}px`)
      element.dataset.compactHeight = String(height < 440)
      element.dataset.tightHeight = String(height < 350)
      element.dataset.keyboardOpen = String(window.innerHeight - height > 100)
    }
    const schedule = () => {
      if (frame) return
      frame = window.requestAnimationFrame(() => { frame = 0; update() })
    }
    document.documentElement.classList.add('game-focused')
    update()
    viewport?.addEventListener('resize', schedule)
    viewport?.addEventListener('scroll', schedule)
    window.addEventListener('resize', schedule)
    return () => {
      window.cancelAnimationFrame(frame)
      viewport?.removeEventListener('resize', schedule)
      viewport?.removeEventListener('scroll', schedule)
      window.removeEventListener('resize', schedule)
      document.documentElement.classList.remove('game-focused')
      element.style.removeProperty('--play-height')
      element.style.removeProperty('--play-top')
      delete element.dataset.compactHeight
      delete element.dataset.tightHeight
      delete element.dataset.keyboardOpen
    }
  }, [active])

  useEffect(() => {
    if (!active || !hasExit) return
    return bindPlayEscape(window, () => exitRef.current?.())
  }, [active, hasExit])

  return panel
}
