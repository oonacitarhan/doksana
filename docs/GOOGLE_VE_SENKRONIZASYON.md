# Google ve senkronizasyon — 7. aşama

6 Kasım 2026. Google girişinin sunucu oturumu ve hesap sahipliği küçük dilimlerle uygulanıyor. Sağlayıcı kurulumu kullanıcı tarafından hazırlanıyor; gerçek Google doğrulaması yapılmış sayılmaz.

## Hesap ve misafir turu

`doksana_auth.accounts` doğrulanmış Supabase kullanıcı UUID'sini tek bir oyun sahibine bağlar. Uygulama bugün `doksana_game.guests` adını taşıyan opak oyuncu kaydını kullanır; hesap için oluşturulan sahibin rastgele özeti hiçbir tarayıcıya verilmez. Böylece mevcut süre/puan RPC'leri çoğaltılmaz. Hesap kimliği istemci gövdesinden alınmaz; yalnız backend'in sağlayıcıdan doğruladığı kullanıcı kabul edilir.

Giriş başlangıcında seçilmiş misafir turu, ispatlı misafir özetiyle atomik taşınır. Tur kimliği, soruların başlangıcı/son zamanı, gönderimler ve sonuçlar değişmez. Eski misafir özeti taşınmış tura erişemez. Hesabın aynı günlük yayında resmî turu varsa o tur korunur; yüksek puan seçimi veya toplama yoktur. Tekrar bağlama ikinci etki üretmez.

Hesap oluşturma aynı kullanıcıya ait DB kilidinde, bağlama ise oyuncu → tur → soru sırasındaki kilitlerde yürür. İki cihaz farklı misafir turlarıyla eşzamanlı girse bile hesaba tek tur bağlanır. Giriş gece yarısını aşarsa seçilmiş tur sunucu saatine göre kapatılır; yeni süre kazanılmaz. `claimed_from_guest_id` kaynak sahipliği izini korur.

Tablolar özel şemada ve RLS ile kapalıdır. Hesap bağlama RPC'si yalnız `service_role` rolünündür; tarayıcının doğrudan çağırması yasaktır. Bu ilk dilimin DB testleri gerçek PostgreSQL kullanır; test UUID'leri bir Google girişinin kanıtı değildir.
