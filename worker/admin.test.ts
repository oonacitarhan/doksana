import{it,expect}from'vitest'
import{parseDraft,parseAdminCommand}from'../shared/admin'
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
