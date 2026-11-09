import {readFileSync} from 'node:fs'
import {setTimeout} from 'node:timers/promises'
import {beforeAll,afterAll,beforeEach,it,expect} from 'vitest'
import {createDatabase} from '../../scripts/database'

let db:Awaited<ReturnType<typeof createDatabase>>,owner:string,publication:string,copies:string[]
const user='a0000000-0000-4000-8000-000000000001',guest='b'.repeat(64)
const originals=Array.from({length:5},(_,n)=>`90000000-0000-4000-8000-00000000000${n+1}`)
beforeAll(async()=>{
  db=await createDatabase()
  for(const name of ['prototype','daily-content'])db.sql(readFileSync(`tests/fixtures/${name}.sql`,'utf8'))
})
afterAll(()=>db?.close())
beforeEach(()=>{
  db.sql('truncate doksana_game.guests cascade; truncate doksana_game.daily_publications cascade;')
  db.sql(readFileSync('tests/fixtures/daily-schedule.sql','utf8'))
  owner=JSON.parse(db.sql(`select public.doksana_link_account('${user}',null,null);`)).owner_hash
  db.sql(`select doksana_admin.set_member('${user}',true,'Beşli değiştirme testi');`)
  publication=db.sql("select id from doksana_game.daily_publications where play_date=(clock_timestamp() at time zone 'Europe/Istanbul')::date;")
  copies=originals.map(id=>db.sql(`select doksana_admin.clone_version('${id}');`))
  db.sql(`update doksana_content.question_versions set prompt='Yeni sentetik soru' where id='${copies[0]}';`)
})
const literal=(v:unknown)=>`'${JSON.stringify(v).replaceAll("'","''")}'::jsonb`
const revision=()=>Number(db.sql(`select revision from doksana_game.daily_publications where id='${publication}';`))
const payload=()=>({id:publication,expected:revision(),version_ids:copies,reason:'Başlamamış beşliyi güncelle'})
const sql=(body=payload(),request=crypto.randomUUID())=>`select public.doksana_admin_command('${owner}','${request}','replace',${literal(body)});`
const replace=(body=payload(),request=crypto.randomUUID())=>JSON.parse(db.sql(sql(body,request)))
const open=()=>JSON.parse(db.sql(`select public.doksana_open_round('${guest}');`))
const calendar=()=>JSON.parse(db.sql(`select public.doksana_admin_read('${owner}','calendar',null,null);`)).items as {id:string;can_replace:boolean;replacement_blocked_reason:string|null}[]
const selection=()=>db.sql(`select string_agg(question_version_id::text,',' order by position) from doksana_game.daily_questions where publication_id='${publication}';`)
async function sleeping(name:string){
  for(let n=0;n<80;n++){
    if(db.sql(`select count(*) from pg_stat_activity where application_name='${name}' and wait_event='PgSleep';`)==='1')return
    await setTimeout(25)
  }
  throw new Error('Yarış testi kilit aşamasına ulaşamadı.')
}

it('bugünün beşlisini ve açılmış hazır turu birlikte değiştirir; aynı oyuncuya ikinci tur açmaz',()=>{
  const before=open(),expected=revision()
  expect(calendar().find(p=>p.id===publication)?.can_replace).toBe(true)
  expect(replace()).toEqual({id:publication,editor_revision:expected+1})
  expect(selection()).toBe(copies.join(','))
  expect(db.sql(`select string_agg(question_version_id::text,',' order by position) from doksana_game.round_questions where round_id='${before.id}';`)).toBe(copies.join(','))
  const after=open()
  expect(after.id).toBe(before.id);expect(after.closes_at).toBe(before.closes_at)
  expect(after.questions.every((q:{status:string;started_at:string|null})=>q.status==='ready'&&q.started_at===null)).toBe(true)
  expect(db.sql(`select count(*) from doksana_content.question_versions where id in(${originals.map(id=>`'${id}'`).join(',')}) and status='published';`)).toBe('5')
  expect(db.sql('select count(*) from doksana_admin.publication_replacements;')).toBe('0')
  expect(db.sql("select count(*) from doksana_admin.audit where action='replace' and before_value->'questions'<>after_value->'questions';")).toBe('1')
})

it('ilk soru başladıktan sonra değiştirmez; aynı işlem yanıtı kaybolursa yeniden uygulamaz',()=>{
  const round=open(),body=payload(),request=crypto.randomUUID(),result=replace(body,request)
  const started=JSON.parse(db.sql(`select public.doksana_start_round('${guest}','${round.id}',1);`))
  expect(started.questions[0].prompt).toBe('Yeni sentetik soru')
  const current=selection()
  expect(calendar().find(p=>p.id===publication)).toMatchObject({can_replace:false,replacement_blocked_reason:expect.stringContaining('oyun başlamış')})
  expect(()=>replace()).toThrow(/oyun başlamış/)
  expect(replace(body,request)).toEqual(result)
  expect(()=>replace({...body,reason:'Aynı kimlik farklı içerik'},request)).toThrow(/İstek kimliği/)
  expect(selection()).toBe(current)
  expect(db.sql("select count(*) from doksana_admin.audit where action='replace';")).toBe('1')
})

it('yanlış beşli ve eksik cevapta bütün işlemi geri alır; eski yayın ve taslaklar korunur',()=>{
  const before=selection(),body=payload()
  expect(()=>replace({...body,version_ids:[...copies.slice(0,4),copies[0]]})).toThrow()
  db.sql(`update doksana_content.answers set rarity_tier=null where question_version_id='${copies[4]}';`)
  expect(()=>replace(body)).toThrow()
  expect(selection()).toBe(before)
  expect(db.sql(`select count(*) from doksana_content.question_versions where id in(${copies.map(id=>`'${id}'`).join(',')}) and status='draft';`)).toBe('5')
  expect(db.sql('select count(*) from doksana_admin.publication_replacements;')).toBe('0')
  expect(revision()).toBe(body.expected)
})

it('başlamış oyuncunun kaydı silinse de günün kilidini yeniden açmaz',()=>{
  const round=open(),before=selection()
  db.sql(`select public.doksana_start_round('${guest}','${round.id}',1); delete from doksana_game.guests where session_hash='${guest}';`)
  expect(db.sql(`select count(*) from doksana_game.rounds where publication_id='${publication}';`)).toBe('0')
  expect(calendar().find(p=>p.id===publication)?.can_replace).toBe(false)
  expect(()=>replace()).toThrow(/oyun başlamış/)
  expect(selection()).toBe(before)
})

it('eski editör revizyonunu ve geçmiş günün değiştirilmesini reddeder',()=>{
  const old=payload();replace(old)
  expect(()=>replace(old)).toThrow(/güncel/)
  const past=db.sql("select id from doksana_game.daily_publications where play_date=(clock_timestamp() at time zone 'Europe/Istanbul')::date-1;")
  expect(calendar().find(p=>p.id===past)?.can_replace).toBe(false)
  expect(()=>replace({...payload(),id:past,expected:1})).toThrow(/Geçmiş/)
  const future=db.sql("select id from doksana_game.daily_publications where play_date=(clock_timestamp() at time zone 'Europe/Istanbul')::date+1;")
  expect(replace({...payload(),id:future,expected:1}).id).toBe(future)
})

it('ilk soruyu başlatan işlem öndeyse değiştirme bekler ve oyunu korur',async()=>{
  const round=open(),before=selection()
  const starting=db.sqlAsync(`begin; select public.doksana_start_round('${guest}','${round.id}',1); select pg_sleep(1); commit;`,'replacement_start_first')
  await sleeping('replacement_start_first')
  const replacing=db.sqlAsync(sql(),'replacement_waits')
  const rejected=expect(replacing).rejects.toThrow(/oyun başlamış/)
  await starting;await rejected
  expect(selection()).toBe(before)
})

it('değiştirme öndeyse bekleyen başlangıç ve yeni tur güncel soruları kullanır',async()=>{
  const round=open()
  const replacing=db.sqlAsync(`begin; ${sql()} select pg_sleep(1); commit;`,'replacement_first')
  await sleeping('replacement_first')
  const starting=db.sqlAsync(`select public.doksana_start_round('${guest}','${round.id}',1);`,'start_waits_replacement')
  const newcomer='c'.repeat(64)
  const opening=db.sqlAsync(`select public.doksana_open_round('${newcomer}');`,'open_waits_replacement')
  await replacing
  expect(JSON.parse(await starting).questions[0].prompt).toBe('Yeni sentetik soru')
  const opened=JSON.parse(await opening)
  expect(db.sql(`select string_agg(question_version_id::text,',' order by position) from doksana_game.round_questions where round_id='${opened.id}';`)).toBe(copies.join(','))
})

it('yönetici olmayanı ve ham izin tablosu üzerinden kilit aşmayı reddeder',()=>{
  for(const role of ['anon','authenticated','service_role']){
    expect(()=>db.sql(`set role ${role}; select * from doksana_admin.publication_replacements;`)).toThrow(/permission denied/)
    expect(()=>db.sql(`set role ${role}; delete from doksana_admin.publication_plays;`)).toThrow(/permission denied/)
    expect(()=>db.sql(`set role ${role}; select doksana_admin.replace_unplayed('${owner}','${crypto.randomUUID()}',${literal(payload())});`)).toThrow(/permission denied/)
  }
  expect(()=>db.sql(`update doksana_game.daily_publications set status='draft',published_at=null where id='${publication}';`)).toThrow(/değiştirilemez/)
  db.sql(`select doksana_admin.set_member('${user}',false,'Yetki kaldırma testi');`)
  expect(()=>replace()).toThrow(/Yönetici/)
})
