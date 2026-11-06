# ADR 0004 — Arşiv ve ayrı antrenman sonuçları

**Durum:** Kabul edilmiş K17, K19, K24 ve K35 kurallarının uygulama kararı.

**Tarih:** 6 Kasım 2026.

## Bağlam

Hesap sahibi günü bitmiş beşlileri sınırsız tekrar oynayabilmeli. Her tekrar ayrı tur olmalı; günlük resmî sonuç, son antrenman ve en iyi antrenman birbirini değiştirmemeli. Soru sürümü, cevap kademesi ve sağ/sol yön tarihsel yayında sabit kalmalı.

## Karar

Mevcut tur modeli `practice` moduna genişletilir. Yeni denemeyi açan istek UUID'si oyuncu içinde tekildir; kaybolan yanıtın tekrarı aynı turu döndürür. Hesap sahipliği backend'de çözülür ve DB'de hesap oyuncusu olarak doğrulanır. Bugün/gelecek gün kapısı İstanbul tarihini oyuncu kilidinden sonra alınan sunucu saatinden belirler.

Aynı cevap/süre/puan motoru iki modda da kullanılır. K24 resmî turun gece yarısı kapanışını tanımlar; antrenmanda tur kapanışı `null`, her başlatılan soru için son zaman +30 saniyedir. Yenileme ve diğer cihaz aynı tur/soru son zamanını kullanır. Sorular arasında otomatik başlatma yoktur.

Resmî sonuçlar `official_results`, antrenman sonuçları `practice_results` içindedir. DB tetikleyicisi yanlış türde sonuç eklenmesini reddeder. Özel `completed_results` görünümü ortak oyuncu yanıtını üretir; istemciye tablo veya cevap anahtarı açılmaz. Hesap/yayın başına `archive_summaries` son/en iyi puan ve tamamlanma zamanını ayrı saklar. Ayrıntılı tur sonradan silinse de bu özetler korunur.

Arşiv listesi yalnız yayımlanmış, günü bitmiş yayınlardan tarih imleciyle en fazla 20 gün döndürür. Oyuncu → tur → sorular kilit sırası açma ve misafir bağlama ile uyumludur. Liste o hesabın biten resmî turunu kesinleştirir ve son yarım antrenmana dönüş bağlantısı sunar.

## Gerekçe

İkinci bir oyun motoru normalleştirme, son zaman ve tekrar isteği kurallarını çoğaltırdı. Resmî sonuç tablosunu antrenmanlarla doldurmak sonraki sıralama sorgularında yanlış dahil etme riski yaratırdı. İki sonuç türünün ayrılması bu sınırı şemada açık kılar; ortak görünüm oyuncu yanıtının tekrarlanmasını önler.

## Sonuçlar ve bedeller

- Aktif sorular arşivden ayrılırken de süre tüketir. Başka bir deneme açmak eski yarım turu silmez; turlar kendi kimlikleriyle erişilebilir kalır.
- En iyi/son özetler hesap ömrünce korunur; normalize gönderimler mevcut 30 günlük silme fonksiyonuna tabidir. Zamanlanmış temizlik, ayrıntılı antrenmanların sıkıştırılması, yarım turların veri yaşam döngüsü ve hesap silme 11. aşamada genel yayından önce tamamlanmalıdır. Sınırsız tekrar ücretsiz servis kapasitesi garantisi değildir.
- Liste sayfalıdır; geçmişin tamamı veya gelecek sorular tarayıcıya yüklenmez. Üretim yük/gecikme ölçümü yapılmış sayılmaz.
- Yerel denemede mevcut Google oturumu korunarak yalnız geçici DB'ye arşiv migration'ı uygulandı ve PostgREST şema önbelleği yenilendi. Hosted oyun DB'sine dağıtım yapılmadı; araştırma havuzuna puan atanmadı. Yeni hizmet, bağımlılık veya ücretli plan eklenmedi.

## İlgili kayıt

[Arşiv rehberi](../ARSIV.md), [uygulama planı](../UYGULAMA_PLANI.md), [ADR 0002](0002-gunluk-yayin-ve-resmi-tur.md), [ADR 0003](0003-google-ve-sunucu-oturumlari.md).
