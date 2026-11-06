import { beforeAll, afterAll, it, expect } from 'vitest'
import { createDatabase } from '../../scripts/database'
let db:Awaited<ReturnType<typeof createDatabase>>
const user='ad000000-0000-4000-8000-000000000001'
beforeAll(async()=>{db=await createDatabase()});afterAll(()=>db?.close())
it('işletim ölçümleri yalnız yöneticiye açıktır; eksik yayın ve hiç çalışmamış bakım görünür',()=>{
  const owner=JSON.parse(db.sql(`select public.doksana_link_account('${user}',null,null);`)).owner_hash
  expect(()=>db.sql(`select public.doksana_operations('${owner}');`)).toThrow(/permission denied|Yönetici/)
  db.sql(`select doksana_admin.set_member('${user}',true,'Sentetik işletim testi');`)
  const result=JSON.parse(db.sql(`select public.doksana_operations('${owner}');`))
  expect(result.database_bytes).toBeGreaterThan(0);expect(result.missing_days).toHaveLength(14)
  expect(result.tasks).toHaveLength(4);expect(result.tasks.every((v:{completed_at:null})=>v.completed_at===null)).toBe(true)
  db.sql("insert into doksana_ops.runs(task,processed,remaining,counts)values('retention',0,false,'{}');")
  const after=JSON.parse(db.sql(`select public.doksana_operations('${owner}');`))
  expect(after.tasks.filter((v:{completed_at:null})=>v.completed_at!==null).map((v:{task:string})=>v.task)).toEqual(['retention'])
  expect(JSON.stringify(result)).not.toMatch(/owner_hash|user_id|token|answer/)
  expect(()=>db.sql(`set role anon;select public.doksana_operations('${owner}');`)).toThrow(/permission denied/)
})
