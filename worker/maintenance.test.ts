import{afterEach,it,expect,vi}from'vitest'
import{runMaintenance}from'./maintenance'
const env={DATABASE_RPC_URL:'https://project.supabase.co/rest/v1/rpc',DATABASE_SERVICE_KEY:'sb_secret_test'}
afterEach(()=>vi.unstubAllGlobals())
it('zamanlanmış görev yalnız sınırlı özel RPC’leri çağırır; gizli veri rapora girmez',async()=>{
  const upstream=vi.fn().mockImplementation(async(_url,options)=>{
    const task=_url.endsWith('/doksana_auto_schedule')?'schedule':JSON.parse(options.body).p_task
    return Response.json({task,processed:1,remaining:false,counts:{},busy:false,token:'SECRET'})
  });vi.stubGlobal('fetch',upstream)
  const report=await runMaintenance(env)
  expect(upstream.mock.calls.map(v=>JSON.parse(v[1].body).p_task)).toEqual([undefined,'close_official','retention','rates','guests'])
  expect(upstream.mock.calls[0][0]).toMatch(/\/doksana_auto_schedule$/)
  expect(JSON.stringify(report)).not.toContain('SECRET')
  expect(upstream.mock.calls[0][1].headers.Authorization).toBeUndefined()
})
it('DB kesintisinde başarı iddiasında bulunmaz ve diğer güvenli görevle devam eder',async()=>{
  const upstream=vi.fn().mockResolvedValueOnce(new Response(null,{status:503})).mockResolvedValueOnce(Response.json({task:'close_official',processed:0,remaining:false,counts:{},busy:false}))
  vi.stubGlobal('fetch',upstream)
  const report=await runMaintenance(env)
  expect(report.ok).toBe(false);expect(report.tasks[0]).toEqual({task:'schedule',ok:false})
  expect(report.tasks[1]).toMatchObject({task:'close_official',ok:true})
})
