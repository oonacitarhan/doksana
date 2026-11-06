import{afterEach,it,expect,vi}from'vitest'
import{runMaintenance}from'./maintenance'
const env={DATABASE_RPC_URL:'https://project.supabase.co/rest/v1/rpc',DATABASE_SERVICE_KEY:'sb_secret_test'}
afterEach(()=>vi.unstubAllGlobals())
it('zamanlanmış görev yalnız sınırlı özel RPC’leri çağırır; gizli veri rapora girmez',async()=>{
  const upstream=vi.fn().mockImplementation(async(_url,options)=>{
    const task=JSON.parse(options.body).p_task
    return Response.json({task,processed:1,remaining:false,counts:{},busy:false,token:'SECRET'})
  });vi.stubGlobal('fetch',upstream)
  const report=await runMaintenance(env)
  expect(upstream.mock.calls.map(v=>JSON.parse(v[1].body).p_task)).toEqual(['close_official','retention','rates','guests'])
  expect(JSON.stringify(report)).not.toContain('SECRET')
  expect(upstream.mock.calls[0][1].headers.Authorization).toBeUndefined()
})
it('DB kesintisinde başarı iddiasında bulunmaz ve diğer güvenli görevle devam eder',async()=>{
  const upstream=vi.fn().mockResolvedValueOnce(new Response(null,{status:503})).mockResolvedValueOnce(Response.json({task:'retention',processed:0,remaining:false,counts:{},busy:false}))
  vi.stubGlobal('fetch',upstream)
  const report=await runMaintenance(env)
  expect(report.ok).toBe(false);expect(report.tasks[0]).toEqual({task:'close_official',ok:false})
  expect(report.tasks[1]).toMatchObject({task:'retention',ok:true})
})
