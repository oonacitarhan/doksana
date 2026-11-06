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
