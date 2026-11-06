import { afterEach, it, expect, vi } from 'vitest'
import { deletionAvailable, runDeletions } from './deletion'
const user='ac000000-0000-4000-8000-000000000001',job='ac000000-0000-4000-8000-000000000002'
const env={SUPABASE_URL:'https://project.supabase.co',DATABASE_RPC_URL:'https://project.supabase.co/rest/v1/rpc',DATABASE_SERVICE_KEY:'sb_secret_database',AUTH_ADMIN_KEY:'sb_secret_admin'}
afterEach(()=>vi.unstubAllGlobals())
it('gerçek Auth + geçici yerel DB birleşiminde silmeyi açmaz',()=>{
  expect(deletionAvailable({...env,DATABASE_RPC_URL:'http://127.0.0.1:1234/rpc',LOCAL_PROTOTYPE:'true'})).toBe(false)
  expect(deletionAvailable({...env,AUTH_ADMIN_KEY:undefined})).toBe(false)
})
it('Auth kesintisinde uygulama verisini silmez; yalnız doğrulanmış yokluk sonrası tamamlar',async()=>{
  let status=503
  const upstream=vi.fn(async(url:string)=>url.endsWith('doksana_claim_deletions')?Response.json([{job,user_id:user}]):url.includes('/admin/users/')?Response.json({code:status===404?'user_not_found':'unavailable'},{status}):Response.json(null))
  vi.stubGlobal('fetch',upstream)
  expect((await runDeletions(env)).ok).toBe(false)
  expect(upstream.mock.calls.some(([url])=>url.endsWith('doksana_finish_deletion'))).toBe(false)
  status=404;expect((await runDeletions(env)).ok).toBe(true)
  expect(upstream.mock.calls.some(([url])=>url.endsWith('doksana_finish_deletion'))).toBe(true)
  expect(upstream.mock.calls.filter(([url])=>url.includes('/admin/users/'))).toHaveLength(2)
})
it('gerçek projenin eski Auth hata biçiminde 404 + error_code yokluk kanıtıdır',async()=>{
  vi.stubGlobal('fetch',vi.fn(async(url:string)=>url.endsWith('doksana_claim_deletions')?Response.json([{job,user_id:user}]):url.includes('/admin/users/')?Response.json({code:404,error_code:'user_not_found',msg:'User not found'},{status:404}):Response.json(null)))
  expect((await runDeletions(env)).ok).toBe(true)
})
it('çelişen veya eksik yokluk kodu uygulama verisini sildirmez',async()=>{
  for(const body of [{code:'permission_denied',error_code:'user_not_found'},{code:404}]){
    const upstream=vi.fn(async(url:string)=>url.endsWith('doksana_claim_deletions')?Response.json([{job,user_id:user}]):Response.json(body,{status:404}))
    vi.stubGlobal('fetch',upstream)
    expect((await runDeletions(env)).ok).toBe(false)
    expect(upstream.mock.calls.some(([url])=>url.endsWith('doksana_finish_deletion'))).toBe(false)
  }
})
