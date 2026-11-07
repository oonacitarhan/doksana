# Google ve senkronizasyon — 7. aşama

6 Kasım 2026. Google girişinin sunucu oturumu ve hesap sahipliği uygulandı. Kullanıcı Supabase projesini ve Google istemcisini hazırladı; gerçek giriş yerel sentetik oyunla doğrulandı. Kurulum ve doğrulama sınırları aşağıdadır.

## Hesap ve misafir turu

`doksana_auth.accounts` doğrulanmış Supabase kullanıcı UUID'sini tek bir oyun sahibine bağlar. Uygulama bugün `doksana_game.guests` adını taşıyan opak oyuncu kaydını kullanır; hesap için oluşturulan sahibin rastgele özeti hiçbir tarayıcıya verilmez. Böylece mevcut süre/puan RPC'leri çoğaltılmaz. Hesap kimliği istemci gövdesinden alınmaz; yalnız backend'in sağlayıcıdan doğruladığı kullanıcı kabul edilir.

Giriş başlangıcında seçilmiş misafir turu, ispatlı misafir özetiyle atomik taşınır. Tur kimliği, soruların başlangıcı/son zamanı, gönderimler ve sonuçlar değişmez. Eski misafir özeti taşınmış tura erişemez. Hesabın aynı günlük yayında resmî turu varsa o tur korunur; yüksek puan seçimi veya toplama yoktur. Tekrar bağlama ikinci etki üretmez.

Hesap oluşturma aynı kullanıcıya ait DB kilidinde, bağlama ise oyuncu → tur → soru sırasındaki kilitlerde yürür. İki cihaz farklı misafir turlarıyla eşzamanlı girse bile hesaba tek tur bağlanır. Giriş gece yarısını aşarsa seçilmiş tur sunucu saatine göre kapatılır; yeni süre kazanılmaz. `claimed_from_guest_id` kaynak sahipliği izini korur.

Tablolar özel şemada ve RLS ile kapalıdır. Hesap bağlama RPC'si yalnız `service_role` rolünündür; tarayıcının doğrudan çağırması yasaktır. Bu ilk dilimin DB testleri gerçek PostgreSQL kullanır; test UUID'leri bir Google girişinin kanıtı değildir.

## Sunucuda oturum saklama

OAuth denemesi 10 dakika geçerlidir. State ve ayrı tarayıcı ispatının yalnız SHA-256 özetleri tutulur; PKCE verifier AES-256-GCM ile şifrelidir ve tek kullanımdan sonra silinir. Aynı ağın bağımsız rate anahtarına bağlı günlük HMAC özetine 10 dakikada 150 giriş başlangıcı sınırı DB'de uygulanır; giriş + geri dönüş için ayrıca 300/15 dakika ağ kotası vardır. Eski 20 başlangıç sınırı, 100 oyuncunun ortak ağ testinde gereksiz ret ürettiği için 11. aşamada güncellendi. Ham IP kaydedilmez; ayrıntılar [işletim rehberindedir](ISLETIM_VE_GUVENLIK.md).

Cihaz çerezi 256 bit rastgele opak değerdir. DB yalnız özetini ve şifreli Supabase tokenlarını saklar. AES kaydının ek doğrulama verisi oturum özeti olduğundan şifreli kayıtlar başka oturuma taşınamaz. Oturum en fazla 30 gün sürer; yenileme bu sınırı uzatmaz. Yenileme tokenını tek Worker kullanabilsin diye DB'de 15 saniyelik lease ve sürüm kontrolü vardır. Eski bir lease yeni sürümü yazamaz veya silemez. Süresi dolan kayıtlar sınırlı gruplarla temizlenir; düzenli zamanlama 11. aşamada bağlanacaktır.

Doğrulama: oturum saklama için 5 gerçek PostgreSQL testi, şifreleme/PKCE için 3 hızlı test; tam DB regresyonu 59, hızlı testler 24 geçti. Bu dilim gerçek Google/Supabase Auth girişini doğrulamış sayılmaz.

## API ve sağlayıcı sınırı

- `POST /api/auth/google`: aynı Origin'den yerel form; yalnız `/` veya `/hesap` dönüş yolu. Sabit `APP_ORIGIN` altında callback oluşturulur. Ayrı state, HttpOnly/Lax tarayıcı ispatı ve PKCE S256 kullanılır.
- `GET /api/auth/callback`: state/tarayıcı ispatı tek kullanımlı tüketilir. Kod Supabase `/token?grant_type=pkce` ile değiştirilir; kullanıcı UUID'si ayrıca Auth `/user` yanıtındaki Google kimliğinden doğrulanır. Token yanıtının `user` alanı veya kullanıcı metadata'sı kimlik kanıtı sayılmaz. Google servis tokenları kullanılmaz/saklanmaz; yalnız Supabase erişim/yenileme tokenları şifrelenir.
- `GET /api/hesap`: yalnız `signedIn`, `googleAvailable`, `provider` alanları; e-posta, UUID, sahip özeti veya token yoktur.
- `POST /api/auth/cikis`: cihazın DB oturumu iptal edilir, çerezler temizlenir; sağlayıcıya `scope=local` çıkışı bildirilir. Diğer cihazlar açık kalır.

Hesap çerezi `__Host-doksana_session`, giriş ispatı `__Host-doksana_oauth` adındadır; Secure/HttpOnly/Lax ve `/` yolu kullanılır. HTTP istisnası yalnız açık yerel bayrakla loopback isteğindedir. Misafir çerezi Strict kalır; dönüşte misafir çerezinin taşınmasına güvenilmez, giriş başlangıcındaki ispat DB'dedir. Hesap çerezi varsa geçersiz veya kesilmiş sağlayıcı bağlantısı yeni misafire düşürmez: 401 yeniden giriş veya 503 yeniden deneme gerekir.

Misafir çerezi `__Host-doksana_guest`, Secure/HttpOnly/Strict ve `/` yoluyla 30 gün kalıcıdır. Günlük tur açılırken mevcut kimlik değiştirilmeden çerezin süresi yenilenir; eski oturum çerezleri de bu yolla kalıcı hale gelir. Yenileme ve tarayıcıyı kapatıp açma aynı kimlikle aynı günlük turu döndürür: tamamlanmış sonuç korunur, başlamış soruya ek süre verilmez. Gün sınırı sunucuda İstanbul saatidir. Çerez silme/gizli sekme bu korumayı aşabilir; misafir verilerinin son etkinlikten 30 gün sonra silinmesi değişmez.

Her hesaplı oyun isteğinde DB oturumu ve Auth `/user` kontrolü yapılır. Token süresi yaklaşınca yalnız lease alan Worker yeniler; diğerleri sınırlı bekler. Bu yaklaşım üç kişilik beta için açık iptal ve sahiplik sağlar; ek Auth gecikmesi vardır. Üretim p95 veya 100 oyuncu kapasitesi ölçülmüş sayılmaz. Yeni sürekli hizmet veya paket eklenmedi.

Supabase'in yeni `sb_secret_` anahtarı yalnız `apikey` başlığında kullanılır. Eski JWT biçimli `service_role` ve yerel PostgREST anahtarları Bearer başlığını da kullanır. Sağlayıcı/RPC yönlendirmeleri otomatik izlenmez; workerd `redirect: error` desteklemediğinden `manual` ile HTTP durumu denetlenir. Hata kaydı yalnız sabit aşama/hata türü/HTTP durumudur; kod, token, istek gövdesi veya kullanıcı kimliği yazılmaz. Üretimde logların 14 günlük saklama ayarı 11. aşamada doğrulanmalıdır.

6 Kasım 2026'da kullanıcı kendi Google izin ekranını tamamladı. Gerçek Supabase Auth ile Google dönüşü, hesap durumu, token yenilemesi ve bu cihazdan çıkış/yeniden giriş tarayıcıda doğrulandı. Yenilemede oturum sürümü arttı; 30 günlük mutlak sınır ve başlamış sorunun 30 saniyelik DB penceresi korundu. Oyun tabloları geçici yerel DB'deydi; hosted Supabase oyun migration'ları/üretim dağıtımı uygulanmadı. İki bağımsız cihazın senkronizasyonu gerçek PostgREST/PostgreSQL ve kontrollü HTTP Auth sağlayıcısıyla sınandı; iki fiziksel cihazda gerçek sağlayıcı denemesi yapılmış sayılmaz.

Tam DB/HTTP regresyonu 65, hızlı testler 29 geçti; lint/tür/build başarılı. Eksik yenileme sürümü/lease reddi, callback tekrarı/CSRF, dış dönüş yolu, hesap üstünlüğü, sağlayıcı kesintisi, eşzamanlı yenileme ve diğer cihazı etkilemeyen çıkış kapsanır. Google dışı kimliği kabul eden geçici mutasyon ilgili testi başarısız kıldı; özgün denetim geri yüklendi.

## Yerel sağlayıcı kurulumu

1. Supabase Free projesinde Avrupa bölgesini seç; Auth URL Configuration içinde Site URL `http://127.0.0.1:5173`, ek Redirect URL `http://127.0.0.1:5173/api/auth/callback` olsun. Uygulama dönüş URL'sindeki rastgele state'i elle sabitleme veya dış dönüş yollarına izin verme.
2. Google Auth Platform'da External/Testing uygulaması ve izinli üç test hesabını hazırla. Web application istemcisine JavaScript origin olarak `http://127.0.0.1:5173`, redirect olarak **Supabase Google panelinin verdiği** `https://PROJE.supabase.co/auth/v1/callback` adresini ekle. Bu adres uygulamanın callback adresinden farklıdır.
3. Google Client ID/Client Secret yalnız Supabase Google provider ayarında kalır. Worker bunları istemez. Google dışı giriş yollarını ürün akışına ekleme; beta sağlayıcı ayarlarını dağıtımda tekrar kontrol et.
4. `.dev.vars.example` dosyasını Git dışındaki `.dev.vars` olarak kopyala. Project Settings → API Keys içindeki publishable ve secret değerlerini ilgili satırlara koy. `SESSION_ENCRYPTION_KEY` için 32 rastgele baytın base64url karşılığını kullan; örneğin `node -e "console.log(require('node:crypto').randomBytes(32).toString('base64url'))"` çıktısını yalnız yerel dosyaya yapıştır. Hiçbir anahtarı sohbete, PR'a veya Git'e ekleme.
5. `npm run dev:game` gerçek Auth ayarlarından yalnız `SUPABASE_URL`, `AUTH_PUBLISHABLE_KEY`, `SESSION_ENCRYPTION_KEY`, `APP_ORIGIN` alanlarını okur. Oyun DB bağlantısı/anahtarı kendi geçici ortamından gelir; hosted DB'ye migration veya sentetik yayın yüklemez. Sunucuyu yeniden başlatınca bu yerel oyun ve cihaz oturumları silinir; Supabase Auth hesabı kalır.
6. Google girişini kullanıcı kendi hesabı/izin ekranında tamamlar. Giriş sonrası yerel uygulama hesabın bağlı olduğunu göstermeli. Oyun için hosted Supabase kullanımı migration'ların sırayla uygulanmasını gerektirir; üretim geçişi ayrı dağıtım işidir.

Gerçek ortamda HTTPS uygulama origin'i, uygulamanın HTTPS callback'i ve güvenli Worker ayarları kullanılmalıdır. `LOCAL_PROTOTYPE` kaldırılır. Kamu sıralaması için takma ad [9. aşamada tamamlandı](SIRALAMA_VE_PAYLASIM.md). Hesapla arşiv erişimi ve ayrı antrenmanlar [8. aşamada tamamlandı](ARSIV.md).

Resmî kaynaklar: [Supabase Google girişi](https://supabase.com/docs/guides/auth/social-sign-in/auth-google), [PKCE](https://supabase.com/docs/guides/auth/sessions/pkce-flow), [dönüş URL'leri](https://supabase.com/docs/guides/auth/redirect-urls), [yeni API anahtarları](https://supabase.com/docs/guides/getting-started/api-keys), [Auth REST sözleşmesi](https://github.com/supabase/auth/blob/master/openapi.yaml). Mimari gerekçe [ADR 0003](decisions/0003-google-ve-sunucu-oturumlari.md) içindedir.

`https://doksana.app` hosted dönüş adresi ve `.dev.vars.production` ayrımı [dağıtım rehberindedir](DAGITIM.md). Mevcut yerel adresler korunur.

Canlı tarayıcı kabulünde `no-referrer` belge politikası normal form POST isteğinin Origin değerini `null` yaparak Google girişini 403 ile engelledi. Statik belge politikası `same-origin` olarak düzeltildi: aynı kökene form gönderimi gerçek Origin taşır; dış sitelere Referer gönderilmez. API’nin kesin Origin/CSRF denetimi ve API yanıtlarındaki `no-referrer` korunur. Bu etki, Origin başlığı elle yazılan HTTP testinde görünmediğinden gerçek tarayıcı giriş/çıkış kabulünde ayrıca sınanır. [Tarayıcı davranışı](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/Referrer-Policy#effect_on_the_origin_header).
