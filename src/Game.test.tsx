import { describe, it, expect } from 'vitest'
import { renderToStaticMarkup } from 'react-dom/server'
import { GameNotice } from './Game'
import { ApiError } from './api'
import { actionErrorMessage, classifyLoadError } from './loadError'

describe('Game yükleme ve hata durumları', () => {
  it('yalnızca sunucu available:false döndüğünde oyunun hazır olmadığını gösterir', () => {
    const html = renderToStaticMarkup(<GameNotice status="unavailable" error={null} cooldown={0} onRetry={() => {}} />)
    expect(html).toContain('BUGÜNÜN BEŞLİSİ')
    expect(html).toContain('Bugünün oyunu henüz hazır değil.')
    expect(html).toContain('Yeniden kontrol et')
  })

  it('ağ hatasında BAĞLANTI HATASI rozeti ve etkin Yeniden dene düğmesi gösterir, hazır değil metnini göstermez', () => {
    const error = classifyLoadError(new ApiError(503, 'Bağlantı kurulamadı. Yeniden deneyebilirsin.'))
    const html = renderToStaticMarkup(<GameNotice status="error" error={error} cooldown={0} onRetry={() => {}} />)
    expect(html).toContain('BAĞLANTI HATASI')
    expect(html).toContain('role="alert"')
    expect(html).toContain('Bağlantı kurulamadı. Yeniden deneyebilirsin.')
    expect(html).toContain('Yeniden dene')
    expect(html).not.toContain('disabled=""')
    expect(html).not.toContain('Bugünün oyunu henüz hazır değil.')
  })

  it('429 hatasında ÇOK SIK DENEME rozeti, canlı geri sayım ve devre dışı Yeniden dene düğmesi gösterir', () => {
    const error = classifyLoadError(new ApiError(429, 'Çok sık deneme. Biraz sonra yeniden deneyin.', 12))
    expect(error).toEqual({
      kind: 'rate_limit',
      message: 'Çok sık deneme. Biraz sonra yeniden deneyin.',
      retryAfter: 12,
    })
    const coolingHtml = renderToStaticMarkup(<GameNotice status="error" error={error} cooldown={12} onRetry={() => {}} />)
    expect(coolingHtml).toContain('ÇOK SIK DENEME')
    expect(coolingHtml).toContain('Çok sık deneme. Biraz sonra yeniden deneyin.')
    expect(coolingHtml).toContain('12 saniye sonra yeniden deneyebilirsin.')
    expect(coolingHtml).toContain('Yeniden dene (12 sn)')
    expect(coolingHtml).toContain('disabled=""')
    expect(coolingHtml).not.toContain('Bugünün oyunu henüz hazır değil.')

    const recoveredHtml = renderToStaticMarkup(<GameNotice status="error" error={error} cooldown={0} onRetry={() => {}} />)
    expect(recoveredHtml).not.toContain('saniye sonra yeniden deneyebilirsin.')
    expect(recoveredHtml).toContain('>Yeniden dene<')
    expect(recoveredHtml).not.toContain('disabled=""')
  })

  it('429 yanıtında Retry-After yoksa bozuk geri sayım göstermeden Türkçe uyarı ve etkin düğme sunar', () => {
    const error = classifyLoadError(new ApiError(429, 'Çok sık deneme. Biraz sonra yeniden deneyin.'))
    expect(error.retryAfter).toBeUndefined()
    const html = renderToStaticMarkup(<GameNotice status="error" error={error} cooldown={0} onRetry={() => {}} />)
    expect(html).toContain('ÇOK SIK DENEME')
    expect(html).toContain('Çok sık deneme. Biraz sonra yeniden deneyin.')
    expect(html).not.toContain('saniye sonra yeniden deneyebilirsin.')
    expect(html).not.toContain('disabled=""')
  })

  it('401 hatasında OTURUM GEREKLİ rozeti ve sunucu mesajını korur', () => {
    const error = classifyLoadError(new ApiError(401, 'Google ile giriş yapın.'))
    const html = renderToStaticMarkup(<GameNotice status="error" error={error} cooldown={0} onRetry={() => {}} />)
    expect(html).toContain('OTURUM GEREKLİ')
    expect(html).toContain('Google ile giriş yapın.')
  })

  it('oyun içi işlemlerde 429 ve 401 mesajlarını korur, diğer hatalarda yedek mesajı kullanır', () => {
    expect(actionErrorMessage(new ApiError(429, 'Çok sık deneme. Biraz sonra yeniden deneyin.', 9), 'Yedek')).toBe(
      'Çok sık deneme. Biraz sonra yeniden deneyin. (9 saniye sonra yeniden deneyebilirsin.)',
    )
    expect(actionErrorMessage(new ApiError(429, 'Çok sık deneme. Biraz sonra yeniden deneyin.'), 'Yedek')).toBe(
      'Çok sık deneme. Biraz sonra yeniden deneyin.',
    )
    expect(actionErrorMessage(new ApiError(401, 'Oturum gerekli.'), 'Yedek')).toBe('Oturum gerekli.')
    expect(actionErrorMessage(new ApiError(503, 'Kesinti.'), 'Durum yenilenemedi.')).toBe('Durum yenilenemedi.')
  })
})
