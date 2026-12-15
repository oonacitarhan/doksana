import { describe, expect, it } from 'vitest'
import { renderToStaticMarkup } from 'react-dom/server'
import Archive from './Archive'
import DeleteAccount from './DeleteAccount'
import Profile from './Profile'
import { IneligibleRankNotice } from './Leaderboard'
import type { IneligibleRankReason } from './Leaderboard'

describe('Oyuncu arayüzü metinleri ve durumları', () => {
  it('DeleteAccount ilk yüklemede kontrol ediliyor mesajı gösterir ve iç teknik terim içermez', () => {
    const markup = renderToStaticMarkup(<DeleteAccount />)
    expect(markup).toContain('Hesap silme durumu kontrol ediliyor…')
    expect(markup).not.toContain('Bu ortamda hesap silme henüz açılmadı.')
    expect(markup).not.toMatch(/sağlayıcı|ortamda/i)
  })

  it('Profile ilk açılışta Profili yeniden yükle düğmesini göstermez', () => {
    const markup = renderToStaticMarkup(<Profile />)
    expect(markup).not.toContain('Profili yeniden yükle')
  })

  it('Archive alt notunda iç mühendislik terimi kullanmaz', () => {
    const markup = renderToStaticMarkup(<Archive />)
    expect(markup).toContain('Cevap geçmişin 30 gün sonra silinir')
    expect(markup).not.toMatch(/sentetik|normalize|sağlayıcı|ortamda/i)
  })

  it('Leaderboard tüm beş uygun olmayan kişisel sıra nedenini kapsar ve updating için güncelleme mesajı verir', () => {
    const reasons: IneligibleRankReason[] = ['nickname', 'not_finished', 'updating', 'demo', 'unpublished']
    for (const reason of reasons) {
      const rendered = renderToStaticMarkup(<IneligibleRankNotice reason={reason} />)
      expect(rendered.length).toBeGreaterThan(0)
      expect(rendered).not.toMatch(/sentetik|normalize|sağlayıcı|ortamda/i)
    }
    const updatingText = renderToStaticMarkup(<IneligibleRankNotice reason="updating" />)
    expect(updatingText).toContain('güncelleniyor')
    expect(updatingText).not.toContain('Bu sonuç kamu sıralamasına dahil değil.')
  })
})
