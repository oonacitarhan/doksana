# Yönetim paneli — 10. aşama

6 Kasım 2026. `/hesap` bağlantısından `/yonetim` ekranına geçilir. Google hesabı olmak tek başına yetmez; DB sahibinin açıkça verdiği yönetici rolü gerekir. Kullanıcı mevcut Google hesabının yalnız geçici yerel oyun DB'sinde ilk yönetici olmasını onayladı. Üretim rolü kurulmadı.

## İçerik akışı

1. Soru listesi en fazla 20 kayıt getirir. Soru geçmişinden önceki sürümler açılır. Yeni soru, cevap/kaynakları eksik bir taslak olarak başlar.
2. Taslakta soru, tarih/sezon ve kapsam sınırı, editör notu, varlık/cevap adları, kaynaklar ve cevap–kaynak ilişkileri düzenlenir. Kaynakta kontrol tarihi ile incelenen bölüm/olay notu tutulur. Kaynak URL'si HTTPS olmalıdır; panel kaynağı kendiliğinden indirmez veya doğrulamaz.
3. Kademe boş bırakılabilir; doluysa 20/40/60/80/100 puandır. Nadirlik gerekçesi, güveni ve sabit sağ/sol yönü ayrıca girilir. Ölçülmüş popülerlik yazma alanı yoktur. Kanonik/ASCII/alias yazımı kabul, belirsiz veya inceleme bekliyor olarak işaretlenir.
4. Metin, cevap veya kaynak düzenlemesinde arayüz inceleme onaylarını temizler. Kapsam, tam cevap kümesi, alias ve kanıt denetimi editör tarafından yeniden işaretlenir. Sunucudaki `publication_issues` her kayıtta güncel eksikleri gösterir; onay işaretlemek teknik eksikleri atlatmaz.
5. Eşleşme önizlemesi kayıtlı sürümde, oyunla aynı `normalize_answer` ve kabul/belirsiz yazım kurallarıyla çalışır. Kaydedilmemiş değişiklikler önizlemeye veya yayına karışmaz. Soru/kaynak doğruluğu ayrıca editörün sorumluluğudur.
6. **Sürümü doğrula ve kilitle** işlemi ancak yayın koşulları tamamlanmışsa mümkündür. Yayımlanmış soru/cevap/kaynak yerinde değiştirilemez. Yeni revizyon eski veriyi kopyalar, yeni cevap/kaynak kimlikleri üretir ve inceleme onaylarını sıfırlar. Eski puan, resmî sonuç ve canlı beşli değişmez.
7. Takvimde beş farklı sorunun sürümü seçilir; taslak kaydetmek yayına açmaz. **Beşliyi planla ve kilitle** yalnız doğrulanmış beş sürümle çalışır. Taslak → planlandı → yayında → arşiv durumu İstanbul gününün DB açılış/kapanış zamanından türetilir; açılış cron beklemez. Geçmiş güne yeni yayın bağlanamaz, aynı güne ikinci kayıt açılamaz. Sentetik `prototype` içerik gerçek yayın yapılamaz.
8. Gerekçe, aktör, hedef ve eski/yeni değer işlem günlüğüne yazılır. Silinmiş hesapların eski içerik işlemleri veritabanı yöneticisine yanlış atfedilmez. Kaynak ve soru listeleri gibi günlük ve takvim de 20 kayıtla sayfalanır.

Araştırmadaki JSON ve Markdown dosyaları kaynak inceleme kaydıdır; bu aşamada dosyalar değiştirilmedi. Yerel DB'ye 35 soru/346 cevap boş puanlarla alındı; hiçbir araştırma sorusu yayımlanmadı. Gerçek araştırma içeriği değiştirildiğinde JSON ve Markdown karşılıkları birlikte güncellenmelidir; panel DB'si Git dosyalarını otomatik düzenlemez.

## Yetki ve ilk kurulum

`doksana_admin.members` özel tablosu uygulama hesabına bağlıdır. Rol tarayıcıdan, Google metadata'sından, e-postadan veya istemcinin gönderdiği UUID'den türetilmez. Her okuma/yazma oturum sahibini backend'de çözer, DB'de yönetici üyeliğini yeniden kontrol eder. Rol iptali sonraki istekte geçerlidir; yetki hatasında arayüz eski içerik görünümünü de kapatır.

İlk yönetici önce normal Google akışıyla uygulama hesabını oluşturur. DB sahibi, doğruladığı Google UUID'si için yalnız sahip bağlantısında aşağıdaki işlemi çalıştırır; gerçek UUID sohbete, Git'e veya operasyon loguna konmaz:

```sql
select doksana_admin.set_member('DOĞRULANMIŞ_GOOGLE_UUID'::uuid, true, 'İlk yönetici için açık onay');
-- İptal: aynı fonksiyonun ikinci parametresi false.
```

Bu fonksiyon `service_role`, `authenticated`, `anon` ve PUBLIC rollerine kapalıdır. Panelde kendini/yeni hesabı yönetici yapma uç noktası yoktur. Uygulama servis rolü yalnız dar, yönetici denetimli public RPC'leri çalıştırır; içerik, üyelik ve günlük tablolarına ham erişim verilmez. Rol değişiklikleri de audit edilir. Üretim hedef hesabı ve sahip bağlantısı dağıtımda ayrıca doğrulanmalıdır.

## API ve işlem güvenliği

| Yol | İşlev |
| --- | --- |
| `GET /api/yonetim/durum` | Yönetici yetkisi kontrolü |
| `GET /api/yonetim/sorular?after=...` | Son sürümleriyle 20 soru |
| `GET /api/yonetim/sorular/:id` | Yetkili sürüm, cevap/kaynak/yazım ve yayın sorunları |
| `GET /api/yonetim/takvim?before=YYYY-MM-DD` | 20 günlük yayın ve taslak/planlandı/yayında/arşiv durumu |
| `GET /api/yonetim/gunluk?before=...` | Gerekçeli son 20 yönetim işlemi |
| `POST /api/yonetim/eslestirme` | `{versionId,text}`; DB kabul/yanlış/belirsiz önizlemesi |
| `POST /api/yonetim/komut` | `{requestId,action,payload}`; create/clone/save/publish/schedule/plan |

Yazma gövdeleri yalnız izinli alanları kabul eder. Yönetim yollarında en fazla 128 KiB; diğer API'lerde mevcut 2 KiB sınırı korunur. Taslak başına 100 cevap, 50 kaynak, cevap başına 20 yazım sınırı vardır. HTTP Origin kontrolü, güvenli opak oturum ve `no-store` korunur. Kaynak URL'leri sunucu tarafından ziyaret edilmediğinden editör girdisinden SSRF yolu açılmaz. React metinleri HTML olarak yorumlamaz.

Düzenleme numarası (`editor_revision`) eski sekmenin yeni içeriği ezmesini engeller. Oyuncu → üyelik → soru/sürüm veya yayın kilitleriyle yetki iptali ve eşzamanlı yazma sıralanır. Klonda kalıcı soru kilidi yeni revizyon numarasını tekilleştirir. Aynı aktör + istek UUID'si için makbuz tutulur: aynı gövde aynı sonucu döndürür; farklı gövde 409 alır. Yanıt belirsizse arayüz aynı UUID/gövdeyle yeniden dener; formu o sırada değiştirtmez.

Audit içerik değişikliklerini taşır; oturum tokenı, e-posta veya oyuncu gönderimleri içermez. Operasyon günlüğü 14 günlük saklama kararına tabidir; temizliği ve hesap silmede kişisel alanların ele alınması 11. aşamada bağlanmalıdır. Küçük komut makbuzları yalnız aktör bağlantısı, istek UUID'si, gövde özeti ve hedef/sürüm sonucunu tutar; hesabın ömrünce yinelenen istekte tek etkiyi korur, hesap silindiğinde cascade ile silinir. Ham istek saklamaz.

Yönetim JS/CSS'i yalnız yönetim sayfasında yüklenen ayrı parçadır. Cevap anahtarı veya servis anahtarı statik pakete konmaz; yetkili veri API'den alınır. Yeni bağımlılık, harici servis veya ücretli plan eklenmedi.

## Doğrulama

- 42 hızlı test; lint, üç TypeScript kapsamı ve istemci/Worker build geçti. Son tam PostgreSQL/PostgREST/HTTP/migration paketi 101 testle geçti.
- 11 yönetim DB testi ve 3 HTTP testi: sıradan hesap/misafir reddi, doğrudan rol yükseltme engeli, CSRF, gövde sınırı, rol iptali, yeni cevap/kaynak, yayın kapısı, klon kilidi, 20 kayıt sayfalama, yanıt kaybı ve iki yöneticinin yazma yarışı.
- Yönetici rol kontrolü geçici kaldırıldığında yetki testi başarısız oldu; özgün kod geri yüklenince 10 DB testi yeniden geçti. Hesap silme sonrası yanlış audit adı da önce başarısız testle gösterilip düzeltildi; genişletilmiş 11 DB testi geçti.
- Gerçek Google oturumunda yerel kaynak/kademe/alias düzenleme, kontrol onaylarının temizlenmesi, kayıt ve DB önizlemesi geçti. `A. Turan` yalnız yeni sentetik revizyonda 60 puanla kabul edildi. Yeni revizyon kilitlendi ve 8 Kasım sentetik beşlisi planlandı; eski yayın/sonuç korunuyor. Eksik yeni sentetik soruda yayın düğmesi kapalı kaldı.
- Gerçek yerel rol geçici iptal edilince panel içeriği kapandı; aynı onaylı rol geri kuruldu. 360 CSS piksel genişlikte yatay taşma yoktu. Son tarayıcı hata konsolunda uygulama hatası görülmedi; rol iptali denemesinde beklenen 403 yanıtı alındı. Fiziksel cihaz denemesi ve üretim yük/gecikmesi ölçülmüş sayılmaz.

Doğruluk, okunabilirlik/sadelik, mimari, güvenlik ve performans diff incelemesi tamamlandı. Gerekçeli audit, dar RPC yetkileri, alan/gövde sınırları, yeni bağımlılık olmaması ve kaynak/anahtarların istemci paketinden ayrılması kontrol edildi. Gizli değer taraması ve yerel Markdown bağlantıları geçti.

## Yayın öncesi kalanlar ve geri alma

Hosted oyun migration'ı/üretim dağıtımı yapılmadı. K26/K29 toplu içerik hatası düzeltmesi bu editörün sıradan revizyon işlemi değildir; geçmiş sonuçları yeniden puanlayan gerekçeli kontrol raporu ve düzeltme sürümü genel yayından önce ayrı bir zorunlu dilim olarak tamamlanmalıdır. Bu panelden canlı soru veya puan yerinde değiştirilerek düzeltme yapılmaz. İşletim rate limit'i, 14 günlük audit/log temizliği, hesap silme ve diğer saklama işleri 11. aşamadadır.

Yerel deneyde rol ve 11/12 migration'ları yalnız geçici DB'ye uygulandı; Google oturumu korundu. Kalıcı ortamda geri alma için rol iptali/özelliği kapatma ve kayıtları koruyan ileri migration kullanılır; içerik veya audit tabloları drop edilmez. Önceki migration'ları geri almak yeni tablo verilerini kendiliğinden güvenle taşımaz.

## Hosted erişim ve bulunamayan sayfa

Kullanıcı, açıkça belirttiği doğrulanmış Google hesabının hosted ortamda yönetici yapılmasını istedi. Yetki DB sahibinin mevcut `doksana_admin.set_member` fonksiyonuyla ve audit kaydıyla verilir; e-posta/UUID Git'e yazılmaz. `/yonetim` ve alt yolları statik SPA'dan önce Worker'a gider. Misafir, bitmiş oturum ve yönetici olmayan hesap gerçek HTTP 404 alır; sağlayıcı/DB arızası 503 olarak kalır. Yetkili yanıt `no-store`; her yönetim API'si ayrıca DB rolünü yeniden doğrulamayı sürdürür.
