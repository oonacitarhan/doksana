import{isRecord,uuidPattern}from'./game'
import{validDay}from'./day'
export interface Spelling{spelling:string;kind:'canonical'|'ascii'|'alias';approved:boolean;ambiguous:boolean}
export interface Source{key:string;title:string;url:string;kind:string;checked_on:string;note:string}
export interface Answer{id:string;kind:'futbolcu'|'kulüp'|'millî takım'|'turnuva yılı';entity_name:string;display_name:string;tier:number|null;rationale:string|null;confidence:'low'|'medium'|'high'|null;side:'left'|'right'|null;spellings:Spelling[];sources:string[];short_forms?:string[]|null}
export interface Draft{prompt:string;scope_note:string;editor_note:string;checks:{scope:boolean;answers:boolean;aliases:boolean;evidence:boolean};answers:Answer[];sources:Source[]}
export interface AdminVersion extends Draft{id:string;key:string;topic:string;pool_group:string;revision:number;editor_revision:number;status:'draft'|'published';issues:string[];versions:{id:string;revision:number;status:'draft'|'published'}[]}
export type Action='create'|'clone'|'save'|'publish'|'schedule'|'plan'|'replace'
export interface AdminCommand{requestId:string;action:Action;payload:Record<string,unknown>}
const fail=():never=>{throw new Error('Yönetim verisi geçersiz. Alanları ve uzunlukları kontrol edin.')}
function obj(v:unknown):Record<string,unknown>{return isRecord(v)?v:fail()}
function only(v:Record<string,unknown>,keys:string[]){if(Object.keys(v).some(k=>!keys.includes(k)))fail()}
function str(v:unknown,max:number,min=1):string{return typeof v==='string'&&v.length>=min&&v.length<=max?v:fail()}
function bool(v:unknown):boolean{return typeof v==='boolean'?v:fail()}
function num(v:unknown,min=0):number{return typeof v==='number'&&Number.isSafeInteger(v)&&v>=min?v:fail()}
function choice<const T extends string>(v:unknown,values:readonly T[]):T{return values.includes(v as T)?v as T:fail()}
function list(v:unknown,max:number):unknown[]{return Array.isArray(v)&&v.length<=max?v:fail()}
function id(v:unknown):string{const s=str(v,36);return uuidPattern.test(s)?s:fail()}
function day(v:unknown){const s=str(v,10);return validDay(s)?s:fail()}
function source(v:unknown):Source{
  const s=obj(v);only(s,['key','title','url','kind','checked_on','note'])
  const url=new URL(str(s.url,2000));if(url.protocol!=='https:'||url.username||url.password)fail()
  return{key:str(s.key,80),title:str(s.title,300),url:url.href,kind:str(s.kind,120),checked_on:day(s.checked_on),note:str(s.note,4000,0)}
}
function answer(v:unknown):Answer{
  const a=obj(v);only(a,['id','kind','entity_name','display_name','tier','rationale','confidence','side','spellings','sources','short_forms'])
  const tier=a.tier===null?null:num(a.tier,1);if(tier!==null&&tier>5)fail()
  return{id:id(a.id),kind:choice(a.kind,['futbolcu','kulüp','millî takım','turnuva yılı']),entity_name:str(a.entity_name,200),display_name:str(a.display_name,200),tier,
    rationale:a.rationale===null?null:str(a.rationale,2000,0),confidence:a.confidence===null?null:choice(a.confidence,['low','medium','high']),side:a.side===null?null:choice(a.side,['left','right']),
    spellings:list(a.spellings,20).map(v=>{const s=obj(v);only(s,['spelling','kind','approved','ambiguous']);const approved=bool(s.approved),ambiguous=bool(s.ambiguous);if(approved&&ambiguous)fail();return{spelling:str(s.spelling,200),kind:choice(s.kind,['canonical','ascii','alias']),approved,ambiguous}}),
    sources:list(a.sources,50).map(v=>str(v,80)),short_forms:a.short_forms==null?null:list(a.short_forms,20).map(v=>str(v,120,0).trim()).filter(Boolean)}
}
export function parseDraft(v:unknown,strict=true):Draft{
  const d=obj(v);if(strict)only(d,['prompt','scope_note','editor_note','checks','answers','sources'])
  const c=obj(d.checks);only(c,['scope','answers','aliases','evidence'])
  return{prompt:str(d.prompt,2000),scope_note:str(d.scope_note,4000),editor_note:str(d.editor_note,4000,0),checks:{scope:bool(c.scope),answers:bool(c.answers),aliases:bool(c.aliases),evidence:bool(c.evidence)},answers:list(d.answers,100).map(answer),sources:list(d.sources,50).map(source)}
}
export function parseAdminVersion(v:unknown):AdminVersion{
  const d=obj(v)
  return{...parseDraft(d,false),id:id(d.id),key:str(d.key,80),topic:str(d.topic,120),pool_group:str(d.pool_group,120),revision:num(d.revision,1),editor_revision:num(d.editor_revision),status:choice(d.status,['draft','published']),issues:list(d.issues,100).map(v=>str(v,2000)),versions:list(d.versions,50).map(v=>{const s=obj(v);return{id:id(s.id),revision:num(s.revision,1),status:choice(s.status,['draft','published'])}})}
}
export function parseAdminCommand(v:unknown):AdminCommand{
  const c=obj(v);only(c,['requestId','action','payload']);const requestId=id(c.requestId),action=choice(c.action,['create','clone','save','publish','schedule','plan','replace']),p=obj(c.payload)
  const reason=str(p.reason,500,3);let payload:Record<string,unknown>
  switch(action){
    case'create':{
      only(p,['key','topic','pool_group','prompt','scope_note','reason']);const key=str(p.key,80);if(!/^[A-Za-z0-9_.-]+$/.test(key))fail()
      payload={key,topic:str(p.topic,120),pool_group:str(p.pool_group,120),prompt:str(p.prompt,2000),scope_note:str(p.scope_note,4000),reason};break
    }
    case'clone':only(p,['id','reason']);payload={id:id(p.id),reason};break
    case'save':only(p,['id','expected','document','reason']);payload={id:id(p.id),expected:num(p.expected),document:parseDraft(p.document),reason};break
    case'publish':case'plan':only(p,['id','expected','reason']);payload={id:id(p.id),expected:num(p.expected),reason};break
    case'replace':{
      only(p,['id','expected','version_ids','reason']);const versions=list(p.version_ids,5).map(id);if(versions.length!==5||new Set(versions).size!==5)fail()
      payload={id:id(p.id),expected:num(p.expected,1),version_ids:versions,reason};break
    }
    case'schedule':{
      only(p,['id','expected','day','version_ids','is_demo','scoring_version','reason']);const versions=list(p.version_ids,5).map(id);if(versions.length!==5||new Set(versions).size!==5)fail()
      if((p.id===null)!==(p.expected===null))fail()
      payload={id:p.id===null?null:id(p.id),expected:p.expected===null?null:num(p.expected,1),day:day(p.day),version_ids:versions,is_demo:bool(p.is_demo),scoring_version:str(p.scoring_version,80),reason};break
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
