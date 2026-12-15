import { describe, it, expect } from 'vitest'
import { renderToStaticMarkup } from 'react-dom/server'
import { DeleteAccountStatus } from './DeleteAccount'

describe('DeleteAccount durum ve yeniden deneme arayüzü', () => {
  const baseProps = {
    confirmation: '',
    busy: false,
    onConfirmationChange: () => {},
    onSubmit: () => {},
    onRetry: () => {},
  }

  it('yükleme durumunda durum mesajı gösterir', () => {
    const html = renderToStaticMarkup(
      <DeleteAccountStatus {...baseProps} availability="loading" availabilityError="" />,
    )
    expect(html).toContain('role="status"')
    expect(html).toContain('Hesap silme durumu kontrol ediliyor…')
    expect(html).not.toContain('Bu ortamda hesap silme henüz açılmadı.')
  })

  it('yalnızca sunucu available:false doğruladığında kapalı bilgisini gösterir', () => {
    const html = renderToStaticMarkup(
      <DeleteAccountStatus {...baseProps} availability="unavailable" availabilityError="" />,
    )
    expect(html).toContain('Bu ortamda hesap silme henüz açılmadı.')
    expect(html).not.toContain('Yeniden dene')
  })

  it('ağ veya 429 hatasında role="alert" uyarısı ve satır içi Yeniden dene düğmesi gösterir', () => {
    const html = renderToStaticMarkup(
      <DeleteAccountStatus
        {...baseProps}
        availability="error"
        availabilityError="Çok sık deneme. Biraz sonra yeniden deneyin. (15 saniye sonra yeniden deneyebilirsin.)"
      />,
    )
    expect(html).toContain('role="alert"')
    expect(html).toContain('Çok sık deneme. Biraz sonra yeniden deneyin. (15 saniye sonra yeniden deneyebilirsin.)')
    expect(html).toContain('Yeniden dene')
    expect(html).not.toContain('Bu ortamda hesap silme henüz açılmadı.')
  })

  it('yeniden deneme başarılı olup available durumuna geçtiğinde silme formunu gösterir', () => {
    const html = renderToStaticMarkup(
      <DeleteAccountStatus {...baseProps} availability="available" availabilityError="" />,
    )
    expect(html).toContain('Onaylamak için HESABIMI SİL yaz')
    expect(html).toContain('Hesabımı kalıcı olarak sil')
    expect(html).not.toContain('Yeniden dene')
  })
})
