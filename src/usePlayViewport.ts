import { useLayoutEffect, useRef } from 'react'

/** Mobil oyun alanını klavye üstündeki gerçek görünür alana bağlar. */
export function usePlayViewport(active: boolean) {
  const panel = useRef<HTMLElement>(null)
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
  return panel
}
