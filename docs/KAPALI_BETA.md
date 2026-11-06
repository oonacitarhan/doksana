# Üç kişilik kapalı beta

6 Kasım 2026 · Planın 12. adımı sürüyor. Kullanıcı geçici beta davet kodunu ve mevcut Supabase projesini seçti. Workers Free + Supabase Free kararı değişmedi; yeni ücretli plan/servis açılmadı. Gerçek katılımcı denemesi ve hosted kabul kontrolleri henüz tamamlanmadı.

## Hazırlık ve erişim

Davet kodu yalnız üç katılımcıya paylaşılacak; kodun paylaşılması gerçek kişi sayısını teknik olarak sınırlandırmaz. Kod hesap girişi değildir; içeride misafir ve mevcut Google akışları korunur. Sunucu denetimi HTML, statik varlık ve API yollarını birlikte kapatmalı; yalnız arayüzde bir kod alanı göstermek yeterli değildir. Beta kodunu Git'e, URL sorgusuna veya loga koyma. Erişim kodu veya imza anahtarı değiştiğinde eski beta izinleri iptal edilebilmelidir.

Mevcut Supabase Auth projesi kullanılacak; oyun migration'ları henüz hosted projeye uygulanmadı. Yerel `DATABASE_URL` doğrudan veya Session pooler bağlantısı olmalı. Supabase Connect ekranındaki proje/bölge/kullanıcıyı koru; IPv4 gerekirse Session pooler'ın 5432 portunu kullan. 6543 işlem havuzu migration/yedek bağlantısı olarak kabul edilmez. Paroladaki özel karakterleri URL kodlamasıyla yaz, TLS için `sslmode=require` veya doğrulamalı TLS ayarı kullan. Değeri yalnız Git dışındaki yerel ayarlarda tut. [Supabase bağlantıları](https://supabase.com/docs/guides/database/connecting-to-postgres).

`npm run beta:check` yalnız bağlantı ayarlarını kontrol eder ve değerleri yazdırmaz. HTTPS uygulama kökeni, aynı Supabase projesi, yerel prototip istisnasının kapalı olması, gerekli anahtarlar, farklı oturum/rate anahtarları ve aynı projeye TLS DB bağlantısını denetler. Parametreyle hedef host/port değiştirme veya TLS'yi kapatma reddedilir. Başarılı sonuç migration, gerçek sağlayıcı yetkisi, kapalı erişim veya fiziksel cihaz kabulü kanıtı değildir.

## Yalıtılmış tam maç yükü

`npm run beta:load` mevcut gerçek/veri içeren DB'ye bağlanmaz; yeni geçici PostgreSQL/PostgREST oluşturur ve yalnız sentetik beşliyi kullanır. Rastgele dış hedef seçeneği yoktur. 100 oyuncu, 10 eşzamanlı akış: her soruda başlatma, yenilemede aynı son zaman, yanlış→doğru cevap, ilk doğru gönderimin tekrarı ve son 500 puan doğrulanır. Soru süreleri hızlandırılmaz; normal 30 saniyelik sınır sürer. Hesap, cevap metni, çerez veya anahtar rapora yazılmaz. Test DB'si kapanır.

Rapor `.local/beta-yuk-raporu.json` dosyasına ve CI loguna gider. Bu test CI'da da çalışır. 6 Kasım 2026 yerel ölçümü:

| Ölçüm | Sonuç |
|---|---|
| Tamamlanan oyuncu / tekil 500 puanlı resmî sonuç | 100 / 100 |
| İkinci etki üretmeyen tekrar | 100 |
| API isteği / başarısız istek | 2300 / 0 |
| Akış süresi (ortam açılışı hariç) | 9,57 sn |
| Tur açma p95 | 251,18 ms |
| Soru başlatma p95 | 52,92 ms |
| Yanlış / doğru cevap p95 | 54,87 / 55,33 ms |

Ölçüm yerel Node/Hono → PostgREST → PostgreSQL içindir. Cloudflare Worker CPU'sunu, Türkiye–Avrupa ağını, Google sağlayıcı gecikmesini veya 100 aynı anda başlayan gerçek oyuncuyu ölçmez. Üretim kapasite/gecikme garantisi vermez. Gerçek beta ölçümleri ayrıca kaydedilecek.

## Katılımcı kabulü

Katılımcılar seçildiğinde, üç kişi için ayrı satırlı sonuç kaydı tutulmalı; e-posta/Google UUID'si kamu raporuna yazılmamalı. Her kontrolün cihaz/tarayıcı ve tarihi kaydedilmeli. Aşağıdakiler fiziksel cihazda henüz yapılmış sayılmaz:

- iPhone/Safari ve Android: gerçek klavye, Enter/IME, Türkçe/ASCII cevap, sayaç ve alanın görünmesi.
- Misafir maçının beş sorusu, yanlış sonrası yeniden cevap, yenileme ve ağın gidip gelmesi; aynı isteğin ikinci puan üretmemesi.
- Google girişinden sonra iki cihazda aynı tur/süre; hesapta aynı günün sonucu varsa misafir sonucunun onu değiştirmemesi.
- Arşiv tekrarı, resmî sonuç ayrımı, takma ad ve 1,1,3 sıralaması; PNG/native paylaşım ve yedek kopyalama.
- İstanbul 00.00 kapanışı ve yeni güne geçiş; başlayamadığı soruların 0 olması.
- Ayrı silinebilir test hesabında açık onayla hesap silme; gerçek ana hesabı test için silme. Yönetici olmayan hesabın panelden reddi.

Hosted kabul için gerçek DB bölgesi/sürümü, API p95/hata oranı, günlük DB/istek/egress kullanımı ve mevcut maliyet ayrıca kaydedilmeli. Operasyon/yedek/bildirim adımları [işletim rehberine](ISLETIM_VE_GUVENLIK.md) tabidir. Gerçek katılımcı, cihaz, içerik ve sağlayıcı kontrolleri bitmeden 12. adım tamamlandı veya genel yayına hazır denmemelidir. K26/K29 geçmiş sonuç düzeltmesi genel yayından önce ayrı yayın engeli olarak sürer.
