import{isRecord}from'../../shared/game'

export interface AuditDiffEntry{
  path:string
  label:string
  kind:'added'|'removed'|'changed'
  before:string|null
  after:string|null
}

const FIELD_LABELS:Record<string,string>={
  prompt:'Soru metni',
  scope_note:'Kapsam sınırı',
  editor_note:'Editör notu',
  key:'Soru anahtarı',
  topic:'Konu',
  pool_group:'Havuz',
  status:'Durum',
  revision:'Sürüm',
  editor_revision:'Düzenleme sürümü',
  play_date:'Yayın tarihi',
  phase:'Yayın aşaması',
  is_demo:'Sentetik deneme',
  scoring_version:'Puanlama sürümü',
  questions:'Sorular',
  answers:'Cevaplar',
  spellings:'Yazımlar',
  sources:'Kaynaklar',
  checks:'Kontroller',
  issues:'Eksikler',
  display_name:'Görünen ad',
  entity_name:'Kanonik ad',
  tier:'Puan kademesi',
  side:'Kale yönü',
  rationale:'Nadirlik gerekçesi',
  confidence:'Güven',
  short_forms:'Kısa adlar',
  kind:'Tür',
  spelling:'Yazım',
  approved:'Onaylı',
  ambiguous:'Belirsiz',
  scope:'Kapsam',
  aliases:'Yazımlar',
  evidence:'Kaynaklar',
  version_id:'Soru sürümü',
  position:'Sıra',
}

function deepEqual(a:unknown,b:unknown):boolean{
  if(Object.is(a,b))return true
  if(Array.isArray(a)&&Array.isArray(b))return a.length===b.length&&a.every((v,i)=>deepEqual(v,b[i]))
  if(isRecord(a)&&isRecord(b)){
    const ak=Object.keys(a),bk=Object.keys(b)
    return ak.length===bk.length&&ak.every(k=>Object.prototype.hasOwnProperty.call(b,k)&&deepEqual(a[k],b[k]))
  }
  return false
}

function truncate(text:string,max=240):string{
  return text.length>max?`${text.slice(0,max-1)}…`:text
}

function summarizeRecord(rec:Record<string,unknown>):string{
  for(const key of ['display_name','key','spelling','title','prompt']){
    const value=rec[key]
    if(typeof value==='string'&&value.trim())return truncate(value.trim(),120)
  }
  return truncate(JSON.stringify(rec),160)
}

export function formatAuditValue(value:unknown):string{
  if(value===null||value===undefined)return'—'
  if(typeof value==='boolean')return value?'Evet':'Hayır'
  if(typeof value==='number')return String(value)
  if(typeof value==='string')return value===''?'(boş)':truncate(value)
  if(Array.isArray(value)){
    if(value.length===0)return'(boş liste)'
    if(value.every(item=>item===null||typeof item==='string'||typeof item==='number'||typeof item==='boolean')){
      return truncate(value.map(item=>formatAuditValue(item)).join(', '))
    }
    const items=value.slice(0,5).map(item=>isRecord(item)?summarizeRecord(item):formatAuditValue(item))
    const suffix=value.length>5?` (+${value.length-5} öğe)`:''
    return`${items.join(', ')}${suffix}`
  }
  if(isRecord(value))return summarizeRecord(value)
  return String(value)
}

export function formatAuditPath(path:string):string{
  if(!path)return'Değer'
  const segments:string[]=[]
  let current='',depth=0
  for(const ch of path){
    if(ch==='[')depth++
    else if(ch===']'&&depth>0)depth--
    if(ch==='.'&&depth===0){segments.push(current);current=''}
    else current+=ch
  }
  if(current)segments.push(current)
  return segments.map(segment=>{
    const bracketIndex=segment.indexOf('[')
    if(bracketIndex>=0&&segment.endsWith(']')){
      const base=segment.slice(0,bracketIndex)
      const tag=segment.slice(bracketIndex+1,-1)
      return`${FIELD_LABELS[base]??base} (${tag})`
    }
    return FIELD_LABELS[segment]??segment
  }).join(' → ')
}

function itemKey(item:unknown,index:number):{id:string;tag:string}|null{
  if(!isRecord(item))return null
  if(typeof item.id==='string'&&item.id){
    const tag=typeof item.display_name==='string'&&item.display_name?item.display_name
      :typeof item.key==='string'&&item.key?item.key
      :`#${index+1}`
    return{id:item.id,tag}
  }
  if(typeof item.position==='number'){
    return{id:String(item.position),tag:`${item.position}. sıra`}
  }
  return null
}

function diffArrays(before:unknown[],after:unknown[],path:string,entries:AuditDiffEntry[]){
  const beforeKeyed=before.map(itemKey)
  const afterKeyed=after.map(itemKey)
  const canMatchByKey=(before.length>0||after.length>0)
    &&beforeKeyed.every(Boolean)
    &&afterKeyed.every(Boolean)
    &&new Set(beforeKeyed.map(k=>k!.id)).size===before.length
    &&new Set(afterKeyed.map(k=>k!.id)).size===after.length

  if(canMatchByKey){
    const beforeMap=new Map(before.map((item,i)=>[beforeKeyed[i]!.id,{item,tag:beforeKeyed[i]!.tag}]))
    const afterMap=new Map(after.map((item,i)=>[afterKeyed[i]!.id,{item,tag:afterKeyed[i]!.tag}]))
    const orderedIds=[...beforeMap.keys(),...Array.from(afterMap.keys()).filter(k=>!beforeMap.has(k))]
    for(const key of orderedIds){
      const b=beforeMap.get(key),a=afterMap.get(key)
      const tag=a?.tag??b?.tag??key
      const itemPath=`${path}[${tag}]`
      if(!b&&a){
        entries.push({path:itemPath,label:formatAuditPath(itemPath),kind:'added',before:null,after:formatAuditValue(a.item)})
      }else if(b&&!a){
        entries.push({path:itemPath,label:formatAuditPath(itemPath),kind:'removed',before:formatAuditValue(b.item),after:null})
      }else if(b&&a&&!deepEqual(b.item,a.item)){
        collectDiffs(b.item,a.item,itemPath,entries)
      }
    }
    return
  }

  if(before.every(v=>!isRecord(v)&&!Array.isArray(v))&&after.every(v=>!isRecord(v)&&!Array.isArray(v))){
    entries.push({path,label:formatAuditPath(path),kind:'changed',before:formatAuditValue(before),after:formatAuditValue(after)})
    return
  }

  const maxLen=Math.max(before.length,after.length)
  for(let i=0;i<maxLen;i++){
    const itemPath=`${path}[#${i+1}]`
    if(i>=before.length){
      entries.push({path:itemPath,label:formatAuditPath(itemPath),kind:'added',before:null,after:formatAuditValue(after[i])})
    }else if(i>=after.length){
      entries.push({path:itemPath,label:formatAuditPath(itemPath),kind:'removed',before:formatAuditValue(before[i]),after:null})
    }else if(!deepEqual(before[i],after[i])){
      collectDiffs(before[i],after[i],itemPath,entries)
    }
  }
}

function collectDiffs(before:unknown,after:unknown,path:string,entries:AuditDiffEntry[]){
  if(deepEqual(before,after))return

  if(before===null||before===undefined){
    if(isRecord(after)&&!path){
      for(const key of Object.keys(after)){
        if(after[key]===null||after[key]===undefined)continue
        entries.push({path:key,label:formatAuditPath(key),kind:'added',before:null,after:formatAuditValue(after[key])})
      }
      return
    }
    entries.push({path:path||'value',label:formatAuditPath(path),kind:'added',before:null,after:formatAuditValue(after)})
    return
  }

  if(after===null||after===undefined){
    if(isRecord(before)&&!path){
      for(const key of Object.keys(before)){
        if(before[key]===null||before[key]===undefined)continue
        entries.push({path:key,label:formatAuditPath(key),kind:'removed',before:formatAuditValue(before[key]),after:null})
      }
      return
    }
    entries.push({path:path||'value',label:formatAuditPath(path),kind:'removed',before:formatAuditValue(before),after:null})
    return
  }

  if(isRecord(before)&&isRecord(after)){
    const keys=[...Object.keys(before),...Object.keys(after).filter(k=>!Object.prototype.hasOwnProperty.call(before,k))]
    for(const key of keys){
      const nextPath=path?`${path}.${key}`:key
      const hasB=Object.prototype.hasOwnProperty.call(before,key)
      const hasA=Object.prototype.hasOwnProperty.call(after,key)
      if(!hasB&&hasA){
        entries.push({path:nextPath,label:formatAuditPath(nextPath),kind:'added',before:null,after:formatAuditValue(after[key])})
      }else if(hasB&&!hasA){
        entries.push({path:nextPath,label:formatAuditPath(nextPath),kind:'removed',before:formatAuditValue(before[key]),after:null})
      }else if(!deepEqual(before[key],after[key])){
        collectDiffs(before[key],after[key],nextPath,entries)
      }
    }
    return
  }

  if(Array.isArray(before)&&Array.isArray(after)){
    diffArrays(before,after,path||'value',entries)
    return
  }

  entries.push({path:path||'value',label:formatAuditPath(path),kind:'changed',before:formatAuditValue(before),after:formatAuditValue(after)})
}

export function diffAuditValues(before:unknown,after:unknown):AuditDiffEntry[]{
  const entries:AuditDiffEntry[]=[]
  collectDiffs(before,after,'',entries)
  return entries
}
