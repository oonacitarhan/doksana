import{beforeAll,afterAll,beforeEach,it,expect}from'vitest'
import{createDatabase}from'../../scripts/database'
let db:Awaited<ReturnType<typeof createDatabase>>
beforeAll(async()=>{db=await createDatabase()});afterAll(()=>db?.close())
const key='a'.repeat(64)
const hit=(scope:string,bucket=key)=>JSON.parse(db.sql(`select public.doksana_rate_check('${bucket}','${scope}');`))
beforeEach(()=>{if(db.sql("select to_regclass('doksana_ops.rate_buckets') is not null;")==='t')db.sql('truncate doksana_ops.rate_buckets;')})
it('aynı oyuncunun yüksek otomatik akışını sınırlar; farklı oyuncu ayrı hakkını kullanır',()=>{
  const output=JSON.parse(db.sql(`select jsonb_agg(public.doksana_rate_check('${key}','play'))from generate_series(1,601);`))
  expect(output.filter((v:{allowed:boolean})=>v.allowed)).toHaveLength(600)
  expect(output[600]).toMatchObject({allowed:false});expect(output[600].retry_after).toBeGreaterThan(0)
  expect(hit('play','b'.repeat(64)).allowed).toBe(true)
})
it('iki bağlantı aynı son kotayı iki kere harcayamaz; süresi dolan sayaç yenilenir',async()=>{
  db.sql(`select public.doksana_rate_check('${key}','login')from generate_series(1,299);`)
  const outputs=await Promise.all([0,1].map(n=>db.sqlAsync(`select public.doksana_rate_check('${key}','login');`,`rate_${n}`)))
  expect(outputs.map(v=>JSON.parse(v)).filter(v=>v.allowed)).toHaveLength(1)
  db.sql("update doksana_ops.rate_buckets set window_start=window_start-interval '1 day',expires_at=expires_at-interval '1 day';")
  expect(hit('login').allowed).toBe(true)
})
it('sayaçlar ham IP/kimlik almaz; geçersiz kapsam ve kamu erişimi reddedilir',()=>{
  expect(()=>hit('invented')).toThrow();expect(()=>hit('play','127.0.0.1')).toThrow()
  for(const role of ['anon','authenticated'])expect(()=>db.sql(`set role ${role};select public.doksana_rate_check('${key}','play');`)).toThrow(/permission denied/)
  expect(()=>db.sql('set role service_role;select * from doksana_ops.rate_buckets;')).toThrow(/permission denied/)
})
it('beta davet kodunu aynı ağda 15 dakikada 10 denemeyle sınırlar',()=>{
  const attempts=JSON.parse(db.sql(`select jsonb_agg(public.doksana_rate_check('${key}','beta'))from generate_series(1,11);`))
  expect(attempts.filter((v:{allowed:boolean})=>v.allowed)).toHaveLength(10)
  expect(attempts[10].allowed).toBe(false);expect(attempts[10].retry_after).toBeGreaterThan(0)
})
