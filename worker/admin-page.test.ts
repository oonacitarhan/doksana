import {it,expect,vi,afterEach} from 'vitest'
import app from './index'
import {accountIdentity} from './session'
vi.mock('./session',()=>({accountIdentity:vi.fn(),identity:vi.fn()}))
afterEach(()=>{vi.unstubAllGlobals();vi.resetAllMocks()})
const origin='https://doksana.app'
const env={DATABASE_RPC_URL:'https://project.supabase.co/rest/v1/rpc',DATABASE_SERVICE_KEY:'TEST_ONLY',ASSETS:{fetch:vi.fn(async()=>new Response('<h1>Panel</h1>',{headers:{'Content-Security-Policy':"default-src 'self'"}}))}}
it('misafire yönetim sayfası ve alt yolları gerçek 404 döndürür',async()=>{
 vi.mocked(accountIdentity).mockResolvedValue(null)
 for(const path of ['/yonetim','/yonetim/','/yonetim/sorular']){const r=await app.request(origin+path,{},env);expect(r.status).toBe(404);expect(await r.text()).toContain('404 Not Found')}
 expect(env.ASSETS.fetch).not.toHaveBeenCalled()
})
it('Google hesabı yönetici değilse panel 404 döner; DB arızası 503 kalır',async()=>{
 vi.mocked(accountIdentity).mockResolvedValue('a'.repeat(64))
 for(const [status,expected]of [[403,404],[500,503]]){vi.stubGlobal('fetch',vi.fn(async()=>new Response('',{status})));expect((await app.request(origin+'/yonetim',{},env)).status).toBe(expected)}
 expect(env.ASSETS.fetch).not.toHaveBeenCalled()
})
it('yalnız DB yönetici kontrolünden sonra statik panel sunulur ve önbelleğe alınmaz',async()=>{
 vi.mocked(accountIdentity).mockResolvedValue('a'.repeat(64));vi.stubGlobal('fetch',vi.fn(async()=>Response.json({admin:true})))
 const r=await app.request(origin+'/yonetim',{},env);expect(r.status).toBe(200);expect(await r.text()).toContain('Panel');expect(r.headers.get('Cache-Control')).toBe('no-store');expect(r.headers.get('Referrer-Policy')).toBe('same-origin');expect(r.headers.get('Content-Security-Policy')).toBe("default-src 'self'");expect(r.headers.get('X-Robots-Tag')).toBe('noindex, nofollow');expect(env.ASSETS.fetch).toHaveBeenCalledOnce()
})
it('statik varlık CSP başlığı dönmezse yedek Content-Security-Policy uygulanır',async()=>{
 vi.mocked(accountIdentity).mockResolvedValue('a'.repeat(64));vi.stubGlobal('fetch',vi.fn(async()=>Response.json({admin:true})))
 const noCspEnv={...env,ASSETS:{fetch:vi.fn(async()=>new Response('<h1>Panel</h1>'))}}
 const r=await app.request(origin+'/yonetim',{},noCspEnv);expect(r.status).toBe(200);expect(r.headers.get('Content-Security-Policy')).toBe("default-src 'none'");expect(r.headers.get('Referrer-Policy')).toBe('same-origin');expect(r.headers.get('Cache-Control')).toBe('no-store');expect(r.headers.get('X-Robots-Tag')).toBe('noindex, nofollow');expect(noCspEnv.ASSETS.fetch).toHaveBeenCalledOnce()
})
