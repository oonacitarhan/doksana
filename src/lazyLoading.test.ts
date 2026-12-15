import { describe, expect, it } from 'vitest'
import appSource from './App.tsx?raw'
import accountSource from './Account.tsx?raw'
import gameSource from './Game.tsx?raw'
import profileSource from './Profile.tsx?raw'

describe('Giriş paketi kod bölme ve stil ayrımı', () => {
  it('App.tsx ana sayfa dışı rotaları React.lazy ile yükler ve archive.css dosyasını statik almaz', () => {
    expect(appSource).toMatch(/lazy\(\(\)\s*=>\s*import\(['"]\.\/Archive['"]\)\)/)
    expect(appSource).toMatch(/lazy\(\(\)\s*=>\s*import\(['"]\.\/Leaderboard['"]\)\)/)
    expect(appSource).toMatch(/lazy\(\(\)\s*=>\s*import\(['"]\.\/admin\/Admin['"]\)\)/)
    expect(appSource).not.toMatch(/^import\s+Archive\s+from/m)
    expect(appSource).not.toMatch(/^import\s+Leaderboard\s+from/m)
    expect(appSource).not.toMatch(/import\s+['"]\.\/archive\.css['"]/)
    expect(appSource).toContain('<Suspense fallback={<p role="status">Sıralama yükleniyor…</p>}><Leaderboard /></Suspense>')
    expect(appSource).toContain('<Suspense fallback={<p role="status">Geçmiş günler yükleniyor…</p>}><Archive /></Suspense>')
  })

  it('Account.tsx oturum panellerini React.lazy ile yükler ve leaderboard.css dosyasını statik almaz', () => {
    expect(accountSource).toMatch(/lazy\(\(\)\s*=>\s*import\(['"]\.\/Profile['"]\)\)/)
    expect(accountSource).toMatch(/lazy\(\(\)\s*=>\s*import\(['"]\.\/DeleteAccount['"]\)\)/)
    expect(accountSource).not.toMatch(/^import\s+Profile\s+from/m)
    expect(accountSource).not.toMatch(/^import\s+DeleteAccount\s+from/m)
    expect(accountSource).not.toMatch(/import\s+['"]\.\/leaderboard\.css['"]/)
    expect(accountSource).toMatch(/<Suspense\b[^>]*>[\s\S]*<Profile\s*\/>[\s\S]*<DeleteAccount\s*\/>[\s\S]*<\/Suspense>/)
  })

  it('Game.tsx ShareResult bileşenini React.lazy ile yükler ve revizyon anahtarını korur', () => {
    expect(gameSource).toMatch(/lazy\(\(\)\s*=>\s*import\(['"]\.\/ShareResult['"]\)\)/)
    expect(gameSource).not.toMatch(/^import\s+ShareResult\s+from/m)
    expect(gameSource).toMatch(/<Suspense\b[^>]*>[\s\S]*<ShareResult\s+key=\{`\$\{state\.id\}:\$\{state\.revision\}`\}\s+state=\{state\}\s*\/>[\s\S]*<\/Suspense>/)
  })

  it('Profile.tsx kendi ayrılmış stil dosyasını içe aktarır', () => {
    expect(profileSource).toMatch(/import\s*['"]\.\/profile\.css['"]/)
  })
})
