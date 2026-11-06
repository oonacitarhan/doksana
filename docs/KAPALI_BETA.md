# Üç kişilik kapalı beta

6 Kasım 2026 · Planın 12. adımı sürüyor. Kullanıcı geçici beta davet kodunu ve mevcut Supabase projesini seçti. Workers Free + Supabase Free kararı değişmedi; yeni ücretli plan/servis açılmadı. Gerçek katılımcı denemesi ve hosted kabul kontrolleri henüz tamamlanmadı.

## Hazırlık ve erişim

Davet kodu yalnız üç katılımcıya paylaşılacak; kodun paylaşılması gerçek kişi sayısını teknik olarak sınırlandırmaz. Kod hesap girişi değildir; içeride misafir ve mevcut Google akışları korunur. Sunucu denetimi HTML, statik varlık ve API yollarını birlikte kapatır; yalnız arayüzde bir kod alanı göstermek yeterli değildir. Beta kodunu Git'e, URL sorgusuna veya loga koyma. Erişim kodu veya imza anahtarı değiştiğinde eski beta izinleri iptal edilebilmelidir.

Mevcut Supabase Auth projesi kullanılacak; oyun migration'larının 1–20 dosyası hosted projeye uygulandı. PostgreSQL 17 ve `eu-west-1` session havuzu doğrulandı. Servis RPC 200; anonim doğrudan RPC erişimi kapalı. Gerçek kullanıcı hesabına yönetici rolü henüz verilmedi. Yerel `DATABASE_URL` doğrudan veya Session pooler bağlantısı olmalı. Supabase Connect ekranındaki proje/bölge/kullanıcıyı koru; IPv4 gerekirse Session pooler'ın 5432 portunu kullan. 6543 işlem havuzu migration/yedek bağlantısı olarak kabul edilmez. Paroladaki özel karakterleri URL kodlamasıyla yaz, TLS için `sslmode=require` veya doğrulamalı TLS ayarı kullan. Değeri yalnız Git dışındaki yerel ayarlarda tut. [Supabase bağlantıları](https://supabase.com/docs/guides/database/connecting-to-postgres).

`npm run beta:check`, `.dev.vars.beta` sunucu ayarlarını ve ana `.dev.vars` içindeki yalnız `DATABASE_URL` bağlantısını kontrol eder ve değerleri yazdırmaz. HTTPS uygulama kökeni, aynı Supabase projesi, yerel prototip istisnasının kapalı olması, gerekli anahtarlar, farklı oturum/rate anahtarları ve aynı projeye TLS DB bağlantısını denetler. Parametreyle hedef host/port değiştirme veya TLS'yi kapatma reddedilir. Başarılı sonuç migration, gerçek sağlayıcı yetkisi, kapalı erişim veya fiziksel cihaz kabulü kanıtı değildir.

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

## Güvenli kurulum ve dağıtım komutları

- `npm run beta:db`: yalnız DB sürümü/boyutu ve şema geçmişini okur. `-- --apply` önce AES-256-GCM uygulama yedeği alır, sonra dosya başına transaction/checksum kaydıyla eksik migration'ları uygular. Aynı oturum kilidini kullanan iki kurucu dosyayı iki kez uygulamaz. Değişmiş checksum veya geçmişi bilinmeyen mevcut Doksana şeması reddedilir. Yönetilen `auth` şeması yedeğe/uygulama migration'ına katılmaz.
- `npm run beta:db -- --backup`: yalnız uygulama yedeği; anahtar ana `.dev.vars` içindeki `BACKUP_ENCRYPTION_KEY` değeridir. Bu anahtarı yedek dosyasından ayrı güvenli bir yerde de koru. Yerel kopyalar/anahtar Git'e veya CI artifact'ine taşınmaz. Bu komut günlük takvim kurmaz; beta boyunca en fazla 24 saatlik pencere ve 7 günlük dönen saklamayı operatör uygulamalıdır. Ayrıntılar işletim rehberindedir.
- `npm run beta:db -- --seed-demo`: yalnız açık `BETA_MODE=closed` profilinde, aynı projedeki boş soru/yayın havuzuna dün/bugün/yarın sentetik beşli ekler. Önce yedek alır. Mevcut içeriği değiştirmez; `is_demo=true` sonuçlar kamu sıralamasından dışlanır. Demo günü gerçek yayınla sonradan değiştirilemez. Kullanıcının içerik seçimi gelmeden çalıştırılmaz.
- `npm run beta:deploy`: ayrı beta build'i ve **dry-run**. Doğrulanmış HTTPS/same-project ayarı, kapalı beta manifesti, bütün varlıkların Worker'dan geçmesi ve istemci paketinde sunucu sırrı bulunmaması zorunludur. `-- --apply` gerçek dağıtım yapar; kaynak önce commit edilmiş olmalıdır. Provider Free planı/hesabı ve hedef Worker ayrıca doğrulanır.

`.dev.vars` yerel oyun/DB araçlarına aittir; mevcut yerel Auth ayarlarını koru. `.dev.vars.beta` hosted uygulamanın ayrı oturum/rate/davet/izin anahtarlarını, HTTPS adresini ve sabit hedef Cloudflare hesabını taşır. Dağıtım aracı yalnız on gerekli uygulama ayarını `.local/beta-runtime-secrets.json` dosyasından Worker'a yükler. **DATABASE_URL, BACKUP_ENCRYPTION_KEY ve LOCAL_PROTOTYPE yüklenmez.** Gizli dosyalar 0600, Git dışındadır.

Supabase Redirect URLs listesine `https://doksana-beta.heyet-support.workers.dev/api/auth/callback*` eklenmelidir; mevcut yerel adresleri koru. Sondaki yıldız, callback'in tek kullanımlık `state` sorgusunu eşleştirir; bütün alan adları/yollar için geniş wildcard açma. [Supabase yönlendirme kuralları](https://supabase.com/docs/guides/auth/redirect-urls). Google OAuth uygulaması Testing modundaysa diğer iki katılımcının izin durumunu da kontrol et.

Gerçek sağlayıcı kontrolünde eski Auth hata biçimi `{code:404,error_code:'user_not_found'}` görüldü. Silme işleyicisi hem bu biçimi hem yeni `code:'user_not_found'` yanıtını doğrular; çelişen/eksik kodda uygulama verisini silmez. Gerçek hesap silinmeden, mevcut olmayan sentetik UUID'ye GET ile yönetici okuma yetkisi kontrol edildi.

Kurulum öncesi gerçek şifreli yedek ayrı PostgreSQL 17'ye geri yüklendi. Sağlayıcıya özgü rol adları yalnız yalıtılmış hedefte NOLOGIN olarak modellendi; hosted DB geri alınmadı. `npm run test:db` PostgreSQL 16/17 migration, checksum, rollback ve iki kurucunun yarışı ile beta/Google/çıkış ayrımını kapsar. Gerçek felaket kurtarmasında güncel Auth/silme uzlaştırması yine zorunludur.
