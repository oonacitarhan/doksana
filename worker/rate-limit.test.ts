import{afterEach,it,expect,vi}from'vitest'
import{api}from'./api'
import workerApp from'./index'
import{actorRate}from'./rate-limit'
const env={DATABASE_RPC_URL:'https://project.supabase.co/rest/v1/rpc',DATABASE_SERVICE_KEY:'sb_secret_test',RATE_LIMIT_SECRET:'r'.repeat(43)}
afterEach(()=>vi.unstubAllGlobals())
function app(){const a=api();a.get('/api/test',c=>c.json({ok:true}));a.get('/yonetimler',c=>c.json({ok:true}));return a}
it('üretimde ayar veya güvenilir ağ kimliği yoksa fail-closed davranır',async()=>{
  expect((await app().request('https://doksana.example/api/test',{}, {...env,RATE_LIMIT_SECRET:undefined})).status).toBe(503)
  expect((await app().request('https://doksana.example/api/test',{},env)).status).toBe(503)
  expect((await app().request('https://doksana.example/api/test',{headers:{'CF-Connecting-IP':'203.0.113.7','CF-Worker':'other.example'}},env)).status).toBe(403)
})
it('ham IP ve sır RPC gövdesine/loga gitmez; kota aşımında Retry-After döner',async()=>{
  const upstream=vi.fn().mockResolvedValue(Response.json({allowed:false,retry_after:45}));vi.stubGlobal('fetch',upstream)
  const res=await app().request('https://doksana.example/api/test',{headers:{'CF-Connecting-IP':'203.0.113.7'}},env)
  expect(res.status).toBe(429);expect(res.headers.get('Retry-After')).toBe('45')
  const params=JSON.parse(upstream.mock.calls[0][1].body)
  expect(params.p_bucket).toMatch(/^[a-f0-9]{64}$/);expect(params.p_scope).toBe('network')
  expect(JSON.stringify(params)).not.toContain('203.0.113.7');expect(JSON.stringify(params)).not.toContain(env.RATE_LIMIT_SECRET)
})
it('açık yerel prototip ayarsız çalışabilir; üretim URL’sinde yerel bayrak yetmez',async()=>{
  expect((await app().request('http://127.0.0.1/api/test',{}, {LOCAL_PROTOTYPE:'true'})).status).toBe(200)
  expect((await app().request('https://doksana.example/api/test',{}, {...env,LOCAL_PROTOTYPE:'true',RATE_LIMIT_SECRET:undefined})).status).toBe(503)
})
it('/yonetim ve /yonetim/* yollarında CF-Worker 403, eksik kimlik/sır 503, kota aşımı oturum RPC öncesi 429 döner',async()=>{
  const upstream=vi.fn(async(url:string|URL)=>String(url).endsWith('/doksana_rate_check')
    ?Response.json({allowed:false,retry_after:60})
    :Response.json(null))
  vi.stubGlobal('fetch',upstream)
  const sessionCookie=`__Host-doksana_session=${'A'.repeat(43)}`
  for(const path of ['/yonetim','/yonetim/sorular']){
    expect((await workerApp.request(`https://doksana.app${path}`,{headers:{Cookie:sessionCookie,'CF-Worker':'external.workers.dev'}},env)).status).toBe(403)
    expect((await workerApp.request(`https://doksana.app${path}`,{headers:{Cookie:sessionCookie}},env)).status).toBe(503)
    expect((await workerApp.request(`https://doksana.app${path}`,{headers:{Cookie:sessionCookie,'CF-Connecting-IP':'203.0.113.10'}},{...env,RATE_LIMIT_SECRET:undefined})).status).toBe(503)
    const limited=await workerApp.request(`https://doksana.app${path}`,{headers:{Cookie:sessionCookie,'CF-Connecting-IP':'203.0.113.10'}},env)
    expect(limited.status).toBe(429)
    expect(limited.headers.get('Retry-After')).toBe('60')
  }
  const calledUrls=upstream.mock.calls.map(([url])=>String(url))
  expect(calledUrls).toHaveLength(2)
  expect(calledUrls.every(url=>url.endsWith('/doksana_rate_check'))).toBe(true)
  expect(calledUrls.some(url=>url.endsWith('/doksana_get_session'))).toBe(false)
  expect((await app().request('https://doksana.app/yonetimler',{},env)).status).toBe(200)
})
it('actorRate /yonetim ve /yonetim/* yollarını admin kapsamında sınıflandırır',async()=>{
  const upstream=vi.fn<(url:string|URL,init?:RequestInit)=>Promise<Response>>(async()=>Response.json({allowed:true,retry_after:0}))
  vi.stubGlobal('fetch',upstream)
  const a=api()
  for(const path of ['/yonetim','/yonetim/sorular','/api/yonetim/durum','/yonetimler']){
    a.get(path,async c=>{await actorRate(c,'a'.repeat(64));return c.json({ok:true})})
  }
  for(const [path,expectedScope]of [['/yonetim','admin'],['/yonetim/sorular','admin'],['/api/yonetim/durum','admin'],['/yonetimler','account']] as const){
    upstream.mockClear()
    const res=await a.request(`https://doksana.app${path}`,{headers:{'CF-Connecting-IP':'203.0.113.10'}},env)
    expect(res.status).toBe(200)
    const actorCall=upstream.mock.calls.find(([url])=>String(url).endsWith('/doksana_actor_check'))
    expect(actorCall).toBeDefined()
    expect(JSON.parse(String(actorCall?.[1]?.body)).p_scope).toBe(expectedScope)
  }
})
