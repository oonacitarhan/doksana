import { describe, expect, it } from 'vitest'
import app from './index'

describe('API yönlendirmesi', () => {
  it('sağlık uç noktasında yalnız uygulamanın ayakta olduğunu bildirir', async () => {
    const response = await app.request('/api/health')

    expect(response.status).toBe(200)
    expect(response.headers.get('content-type')).toContain('application/json')
    expect(response.headers.get('cache-control')).toBe('no-store')
    expect(await response.json()).toEqual({ status: 'ok', service: 'doksana' })
  })

  it('bilinmeyen API yolunu HTML yerine Türkçe JSON hata olarak döndürür', async () => {
    const response = await app.request('/api/bilinmeyen')

    expect(response.status).toBe(404)
    expect(await response.json()).toEqual({ error: 'Uç nokta bulunamadı.' })
  })
})
