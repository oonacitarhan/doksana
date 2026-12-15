import{isRecord,uuidPattern}from'./game'
import{validDay}from'./day'
export interface Spelling{spelling:string;kind:'canonical'|'ascii'|'alias';approved:boolean;ambiguous:boolean}
export interface Source{key:string;title:string;url:string;kind:string;checked_on:string;note:string}
export interface Answer{id:string;kind:'futbolcu'|'kulüp'|'millî takım'|'turnuva yılı';entity_name:string;display_name:string;tier:number|null;rationale:string|null;confidence:'low'|'medium'|'high'|null;side:'left'|'right'|null;spellings:Spelling[];sources:string[];short_forms?:string[]|null}
export interface Draft{prompt:string;scope_note:string;editor_note:string;checks:{scope:boolean;answers:boolean;aliases:boolean;evidence:boolean};answers:Answer[];sources:Source[]}
export interface AdminVersion extends Draft{id:string;key:string;topic:string;pool_group:string;revision:number;editor_revision:number;status:'draft'|'published';issues:string[];versions:{id:string;revision:number;status:'draft'|'published'}[]}
export type Action='create'|'clone'|'save'|'publish'|'schedule'|'plan'|'replace'
export interface AdminCommand{requestId:string;action:Action;payload:Record<string,unknown>}
const GENERIC_ERROR='Yönetim verisi geçersiz. Alanları ve uzunlukları kontrol edin.'
export interface ValidationIssue{field:string;message:string}
export class AdminValidationError extends Error{
  readonly field:string
  readonly issues:ValidationIssue[]
  constructor(field:string,message:string,issues?:ValidationIssue[]){
    super(message)
    this.name='AdminValidationError'
    this.field=field
    this.issues=issues&&issues.length?issues:[{field,message}]
  }
}
export function toFieldErrors(error:unknown):Record<string,string>{
  if(!(error instanceof AdminValidationError))return{}
  const map:Record<string,string>={}
  for(const issue of error.issues)if(!(issue.field in map))map[issue.field]=issue.message
  return map
}
const fail=(field='_form',message=GENERIC_ERROR):never=>{throw new AdminValidationError(field,message)}
function throwIfIssues(issues:ValidationIssue[]){if(issues.length)throw new AdminValidationError(issues[0].field,issues[0].message,issues)}
function obj(v:unknown,field='_form'):Record<string,unknown>{return isRecord(v)?v:fail(field)}
function only(v:Record<string,unknown>,keys:string[]){if(Object.keys(v).some(k=>!keys.includes(k)))fail()}
function str(v:unknown,max:number,min=1,field='_form',label?:string):string{
  if(typeof v!=='string')return fail(field,label?`${label} metin olmalıdır.`:GENERIC_ERROR)
  if(v.length<min)return fail(field,label?(min===1?`${label} zorunludur.`:`${label} en az ${min} karakter olmalıdır.`):GENERIC_ERROR)
  if(v.length>max)return fail(field,label?`${label} en fazla ${max} karakter olabilir.`:GENERIC_ERROR)
  return v
}
export function validateReason(v:unknown):string{
  if(typeof v!=='string'||v.trim().length<3)return fail('reason','İşlem gerekçesi en az 3 karakter olmalıdır.')
  if(v.length>500)return fail('reason','İşlem gerekçesi en fazla 500 karakter olabilir.')
  return v
}
function bool(v:unknown,field='_form'):boolean{return typeof v==='boolean'?v:fail(field)}
function num(v:unknown,min=0,field='_form'):number{return typeof v==='number'&&Number.isSafeInteger(v)&&v>=min?v:fail(field)}
function choice<const T extends string>(v:unknown,values:readonly T[],field='_form'):T{return values.includes(v as T)?v as T:fail(field)}
function list(v:unknown,max:number,field='_form',label?:string):unknown[]{
  if(!Array.isArray(v))return fail(field)
  if(v.length>max)return fail(field,label?`${label} en fazla ${max} öğe olabilir.`:GENERIC_ERROR)
  return v
}
function id(v:unknown,field='_form',message?:string):string{const s=str(v,36,1,field,message?undefined:undefined);return uuidPattern.test(s)?s:fail(field,message??GENERIC_ERROR)}
function day(v:unknown,field='day'):string{const s=typeof v==='string'?v:'';return s.length<=10&&validDay(s)?s:fail(field,'Geçerli bir yayın tarihi (YYYY-AA-GG) seçin.')}
function collect<T>(issues:ValidationIssue[],fn:()=>T,fallback:T):T{
  try{return fn()}
  catch(error){
    if(error instanceof AdminValidationError){issues.push(...error.issues);return fallback}
    throw error
  }
}
function source(v:unknown,index:number):Source{
  const prefix=`sources.${index}`
  const s=obj(v,prefix);only(s,['key','title','url','kind','checked_on','note'])
  const issues:ValidationIssue[]=[]
  const rawUrl=collect(issues,()=>str(s.url,2000,1,`${prefix}.url`,'Kaynak bağlantısı'),'')
  let href=''
  if(rawUrl){
    try{
      const url=new URL(rawUrl)
      if(url.protocol!=='https:'||url.username||url.password)issues.push({field:`${prefix}.url`,message:'Kaynak bağlantısı geçerli bir HTTPS adresi olmalıdır.'})
      else href=url.href
    }catch{
      issues.push({field:`${prefix}.url`,message:'Kaynak bağlantısı geçerli bir HTTPS adresi olmalıdır.'})
    }
  }
  const key=collect(issues,()=>str(s.key,80,1,`${prefix}.key`,'Kaynak anahtarı'),'')
  const title=collect(issues,()=>str(s.title,300,1,`${prefix}.title`,'Kaynak başlığı'),'')
  const kind=collect(issues,()=>str(s.kind,120,1,`${prefix}.kind`,'Kaynak türü'),'')
  const checked_on=collect(issues,()=>day(s.checked_on,`${prefix}.checked_on`),'')
  const note=collect(issues,()=>str(s.note,4000,0,`${prefix}.note`,'Kaynak notu'),'')
  throwIfIssues(issues)
  return{key,title,url:href,kind,checked_on,note}
}
function answer(v:unknown,index:number):Answer{
  const prefix=`answers.${index}`
  const a=obj(v,prefix);only(a,['id','kind','entity_name','display_name','tier','rationale','confidence','side','spellings','sources','short_forms'])
  const issues:ValidationIssue[]=[]
  const answerId=collect(issues,()=>id(a.id,`${prefix}.id`),'')
  const kind=collect(issues,()=>choice(a.kind,['futbolcu','kulüp','millî takım','turnuva yılı'],`${prefix}.kind`),'futbolcu')
  const entity_name=collect(issues,()=>str(a.entity_name,200,1,`${prefix}.entity_name`,'Kanonik varlık adı'),'')
  const display_name=collect(issues,()=>str(a.display_name,200,1,`${prefix}.display_name`,'Cevabın görünen adı'),'')
  const tier=collect(issues,()=>{const t=a.tier===null?null:num(a.tier,1,`${prefix}.tier`);if(t!==null&&t>5)fail(`${prefix}.tier`,'Puan kademesi 1 ile 5 arasında olmalıdır.');return t},null)
  const rationale=collect(issues,()=>a.rationale===null?null:str(a.rationale,2000,0,`${prefix}.rationale`,'Nadirlik gerekçesi'),null)
  const confidence=collect(issues,()=>a.confidence===null?null:choice(a.confidence,['low','medium','high'],`${prefix}.confidence`),null)
  const side=collect(issues,()=>a.side===null?null:choice(a.side,['left','right'],`${prefix}.side`),null)
  const spellings=collect(issues,()=>list(a.spellings,20,`${prefix}.spellings`,'Yazımlar').map((sv,si)=>{
    const sp=`${prefix}.spellings.${si}`
    const s=obj(sv,sp);only(s,['spelling','kind','approved','ambiguous'])
    const approved=bool(s.approved,`${sp}.approved`),ambiguous=bool(s.ambiguous,`${sp}.ambiguous`)
    if(approved&&ambiguous)fail(sp,'Bir yazım aynı anda hem onaylı hem belirsiz olamaz.')
    return{spelling:str(s.spelling,200,1,`${sp}.spelling`,'Yazım'),kind:choice(s.kind,['canonical','ascii','alias'],`${sp}.kind`),approved,ambiguous}
  }),[] as Spelling[])
  const sources=collect(issues,()=>list(a.sources,50,`${prefix}.sources`,'Kaynaklar').map(sv=>str(sv,80,1,`${prefix}.sources`,'Kaynak')),[] as string[])
  const short_forms=collect(issues,()=>a.short_forms==null?null:list(a.short_forms,20,`${prefix}.short_forms`,'Kısa adlar').map(sv=>str(sv,120,0,`${prefix}.short_forms`,'Kısa ad').trim()).filter(Boolean),null)
  throwIfIssues(issues)
  return{id:answerId,kind,entity_name,display_name,tier,rationale,confidence,side,spellings,sources,short_forms}
}
export function parseDraft(v:unknown,strict=true):Draft{
  const d=obj(v);if(strict)only(d,['prompt','scope_note','editor_note','checks','answers','sources'])
  const c=obj(d.checks,'checks');only(c,['scope','answers','aliases','evidence'])
  const issues:ValidationIssue[]=[]
  const prompt=collect(issues,()=>str(d.prompt,2000,1,'prompt','Soru metni'),'')
  const scope_note=collect(issues,()=>str(d.scope_note,4000,1,'scope_note','Tarih / sezon ve kapsam sınırı'),'')
  const editor_note=collect(issues,()=>str(d.editor_note,4000,0,'editor_note','Editör notu'),'')
  const checks={
    scope:collect(issues,()=>bool(c.scope,'checks.scope'),false),
    answers:collect(issues,()=>bool(c.answers,'checks.answers'),false),
    aliases:collect(issues,()=>bool(c.aliases,'checks.aliases'),false),
    evidence:collect(issues,()=>bool(c.evidence,'checks.evidence'),false),
  }
  const rawAnswers=collect(issues,()=>list(d.answers,100,'answers','Cevaplar'),[] as unknown[])
  const answers:Answer[]=[]
  rawAnswers.forEach((av,i)=>{const parsed=collect(issues,()=>answer(av,i),null);if(parsed)answers.push(parsed)})
  const rawSources=collect(issues,()=>list(d.sources,50,'sources','Kaynaklar'),[] as unknown[])
  const sources:Source[]=[]
  rawSources.forEach((sv,i)=>{const parsed=collect(issues,()=>source(sv,i),null);if(parsed)sources.push(parsed)})
  throwIfIssues(issues)
  return{prompt,scope_note,editor_note,checks,answers,sources}
}
export function parseAdminVersion(v:unknown):AdminVersion{
  const d=obj(v)
  return{...parseDraft(d,false),id:id(d.id),key:str(d.key,80),topic:str(d.topic,120),pool_group:str(d.pool_group,120),revision:num(d.revision,1),editor_revision:num(d.editor_revision),status:choice(d.status,['draft','published']),issues:list(d.issues,100).map(v=>str(v,2000)),versions:list(d.versions,50).map(v=>{const s=obj(v);return{id:id(s.id),revision:num(s.revision,1),status:choice(s.status,['draft','published'])}})}
}
function parseVersionSlots(v:unknown,issues:ValidationIssue[]):string[]{
  if(!Array.isArray(v)||v.length!==5){
    issues.push({field:'version_ids',message:'Günlük beşli için 5 farklı soru seçilmelidir.'})
    return[]
  }
  const slots:string[]=[]
  const seen=new Map<string,number>()
  let hasEmpty=false,hasDuplicate=false
  v.forEach((item,index)=>{
    if(typeof item!=='string'||!uuidPattern.test(item)){
      hasEmpty=true
      issues.push({field:`version_ids.${index}`,message:`${index+1}. sıra için bir soru seçin.`})
      return
    }
    const firstIndex=seen.get(item)
    if(firstIndex!==undefined){
      hasDuplicate=true
      issues.push({field:`version_ids.${index}`,message:`Bu soru ${firstIndex+1}. sırada zaten seçili.`})
    }else{
      seen.set(item,index)
    }
    slots.push(item)
  })
  if(hasEmpty)issues.push({field:'version_ids',message:'Günlük beşli için 5 sorunun tamamı seçilmelidir.'})
  else if(hasDuplicate)issues.push({field:'version_ids',message:'Aynı soru bir beşlide birden fazla kez seçilemez.'})
  return slots
}
export function parseAdminCommand(v:unknown):AdminCommand{
  const c=obj(v);only(c,['requestId','action','payload']);const requestId=id(c.requestId,'requestId'),action=choice(c.action,['create','clone','save','publish','schedule','plan','replace'],'action'),p=obj(c.payload,'payload')
  const issues:ValidationIssue[]=[]
  const reason=collect(issues,()=>validateReason(p.reason),'')
  let payload:Record<string,unknown>
  switch(action){
    case'create':{
      only(p,['key','topic','pool_group','prompt','scope_note','reason'])
      const key=collect(issues,()=>{
        const k=str(p.key,80,1,'key','Soru anahtarı')
        if(!/^[A-Za-z0-9_.-]+$/.test(k))fail('key','Soru anahtarı yalnızca harf, rakam, nokta (.), tire (-) ve alt çizgi (_) içerebilir.')
        return k
      },'')
      const topic=collect(issues,()=>str(p.topic,120,1,'topic','Konu'),'')
      const pool_group=collect(issues,()=>str(p.pool_group,120,1,'pool_group','Havuz'),'')
      const prompt=collect(issues,()=>str(p.prompt,2000,1,'prompt','Soru metni'),'')
      const scope_note=collect(issues,()=>str(p.scope_note,4000,1,'scope_note','Tarih / sezon ve kapsam sınırı'),'')
      throwIfIssues(issues)
      payload={key,topic,pool_group,prompt,scope_note,reason};break
    }
    case'clone':{
      only(p,['id','reason'])
      const targetId=collect(issues,()=>id(p.id,'id'),'')
      throwIfIssues(issues)
      payload={id:targetId,reason};break
    }
    case'save':{
      only(p,['id','expected','document','reason'])
      const targetId=collect(issues,()=>id(p.id,'id'),'')
      const expected=collect(issues,()=>num(p.expected,0,'expected'),0)
      const document=collect(issues,()=>parseDraft(p.document),null as unknown as Draft)
      throwIfIssues(issues)
      payload={id:targetId,expected,document,reason};break
    }
    case'publish':case'plan':{
      only(p,['id','expected','reason'])
      const targetId=collect(issues,()=>id(p.id,'id'),'')
      const expected=collect(issues,()=>num(p.expected,0,'expected'),0)
      throwIfIssues(issues)
      payload={id:targetId,expected,reason};break
    }
    case'replace':{
      only(p,['id','expected','version_ids','reason'])
      const targetId=collect(issues,()=>id(p.id,'id'),'')
      const expected=collect(issues,()=>num(p.expected,1,'expected'),1)
      const versions=parseVersionSlots(p.version_ids,issues)
      throwIfIssues(issues)
      payload={id:targetId,expected,version_ids:versions,reason};break
    }
    case'schedule':{
      only(p,['id','expected','day','version_ids','is_demo','scoring_version','reason'])
      if((p.id===null)!==(p.expected===null))fail()
      const targetId=p.id===null?null:collect(issues,()=>id(p.id,'id'),'')
      const expected=p.expected===null?null:collect(issues,()=>num(p.expected,1,'expected'),1)
      const playDay=collect(issues,()=>day(p.day,'day'),'')
      const versions=parseVersionSlots(p.version_ids,issues)
      const is_demo=collect(issues,()=>bool(p.is_demo,'is_demo'),false)
      const scoring_version=collect(issues,()=>str(p.scoring_version,80,1,'scoring_version','Puanlama sürümü'),'')
      throwIfIssues(issues)
      payload={id:targetId,expected,day:playDay,version_ids:versions,is_demo,scoring_version,reason};break
    }
  }
  return{requestId,action,payload}
}
export interface VersionRow{id:string;key:string;topic:string;prompt:string;revision:number;editor_revision:number;status:'draft'|'published'}
export interface Publication{id:string;play_date:string;revision:number;scoring_version:string;is_demo:boolean;phase:'draft'|'scheduled'|'live'|'archive';can_replace:boolean;replacement_blocked_reason:string|null;questions:{position:number;version_id:string;key:string;prompt:string}[]}
export interface AuditRow{id:number;action:string;target_id:string;actor_name:string;reason:string;created_at:string;before_value:unknown;after_value:unknown}
export interface Page<T>{items:T[];next:string|null}
function page<T>(v:unknown,parse:(v:unknown)=>T):Page<T>{const p=obj(v);return{items:list(p.items,20).map(parse),next:p.next===null?null:str(p.next,120)}}
export const parseVersionPage=(v:unknown)=>page<VersionRow>(v,v=>{const r=obj(v);return{id:id(r.id),key:str(r.key,80),topic:str(r.topic,120),prompt:str(r.prompt,2000),revision:num(r.revision,1),editor_revision:num(r.editor_revision),status:choice(r.status,['draft','published'])}})
export const parseCalendar=(v:unknown)=>page<Publication>(v,v=>{const p=obj(v);return{id:id(p.id),play_date:day(p.play_date),revision:num(p.revision,1),scoring_version:str(p.scoring_version,80),is_demo:bool(p.is_demo),phase:choice(p.phase,['draft','scheduled','live','archive']),can_replace:p.can_replace===undefined?false:bool(p.can_replace),replacement_blocked_reason:p.replacement_blocked_reason==null?null:str(p.replacement_blocked_reason,500),questions:list(p.questions??[],5).map(v=>{const q=obj(v);return{position:num(q.position,1),version_id:id(q.version_id),key:str(q.key,80),prompt:str(q.prompt,2000)}})}})
export const parseAudit=(v:unknown)=>page<AuditRow>(v,v=>{const a=obj(v);return{id:num(a.id,1),action:str(a.action,30),target_id:id(a.target_id),actor_name:str(a.actor_name,200),reason:str(a.reason,500),created_at:str(a.created_at,80),before_value:a.before_value??null,after_value:a.after_value??null}})
