import { beforeAll, afterAll, beforeEach, afterEach, it, expect, vi } from 'vitest'
import { createLocalGame } from '../../scripts/local-game'
import { authProvider } from '../helpers/auth-provider'
import app from '../../worker/index'
import { runDeletions } from '../../worker/deletion'
import { randomToken, tokenHash } from '../../worker/credentials'

let game: Awaited<ReturnType<typeof createLocalGame>>
let provider: Awaited<ReturnType<typeof authProvider>>
const user = 'a0000000-0000-4000-8000-000000000001'
const origin = 'http://127.0.0.1:5173'
let env: { DATABASE_RPC_URL: string; DATABASE_SERVICE_KEY: string; LOCAL_PROTOTYPE: string; SUPABASE_URL: string; AUTH_PUBLISHABLE_KEY: string; APP_ORIGIN: string; SESSION_ENCRYPTION_KEY: string }
beforeAll(async () => {
  game = await createLocalGame(); provider = await authProvider()
  env = { DATABASE_RPC_URL: game.rpcUrl, DATABASE_SERVICE_KEY: game.serviceKey, LOCAL_PROTOTYPE: 'true', SUPABASE_URL: provider.url, AUTH_PUBLISHABLE_KEY: 'test-publishable', APP_ORIGIN: origin, SESSION_ENCRYPTION_KEY: randomToken() }
})
afterAll(async () => { game?.close(); await provider?.close() })
beforeEach(() => { game.db.sql('truncate doksana_game.guests cascade; truncate doksana_auth.oauth_attempts;'); provider.unavailable(false); provider.google(true); provider.refreshDelay(150) })
afterEach(() => vi.unstubAllGlobals())
function device() {
  const cookies = new Map<string, string>()
  return {
    cookies,
    async request(path: string, method = 'GET', body?: string, headers: Record<string, string> = {}) {
      const res = await app.request(`${origin}${path}`, { method, headers: { Origin: origin, Cookie: Array.from(cookies, ([k, v]) => `${k}=${v}`).join('; '), ...(body ? { 'Content-Type': 'application/json' } : {}), ...headers }, body }, env)
      for (const cookie of res.headers.getSetCookie()) { const [pair] = cookie.split(';'); const [key, value] = pair.split('='); if (value) cookies.set(key, value); else cookies.delete(key) }
      return res
    },
  }
}
async function begin(d: ReturnType<typeof device>) {
  const response = await d.request('/api/auth/google', 'POST', 'returnTo=%2F', { 'Content-Type': 'application/x-www-form-urlencoded' })
  expect(response.status).toBe(303)
  return new URL(response.headers.get('location')!)
}
async function callback(d: ReturnType<typeof device>, authorize: URL, account = user) {
  const url = new URL(authorize.searchParams.get('redirect_to')!); url.searchParams.set('code', provider.code(authorize, account))
  return d.request(url.pathname + url.search)
}
async function login(d: ReturnType<typeof device>) { const response = await callback(d, await begin(d)); expect(response.headers.get('location')).toContain('giris=basarili'); return response }
async function open(d: ReturnType<typeof device>) { const response = await d.request('/api/turlar', 'POST'); expect(response.status).toBe(200); return response.json() }

it('iki cihaz aynı Google hesabıyla aynı turu ve süreyi sürdürür; eski misafir erişemez', async () => {
  const a = device(); const b = device(); const guest = device()
  const round = await open(a); guest.cookies.set('doksana_guest', a.cookies.get('doksana_guest')!)
  const started = await (await a.request(`/api/turlar/${round.id}/sorular/1/baslat`, 'POST')).json()
  const response = await login(a); await login(b)
  expect(response.headers.getSetCookie().join(' ')).toContain('HttpOnly')
  expect(response.headers.getSetCookie().join(' ')).toContain('SameSite=Lax')
  const resumed = await open(b)
  expect(resumed.id).toBe(round.id); expect(resumed.questions[0].deadline).toBe(started.questions[0].deadline)
  expect((await guest.request(`/api/turlar/${round.id}`)).status).toBe(403)
  const account = await (await a.request('/api/hesap')).json()
  expect(account).toEqual({ signedIn: true, googleAvailable: true, provider: 'google' })
  expect(game.db.sql('select token_cipher from doksana_auth.sessions;')).not.toContain('NEVER-STORE-GOOGLE-TOKEN')
  expect(JSON.stringify(account)).not.toMatch(/access|refresh|owner_hash|user_id|email/)
})
it('hesapta tur varsa daha yüksek misafir sonucuna rağmen hesap turu kalır', async () => {
  const a = device(); await login(a); const original = await open(a)
  await a.request(`/api/turlar/${original.id}/sorular/1/baslat`, 'POST')
  await a.request(`/api/turlar/${original.id}/cevaplar`, 'POST', JSON.stringify({ position: 1, answer: 'Hakan Şükür', requestId: crypto.randomUUID() }))
  const guest = device(); const other = await open(guest)
  await guest.request(`/api/turlar/${other.id}/sorular/1/baslat`, 'POST')
  await guest.request(`/api/turlar/${other.id}/cevaplar`, 'POST', JSON.stringify({ position: 1, answer: 'Arda Güler', requestId: crypto.randomUUID() }))
  const response = await login(guest)
  expect(response.headers.get('location')).toContain('tur=hesap_korundu')
  expect((await open(guest)).id).toBe(original.id)
})
it('state başka tarayıcıda ve tekrar kullanılamaz; CSRF ve harici dönüş yolu reddedilir', async () => {
  const a = device(); const b = device(); const url = await begin(a)
  expect((await callback(b, url)).headers.get('location')).toBe('/hesap?giris=basarisiz')
  const code = provider.code(url, user); const cb = new URL(url.searchParams.get('redirect_to')!); cb.searchParams.set('code', code)
  expect((await a.request(cb.pathname + cb.search)).headers.get('location')).toContain('giris=basarili')
  expect((await a.request(cb.pathname + cb.search)).headers.get('location')).toBe('/hesap?giris=basarisiz')
  expect((await a.request('/api/auth/google', 'POST', 'returnTo=%2F', { Origin: 'https://evil.example', 'Content-Type': 'application/x-www-form-urlencoded' })).status).toBe(403)
  expect((await a.request('/api/auth/google', 'POST', 'returnTo=https%3A%2F%2Fevil.example', { 'Content-Type': 'application/x-www-form-urlencoded' })).status).toBe(400)
})
it('Google dışı kimlikle oturum açmaz; sağlayıcı hatasını veya kodu arayüze yansıtmaz', async () => {
  const a = device(); provider.google(false)
  const result = await callback(a, await begin(a))
  expect(result.headers.get('location')).toBe('/hesap?giris=basarisiz')
  expect(a.cookies.has('doksana_session')).toBe(false)
  expect(game.db.sql('select count(*) from doksana_auth.sessions;')).toBe('0')
})
it('eşzamanlı istekler tokenı bir kez yeniler; ağ hatası misafire geçirmez; çıkış diğer cihazı bırakır', async () => {
  const a = device(); const b = device(); await login(a); await login(b)
  const hash = await tokenHash(a.cookies.get('doksana_session')!)
  game.db.sql(`update doksana_auth.sessions set access_expires_at = clock_timestamp() where session_hash = '${hash}';`)
  const initial = provider.rotations
  const results = await Promise.all([a.request('/api/hesap'), a.request('/api/hesap')])
  expect(results.map((r) => r.status)).toEqual([200, 200]); expect(provider.rotations - initial).toBe(1)
  provider.unavailable(true)
  expect((await a.request('/api/turlar', 'POST')).status).toBe(503)
  expect(game.db.sql('select count(*) from doksana_auth.sessions;')).toBe('2')
  provider.unavailable(false)
  const old = a.cookies.get('doksana_session')!
  expect((await a.request('/api/auth/cikis', 'POST')).status).toBe(303)
  const revoked = device(); revoked.cookies.set('doksana_session', old)
  expect((await revoked.request('/api/turlar', 'POST')).status).toBe(401)
  expect((await b.request('/api/hesap')).status).toBe(200)
  expect(game.db.sql('select count(*) from doksana_auth.sessions;')).toBe('1')
})
it('30 günlük oturum sona erince misafir turu oluşturmaz; yenileme kesintisi kaydı silmez', async () => {
  const a = device(); await login(a)
  const hash = await tokenHash(a.cookies.get('doksana_session')!)
  game.db.sql(`update doksana_auth.sessions set access_expires_at = clock_timestamp() where session_hash = '${hash}';`)
  provider.unavailable(true)
  expect((await a.request('/api/hesap')).status).toBe(503)
  expect(game.db.sql('select refresh_lease is null from doksana_auth.sessions;')).toBe('t')
  provider.unavailable(false)
  expect((await a.request('/api/hesap')).status).toBe(200)
  const players = game.db.sql('select count(*) from doksana_game.guests;')
  game.db.sql(`update doksana_auth.sessions set expires_at = clock_timestamp() - interval '1 second' where session_hash = '${hash}';`)
  expect((await a.request('/api/turlar', 'POST')).status).toBe(401)
  expect(a.cookies.has('doksana_guest')).toBe(false)
  expect(game.db.sql('select count(*) from doksana_game.guests;')).toBe(players)
})
it('arşiv yalnız Google hesabına açıktır; yeni deneme ve yenileme resmî turu değiştirmez', async () => {
  const guest = device(); expect((await guest.request('/api/arsiv')).status).toBe(401)
  const a = device(); const b = device(); await login(a); await login(b)
  const daily = await open(a)
  const page = await (await a.request('/api/arsiv')).json()
  expect(page.days).toHaveLength(1)
  const day = page.days[0].play_date; const id = crypto.randomUUID()
  const start = await a.request(`/api/arsiv/${day}/turlar`, 'POST', JSON.stringify({requestId:id}))
  expect(start.status).toBe(200); const round = await start.json(); expect(round.mode).toBe('practice')
  expect((await (await a.request(`/api/arsiv/${day}/turlar`,'POST',JSON.stringify({requestId:id}))).json()).id).toBe(round.id)
  const active = await (await a.request(`/api/turlar/${round.id}/sorular/1/baslat`,'POST')).json()
  const resumed = await (await b.request(`/api/turlar/${round.id}`)).json()
  expect(resumed.questions[0].deadline).toBe(active.questions[0].deadline)
  expect((await guest.request(`/api/turlar/${round.id}`)).status).toBe(401)
  expect((await open(a)).id).toBe(daily.id)
  expect((await (await a.request('/api/arsiv')).json()).days[0].active_round_id).toBe(round.id)
  expect(JSON.stringify(page)).not.toMatch(/owner_hash|token|question_version|display_name/)
})
it('arşivde bozuk tarih, fazla alan, bugün ve gelecek günü reddeder', async () => {
  const a=device(); await login(a)
  expect((await a.request('/api/arsiv?before=2026-02-30')).status).toBe(400)
  expect((await a.request('/api/arsiv?user_id=other')).status).toBe(400)
  expect((await a.request('/api/arsiv/2099-01-01/turlar','POST',JSON.stringify({requestId:crypto.randomUUID()}))).status).toBe(403)
  expect((await a.request('/api/arsiv/2026-02-30/turlar','POST',JSON.stringify({requestId:crypto.randomUUID()}))).status).toBe(400)
  const page=await(await a.request('/api/arsiv')).json()
  expect((await a.request(`/api/arsiv/${page.days[0].play_date}/turlar`,'POST',JSON.stringify({requestId:crypto.randomUUID(),points:500}))).status).toBe(400)
})
it('antrenman açıldıktan sonra yanıt kaybolursa aynı istekle tek tur döndürür', async () => {
  const a=device(); await login(a)
  const page=await(await a.request('/api/arsiv')).json(); const day=page.days[0].play_date
  const realFetch=globalThis.fetch;let lose=true
  vi.stubGlobal('fetch',async(...args:Parameters<typeof fetch>)=>{
    const response=await realFetch(...args)
    if(String(args[0]).endsWith('/doksana_open_practice')&&lose){lose=false;throw new Error('Test: yanıt kayboldu.')}
    return response
  })
  const body=JSON.stringify({requestId:crypto.randomUUID()})
  expect((await a.request(`/api/arsiv/${day}/turlar`,'POST',body)).status).toBe(503)
  const saved=game.db.sql("select id from doksana_game.rounds where mode='practice';")
  const retry=await a.request(`/api/arsiv/${day}/turlar`,'POST',body)
  expect(retry.status).toBe(200);expect((await retry.json()).id).toBe(saved)
  expect(game.db.sql("select count(*) from doksana_game.rounds where mode='practice';")).toBe('1')
})

it('silme onayı CSRF/oturumla korunur; Auth kesintisinde kuyruk kalır ve sonra tüm hesap verisi silinir', async()=>{
  const a=device();await login(a)
  const deletionEnv={...env,AUTH_ADMIN_KEY:'test-admin'}
  const headers={Origin:origin,Cookie:Array.from(a.cookies,([k,v])=>`${k}=${v}`).join('; '),'Content-Type':'application/json'}
  expect((await app.request(`${origin}/api/hesap/silme`,{method:'POST',headers:{...headers,Origin:'https://other.example'},body:JSON.stringify({confirmation:'HESABIMI SİL'})},deletionEnv)).status).toBe(403)
  expect((await app.request(`${origin}/api/hesap/silme`,{method:'POST',headers,body:'{}'},deletionEnv)).status).toBe(400)
  expect((await app.request(`${origin}/api/hesap/silme`,{method:'POST',headers,body:JSON.stringify({confirmation:'HESABIMI SİL'})},deletionEnv)).status).toBe(202)
  expect(game.db.sql('select count(*) from doksana_auth.sessions;')).toBe('0')
  provider.unavailable(true);expect((await runDeletions(deletionEnv)).ok).toBe(false)
  expect(game.db.sql('select count(*) from doksana_auth.accounts;')).toBe('1')
  provider.unavailable(false);game.db.sql("update doksana_auth.deletions set lease_until=clock_timestamp()-interval '1 second';")
  expect((await runDeletions(deletionEnv)).processed).toBe(1)
  expect(game.db.sql('select count(*) from doksana_auth.accounts;')).toBe('0')
  expect(game.db.sql('select count(*) from doksana_auth.deletions;')).toBe('0')
})
it('anahtar yenileme prosedürü eski cihazları ve yarım OAuth’u iptal eder; yeni anahtarla giriş sonucu korur',async()=>{
  const a=device();await login(a);const round=await open(a)
  await begin(device())
  game.db.sql('begin;delete from doksana_auth.sessions;delete from doksana_auth.oauth_attempts;commit;')
  env.SESSION_ENCRYPTION_KEY=randomToken()
  expect((await a.request('/api/hesap')).status).toBe(401)
  expect(game.db.sql('select count(*) from doksana_auth.oauth_attempts;')).toBe('0')
  await login(a)
  expect((await open(a)).id).toBe(round.id)
})
it('aynı ağdan 100 ayrı Google oyuncusunun normal girişini eski 20 deneme sınırı kesmez',async()=>{
  Object.assign(env,{RATE_LIMIT_SECRET:randomToken()})
  try {
    for(let batch=0;batch<10;batch++)await Promise.all(Array.from({length:10},async()=>{
      const d=device();const result=await callback(d,await begin(d),crypto.randomUUID())
      expect(result.headers.get('location')).toContain('giris=basarili')
    }))
    expect(game.db.sql('select count(*) from doksana_auth.accounts;')).toBe('100')
  } finally {delete (env as {RATE_LIMIT_SECRET?:string}).RATE_LIMIT_SECRET}
})

it('aynı izolede 5 eşzamanlı istek tek yenileme, tek verifiedUser ve 0 polling ile tamamlanır; lider tekrar okuma yapmaz', async () => {
  const a = device(); await login(a)
  const hash = await tokenHash(a.cookies.get('doksana_session')!)
  game.db.sql(`update doksana_auth.sessions set access_expires_at = clock_timestamp() where session_hash = '${hash}';`)

  const realFetch = globalThis.fetch
  const counts: Record<string, number> = {}
  const track = (url: string) => {
    const key = url.includes('/auth/v1/token') ? 'exchange'
      : url.endsWith('/auth/v1/user') ? 'verifiedUser'
        : url.split('/').at(-1) ?? url
    counts[key] = (counts[key] ?? 0) + 1
  }
  vi.stubGlobal('fetch', async (...args: Parameters<typeof fetch>) => {
    track(String(args[0]))
    return realFetch(...args)
  })

  const initial = provider.rotations
  const results = await Promise.all(Array.from({ length: 5 }, () => a.request('/api/hesap')))
  expect(results.map((r) => r.status)).toEqual([200, 200, 200, 200, 200])
  expect(provider.rotations - initial).toBe(1)
  expect(counts.exchange).toBe(1)
  expect(counts.verifiedUser).toBe(1)
  expect(counts.doksana_begin_refresh).toBe(1)
  expect(counts.doksana_finish_refresh).toBe(1)
  expect(counts.doksana_get_session).toBe(5)

  // Tek lider isteği de doksana_get_session ve verifiedUser çağrılarını birer kez yapar
  for (const key of Object.keys(counts)) delete counts[key]
  game.db.sql(`update doksana_auth.sessions set access_expires_at = clock_timestamp() where session_hash = '${hash}';`)
  expect((await a.request('/api/hesap')).status).toBe(200)
  expect(counts.doksana_get_session).toBe(1)
  expect(counts.verifiedUser).toBe(1)
  expect(counts.doksana_finish_refresh).toBe(1)
})

it('2,5 saniyelik yavaş yenilemede bekleyen istek 200 döner; geçersiz yenileme tokenı oturumu siler ve 401 döner', async () => {
  const a = device(); await login(a)
  const hash = await tokenHash(a.cookies.get('doksana_session')!)
  game.db.sql(`update doksana_auth.sessions set access_expires_at = clock_timestamp() where session_hash = '${hash}';`)

  provider.refreshDelay(2500)
  const slowResults = await Promise.all([a.request('/api/hesap'), a.request('/api/hesap')])
  expect(slowResults.map((r) => r.status)).toEqual([200, 200])

  provider.refreshDelay(150)
  provider.revokeRefreshTokens()
  game.db.sql(`update doksana_auth.sessions set access_expires_at = clock_timestamp() where session_hash = '${hash}';`)
  expect((await a.request('/api/hesap')).status).toBe(401)
  expect(game.db.sql('select count(*) from doksana_auth.sessions;')).toBe('0')
})

