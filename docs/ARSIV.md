# Arşiv ve antrenman — 8. aşama

6 Kasım 2026. Hesapla erişilen geçmiş yayınlar ve ayrı antrenman turları tamamlandı.

Arşiv yalnız İstanbul'da günü bitmiş, yayımlanmış beşlileri açar. Bugün ve gelecek yayınlar liste/oyun isteğinde kapalıdır. Tarihsel beş soru, cevap kademeleri ve sağ/sol yön aynı sürümden gelir. Misafir günlük oyunu açık kalır; arşiv için Google hesabı gerekir.

Her yeni açma isteği ayrı `practice` turudur. Aynı istek UUID'sinin tekrarı tek tur döndürür; yenileme/cihaz değişimi mevcut tur kimliğiyle sürer. Oyuncu her soruyu başlatır, DB soru başına 30 saniyeyi denetler. K24'ün gece yarısı kapanışı resmî tura aittir; geçmiş gün antrenmanının `closes_at` alanı boştur, sorunun kendi son zamanı geçerlidir. Resmî oyun için son zaman denetimi değişmez.

`practice_results` yalnız antrenman sonuçlarını, `official_results` yalnız resmî sonuçları tutar. Ortak cevap/süre motoru kullanılır; kayıt türü DB tetikleyicisiyle korunur. `archive_summaries` son ve en iyi tamamlanmış antrenmanın puan/zaman özetini ayrı saklar; eski tura bakmak son denemeyi değiştirmez. Bu özetler hesap ömrünce, normalize gönderimler 30 gün saklanır. Düzenli temizleme ve hesap silme işletim aşamasında bağlanmalıdır.

Liste tarih imleciyle en fazla 20 gün döndürür. Her gün yalnız hesabın kendi resmî sonucu, son/en iyi antrenmanı ve son yarım antrenman kimliği görünür. Önceki yarım turlar yeni bir deneme açılınca silinmez; kendi URL'leriyle sahiplik denetiminden geçer. Liste için oyuncu kilidi, ardından tur/soru kilitleri kullanılır; açma ve misafir bağlama sırasıyla uyumludur.

Özel tablo/görünüm ve yardımcı fonksiyonlar istemci rollerine kapalıdır. Arşiv RPC'lerini yalnız backend çağırabilir; hesabın opak oyuncu özeti sunucuda çözülür. Tarih, istek kimliği, puan ve sahiplik istemcinin beyanıyla değiştirilmez.

## API ve ilk doğrulama

`GET /api/arsiv?before=YYYY-MM-DD` hesapla sayfalı geçmiş günleri; `POST /api/arsiv/:day/turlar` yalnız `requestId` alanıyla yeni antrenmanı açar. Mevcut konumlu tur/başlat/cevap/bitir yolları iki modda aynı motoru kullanır. Yanıt sözleşmesinde resmî turun `closes_at` alanı zorunlu, antrenmanınki `null` olmalıdır; iki modda da soru 30 saniyeyi aşamaz. Tarih takvimle doğrulanır, fazla alanlar reddedilir, yanıt alanları açık listeyle seçilir.

DB/HTTP ve hızlı testler misafir/başka hesap reddini, bugün/gelecek gün kapısını, sayfalama, açma isteğinin tekrarı, iki cihazda aynı son zaman, resmî sonuç ayrımı ve ayrıntılı tur silinse de son/en iyi özetin korunmasını kapsar. Yeni migration çalışan PostgREST'e şema yenileme bildirimi gönderir. Gerçek sağlayıcı/arayüz denemesi aşağıda kayıtlıdır.

## Arayüz ve uçtan uca doğrulama

`/arsiv` geçmiş günleri; `/arsiv/tur/:id` ortak penaltı sahnesiyle antrenmanı gösterir. Günlük maç/arşiv/hesap menüsü vardır. Hesap yoksa giriş bağlantısı, boş arşivde açıklama ve bağlantı hatasında yeniden yükleme gösterilir. Yeni tur açma yanıtı alınamazsa aynı UUID ile tekrar denenir. Son ve en iyi tamamlanmış antrenman ayrı kalır; yarım deneme bunları değiştirmez. Ortak arayüz istemcisi ağ/bozuk JSON hatalarını Türkçe ve ayrıntısız 503 olarak gösterir; giriş gereken 401 yanıtını korur.

6 Kasım 2026'da gerçek Google oturumuyla iki sentetik antrenman tarayıcıda tamamlandı: 500 ardından 420 puan. Listede son 420/en iyi 500 kaldı; günlük maçın 0 puanı ve bekleyen ikinci sorusu değişmedi. Yenileme sonrası aynı tur devam etti; yarım tura listeden dönüşte süre uzamadı, süre dolunca soru 0 ile kapandı ve sonraki soru oyuncuyu bekledi. Arşiv kartı 360 pikselde yatay taşma üretmedi; konsolda hata görülmedi. İki bağımsız cihaz senaryosu kontrollü HTTP Auth sağlayıcısıyla gerçek DB üzerinde test edildi; iki fiziksel cihaz denemesi beta öncesinde yapılmalıdır.

Son doğrulama: 75 DB/HTTP/migration testi ve 34 hızlı test; lint, tür ve build. Bugünü arşive açan `>=` → `>` mutasyonu ilgili testi başarısız kıldı; özgün sınır geri yüklendi ve arşivin 7 testi geçti. Ayrıntılı deneme kayıtları silindiğinde en iyi/son özetin korunduğu ayrıca sınandı. Araştırmadaki 35 soru ve boş nadirlik alanları değiştirilmedi.

Yerel DB'de yalnız bu chate ait test ortamı güncellendi. Üretim migration'ı, iki fiziksel cihaz, veri sıkıştırma ve zamanlanmış temizlik bu çalışmayla tamamlanmış sayılmaz. Mimari gerekçe [ADR 0004](decisions/0004-arsiv-ve-antrenman-sonuclari.md) içindedir.
