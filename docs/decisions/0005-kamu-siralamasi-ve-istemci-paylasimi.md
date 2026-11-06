# ADR 0005 — Kamu sıralaması ve istemcide paylaşım

**Durum:** Kabul edilmiş K27, K36, K37 ve K38 kurallarının uygulama kararı.

**Tarih:** 6 Kasım 2026.

## Bağlam

Oyuncu günlük resmî sonucunu üst 50 ile karşılaştırıp cevabı açıklamadan paylaşabilmeli. Kamu listesi Google hesabı ve açıkça seçilmiş takma ad gerektirir. Kullanıcı 3–24 karakterlik değiştirilebilir ad, Türkçe/ASCII ve harf büyüklüğünden bağımsız benzersizlik; 1,1,3 sırası ve en fazla 50 kişi seçti.

## Karar

Takma ad özel profilde NFC biçiminde tutulur; izinli karakter ve uzunluk DB constraint'idir. Üretilmiş ASCII/küçük harf anahtarı unique constraint ile eşzamanlı çakışmayı engeller. E-posta/Google adı varsayılan yapılmaz. Kamu satırı yalnız sıra, takma ad ve puandır. Kişisel sıra ayrı, hesap sahipliği denetimli uç noktadan gelir; kamu yanıtı oturum okumaz. Yanıtlar önbelleğe alınmaz.

Sıralama tekil ve kesinleşmiş `official_results` kaydından okunur; antrenman ve demo katılmaz. `rank()` yalnız puana göre çalışır. Ad anahtarı sadece eşitlerin görünüm sırasını belirler; eşit puanı bozmaz. En fazla 50 kişi döner, dışarıdaki kişinin sırası ayrı korunur. İkinci bir değişken puan sayacı tutulmaz; tekrar istekleri puan artırmaz. İlk hedef 100 günlük oyuncu için bu model daha az eşzamanlı güncelleme durumu gerektirir. Ölçüm gerektirdiğinde planın isteğe bağlı toplulaştırılmış puan kovaları eklenebilir.

Biten günün yarım hesap turları mevcut motorla en fazla 100'lük grupta, tur → soru kilit sırasıyla kesinleştirilir; kilitli turlar atlanır. Eksik sonuç kalırsa kısmi sıralama yerine `ready:false` döner. Zamanlanmış kapanış 11. aşamada bağlanır.

Paylaşım modeli yalnız gün, resmî/antrenman/demo etiketi, puan, sabit kale bölgeleri ve uygulama kök adresini içerir. Canvas PNG'yi istemcide üretir. Cevaplar, isimler, kimlikler ve özel URL bilgileri paylaşılmaz. Kullanıcı hareketiyle Web Share, dosya desteklenmezse metin; her durumda PNG indirme ve metin kopyalama yedekleri sunulur. Harici görsel servisi veya bağımlılık eklenmez.

## Sonuçlar ve bedeller

- Ad değiştirme eski listelerde de görünür; resmî puan değişmez. Önceki adı alan yeni hesap ayrı kimlik olarak kalır.
- Kamu sıra sorgusu uygun sonuç sayısıyla büyür. Beta öncesi yük/gecikme ölçümü, gerekli önbellek veya toplulaştırmayı belirlemeli; ücretsiz kota sınırsız değildir.
- Native paylaşım desteği ve çıktı yazı tipi cihaza bağlıdır. Fiziksel iOS/Android denemesi kapalı beta kontrolüdür; yerel masaüstü doğrulaması bunun yerine geçmez.
- Hosted oyun DB'si/üretim dağıtımı değişmedi; araştırma sorularına puan atanmadı. Kalıcı veri varsa şema drop edilerek geri alınmaz.

## İlgili kayıt

[Sıralama ve paylaşım rehberi](../SIRALAMA_VE_PAYLASIM.md), [uygulama planı](../UYGULAMA_PLANI.md), [ADR 0002](0002-gunluk-yayin-ve-resmi-tur.md), [ADR 0003](0003-google-ve-sunucu-oturumlari.md).
