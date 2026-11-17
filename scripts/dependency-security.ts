import { createHash } from 'node:crypto'
import { execFileSync } from 'node:child_process'
import { lstatSync, readFileSync, readdirSync, realpathSync } from 'node:fs'
import { createRequire } from 'node:module'
import { join, resolve } from 'node:path'
import { fileURLToPath } from 'node:url'

const root = fileURLToPath(new URL('../', import.meta.url))

export function verifyVendoredMatcher(project = root) {
  const vendor = join(project, 'vendor/picomatch')
  const manifest = JSON.parse(readFileSync(join(project, 'vendor/picomatch.sha256.json'), 'utf8')) as Record<string, string>
  const files: string[] = []
  function walk(relative = '') {
    for (const name of readdirSync(join(vendor, relative))) {
      const path = relative ? `${relative}/${name}` : name
      const stat = lstatSync(join(vendor, path))
      if (stat.isSymbolicLink()) throw new Error(`Yerel pakette sembolik bağlantı: ${path}`)
      if (stat.isDirectory()) walk(path)
      else if (stat.isFile()) files.push(path)
      else throw new Error(`Yerel pakette desteklenmeyen dosya: ${path}`)
    }
  }
  walk()
  if (JSON.stringify(files.sort()) !== JSON.stringify(Object.keys(manifest).sort())) {
    throw new Error('Yerel picomatch dosya listesi değişti; güvenlik incelemesi gerekli.')
  }
  for (const file of files) {
    const digest = createHash('sha256').update(readFileSync(join(vendor, file))).digest('hex')
    if (digest !== manifest[file]) throw new Error(`Yerel picomatch hash eşleşmiyor: ${file}`)
  }
  const lock = JSON.parse(readFileSync(join(project, 'package-lock.json'), 'utf8')) as {
    packages: Record<string, { name?: string; link?: boolean; resolved?: string; dependencies?: Record<string, string>; peerDependencies?: Record<string, string>; optionalDependencies?: Record<string, string> }>
  }
  const expected = realpathSync(join(vendor, 'index.js'))
  let consumers = 0
  for (const [path, pkg] of Object.entries(lock.packages)) {
    if (/(^|\/)node_modules\/picomatch$/.test(path) && (!pkg.link || pkg.resolved !== 'vendor/picomatch')) {
      throw new Error(`Yamasız picomatch lockfile kaydı: ${path}`)
    }
    if (pkg.dependencies?.picomatch || pkg.peerDependencies?.picomatch || pkg.optionalDependencies?.picomatch || path === '') {
      const from = createRequire(join(project, path, 'package.json'))
      if (realpathSync(from.resolve('picomatch')) !== expected) {
        throw new Error(`Bağımlılık yamalı picomatch kullanmıyor: ${path || 'proje'}`)
      }
      consumers++
    }
  }
  if (consumers < 5) throw new Error('Picomatch tüketici kontrolü beklenmedik biçimde eksik.')
  return { files: files.length, consumers }
}

export function verifyMatcherDeadline(project = root) {
  // Ayrı süreç: bozuk bir yama ana doğrulama sürecini kilitleyemez.
  const script = `
    const assert = require('node:assert/strict');
    const p = require('picomatch');
    for (const pattern of ['+(*)a', '+(*a)', '*(a*)b', '+(a*b)c']) {
      assert.equal(p.isMatch('a'.repeat(256) + '!', pattern), false);
      assert(!/\\)[+*]/.test(p.makeRe(pattern).source));
    }
    for (const pattern of ['+(@(*a))', '*(?(*a))', '+((a*))']) {
      assert.equal(p.isMatch('a'.repeat(256) + '!', pattern), false);
      assert(!/\\)[+*]/.test(p.makeRe(pattern).source));
    }
  `
  execFileSync(process.execPath, ['-e', script], { cwd: project, timeout: 5000, stdio: 'pipe' })
}

if (process.argv[1] && resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  const result = verifyVendoredMatcher()
  verifyMatcherDeadline()
  console.log(`Yerel picomatch: ${result.files} dosya hash eşleşmesi, ${result.consumers} tüketici ve saldırı süre sınırı başarılı.`)
}
