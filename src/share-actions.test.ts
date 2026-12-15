import{it,expect,vi}from'vitest'
import{canNativeShare,sendShare}from'./share-actions'
const model={text:'Doksana · 500/500',url:'https://doksana.example/'}
it('yerel paylaşım desteğini yalnız share fonksiyonu varken doğrular',()=>{
  expect(canNativeShare({share:vi.fn()})).toBe(true)
  expect(canNativeShare({})).toBe(false)
  expect(canNativeShare({share:undefined})).toBe(false)
  expect(canNativeShare(undefined)).toBe(false)
  expect(canNativeShare(null)).toBe(false)
})
it('destek varsa dosyayı, yoksa metni paylaşır; iptali başarı saymaz',async()=>{
  const file=new File(['png'],'doksana.png',{type:'image/png'}),share=vi.fn().mockResolvedValue(undefined)
  expect(await sendShare(file,model,{share,canShare:()=>true})).toBe('shared')
  expect(share.mock.calls[0][0].files).toEqual([file])
  await sendShare(file,model,{share,canShare:()=>false})
  expect(share.mock.calls[1][0]).not.toHaveProperty('files')
  expect(await sendShare(file,model,{share:async()=>{throw new DOMException('cancel','AbortError')}})).toBe('cancelled')
})
it('yerel paylaşım yokken veya hata alınca kullanıcıya indirme/kopyalama yolu bırakır',async()=>{
  expect(await sendShare(null,model,{})).toBe('unsupported')
  expect(await sendShare(null,model,{share:async()=>{throw new Error('RAW')}})).toBe('failed')
})
