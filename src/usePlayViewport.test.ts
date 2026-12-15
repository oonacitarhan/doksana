import { describe, expect, it, vi } from 'vitest'
import { bindPlayEscape, MOBILE_PLAY_MEDIA, type PlayEscapeTarget } from './usePlayViewport'

function createTarget(matches = true) {
  let listener: ((event: KeyboardEvent) => void) | null = null
  const addEventListener = vi.fn((_type: 'keydown', fn: (event: KeyboardEvent) => void) => {
    listener = fn
  })
  const removeEventListener = vi.fn((_type: 'keydown', fn: (event: KeyboardEvent) => void) => {
    if (listener === fn) listener = null
  })
  const matchMedia = vi.fn((query: string) => ({ matches: query === MOBILE_PLAY_MEDIA ? matches : false }))
  const target: PlayEscapeTarget = { addEventListener, removeEventListener, matchMedia }
  const dispatch = (overrides: Partial<KeyboardEvent> = {}) => {
    const preventDefault = vi.fn()
    const event = {
      key: 'Escape',
      isComposing: false,
      defaultPrevented: false,
      preventDefault,
      ...overrides,
    } as unknown as KeyboardEvent
    listener?.(event)
    return { event, preventDefault }
  }
  return { target, addEventListener, removeEventListener, matchMedia, dispatch }
}

describe('usePlayViewport Escape çıkışı', () => {
  it('dar ekranda Escape tuşunda varsayılan temizlemeyi engelleyip çıkış geri çağrısını çalıştırır', () => {
    const { target, dispatch, matchMedia } = createTarget(true)
    const onExit = vi.fn()
    const cleanup = bindPlayEscape(target, onExit)

    const { preventDefault } = dispatch({ key: 'Escape' })
    expect(matchMedia).toHaveBeenCalledWith(MOBILE_PLAY_MEDIA)
    expect(preventDefault).toHaveBeenCalledTimes(1)
    expect(onExit).toHaveBeenCalledTimes(1)

    cleanup()
  })

  it('IME birleştirme veya önceden engellenmiş Escape olaylarını yok sayar', () => {
    const { target, dispatch } = createTarget(true)
    const onExit = vi.fn()
    const cleanup = bindPlayEscape(target, onExit)

    const composing = dispatch({ key: 'Escape', isComposing: true })
    const prevented = dispatch({ key: 'Escape', defaultPrevented: true })
    const otherKey = dispatch({ key: 'Enter' })

    expect(composing.preventDefault).not.toHaveBeenCalled()
    expect(prevented.preventDefault).not.toHaveBeenCalled()
    expect(otherKey.preventDefault).not.toHaveBeenCalled()
    expect(onExit).not.toHaveBeenCalled()

    cleanup()
  })

  it('700px üstü masaüstü görünümde Escape ile tam ekran çıkışını tetiklemez', () => {
    const { target, dispatch } = createTarget(false)
    const onExit = vi.fn()
    const cleanup = bindPlayEscape(target, onExit)

    const { preventDefault } = dispatch({ key: 'Escape' })
    expect(preventDefault).not.toHaveBeenCalled()
    expect(onExit).not.toHaveBeenCalled()

    cleanup()
  })

  it('temizleme sonrasında keydown dinleyicisini kaldırır', () => {
    const { target, dispatch, removeEventListener } = createTarget(true)
    const onExit = vi.fn()
    const cleanup = bindPlayEscape(target, onExit)

    cleanup()
    expect(removeEventListener).toHaveBeenCalledTimes(1)
    dispatch({ key: 'Escape' })
    expect(onExit).not.toHaveBeenCalled()
  })
})
