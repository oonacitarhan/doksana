import { afterEach, describe, expect, it, vi } from 'vitest'
import { renderToStaticMarkup } from 'react-dom/server'
import {
  Link,
  isDocumentRoute,
  matchRoute,
  navigate,
  normalizePathname,
  shouldHandleLinkClick,
} from './router'

type StubWindow = {
  location: {
    origin: string
    pathname: string
    search: string
    hash: string
    assign: ReturnType<typeof vi.fn>
  }
  history: {
    state: unknown
    pushState: ReturnType<typeof vi.fn>
    replaceState: ReturnType<typeof vi.fn>
  }
  scrollTo: ReturnType<typeof vi.fn>
  addEventListener: ReturnType<typeof vi.fn>
  removeEventListener: ReturnType<typeof vi.fn>
}

function installWindowStub(initialPath = '/'): StubWindow {
  const location = {
    origin: 'https://doksana.app',
    pathname: initialPath,
    search: '',
    hash: '',
    assign: vi.fn(),
  }
  const updateFromUrl = (url: string) => {
    const parsed = new URL(url, location.origin)
    location.pathname = parsed.pathname
    location.search = parsed.search
    location.hash = parsed.hash
  }
  const stub: StubWindow = {
    location,
    history: {
      state: null,
      pushState: vi.fn((_state: unknown, _title: string, url: string) => updateFromUrl(url)),
      replaceState: vi.fn((_state: unknown, _title: string, url: string) => updateFromUrl(url)),
    },
    scrollTo: vi.fn(),
    addEventListener: vi.fn(),
    removeEventListener: vi.fn(),
  }
  vi.stubGlobal('window', stub)
  return stub
}

afterEach(() => {
  vi.unstubAllGlobals()
})

describe('normalizePathname', () => {
  it('sondaki eğik çizgileri temizler ve kök yolu korur', () => {
    expect(normalizePathname('/')).toBe('/')
    expect(normalizePathname('')).toBe('/')
    expect(normalizePathname('///')).toBe('/')
    expect(normalizePathname('/arsiv/')).toBe('/arsiv')
    expect(normalizePathname('/arsiv///')).toBe('/arsiv')
    expect(normalizePathname('/arsiv/tur/123/')).toBe('/arsiv/tur/123')
    expect(normalizePathname('siralama/')).toBe('/siralama')
  })
})

describe('matchRoute', () => {
  it('bilinen yolları ve sondaki eğik çizgili biçimleri doğru eşleştirir', () => {
    expect(matchRoute('/')).toEqual({ kind: 'home' })
    expect(matchRoute('/arsiv')).toEqual({ kind: 'archive' })
    expect(matchRoute('/arsiv/')).toEqual({ kind: 'archive' })
    expect(matchRoute('/siralama/')).toEqual({ kind: 'leaderboard' })
    expect(matchRoute('/hesap/')).toEqual({ kind: 'account' })
    expect(matchRoute('/yonetim')).toEqual({ kind: 'admin' })
    expect(matchRoute('/arsiv/tur/abc-123/')).toEqual({ kind: 'archive-round', roundId: 'abc-123' })
  })

  it('bilinmeyen yolları 404 durumuna yönlendirir', () => {
    expect(matchRoute('/bilinmeyen-sayfa')).toEqual({ kind: 'not-found', path: '/bilinmeyen-sayfa' })
    expect(matchRoute('/arsiv-yanlis')).toEqual({ kind: 'not-found', path: '/arsiv-yanlis' })
    expect(matchRoute('/arsiv/bilinmeyen')).toEqual({ kind: 'not-found', path: '/arsiv/bilinmeyen' })
    expect(matchRoute('/arsiv/tur/')).toEqual({ kind: 'not-found', path: '/arsiv/tur' })
  })
})

describe('isDocumentRoute ve shouldHandleLinkClick', () => {
  it('/yonetim ve /api yollarını tam belge gezintisi olarak ayırır', () => {
    expect(isDocumentRoute('/yonetim')).toBe(true)
    expect(isDocumentRoute('/yonetim/')).toBe(true)
    expect(isDocumentRoute('/api/hesap')).toBe(true)
    expect(isDocumentRoute('/arsiv')).toBe(false)
    expect(isDocumentRoute('/')).toBe(false)
  })

  it('yalnız değiştirici tuşsuz sol tıklamalarda iç gezintiyi devralır', () => {
    const plain = { defaultPrevented: false, button: 0, metaKey: false, ctrlKey: false, shiftKey: false, altKey: false }
    expect(shouldHandleLinkClick(plain, '/arsiv')).toBe(true)
    expect(shouldHandleLinkClick(plain, '/yonetim')).toBe(false)
    expect(shouldHandleLinkClick(plain, 'https://doksana.app/arsiv')).toBe(false)
    expect(shouldHandleLinkClick(plain, '//example.com')).toBe(false)
    expect(shouldHandleLinkClick({ ...plain, metaKey: true }, '/arsiv')).toBe(false)
    expect(shouldHandleLinkClick({ ...plain, ctrlKey: true }, '/arsiv')).toBe(false)
    expect(shouldHandleLinkClick({ ...plain, shiftKey: true }, '/arsiv')).toBe(false)
    expect(shouldHandleLinkClick({ ...plain, altKey: true }, '/arsiv')).toBe(false)
    expect(shouldHandleLinkClick({ ...plain, button: 1 }, '/arsiv')).toBe(false)
    expect(shouldHandleLinkClick({ ...plain, defaultPrevented: true }, '/arsiv')).toBe(false)
    expect(shouldHandleLinkClick(plain, '/arsiv', '_blank')).toBe(false)
    expect(shouldHandleLinkClick(plain, '/arsiv', undefined, 'rapor.png')).toBe(false)
  })
})

describe('navigate ve Link', () => {
  it('History API pushState ile yolu normalleştirerek günceller ve /yonetim için belge yüklemesi yapar', () => {
    const stub = installWindowStub('/')
    navigate('/arsiv/')
    expect(stub.history.pushState).toHaveBeenCalledWith(null, '', '/arsiv')
    expect(stub.location.pathname).toBe('/arsiv')
    expect(stub.scrollTo).toHaveBeenCalledWith(0, 0)

    navigate('/siralama', { replace: true })
    expect(stub.history.replaceState).toHaveBeenCalledWith(null, '', '/siralama')
    expect(stub.location.pathname).toBe('/siralama')

    navigate('/yonetim')
    expect(stub.location.assign).toHaveBeenCalledWith('/yonetim')
  })

  it('Link standart bağlantı HTML çıktısı üretir ve onClick olayında iç gezintiyi tetikler', () => {
    const stub = installWindowStub('/')
    const markup = renderToStaticMarkup(<Link href="/arsiv" aria-current="page">Arşiv</Link>)
    expect(markup).toContain('href="/arsiv"')
    expect(markup).toContain('aria-current="page"')
    expect(markup).toContain('Arşiv')

    const element = Link({ href: '/hesap', children: 'Hesabım' })
    const preventDefault = vi.fn()
    element.props.onClick({
      defaultPrevented: false,
      button: 0,
      metaKey: false,
      ctrlKey: false,
      shiftKey: false,
      altKey: false,
      preventDefault,
    } as never)
    expect(preventDefault).toHaveBeenCalledTimes(1)
    expect(stub.history.pushState).toHaveBeenCalledWith(null, '', '/hesap')

    const modifiedPreventDefault = vi.fn()
    element.props.onClick({
      defaultPrevented: false,
      button: 0,
      metaKey: true,
      ctrlKey: false,
      shiftKey: false,
      altKey: false,
      preventDefault: modifiedPreventDefault,
    } as never)
    expect(modifiedPreventDefault).not.toHaveBeenCalled()
  })
})
