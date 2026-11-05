# Arşiv ve antrenman — 8. aşama

6 Kasım 2026. Hesapla erişilen geçmiş yayınlar ve ayrı antrenman turları uygulanıyor.

Arşiv yalnız İstanbul'da günü bitmiş, yayımlanmış beşlileri açar. Bugün ve gelecek yayınlar liste/oyun isteğinde kapalıdır. Tarihsel beş soru, cevap kademeleri ve sağ/sol yön aynı sürümden gelir. Misafir günlük oyunu açık kalır; arşiv için Google hesabı gerekir.

Her yeni açma isteği ayrı `practice` turudur. Aynı istek UUID'sinin tekrarı tek tur döndürür; yenileme/cihaz değişimi mevcut tur kimliğiyle sürer. Oyuncu her soruyu başlatır, DB soru başına 30 saniyeyi denetler. K24'ün gece yarısı kapanışı resmî tura aittir; geçmiş gün antrenmanının `closes_at` alanı boştur, sorunun kendi son zamanı geçerlidir. Resmî oyun için son zaman denetimi değişmez.

`practice_results` yalnız antrenman sonuçlarını, `official_results` yalnız resmî sonuçları tutar. Ortak cevap/süre motoru kullanılır; kayıt türü DB tetikleyicisiyle korunur. `archive_summaries` son ve en iyi tamamlanmış antrenmanın puan/zaman özetini ayrı saklar; eski tura bakmak son denemeyi değiştirmez. Bu özetler hesap ömrünce, normalize gönderimler 30 gün saklanır. Düzenli temizleme ve hesap silme işletim aşamasında bağlanmalıdır.

Liste tarih imleciyle en fazla 20 gün döndürür. Her gün yalnız hesabın kendi resmî sonucu, son/en iyi antrenmanı ve son yarım antrenman kimliği görünür. Önceki yarım turlar yeni bir deneme açılınca silinmez; kendi URL'leriyle sahiplik denetiminden geçer. Liste için oyuncu kilidi, ardından tur/soru kilitleri kullanılır; açma ve misafir bağlama sırasıyla uyumludur.

Özel tablo/görünüm ve yardımcı fonksiyonlar istemci rollerine kapalıdır. Arşiv RPC'lerini yalnız backend çağırabilir; hesabın opak oyuncu özeti sunucuda çözülür. Tarih, istek kimliği, puan ve sahiplik istemcinin beyanıyla değiştirilmez.

## API ve ilk doğrulama

`GET /api/arsiv?before=YYYY-MM-DD` hesapla sayfalı geçmiş günleri; `POST /api/arsiv/:day/turlar` yalnız `requestId` alanıyla yeni antrenmanı açar. Mevcut konumlu tur/başlat/cevap/bitir yolları iki modda aynı motoru kullanır. Yanıt sözleşmesinde resmî turun `closes_at` alanı zorunlu, antrenmanınki `null` olmalıdır; iki modda da soru 30 saniyeyi aşamaz. Tarih takvimle doğrulanır, fazla alanlar reddedilir, yanıt alanları açık listeyle seçilir.

74 gerçek PostgreSQL/PostgREST/HTTP testi ve 32 hızlı test geçti; lint/tür/build başarılı. Bunlar misafir/başka hesap reddini, bugün/gelecek gün kapısını, sayfalama, açma isteğinin tekrarı, iki cihazda aynı son zaman, resmî sonuç ayrımı ve ayrıntılı tur silinse de son/en iyi özetin korunmasını kapsar. Yeni migration çalışan PostgREST'e şema yenileme bildirimi gönderir. Gerçek sağlayıcı/arayüz denemesi bu kayıtla ayrıca tamamlanır.
