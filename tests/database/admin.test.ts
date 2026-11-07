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
const literal=(v:unknown)=>`'${JSON.stringify(v).replaceAll("'","''")}'::jsonb`
const command=(action:string,payload:unknown,request=crypto.randomUUID())=>JSON.parse(db.sql(`select public.doksana_admin_command('${owner}','${request}','${action}',${literal(payload)});`))
// Yeni revizyon API'si kapalı; yalnız test verisi hazırlamak için yalıtılmış DB kopyası.
const clone=()=>({id:db.sql(`select doksana_admin.clone_version('${version}');`)})
it('test kopyası ayrı taslaktır; eski sürüm kilitli kalır, eşzamanlı editör eski verinin üstüne yazamaz',()=>{
  grant();const next=Number(db.sql("select max(revision)+1 from doksana_content.question_versions where question_key='DEMO-01';"))
  const copy=clone(),detail=read('detail',copy.id)
  expect(detail).toMatchObject({status:'draft',revision:next,editor_revision:0})
  expect(detail.answers.map((a:{id:string})=>a.id)).not.toContain(read('detail',version).answers[0].id)
  const changed={...detail,prompt:'Yeni sentetik soru'}
  expect(command('save',{id:copy.id,expected:0,document:changed,reason:'Metin düzeltme'}).editor_revision).toBe(1)
  expect(()=>command('save',{id:copy.id,expected:0,document:detail,reason:'Eski sekme'})).toThrow(/güncel|çatış|sürüm/i)
  expect(read('detail',version).prompt).not.toBe(changed.prompt)
  expect(()=>command('save',{id:version,expected:0,document:detail,reason:'Yayımlanmışı değiştirme'})).toThrow(/Yayımlanmış/)
})
it('eksik içerik yayımlanmaz; alias/kaynak/puan değişikliği kaydolur ve eski/yeni değer audit edilir',()=>{
  grant();const copy=clone(),detail=read('detail',copy.id)
  detail.answers[0].tier=null;detail.checks.answers=false
  command('save',{id:copy.id,expected:0,document:detail,reason:'Editoryal inceleme'})
  expect(()=>command('publish',{id:copy.id,expected:1,reason:'Eksik yayın'})).toThrow(/Yayın/)
  expect(read('detail',copy.id).issues.length).toBeGreaterThan(0)
  expect(read('audit').items.some((v:{action:string;before_value:unknown;after_value:unknown})=>v.action==='save'&&v.before_value&&v.after_value)).toBe(true)
  const valid=read('detail',copy.id);valid.answers[0].tier=5;valid.checks={scope:true,answers:true,aliases:true,evidence:true}
  command('save',{id:copy.id,expected:1,document:valid,reason:'İnceleme tamamlandı'})
  command('publish',{id:copy.id,expected:2,reason:'Teknik koşullar tamam'})
  expect(read('detail',copy.id).status).toBe('published')
})
it('aynı komut/yanıt kaybı tek revizyon üretir; aynı istek farklı gövdeyle kullanılamaz',async()=>{
  grant();const before=Number(db.sql("select count(*) from doksana_content.question_versions;"));const request=crypto.randomUUID(),body={key:'RETRY_'+crypto.randomUUID(),topic:'Test',pool_group:'prototype',prompt:'Test sorusu',scope_note:'Test kapsamı',reason:'İdempotent kayıt'}
  const sql=`select public.doksana_admin_command('${owner}','${request}','create',${literal(body)});`
  const values=await Promise.all([db.sqlAsync(sql,'admin_a'),db.sqlAsync(sql,'admin_b')])
  expect(values[0]).toBe(values[1]);expect(Number(db.sql('select count(*) from doksana_content.question_versions;'))).toBe(before+1)
  expect(()=>command('create',{...body,reason:'Değişen gövde'},request)).toThrow(/İstek kimliği/)
})
it('günlük taslak tam beşliyle planlanır; geçmiş gün, tekrar soru ve sentetik içeriği gerçek yayın yapma reddedilir',()=>{
  grant();const day=db.sql("select ((clock_timestamp() at time zone 'Europe/Istanbul')::date+2)::text;")
  const ids=Array.from({length:5},(_,n)=>`90000000-0000-4000-8000-00000000000${n+1}`)
  const payload={id:null,expected:null,day,version_ids:ids,is_demo:true,scoring_version:'admin-test-v1',reason:'Sentetik yayın planı'}
  expect(()=>command('schedule',{...payload,day:'2000-01-01'})).toThrow(/Geçmiş/)
  expect(()=>command('schedule',{...payload,is_demo:false})).toThrow(/Sentetik/)
  expect(()=>command('schedule',{...payload,version_ids:[...ids.slice(0,4),ids[0]]})).toThrow()
  const publication=command('schedule',payload)
  expect(read('calendar').items.find((p:{id:string})=>p.id===publication.id).phase).toBe('draft')
  command('plan',{id:publication.id,expected:publication.editor_revision,reason:'Beşliyi takvime al'})
  expect(read('calendar').items.find((p:{id:string})=>p.id===publication.id).phase).toBe('scheduled')
  expect(()=>command('schedule',{...payload,id:publication.id,expected:1})).toThrow(/Yayımlanmış/)
})
it('yeni soru eksik taslak başlar; eski veya farklı sorunun cevabı taslağa taşınamaz',()=>{
  grant();const created=command('create',{key:'TEST_'+crypto.randomUUID(),topic:'Sentetik',pool_group:'prototype',prompt:'Deneme sorusu',scope_note:'Teknik kapsam',reason:'Yeni sentetik soru'})
  const detail=read('detail',created.id)
  expect(detail.answers).toEqual([]);expect(detail.issues.length).toBeGreaterThan(0)
  expect(()=>command('publish',{id:created.id,expected:0,reason:'Eksik soru yayını'})).toThrow(/Yayın/)
  const other=read('detail',version).answers[0]
  expect(()=>command('save',{id:created.id,expected:0,document:{...detail,answers:[other]},reason:'Başka cevabı taşıma'})).toThrow(/geçersiz/)
  expect(read('detail',version).answers.some((a:{id:string})=>a.id===other.id)).toBe(true)
})
it('hazır taslak takvim planlanır; DB önizlemesi Türkçe/ASCII ve belirsiz alias kurallarını kullanır',()=>{
  grant();const copy=clone(),day=db.sql("select ((clock_timestamp() at time zone 'Europe/Istanbul')::date+3)::text;")
  const ids=[copy.id,...Array.from({length:4},(_,n)=>`90000000-0000-4000-8000-00000000000${n+2}`)]
  const publication=command('schedule',{id:null,expected:null,day,version_ids:ids,is_demo:true,scoring_version:'draft-v1',reason:'Taslak takvim denemesi'})
  expect(command('plan',{id:publication.id,expected:1,reason:'Hazır soruyu planla'}).id).toBe(publication.id)
  const preview=(text:string)=>JSON.parse(db.sql(`select public.doksana_admin_preview('${owner}','${copy.id}','${text}');`))
  expect(preview('ARDA GULER')).toEqual(preview('Arda Güler'))
  expect(preview('Arda')).toMatchObject({outcome:'goal',matches:[{answer:'Arda Güler',points:100,selected:true},{answer:'Arda Turan',points:40,selected:false}]})
  expect(preview('Bilinmeyen')).toMatchObject({outcome:'wrong'})
})
it('iki yönetici aynı taslağı eşzamanlı kaydederse yalnız güncel revizyonu alan yazma başarılı olur',async()=>{
  grant();const otherUser=crypto.randomUUID(),other=JSON.parse(db.sql(`select public.doksana_link_account('${otherUser}',null,null);`)).owner_hash
  db.sql(`select doksana_admin.set_member('${otherUser}',true,'İkinci sentetik editör');`)
  const copy=clone(),detail=read('detail',copy.id)
  const writes=await Promise.allSettled([owner,other].map((hash,n)=>db.sqlAsync(`select public.doksana_admin_command('${hash}','${crypto.randomUUID()}','save',${literal({id:copy.id,expected:0,document:{...detail,prompt:`Eşzamanlı sentetik editör ${n}`},reason:'İki editör yarışı'})});`,`edit_${n}`)))
  expect(writes.filter(v=>v.status==='fulfilled')).toHaveLength(1)
  expect(read('detail',copy.id).editor_revision).toBe(1)
})
it('yeni cevap/kaynak ekleme çalışır; soru ve audit listeleri 20 kayıtla sayfalanır',()=>{
  grant();const created=command('create',{key:'PANEL_'+crypto.randomUUID(),topic:'Sentetik',pool_group:'prototype',prompt:'Örnek soru',scope_note:'Sentetik kadro',reason:'Yeni içerik testi'})
  const original=read('detail',version),detail=read('detail',created.id)
  detail.sources=original.sources;detail.answers=[{...original.answers[0],id:crypto.randomUUID(),tier:5}];detail.checks={scope:true,answers:true,aliases:true,evidence:true}
  command('save',{id:created.id,expected:0,document:detail,reason:'Cevap ve kanıt ekle'})
  expect(read('detail',created.id).issues).toEqual([])
  db.sql("insert into doksana_content.questions(key,topic,pool_group) select 'SAYFA_'||n,'Sentetik','prototype' from generate_series(1,22)n;insert into doksana_content.question_versions(question_key,revision,prompt,scope_note)select key,1,'Sentetik soru','Sentetik kapsam'from doksana_content.questions where key like 'SAYFA_%';")
  const first=read('list'),second=read('list',null,first.next)
  expect(first.items).toHaveLength(20);expect(first.next).toBeTypeOf('string')
  expect(new Set([...first.items,...second.items].map((v:{key:string})=>v.key)).size).toBe(first.items.length+second.items.length)
  expect(read('audit').items.length).toBeLessThanOrEqual(20)
})
it('hesap silinince eski içerik işlemini veritabanı yöneticisine yanlış atfetmez',()=>{
  grant();command('create',{key:'AUDIT_'+crypto.randomUUID(),topic:'Test',pool_group:'prototype',prompt:'Test',scope_note:'Test kapsamı',reason:'Denetim kaydı'})
  const otherUser=crypto.randomUUID(),other=JSON.parse(db.sql(`select public.doksana_link_account('${otherUser}',null,null);`)).owner_hash
  db.sql(`select doksana_admin.set_member('${otherUser}',true,'Denetim için ikinci yönetici');delete from doksana_game.guests where id=(select player_id from doksana_auth.accounts where user_id='${user}');`)
  owner=other
  expect(read('audit').items.find((a:{action:string})=>a.action==='create').actor_name).toBe('Silinmiş yönetici')
})
