import { createRequire } from 'node:module'
import { cpSync, mkdtempSync, readFileSync, rmSync, writeFileSync } from 'node:fs'
import { tmpdir } from 'node:os'
import { join } from 'node:path'
import { fileURLToPath } from 'node:url'
import { expect, it } from 'vitest'
import { verifyMatcherDeadline, verifyVendoredMatcher } from './dependency-security'

const root = fileURLToPath(new URL('../', import.meta.url))
const require = createRequire(import.meta.url)
const matcher = require('picomatch') as {
  isMatch: (input: string, pattern: string, options?: Record<string, unknown>) => boolean
  makeRe: (pattern: string, options?: Record<string, unknown>) => RegExp
}

it('saldırı desenleri ayrı süreçte tamamlanır; tüm tüketiciler hash’i doğrulanmış kaynağa bağlıdır', () => {
  expect(verifyVendoredMatcher().consumers).toBeGreaterThanOrEqual(5)
  verifyMatcherDeadline()
})

it('normal dosya globları, tekrarlar, kaçışlar ve capture davranışı korunur', () => {
  const cases: [string, string[], string[]][] = [
    ['**/*.{ts,tsx}', ['src/App.tsx', 'scripts/check.ts'], ['src/style.css']],
    ['**/!(*.test).ts', ['src/main.ts'], ['src/main.test.ts']],
    ['+(*)c', ['abc', 'c'], ['ab!']],
    ['+(*a)', ['a', 'aba', 'aaa'], ['b', 'aaa!']],
    ['+(a*)', ['a', 'aba'], ['b']],
    ['+(a*b)', ['ab', 'abab', 'acbab'], ['a', 'aba']],
    ['+(a*b*c)', ['abc', 'abcabc', 'axbyc'], ['ab', 'abc!']],
    ['+(a?*b)', ['axb', 'axbaxb'], ['ab', 'axb!']],
    ['+(a[bc]*d)', ['abd', 'acd', 'abdabd'], ['aed', 'abd!']],
    ['*(a*b)c', ['c', 'abc', 'ababc'], ['abb']],
    ['x+(*a)y', ['xay', 'xabaay'], ['xby']],
    ['+(\\*a)', ['*a*a'], ['aba']],
    ['+(foo|bar)', ['foobar', 'barfoo'], ['foo!']],
  ]
  for (const [pattern, yes, no] of cases) {
    for (const input of yes) expect(matcher.isMatch(input, pattern), `${pattern}: ${input}`).toBe(true)
    for (const input of no) expect(matcher.isMatch(input, pattern), `${pattern}: ${input}`).toBe(false)
  }
  expect(matcher.makeRe('+(*a)', { capture: true }).exec('aba')?.slice(1)).toEqual(['aba', 'ab'])
})

it('güvenlik yaması geri alınmış veya ek dosya içeren yerel paket reddedilir', () => {
  const project = mkdtempSync(join(tmpdir(), 'doksana-vendor-'))
  try {
    cpSync(join(root, 'vendor'), join(project, 'vendor'), { recursive: true })
    const parser = join(project, 'vendor/picomatch/lib/parse.js')
    const source = readFileSync(parser, 'utf8')
    writeFileSync(parser, source.replace('const singleWildcard = opts.maxExtglobRecursion !== false', 'const singleWildcard = false'))
    expect(() => verifyVendoredMatcher(project)).toThrow('hash eşleşmiyor')
    writeFileSync(parser, source)
    writeFileSync(join(project, 'vendor/picomatch/extra.js'), '')
    expect(() => verifyVendoredMatcher(project)).toThrow('dosya listesi değişti')
  } finally {
    rmSync(project, { recursive: true, force: true })
  }
})
