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

it('büyük yedek snapshot’ı tek yanıtta alır; normal SQL ve yazma için 8 MiB sınırını korur',async()=>{
  const data='[{"rows":"'+'x'.repeat(8*1024*1024)+'"}]'
  const fetcher=vi.fn<typeof fetch>().mockImplementation(async()=>new Response(data))
  const query=managementQuery('a'.repeat(20),'token',fetcher)
  await expect(query('select snapshot',true)).rejects.toThrow('8 MiB')
  const rows=await query('select snapshot',true,{responseLimit:'backup'})
  expect(String(rows[0].rows).length).toBe(8*1024*1024)
  await expect(query('begin;commit;',false,{responseLimit:'backup'})).rejects.toThrow(/salt okunur/)
  expect(fetcher).toHaveBeenCalledTimes(2)
})

it('yedek yanıtı da 32 MiB’de kesilir; sınırsız bellek veya otomatik tekrar açılmaz',async()=>{
  const cancel=vi.fn();let chunks=0
  const body=new ReadableStream<Uint8Array>({pull(controller){controller.enqueue(new Uint8Array(1024*1024));if(++chunks===40)controller.close()},cancel})
  const fetcher=vi.fn<typeof fetch>().mockResolvedValue(new Response(body))
  await expect(managementQuery('a'.repeat(20),'token',fetcher)('select snapshot',true,{responseLimit:'backup'})).rejects.toThrow('32 MiB')
  expect(cancel).toHaveBeenCalledOnce();expect(fetcher).toHaveBeenCalledOnce()
})
