import { afterEach, it, expect, vi } from 'vitest'
import { request, ApiError } from './api'
afterEach(()=>vi.unstubAllGlobals())
it('ağ veya bozuk JSON hatasını Türkçe ve ayrıntısız 503 olarak bildirir', async()=>{
  for(const failure of ['network','json']){
    vi.stubGlobal('fetch',failure==='network'?vi.fn().mockRejectedValue(new Error('RAW private network detail')):vi.fn().mockResolvedValue(new Response('RAW not JSON')))
    await expect(request('/api/arsiv')).rejects.toMatchObject({status:503,message:'Bağlantı kurulamadı. Yeniden deneyebilirsin.'})
  }
})
it('giriş gerektiren API hatasının durumunu ve Türkçe açıklamasını korur', async()=>{
  vi.stubGlobal('fetch',vi.fn().mockResolvedValue(Response.json({error:'Google ile giriş yapın.'},{status:401})))
  const response=request('/api/arsiv')
  await expect(response).rejects.toBeInstanceOf(ApiError)
  await expect(response).rejects.toMatchObject({status:401,message:'Google ile giriş yapın.'})
})
it('başarılı yanıtta HTTP durum kodunu döndürür', async()=>{
  vi.stubGlobal('fetch',vi.fn().mockResolvedValue(Response.json({accepted:true},{status:202})))
  const response=await request('/api/hesap/silme',{confirmation:'HESABIMI SİL'})
  expect(response.status).toBe(202)
  expect(response.value).toEqual({accepted:true})
})
