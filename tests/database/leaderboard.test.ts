import { readFileSync } from 'node:fs'
import { beforeAll,afterAll,beforeEach,it,expect } from 'vitest'
import { createDatabase } from '../../scripts/database'
import { parseLeaderboard,parseMyRank } from '../../shared/leaderboard'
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
  expect(mine(owner)).toMatchObject({eligible:true,rank:3,total_points:400,nickname:'Cem_1'})
  expect(JSON.stringify(result)).not.toMatch(/user_id|player_id|owner_hash|@|answer|question/)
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
it('50. sıra sınırını aşan eşit puanlarda rekabet sırası ve alfabetik sıra korunur',()=>{
  db.sql(`
    select doksana_test.scored_player('Ust_'||lpad(n::text,3,'0'),500,'${day}') from generate_series(1,10)n;
    select doksana_test.scored_player('Orta_'||lpad(n::text,3,'0'),400,'${day}') from generate_series(1,50)n;
    select doksana_test.scored_player('Alt_'||lpad(n::text,3,'0'),300,'${day}') from generate_series(1,5)n;
  `)
  const result=parseLeaderboard(board())
  expect(result).toMatchObject({available:true,ready:true,total_players:65})
  if(!result.available||!result.ready)throw new Error('beklenmeyen durum')
  expect(result.entries).toHaveLength(50)
  expect(result.entries.slice(0,10).every(r=>r.rank===1&&r.total_points===500)).toBe(true)
  expect(result.entries.slice(10,50).every(r=>r.rank===11&&r.total_points===400)).toBe(true)
  expect(result.entries[10].nickname).toBe('Orta_001')
  expect(result.entries[49].nickname).toBe('Orta_040')
  const ownerOf=(name:string)=>db.sql(`select g.session_hash from doksana_game.guests g join doksana_auth.profiles p on p.player_id=g.id where p.display_name='${name}';`)
  expect(parseMyRank(mine(ownerOf('Orta_040')))).toMatchObject({eligible:true,rank:11,total_points:400,nickname:'Orta_040'})
  expect(parseMyRank(mine(ownerOf('Orta_041')))).toMatchObject({eligible:true,rank:11,total_points:400,nickname:'Orta_041'})
  expect(parseMyRank(mine(ownerOf('Alt_001')))).toMatchObject({eligible:true,rank:61,total_points:300,nickname:'Alt_001'})
})
it('500 ve 0 puanda kişisel sıra doğrudur; silme isteği oyuncuyu hemen listeden çıkarır',()=>{
  const lider1=scored('Lider_1',500),lider2=scored('Lider_2',500)
  scored('Orta_1',200)
  const sifir1=scored('Sifir_1',0),sifir2=scored('Sifir_2',0)
  scored(null,500);scored(null,500,',false')
  expect(parseLeaderboard(board())).toMatchObject({available:true,ready:true,total_players:5})
  expect(parseMyRank(mine(lider1))).toMatchObject({eligible:true,rank:1,total_points:500})
  expect(parseMyRank(mine(lider2))).toMatchObject({eligible:true,rank:1,total_points:500})
  expect(parseMyRank(mine(sifir1))).toMatchObject({eligible:true,rank:4,total_points:0})
  expect(parseMyRank(mine(sifir2))).toMatchObject({eligible:true,rank:4,total_points:0})
  db.sql(`select public.doksana_request_deletion('${lider1}');`)
  const after=parseLeaderboard(board())
  expect(after).toMatchObject({available:true,ready:true,total_players:4})
  if(!after.available||!after.ready)throw new Error('beklenmeyen durum')
  expect(after.entries.some(r=>r.nickname==='Lider_1')).toBe(false)
  expect(parseMyRank(mine(lider2))).toMatchObject({eligible:true,rank:1,total_points:500})
  expect(parseMyRank(mine(sifir1))).toMatchObject({eligible:true,rank:3,total_points:0})
})
it('misafir turu hesaba bağlandığında puan indeksi korunur; tetikleyici doğrudan çağrılamaz',()=>{
  const guestFinal=scored(null,500,',false')
  const finalRound=db.sql(`select r.id from doksana_game.rounds r join doksana_game.guests g on g.id=r.guest_id where g.session_hash='${guestFinal}';`)
  expect(db.sql(`select official_points from doksana_game.rounds where id='${finalRound}';`)).toBe('500')
  expect(board().total_players).toBe(0)
  const claimed1=JSON.parse(db.sql(`select public.doksana_link_account(gen_random_uuid(),'${guestFinal}','${finalRound}');`))
  expect(claimed1.claim).toBe('claimed')
  setName(claimed1.owner_hash,'Misafir_500')
  expect(parseLeaderboard(board())).toMatchObject({available:true,ready:true,total_players:1,entries:[{rank:1,nickname:'Misafir_500',total_points:500}]})
  expect(parseMyRank(mine(claimed1.owner_hash))).toMatchObject({eligible:true,rank:1,total_points:500,nickname:'Misafir_500'})

  const guestOpen=scored(null,300,",false,'official',false")
  const openRound=db.sql(`select r.id from doksana_game.rounds r join doksana_game.guests g on g.id=r.guest_id where g.session_hash='${guestOpen}';`)
  expect(db.sql(`select coalesce(official_points::text,'null') from doksana_game.rounds where id='${openRound}';`)).toBe('null')
  const claimed2=JSON.parse(db.sql(`select public.doksana_link_account(gen_random_uuid(),'${guestOpen}','${openRound}');`))
  expect(claimed2.claim).toBe('claimed')
  setName(claimed2.owner_hash,'Misafir_300')
  expect(db.sql(`select official_points from doksana_game.rounds where id='${openRound}';`)).toBe('300')
  expect(parseLeaderboard(board())).toMatchObject({available:true,ready:true,total_players:2})
  expect(parseMyRank(mine(claimed2.owner_hash))).toMatchObject({eligible:true,rank:2,total_points:300,nickname:'Misafir_300'})

  for(const role of ['anon','authenticated','service_role']){
    expect(()=>db.sql(`set role ${role};select doksana_game.sync_official_points();`)).toThrow(/permission denied/)
  }
})
it('binlerce oyunculu günde kısmi indeks taraması kullanır ve eski tam sıralamayla aynı sonucu verir',()=>{
  db.sql(`
    do $$
    declare pub doksana_game.daily_publications;
    begin
      select * into pub from doksana_game.daily_publications where play_date='${day}';
      with nums as (select g as n from generate_series(1,3200) g),
      ins_guests as (
        insert into doksana_game.guests(session_hash)
        select encode(sha256(convert_to('bulk-'||n,'UTF8')),'hex') from nums
        returning id,session_hash
      ),
      numbered as (
        select id,session_hash,row_number() over(order by id) as n from ins_guests
      ),
      ins_accounts as (
        insert into doksana_auth.accounts(user_id,player_id)
        select gen_random_uuid(),id from numbered where n<=3000
        returning player_id
      ),
      ins_profiles as (
        insert into doksana_auth.profiles(player_id,display_name)
        select n.id,'Toplu_'||lpad(n.n::text,4,'0')
        from numbered n join ins_accounts a on a.player_id=n.id
      ),
      ins_rounds as (
        insert into doksana_game.rounds(guest_id,mode,publication_id,closes_at)
        select id,'official',pub.id,pub.closes_at from numbered
        returning id,guest_id
      )
      insert into doksana_game.official_results(round_id,total_points,completed_at)
      select r.id,(((n.n - 1) % 26) * 20)::smallint,pub.closes_at
      from ins_rounds r join numbered n on n.id=r.guest_id;
    end $$;
    analyze doksana_game.rounds,doksana_auth.profiles,doksana_auth.accounts,doksana_game.official_results;
  `)
  const pubId=db.sql(`select id from doksana_game.daily_publications where play_date='${day}';`)
  expect(db.sql(`select count(*) from doksana_game.rounds where publication_id='${pubId}' and official_points is not null;`)).toBe('3200')

  const result=parseLeaderboard(board())
  expect(result).toMatchObject({available:true,ready:true,total_players:3000})
  if(!result.available||!result.ready)throw new Error('beklenmeyen durum')
  expect(result.entries).toHaveLength(50)

  const sample=JSON.parse(db.sql(`
    select jsonb_build_object('hash',g.session_hash,'player_id',g.id,'points',r.official_points)
    from doksana_game.rounds r
    join doksana_game.guests g on g.id=r.guest_id
    join doksana_auth.profiles p on p.player_id=g.id
    where r.publication_id='${pubId}' and r.official_points=260
    limit 1;
  `))
  const legacyRank=Number(db.sql(`select rank from doksana_game.ranked_players('${pubId}') where player_id='${sample.player_id}';`))
  const actual=parseMyRank(mine(sample.hash))
  expect(actual).toMatchObject({eligible:true,rank:legacyRank,total_points:260})

  const explain=(query:string)=>JSON.parse(db.sql(`explain (analyze, buffers, format json) ${query}`))[0]
  const planText=(node:unknown)=>JSON.stringify(node)

  const unfinalizedPlan=explain(`
    select 1 from doksana_game.rounds r join doksana_auth.accounts a on a.player_id=r.guest_id
    where r.publication_id='${pubId}' and r.mode='official' and r.official_points is null
  `)
  expect(planText(unfinalizedPlan)).toContain('rounds_official_unfinalized_idx')
  expect(planText(unfinalizedPlan)).not.toContain('"Node Type":"Seq Scan","Relation Name":"rounds"')

  const top50Plan=explain(`
    select p.display_name,p.nickname_key,r.official_points
    from doksana_game.rounds r join doksana_auth.profiles p on p.player_id=r.guest_id
    where r.publication_id='${pubId}' and r.mode='official' and r.official_points is not null
    order by r.official_points desc,p.nickname_key collate "C"
    limit 50
  `)
  expect(planText(top50Plan)).toContain('rounds_official_score_idx')
  expect(planText(top50Plan)).not.toContain('"Node Type":"Seq Scan","Relation Name":"rounds"')

  const myRoundPlan=explain(`
    select r.official_points from doksana_game.rounds r
    where r.guest_id='${sample.player_id}' and r.publication_id='${pubId}'
      and r.mode='official' and r.official_points is not null
  `)
  expect(planText(myRoundPlan)).toContain('one_official_round')

  const myRankCountPlan=explain(`
    select 1 + count(*) from doksana_game.rounds r join doksana_auth.profiles p on p.player_id=r.guest_id
    where r.publication_id='${pubId}' and r.mode='official'
      and r.official_points is not null and r.official_points > 480
  `)
  expect(planText(myRankCountPlan)).toContain('rounds_official_score_idx')
  expect(planText(myRankCountPlan)).not.toContain('"Node Type":"Sort"')

  const legacyMyRankPlan=explain(`
    select * from doksana_game.ranked_players('${pubId}') where player_id='${sample.player_id}'
  `)
  expect(myRankCountPlan['Execution Time']).toBeLessThan(legacyMyRankPlan['Execution Time'])
})
