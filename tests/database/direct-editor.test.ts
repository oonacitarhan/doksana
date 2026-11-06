import{readFileSync}from'node:fs'
import{beforeAll,afterAll,it,expect}from'vitest'
import{createDatabase}from'../../scripts/database'
let db:Awaited<ReturnType<typeof createDatabase>>,owner:string
const user='b0000000-0000-4000-8000-000000000001'
beforeAll(async()=>{db=await createDatabase();for(const f of ['prototype','daily-content','daily-schedule'])db.sql(readFileSync(`tests/fixtures/${f}.sql`,'utf8'));owner=JSON.parse(db.sql(`select public.doksana_link_account('${user}',null,null);`)).owner_hash;db.sql(`select doksana_admin.set_member('${user}',true,'Test yetkisi');`)})
afterAll(()=>db?.close())
const literal=(v:unknown)=>`'${JSON.stringify(v).replaceAll("'","''")}'::jsonb`
const command=(action:string,payload:unknown,request=crypto.randomUUID())=>JSON.parse(db.sql(`select public.doksana_admin_command('${owner}','${request}','${action}',${literal(payload)});`))
const detail=(id:string)=>JSON.parse(db.sql(`select public.doksana_admin_read('${owner}','detail','${id}',null);`))
it('yeni revizyon komutu DB sınırında da kapalıdır',()=>{expect(()=>command('clone',{id:'90000000-0000-4000-8000-000000000001',reason:'Kapalı revizyon'})).toThrow(/kapalı/)})
it('kaynak ve inceleme onayı olmadan eksiksiz cevap kaydı doğrudan hazırdır; kanonik yazım otomatik kabul edilir',()=>{
 const row=command('create',{key:'DIRECT_TEST',topic:'Test',pool_group:'primary',prompt:'Test sorusu',scope_note:'Test kapsamı',reason:'Yeni soru'})
 const d=detail(row.id),original=detail('90000000-0000-4000-8000-000000000001')
 d.answers=[{...original.answers[0],id:crypto.randomUUID(),tier:5,spellings:[],sources:[]}];d.sources=[];d.checks={scope:false,answers:false,aliases:false,evidence:false}
 command('save',{id:row.id,expected:0,document:d,reason:'Cevabı ekle'})
 const saved=detail(row.id);expect(saved.issues).toEqual([]);expect(saved.sources).toEqual([]);expect(saved.answers[0].spellings).toContainEqual(expect.objectContaining({kind:'canonical',approved:true}))
 const expected=saved.editor_revision;const retry=crypto.randomUUID(),payload={id:row.id,expected,document:saved,reason:'Tek etkili kayıt'}
 expect(command('save',payload,retry)).toEqual(command('save',payload,retry))
})
it('hazır taslak günlük planlamada otomatik sabitlenir; eski sonuç/sürüm değiştirilmez',()=>{
 const draft=db.sql("select doksana_admin.clone_version('90000000-0000-4000-8000-000000000001');")
 const day=db.sql("select ((clock_timestamp()at time zone'Europe/Istanbul')::date+8)::text;")
 const ids=[draft,...Array.from({length:4},(_,i)=>`90000000-0000-4000-8000-00000000000${i+2}`)]
 const publication=command('schedule',{id:null,expected:null,day,version_ids:ids,is_demo:true,scoring_version:'direct-v1',reason:'Test beşlisi'})
 const request=crypto.randomUUID(),payload={id:publication.id,expected:publication.editor_revision,reason:'Beşliyi planla'}
 expect(command('plan',payload,request)).toEqual(command('plan',payload,request));expect(detail(draft).status).toBe('published')
 expect(()=>db.sql(`update doksana_content.question_versions set prompt='Kaçak değişiklik'where id='${draft}';`)).toThrow(/Yayımlanmış/)
})
