import { afterEach, beforeEach, it, expect, vi } from 'vitest'
import app from './index'
const origin='https://doksana-beta.example.workers.dev'
const assets={fetch:vi.fn(async()=>new Response('<h1>Uygulama</h1>',{headers:{'Content-Type':'text/html','Content-Security-Policy':"default-src 'self'"}}))}
const env={BETA_MODE:'closed',BETA_INVITE_CODE:'c'.repeat(43),BETA_COOKIE_KEY:'b'.repeat(43),APP_ORIGIN:origin,DATABASE_RPC_URL:'https://project.supabase.co/rest/v1/rpc',DATABASE_SERVICE_KEY:'sb_secret_test',RATE_LIMIT_SECRET:'r'.repeat(43),ASSETS:assets}
const headers={Origin:origin,'Content-Type':'application/x-www-form-urlencoded','CF-Connecting-IP':'203.0.113.7'}
const enter=(overrides={})=>app.request(origin+'/beta',{method:'POST',headers,body:new URLSearchParams({code:env.BETA_INVITE_CODE}).toString()},{...env,...overrides})
beforeEach(()=>{assets.fetch.mockClear();vi.stubGlobal('fetch',vi.fn(async()=>Response.json({allowed:true,retry_after:0})))})
afterEach(()=>{vi.unstubAllGlobals();vi.useRealTimers()})
it('izinsiz HTML/statik yollar yalnız davet ekranını görür; API 403 ve sağlık sade 200 döner',async()=>{
  for(const path of ['/','/yonetim','/assets/app.js']){const response=await app.request(origin+path,{},env);expect(response.status).toBe(200);const html=await response.text();expect(html).toContain('Kapalı beta');expect(html).not.toContain(env.BETA_INVITE_CODE)}
  expect((await app.request(origin+'/api/turlar',{},env)).status).toBe(403)
  expect((await app.request(origin+'/api/health',{},env)).status).toBe(200)
  expect(assets.fetch).not.toHaveBeenCalled()
})
it('doğru kod HttpOnly/Secure/Lax izni verir; statik bağ ve misafir hesabı açılır',async()=>{
  const response=await enter();expect(response.status).toBe(303)
  const cookie=response.headers.get('set-cookie')!
  expect(cookie).toContain('__Host-doksana_beta=');expect(cookie).toContain('Secure');expect(cookie).toContain('HttpOnly');expect(cookie).toContain('SameSite=Lax');expect(cookie).not.toContain('Domain=')
  const permission={Cookie:cookie.split(';')[0],'CF-Connecting-IP':'203.0.113.7'}
  const page=await app.request(origin+'/yonetim',{headers:permission},env)
  expect(await page.text()).toContain('Uygulama');expect(page.headers.get('Content-Security-Policy')).toBe("default-src 'self'");expect(page.headers.get('Cache-Control')).toBe('no-store')
  expect((await app.request(origin+'/api/hesap',{headers:permission},env)).status).toBe(200)
})
it('yanlış kod, çapraz Origin, fazla alan ve çok büyük gövde reddedilir',async()=>{
  expect((await app.request(origin+'/beta',{method:'POST',headers,body:'code=wrong'},env)).status).toBe(403)
  expect((await app.request(origin+'/beta',{method:'POST',headers:{...headers,Origin:'https://other.example'},body:'code=wrong'},env)).status).toBe(403)
  expect((await app.request(origin+'/beta',{method:'POST',headers,body:'code=wrong&code=another'},env)).status).toBe(400)
  expect((await app.request(origin+'/beta',{method:'POST',headers,body:'code='+ 'x'.repeat(3000)},env)).status).toBe(413)
})
it('eski kod/anahtar ve süresi dolmuş izin geçmez; URL’deki kod kabul edilmez',async()=>{
  vi.useFakeTimers();vi.setSystemTime(new Date('2026-11-06T00:00:00Z'))
  const cookie=(await enter()).headers.get('set-cookie')!.split(';')[0]
  for(const change of [{BETA_INVITE_CODE:'d'.repeat(43)},{BETA_COOKIE_KEY:'e'.repeat(43)}]){
    const response=await app.request(origin+'/',{headers:{Cookie:cookie}},{...env,...change});expect(await response.text()).toContain('Kapalı beta')
  }
  vi.setSystemTime(new Date('2026-11-14T00:00:00Z'))
  expect(await(await app.request(origin+'/',{headers:{Cookie:cookie}},env)).text()).toContain('Kapalı beta')
  const query=await app.request(origin+'/beta?code='+env.BETA_INVITE_CODE,{},env)
  expect(query.status).toBe(303);expect(query.headers.get('Location')).toBe('/beta')
  expect(assets.fetch).not.toHaveBeenCalled()
})
it('eksik veya bozuk beta ayarı siteyi açmaz; kod kotasında Retry-After döner',async()=>{
  for(const change of [{BETA_INVITE_CODE:undefined},{BETA_COOKIE_KEY:undefined},{BETA_MODE:'clsoed'}])expect((await app.request(origin+'/',{}, {...env,...change})).status).toBe(503)
  vi.stubGlobal('fetch',vi.fn(async()=>Response.json({allowed:false,retry_after:60})))
  const response=await enter();expect(response.status).toBe(429);expect(response.headers.get('Retry-After')).toBe('60')
  expect(response.headers.has('set-cookie')).toBe(false)
})
