import{it,expect}from'vitest'
import{AdminValidationError,parseDraft,parseAdminCommand,parseCalendar,toFieldErrors,validateReason}from'../shared/admin'
const draft={prompt:'Sentetik soru',scope_note:'Sentetik kapsam',editor_note:'',checks:{scope:false,answers:false,aliases:false,evidence:false},answers:[],sources:[]}
it('içerik komutu kimlik/puan enjekte ettirmez; metin ve koleksiyon sınırlarını korur',()=>{
  expect(parseDraft(draft)).toEqual(draft)
  expect(()=>parseDraft({...draft,prompt:'x'.repeat(2001)})).toThrow()
  expect(()=>parseDraft({...draft,answers:Array(101).fill({})})).toThrow()
  const requestId=crypto.randomUUID()
  expect(parseAdminCommand({requestId,action:'create',payload:{key:'Q36',topic:'Konu',pool_group:'primary',prompt:'Soru',scope_note:'Kapsam',reason:'Yeni soru'}})).toMatchObject({action:'create'})
  expect(()=>parseAdminCommand({requestId,action:'role_grant',payload:{user_id:'other'}})).toThrow()
  expect(()=>parseAdminCommand({requestId,action:'create',payload:{key:'Q36',topic:'Konu',pool_group:'primary',prompt:'Soru',scope_note:'Kapsam',reason:'Yeni soru',user_id:'other'}})).toThrow()
})
it('kaynakta HTTPS ve izinli cevap alanları gerekir; ölçülmüş popülerlik uydurulamaz',()=>{
  const source={key:'K1',title:'Kaynak',url:'javascript:alert(1)',kind:'Resmî kayıt',checked_on:'2026-11-06',note:'Not'}
  expect(()=>parseDraft({...draft,sources:[source]})).toThrow()
  expect(()=>parseDraft({...draft,sources:[{...source,url:'https://user:pass@example.com/'}]})).toThrow()
  expect(parseDraft({...draft,sources:[{...source,url:'https://example.com/'}]}).sources).toHaveLength(1)
})
it('kısa adlarda otomatik/null ve boş elle liste ayrılır; sayı ve metin sınırları korunur',()=>{
  const answer={id:crypto.randomUUID(),kind:'kulüp',entity_name:'Fatihspor',display_name:'Fatihspor',tier:5,rationale:'Sentetik',confidence:'low',side:'left',spellings:[],sources:[]}
  const parse=(short_forms:unknown)=>parseDraft({...draft,answers:[{...answer,short_forms}]}).answers[0].short_forms
  expect(parse(null)).toBeNull()
  expect(parse([])).toEqual([])
  expect(parse(['  Fatih  ',''])).toEqual(['Fatih'])
  expect(()=>parse(Array(21).fill('Fatih'))).toThrow()
  expect(()=>parse(['x'.repeat(121)])).toThrow()
  expect(()=>parse([10])).toThrow()
})
it('beşli değişiminde yalnız hedef, revizyon ve beş farklı soru kabul eder',()=>{
  const requestId=crypto.randomUUID(),payload={id:crypto.randomUUID(),expected:2,version_ids:Array.from({length:5},()=>crypto.randomUUID()),reason:'Yeni beşli seçimi'}
  const parse=(body:unknown)=>parseAdminCommand({requestId,action:'replace',payload:body})
  expect(parse(payload).payload).toEqual(payload)
  for(const invalid of [{...payload,expected:0},{...payload,id:null},{...payload,version_ids:payload.version_ids.slice(1)},{...payload,version_ids:Array(5).fill(payload.version_ids[0])},{...payload,day:'2026-11-09'},{...payload,is_demo:false}])expect(()=>parse(invalid)).toThrow()
})
it('eski takvim yanıtında değiştirmeyi kapalı tutar; yeni uygunluk alanlarını doğrular',()=>{
  const item={id:crypto.randomUUID(),play_date:'2026-11-09',revision:1,scoring_version:'v1',is_demo:false,phase:'live',questions:[]}
  const parse=(value:unknown)=>parseCalendar({items:[value],next:null}).items[0]
  expect(parse(item)).toMatchObject({can_replace:false,replacement_blocked_reason:null})
  expect(parse({...item,can_replace:true,replacement_blocked_reason:null}).can_replace).toBe(true)
  expect(()=>parse({...item,can_replace:'true'})).toThrow()
})
it('yapılandırılmış alan doğrulama hataları Türkçe ve alan bazlı döner',()=>{
  expect(()=>validateReason('ab')).toThrowError(AdminValidationError)
  try{validateReason('ab')}catch(err){
    expect(err).toBeInstanceOf(AdminValidationError)
    expect(toFieldErrors(err)).toEqual({reason:'İşlem gerekçesi en az 3 karakter olmalıdır.'})
  }
  const requestId=crypto.randomUUID()
  try{
    parseAdminCommand({requestId,action:'create',payload:{key:'bad key!',topic:'',pool_group:'primary',prompt:'',scope_note:'',reason:'x'}})
    expect.unreachable()
  }catch(err){
    expect(err).toBeInstanceOf(AdminValidationError)
    const fields=toFieldErrors(err)
    expect(fields.reason).toContain('en az 3 karakter')
    expect(fields.key).toContain('yalnızca harf, rakam')
    expect(fields.topic).toContain('zorunludur')
    expect(fields.prompt).toContain('zorunludur')
    expect(fields.scope_note).toContain('zorunludur')
  }
  const q1=crypto.randomUUID(),q2=crypto.randomUUID(),q3=crypto.randomUUID(),q4=crypto.randomUUID()
  try{
    parseAdminCommand({requestId,action:'schedule',payload:{id:null,expected:null,day:'2026-11-12',version_ids:[q1,q2,q1,q3,q4],is_demo:false,scoring_version:'v1',reason:'Geçerli gerekçe'}})
    expect.unreachable()
  }catch(err){
    expect(err).toBeInstanceOf(AdminValidationError)
    const fields=toFieldErrors(err)
    expect(fields.version_ids).toContain('birden fazla kez')
    expect(fields['version_ids.2']).toContain('1. sırada zaten seçili')
  }
  try{
    parseDraft({...draft,prompt:'',answers:[{id:crypto.randomUUID(),kind:'futbolcu',entity_name:'',display_name:'',tier:null,rationale:null,confidence:null,side:null,spellings:[{spelling:'',kind:'canonical',approved:false,ambiguous:false}],sources:[]}]})
    expect.unreachable()
  }catch(err){
    expect(err).toBeInstanceOf(AdminValidationError)
    const fields=toFieldErrors(err)
    expect(fields.prompt).toContain('Soru metni')
    expect(fields['answers.0.entity_name']).toContain('Kanonik varlık adı')
    expect(fields['answers.0.display_name']).toContain('görünen adı')
    expect(fields['answers.0.spellings.0.spelling']).toContain('Yazım')
  }
})

