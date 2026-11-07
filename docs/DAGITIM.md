# Doksana dağıtımı ve kabul denemesi

7 Kasım 2026 otomatik dağıtım: `main` push → başarılı doğrulama → Cloudflare dağıtımı ve sağlık kontrolü. PR’lar dağıtım yapmaz. İki GitHub Actions secret’ının kurulumu ve kapsam [otomatik dağıtım rehberinde](OTOMATIK_DAGITIM.md).

7 Kasım 2026 eklemesi: TCP erişimi olmayan bulut ortamı için `npm run db:https` ile şifreli uygulama snapshot'ı, ayrı PG17 restore provası ve transaction/checksum korumalı HTTPS migration yolu eklendi. Canlıdaki 21 migration eşleşmesi, geçici yazma/rollback ve gerçek yedek geri yüklemesi doğrulandı. Cloudflare sağlık yoluna dar BIC istisnası uygulandı; HTTP istemcisi ve Chromium'da 200 alındı. Kullanım ve sınırlar [bulut geliştirme rehberinde](BULUT_GELISTIRME.md).

6 Kasım 2026 · Planın 12. adımı sürüyor. K43 ile kullanıcı beta ortamını/davet kodunu kaldırdı; ayrı `doksana` Worker'ı ve `https://doksana.app` hedefini seçti. Alan adını Cloudflare üzerinden satın aldığını bildirdi. Önceki `doksana-beta` Worker'ı kaldırıldı; diğer uygulama ve hesabın ortak workers.dev alt alanı değiştirilmedi.

## Ortam ve güvenli kurulum

Mevcut Supabase projesine PostgreSQL 17 / `eu-west-1` session havuzu üzerinden 1–20 migration uygulandı. Servis RPC 200; anonim doğrudan RPC erişimi kapalı. Hosted yönetici atanmadı. Soru/yayın havuzu boş; araştırmadaki 35 soru puansız ve inceleme verisidir. Sentetik sorular canlıya yüklenmedi.

- `npm run deploy:check`: Git dışındaki `.dev.vars.production` ayarlarını ve ana `.dev.vars` içindeki yalnız `DATABASE_URL` bağlantısını değerlerini yazmadan denetler. Uygulama kökeni `https://doksana.app`, aynı Supabase projesi, TLS direct/session bağlantısı ve farklı oturum/rate anahtarı gerekir. `LOCAL_PROTOTYPE` kapalıdır.
- `npm run deploy`: build ve **dry-run**; `-- --apply` gerçek dağıtım. Kaynak önce commit edilmiş olmalıdır. Manifest yalnız `doksana` Worker'ı, tek `doksana.app` custom domain'i, kapalı workers.dev/önizleme yolları ve sekiz sunucu ayarıyla kabul edilir. Beta ayarları reddedilir. Statik uygulama herkese açıktır; hesap/yönetici yollarının yetki denetimleri korunur.
- `npm run db:hosted`: yalnız DB sürümü/boyutu ve şema geçmişini okur. `-- --apply` önce AES-256-GCM uygulama yedeği alır, sonra dosya başına transaction/checksum kaydıyla eksik migration'ları uygular. Aynı oturum kilidini kullanan iki kurucu dosyayı iki kez uygulamaz. Değişmiş checksum veya geçmişi bilinmeyen mevcut Doksana şeması reddedilir.
- `npm run db:hosted -- --backup`: yalnız uygulama yedeği. `BACKUP_ENCRYPTION_KEY` ana `.dev.vars` içindedir; yedekten ayrı güvenli kopyası da korunmalı. Yönetilen `auth` şeması yedeğe/uygulama migration'ına katılmaz. Günlük takvim kurmaz; en fazla 24 saatlik pencere ve 7 günlük dönen saklamayı operatör uygulamalıdır. [İşletim rehberi](ISLETIM_VE_GUVENLIK.md).

`.dev.vars` mevcut yerel oyun ayarlarını korur; `.dev.vars.production` hosted uygulama ayarları ve sabit Cloudflare hesabıdır. Worker'a yüklenen `.local/runtime-secrets.json` sekiz ayarla sınırlıdır. **DATABASE_URL, BACKUP_ENCRYPTION_KEY ve LOCAL_PROTOTYPE yüklenmez.** Gizli dosyalar 0600 ve Git dışındadır. İstemci paketi sunucu sırları için taranır.

DB bağlantısı doğrudan veya Session pooler 5432 olmalıdır; 6543 işlem havuzu migration/yedek için kabul edilmez. Aynı proje/bölge/kullanıcı, URL kodlu parola ve TLS korunur. [Supabase bağlantıları](https://supabase.com/docs/guides/database/connecting-to-postgres).

`doksana.app` aynı Cloudflare hesabındaki zone üzerinden Worker custom domain olarak bağlanır; DNS/sertifikayı Cloudflare yönetir. Hesabın workers.dev adını değiştirmek diğer Worker'ları etkileyebileceği için kullanılmaz. [Custom Domains](https://developers.cloudflare.com/workers/configuration/routing/custom-domains/), [workers.dev](https://developers.cloudflare.com/workers/configuration/routing/workers-dev/).

## Canlı dağıtım kaydı

6 Kasım 2026: `a62b292` kaynağı `doksana` Worker'ına dağıtıldı; Cloudflare `doksana.app (custom domain)` ve 10 dakikalık cron'u doğruladı. Genel DNS A/NS kayıtları oluştu; hostname/sertifika doğrulaması korunarak HTTPS HTML/JS ve sağlık/günlük/hesap API'leri 200, yetkisiz yönetim isteği 401 verdi. Beta kodu/çerezi gerekmez. İlk günlük yanıt `available=false`: henüz gerçek beşli yayımlanmadı.

Yerel DNS ve uygulama içi tarayıcı henüz yeni alan adını çözemediği için tarayıcı görüntüsü ve tam Google hesap dönüşü kabulü açık kaldı. Bu durum genel DNS ile yapılan HTTPS kontrolünden ayrıdır. Kullanıcı Supabase Site URL/callback ayarını eklediğini bildirdi. Gerçek sunucu giriş başlangıcı 303 → Supabase 302 → accounts.google.com; `https://doksana.app/api/auth/callback`, S256 PKCE ve Secure/HttpOnly/Lax OAuth çerezi doğrulandı. Hesap seçimi/izin adımı otomatik tamamlanmadı.

[PR #11](https://github.com/oonacitarhan/doksana/pull/11) kullanıcı tarafından merge edildi (`025920b`). Hosted içerik ve yönetici rolü varsayılmaz.

## Google girişi

Supabase Auth → URL Configuration'da Site URL `https://doksana.app`; Redirect URLs listesinde `https://doksana.app/api/auth/callback*` olmalı. Mevcut yerel adresler korunur. Sondaki yıldız tek kullanımlık `state` sorgusunu eşleştirir; bütün host/yollar için geniş wildcard açılmaz. Eski beta callback izni varsa kaldırılmalı. Google istemcisinin sağlayıcı callback'i Supabase adresinde kalır. Google uygulaması Testing modundaysa katılımcıların izin durumu ayrıca kontrol edilir. [Yönlendirme kuralları](https://supabase.com/docs/guides/auth/redirect-urls).

## Doğrulama ve sınırlar

[PR CI doğrulamasında](https://github.com/oonacitarhan/doksana/actions/runs/42279055113) 57 hızlı test ve 126 DB/HTTP/migration testi; lint/tür/build ve içerik önizlemesi geçti. Dağıtım hedefi kontrolünün koşulu ters çevrilince test başarısız oldu; özgün koşul geri yüklendi. Yüksek/kritik bağımlılık bulgusu yok; mevcut 10 orta seviye geliştirme aracı bulgusu ve 12 Kasım yeniden değerlendirmesi README'de kayıtlıdır.

`npm run test:load` yeni geçici PostgreSQL/PostgREST oluşturur; gerçek projeye yük göndermez. 100 oyuncu, 10 eşzamanlı akış; beş soruda yenilemenin süreyi uzatmaması, yanlış→doğru, tekrarın ikinci puan üretmemesi ve tek 500 puanlık sonuç denetlenir. CI'da `test:db` içinde de çalışır. Yerel ölçüm: 100 sonuç, 100 güvenli tekrar, 2300 istek / 0 hata; 9,57 sn. Tur açma p95 251,18 ms, soru başlatma 52,92 ms, yanlış/doğru 54,87 / 55,33 ms. Node/Hono → PostgREST → PostgreSQL ölçümüdür; Cloudflare CPU'su, Türkiye–Avrupa ağı veya üretim kapasitesi değildir.

Kurulum öncesi gerçek şifreli yedek ayrı PostgreSQL 17'ye geri yüklendi. Sağlayıcı rol adları yalnız yalıtılmış hedefte NOLOGIN olarak modellendi; hosted DB geri alınmadı. Gerçek kurtarmada güncel Auth/silme kayıtlarıyla uzlaştırma zorunludur. Son yerel tekrar kontrolünde Docker hizmeti kapalıydı; tam DB doğrulaması CI üzerinde geçti. 35 soru/346 cevabın puan uydurulmadan içe alınması ve 35 sorunun da yayıma kapalı kalması doğrulandı. 6 Kasım 2026 saat 22.30 İstanbul canlı cron kaydı `outcome=ok`: close_official, retention, rates ve guests görevleri başarılı, bekleyen iş yok; hesap silme kuyruğu başarılı/0 işlem. Bu kayıt gerçek kullanıcı hesabı silme kabulü değildir.

Gerçek Auth eski `{code:404,error_code:'user_not_found'}` biçimini döndürdü. Silme işleyicisi eski/yeni biçimi denetler; çelişen/eksik kodda uygulama verisini silmez. Gerçek hesap silinmeden mevcut olmayan sentetik UUID'ye GET ile yönetici okuma yetkisi kontrol edildi.

Migration 20 daha önce hosted DB'ye uygulanmış beta rate scope kaydıdır. Checksum geçmişi korunur; artık hiçbir uygulama yolu bu scope'u çağırmaz. Beta kapısı ve sentetik veri kurulum komutu kaldırıldı.

## Kalan kabul işleri

- Yerel DNS yayılımı sonrası tarayıcı görüntüsü, tam Google hesap dönüşü ve iki fiziksel cihazda aynı tur/süre.
- İlk kaynaklı gerçek beşlinin eksiksiz cevap/kademe/alias incelemesi ve yayını; misafir tam maç, yenileme/ağ kesintisi, arşiv ve sıralama.
- iPhone/Safari ve Android klavye/IME, Türkçe/ASCII, sayaç, 00.00 kapanışı ve PNG/native paylaşım.
- İzinli ayrı test hesabıyla hesap silme; yönetici olmayanın reddi. Ana kullanıcı hesabı test için silinmez; yerel yönetici izni hosted ortama taşınmaz.
- Gerçek bakım/yedek/bildirim düzeni, sağlayıcı kullanımı ve maliyet. Free planlar Paid/Pro'ya otomatik yükseltilmedi; satın alma günündeki toplam ve önceki genel yayın bütçe sınırı gözetilmeli.

Bu işler bitmeden 12. adım veya genel yayın kabulü tamamlandı denmez. K26/K29 geçmiş sonuç düzeltmesi genel yayından önce ayrı yayın engelidir. Kabul kayıtlarına e-posta, Google UUID'si veya gizli değer yazılmaz.
