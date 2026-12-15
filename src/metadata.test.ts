import { describe, expect, it } from 'vitest'

interface FsLike {
  readFileSync(path: URL, encoding: 'utf8'): string
  readFileSync(path: URL): Uint8Array
}

interface ManifestIcon {
  src: string
  sizes: string
  type: string
  purpose?: string
}

interface WebManifest {
  name: string
  short_name: string
  description: string
  lang: string
  start_url: string
  scope: string
  display: string
  orientation: string
  theme_color: string
  background_color: string
  icons: ManifestIcon[]
}

const fsSpecifier = 'node:fs'
const fs = (await import(/* @vite-ignore */ fsSpecifier)) as FsLike

const rootFile = (relativePath: string) => new URL(`../${relativePath}`, import.meta.url)
const readText = (relativePath: string) => fs.readFileSync(rootFile(relativePath), 'utf8')
const readBytes = (relativePath: string) => fs.readFileSync(rootFile(relativePath))

const PNG_SIGNATURE = [0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a]

function pngDimensions(relativePath: string): { width: number; height: number } {
  const bytes = readBytes(relativePath)
  expect(bytes.byteLength).toBeGreaterThanOrEqual(24)
  for (let i = 0; i < PNG_SIGNATURE.length; i++) {
    expect(bytes[i]).toBe(PNG_SIGNATURE[i])
  }
  const view = new DataView(bytes.buffer, bytes.byteOffset, bytes.byteLength)
  return {
    width: view.getUint32(16, false),
    height: view.getUint32(20, false),
  }
}

function escapeRegExp(value: string): string {
  return value.replace(/[.*+?^${}()|[\]\\]/g, '\\$&')
}

function getMetaContent(html: string, attr: 'name' | 'property', key: string): string | null {
  const pattern = new RegExp(
    `<meta\\s+[^>]*${attr}="${escapeRegExp(key)}"[^>]*content="([^"]*)"[^>]*>`,
    'i',
  )
  return html.match(pattern)?.[1] ?? null
}

function getLinks(html: string, rel: string): string[] {
  const pattern = new RegExp(`<link\\s+[^>]*rel="${escapeRegExp(rel)}"[^>]*>`, 'gi')
  return html.match(pattern) ?? []
}

function getAttr(tag: string, name: string): string | null {
  const pattern = new RegExp(`${escapeRegExp(name)}="([^"]*)"`, 'i')
  return tag.match(pattern)?.[1] ?? null
}

describe('PWA ve sosyal önizleme üstverileri', () => {
  const html = readText('index.html')
  const manifest = JSON.parse(readText('public/manifest.webmanifest')) as WebManifest
  const headers = readText('public/_headers')

  it('index.html içinde kanonik bağlantı, manifest, ikonlar ve Apple mobil etiketleri bulunur', () => {
    const canonicalLinks = getLinks(html, 'canonical')
    expect(canonicalLinks).toHaveLength(1)
    expect(getAttr(canonicalLinks[0], 'href')).toBe('https://doksana.app/')

    const manifestLinks = getLinks(html, 'manifest')
    expect(manifestLinks).toHaveLength(1)
    expect(getAttr(manifestLinks[0], 'href')).toBe('/manifest.webmanifest')

    const iconHrefs = getLinks(html, 'icon').map(tag => getAttr(tag, 'href'))
    expect(iconHrefs).toContain('/favicon.svg')
    expect(iconHrefs).toContain('/icon-192.png')

    const appleTouchLinks = getLinks(html, 'apple-touch-icon')
    expect(appleTouchLinks).toHaveLength(1)
    expect(getAttr(appleTouchLinks[0], 'href')).toBe('/apple-touch-icon.png')

    expect(getMetaContent(html, 'name', 'theme-color')).toBe('#0b1420')
    expect(getMetaContent(html, 'name', 'apple-mobile-web-app-capable')).toBe('yes')
    expect(getMetaContent(html, 'name', 'apple-mobile-web-app-status-bar-style')).toBe('black-translucent')
    expect(getMetaContent(html, 'name', 'apple-mobile-web-app-title')).toBe('Doksana')
  })

  it('index.html içinde mutlak URL kullanan Türkçe Open Graph ve Twitter Card etiketleri bulunur', () => {
    expect(getMetaContent(html, 'property', 'og:type')).toBe('website')
    expect(getMetaContent(html, 'property', 'og:site_name')).toBe('Doksana')
    expect(getMetaContent(html, 'property', 'og:locale')).toBe('tr_TR')
    expect(getMetaContent(html, 'property', 'og:url')).toBe('https://doksana.app/')
    expect(getMetaContent(html, 'property', 'og:title')).toBe('Doksana — Futbol hafızanı konuştur')
    expect(getMetaContent(html, 'property', 'og:description')).toBe(
      'Türk futbolu hafızanı yokla. Her gün beş soru, her doğru cevap gol. En nadir cevaplar doksana.',
    )
    expect(getMetaContent(html, 'property', 'og:image')).toBe('https://doksana.app/og-preview.png')
    expect(getMetaContent(html, 'property', 'og:image:width')).toBe('1200')
    expect(getMetaContent(html, 'property', 'og:image:height')).toBe('630')
    expect(getMetaContent(html, 'property', 'og:image:alt')).toBeTruthy()

    expect(getMetaContent(html, 'name', 'twitter:card')).toBe('summary_large_image')
    expect(getMetaContent(html, 'name', 'twitter:title')).toBe('Doksana — Futbol hafızanı konuştur')
    expect(getMetaContent(html, 'name', 'twitter:description')).toBe(
      'Türk futbolu hafızanı yokla. Her gün beş soru, her doğru cevap gol. En nadir cevaplar doksana.',
    )
    expect(getMetaContent(html, 'name', 'twitter:image')).toBe('https://doksana.app/og-preview.png')
  })

  it('public/manifest.webmanifest geçerli Türkçe PWA alanlarını ve ikon tanımlarını içerir', () => {
    expect(manifest.name).toContain('Doksana')
    expect(manifest.short_name).toBe('Doksana')
    expect(manifest.description).toContain('Türk futbolu')
    expect(manifest.lang).toBe('tr')
    expect(manifest.start_url).toBe('/')
    expect(manifest.scope).toBe('/')
    expect(manifest.display).toBe('standalone')
    expect(manifest.orientation).toBe('portrait')
    expect(manifest.theme_color).toBe('#0b1420')
    expect(manifest.background_color).toBe('#0b1420')

    expect(manifest.icons).toEqual(
      expect.arrayContaining([
        expect.objectContaining({ src: '/icon-192.png', sizes: '192x192', type: 'image/png' }),
        expect.objectContaining({ src: '/icon-512.png', sizes: '512x512', type: 'image/png' }),
        expect.objectContaining({
          src: '/icon-512-maskable.png',
          sizes: '512x512',
          type: 'image/png',
          purpose: 'maskable',
        }),
      ]),
    )
  })

  it('public/_headers CSP manifest iznini ve manifest Content-Type başlığını tanımlar', () => {
    expect(headers).toContain("default-src 'none'")
    expect(headers).toContain("manifest-src 'self'")
    expect(headers).toContain('X-Content-Type-Options: nosniff')
    expect(headers).toContain('X-Frame-Options: DENY')
    expect(headers).toContain('Referrer-Policy: same-origin')
    expect(headers).toContain('Strict-Transport-Security: max-age=31536000')
    expect(headers).toMatch(/\/manifest\.webmanifest\r?\n\s+Content-Type:\s*application\/manifest\+json;\s*charset=utf-8/)
  })

  it('tüm referans verilen statik ikon ve önizleme görselleri beklenen boyutlarla public/ altında bulunur', () => {
    const faviconSvg = readText('public/favicon.svg')
    expect(faviconSvg).toContain('<svg')
    expect(faviconSvg).toContain('</svg>')

    for (const icon of manifest.icons) {
      const [expectedWidth, expectedHeight] = icon.sizes.split('x').map(Number)
      const relativePath = `public${icon.src}`
      expect(pngDimensions(relativePath)).toEqual({ width: expectedWidth, height: expectedHeight })
    }

    expect(pngDimensions('public/apple-touch-icon.png')).toEqual({ width: 180, height: 180 })
    expect(pngDimensions('public/og-preview.png')).toEqual({ width: 1200, height: 630 })
  })
})
