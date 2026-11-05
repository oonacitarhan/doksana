# Arşiv ve antrenman — 8. aşama

6 Kasım 2026. Hesapla erişilen geçmiş yayınlar ve ayrı antrenman turları uygulanıyor.

Arşiv yalnız İstanbul'da günü bitmiş, yayımlanmış beşlileri açar. Bugün ve gelecek yayınlar liste/oyun isteğinde kapalıdır. Tarihsel beş soru, cevap kademeleri ve sağ/sol yön aynı sürümden gelir. Misafir günlük oyunu açık kalır; arşiv için Google hesabı gerekir.

Her yeni açma isteği ayrı `practice` turudur. Aynı istek UUID'sinin tekrarı tek tur döndürür; yenileme/cihaz değişimi mevcut tur kimliğiyle sürer. Oyuncu her soruyu başlatır, DB soru başına 30 saniyeyi denetler. K24'ün gece yarısı kapanışı resmî tura aittir; geçmiş gün antrenmanının `closes_at` alanı boştur, sorunun kendi son zamanı geçerlidir. Resmî oyun için son zaman denetimi değişmez.

`practice_results` yalnız antrenman sonuçlarını, `official_results` yalnız resmî sonuçları tutar. Ortak cevap/süre motoru kullanılır; kayıt türü DB tetikleyicisiyle korunur. `archive_summaries` son ve en iyi tamamlanmış antrenmanın puan/zaman özetini ayrı saklar; eski tura bakmak son denemeyi değiştirmez. Bu özetler hesap ömrünce, normalize gönderimler 30 gün saklanır. Düzenli temizleme ve hesap silme işletim aşamasında bağlanmalıdır.

Liste tarih imleciyle en fazla 20 gün döndürür. Her gün yalnız hesabın kendi resmî sonucu, son/en iyi antrenmanı ve son yarım antrenman kimliği görünür. Önceki yarım turlar yeni bir deneme açılınca silinmez; kendi URL'leriyle sahiplik denetiminden geçer. Liste için oyuncu kilidi, ardından tur/soru kilitleri kullanılır; açma ve misafir bağlama sırasıyla uyumludur.

Özel tablo/görünüm ve yardımcı fonksiyonlar istemci rollerine kapalıdır. Arşiv RPC'lerini yalnız backend çağırabilir; hesabın opak oyuncu özeti sunucuda çözülür. Tarih, istek kimliği, puan ve sahiplik istemcinin beyanıyla değiştirilmez.
