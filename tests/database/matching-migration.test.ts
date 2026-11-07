import { readFileSync } from 'node:fs'
import { afterAll, beforeAll, expect, it } from 'vitest'
import { createDatabase } from '../../scripts/database'
let db: Awaited<ReturnType<typeof createDatabase>>
beforeAll(async()=>{
  db=await createDatabase('none',true,undefined,'202611070022_admin_dashboard.sql')
  for(const file of ['prototype','daily-content','daily-schedule'])db.sql(readFileSync(`tests/fixtures/${file}.sql`,'utf8'))
})
afterAll(()=>db?.close())
it('geçiş eski gönderimi yeniden yorumlamaz ve kazanılmış puanı yükseltmez; yeni isteğe yeni kural uygulanır',()=>{
  const open=(hash:string)=>JSON.parse(db.sql(`select public.doksana_open_round('${hash}');`))
  const start=(hash:string,id:string)=>db.sql(`select public.doksana_start_round('${hash}','${id}',1);`)
  const send=(hash:string,id:string,text:string,request:string)=>JSON.parse(db.sql(`select public.doksana_answer('${hash}','${id}',1,'${request}','${text}');`))
  const a='d'.repeat(64),b='e'.repeat(64),first=open(a),second=open(b),request=crypto.randomUUID()
  start(a,first.id);start(b,second.id)
  expect(send(a,first.id,'Arda',request)).toMatchObject({outcome:'ambiguous',state:{total_points:0}})
  expect(send(b,second.id,'Arda Turan',crypto.randomUUID())).toMatchObject({outcome:'goal',state:{total_points:40}})
  db.sql(readFileSync('supabase/migrations/202611070023_tolerant_matching.sql','utf8'))
  expect(send(a,first.id,'Arda',request)).toMatchObject({outcome:'ambiguous',duplicate:true,state:{total_points:0}})
  expect(db.sql(`select matcher_version from doksana_game.submissions where round_id='${first.id}';`)).toBe('exact-v1')
  expect(send(b,second.id,'Arda',crypto.randomUUID())).toMatchObject({outcome:'finished',state:{total_points:40}})
  expect(send(a,first.id,'Arda',crypto.randomUUID())).toMatchObject({outcome:'goal',state:{total_points:100}})
})
