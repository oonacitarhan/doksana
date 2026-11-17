# Buluttan geliştirme ve yayın

7 Kasım 2026. Geliştirme bulut checkout'unda yapılabilir; telefondan devam etmek için bilgisayardaki dosyalara yeniden erişmek gerekmez. Her görev zaten yalıtılmıştır; kullanıcı açıkça istemedikçe ek Git worktree oluşturulmaz.

Bağımlılık güvenliği: Resmî düzeltmesi henüz yayımlanmayan picomatch açığı için
[yerel kaynak yaması ve zorunlu kontroller](BAGIMLILIK_GUVENLIGI.md) kullanılır.
`npm run check` önce paket bütünlüğünü, tüketicilerin yamalı kaynağa bağlanmasını
ve saldırı süre sınırını denetler. `npm audit --audit-level=high` ayrıca korunur;
yerel fork'u değerlendirmediği için tek başına yeterli güvenlik kanıtı değildir.

## Ortam ve yayın

Node.js 24, npm 11.19.0, Docker ve lockfile ile kurulan bağımlılıklar kullanılır. Yerel oyun `npm run dev:game`; hızlı kontroller `npm run check`; PostgreSQL/HTTP/yük testleri `npm run test:db` ile çalışır.

Bağlantılar ve mevcut session/rate/yedek anahtarları ortam ayarlarında güvenli **doğrudan çalışma zamanı değişkenleri** olarak tutulur. HTTPS proxy'nin yalnız hedefe giderken değiştirdiği secret yer tutucuları yerel şifreleme anahtarı veya PostgreSQL parolası yerine kullanılamaz. Değerler Git'e, sohbete veya başlangıç talimatlarına yazılmaz.

Ortamın `/workspace/.doksana-tools/prepare-deployment.mjs` yardımcısı `.dev.vars.production` ve `.dev.vars` dosyalarını 0600 ile hazırlar; mevcut farklı ayarları ezmez. Token süreç ortamında kalır. Uygulama ayarlarına ek olarak `CLOUDFLARE_API_TOKEN`, `CLOUDFLARE_ACCOUNT_ID`, `SUPABASE_ACCESS_TOKEN` ve kalıcı `BACKUP_ENCRYPTION_KEY` gerekir. Yardımcının kurulumu ortam yapılandırmasındadır; uygulama deposunun parçası değildir.

Cloudflare token'ı ilgili **hesapta** Workers Scripts Write yetkisi gerektirir; yalnız domain kapsamı yeterli olmayabilir. Hesap token'ı `/accounts/{account}/tokens/verify` ile doğrulanır. GitHub için mevcut platform bağlantısı kullanılır.

```sh
node /workspace/.doksana-tools/prepare-deployment.mjs
npm run check
npm run test:db
npm run deploy:check
npm run deploy
```

Son komut dry-run'dır; istemci/Worker derlemesini, istemciye sır sızmamasını ve Wrangler paketini denetler. Diff incelemesi, odaklı commit ve başarılı GitHub push sonrasında `npm run deploy -- --apply`, mevcut `doksana` Worker'ını ve frontend varlıklarını `doksana.app` hedefine yükler. Gerçek yayından sonra sağlık ve değişen davranış ayrıca sınanır. Ortamı **Publish** etmek uygulama dağıtımından ayrıdır.

## PostgreSQL için HTTPS yolu

Bu ortamda doğrudan DB TCP yolu yoktur. `db:https`, Supabase Management API SQL yolunu kullanır; `SUPABASE_ACCESS_TOKEN` ve `SUPABASE_URL` gerekir. Proxy ve CA güveni korunur. Mevcut `db:hosted` aracı doğrudan PostgreSQL erişimi olan ortamlar için korunur.

```sh
# Salt okunur: PG17, migration kaydı ve checksum eşleşmesi
npm run db:https

# Canlıya yazmadan şifreli uygulama yedeği ve yerel geri yükleme provası
npm run db:https -- --backup

# Diskteki mevcut yedeği yeniden doğrulama
npm run db:https -- --verify-backup .local/https-backup-TARIH.json

# Temiz/commit edilmiş kaynak; otomatik yedek + restore sonrası migration
npm run db:https -- --apply
```

Bekleyen migration yoksa `--apply` de canlıya yazmaz. Varsa önce aynı snapshot içinde uygulama tabloları, migration kayıtları, katalog ve sequence değerleri alınır. Uygulanmış migration kaynakları arşive eklenir. Şifreli dosya diske yazılıp yeniden çözülür; ağsız, boş PostgreSQL 17 container'ında şema ve veriler geri yüklenir. Katalog, bütün tablo verileri, sequence değerleri ve anonim oturum erişiminin reddi doğrulanmadan canlı migration gönderilmez.

Checksum farkı, geçmişin arasına yeni dosya eklenmesi ve deponun bilmediği DB geçmişi işlemi durdurur. Yeni migration'lar tek transaction ve psql aracının kullandığı anahtarla advisory transaction kilidi altında uygulanır; API havuzunda session kilidi bırakılmaz. SQL/API hata gövdeleri veri içerebileceği için loglanmaz. Bağlantı koparsa yazma isteği otomatik tekrarlanmaz; önce migration kaydı yeniden kontrol edilir.

Yedek altı `doksana_*` uygulama şemasını ve migration ile yeniden oluşturulan `public.doksana_*` fonksiyonlarını kapsar. Satırlar JSON metni olarak saklanır; bigint hassasiyeti korunur. Generated sütunlar yeniden hesaplanır; identity değerleri korunur. USER trigger'lar yalnız yalıtılmış restore sırasında geçici kapanır; foreign key/check denetimleri korunur. Uygulama ACL'leri migration kaynaklarından yeniden kurulur; sonradan elle verilmiş ek grant'ler yeniden üretilmez.

Arşiv AES-256-GCM ve kalıcı `BACKUP_ENCRYPTION_KEY` ile şifrelenir; kimlik doğrulaması/digest kontrolü yapılır. Açık veri diske yazılmaz; `.local/https-backup-*.json` dosyası 0600'dür. Sağlayıcının `auth`, Storage, rol tanımları, diğer `public` nesneleri ve proje yapılandırması kapsam dışıdır; bu tam Supabase felaket kurtarma yedeği değildir. Yedek ve anahtarın ayrı güvenli kopyaları çalışma makinesinin dışında tutulmalıdır. Otomatik dış depolama ve yedek takvimi kurulmuş değildir. Gerçek geri dönüş öncesinde Auth durumu/silme kayıtları uzlaştırılır; silinmiş hesaplar yeniden açılmaz.

Kapsam dışı FK/döngüler, desteklenmeyen ilişki türleri ve migration kaynaklarından üretilemeyen şema farkı işlemi durdurur. Genel SQL yanıtları 8 MiB ile sınırlıdır. K58'de, büyüyen havuz için yalnız salt okunur yedek snapshot'ına ve yerel PG17 karşılaştırmasının geri okumasına 32 MiB bütçe tanınır; bu sınır da aşılırsa işlem durur. Yazma sorguları büyük yanıt bütçesini kullanamaz. Snapshot tek transaction'da alınır; parçalı/tutarsız yedek veya restore provasını atlama yolu eklenmez. Sequence sayaçları MVCC dışında olduğu için yoğun yazan DB'de snapshot'tan biraz ileride olabilir; bu kimliklerin yeniden kullanılmasına yol açmaz. İlk kurulum ve canlıya otomatik restore açık değildir; CLI yalnız kendi oluşturduğu boş geçici DB'ye restore yapar. Gerçek geri dönüş ayrı bakım işlemidir.

## Canlı sağlık kontrolü ve tarayıcı güveni

K58: Migration 29 otomatik seçimde en az 15 gerçek cevap ve beş farklı grup ister; migration 30, 50 geniş D58 sorusunu ekler. D57 eski sürümleri ve geçmiş sonuçlar saklanır. Bu içerik düzeltmesi kayıtlı beşlileri değiştirmez. Canlıya geçiş yine main doğrulaması sonrasında `npm run db:https -- --apply` ile şifreli yedek ve ayrı PG17 geri yükleme provası gerektirir. Yeni yedek yanıt bütçesi de aynı kaynakta bulunmalıdır; kalıcı yedek anahtarı değiştirilmez.

K56/K57: Otomatik takvim için migration 27, 50 yeni D57 sorusu için migration 28 gerekir. Kod main'e birleşip tam doğrulama geçtikten sonra aynı şifreli yedek/PG17 geri yükleme yoluyla `npm run db:https -- --apply` kullanılır. Pipeline otomatik migration çalıştırmaz. 10 dakikalık mevcut Cloudflare görevi `doksana_auto_schedule` RPC'sini çağırır; her çağrı en yakın boş günü doldurur. İlk kurulumdaki boş günler sırayla tamamlanır; mevcut takvim değiştirilmez. Eksik veya teknik olarak geçersiz havuzda boş yayın oluşturulmaz; bakım raporunda `schedule`, `processed: 0`, `remaining: true` görülür. Yeni servis/anahtar gerekmez.

`GET https://doksana.app/api/health` → 200, `{"status":"ok","service":"doksana"}` ve `Cache-Control: no-store` beklenir. DB için `db:https` ayrı çalıştırılır.

Cloudflare `http_config_settings` kuralı yalnız aşağıdaki ifade için `bic: false` uygular:

```text
http.host eq "doksana.app" and http.request.uri.path eq "/api/health" and http.request.method eq "GET"
```

Bu istisna sağlık istemcilerine verilen 1010 yanıtını giderir. Domain'in genel Browser Integrity Check ayarı açıktır. Kural Cloudflare'da saklanır; `wrangler.jsonc` tarafından yeniden oluşturulmaz. Cloudflare Rules üzerinden kaldırılabilir.

Chromium'un NSS deposunda ortam proxy CA'sı güvenilir olmalıdır. Mevcut sistem CA'sı `certutil` ile aynı kullanıcı/çalıştırma bağlamındaki depoya eklenir. Sandbox dışındaki değişiklik ayrı sandbox'ın ev dizini görünümüne yansımayabilir; tarayıcı testi güven deposuyla aynı bağlamda çalıştırılır. Yeni ortamda proxy CA değişebileceğinden yeniden denetlenir. TLS denetimini kapatma, `ignoreHTTPSErrors` veya `--insecure` kullanma.

## Doğrulama kanıtı

Gerçek projede PG17 ve 21/21 migration eşleşmesi, geçici tabloya HTTPS yazma/rollback ve şifreli uygulama yedeğinin ayrı PG17'ye geri yüklenmesi doğrulandı. Sağlık isteği HTTP istemcisi ve Chromium'da 200 verdi. Canlı uygulama verisi ve migration geçmişi değiştirilmedi. Yeni migration'ın canlıya uygulanması veya yeni uygulama dağıtımı yapılmadı; transaction/checksum/eşzamanlılık ve bozuk yedek davranışları yalıtılmış testlerle sınanır.
