# İşletim ve güvenlik

6 Kasım 2026 · Planın 11. adımı. Migration 13–19, Worker Cron ve `/yonetim` → **İşletim**. Uygulama ve yalıtılmış tatbikat hazırdır; hosted oyun DB'si, üretim cron'u, yedek takvimi ve sağlayıcı bildirimleri henüz kurulmuş değildir. Yeni bağımlılık, sürekli hizmet veya ücretli plan açılmadı.

## Düzenli görevler ve saklama

Workers `*/10 * * * *` cron'u UTC'dir; oyun günü yine DB'de `Europe/Istanbul` ile belirlenir. İstek almayan bitmiş resmî turlar da kapanır. Oyun isteğindeki atomik süre kontrolü cron'a bağlı değildir. Cron gecikmesi ek oyun süresi vermez. [Cloudflare Cron](https://developers.cloudflare.com/workers/configuration/cron-triggers/).

| Görev | Bir çağrının sınırı | Korunan kayıt |
|---|---|---|
| Gün kapanışı | 100 resmî tur | Tek resmî sonuç; antrenman kapanışı değişmez |
| Saklama | 1000 normalize gönderim, 1000 audit, 1000 işletim kaydı; mevcut Auth temizliği sınırlı gruplar | 30 günlük gönderimler; 14 günlük audit/işletim günlüğü |
| İstek sayaçları | 1000 süresi dolmuş sayaç | Ham IP saklanmaz |
| Misafirler | 100 oyuncu | Hesaba bağlı oyuncu hiçbir hareketsizlik süresinde bu görevle silinmez |
| Hesap silme | 5 iş; 2 dakikalık lease | Auth başarısızken uygulama verisi korunur; oturumlar kapalı kalır |

K39/K40: **Antrenman tur ayrıntıları ve yarım turlar şimdilik korunur.** Normalize gönderimler yine 30 gün sonra silinir. Google hesabına bağlanmamış misafirlerin turları/sonuçları son etkinlikten 30 gün sonra silinir. Etkinlik kayıtlı oyuncunun doğrulanmış API erişiminde, en fazla dakikada bir güncellenir. Eski veri migration'ı bilinen son tur/soru zamanını korur. Hesaba taşınmış resmî tur, eski misafir kaydı temizlenince kaybolmaz. Hesap silme tüm hesap ayrıntılarını kaldırır.

Görevler sınırlı gruplarla ilerler; birikme sonraki cron'a kalabilir. `remaining` raporu panelde görünür. Gün kapanışı/saklama görevi için çakışan çalıştırıcı advisory kilitle ikinci iş yapmaz; diğer temizlikler satır kilidi/`SKIP LOCKED`, silme işleri lease kullanır. Büyük geçmiş veri yüklemesinde bakım grupları izlenmeli; temizliğin tam bitmesi beklenmeden eksik rapor başarı sayılmamalıdır.

## İstek sınırları ve ölçüm

Ortak PostgreSQL sayaçları bütün Worker örneklerinde atomiktir. Pencere ilk istekte başlar; uygulama zamanı resmî soru süresini değiştirmez.

| Kapsam | Sınır | Anahtar |
|---|---|---|
| Ağ | 6000/dakika | Cloudflare'ın doğruladığı IP'nin günlük HMAC özeti |
| Google giriş/geri dönüş | 300/15 dakika | Aynı ağ özeti; OAuth başlangıcı ayrıca 150/10 dakika ile sınırlıdır |
| Oyun/arşiv | 600/dakika | Kanonik oyuncu özeti |
| Hesap | 240/dakika | Kanonik hesap oyuncusu |
| Yönetim | 240/dakika | Kanonik hesap oyuncusu; ayrıca her RPC'de yönetici rolü |

`RATE_LIMIT_SECRET` oturum şifreleme anahtarından ayrı, en az 32 rastgele baytın base64url karşılığıdır. HMAC her İstanbul gününde yenilenir. RPC'ye ham IP/çerez/anahtar gitmez. Cloudflare Worker alt istekleri `CF-Worker` başlığıyla reddedilir; genel ortamda güvenilir IP/anahtar/DB yoksa denetim kapalı varsayılmaz, 503 döner. Kota aşımı 429 ve `Retry-After` üretir. Sağlık ucu kota dışıdır. Açık HTTP loopback prototipi anahtarsız denenebilir; aynı bayrak genel HTTPS isteğinde denetimi atlatmaz. [Başlıkların güven sınırı](https://developers.cloudflare.com/fundamentals/reference/http-headers/).

`tests/database/http-rate.test.ts`: 100 ayrı sentetik oyuncu, aynı ağ, 10 eşzamanlı tur açılışı; 100 başarılı ve ayrı tur, ardından ağ kotasında 429. `http-auth.test.ts` aynı ağdaki 100 ayrı sentetik Google hesabının girişini de tamamlar; eski 20/10 dakika OAuth ağ eşiği bu testte 429 üretti ve 150/10 dakika olarak güncellendi. `rate-limit.test.ts`: 601 otomatik çağrıdan 600 kabul; iki bağlantı son hakkı paylaşamaz; yeni pencere ve yetki reddi. Bu ölçüm yerel PostgreSQL/PostgREST üstündedir; 100 eşzamanlı oyuncunun bütün maçını veya Türkiye–Avrupa üretim gecikmesini kanıtlamaz. Eşikler dağıtım bölgesi ve gerçek yük görülünce tekrar değerlendirilmelidir; Free kapasitesi garanti değildir. Rate limit, Worker çalıştıktan sonra DB'ye gider; hacimsel DDoS maliyet koruması değildir.

## Uyarılar, maliyet ve günlükler

İşletim paneli yalnız yöneticilere açıktır. Son bakımın hiç çalışmaması/25 dakikayı geçmesi, kalan iş, 14 günlük gerçek yayın boşlukları ve DB boyutu için uyarı gösterir. Sayaçlar en fazla 1001 kaydı sayar; değer 1001 ise daha fazla olabilir. Rapor kontrol zamanı sunucudan gelir; güncel durum için yeniden yükle. Sentetik yayınlar gerçek içerik tamponunu doldurmaz.

`DB_SIZE_WARNING_BYTES` varsayılan 400.000.000 bayttır; Free planındaki 500 MB sınırına yaklaşmayı erken gösterir, sağlayıcının disk/fatura sayacının birebir karşılığı değildir. Ücretli plana geçerken gerçek kota ve kullanılan alanla eşiği yeniden ayarla. [Supabase faturalama](https://supabase.com/docs/guides/platform/billing-on-supabase).

Kabul edilen bütçe değişmedi: üç kişilik beta Workers Free + Supabase Free; genel yayın öncesi Paid + Pro; alan adı hariç aylık 1.000–2.000 TL. Bu aşamada gerçek toplam harcama ve kur ölçülmedi. Panel aylık istek sayısını veya sağlayıcı faturasını çekmez.

Dağıtımda hesap sahibiyle tamamlanacak işler:

1. Cloudflare/Supabase doğru proje ve hesaplarını doğrula; fatura/kullanım ekranında mevcut plan, vergiler ve güncel kurla toplamı kaydet. Yeni ek ürün açma. Genel yayından önce kabul edilmiş Paid + Pro geçişini uygula.
2. Cloudflare Alerts → Platform Notifications'ta hesap/plan için sunulan Workers kullanım/fatura bildirimlerini seç; teslim adresini kullanıcı belirlesin. Her bildirim her planda bulunmaz; kurulu/test edilmiş sayılmaz. Uygun bildirim yoksa beta boyunca günlük kullanım/fatura kontrolünü sorumlu kişi yapmalı. [Resmî bildirim kapsamı](https://developers.cloudflare.com/notifications/notification-available/).
3. Supabase kullanım ekranındaki DB, egress, MAU sınırlarını ve planın sunduğu harcama denetimini kontrol et. Kota yaklaşık %80 olduğunda incele; %90 olduğunda büyümeyi/yeni içerik yükünü durdurup maliyeti değerlendir. Tahmini toplam 2.000 TL'yi aşacaksa yeni servis/plan için kullanıcı kararı al. Uyarı harcamayı otomatik durdurmaz.
4. Cron'u dağıt; gerçek scheduled çalıştırma ve sanitizasyonu log/panelden doğrula. Hata veya 25 dakikadan uzun gecikmede sorumlu kişi müdahale etsin; otomatik dış bildirim alıcısı henüz seçilmedi.

DB'deki işletim/audit kayıtları 14 gün temizlenir. Worker loglarında yalnız görev adları/sayılar ve sınıflanmış hatalar vardır. `invocation_logs:false`, `redact_query_string:true`, traces kapalıdır; OAuth kodlu URL, istek gövdesi, ham cevap, IP veya token yazılmaz. Sağlayıcının kendi erişim/Auth günlükleri ayrıca incelenmelidir. Workers Logs'un yerel saklama süresi en fazla 7 gündür; **14 günlük yerel log saklandığı iddia edilmez**. 1 Aralık 2026 fiyat değişikliği öncesinde tekrar kontrol et. [Workers Logs](https://developers.cloudflare.com/workers/observability/logs/workers-logs/).

Statik varlıklar `public/_headers`, API ise Hono başlıklarıyla korunur: CSP, çerçeveleme engeli, nosniff, no-referrer, kamera/mikrofon/konum kapalı; HTTPS'de HSTS. Statik CSP yalnız kendi betiklerini çalıştırır; mevcut React stilleri için inline stil ve Google/Supabase form yönlendirmeleri açıktır. Vite geliştirmesi üretim statik başlık testi yerine geçmez. [Statik başlıklar](https://developers.cloudflare.com/workers/static-assets/headers/).

## Hesap silme ve kesinti

`/hesap` → **Hesabımı sil** bölümünde kullanıcı `HESABIMI SİL` yazar. Origin, gövde, gerçek Google oturumu ve kanonik sahiplik sunucuda doğrulanır; istemciden kullanıcı UUID'si alınmaz. İstek idempotent kuyruk oluşturur, bütün cihaz oturumlarını ve kamu profilini kaldırır; beklerken yeniden giriş engellenir. Sonraki cron Auth Admin hard delete, ardından uygulama FK zincirini siler. Auth yanıtı kaybolursa yalnız 404 + `user_not_found` açık yokluk sayılır. 403/429/503/yönlendirme tamamlandı kabul edilmez; iş yeniden denenir. İş bitince kuyruktaki UUID de silinir; loga girmez. Kullanıcının Google hesabı silinmez. [Supabase deleteUser](https://supabase.com/docs/reference/javascript/auth-admin-deleteuser).

`AUTH_ADMIN_KEY` yalnız Worker sırrıdır. Hosted ortamda Auth ile oyun DB'si aynı proje kökeninde olmalıdır. **Gerçek Auth + geçici yerel DB birleşiminde silme kapalıdır**; mevcut gerçek hesabı test için silme. Yalıtılmış testlerin iki loopback sağlayıcısı ayrıdır. Silme anahtarı ayarlanmadan arayüz işlem açmaz. Anahtarın varlığı doğru rol/izin kanıtı değildir; beta öncesi ayrı sentetik hesapla uçtan uca doğrulanmalıdır. İş kuyruğu boşalırken hata/log ve paneldeki bekleyen iş sayısını izle. Bağlantı düzelince en geç bir sonraki başarılı bakımda yeniden denenir; kesin bitiş süresi taahhüt edilmez.

Silme, içerik kaynaklı eserleri topluca yok etmez; hesaba bağlı profil, rol, makbuz, Auth denemeleri, oturumlar, tur/gönderim/sonuç/özet ve kişiye bağlanan audit kayıtlarını kaldırır. Kaynak/soru alanlarına kişisel bilgi koyulmamalıdır. Auth'ta kullanıcı silmek tek başına önceden verilmiş JWT'nin kriptografik süresini değiştirmez; uygulama her istekte `/user` doğrular ve yerel oturumları iptal eder. [Supabase kullanıcı yönetimi](https://supabase.com/docs/guides/auth/managing-user-data).

## Anahtar yenileme prosedürü

Oturum anahtarını yalnız değer değiştirerek yenileme; eski şifreli oturumlar açılamaz. İlk sürüm bilinçli olarak bütün cihazların yeniden giriş yapmasını gerektiren prosedür kullanır; eski anahtarı süresiz tutmaz.

1. Bakım penceresinde API/giriş trafiğini ve cron'u durdur; devam eden Worker isteklerinin tamamlanmasını bekle. Yalnız DB sahibi aşağıdaki işlemi uygulamalı:

   ```sql
   begin;
   delete from doksana_auth.sessions;
   delete from doksana_auth.oauth_attempts;
   commit;
   ```

2. Güvenilir rastgele üreticiyle yeni 32 bayt/base64url `SESSION_ENCRYPTION_KEY` oluştur; değerini Git, terminal çıktısı veya chate taşıma. Worker secret deposunda değiştir. Eski sürümlere trafik gitmediğini doğrula; eski anahtarı erişime kapat.
3. `RATE_LIMIT_SECRET` gerekiyorsa bağımsız yenilenir; sayaçlar en geç sonraki temizliğe kalır. Eski kayıtlarla yeni anahtarları aynı değer yapma. DB/Auth servis anahtarlarını sağlayıcıda yenile, Worker ayarlarını güncelle, sağlık + sentetik giriş + rol kontrolünü doğrula; sonra eski anahtarları iptal et.
4. Yeni girişle eski tur/süre/sonucun korunduğunu ve eski cihazın 401 aldığını kontrol et; cron'u yeniden aç. Yedekten eski oturum/OAuth kayıtlarını geri açma.

`http-auth.test.ts` bu prosedürü sentetik oturum, yarım OAuth ve aynı turla doğrular. Gerçek kullanıcı oturumları bu aşamada topluca iptal edilmedi; gerçek anahtar rotasyonu yapılmadı.

## Yedek ve geri yükleme

Pro günlük yedekleri 7 gün tutar; Free için düzenli dışa aktarma önerilir. [Supabase yedekleme](https://supabase.com/docs/guides/platform/backups). Beta için hedef günlük şifreli uygulama yedeği, en fazla 24 saatlik veri kaybı penceresi ve 7 günlük dönen saklamadır. Bu yerel tatbikat otomatik üretim yedeği kurmaz. Yedek konumu/erişim sahibi dağıtımda seçilecek; yeni bulut hizmeti veya Storage/PITR ücreti varsayılmadı.

Üretim uygulama yedeği için DB sürümüyle uyumlu `pg_dump`/`pg_restore` kullan. Bağlantıyı izinleri 0600 olan libpq service/pass dosyalarına koy; parola/connection string'i komut argümanına, GitHub loguna veya chate yazma. Aşağıdaki komutlar **örnektir**; `doksana_yedek` servisi ve Git dışı şifreli çalışma diski önceden kurulmalıdır:

```bash
umask 077
pg_dump --dbname=service=doksana_yedek --format=custom --no-owner --schema=public --schema=doksana_content --schema=doksana_game --schema=doksana_auth --schema=doksana_admin --schema=doksana_ops --schema=doksana_migrations --file=doksana.dump
gpg --symmetric --cipher-algo AES256 --output doksana.dump.gpg doksana.dump
```

GPG parolası etkileşimli girilir; yedek anahtarı oturum/DB anahtarından ayrıdır ve ayrı korunur. Şifreleme doğrulandıktan sonra düz dump'ı kaldır; disk/SSD'de dosya silme güvenli fiziksel silme garantisi değildir, çalışma diski de şifreli olmalıdır. Yalnız şifreli çıktıyı seçilen güvenli konuma taşı; 7 günü aşan kopyaları ve indirilmiş sağlayıcı yedeklerini aynı politikayla temizle. Tarih, migration sürümü ve checksum kaydet; hassas dump'ı CI artifact'i yapma. Uygulama yedeği sağlayıcının `auth` şemasını içermez; Auth projesi kendi yedek/erişim prosedürüne tabidir.

Geri yüklemede:

1. Trafik/giriş/cron kapalıyken canlı DB'deki son bekleyen silmeleri ve varsa henüz yedeğe girmemiş silme isteklerini güvenli kurtarma kaydına al. Bozuk DB hâlâ okunabiliyorsa bunu yeni yüklemeden önce yap. Veri kaybı penceresini kaydet.
2. Önce ayrı boş DB'ye çöz/geri yükle. Roller ve migration sürümü doğru olmalı; `public` şeması boş olarak mevcut kalır. `pg_restore --exit-on-error --no-owner --dbname=service=doksana_kurtarma doksana.dump` örneğindeki hedef, asıl projeden ayrı doğrulanmış kurtarma DB'sidir. Hosted Supabase sistem şemalarını/rollerini körlemesine yerel dump ile değiştirme; sağlayıcının kendi geri yükleme rehberini uygula.
3. RLS/grant, resmî sonuç/özet, kilitli yayınlar ve doğru tarihleri doğrula. Bütün geri yüklenmiş cihaz oturumlarını/OAuth denemelerini yukarıdaki işlemle iptal et; token şifrelerini eski hâliyle açma.
4. Trafiği açmadan önce **her hesabı güncel Auth Admin GET ile karşılaştır**. 404 + `user_not_found` açık yokluksa bu hesaba silme isteğini yeniden uygula; ağ/izin hatasında var/yok varsayma, açılışı durdur. Başarılı yanıtın UUID'sini de eşle. Bu işlem mevcut Auth kullanıcısına DELETE atmaz. Güvenli kurtarma kaydındaki bekleyen silmeleri de yeniden kuyruğa koy. Auth da eski yedekten döndüyse, sağlayıcı dışındaki güncel silme kaydıyla uzlaştırmadan yayını açma; böyle bir kayıt yoksa gizlilik tutarlılığı kanıtlanmış sayılmaz.
5. İzole ortamda sentetik giriş, tur devamı, kamu sıralaması ve yönetici sınırını dene; sonra yedek/cron hedeflerini doğrulayıp trafiği aç. Hatalı migration geri alınacaksa önceki uygulama sürümüyle şema uyumluluğunu doğrula; kabul edilmiş veri silmesini tersine çevirecek eski yedeği doğrudan yayına alma.

`tests/database/backup.test.ts` gerçek `pg_dump` çıktısını AES-256-GCM ile bellekte şifreleyip ayrı boş PostgreSQL'e yükler; 500 puanı ve kamu erişim reddini doğrular, Auth'ta silinmiş olduğu modellenen hesabın silmesini tekrar uygular. Yeni test konteynerleri kapanır. Gerçek sağlayıcı felaket kurtarması ve yedek anahtarının farklı cihazda açılması dağıtım öncesi ayrıca sınanmalıdır.
