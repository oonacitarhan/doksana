# İçerik yönetimi

6 Kasım 2026 · K45 ile sadeleştirildi. `/yonetim` yalnız DB yönetici rolü olan Google hesabına açılır; diğerleri gerçek 404 alır. Her API çağrısı rolü yeniden doğrular.

## Soru ve günlük yayın

- Kaynaklar, kaynak bağları ve inceleme onayı alanları panelde gösterilmez. Önceden saklanan kaynaklar silinmez. Kaynak eklemek yayın koşulu değildir.
- Yeni revizyon oluşturma ve ayrı soru doğrulama/kilitleme işlemi kapalıdır. Mevcut 50 soru onaylanmış kabul edilir.
- Soru/cevap/puan/yön ve yazımlar kaydedilir. K47 ile tam cevap önceliklidir; kısa ad veya yakın yazım birden fazla cevaba uyarsa aynı eşleşme düzeyinde en yüksek puan seçilir. Kısa adlar cevap başına otomatik veya elle ayarlanır. [Kurallar](ESNEK_ESLESTIRME.md).
- Puan/yön veya gerekli cevap gibi teknik eksiği olmayan soru doğrudan yayına hazırdır. Boş cevaplı bir soru oynanabilir sayılmaz; eksikler kayıtlı soru durumunda gösterilir.
- Yayın takvimi bütün soru sayfalarını yükler; yalnız ilk 20 veya önceden açılan sorularla sınırlı değildir. Beş farklı soru ve İstanbul günü seçilir. Resmî yayın varsayılandır.
- Beşli kaydedilip planlandığında seçilen soru içerikleri otomatik sabitlenir. Soruyu daha önce tek tek kilitlemek gerekmez. Planlanan/yayımlanan içerik ve eski puanlar değişmez.

DB işlemleri atomik; düzenleme sayacı iki editörün birbirini ezmesini önler, aynı istek tekrarı ikinci etki üretmez. API'de yeni revizyon komutu da reddedilir; yalnız düğmesi gizlenmez. DB/sağlayıcı arızası yetkisizlik gibi gösterilmez.

Migration 21 mevcut taslakların kontrol bayraklarını ve yazım durumlarını otomatik hazırlar; tarihsel içerik/süre/puan otoritesi ve hesap sahipliği değişmez. Kaynaklar için eski başvuru [içerik şeması](ICERIK_SEMASI.md); eski elle inceleme açıklamaları K45 ile birlikte okunmalıdır.
