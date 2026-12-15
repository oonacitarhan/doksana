import { readFileSync } from 'node:fs'
import { afterAll, beforeAll, expect, it } from 'vitest'
import { createDatabase } from '../../scripts/database'
import { importResearch } from '../../scripts/research'
let db: Awaited<ReturnType<typeof createDatabase>>
const version='ca000000-0000-4000-8000-000000000001', gameVersion='90000000-0000-4000-8000-000000000001'
const quote=(v:string)=>"'"+v.replaceAll("'","''")+"'"
beforeAll(async()=>{
  db=await createDatabase()
  for(const file of ['prototype','daily-content','daily-schedule'])db.sql(readFileSync(`tests/fixtures/${file}.sql`,'utf8'))
  db.sql(`insert into doksana_content.questions(key,topic,pool_group)values('MATCH-TEST','Sentetik eşleştirme','prototype');
    insert into doksana_content.question_versions(id,question_key,revision,prompt,scope_note)values('${version}','MATCH-TEST',1,'Sentetik isimler','Yalnız test');`)
  for(const [name,tier,kind] of [['Fatihspor',2,'kulüp'],['Fatih Karagümrük',5,'kulüp'],['Amed Sportif Faaliyetler',4,'kulüp'],['Can Bartu',3,'futbolcu'],['2002',5,'turnuva yılı'],['1860 München',4,'kulüp'],['Abc Defg',1,'futbolcu']] as const) {
    db.sql(`with e as(insert into doksana_content.entities(kind,canonical_name)values('${kind}',${quote(name)}) returning id)
      insert into doksana_content.answers(question_version_id,entity_id,display_name,rarity_tier,rarity_rationale,rarity_confidence,goal_side)
      select '${version}',id,${quote(name)},${tier},'Sentetik','low','left' from e;`)
  }
})
afterAll(()=>db?.close())
const matches=(text:string,id=version)=>JSON.parse(db.sql(`select coalesce(jsonb_agg(jsonb_build_object('name',a.display_name,'points',a.points,'kind',m.match_kind,'distance',m.distance) order by m.rank),'[]')
  from doksana_content.match_answers('${id}',${quote(text)})m join doksana_content.answers a on a.id=m.answer_id;`))
it('tam cevap, kısa addan veya benzer yüksek puanlı cevaptan önce gelir',()=>{
  expect(matches('FATİHSPOR')[0]).toMatchObject({name:'Fatihspor',points:40,kind:'exact'})
  expect(matches('Fatih')[0]).toMatchObject({name:'Fatih Karagümrük',points:100,kind:'short'})
  expect(matches('Arda',gameVersion).map((v:{points:number})=>v.points)).toEqual([100,40])
  expect(matches('Arda Turan',gameVersion)[0]).toMatchObject({name:'Arda Turan',points:40,kind:'exact'})
})
it('anlamlı parçayı kabul eder; genel kelimeyi, rastgele alt dizgiyi ve başka sorunun cevabını reddeder',()=>{
  expect(matches('amed')[0].name).toBe('Amed Sportif Faaliyetler')
  expect(matches('amed sportif')[0].name).toBe('Amed Sportif Faaliyetler')
  expect(matches('Bartu')[0].name).toBe('Can Bartu')
  for(const word of ['sportif','spor','faaliyetler','sportif faaliyetler','kulübü','fat','am','arda'])expect(matches(word)).toEqual([])
  expect(matches('Fatih',gameVersion)).toEqual([])
})
it('eksik/fazla/yanlış harfi ve komşu harf değişimini sınırlı kabul eder; kısa ad ve sayıyı bulanık eşleştirmez',()=>{
  for(const word of ['fati','fatihh','fatihpsor'])expect(matches(word).length).toBeGreaterThan(0)
  expect(matches('fatihpsor')[0]).toMatchObject({name:'Fatihspor',kind:'fuzzy',distance:1})
  expect(matches('Arda Gluer',gameVersion)[0]).toMatchObject({name:'Arda Güler',distance:1})
  expect(matches('Ardx Gluer',gameVersion)[0]).toMatchObject({name:'Arda Güler',distance:2})
  expect(matches('Amed Sportfi Faaliyetler')[0]).toMatchObject({name:'Amed Sportif Faaliyetler',distance:1})
  expect(matches('Abx Defg')[0]).toMatchObject({name:'Abc Defg',distance:1})
  expect(matches('Axc Deyg')).toEqual([]) // Boşluk, yedi harfli adı sekiz harf eşiğine taşımaz.
  for(const word of ['cam','2003','1960 munchen','xatihxxor'])expect(matches(word)).toEqual([])
  expect(matches('can')[0].name).toBe('Can Bartu')
})
it('Damerau–Levenshtein sınırını, simetriyi ve kısa devreyi korur',()=>{
  for(const [a,b,d]of [['ab','ba',1],['abcd','abdc',1],['abcdef','abqdef',1],['abcd','axyz',3],['','ab',2]]as const){
    for(const [left,right]of [[a,b],[b,a]])expect(Number(db.sql(`select doksana_content.bounded_distance(${quote(left)},${quote(right)},2);`))).toBe(d)
  }
})
it('bantlı uzaklık bağımsız tam matris hesabıyla aynı eşikleri verir',()=>{
  function reference(a:string,b:string){
    const rows=Array.from({length:a.length+1},(_,i)=>Array.from({length:b.length+1},(_,j)=>i?j?0:i:j))
    for(let i=1;i<=a.length;i++)for(let j=1;j<=b.length;j++){
      rows[i][j]=Math.min(rows[i-1][j]+1,rows[i][j-1]+1,rows[i-1][j-1]+Number(a[i-1]!==b[j-1]))
      if(i>1&&j>1&&a[i-1]===b[j-2]&&a[i-2]===b[j-1])rows[i][j]=Math.min(rows[i][j],rows[i-2][j-2]+1)
    }
    return rows[a.length][b.length]
  }
  const alphabet=['','a','b','aa','ab','ba','bb','aba','bab','abba','baab','abcabc','acbacb','abcdef','abcedf','axcdxf']
  const cases=alphabet.flatMap(a=>alphabet.flatMap(b=>[0,1,2].map(limit=>({a,b,limit,expected:Math.min(reference(a,b),limit+1)}))))
  const values=cases.map(({a,b,limit},n)=>`(${n},${quote(a)},${quote(b)},${limit})`).join(',')
  const actual=JSON.parse(db.sql(`select jsonb_agg(doksana_content.bounded_distance(a,b,k)order by n) from(values${values})t(n,a,b,k);`))
  expect(actual).toEqual(cases.map(v=>v.expected))
})
it('elle kısa adlar otomatiğin yerini alır; genel kelime ve aşırı koleksiyon kaydedilemez',()=>{
  db.sql(`update doksana_content.answers set short_forms=array['Diyarbakır'] where question_version_id='${version}' and display_name='Amed Sportif Faaliyetler';`)
  expect(matches('diyarbakir')[0].name).toBe('Amed Sportif Faaliyetler')
  expect(matches('amed')).toEqual([])
  db.sql(`update doksana_content.answers set short_forms='{}' where question_version_id='${version}' and display_name='Amed Sportif Faaliyetler';`)
  expect(matches('amed')).toEqual([])
  expect(matches('Amed Sportif Faaliyetler')[0].points).toBe(80)
  expect(()=>db.sql(`update doksana_content.answers set short_forms=array['sportif'] where question_version_id='${version}';`)).toThrow(/check constraint/)
  expect(()=>db.sql(`update doksana_content.answers set short_forms=array_fill('test'::text,array[21]) where question_version_id='${version}';`)).toThrow(/check constraint/)
  db.sql(`update doksana_content.answers set short_forms=null where question_version_id='${version}';`)
})
it('kısa ad ayarı editörde kaydedilir, audit/kopyaya taşınır; eski ayrıntı RPC’si uyumludur',()=>{
  const user=crypto.randomUUID(),owner=JSON.parse(db.sql(`select public.doksana_link_account('${user}',null,null);`)).owner_hash
  db.sql(`select doksana_admin.set_member('${user}',true,'Kısa ad editör testi');`)
  const detail=()=>JSON.parse(db.sql(`select public.doksana_admin_matching_detail('${owner}','${version}');`))
  const doc=detail();doc.answers.find((a:{display_name:string})=>a.display_name==='Amed Sportif Faaliyetler').short_forms=['Diyarbakır']
  const payload=JSON.stringify({id:version,expected:doc.editor_revision,document:doc,reason:'Elle kısa ad denemesi'})
  db.sql(`select public.doksana_admin_command('${owner}',gen_random_uuid(),'save',${quote(payload)}::jsonb);`)
  expect(detail().answers.find((a:{display_name:string})=>a.display_name==='Amed Sportif Faaliyetler').short_forms).toEqual(['Diyarbakır'])
  const oldDetail=JSON.parse(db.sql(`select public.doksana_admin_read('${owner}','detail','${version}',null);`))
  expect(oldDetail.answers.every((a:object)=>!('short_forms'in a))).toBe(true)
  const audit=JSON.parse(db.sql(`select after_value from doksana_admin.audit where action='save' order by id desc limit 1;`))
  expect(audit.answers.find((a:{display_name:string})=>a.display_name==='Amed Sportif Faaliyetler').short_forms).toEqual(['Diyarbakır'])
  const clone=db.sql(`select doksana_admin.clone_version('${version}');`)
  expect(matches('Diyarbakır',clone)[0].name).toBe('Amed Sportif Faaliyetler')
  db.sql(`update doksana_content.answers set short_forms=null where question_version_id='${version}';`)
  const preview=JSON.parse(db.sql(`select public.doksana_admin_preview('${owner}','${version}','fatih');`))
  expect(preview.matches[0]).toMatchObject({answer:'Fatih Karagümrük',points:100,selected:true,match_kind:'short'})
  expect(()=>db.sql(`update doksana_content.answers set short_forms=array['Kaçak'] where question_version_id='${gameVersion}';`)).toThrow(/Yayımlanmış/)
})
it('oyun kısa/yanlış yazımı tek gol yazar; tekrar puan eklemez, mevcut sonuç/süre değişmez',()=>{
  const hash='c'.repeat(64)
  const round=JSON.parse(db.sql(`select public.doksana_open_round('${hash}');`))
  const active=JSON.parse(db.sql(`select public.doksana_start_round('${hash}','${round.id}',1);`))
  const request=crypto.randomUUID()
  const send=()=>JSON.parse(db.sql(`select public.doksana_answer('${hash}','${round.id}',1,'${request}','Arda');`))
  expect(send()).toMatchObject({outcome:'goal',duplicate:false,state:{total_points:100}})
  expect(send()).toMatchObject({outcome:'goal',duplicate:true,state:{total_points:100}})
  expect(db.sql(`select matcher_version from doksana_game.submissions where round_id='${round.id}';`)).toBe('tolerant-v2')
  expect(send().state.questions[0].deadline).toBe(active.questions[0].deadline)
  expect(send().state.questions[0].answer).toBe('Arda Güler')
  for(const role of ['anon','authenticated','service_role'])expect(()=>db.sql(`set role ${role};select * from doksana_content.match_answers('${version}','Fatih');`)).toThrow(/permission denied/)
})
it('aynı puanlı ortak yazımda seçim tekrarlarda sabittir',()=>{
  db.sql(`insert into doksana_content.answer_spellings(question_version_id,answer_id,spelling,kind,ambiguous)
    select '${version}',id,'Ortak','alias',true from doksana_content.answers where question_version_id='${version}' and points=80;`)
  const first=matches('Ortak')
  expect(first.map((v:{name:string})=>v.name)).toEqual(['1860 München','Amed Sportif Faaliyetler'])
  expect(matches('ORTAK')).toEqual(first)
})
it('uzun dizgelerde yeniden kullanılan bant hücreleri eski uzaklık sızdırmaz',()=>{
  function reference(a:string,b:string){
    const rows=Array.from({length:a.length+1},(_,i)=>Array.from({length:b.length+1},(_,j)=>i?j?0:i:j))
    for(let i=1;i<=a.length;i++)for(let j=1;j<=b.length;j++){
      rows[i][j]=Math.min(rows[i-1][j]+1,rows[i][j-1]+1,rows[i-1][j-1]+Number(a[i-1]!==b[j-1]))
      if(i>1&&j>1&&a[i-1]===b[j-2]&&a[i-2]===b[j-1])rows[i][j]=Math.min(rows[i][j],rows[i-2][j-2]+1)
    }
    return rows[a.length][b.length]
  }
  const pairs:[string,string][]=[
    ['gheorghe popescu','gheorge popescu'],
    ['gheorghe popescu','gheorghe popesuc'],
    ['gheorghe popescu','gheorghep opescu'],
    ['florin andone','florin andoen'],
    ['florin andone','florin andonexx'],
    ['florin andone','xflorin andonex'],
    ['abcdefghijkl','abxdefghiykl'],
    ['abcdefghijkl','abxdefghiykz'],
    ['abcdefghijkl','bacdefghijlk'],
    ['abcdefghijkl','abcdefghij'],
    ['abcdefghijkl','abcdefghi'],
    ['aaaaaaaaaaaa','aaabaaaaabaa'],
    ['aaaaaaaaaaaa','aaabaaabaaab'],
  ]
  const cases=pairs.flatMap(([a,b])=>[[a,b],[b,a]] as [string,string][]).flatMap(([a,b])=>[0,1,2].map(limit=>({a,b,limit,expected:Math.min(reference(a,b),limit+1)})))
  const values=cases.map(({a,b,limit},n)=>`(${n},${quote(a)},${quote(b)},${limit})`).join(',')
  const actual=JSON.parse(db.sql(`select jsonb_agg(doksana_content.bounded_distance(a,b,k)order by n) from(values${values})t(n,a,b,k);`))
  expect(actual).toEqual(cases.map(v=>v.expected))
})
it('taslak (points null) cevapları eşleştirmez',()=>{
  db.sql(`with e as(insert into doksana_content.entities(kind,canonical_name)values('futbolcu','Taslak Oyuncu') returning id)
    insert into doksana_content.answers(question_version_id,entity_id,display_name)
    select '${version}',id,'Taslak Oyuncu' from e;`)
  expect(matches('Taslak Oyuncu')).toEqual([])
  expect(matches('Taslak')).toEqual([])
})
it('88 cevaplı geniş havuzda tam aramada indeks kullanır ve geçiş öncesiyle birebir aynı sonucu verir',async()=>{
  const wideDb=await createDatabase('none',false,undefined,'202611150030_wide_answer_pool.sql')
  try{
    importResearch(wideDb.sql,readFileSync('research/soru_havuzu_50_otomatik.json','utf8'))
    wideDb.sql(readFileSync('supabase/migrations/202611150030_wide_answer_pool.sql','utf8'))
    const versionId=wideDb.sql("select id from doksana_content.question_versions where question_key='D58-12' limit 1;")
    expect(wideDb.sql(`select count(*) from doksana_content.answers where question_version_id='${versionId}';`)).toBe('88')
    const probes=['Gheorghe Hagi','Ümit Akdağ','Hagi','Popescu','Ilie','Gheorge Popescu','Florin Andoen','Gheorghe Hgia','Lionel Messi','2002']
    const run=(input:string)=>JSON.parse(wideDb.sql(`select coalesce(jsonb_agg(jsonb_build_object('answer_id',answer_id,'kind',match_kind,'distance',distance,'rank',rank) order by rank),'[]')
      from doksana_content.match_answers('${versionId}',${quote(input)});`))
    const before=probes.map(input=>({input,result:run(input)}))
    wideDb.sql(readFileSync('supabase/migrations/202611150031_optimize_match_answers.sql','utf8'))
    wideDb.sql('analyze doksana_content.answers;')
    const after=probes.map(input=>({input,result:run(input)}))
    expect(after).toEqual(before)
    const planText=wideDb.sql(`explain (format text) select a.id from doksana_content.answers a
      where a.question_version_id='${versionId}' and a.points is not null and a.normalized_display_name='gheorghe hagi';`)
    expect(planText).toContain('answers_question_version_normalized_display_name_idx')
    for(const role of ['anon','authenticated','service_role']){
      expect(()=>wideDb.sql(`set role ${role};select * from doksana_content.match_answers('${versionId}','Hagi');`)).toThrow(/permission denied/)
      expect(()=>wideDb.sql(`set role ${role};select * from doksana_content.answer_match_keys('${versionId}');`)).toThrow(/permission denied/)
      expect(()=>wideDb.sql(`set role ${role};select doksana_content.bounded_distance('hagi','hagi',1);`)).toThrow(/permission denied/)
      expect(()=>wideDb.sql(`set role ${role};select * from doksana_content.default_short_forms('Gheorghe Hagi','futbolcu');`)).toThrow(/permission denied/)
    }
  }finally{
    wideDb.close()
  }
})
