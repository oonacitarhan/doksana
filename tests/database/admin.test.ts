import{readFileSync}from'node:fs'
import{beforeAll,afterAll,beforeEach,it,expect}from'vitest'
import{createDatabase}from'../../scripts/database'
let db:Awaited<ReturnType<typeof createDatabase>>,owner:string
const user='a0000000-0000-4000-8000-000000000001'
const version='90000000-0000-4000-8000-000000000001'
beforeAll(async()=>{db=await createDatabase();for(const file of ['prototype','daily-content','daily-schedule'])db.sql(readFileSync(`tests/fixtures/${file}.sql`,'utf8'))})
afterAll(()=>db?.close())
beforeEach(()=>{db.sql('truncate doksana_game.guests cascade;');owner=JSON.parse(db.sql(`select public.doksana_link_account('${user}',null,null);`)).owner_hash})
const grant=()=>db.sql(`select doksana_admin.set_member('${user}',true,'Sentetik test yetkisi');`)
const read=(view:string,id:string|null=null,cursor:string|null=null)=>JSON.parse(db.sql(`select public.doksana_admin_read('${owner}','${view}',${id?`'${id}'`:'null'},${cursor?`'${cursor}'`:'null'});`))
it('Google hesabı tek başına yönetici değildir; verilen ve geri alınan rol audit kaydına girer',()=>{
  expect(()=>read('list')).toThrow(/Yönetici/)
  grant();expect(read('status')).toEqual({admin:true})
  db.sql(`select doksana_admin.set_member('${user}',false,'Sentetik yetki kaldırma');`)
  expect(()=>read('list')).toThrow(/Yönetici/)
  expect(db.sql("select string_agg(action,',' order by id) from doksana_admin.audit where action like 'role_%';")).toContain('role_grant,role_revoke')
})
it('yetkili soru ayrıntısı kaynak, alias, puan ve yayın sorunlarını verir; ham tablolar kapalıdır',()=>{
  grant();const list=read('list');expect(list.items).toHaveLength(5)
  const detail=read('detail',version)
  expect(detail).toMatchObject({id:version,status:'published',revision:1,editor_revision:0})
  expect(detail.answers.length).toBeGreaterThan(0);expect(detail.sources.length).toBeGreaterThan(0);expect(detail.issues).toEqual([])
  expect(detail.answers[0].spellings.length).toBeGreaterThan(0)
  for(const role of ['anon','authenticated','service_role'])expect(()=>db.sql(`set role ${role};select * from doksana_admin.members;`)).toThrow(/permission denied/)
  for(const role of ['anon','authenticated'])expect(()=>db.sql(`set role ${role};select public.doksana_admin_read('${owner}','list',null,null);`)).toThrow(/permission denied/)
  expect(()=>db.sql(`set role service_role;select doksana_admin.set_member('${user}',true,'Kaçak');`)).toThrow(/permission denied/)
})
