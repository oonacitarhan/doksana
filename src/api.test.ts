import { afterEach, describe, it, expect, vi } from 'vitest'
import { request, ApiError, parseRetryAfter } from './api'

afterEach(() => {
  vi.unstubAllGlobals()
  vi.useRealTimers()
})

it('ağ veya bozuk JSON hatasını Türkçe ve ayrıntısız 503 olarak bildirir', async () => {
  for (const failure of ['network', 'json']) {
    vi.stubGlobal('fetch', failure === 'network' ? vi.fn().mockRejectedValue(new Error('RAW private network detail')) : vi.fn().mockResolvedValue(new Response('RAW not JSON')))
    await expect(request('/api/arsiv')).rejects.toMatchObject({ status: 503, message: 'Bağlantı kurulamadı. Yeniden deneyebilirsin.' })
  }
})

it('giriş gerektiren API hatasının durumunu ve Türkçe açıklamasını korur', async () => {
  vi.stubGlobal('fetch', vi.fn().mockResolvedValue(Response.json({ error: 'Google ile giriş yapın.' }, { status: 401 })))
  const response = request('/api/arsiv')
  await expect(response).rejects.toBeInstanceOf(ApiError)
  await expect(response).rejects.toMatchObject({ status: 401, message: 'Google ile giriş yapın.' })
})

describe('Retry-After ayrıştırma ve sınırlı yeniden deneme', () => {
  it('429 yanıtındaki Retry-After saniye ve HTTP tarih başlıklarını ayrıştırır; bozuk veya eksik başlıkta undefined döner', async () => {
    expect(parseRetryAfter('12')).toBe(12)
    expect(parseRetryAfter(' 7 ')).toBe(7)
    expect(parseRetryAfter('0')).toBeUndefined()
    expect(parseRetryAfter('-5')).toBeUndefined()
    expect(parseRetryAfter('gecersiz-baslik')).toBeUndefined()
    expect(parseRetryAfter(null)).toBeUndefined()

    const future = new Date(Date.now() + 15000).toUTCString()
    const parsedFuture = parseRetryAfter(future)
    expect(parsedFuture).toBeGreaterThanOrEqual(14)
    expect(parsedFuture).toBeLessThanOrEqual(16)

    const fetchMock = vi.fn().mockResolvedValue(
      Response.json({ error: 'Çok sık deneme. Biraz sonra yeniden deneyin.' }, { status: 429, headers: { 'Retry-After': '12' } }),
    )
    vi.stubGlobal('fetch', fetchMock)
    await expect(request('/api/gun/bugun', undefined, 10000, { backoffMs: 1 })).rejects.toMatchObject({
      status: 429,
      message: 'Çok sık deneme. Biraz sonra yeniden deneyin.',
      retryAfter: 12,
    })
    expect(fetchMock).toHaveBeenCalledTimes(1)
  })

  it('401 ve 429 yanıtlarını yeniden denemez', async () => {
    for (const status of [401, 429]) {
      const fetchMock = vi.fn().mockResolvedValue(Response.json({ error: 'Durum korundu.' }, { status }))
      vi.stubGlobal('fetch', fetchMock)
      await expect(request('/api/gun/bugun', undefined, 10000, { backoffMs: 1 })).rejects.toMatchObject({ status, message: 'Durum korundu.' })
      expect(fetchMock).toHaveBeenCalledTimes(1)
    }
  })

  it('GET isteklerinde 5xx ve ağ hatalarını en fazla 2 kez yeniden dener ve kurtarır', async () => {
    const fetchMock = vi.fn()
      .mockRejectedValueOnce(new TypeError('network down'))
      .mockResolvedValueOnce(Response.json({ error: 'Sunucu hatası.' }, { status: 502 }))
      .mockResolvedValueOnce(Response.json({ available: true }))
    vi.stubGlobal('fetch', fetchMock)

    const result = await request('/api/gun/bugun', undefined, 10000, { backoffMs: 1 })
    expect(result.value).toEqual({ available: true })
    expect(fetchMock).toHaveBeenCalledTimes(3)
  })

  it('GET istekleri 2 yeniden deneme sonunda hâlâ 5xx dönüyorsa durur', async () => {
    const fetchMock = vi.fn().mockImplementation(() => Promise.resolve(Response.json({ error: 'Geçici kesinti.' }, { status: 503 })))
    vi.stubGlobal('fetch', fetchMock)

    await expect(request('/api/gun/bugun', undefined, 10000, { backoffMs: 1 })).rejects.toMatchObject({
      status: 503,
      message: 'Geçici kesinti.',
    })
    expect(fetchMock).toHaveBeenCalledTimes(3)
  })

  it('requestId taşıyan idempotent POST isteklerini 5xx hatasında yeniden dener; requestId olmayan POST isteklerini denemez', async () => {
    const idempotentFetch = vi.fn()
      .mockResolvedValueOnce(Response.json({ error: 'Geçici hata.' }, { status: 500 }))
      .mockResolvedValueOnce(Response.json({ ok: true }))
    vi.stubGlobal('fetch', idempotentFetch)

    const result = await request('/api/turlar/1/cevaplar', { answer: 'Hagi', position: 1, requestId: 'req-123' }, 10000, { backoffMs: 1 })
    expect(result.value).toEqual({ ok: true })
    expect(idempotentFetch).toHaveBeenCalledTimes(2)

    const nonIdempotentFetch = vi.fn().mockResolvedValue(Response.json({ error: 'Geçici hata.' }, { status: 500 }))
    vi.stubGlobal('fetch', nonIdempotentFetch)

    await expect(request('/api/turlar', {}, 10000, { backoffMs: 1 })).rejects.toMatchObject({ status: 500 })
    expect(nonIdempotentFetch).toHaveBeenCalledTimes(1)
  })

  it('AbortSignal iptal edildiğinde bekleyen yeniden denemeyi hemen durdurur', async () => {
    const controller = new AbortController()
    const fetchMock = vi.fn().mockImplementationOnce(async () => {
      setTimeout(() => controller.abort(), 5)
      throw new TypeError('temporary failure')
    })
    vi.stubGlobal('fetch', fetchMock)

    await expect(request('/api/gun/bugun', undefined, 10000, { signal: controller.signal, backoffMs: 500 })).rejects.toThrow()
    expect(fetchMock).toHaveBeenCalledTimes(1)
  })
})
