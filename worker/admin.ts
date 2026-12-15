import{parseOperations}from'../shared/operations'
import{deletionAvailable}from'./deletion'
import{Hono}from'hono'
import type{Context}from'hono'
import{accountIdentity}from'./session'
import{GameError,input,rpc,type GameEnv}from'./http'
import{uuidPattern,isRecord}from'../shared/game'
import{validDay}from'../shared/day'
import{parseDashboard}from'../shared/dashboard'
import{parseAdminCommand,parseAdminVersion,parseVersionPage,parseCalendar,parseAudit}from'../shared/admin'
async function account(c:Context<GameEnv>,live=false){const hash=await accountIdentity(c,live?{live:true}:undefined);if(!hash)throw new GameError(401,'Google ile giriş yapın.');return hash}
async function call(c:Context<GameEnv>,method:string,parameters:Record<string,unknown>,live=false){
  try{return await rpc(c,method,{p_hash:await account(c,live),...parameters})}
  catch(error){
    if(error instanceof GameError&&error.status===403)throw new GameError(403,'Yönetici yetkisi yok veya kayıt bulunamadı.')
    if(error instanceof GameError&&error.status===409)throw new GameError(409,parameters.p_action==='replace'?'Beşli değişmiş, bir oyun başlamış veya yayın koşulları eksik. Yönetimi yeniden yükleyin.':'Kayıt değişmiş, kilitli veya yayın koşulları eksik. Son durumu yeniden yükleyin.')
    if(error instanceof GameError&&error.status===400)throw new GameError(400,'İçerik alanları, tarih veya sentetik yayın seçimi geçersiz.')
    throw error
  }
}
function cursor(c:Context<GameEnv>,key:'after'|'before',kind:'key'|'day'|'audit'){
  const query=new URL(c.req.url).searchParams,value=query.get(key)
  if([...query.keys()].some(k=>k!==key)||query.getAll(key).length>1||value!==null&&
    (kind==='day'?!validDay(value):kind==='audit'?!/^[0-9]{1,18}$/.test(value):!value.length||value.length>80))throw new GameError(400,'Liste imleci geçersiz.')
  return value
}
const admin=new Hono<GameEnv>()
admin.get('/yonetim/dashboard',async c=>{
  const query=new URL(c.req.url).searchParams,day=query.get('day')
  if([...query.keys()].some(key=>key!=='day')||query.getAll('day').length>1||day!==null&&(!validDay(day)||day<'0001-01-01'))throw new GameError(400,'Gösterge paneli tarihi geçersiz.')
  return c.json(parseDashboard(await call(c,'doksana_admin_dashboard',{p_day:day})))
})
admin.get('/yonetim/isletim',async c=>{
  const warning=Number(c.env.DB_SIZE_WARNING_BYTES??400000000)
  if(!Number.isSafeInteger(warning)||warning<100000000)throw new GameError(503,'Kota uyarısı ayarı geçersiz.')
  return c.json({...parseOperations(await call(c,'doksana_operations',{})),deletion_available:deletionAvailable(c.env),storage_warning_bytes:warning})
})
admin.get('/yonetim/durum',async c=>{await call(c,'doksana_admin_read',{p_view:'status',p_id:null,p_cursor:null});return c.json({admin:true})})
admin.get('/yonetim/sorular',async c=>c.json(parseVersionPage(await call(c,'doksana_admin_read',{p_view:'list',p_id:null,p_cursor:cursor(c,'after','key')}))))
admin.get('/yonetim/sorular/:id',async c=>{const id=c.req.param('id');if(!uuidPattern.test(id))throw new GameError(400,'Soru kimliği geçersiz.');return c.json(parseAdminVersion(await call(c,'doksana_admin_matching_detail',{p_id:id})))})
admin.get('/yonetim/takvim',async c=>c.json(parseCalendar(await call(c,'doksana_admin_read',{p_view:'calendar',p_id:null,p_cursor:cursor(c,'before','day')}))))
admin.get('/yonetim/gunluk',async c=>c.json(parseAudit(await call(c,'doksana_admin_read',{p_view:'audit',p_id:null,p_cursor:cursor(c,'before','audit')}))))
admin.post('/yonetim/komut',async c=>{
  const body=await input(c,['requestId','action','payload']);let command
  try{command=parseAdminCommand(body)}catch{throw new GameError(400,'Yönetim komutunun alanları geçersiz.')}
  const value=await call(c,'doksana_admin_command',{p_request:command.requestId,p_action:command.action,p_payload:command.payload},true)
  if(!isRecord(value)||typeof value.id!=='string'||!uuidPattern.test(value.id)||!Number.isSafeInteger(value.editor_revision))throw new Error('Geçersiz komut yanıtı.')
  return c.json({id:value.id,editor_revision:value.editor_revision as number})
})
admin.post('/yonetim/eslestirme',async c=>{
  const body=await input(c,['versionId','text'])
  if(typeof body.versionId!=='string'||!uuidPattern.test(body.versionId)||typeof body.text!=='string'||body.text.length<1||body.text.length>120)throw new GameError(400,'Eşleme alanları geçersiz.')
  const value=await call(c,'doksana_admin_preview',{p_id:body.versionId,p_text:body.text},true)
  if(!isRecord(value)||typeof value.normalized!=='string'||!['goal','wrong','ambiguous'].includes(String(value.outcome))||!Array.isArray(value.matches)||value.matches.length>100)throw new Error('Geçersiz önizleme.')
  return c.json({normalized:value.normalized,outcome:value.outcome as string,matches:value.matches.map(v=>{
    if(!isRecord(v)||typeof v.answer!=='string'||v.answer.length>200||!(v.points===null||typeof v.points==='number'&&v.points>=20&&v.points<=100&&v.points%20===0)||!(v.side===null||v.side==='left'||v.side==='right'))throw new Error('Geçersiz eşleme satırı.')
    if(typeof v.selected!=='boolean'||!['exact','alias','short','fuzzy'].includes(String(v.match_kind))||!Number.isInteger(v.distance)||Number(v.distance)<0||Number(v.distance)>2)throw new Error('Geçersiz eşleşme kararı.')
    return{answer:v.answer,points:v.points as number|null,side:v.side as string|null,selected:v.selected,match_kind:String(v.match_kind),distance:Number(v.distance)}
  })})
})
export default admin
