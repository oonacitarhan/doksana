import {it,expect,vi,afterEach} from 'vitest'
import app from './index'
import {accountIdentity} from './session'
vi.mock('./session',()=>({accountIdentity:vi.fn(),identity:vi.fn()}))
afterEach(()=>{vi.unstubAllGlobals();vi.resetAllMocks()})
const origin='https://doksana.app'
const headers={'CF-Connecting-IP':'203.0.113.10'}
const env={DATABASE_RPC_URL:'https://project.supabase.co/rest/v1/rpc',DATABASE_SERVICE_KEY:'TEST_ONLY',RATE_LIMIT_SECRET:'r'.repeat(43),ASSETS:{fetch:vi.fn(async()=>new Response('<h1>Panel</h1>',{headers:{'Content-Security-Policy':"default-src 'self'"}}))}}
const stubRpc=(adminResponse:()=>Response)=>vi.stubGlobal('fetch',vi.fn(async(url:string|URL)=>String(url).endsWith('/doksana_rate_check')?Response.json({allowed:true,retry_after:0}):adminResponse()))
it('misafire yönetim sayfası ve alt yolları gerçek 404 döndürür',async()=>{
 vi.mocked(accountIdentity).mockResolvedValue(null);stubRpc(()=>new Response('',{status:500}))
 for(const path of ['/yonetim','/yonetim/','/yonetim/sorular']){const r=await app.request(origin+path,{headers},env);expect(r.status).toBe(404);expect(await r.text()).toContain('404 Not Found')}
 expect(env.ASSETS.fetch).not.toHaveBeenCalled()
})
it('Google hesabı yönetici değilse panel 404 döner; DB arızası 503 kalır',async()=>{
 vi.mocked(accountIdentity).mockResolvedValue('a'.repeat(64))
 for(const [status,expected]of [[403,404],[500,503]]){stubRpc(()=>new Response('',{status}));expect((await app.request(origin+'/yonetim',{headers},env)).status).toBe(expected)}
 expect(env.ASSETS.fetch).not.toHaveBeenCalled()
})
it('yalnız DB yönetici kontrolünden sonra statik panel sunulur ve önbelleğe alınmaz',async()=>{
 vi.mocked(accountIdentity).mockResolvedValue('a'.repeat(64));stubRpc(()=>Response.json({admin:true}))
 const r=await app.request(origin+'/yonetim',{headers},env);expect(r.status).toBe(200);expect(await r.text()).toContain('Panel');expect(r.headers.get('Cache-Control')).toBe('no-store');expect(r.headers.get('Referrer-Policy')).toBe('same-origin');expect(env.ASSETS.fetch).toHaveBeenCalledOnce()
})
