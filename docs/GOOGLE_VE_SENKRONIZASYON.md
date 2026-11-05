# Google ve senkronizasyon — 7. aşama

6 Kasım 2026. Google girişinin sunucu oturumu ve hesap sahipliği uygulandı. Kullanıcı Supabase projesini ve Google istemcisini hazırladı; gerçek giriş yerel sentetik oyunla doğrulandı. Kurulum ve doğrulama sınırları aşağıdadır.

## Hesap ve misafir turu

`doksana_auth.accounts` doğrulanmış Supabase kullanıcı UUID'sini tek bir oyun sahibine bağlar. Uygulama bugün `doksana_game.guests` adını taşıyan opak oyuncu kaydını kullanır; hesap için oluşturulan sahibin rastgele özeti hiçbir tarayıcıya verilmez. Böylece mevcut süre/puan RPC'leri çoğaltılmaz. Hesap kimliği istemci gövdesinden alınmaz; yalnız backend'in sağlayıcıdan doğruladığı kullanıcı kabul edilir.

Giriş başlangıcında seçilmiş misafir turu, ispatlı misafir özetiyle atomik taşınır. Tur kimliği, soruların başlangıcı/son zamanı, gönderimler ve sonuçlar değişmez. Eski misafir özeti taşınmış tura erişemez. Hesabın aynı günlük yayında resmî turu varsa o tur korunur; yüksek puan seçimi veya toplama yoktur. Tekrar bağlama ikinci etki üretmez.

Hesap oluşturma aynı kullanıcıya ait DB kilidinde, bağlama ise oyuncu → tur → soru sırasındaki kilitlerde yürür. İki cihaz farklı misafir turlarıyla eşzamanlı girse bile hesaba tek tur bağlanır. Giriş gece yarısını aşarsa seçilmiş tur sunucu saatine göre kapatılır; yeni süre kazanılmaz. `claimed_from_guest_id` kaynak sahipliği izini korur.

Tablolar özel şemada ve RLS ile kapalıdır. Hesap bağlama RPC'si yalnız `service_role` rolünündür; tarayıcının doğrudan çağırması yasaktır. Bu ilk dilimin DB testleri gerçek PostgreSQL kullanır; test UUID'leri bir Google girişinin kanıtı değildir.

## Sunucuda oturum saklama

OAuth denemesi 10 dakika geçerlidir. State ve ayrı tarayıcı ispatının yalnız SHA-256 özetleri tutulur; PKCE verifier AES-256-GCM ile şifrelidir ve tek kullanımdan sonra silinir. Aynı IP'nin anahtarlı HMAC özetine 10 dakikada 20 giriş başlangıcı sınırı DB'de uygulanır; ham IP kaydedilmez.

Cihaz çerezi 256 bit rastgele opak değerdir. DB yalnız özetini ve şifreli Supabase tokenlarını saklar. AES kaydının ek doğrulama verisi oturum özeti olduğundan şifreli kayıtlar başka oturuma taşınamaz. Oturum en fazla 30 gün sürer; yenileme bu sınırı uzatmaz. Yenileme tokenını tek Worker kullanabilsin diye DB'de 15 saniyelik lease ve sürüm kontrolü vardır. Eski bir lease yeni sürümü yazamaz veya silemez. Süresi dolan kayıtlar sınırlı gruplarla temizlenir; düzenli zamanlama 11. aşamada bağlanacaktır.

Doğrulama: oturum saklama için 5 gerçek PostgreSQL testi, şifreleme/PKCE için 3 hızlı test; tam DB regresyonu 59, hızlı testler 24 geçti. Bu dilim gerçek Google/Supabase Auth girişini doğrulamış sayılmaz.

## API ve sağlayıcı sınırı

- `POST /api/auth/google`: aynı Origin'den yerel form; yalnız `/` veya `/hesap` dönüş yolu. Sabit `APP_ORIGIN` altında callback oluşturulur. Ayrı state, HttpOnly/Lax tarayıcı ispatı ve PKCE S256 kullanılır.
- `GET /api/auth/callback`: state/tarayıcı ispatı tek kullanımlı tüketilir. Kod Supabase `/token?grant_type=pkce` ile değiştirilir; kullanıcı UUID'si ayrıca Auth `/user` yanıtındaki Google kimliğinden doğrulanır. Token yanıtının `user` alanı veya kullanıcı metadata'sı kimlik kanıtı sayılmaz. Google servis tokenları alınmaz/saklanmaz; yalnız Supabase erişim/yenileme tokenları şifrelenir.
- `GET /api/hesap`: yalnız `signedIn`, `googleAvailable`, `provider` alanları; e-posta, UUID, sahip özeti veya token yoktur.
- `POST /api/auth/cikis`: cihazın DB oturumu iptal edilir, çerezler temizlenir; sağlayıcıya `scope=local` çıkışı bildirilir. Diğer cihazlar açık kalır.

Hesap çerezi `__Host-doksana_session`, giriş ispatı `__Host-doksana_oauth` adındadır; Secure/HttpOnly/Lax ve `/` yolu kullanılır. HTTP istisnası yalnız açık yerel bayrakla loopback isteğindedir. Misafir çerezi Strict kalır; dönüşte misafir çerezinin taşınmasına güvenilmez, giriş başlangıcındaki ispat DB'dedir. Hesap çerezi varsa geçersiz veya kesilmiş sağlayıcı bağlantısı yeni misafire düşürmez: 401 yeniden giriş veya 503 yeniden deneme gerekir.

Her hesaplı oyun isteğinde DB oturumu ve Auth `/user` kontrolü yapılır. Token süresi yaklaşınca yalnız lease alan Worker yeniler; diğerleri sınırlı bekler. Bu yaklaşım üç kişilik beta için açık iptal ve sahiplik sağlar; ek Auth gecikmesi vardır. Üretim p95 veya 100 oyuncu kapasitesi ölçülmüş sayılmaz. Yeni sürekli hizmet veya paket eklenmedi.

Supabase'in yeni `sb_secret_` anahtarı yalnız `apikey` başlığında kullanılır. Eski JWT biçimli `service_role` ve yerel PostgREST anahtarları Bearer başlığını da kullanır. Sağlayıcı/RPC yönlendirmeleri otomatik izlenmez; workerd `redirect: error` desteklemediğinden `manual` ile HTTP durumu denetlenir. Hata kaydı yalnız sabit aşama/hata türü/HTTP durumudur; kod, token, istek gövdesi veya kullanıcı kimliği yazılmaz. Üretimde logların 14 günlük saklama ayarı 11. aşamada doğrulanmalıdır.

6 Kasım 2026'da kullanıcı kendi Google izin ekranını tamamladı. Gerçek Supabase Auth ile Google dönüşü, hesap durumu, token yenilemesi ve bu cihazdan çıkış/yeniden giriş tarayıcıda doğrulandı. Yenilemede oturum sürümü arttı; 30 günlük mutlak sınır ve başlamış sorunun 30 saniyelik DB penceresi korundu. Oyun tabloları geçici yerel DB'deydi; hosted Supabase oyun migration'ları/üretim dağıtımı uygulanmadı. İki bağımsız cihazın senkronizasyonu gerçek PostgREST/PostgreSQL ve kontrollü HTTP Auth sağlayıcısıyla sınandı; iki fiziksel cihazda gerçek sağlayıcı denemesi yapılmış sayılmaz.

Tam DB/HTTP regresyonu 65, hızlı testler 29 geçti; lint/tür/build başarılı. Eksik yenileme sürümü/lease reddi, callback tekrarı/CSRF, dış dönüş yolu, hesap üstünlüğü, sağlayıcı kesintisi, eşzamanlı yenileme ve diğer cihazı etkilemeyen çıkış kapsanır. Google dışı kimliği kabul eden geçici mutasyon ilgili testi başarısız kıldı; özgün denetim geri yüklendi.
