import { it, expect, vi } from 'vitest'
import { checkHistory, decryptBackup, encryptBackup, literal, managementQuery } from './hosted-https'
import type { Backup } from './hosted-https'

it('Supabase API TLS/redirect sınırını korur; hata gövdesindeki sırları hata mesajına taşımaz',async()=>{
  const fetcher=vi.fn<typeof fetch>().mockResolvedValue(new Response('SECRET_DB_PASSWORD and SQL DATA',{status:403}))
  const query=managementQuery('a'.repeat(20),'TEST_ONLY_TOKEN',fetcher)
  await expect(query('select 1',true)).rejects.toThrow('HTTP 403')
  const [url,options]=fetcher.mock.calls[0]
  expect(url).toBe('https://api.supabase.com/v1/projects/'+ 'a'.repeat(20)+'/database/query')
  expect(options?.redirect).toBe('error')
  expect(JSON.parse(options?.body as string)).toEqual({query:'select 1',read_only:true})
  expect(()=>managementQuery('evil.example/path','token')).toThrow(/geçersiz/)
})

it('geçersiz yanıtı başarılı saymaz; yazma isteğini bağlantı hatasında otomatik tekrarlamaz',async()=>{
  const fetcher=vi.fn<typeof fetch>().mockRejectedValue(new Error('PRIVATE_RESPONSE'))
  await expect(managementQuery('a'.repeat(20),'token',fetcher)('begin;commit;',false)).rejects.toThrow(/yeniden denemeden/)
  expect(fetcher).toHaveBeenCalledTimes(1)
  fetcher.mockResolvedValue(new Response('{"not":"rows"}',{status:200}))
  await expect(managementQuery('a'.repeat(20),'token',fetcher)('select 1',true)).rejects.toThrow(/yanıtı geçersiz/)
})

it('şifreli yedekte yanlış anahtar, değişmiş içerik ve değişmiş digest reddedilir',()=>{
  const backup={format:'doksana-https-backup-v1',project:'a'.repeat(20),created_at:'2026-11-07',migrations:[{name:'file',sql:'data'}],snapshot:{tables:[{rows:'secret-data'}]}} as unknown as Backup
  const key='k'.repeat(43),encrypted=encryptBackup(backup,key)
  expect(decryptBackup(encrypted,key)).toEqual(backup)
  expect(()=>decryptBackup(encrypted,'z'.repeat(43))).toThrow(/kimlik/)
  const envelope=JSON.parse(encrypted);envelope.sha256='0'.repeat(64)
  expect(()=>decryptBackup(JSON.stringify(envelope),key)).toThrow(/kimlik/)
  envelope.data='A'+envelope.data.slice(1)
  expect(()=>decryptBackup(JSON.stringify(envelope),key)).toThrow(/kimlik/)
})

it('migration geçmişine aradan dosya eklenmesi ve SQL alıntı sınırları korunur',()=>{
  expect(()=>checkHistory([{name:'202611060001_new.sql',sql:'begin;commit;'}],[{filename:'202611060002_old.sql',checksum:'bad'}])).toThrow(/geçmiş/)
  const sql="quoted'\\value $$ $migration$"
  const encoded=literal(sql),tag=encoded.slice(0,encoded.indexOf('$',1)+1)
  expect(encoded).toBe(tag+sql+tag)
})
