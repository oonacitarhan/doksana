# Tek soruluk tur — 4. aşama

**Tarihsel kayıt:** 5. aşamada bu sözleşme günlük beşliyle değiştirildi. Güncel yerel komut, HTTP yolları ve sonuç biçimi için [günlük beşli rehberini](GUNLUK_BESLI.md) kullan. Aşağıdaki test sayıları ve uç noktalar 4. aşamanın tamamlandığı anı anlatır.

6 Kasım 2026. Bu aşama tek soruluk, açıkça sentetik bir yerel denemedir. Resmî günlük beşli ve sıralama 5. aşama ve sonrasında geliştirilecektir. Araştırma havuzuna puan atanmaz.

## DB otoritesi

`202611050004_single_question_game.sql` misafir, deneme turu, tur sorusu ve normalize gönderim kayıtlarını ekler. `doksana_game` özel şemadır; RLS açıktır. PUBLIC/anon/authenticated rolleri RPC çağırmaz. Yalnız backend'in `service_role` rolü izin verilen RPC'leri çağırabilir; bu rolün özel tabloları doğrudan okumasına izin verilmez.

Misafir çerezinin SHA-256 özeti sahiplik anahtarıdır. Ham token DB'ye yazılmaz. Tur açma, aynı misafir ve deneme sürümünde mevcut turu döndürür; başlatma aynı 30 saniyeyi yeniden kullanır. Son zaman, başlangıç +30 saniye ile İstanbul gün kapanışının küçük olanıdır. Başlamamış soru da kapanıştan sonra 0 olur.

Cevap RPC'si sahiplik denetimi ve satır kilidinden **sonra** `clock_timestamp()` alır. Son zamana eşit veya sonraki cevap gol olamaz. Yanlış/belirsiz cevap son zamanı değiştirmez. Belirsiz kısa ad tam ad ister. İlk doğru cevap gol ve sürümdeki sabit puanı kaydeder; nihai sonuç yeniden değiştirilemez.

İstek kimliği tur içinde tekildir. Aynı kimlik ve normalize cevap tekrarlandığında yeni etki oluşmaz. Aynı kimlikle başka cevap 409'dur. Yinelenen yanıt önceki gönderimin sonucunu ve turun **güncel** görünümünü taşır; böylece eski bir yanlış yanıt yeni golü geriye çeviremez. İstemciden puan veya başlangıç saati alınmaz.

Normalize gönderimlerde 30 günlük son saklama zamanı ve `doksana_purge_submissions()` silme işlevi vardır. Zamanlanmış işletim görevi 11. aşamada bağlanacaktır; genel yayından önce gereklidir. Ham istek gövdeleri uygulama loglarına yazılmaz. Bu aşamada gerçek hesap veya resmî puan kaydı yoktur.

## Doğrulama sınırı

Gerçek PostgreSQL testleri yenileme/başlatma tekrarını, yanlış → doğru akışını, belirsiz alias'ı, istek tekrarı/çakışmasını, sahiplik ve rol sınırlarını, kesin son zamanı, İstanbul kapanışını ve iki bağlantıda eşzamanlı cevap/kilit beklemesini sınar. Bekleyen isteğin transaction başlangıcı ek süre vermez.

Sentetik kadro yalnız `tests/fixtures/prototype.sql` içindedir ve migration'lar tarafından otomatik yüklenmez. Nadirlik/puan değerleri ölçüm veya üretim içeriği olarak sunulmaz. Yerel test DB'si geçicidir; uygulama yenilemesi kayıtları korur, test ortamını kapatıp yeniden açmak yeni test DB'si oluşturur.

## HTTP ve yerel çalışma

```sh
npm ci
npm run dev:game
```

Docker gerekir. Komut yalnız bu oturum için PostgreSQL ve gerçek PostgREST 16.5 container'ları ile Vite/Worker'ı başlatır. Arayüz `http://127.0.0.1:5173/` adresindedir. PostgreSQL portu yayımlanmaz; container'lar kendilerine özel köprü ağındadır. RPC portu rastgele seçilir ve yalnız `127.0.0.1` üzerinde yayımlanır. Köprü ağında PostgreSQL SCRAM parolası, HTTP/RPC'de ayrıca imzalı `service_role` JWT'si gerekir. İkisi de başlangıçta rastgele oluşturulur. İmajlar digest ile sabittir. Ağsız DB birim testleri mevcut yalıtımı kullanır; bu ağ yalnız açıkça seçilen yerel RPC denemesi içindir.

Geçici Worker yapılandırması `.local/game-…/wrangler.json` altında, 0700 dizin ve 0600 dosya izniyle üretilir; tarayıcıya aktarılmaz ve Git tarafından yok sayılır. `Ctrl+C` çocuk sunucuyu kapatır; yalnız bu oturumun container/ağı ve oluşturduğu yapılandırma temizlenir. Mevcut `.dev.vars` dosyası değiştirilmez. Süreç zorla öldürülürse adında süreç/zaman kimliği bulunan yerel kaynakların elle temizlenmesi gerekebilir; genel Docker temizliği yapılmaz.

Normal `npm run dev` dış DB ayarı olmadan açılış ekranını sunar. Bağlı ortamda backend `DATABASE_RPC_URL` (Supabase için `/rest/v1/rpc` tabanı) ve `DATABASE_SERVICE_KEY` ister. HTTP ve Secure olmayan çerez istisnası yalnız `LOCAL_PROTOTYPE=true` ile loopback HTTP adreslerinde geçerlidir. Genel ortamda HTTPS ve `__Host-`/Secure çerez varsayılandır. Misafir çerezi HttpOnly/SameSite=Strict olan bir tarayıcı oturum çerezidir; hesap girişi değildir.

| HTTP yolu | İşlev |
| --- | --- |
| `GET /api/prototip` | Denemenin bağlantı yapılandırması var mı; cevap veya soru metni vermez |
| `POST /api/turlar` | Misafir kimliği oluşturur veya mevcut deneme turunu sürdürür |
| `GET /api/turlar/:id` | Yalnız sahibine güncel soru/sonuç görünümü |
| `POST /api/turlar/:id/baslat` | Tek sunucu penceresini başlatır veya aynısını döndürür |
| `POST /api/turlar/:id/cevaplar` | Yalnız `answer` ve UUID `requestId` alır |
| `POST /api/turlar/:id/bitir` | Süresi gerçekten dolduysa 0 ile kapatır |

Yazma isteklerinde Origin aynı olmalı. Gövde sınırı 2 KiB, cevap sınırı 120 karakterdir. İstemci oyuncu kimliği, puan, soru sürümü veya saat belirleyemez. RPC yanıtı tür ve durum bakımından doğrulanır; oyuncuya açık alanlar seçilerek döndürülür. SQL hata ayrıntıları, cevap listesi, misafir özeti ve ayrıcalıklı anahtar yanıta konmaz. Tüm oyun yanıtları `no-store` kullanır. [PostgREST rol sistemi](https://docs.postgrest.org/en/stable/references/auth.html), [RPC çağrısı](https://docs.postgrest.org/en/stable/references/api/functions.html).

Bu test PostgreSQL + PostgREST + Hono zincirini gerçekten çalıştırır. Yanıt kaybı denemesinde RPC DB'de tamamlandıktan sonra bağlantı hatası üretilir; aynı istekle tekrar, ikinci puan/kayıt üretmeden önceki sonucu döndürür. Bu 4. aşama testinde Supabase yönetilen ağ geçidi, Auth ve hesap sahipliği doğrulanmadı. Sonradan eklenen gerçek Google Auth ve hesap doğrulaması [7. aşama rehberinde](GOOGLE_VE_SENKRONIZASYON.md) kayıtlıdır; hosted oyun/üretim kurulumu henüz yapılmadı.

## Arayüz ve kontrol sonucu

`src/Game.tsx` hazır → aktif → gol/süre doldu akışını sunar. Tarayıcı sayacı `server_now` ve son zamandan türetilir, monotonic saatle ilerler; sonuç sunucudan kesinleştirilir. Yenileme aynı turu açar. Geciken eski yanıt daha yeni revizyonu geriye çeviremez. Yanıt alınamazsa aynı cevap ve istek kimliğiyle yeniden deneme yapılır; kullanıcı bu sırada cevabı değiştirmez.

6 Kasım doğrulamasında `npm run check` (9 hızlı test), `npm run test:db` (31 test) ve istemci/Worker derlemesi geçti. Son zaman karşılaştırmasının `>=` yerine `>` yapılması sınır testini başarısız kıldı; özgün migration geri yüklendi. Gerçek tarayıcıda yanlış/belirsiz/ASCII doğru cevap, yenilemede aynı süre, 100 puan, süre sonunda 0 ve 360 px görünüm kontrol edildi. Gerçek oyuncu gecikmesi veya yük kapasitesi ölçüldüğü iddia edilmez.
