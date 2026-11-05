# Google ve senkronizasyon — 7. aşama

6 Kasım 2026. Google girişinin sunucu oturumu ve hesap sahipliği küçük dilimlerle uygulanıyor. Sağlayıcı kurulumu kullanıcı tarafından hazırlanıyor; gerçek Google doğrulaması yapılmış sayılmaz.

## Hesap ve misafir turu

`doksana_auth.accounts` doğrulanmış Supabase kullanıcı UUID'sini tek bir oyun sahibine bağlar. Uygulama bugün `doksana_game.guests` adını taşıyan opak oyuncu kaydını kullanır; hesap için oluşturulan sahibin rastgele özeti hiçbir tarayıcıya verilmez. Böylece mevcut süre/puan RPC'leri çoğaltılmaz. Hesap kimliği istemci gövdesinden alınmaz; yalnız backend'in sağlayıcıdan doğruladığı kullanıcı kabul edilir.

Giriş başlangıcında seçilmiş misafir turu, ispatlı misafir özetiyle atomik taşınır. Tur kimliği, soruların başlangıcı/son zamanı, gönderimler ve sonuçlar değişmez. Eski misafir özeti taşınmış tura erişemez. Hesabın aynı günlük yayında resmî turu varsa o tur korunur; yüksek puan seçimi veya toplama yoktur. Tekrar bağlama ikinci etki üretmez.

Hesap oluşturma aynı kullanıcıya ait DB kilidinde, bağlama ise oyuncu → tur → soru sırasındaki kilitlerde yürür. İki cihaz farklı misafir turlarıyla eşzamanlı girse bile hesaba tek tur bağlanır. Giriş gece yarısını aşarsa seçilmiş tur sunucu saatine göre kapatılır; yeni süre kazanılmaz. `claimed_from_guest_id` kaynak sahipliği izini korur.

Tablolar özel şemada ve RLS ile kapalıdır. Hesap bağlama RPC'si yalnız `service_role` rolünündür; tarayıcının doğrudan çağırması yasaktır. Bu ilk dilimin DB testleri gerçek PostgreSQL kullanır; test UUID'leri bir Google girişinin kanıtı değildir.

## Sunucuda oturum saklama

OAuth denemesi 10 dakika geçerlidir. State ve ayrı tarayıcı ispatının yalnız SHA-256 özetleri tutulur; PKCE verifier AES-256-GCM ile şifrelidir ve tek kullanımdan sonra silinir. Aynı IP'nin anahtarlı HMAC özetine 10 dakikada 20 giriş başlangıcı sınırı DB'de uygulanır; ham IP kaydedilmez.

Cihaz çerezi 256 bit rastgele opak değerdir. DB yalnız özetini ve şifreli Supabase tokenlarını saklar. AES kaydının ek doğrulama verisi oturum özeti olduğundan şifreli kayıtlar başka oturuma taşınamaz. Oturum en fazla 30 gün sürer; yenileme bu sınırı uzatmaz. Yenileme tokenını tek Worker kullanabilsin diye DB'de 15 saniyelik lease ve sürüm kontrolü vardır. Eski bir lease yeni sürümü yazamaz veya silemez. Süresi dolan kayıtlar sınırlı gruplarla temizlenir; düzenli zamanlama 11. aşamada bağlanacaktır.

Doğrulama: oturum saklama için 5 gerçek PostgreSQL testi, şifreleme/PKCE için 3 hızlı test; tam DB regresyonu 59, hızlı testler 24 geçti. Bu dilim gerçek Google/Supabase Auth girişini doğrulamış sayılmaz.
