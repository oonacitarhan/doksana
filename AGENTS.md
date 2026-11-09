# Doksana çalışma kuralları

## Proje ve karar kaynakları

- Ürün Doksana; depo `oonacitarhan/doksana`.
- Arayüz, yeni belgeler, commit açıklamaları ve kullanıcı iletişimi Türkçe olmalı. Teknik adları, kanonik yabancı isimleri ve mevcut referans araştırmasının dilini koru.
- Kabul edilmiş ürün kararlarının ana kaydı [uygulama planının 1. bölümü](docs/UYGULAMA_PLANI.md); inceleme sonrası tercihlerin son durumu 18. bölümde. Yeni kullanıcı yanıtı bu kayıtları ve etkilediği açıklamaları günceller. Kullanıcının en yeni açık talimatı eski belgeye üstün gelir.
- [ADR 0001](docs/decisions/0001-tam-yigin-onerisi.md) kabul edildi: React/TypeScript/Vite, Hono/Workers ve Supabase PostgreSQL/Auth. Başlangıçtaki üç kişilik kapalı beta kararı K43 ile kaldırıldı: beta/davet kapısı kullanma; ayrı `doksana` Worker ve satın alınan `doksana.app` hedefiyle ilerle. Mevcut Free + Free kaynaklarını ücretli plana otomatik yükseltme; genel yayın için Paid + Pro maliyet/geçiş kararı korunur. Değiştirmediği diğer öneriler de kabul edildi; aynı kararları yeniden onaya sunma.
- Kullanıcı planı inceledi ve kabul etti; **5 Kasım 2026’da planın 2. adımından uygulamaya başlama talimatı verdi**. Küçük, doğrulanabilir dilimlerle ilerle; önceki bekleme kaydı kaldırılmıştır. Sağlayıcı hesabı veya ücretli plan kurulmuş sayılmaz. Devam bağlamı [geliştirme devrinde](docs/GELISTIRME_DEVRI.md).
- Belirsiz ürün davranışını veya bütçe/servis tercihini varsayma. Kararı gerektiren noktayı sor; yanıttan bağımsız yetkili işi sürdür. Daha önce verilmiş kararı yeniden onaya sunma.

## Korunacak oyun ve içerik kuralları

- Erkek futbolu: Süper Lig, kulüplerinin Avrupa maçları, Türk futbolcuların yurt dışı kariyerleri ve Türkiye millî takımı. Vatandaşlık veya millî temsil kapsamını isim/kökenden çıkarma; planın K10–K13 sınırlarını uygula.
- Günlük 5 soru, soru başına 30 saniye. K53 ile ilk soru kullanıcı dokunuşuyla başlar; sonraki sorular sonuç sunumundan sonra otomatik başlar. Yanlış cevap sonrası kalan sürede tekrar denenebilir. Her doğru cevap kesin gol olur.
- K49: soru kapsamı oyuncu arayüzünde gösterilmez; içerik/API/yönetim kaydı korunur. Tur boyunca cevap alanı aynı DOM düğümüyle kalır; gönderim ve sorular arasında klavye odağı korunur. Mobil görünür alanda soru, sahne ve gönderim birlikte yer alır. İlk girişte nadirlik–puan ilişkisi, golde sunucunun puan/kademesi belirgin gösterilir; azaltılmış hareket tercihi korunur.
- K50: aktif 50 soruluk havuz sade dille yazılır; genel bilgi sınırı 2025–26 sezonu sonudur. Tüm Süper Lig tarihini kapsayan sorularda başlangıç/bitiş tekrarlanmaz; özel dönem, sezon, turnuva ve cevap kümesini etkileyen sınırlar korunur. Tarih genişlemesinde cevaplar da güncellenir. Yeni içerik yeni taslak sürümlere geçer; eski yayımlar/takvim/puanlar ve mevcut editör puan/yön/alias/kısa ad tercihleri korunur. 35 soruluk ilk araştırma tarihsel kayıttır.
- K54: 9 Kasım 2026 talebiyle [yeni 50 soru](research/SORU_HAVUZU_50_YENI.md) hazırlanır. Türk futbolu sınırı korunur; farklı kupalar, kulüpler, millî takım ve yurt dışı kariyerleri kullanılır. Türkçe metinlerde kullanıcının verdiği [Turkish Anti-AI Skill](https://github.com/yucezerey/turkish-anti-ai-skill/blob/main/SKILL.md) uygulanır. Aynı sorunun dönem/eşik varyantlarıyla havuzu doldurma; yapay samimiyet ve cevabı söyleyen örnekler ekleme. Yeni D54 taslakları eski K50 kimliklerini veya günlük takvimi değiştirmez.
- K51: penaltı sahnesi retro pixel art olur; koyu stadyum ve sarı vurgu korunur. Özgün piksel çizimleri, kareli kaleci/top hareketleri ve nadirlik renkli gol kutlaması kullanılır. Sunucu hedefleri/puanı, kesintisiz mobil input ve azaltılmış hareket tercihi korunur; yeni görsel servisi veya bağımlılık gerekmez.
- K52: tabela harfleri eşit 5×7 ölçüdedir; kalecide ortak referanslı hazırlık/itiş/uzanma/iniş kareleri kullanılır. Haritada her gol ayrı işarettir; çakışan işaretler yalnız çizimde ayrılır, gerçek hedef ve skor korunur; gol olmayan soruya nokta eklenmez. Cevap alanı `search` tipinde, form/alan otomatik doldurması kapalıdır; iOS Chrome'un yerel klavye araç çubuğunun kalktığı gerçek cihazda doğrulanmadan iddia edilmez.
- K53, K25’in elle soru geçişinin yerine geçer: golde 2,6 sn (kutlama + 0,5 sn), süre dolduysa 1,2 sn sunum sonrası otomatik sonraki soru; son soruda aynı sunum bitmeden sonuç/scroll/input kaldırma yok. Arka planda yeni soru başlatılmaz; açılmış sorunun sunucu saati sürer. Sahnede görünür “Top sende”, cevap altı boş satır ve yan şeritler kaldırılır. Slogan logo altında “GÜNLÜK FUTBOL BİLMECESİ”, giriş sağ üsttedir; anasayfa dikey aralıkları kısalır.
- K47: tam cevap öncelikli, ardından anlamlı kısa ad/alias ve kontrollü yazım toleransı kullanılır. Aynı eşleşme düzeyindeki birden fazla adaydan en yüksek puan seçilir. Genel kelimeler tek başına kabul edilmez; üç harf ve altı, yıl ve sayısal bölümler için korumalar vardır. Eski gönderim/puan yeniden yorumlanmaz. Ayrıntılar [eşleştirme rehberinde](docs/ESNEK_ESLESTIRME.md).
- Her yayımlanmış soruda en az bir 100 puanlık cevap bulunur; tüm kademeler zorunlu değildir. Sağ/sol cevap sürümünde sabittir. Nadirlik önceden belirlenir; kademeler 20/40/60/80/100 puandır. Nadirlik değişikliği gelecek yayınlara uygulanır; canlı kullanıcı oranı günlük puanı değiştirmez. En nadir cevap üst köşeye gider.
- Gün `Europe/Istanbul` ile belirlenir. Resmî tur 00.00’da kapanır; bitmeyen sorular 0 puandır. Ek ağ toleransı yoktur; süreyi atomik DB işlemindeki güncel sunucu saati denetler. Türkçe/ASCII yazımlar kabul edilir; fiziksel ölçüler metrik tutulur.
- Günde tek resmî tur; yenileme veya cihaz değişimi yeni süre vermez. Google ile giriş cihazlar arası devam ve arşiv sağlar; misafir günlük oyun açıktır. Arşiv tekrarları sınırsızdır ve resmî sonucu değiştirmez.
- Kamu sıralaması Google hesabı ve seçilmiş takma ad gerektirir; eşit puan aynı sırayı paylaşır. Hesapta aynı günün resmî turu varsa misafir turuyla değiştirilmez veya birleştirilmez.
- İçerik hatasında herkes için aynı düzeltme uygulanır: süre içinde kaydedilmiş gönderimlerden düzeltilmiş kümeye göre ilk geçerli cevap sayılır. Eski sonuç ve düzeltme gerekçesi korunur. Normalize gönderimler 30 gün, operasyon logları 14 gün; resmî sonuçlar ve en iyi/son arşiv özetleri hesap ömrünce saklanır. 30 gün sonrası yeniden değerlendirme sınırı açıklanır.
- Antrenman tur ayrıntıları ve yarım turlar şimdilik korunur; normalize gönderimlerin 30 günlük süresi değişmez. Hesaba bağlanmamış misafir tur/sonuçları son etkinlikten 30 gün sonra silinir (K39/K40).
- İlk sürümde Google dışında giriş, reklam ve ödeme ekleme. Günlük sıralama, paylaşılabilir sonuç görseli ve içerik yönetimi kabul edilmiş kapsamdadır.
- K43: beta/davet kapısı yok; Cloudflare uygulaması ayrı `doksana` Worker ve alan adı `doksana.app`. Diğer uygulamanın ortak workers.dev alt alanını değiştirme. Mevcut ücretsiz planlar ücretli sayılmaz; genel yayın için Workers Paid + Supabase Pro geçişi ve bütçesini ayrıca doğrula. Genel yayın hedefi 100 günlük aktif oyuncu; ilk ay altyapı bütçesi alan adı hariç 1.000–2.000 TL. Yeni sürekli servis veya plan artışında güncel toplam maliyeti görünür tut; ücretsiz kotayı sınırsız kapasite olarak sunma.

## Kanıt ve güvenlik

- [35 soruluk JSON](research/soru_havuzu_35.json) inceleme verisidir. Boş puan/nadirlik alanlarını ölçülmüş veri gibi doldurma veya içeriği yayıma hazır kabul etme.
- K45: yönetimde kaynak ve inceleme onayı alanları yoktur; mevcut sorular onaylanmış kabul edilir. Yeni revizyon komutu kapalıdır. Teknik olarak eksiksiz sorular ayrı onaysız seçilir ve günlük planlamada sabitlenir. Kaynak kayıtları korunur, zorunlu yayın koşulu değildir. Tarih/kapsam sınırı, geçerli cevaplar ve teknik alias çakışma denetimi korunur. Kadro, ilk 11, maç içi gol ve seri penaltıyı ayrı tut. Soru/cevap değişirse Markdown ve JSON karşılıklarını birlikte güncelle.
- İlk referanslar `LONGSHOTS_WEBSITE_ANALYSIS.md` ve `research/longshots_evidence_index.json`. Gözlem, kamuya açık frontend bulgusu ve bilinmeyen sunucu davranışını ayır; özgün olmayan tasarım/varlıkları kopyalama.
- Uygulama geliştirilirken resmî süre, cevap ve puanın otoritesi sunucudur. Kimlik/sahiplik denetimi, atomik yazma ve yinelenen istekte tek etki korunmalı; cevap anahtarı veya ayrıcalıklı anahtar tarayıcı paketine girmemeli.
- Kimlik bilgisi, token, özel ortam dosyası, bağımlılık klasörü veya yerel ajan ayarı commit etme. Hassas istek gövdelerini loglama. Gerekli veri saklama/silme tercihlerini kabul edilmiş kararlarla eşleştir.

## Küçük adımlar, doğrulama ve GitHub

- K48: GitHub doğrulaması yalnız `main` push'unda, PR kullanıcı tarafından birleştirildikten sonra çalışır. PR/dal push'larında test çalıştırma; PR öncesinde test paketlerini çalıştırma. Kod incelemesi ve değişikliğe uygun statik/sözdizimi kontrolü yapılabilir. Main'de lint, tür, tüm testler, içerik incelemesi, derleme ve bağımlılık denetimi başarılı olmadan canlı dağıtım yapılamaz. Bu güncel talimat aşağıdaki genel test sırasına üstün gelir.
- 7 Kasım 2026 kullanıcı yetkisi: Bu environment kodu `oonacitarhan/doksana` deposuna gönderebilir ve PR açabilir. PR kabulü/birleştirmesi yalnız kullanıcıya aittir; ajan PR birleştiremez.
- Kullanıcının isteğiyle her tamamlanan mantıksal adım: değişiklik → uygun doğrulama → odaklı commit → GitHub push. Push sonucunu kontrol et; başarısızsa gönderilmiş gibi raporlama.
- Uygulama kodu için kısa ömürlü dal açılıyorsa `codex/` önekini kullan. İlgisiz düzenlemeleri aynı adıma ekleme; kullanıcının değişikliklerini silme.
- Test/build komutlarını mevcut proje yapılandırmasından öğren; henüz uygulama iskeleti yokken varmış gibi `npm test` veya başarılı build raporlama.
- Süre, normalleştirme, puanlama, yetki veya eşzamanlılık değişikliğinde davranışı kanıtlayan testler kullan. Belge/statik içerik değişikliğinde gerekli tutarlılık ve bağlantı kontrolleri yeterlidir.
- Tamamlamadan önce diff’i incele, gizli bilgi ve yanlışlıkla eklenmiş dosya kontrolü yap. Uygulama kodu birleşmeden önce doğruluk, sadelik, mimari, güvenlik ve performans incelemesi yap. Raporunda ne değiştiğini, nasıl doğrulandığını ve kalan belirsizliği açıkla.

## Beceri kullanımı

- [Beceri rehberi](docs/BECERI_REHBERI.md) mevcut becerileri, koşullu ek adayları ve kullanım aşamalarını listeler. Liste, kurulum veya sağlayıcı erişimi kanıtı değildir; yeni oturumda gerçek kullanılabilirliği kontrol et.
- İlgili beceriyi kullanmadan önce `SKILL.md` dosyasını oku; yalnız görevle ilgili becerileri uygula. Kullanıcının açık talimatları beceri yönergelerine üstün gelir.
- Belge/karar kaydında `documentation-and-adrs`; çok dosyalı uygulamada `incremental-implementation`; davranış değişikliğinde `test-driven-development`; Git işlemlerinde `git-workflow-and-versioning` kullan.
- PostgreSQL şemasında `postgresql-table-design`; kimlik, kullanıcı girdisi ve veri erişiminde `security-and-hardening`; kod incelemesinde `code-review-and-quality` kullan.
- “Beceri bul” talebini otomatik global kurulum sayma. Uzak becerinin içeriğini ve gereksinimlerini incele; aday ile kurulmuş/çağrılabilir beceriyi ayrı belirt. Yeni hizmet, ücret veya erişim yetkisini beceri önerisiyle varsayma.
