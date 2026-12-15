import { readFileSync } from 'node:fs'
import { beforeAll,afterAll,beforeEach,it,expect } from 'vitest'
import { createDatabase } from '../../scripts/database'
let db:Awaited<ReturnType<typeof createDatabase>>
let day:string
beforeAll(async()=>{
  db=await createDatabase()
  for(const name of ['prototype','daily-content','daily-schedule','leaderboard'])db.sql(readFileSync(`tests/fixtures/${name}.sql`,'utf8'))
  day=db.sql("select ((clock_timestamp() at time zone 'Europe/Istanbul')::date-2)::text;")
})
afterAll(()=>db?.close())
beforeEach(()=>db.sql('truncate doksana_game.guests cascade;'))
const account=()=>JSON.parse(db.sql('select public.doksana_link_account(gen_random_uuid(),null,null);')).owner_hash as string
const profile=(hash:string)=>JSON.parse(db.sql(`select public.doksana_profile('${hash}');`))
const setName=(hash:string,name:string)=>JSON.parse(db.sql(`select public.doksana_set_nickname('${hash}','${name}');`))
const scored=(name:string|null,score:number,options='')=>db.sql(`select doksana_test.scored_player(${name?`'${name}'`:'null'},${score},'${day}'${options});`)
const board=()=>JSON.parse(db.sql(`select public.doksana_leaderboard('${day}');`))
const mine=(owner:string)=>JSON.parse(db.sql(`select public.doksana_my_rank('${owner}','${day}');`))
it('takma ad seçilmezse boş kalır; 3–24 karakter ve izinli yazımları DB denetler',()=>{
  const owner=account();expect(profile(owner)).toEqual({nickname:null})
  for(const name of ['ab','a'.repeat(25),'Ad Soyad','<script>','😀😀😀'])expect(()=>setName(owner,name)).toThrow(/Takma ad/)
  expect(setName(owner,'Çağrı_9')).toEqual({nickname:'Çağrı_9'})
  expect(()=>setName('a'.repeat(64),'Baska_9')).toThrow(/Hesap/)
})
it('Türkçe/ASCII ve harf büyüklüğü aynı benzersiz addır; yarışta tek hesap kazanır',async()=>{
  const a=account(),b=account()
  const values=await Promise.allSettled([['Çağrı_9',a],['CAGRI_9',b]].map(([name,owner],n)=>db.sqlAsync(`select public.doksana_set_nickname('${owner}','${name}');`,`nickname_${n}`)))
  expect(values.filter(v=>v.status==='fulfilled')).toHaveLength(1)
  const winner=values[0].status==='fulfilled'?a:b
  const old=profile(winner).nickname
  const before=db.sql('select updated_at from doksana_auth.profiles;')
  setName(winner,old);expect(db.sql('select updated_at from doksana_auth.profiles;')).toBe(before)
  expect(setName(winner,'Yeni_Ad')).toEqual({nickname:'Yeni_Ad'})
})
it('yalnız adlı Google hesaplarının resmî sonuçları 1,1,3 sıralanır; kimlik/cevap sızmaz',()=>{
  scored('Ada_1',500);scored('Bora_1',500);const owner=scored('Cem_1',400)
  scored(null,500);scored(null,500,',false');scored('Antrenman_1',500,",true,'practice'")
  const result=board();expect(result.total_players).toBe(3)
  expect(result.entries.map((v:{rank:number})=>v.rank)).toEqual([1,1,3])
  expect(result.entries.map((v:{doksana_goals:number})=>v.doksana_goals)).toEqual([5,5,4])
  expect(mine(owner)).toMatchObject({eligible:true,rank:3,total_points:400,doksana_goals:4,nickname:'Cem_1'})
  expect(JSON.stringify(result)).not.toMatch(/user_id|player_id|owner_hash|@|answer|question/)
})
it('doksana sayısı 100 puanlık golleri sayar ama eşit puan sırasını bozmaz',()=>{
  const a=scored('Alper_1',0,",true,'official',false")
  const b=scored('Bora_1',200)
  db.sql(`
    update doksana_game.round_questions q
    set status='goal',points=40,
      accepted_answer_id=(select id from doksana_content.answers where question_version_id=q.question_version_id and rarity_tier=2 limit 1),
      started_at=p.opens_at+interval '1 second',
      deadline=p.opens_at+interval '31 seconds',
      finalized_at=p.opens_at+interval '2 seconds'
    from doksana_game.rounds r join doksana_game.guests g on g.id=r.guest_id
      join doksana_game.daily_publications p on p.id=r.publication_id
    where q.round_id=r.id and g.session_hash='${a}';
    select doksana_game.reconcile_round(r.id,clock_timestamp())
    from doksana_game.rounds r join doksana_game.guests g on g.id=r.guest_id
    where g.session_hash='${a}';
  `)
  const result=board()
  expect(result.entries).toEqual([
    {rank:1,nickname:'Alper_1',total_points:200,doksana_goals:0},
    {rank:1,nickname:'Bora_1',total_points:200,doksana_goals:2},
  ])
  expect(mine(a)).toMatchObject({eligible:true,rank:1,total_points:200,doksana_goals:0})
  expect(mine(b)).toMatchObject({eligible:true,rank:1,total_points:200,doksana_goals:2})
})
it('demo ve gelecek gün kamu listesine girmez; adı olmayanın kendi sırası yoktur',()=>{
  const owner=scored(null,500);expect(mine(owner)).toMatchObject({eligible:false,reason:'nickname'})
  expect(JSON.parse(db.sql('select public.doksana_leaderboard(null);'))).toMatchObject({available:false,reason:'demo'})
  expect(()=>db.sql("select public.doksana_leaderboard('2099-01-01');")).toThrow(/Gelecek/)
})
it('en fazla 50 kişi gösterir; dışarıdaki kişinin aynı puanlı kendi sırası korunur',()=>{
  db.sql(`select doksana_test.scored_player('Oyuncu_'||lpad(n::text,3,'0'),case when n=1 then 500 else 400 end,'${day}') from generate_series(1,60)n;`)
  const owner=db.sql("select g.session_hash from doksana_game.guests g join doksana_auth.profiles p on p.player_id=g.id where p.display_name='Oyuncu_060';")
  const result=board();expect(result.entries).toHaveLength(50);expect(result.total_players).toBe(60)
  expect(result.entries.some((v:{nickname:string})=>v.nickname==='Oyuncu_060')).toBe(false)
  expect(mine(owner)).toMatchObject({eligible:true,rank:2,total_points:400})
})
it('gece yarısında yarım kalmış resmî sonucu kesinleştirir; tekrarda ikinci kayıt yoktur',()=>{
  scored('Geciken_1',100,",true,'official',false")
  expect(db.sql('select count(*) from doksana_game.official_results;')).toBe('0')
  expect(board()).toMatchObject({ready:true,total_players:1,entries:[{total_points:100}]})
  board();expect(db.sql('select count(*) from doksana_game.official_results;')).toBe('1')
})
it('anon/authenticated profil ve sıralama RPC’sini doğrudan çağıramaz',()=>{
  for(const role of ['anon','authenticated'])expect(()=>db.sql(`set role ${role};select public.doksana_leaderboard('${day}');`)).toThrow(/permission denied/)
  expect(()=>db.sql('set role service_role;select * from doksana_auth.profiles;')).toThrow(/permission denied/)
})
it('kapanışta 100 kayıtlık gruplar bitmeden kısmi sıralama sunmaz',()=>{
  db.sql(`select doksana_test.scored_player('Bekleyen_'||lpad(n::text,3,'0'),100,'${day}',true,'official',false) from generate_series(1,101)n;`)
  expect(board()).toMatchObject({available:true,ready:false})
  expect(db.sql('select count(*) from doksana_game.official_results;')).toBe('100')
  expect(board()).toMatchObject({ready:true,total_players:101})
  expect(db.sql('select count(*) from doksana_game.official_results;')).toBe('101')
})
it('adı değiştirmek puanı/sırayı değiştirmez; yeni ad geçmiş listede görünür',()=>{
  const owner=scored('Eski_Ad',400);scored('Birinci_Ad',500)
  expect(mine(owner)).toMatchObject({rank:2,total_points:400})
  setName(owner,'Yeni_Ad')
  expect(board().entries[1]).toMatchObject({rank:2,nickname:'Yeni_Ad',total_points:400})
})
