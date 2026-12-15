import {beforeAll, afterAll, beforeEach, it, expect} from 'vitest'
import {createLocalGame} from '../../scripts/local-game'
import {authProvider} from '../helpers/auth-provider'
import {randomToken} from '../../worker/credentials'
import app from '../../worker/index'

let game: Awaited<ReturnType<typeof createLocalGame>>
let provider: Awaited<ReturnType<typeof authProvider>>
let env: Parameters<typeof app.request>[2]
const origin='http://127.0.0.1:5173'
const user='a0000000-0000-4000-8000-000000000001'
beforeAll(async()=>{
  game=await createLocalGame(); provider=await authProvider()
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
const version='90000000-0000-4000-8000-000000000001'
const grant=()=>game.db.sql(`select doksana_admin.set_member('${user}',true,'Sentetik HTTP testi');`)
const body=(action:string,payload:unknown,requestId=crypto.randomUUID())=>JSON.stringify({requestId,action,payload})
it('misafir ve sıradan Google hesabı panelden içerik/cevap okuyamaz; rol API’den yükseltilemez',async()=>{
  const d=device()
  expect((await d.request('/api/yonetim/sorular')).status).toBe(401)
  await login(d)
  for(const path of ['/api/yonetim/durum','/api/yonetim/dashboard','/api/yonetim/sorular',`/api/yonetim/sorular/${version}`,'/api/yonetim/takvim','/api/yonetim/gunluk']){
    const response=await d.request(path);expect(response.status).toBe(403);expect(await response.text()).not.toMatch(/Arda|answer|token|player_id|SELECT|ERROR/)
  }
  expect((await d.request('/api/yonetim/komut','POST',body('role_grant',{user_id:user,reason:'Kaçak rol'}))).status).toBe(400)
})
it('yetkili düzenler, 2 KiB üzerindeki içerik yalnız panelde kabul edilir; CSRF ve iptal edilen rol reddedilir',async()=>{
  const d=device();await login(d);grant()
  const clone={id:game.db.sql(`select doksana_admin.clone_version('${version}');`)}
  const detail=await(await d.request(`/api/yonetim/sorular/${clone.id}`)).json()
  detail.editor_note='N'.repeat(2500)
  const document={prompt:detail.prompt,scope_note:detail.scope_note,editor_note:detail.editor_note,checks:detail.checks,answers:detail.answers,sources:detail.sources}
  const request=body('save',{id:clone.id,expected:0,document,reason:'Kaynaklı düzenleme'})
  expect((await d.request('/api/yonetim/komut','POST',request)).status).toBe(200)
  expect((await d.request('/api/yonetim/komut','POST',request,{Origin:'https://evil.example'})).status).toBe(403)
  expect((await d.request('/api/yonetim/komut','POST',body('save',{id:clone.id,expected:0,document,reason:'Eski editör'}))).status).toBe(409)
  const preview=await(await d.request('/api/yonetim/eslestirme','POST',JSON.stringify({versionId:clone.id,text:'ARDA GULER'}))).json()
  expect(preview).toMatchObject({normalized:'arda guler',outcome:'goal'})
  expect(JSON.stringify(preview)).not.toMatch(/owner_hash|user_id|token/)
  expect((await d.request('/api/yonetim/komut','POST','x'.repeat(131073))).status).toBe(413)
  expect((await d.request('/api/turlar','POST','x'.repeat(2049))).status).toBe(413)
  game.db.sql(`select doksana_admin.set_member('${user}',false,'Yetki iptali');`)
  expect((await d.request('/api/yonetim/komut','POST',request)).status).toBe(403)
})
it('komut yanıtı kaybolsa aynı istek tek sürüm oluşturur; bozuk tarih ve fazla alan reddedilir',async()=>{
  const d=device();await login(d);grant()
  const request=body('create',{key:'HTTP_'+crypto.randomUUID(),topic:'Test',pool_group:'prototype',prompt:'Test sorusu',scope_note:'Test kapsamı',reason:'Kaybolan yanıt denemesi'})
  // İlk yanıt kullanılmaz: istemci onu kaybetmiş gibi aynı UUID ile tekrar yollar.
  expect((await d.request('/api/yonetim/komut','POST',request)).status).toBe(200)
  const count=game.db.sql("select count(*) from doksana_content.question_versions;")
  expect((await d.request('/api/yonetim/komut','POST',request)).status).toBe(200)
  expect(game.db.sql('select count(*) from doksana_content.question_versions;')).toBe(count)
  expect((await d.request('/api/yonetim/takvim?before=2026-02-30')).status).toBe(400)
  expect((await d.request('/api/yonetim/sorular?user_id=other')).status).toBe(400)
  expect((await d.request('/api/yonetim/komut','POST',JSON.stringify({requestId:crypto.randomUUID(),action:'plan',payload:{id:version,expected:0,reason:'Fazla alan'},user_id:user}))).status).toBe(400)
  expect((await d.request('/api/yonetim/komut','POST',body('clone',{id:version,reason:'Kapalı revizyon'}))).status).toBe(400)
})
it('takvimden başlamamış beşli değiştirilir; ilk sorudan sonra HTTP 409 ve kilit nedeni döner',async()=>{
  const d=device();await login(d);grant()
  const day=game.db.sql("select (clock_timestamp() at time zone 'Europe/Istanbul')::date;")
  const calendar=await(await d.request('/api/yonetim/takvim')).json()
  const today=calendar.items.find((p:{play_date:string})=>p.play_date===day)
  expect(today.can_replace).toBe(true)
  const version_ids=today.questions.map((q:{version_id:string})=>q.version_id).reverse()
  const payload={id:today.id,expected:today.revision,version_ids,reason:'Bugünün soru sırasını değiştir'}
  expect((await d.request('/api/yonetim/komut','POST',body('replace',{...payload,is_demo:false}))).status).toBe(400)
  const changed=await d.request('/api/yonetim/komut','POST',body('replace',payload))
  expect(changed.status).toBe(200)
  const result=await changed.json()
  const round=await(await d.request('/api/turlar','POST','{}')).json()
  expect((await d.request(`/api/turlar/${round.id}/sorular/1/baslat`,'POST','{}')).status).toBe(200)
  const rejected=await d.request('/api/yonetim/komut','POST',body('replace',{...payload,expected:result.editor_revision}))
  expect(rejected.status).toBe(409);expect(await rejected.text()).toContain('oyun başlamış')
  const after=await(await d.request('/api/yonetim/takvim')).json()
  expect(after.items.find((p:{id:string})=>p.id===today.id)).toMatchObject({can_replace:false,replacement_blocked_reason:expect.stringContaining('oyun başlamış')})
})
it('işletim raporunu yalnız güncel yönetici rolüyle verir ve rol iptalinden sonra kapatır',async()=>{
  const d=device();await login(d);grant()
  const response=await d.request('/api/yonetim/isletim')
  expect(response.status).toBe(200)
  const report=await response.json()
  expect(report.tasks).toHaveLength(5);expect(report.database_bytes).toBeGreaterThan(0)
  expect(report.storage_warning_bytes).toBe(400000000);expect(report.deletion_available).toBe(false)
  expect(JSON.stringify(report)).not.toMatch(/owner_hash|user_id|token|answer/)
  game.db.sql(`select doksana_admin.set_member('${user}',false,'Sentetik işletim rol iptali');`)
  expect((await d.request('/api/yonetim/isletim')).status).toBe(403)
})

it('dashboard kimlik bilgisi sızdırmaz; tarih ve yetkiyi sunucuda denetler',async()=>{
  const d=device()
  expect((await d.request('/api/yonetim/dashboard')).status).toBe(401)
  await login(d);grant()
  const response=await d.request('/api/yonetim/dashboard')
  expect(response.status).toBe(200)
  expect(response.headers.get('Cache-Control')).toBe('no-store')
  const data=await response.json()
  expect(data.totals).toMatchObject({registered_users:1,guest_players:0,games_started:0})
  expect(data.questions).toEqual([]) // Yerel sentetik yayın istatistiklere katılmaz.
  expect(data.scores).toEqual({total:0,average:null,minimum:null,maximum:null})
  expect(JSON.stringify(data)).not.toMatch(/owner_hash|session_hash|user_id|player_id|token|normalized_key/)
  expect((await d.request('/api/yonetim/dashboard?day=2026-01-01')).status).toBe(200)
  for(const query of ['day=2026-02-30','day=2999-01-01','day=0000-01-01','day=2026-01-01&day=2026-01-02','player_id=other']) {
    expect((await d.request(`/api/yonetim/dashboard?${query}`)).status).toBe(400)
  }
  game.db.sql(`select doksana_admin.set_member('${user}',false,'Dashboard yetki iptali');`)
  expect((await d.request('/api/yonetim/dashboard')).status).toBe(403)
})
