import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest'
import type { ReactElement, ReactNode } from 'react'

type EffectRecord = { deps: unknown[] | undefined; cleanup?: () => void }
type MockRef<T> = { current: T }

const runtime = vi.hoisted(() => {
  let cursor = 0
  let hooks: unknown[] = []
  let effects: Map<number, EffectRecord> = new Map()
  let pendingEffects: Array<{ index: number; create: () => void | (() => void); deps: unknown[] | undefined }> = []
  let dirty = false
  return {
    reset() {
      for (const record of effects.values()) record.cleanup?.()
      cursor = 0
      hooks = []
      effects = new Map()
      pendingEffects = []
      dirty = false
    },
    beginRender() {
      cursor = 0
      pendingEffects = []
      dirty = false
    },
    isDirty() { return dirty },
    flushEffects() {
      const batch = pendingEffects
      pendingEffects = []
      for (const { index, create, deps } of batch) {
        const previous = effects.get(index)
        const changed = !previous || !deps || !previous.deps
          || deps.length !== previous.deps.length
          || deps.some((dep, i) => !Object.is(dep, previous.deps?.[i]))
        if (!changed) continue
        previous?.cleanup?.()
        const cleanup = create()
        effects.set(index, { deps, cleanup: typeof cleanup === 'function' ? cleanup : undefined })
      }
    },
    useState<T>(initial: T | (() => T)): [T, (next: T | ((prev: T) => T)) => void] {
      const index = cursor++
      if (index >= hooks.length) hooks[index] = typeof initial === 'function' ? (initial as () => T)() : initial
      const setState = (next: T | ((prev: T) => T)) => {
        const prev = hooks[index] as T
        const value = typeof next === 'function' ? (next as (p: T) => T)(prev) : next
        if (!Object.is(prev, value)) {
          hooks[index] = value
          dirty = true
        }
      }
      return [hooks[index] as T, setState]
    },
    useRef<T>(initial: T): MockRef<T> {
      const index = cursor++
      if (index >= hooks.length) hooks[index] = { current: initial }
      return hooks[index] as MockRef<T>
    },
    useCallback<T>(fn: T, deps?: unknown[]): T {
      const index = cursor++
      const previous = hooks[index] as { fn: T; deps: unknown[] | undefined } | undefined
      const same = previous && deps && previous.deps
        && deps.length === previous.deps.length
        && deps.every((dep, i) => Object.is(dep, previous.deps?.[i]))
      if (same) return previous.fn
      hooks[index] = { fn, deps }
      return fn
    },
    useEffect(create: () => void | (() => void), deps?: unknown[]) {
      const index = cursor++
      pendingEffects.push({ index, create, deps })
    },
    useLayoutEffect(create: () => void | (() => void), deps?: unknown[]) {
      const index = cursor++
      pendingEffects.push({ index, create, deps })
    },
  }
})

vi.mock('react', async () => {
  const actual = await vi.importActual<typeof import('react')>('react')
  return {
    ...actual,
    useState: runtime.useState,
    useRef: runtime.useRef,
    useCallback: runtime.useCallback,
    useEffect: runtime.useEffect,
    useLayoutEffect: runtime.useLayoutEffect,
  }
})

import Game from './Game'
import type { GameState } from '../shared/game'

type ElementProps = Record<string, unknown> & { children?: ReactNode }

function isElement(node: unknown): node is ReactElement<ElementProps> {
  return typeof node === 'object' && node !== null && 'type' in node && 'props' in node
}

function walk(node: ReactNode, visitor: (el: ReactElement<ElementProps>) => void) {
  if (Array.isArray(node)) {
    for (const child of node) walk(child, visitor)
    return
  }
  if (!isElement(node)) return
  visitor(node)
  walk(node.props.children, visitor)
}

function textOf(node: ReactNode): string {
  if (typeof node === 'string' || typeof node === 'number') return String(node)
  if (Array.isArray(node)) return node.map(textOf).join('')
  if (isElement(node)) return textOf(node.props.children)
  return ''
}

function findElement(tree: ReactNode, predicate: (el: ReactElement<ElementProps>) => boolean): ReactElement<ElementProps> | null {
  let found: ReactElement<ElementProps> | null = null
  walk(tree, (el) => { if (!found && predicate(el)) found = el })
  return found
}

function activeRound(): GameState {
  return {
    id: '11111111-1111-4111-8111-111111111111',
    publication_id: '22222222-2222-4222-8222-222222222222',
    publication_revision: 1,
    scoring_version: 'v1',
    is_demo: false,
    play_date: '2026-12-15',
    opens_at: '2026-12-14T21:00:00.000Z',
    closes_at: '2026-12-15T21:00:00.000Z',
    server_now: '2026-12-15T09:00:00.000Z',
    mode: 'official',
    status: 'in_progress',
    total_points: 0,
    completed_at: null,
    revision: 1,
    questions: [
      {
        position: 1,
        status: 'active',
        prompt: 'Süper Lig tarihinde 100 gol barajını aşan bir futbolcu yaz.',
        scope_note: null,
        started_at: '2026-12-15T08:59:55.000Z',
        deadline: '2026-12-15T09:00:25.000Z',
        points: 0,
        revision: 1,
        answer: null,
        tier: null,
        side: null,
      },
      ...[2, 3, 4, 5].map((position) => ({
        position,
        status: 'ready' as const,
        prompt: null,
        scope_note: null,
        started_at: null,
        deadline: null,
        points: 0,
        revision: 0,
        answer: null,
        tier: null,
        side: null,
      })),
    ],
  }
}

function mountGame() {
  const inputDom = { value: '', focus: vi.fn(), blur: vi.fn() }
  let tree: ReactNode = null
  const render = () => {
    for (let pass = 0; pass < 10; pass++) {
      runtime.beginRender()
      tree = Game({})
      const inputEl = findElement(tree, (el) => el.type === 'input' && el.props.id === 'answer')
      if (inputEl) {
        inputDom.value = String(inputEl.props.value ?? '')
        const ref = inputEl.props.ref as MockRef<typeof inputDom> | undefined
        if (ref) ref.current = inputDom
      }
      runtime.flushEffects()
      if (!runtime.isDirty()) break
    }
    return tree
  }
  const flush = async () => {
    for (let i = 0; i < 6; i++) {
      await new Promise((resolve) => setTimeout(resolve, 0))
      render()
    }
  }
  render()
  return { get tree() { return tree }, render, flush }
}

beforeEach(() => {
  runtime.reset()
  const classList = { add: vi.fn(), remove: vi.fn() }
  vi.stubGlobal('window', {
    addEventListener: vi.fn(),
    removeEventListener: vi.fn(),
    setInterval: vi.fn(() => 1),
    clearInterval: vi.fn(),
    setTimeout: vi.fn(() => 1),
    clearTimeout: vi.fn(),
    requestAnimationFrame: vi.fn(() => 1),
    cancelAnimationFrame: vi.fn(),
    innerHeight: 844,
    visualViewport: undefined,
  })
  vi.stubGlobal('document', {
    hidden: false,
    activeElement: null,
    documentElement: { classList },
    addEventListener: vi.fn(),
    removeEventListener: vi.fn(),
  })
})

afterEach(() => {
  runtime.reset()
  vi.unstubAllGlobals()
})

describe('Game ağ kurtarma durumları', () => {
  it('uncertain durumunda cevabı gönderilen metne kilitler, ipucunu görünür yapar ve aynı requestId ile tekrar gönderir', async () => {
    const round = activeRound()
    const sentBodies: Array<{ answer: string; position: number; requestId: string }> = []
    let rejectFirstAnswer!: (reason?: unknown) => void
    let answerCalls = 0

    vi.stubGlobal('fetch', vi.fn((input: string | URL, init?: RequestInit) => {
      const url = String(input)
      if (url === '/api/gun/bugun') {
        return Promise.resolve(Response.json({
          available: true,
          question_count: 5,
          publication_id: round.publication_id,
          publication_revision: round.publication_revision,
          scoring_version: round.scoring_version,
          is_demo: round.is_demo,
          play_date: round.play_date,
          opens_at: round.opens_at,
          closes_at: round.closes_at,
          server_now: round.server_now,
        }))
      }
      if (url === '/api/turlar') return Promise.resolve(Response.json(round))
      if (url === `/api/turlar/${round.id}/cevaplar`) {
        sentBodies.push(JSON.parse(String(init?.body)) as { answer: string; position: number; requestId: string })
        answerCalls++
        if (answerCalls === 1) {
          return new Promise<Response>((_resolve, reject) => { rejectFirstAnswer = reject })
        }
        return Promise.resolve(Response.json({ outcome: 'wrong', duplicate: false, state: round }))
      }
      throw new Error(`Beklenmeyen istek: ${url}`)
    }))

    const app = mountGame()
    await app.flush()

    const initialInput = findElement(app.tree, (el) => el.type === 'input' && el.props.id === 'answer')
    expect(initialInput).not.toBeNull()
    expect(initialInput?.props.readOnly).toBe(false)
    ;(initialInput?.props.onChange as (event: { target: { value: string } }) => void)({ target: { value: 'Hakan Şükür' } })
    app.render()

    const form = findElement(app.tree, (el) => el.type === 'form')
    ;(form?.props.onSubmit as (event: { preventDefault: () => void }) => void)({ preventDefault: vi.fn() })
    app.render()

    // İstek havadayken kullanıcı alanı değiştirse bile 5xx sonrası kilitlenen cevaba dönmelidir.
    const inFlightInput = findElement(app.tree, (el) => el.type === 'input' && el.props.id === 'answer')
    ;(inFlightInput?.props.onChange as (event: { target: { value: string } }) => void)({ target: { value: 'Arda Turan' } })
    app.render()

    rejectFirstAnswer(new Error('network down'))
    await app.flush()

    const lockedInput = findElement(app.tree, (el) => el.type === 'input' && el.props.id === 'answer')
    const hint = findElement(app.tree, (el) => el.type === 'p' && el.props.id === 'play-input-hint')
    const submitButton = findElement(app.tree, (el) => el.type === 'button' && el.props.type === 'submit')

    expect(lockedInput?.props.value).toBe('Hakan Şükür')
    expect(lockedInput?.props.readOnly).toBe(true)
    expect(hint?.props.className).toBe('play-input-hint')
    expect(textOf(hint)).toContain('Tekrar düğmesi önceki cevabı yeniden gönderir')
    expect(textOf(submitButton)).toBe('Tekrar')
    expect(submitButton?.props.disabled).toBe(false)

    // uncertain açıkken onChange metni veya hata mesajını değiştirmemelidir.
    ;(lockedInput?.props.onChange as (event: { target: { value: string } }) => void)({ target: { value: 'Yeni metin' } })
    app.render()
    const stillLocked = findElement(app.tree, (el) => el.type === 'input' && el.props.id === 'answer')
    const feedback = findElement(app.tree, (el) => el.type === 'p' && el.props.id === 'game-feedback')
    expect(stillLocked?.props.value).toBe('Hakan Şükür')
    expect(textOf(feedback)).toContain('Hakan Şükür')

    // Enter tuşu readOnly alanda aynı requestId ile Tekrar gönderimini tetiklemelidir.
    ;(stillLocked?.props.onKeyDown as (event: { key: string; repeat: boolean; nativeEvent: { isComposing: boolean }; preventDefault: () => void }) => void)({
      key: 'Enter',
      repeat: false,
      nativeEvent: { isComposing: false },
      preventDefault: vi.fn(),
    })
    await app.flush()

    expect(sentBodies).toHaveLength(2)
    expect(sentBodies[1]).toEqual(sentBodies[0])

    const unlockedInput = findElement(app.tree, (el) => el.type === 'input' && el.props.id === 'answer')
    const hiddenHint = findElement(app.tree, (el) => el.type === 'p' && el.props.id === 'play-input-hint')
    expect(unlockedInput?.props.readOnly).toBe(false)
    expect(hiddenHint?.props.className).toBe('sr-only')
  })

  it('ilk bağlantı hatasında hazır değil metnini gizler ve Yeniden dene ile kurtarır', async () => {
    let calls = 0
    vi.stubGlobal('fetch', vi.fn(() => {
      calls++
      if (calls === 1) return Promise.reject(new Error('offline'))
      return Promise.resolve(Response.json({ available: false }))
    }))

    const app = mountGame()
    await app.flush()

    const errorText = textOf(app.tree)
    expect(errorText).toContain('BAĞLANTI HATASI')
    expect(errorText).toContain('Bağlantı kurulamadı. Yeniden deneyebilirsin.')
    expect(errorText).not.toContain('Bugünün oyunu henüz hazır değil.')

    const retryButton = findElement(app.tree, (el) => el.type === 'button')
    expect(textOf(retryButton)).toBe('Yeniden dene')
    ;(retryButton?.props.onClick as () => void)()
    await app.flush()

    const unavailableText = textOf(app.tree)
    expect(unavailableText).toContain('BUGÜNÜN BEŞLİSİ')
    expect(unavailableText).toContain('Bugünün oyunu henüz hazır değil.')
    expect(unavailableText).not.toContain('BAĞLANTI HATASI')
    const checkAgainButton = findElement(app.tree, (el) => el.type === 'button')
    expect(textOf(checkAgainButton)).toBe('Yeniden kontrol et')
  })
})
