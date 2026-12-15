import {readFileSync} from 'node:fs'
import {beforeAll, afterAll, beforeEach, it, expect} from 'vitest'
import {createLocalGame} from '../../scripts/local-game'
import {authProvider} from '../helpers/auth-provider'
import {randomToken} from '../../worker/credentials'
import app from '../../worker/index'

let game: Awaited<ReturnType<typeof createLocalGame>>
let provider: Awaited<ReturnType<typeof authProvider>>
let env: Parameters<typeof app.request>[2]
let day: string
const origin='http://127.0.0.1:5173'
const user='a0000000-0000-4000-8000-000000000001'
beforeAll(async()=>{
  game=await createLocalGame(); provider=await authProvider()
  game.db.sql(readFileSync('tests/fixtures/leaderboard.sql','utf8'))
  day=game.db.sql("select ((clock_timestamp() at time zone 'Europe/Istanbul')::date-2)::text;")
  env={DATABASE_RPC_URL:game.rpcUrl,DATABASE_SERVICE_KEY:game.serviceKey,LOCAL_PROTOTYPE:'true',SUPABASE_URL:provider.url,AUTH_PUBLISHABLE_KEY:'test-publishable',APP_ORIGIN:origin,SESSION_ENCRYPTION_KEY:randomToken()}
})
afterAll(async()=>{game?.close();await provider?.close()})
beforeEach(()=>game.db.sql('truncate doksana_game.guests cascade; truncate doksana_auth.oauth_attempts;'))
function device(){
  const cookies=new Map<string,string>()
  return{async request(path:string,method='GET',body?:string,headers:Record<string,string>={}){
    const response=await app.request(origin+path,{method,body,headers:{Origin:origin,Cookie:Array.from(cookies,([k,v])=>`${k}=${v}`).join('; '),...(body?{'Content-Type':'application/json'}:{}),...headers}},env)
    for(const cookie of response.headers.getSetCookie()){
      const [key,value]=cookie.split(';')[0].split('=');if(value)cookies.set(key,value);else cookies.delete(key)
    }
    return response
  }}
}
async function login(d:ReturnType<typeof device>,id=user){
  const start=await d.request('/api/auth/google','POST','returnTo=%2F',{'Content-Type':'application/x-www-form-urlencoded'})
  expect(start.status).toBe(303)
  const authorize=new URL(start.headers.get('location')!),callback=new URL(authorize.searchParams.get('redirect_to')!)
  callback.searchParams.set('code',provider.code(authorize,id))
  expect((await d.request(callback.pathname+callback.search)).headers.get('location')).toContain('giris=basarili')
}
it('kamu listesi misafire açık; profil/kendi sıra hesaba bağlı, cevap ve kimlikler dışarı çıkmaz',async()=>{
  game.db.sql(`select doksana_test.scored_player('Test_A',500,'${day}');select doksana_test.scored_player('Test_B',400,'${day}');`)
  const d=device(),response=await d.request(`/api/siralama?day=${day}`)
  expect(response.status).toBe(200)
  const data=await response.json()
  expect(data.entries).toEqual([{rank:1,nickname:'Test_A',total_points:500},{rank:2,nickname:'Test_B',total_points:400}])
  expect(JSON.stringify(data)).not.toMatch(/owner_hash|player_id|user_id|answer|email|token/)
  expect(response.headers.get('cache-control')).toContain('no-store')
  expect((await d.request('/api/profil')).status).toBe(401)
  expect((await d.request(`/api/siralama/ben?day=${day}`)).status).toBe(401)
})
it('adı oturum sahibi değiştirir; Türkçe/ASCII çakışması, fazladan alan ve CSRF reddedilir',async()=>{
  const a=device(),b=device();await login(a);await login(b,'a0000000-0000-4000-8000-000000000002')
  expect(await(await a.request('/api/profil')).json()).toEqual({nickname:null,current_streak:0,best_streak:0})
  expect(await(await a.request('/api/profil/takma-ad','POST',JSON.stringify({nickname:'Çağrı_9'}))).json()).toEqual({nickname:'Çağrı_9',current_streak:0,best_streak:0})
  expect((await b.request('/api/profil/takma-ad','POST',JSON.stringify({nickname:'CAGRI_9'}))).status).toBe(409)
  expect((await a.request('/api/profil/takma-ad','POST',JSON.stringify({nickname:'Yeni_Ad',user_id:'other'}))).status).toBe(400)
  expect((await a.request('/api/profil/takma-ad','POST',JSON.stringify({nickname:'Yeni_Ad'}),{Origin:'https://evil.example'})).status).toBe(403)
  expect(await(await b.request('/api/profil')).json()).toEqual({nickname:null,current_streak:0,best_streak:0})
  expect(await(await a.request('/api/profil')).json()).toEqual({nickname:'Çağrı_9',current_streak:0,best_streak:0})
})
it('kendi sıra istemcinin gönderdiği kimlikten alınmaz; tarih ve sorgu sınırları korunur',async()=>{
  const a=device();await login(a)
  expect(await(await a.request(`/api/siralama/ben?day=${day}`)).json()).toMatchObject({eligible:false,reason:'nickname'})
  await a.request('/api/profil/takma-ad','POST',JSON.stringify({nickname:'Benim_Adim'}))
  expect(await(await a.request(`/api/siralama/ben?day=${day}`)).json()).toMatchObject({eligible:false,reason:'not_finished'})
  game.db.sql(`select doksana_test.scored_player('Sonuc_Test',400,'${day}');update doksana_game.rounds set guest_id=(select player_id from doksana_auth.accounts where user_id='${user}') where guest_id=(select player_id from doksana_auth.profiles where display_name='Sonuc_Test');`)
  expect(await(await a.request(`/api/siralama/ben?day=${day}`)).json()).toEqual({eligible:true,play_date:day,rank:1,nickname:'Benim_Adim',total_points:400})
  for(const path of ['/api/siralama?day=2026-02-30',`/api/siralama?day=${day}&day=${day}`,`/api/siralama/ben?day=${day}&user_id=other`])expect((await a.request(path)).status).toBe(400)
  expect((await a.request('/api/siralama?day=2099-01-01')).status).toBe(403)
  expect(await(await a.request('/api/siralama')).json()).toMatchObject({available:false,reason:'demo'})
})
