import{afterEach,it,expect,vi}from'vitest'
import{api}from'./api'
const env={DATABASE_RPC_URL:'https://project.supabase.co/rest/v1/rpc',DATABASE_SERVICE_KEY:'sb_secret_test',RATE_LIMIT_SECRET:'r'.repeat(43)}
afterEach(()=>vi.unstubAllGlobals())
function app(){const a=api();a.get('/api/test',c=>c.json({ok:true}));return a}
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
