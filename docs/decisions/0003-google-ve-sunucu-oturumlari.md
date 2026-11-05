# ADR 0003 — Google kimliği ve sunucu oturumları

**Durum:** Kabul edilmiş Google girişi, sunucu otoritesi ve K28 hesap üstünlüğü kurallarının uygulama kararı.

**Tarih:** 6 Kasım 2026.

## Bağlam

Oyuncu misafir olarak başlayabilmeli; Google ile girişte iki cihaz aynı resmî turu sürdürmeli. Hesapta aynı günün turu varsa misafir sonucu daha yüksek olsa bile o kayıt korunmalı. Giriş veya token yenilemesi başlamış soruya yeni süre vermemeli. Supabase erişim/yenileme tokenlarını istemci depolamasına koymadan bu sınırı kurmak gerekiyor.

## Karar

Google PKCE akışı Worker üzerinden yürütülür. Kod değişiminden sonra Auth `/user` Google kimliği ve UUID için otoritedir. DB'de Supabase UUID'si tek bir opak oyuncu kaydına bağlanır. Eski adı `guests` olan tablo ortak sahiplik kaydı olarak kullanılır; hesap oyuncusunun rastgele sahip özeti tarayıcıya verilmez. Böylece süre ve cevap RPC'leri tek kalır.

Girişte state ile ayrı HttpOnly/Lax tarayıcı ispatı eşleştirilir; verifier şifreli ve tek kullanımlıdır. Cihaz çerezi yalnız 256 bit rastgele opak token taşır. DB'de bunun özeti, sunucu anahtarıyla AES-256-GCM şifreli Supabase tokenları ve 30 günlük mutlak oturum sonu tutulur. Şifreleme bağlamı oturum özetidir. Yenileme DB lease/sürüm kontrolüyle sıraya girer; süre uzatma veya misafire sessiz dönüş yoktur.

Misafir bağlama giriş başlangıcındaki tur/ispatla atomiktir. Google kullanıcı kilidi hesap oluşturmayı; oyuncu → tur → soru kilit sırası taşımayı sıraya sokar. Hesap turu mevcutsa hesap kaydı korunur. Başlangıç/son zamanlar, cevaplar ve nihai sonuçlar taşımada değişmez.

## Gerekçe

Opak çerez DB'de cihaz bazında hemen iptal edilir; tokenlar JavaScript'e açılmaz. Sahipliği tek noktada çözmek ikinci puanlama motoru gerektirmez. Sunucudaki Auth doğrulaması istemci UUID'sine veya değiştirilebilir kullanıcı metadata'sına güvenmeyi engeller. Sabit uygulama origin'i ve iki dönüş yolu açık yönlendirmeyi sınırlar.

## Sonuçlar ve bedeller

- Her hesaplı oyun isteğinde Auth doğrulaması ağ gecikmesi ekler; yenilemede ek istekler ve sınırlı bekleme vardır. Üç kişilik beta dışında gecikme/kota ölçümü 11–12. aşamada yapılmalıdır.
- Şifreleme anahtarı gizli Worker ayarıdır. Plansız değiştirmek mevcut şifreli kayıtları okunamaz yapar; anahtar değişiminde DB cihaz oturumlarını iptal etme ve yeniden giriş prosedürü gerekir. Süresi dolmuş Auth kayıtlarının düzenli temizliği ve 14 günlük log ayarı 11. aşamada bağlanacaktır.
- Hesap silme uygulaması oyuncu kaydını, turlarını ve Auth kullanıcısını tutarlı silmelidir; yalnız `accounts` satırını silmek oyun verilerini temizlemez. Bu yaşam döngüsü işletim aşamasında tamamlanmalıdır.
- Genel ortam yalnız HTTPS/Secure çerez kullanır. Loopback HTTP istisnası açık yerel bayrağa bağlıdır. Yeni sürekli hizmet, ücretli plan veya SDK bağımlılığı eklenmedi.
- Supabase Auth gerçek sağlayıcıyla yerelde doğrulandı. Hosted oyun şeması, üretim hostu, iki fiziksel cihaz, içerik yayını ve yük testi bu doğrulamanın dışında kaldı.

## İncelenen alternatifler

Tarayıcı SDK'sında erişim/yenileme tokenı tutmak HttpOnly sınırını karşılamaz. Supabase tokenlarını çerezde taşımak yenileme yarışını ve cihaz iptalini istemci sınırına taşır. Her hesap için ayrı oyun fonksiyonları yazmak süre/puan denetimini çoğaltır. Mevcut opak sahiplik katmanı bu tekrarları önler.

## İlgili kayıt

[Google ve senkronizasyon rehberi](../GOOGLE_VE_SENKRONIZASYON.md), [uygulama planı](../UYGULAMA_PLANI.md), [ADR 0001](0001-tam-yigin-onerisi.md), [ADR 0002](0002-gunluk-yayin-ve-resmi-tur.md).
