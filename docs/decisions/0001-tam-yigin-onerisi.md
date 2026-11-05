# ADR 0001 — Doksana tam yığın kararı

**Durum:** Kabul edildi; 5 Kasım 2026 plan incelemesi. Sonraki 5 Kasım 2026 talimatıyla yerel uygulama iskeletine başlandı.

**Tarih:** 5 Kasım 2026.

## Bağlam

Doksana başlangıçta yaklaşık 100 günlük aktif oyuncuya, alan adı hariç aylık 1.000–2.000 TL altyapı bütçesine ve hızlı büyütülebilen bir işletime ihtiyaç duyuyor. Google ile giriş, misafir günlük tur, cihazlar arası devam, arşiv, sıralama ve içerik yönetimi ilk sürüme dahil. Süre ve puan sunucuda doğrulanmalı; eşzamanlı gönderim çift sonuç yaratmamalı.

## Karar

React + TypeScript + Vite ile statik arayüz; Cloudflare Workers üzerinde Hono API; Supabase PostgreSQL ve Google Auth; Supabase HTTP/RPC ile atomik oyun işlemleri; GitHub Actions ile doğrulama ve dağıtım. Üç kişilik kapalı beta Workers Free + Supabase Free ile başlayacak; genel yayından önce tek Supabase Pro projesi ve Workers Paid planına geçilecek.

Mimari kabul edildi; kullanıcının sonraki 5 Kasım 2026 talimatıyla 2. adımdan yerel uygulama geliştirmeye başlandı. Sağlayıcı hesabı açılmadı ve ücretli plan etkinleştirilmedi. Avrupa bölgesindeki gerçek gecikme ve ödeme ekranındaki toplam ilgili kurulum adımında doğrulanacak. Planın değiştirilmemiş önerileri kullanıcının açık talimatıyla kabul edilmiştir.

## Gerekçe

Statik sahne ve olay bazlı API, sürekli bağlantı gerektirmeden günlük oyun için yeterli. PostgreSQL transaction ve benzersizlik kuralları tek resmî turu, cevap sürümlerini ve eşzamanlı işlemleri güvenilir biçimde ifade ediyor. Hazır kimlik hizmeti hesap yaşam döngüsünü kolaylaştırıyor. Yönetilen servisler sunucu bakımını azaltıyor.

## Sonuçlar ve bedeller

- İki sağlayıcı var; tek DB’nin kapasitesi ayrıca izlenip büyütülmeli.
- Kapalı beta ücretsiz planlarla başlar; genel yayın için belgelenmiş taban 30 USD/ay; vergi, kur farkı, aşım ve ek projeler ayrıca değerlendirilir.
- Ayrıcalıklı anahtar yalnız backend’de kalır; RLS, RPC yetkisi ve sahiplik denetimi açık tasarlanır.
- SQL migration ve içerik dışa aktarımı taşınabilirliği artırır; Auth geçişini ücretsiz veya otomatik yapmaz.
- BFF çerez oturumu ve Google PKCE akışı ilk prototipte doğrulanır.

## İncelenen alternatifler

Workers + D1 daha düşük taban sağlayabilir; ayrı Google oturumu ve farklı SQL/veri geçişi gerektirir. Vercel + Supabase dağıtım açısından uygun fakat ticari kullanıma uygun plan maliyeti ayrıca gerekir. Tek VPS düşük sabit bedelle çalışabilir; yedekleme, sistem bakımı ve kapasite yönetimi sorumluluğunu artırır.

## İlgili kayıt

[Tam uygulama planının 7, 8, 11, 13 ve 18. bölümleri](../UYGULAMA_PLANI.md) mimariyi, veri bütünlüğünü, kimliği, güncel fiyat kaynaklarını ve inceleme sonrası kabul edilen tercihleri ayrıntılandırır. Kullanıcının ücretsiz kapalı beta değişikliği korunmuştur; gelecekte karar değişirse bu kayıt yeni gerekçeyle güncellenecek.
