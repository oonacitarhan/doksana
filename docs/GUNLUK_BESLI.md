# Günlük beşli — 5. aşama

6 Kasım 2026. Günlük yayın ve tur akışı küçük dilimlerle uygulanıyor. Yerel örnekler sentetiktir; 35 soruluk araştırma havuzuna puan atanmaz. Sağlayıcı kurulumu veya genel yayın yapılmaz.

## Günlük yayın

`daily_publications` İstanbul takvim gününe göre tekildir. Açılış ve kapanış `Europe/Istanbul` ile türetilir; DB oturumunun saat dilimine dayanmaz. Yayın sürümü ve puanlama sürümü kayıtta sabittir. `daily_questions` 1–5 konumlarında beş farklı, yayımlanmış soru sürümüne bağlanır. Eksik beşli veya taslak soru ile yayın engellenir.

Yayınlanmış günün tarihi, sürümü, soru sırası ve içeriği normal düzenlemeyle değiştirilemez. Alt kayıt düzenlemesi ile yayın aynı üst satır kilidini kullanır; yayımla yarışan düzenleme yayın tamamlandığında reddedilir. K26 kapsamındaki gerekçeli toplu düzeltme ve sonuç revizyonu yönetim işinin parçasıdır; bu kilit sessizce aşılmaz.

Tablolar özel `doksana_game` şemasındadır ve RLS açıktır. Anonim, hesap veya backend API rolü tablolara doğrudan erişemez. Oyun yalnız izin verilmiş RPC yanıtlarını alır; gelecekteki soru metinleri veya cevap kümesi yayımlanmaz.

Yayın/test kayıtları yalnız geçici PostgreSQL ortamında oluşturulur. Bu aşamanın geri alınması kalıcı kullanıcı verisi silmeyi gerektirmez. İleride gerçek kayıt varsa tablo silmek geri alma yöntemi değildir.

## Resmî tur ve toplam

`rounds` bir misafir ve günlük yayın için kısmi benzersiz indeksle en fazla bir `official` tur tutar. Her turun 1–5 konumlarında sabit soru sürümleri vardır. Tek aktif soru indeksi ve tur/soru kilitleri aynı anda iki ayrı soru başlatılmasını engeller. Önceki soru kapanmadan sonraki başlatılamaz. Yeni sorunun metni ve 30 saniyesi yalnız başlatma isteğinde açılır; otomatik yeni süre verilmez.

Bütün kritik RPC'ler önce turu, sonra soruları kilitler ve `clock_timestamp()` alır. Son zamana eşit veya sonraki cevap kabul edilmez. Gün kapanışı aktif ve hiç başlanmamış soruları 0 yapar; önceki golleri korur. Kapalı durum ilk sonraki RPC'de kayda geçirilir; 00.00'da bütün oyuncular için ayrı bir zamanlanmış yazma yapılmış olduğu iddia edilmez. Yeni günün turu açılırken sahibinin önceki yarım turları da kesinleştirilir. Yeni gün kendi yayınına ve ayrı turuna bağlanır.

`official_results` beş nihai soru puanının toplamını tek kayıt olarak tutar; puan ekleme sayacı değildir. Toplam 0–500 ve 20'nin katıdır. Tekrarlanan tamamlama veya eşzamanlı beşinci cevap, ikinci özet yaratmaz. Normal işlemler nihai soru/özet kayıtlarını değiştiremez. Gelecekteki arşiv ve sıralama işleri bu kayıtları kullanacaktır.

İstek UUID'si tur içinde tekildir. Soru konumu ve normalize cevap aynıysa tekrar önceki gönderim sonucuyla birlikte **güncel turun** görünümünü döndürür. Aynı UUID başka soru/cevap için 409'dur. Eski sekmenin soruya verdiği cevap sonraki soruya taşınmaz. Cevap değerlendirmesi mevcut Türkçe/ASCII DB normalleştiricisini kullanır.

Misafir sahipliği HttpOnly çerez özetiyle sürer. 7. aşamada Google hesabı ve atomik misafir bağlama eklendi; hesaplı istekte backend ortak oyuncu kaydını çözer, aynı tur/son zaman korunur. Hesapta aynı günün turu varsa o kayıt üstün gelir. [Google ve senkronizasyon rehberi](GOOGLE_VE_SENKRONIZASYON.md) hesap çerezi ve sağlayıcı doğrulamasını açıklar. Çerezi silerek yeni misafir oluşturmanın önlendiği iddia edilmez. Ham token yalnız HttpOnly çerezde, DB'de SHA-256 özeti vardır. Normalize gönderimlerin 30 günlük silme işlevi korunur; zamanlanması 11. aşamada genel yayından önce bağlanmalıdır.

## HTTP sözleşmesi

| Yol | Davranış |
| --- | --- |
| `GET /api/gun/bugun` | Yalnız bugünün yayın kimliği, İstanbul tarihi, sürümleri, açılış/kapanış ve beş soru bilgisi; yayın yoksa `available: false` |
| `POST /api/turlar` | Gün ve oyuncuyu sunucuda çözerek tek resmî turu açar veya sürdürür; gövdeden gün/yayın seçilmez |
| `GET /api/turlar/:id` | Sahibinin beş soru durumu ve toplamı |
| `POST /api/turlar/:id/sorular/:position/baslat` | 1–5 konumu; önceki soru kapanmışsa en fazla 30 saniyelik sabit pencere |
| `POST /api/turlar/:id/cevaplar` | Yalnız `position`, `answer`, UUID `requestId`; süre/puan/oyuncu istemciden alınmaz |
| `POST /api/turlar/:id/sorular/:position/bitir` | Soru süresi veya İstanbul günü gerçekten dolmuşsa 0; erken istek 409 |
| `GET /api/turlar/:id/sonuc` | Sahiplik denetimli aynı görünüm; bitmemiş turda gelecek soru/cevap metinleri kapalı |

Tur görünümü beş elemanlı `questions`, `total_points`, `status`, `completed_at`, yayın sürümleri ve artan tur `revision` değerini taşır. Her soruda konum, durum, başlangıç/son zaman ve puan bulunur; metin yalnız başladıktan sonra, kanonik cevap/kademe/yön yalnız gol sonucunda döner. Hono bu alanları seçerek gönderir, beşli sırası ve puan toplamını doğrular. İstemci eski revizyonla yeni durumu geri çeviremez; önceki güne ait geç yanıt da yeni günü değiştiremez.

Bütün oyun yanıtları `no-store` kullanır. Origin, 2 KiB gövde ve 120 karakter sınırı korunur. RPC'ler PUBLIC/anon/authenticated rollerine kapalı, yalnız backend `service_role` rolüne açıktır. Ayrıcalıklı anahtar ve cevap kümesi tarayıcı paketine girmez. Ham istek gövdeleri loglanmaz.

## Yerel deneme ve geçiş

`npm run dev:game` önceki aşamadaki yalıtılmış PostgreSQL/PostgREST + Vite ortamını kullanır; artık beş sentetik soru ve dün/bugün/yarın yayınlarını yükler. Yayınlar `is_demo=true` taşır; yerel sonuçlar kamu sıralamasına yazılmaz. Yeni soru ve yayın atamaları yalnız `tests/fixtures/` altındadır; migration'lar üretim içeriği yayımlamaz. `npm run dev` DB ayarı olmadan oyunun hazır olmadığını gösterir.

Tek soruluk HTTP sözleşmesi günlük beşliyle değiştirilmiştir; `/api/prototip` ve konumsuz başlat/bitir yolları kaldırıldı. `202611060006` mevcut tek soruluk tur ve gönderimleri `prototype` olarak korur; bunları resmî günlük tura dönüştürmez veya birleştirmez. Yeni RPC'ler bu eski turları açmaz. Kalıcı dağıtım henüz yapılmadığı için dağıtılmış istemci geçişi yoktur. [ADR 0002](decisions/0002-gunluk-yayin-ve-resmi-tur.md) gerekçeyi kaydeder.

`Ctrl+C` yalnız bu oturumun test kaynaklarını temizler. Yeniden başlatma yeni sentetik DB'dir; çalışan ortamda yenileme ve sekme değişimi aynı turu korur. Supabase yönetilen ağ geçidi, Google Auth ve gerçek üretim gecikmesi bu yerel doğrulamayla kanıtlanmış sayılmaz.

## Doğrulama

48 gerçek PostgreSQL/HTTP/migration testi ve 13 hızlı test; lint, TypeScript ve istemci/Worker derlemesi geçti. Yayın–düzenleme yarışının iki sırası, aynı misafirle eşzamanlı açma/başlatma, beşinci cevabın iki bağlantıda gönderilmesi, 500 puanlık tek özet, son zaman eşitliği, kilit beklerken süre dolması, UTC 21.00 gün geçişi, yeni gün açılışı, rol/sahiplik, yanıt kaybı ve 30 günlük gönderim silme sınandı. Eski şemada yazılmış 80 puanlık prototip golü migration sonrasında korundu ve günlük sonuca karışmadı.

Son zaman karşılaştırması geçici olarak `>=` yerine `>` yapıldığında sınır testi başarısız oldu; özgün migration geri yüklendi. Gerçek tarayıcıda beş gol → 500 puan, yenileme, iki sekmede aynı tur/süre, eski sekme cevabının yeni soruya taşınmaması ve 360 px görünümde süre sonunda 0 → sonraki sorunun beklemesi kontrol edildi. İstemci çıktısında cevap anahtarı veya ayrıcalıklı DB bilgisi bulunmadı. Bu doğrulama üretim yükü, gerçek oyuncu gecikmesi veya sağlayıcı/Auth doğrulaması değildir.

## 8. aşama ile ortak tur sözleşmesi

Günlük tur yolları artık hesapla açılmış `practice` turlarına da hizmet eder. Resmî tur `closes_at` değerini korur; antrenmanda bu alan `null`, sorunun son zamanı yine en fazla 30 saniyedir. Başlat/cevap/bitir normalleştirme ve zaman kuralları tek motordadır. Ayrı sonuç tabloları ve geçmiş gün kapısı [arşiv rehberinde](ARSIV.md) açıklanır.
