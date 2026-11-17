# Doksana ayrıntılı uygulama planı

**Durum:** Kullanıcı tarafından incelendi ve kabul edildi. 5 Kasım 2026 talimatı: Kullanıcının değiştirmediği önerilerle devam edilecek. **Kullanıcının sonraki 5 Kasım 2026 talimatıyla 2. adımdan uygulamaya başlandı.** Bu talimat ücretli plan açma işlemi başlatmaz.

**Tarih:** 5 Kasım 2026, Europe/Istanbul.

**Depo:** [oonacitarhan/doksana](https://github.com/oonacitarhan/doksana).

Doksana, Türk erkek futbolu hakkında her gün beş çok cevaplı bilgi sorusu sunacak. Oyuncu her soruda 30 saniye içinde doğru bir cevap yazacak. Her doğru cevap kesin gol olacak; önceden belirlenen nadirlik derecesi hem puanı hem de penaltının kalede ulaştığı konumu belirleyecek. En nadir cevaplar üst köşelere gidecek. Günlük en yüksek puan 500 olacak; resmî tur İstanbul saatiyle 00.00’da kapanacak.

**Kabul edilen tam yığın:** React + TypeScript + Vite arayüzü; Cloudflare Workers üzerinde Hono API; Supabase üzerinde PostgreSQL ve Google ile giriş; GitHub Actions ile kontrol ve dağıtım. **K43: beta/davet kapısı kaldırıldı; doksana.app üzerinde ayrı doksana Worker seçildi. Mevcut Free + Free kaynakları korunur; ücretli genel yayın geçişi ve bütçe ayrı doğrulanacak.** Genel yayın ortamı için bu iki ücretli plan birlikte yaklaşık **30 USD/ay** taban bedel oluşturuyor. İnceleme tarihindeki resmî gösterge kuruyla yaklaşık **1.501 TL/ay** eder; vergi, kart kuru farkı, aşım ve alan adı bu tutara dahil değildir. Bu nedenle servis satın alma aşamasında toplam tahsilatın 2.000 TL tavanını karşılayıp karşılamadığı ayrıca kontrol edilecek. Fiyat kaynakları ve daha ucuz seçenekler bölüm 13’te yer alıyor.

Kullanıcının dosyada yaptığı iki değişiklik korunmuştur: Workers + Supabase mimarisi seçildi ve üç kişilik ücretsiz kapalı beta, ardından ücretli genel yayın kararlaştırıldı. Değiştirilmeyen diğer öneriler de kabul edildi. Metinde kalan “öneri” ifadeleri, bu kabul kapsamındaki başlangıç yaklaşımını veya karşılaştırılan alternatifleri anlatır; ölçülmemiş performans hedefleri ve örnek maliyet girdileri gerçekleşmiş sonuç değildir. Bölüm 18 kararların son durumunu kaydeder.

## İçindekiler

1. Kesinleşmiş ürün kararları
2. İlk sürümün sınırları ve kabul ölçütleri
3. Nadirlik nasıl belirlenecek
4. Soru havuzu ve kanıt sistemi
5. Penaltı deneyimi ve sanat yönü
6. Ekranlar ve kullanıcı yolculukları
7. Tam yığın mimari ve alternatifler
8. Veri modeli ve değişmez kurallar
9. API ve oyun işlemleri
10. Türkçe cevap eşleştirme
11. Giriş, misafir oyunu ve cihazlar arası senkronizasyon
12. Günlük yayın, arşiv ve sıralama
13. Maliyet, kapasite ve ölçekleme
14. Güvenlik, veri yaşam döngüsü ve gözlemlenebilirlik
15. Geliştirme ortamı, testler ve dağıtım
16. Aşamalı uygulama ve GitHub commit planı
17. Başlıca riskler ve yayına çıkış koşulları
18. İnceleme sonrası kabul edilen tercihler
19. Beceriler, eklentiler ve kaynaklar

## 1 Kesinleşmiş ürün kararları

Bu tablo doğrudan kullanıcının notları ve açıklama sorularına verdiği yanıtları kaydeder.

| Kimlik | Kabul edilen karar |
| --- | --- |
| K01 | Ürün adı Doksana; mevcut GitHub deposu kullanılacak. |
| K02 | Oyun mesafeden gol yerine penaltı üzerine kurulacak. Cevap, topun kalede gideceği bölgeyi belirleyecek. |
| K03 | Her gün 5 soru; her soruda 30 saniye. Toplam nominal cevap süresi 150 saniye. |
| K04 | Her doğru cevap kesin gol. Kalecinin rastgele kurtarışı doğru cevabı geçersiz kılamaz. |
| K05 | Yanlış cevap sonrasında süre bitene kadar yeniden deneme mümkün. |
| K06 | Beş nadirlik kademesi; doğru cevap puanları 20, 40, 60, 80 ve 100. Günlük üst sınır 500. |
| K07 | En nadir cevaplar sağ veya sol üst köşeye; daha yaygın cevaplar merkeze daha yakın gidecek. |
| K08 | Nadirlik yayın öncesinde belirlenecek. Gün içindeki oyuncu sayısına göre puan değişmeyecek. |
| K09 | Popülerlik ölçümü eksikse editör değerlendirmesi kullanılabilir. Yeni veri gelecekteki yayınları iyileştirir. |
| K10 | İçerik yalnız erkek futbolu: Süper Lig, Türk futbolcular ve Türkiye millî takımı. |
| K11 | Süper Lig kulüplerinin Avrupa kupası maçları da içerik kapsamında. |
| K12 | Türk vatandaşlığı olup başka millî takımda oynayanlar ve Türkiye millî takımında oynayan farklı pasaport sahipleri kapsamda. Köken veya isimden vatandaşlık varsayılmayacak. |
| K13 | Sorular açık, doğrudan ve kanıtlanabilir olacak. Her sorunun geçerli cevap kümesi tanımlanacak. |
| K14 | Türkçe karakterler ve ASCII karşılıkları kabul edilecek; görünen isimler doğru Türkçe yazılacak. |
| K15 | Arayüz ve proje iletişimi Türkçe; tarih ve günlük sınır Europe/Istanbul. Gerekli fiziksel ölçüler metrik. |
| K16 | İlk sürümde yalnız Google ile hesap girişi. Misafir günlük oyunu açık. |
| K17 | Hesap, cihazlar arası kayıt ve arşive erişim sağlayacak. |
| K18 | Günde tek resmî tur. Yenileme ve cihaz değiştirme yeni süre veya puan hakkı vermeyecek. |
| K19 | Arşiv sınırsız tekrar oynanabilir. |
| K20 | Günlük açık sıralama, paylaşılabilir sonuç görseli ve yönetici içerik paneli ilk sürüme dahil. |
| K21 | İlk sürümde reklam ve ödeme yok. Gelecekte gelir modellerini ekleyebilmek için erişim kuralları ayrıştırılacak. |
| K22 | Başlangıç hedefi 100 günlük aktif oyuncu. İlk ay altyapı bütçesi, alan adı hariç 1.000–2.000 TL. |
| K23 | Her tamamlanan adım doğrulanacak, ayrı bir mantıksal commit olarak GitHub’a gönderilecek. |
| K24 | Resmî tur İstanbul saatiyle 00.00’da kapanır. Bitmeyen sorular 0 puan olur; ek tamamlama penceresi yok. |
| K25 | İlk karar her soruyu elle başlatmaktı; **K53 ile değişti**: ilk başlatma kullanıcıdan, sonraki geçişler sonuç sunumundan sonra otomatik. Günlük kapanış sınırı korunur. |
| K26 | Yayımlanmış soruda içerik hatası bulunursa kayıtlı cevaplar düzeltilmiş cevap kümesine göre herkes için yeniden puanlanır. |
| K27 | Kamu sıralaması için Google hesabı ve seçilmiş takma ad gerekir. Eşit puana eşit sıra verilir; misafir sonuçları giriş sonrası bağlanabilir. |
| K28 | Misafir giriş yaptığında hesabında aynı günün resmî turu zaten varsa hesapta mevcut tur korunur. İki turdan yüksek olanı seçme veya puan birleştirme yok. |
| K29 | İçerik düzeltmesinde süre içinde kaydedilmiş gönderimler kronolojik değerlendirilir; düzeltilmiş kümeye göre ilk geçerli tarihsel cevap sayılır. |
| K30 | Kullanıcının değiştirmediği plan önerileri kabul edildi; sonraki 5 Kasım 2026 talimatıyla 2. adımdan uygulamaya başlandı. |
| K31 | React + TypeScript + Vite, Hono/Cloudflare Workers ve Supabase PostgreSQL/Auth mimarisi kullanılacak. |
| K32 | **Kapalı beta kısmı K43 ile kaldırıldı.** Önceki plan: 3 kişilik kapalı beta Workers Free + Supabase Free ile; genel yayın Workers Paid + Supabase Pro’ya yükseltildikten sonra yapılacak. |
| K33 | Her soruda beş kademeyi doldurmak zorunlu değil; birden çok 100 puanlık cevap olabilir ve her yayımlanan soruda en az bir 100 puanlık cevap bulunur. Sağ/sol yönü cevap sürümünde sabittir. |
| K34 | Cevap için ek ağ toleransı yok. Atomik DB işleminde güncel sunucu saati kayıtlı son zamandan küçük olmalı; istemci saati belirleyici değil. |
| K35 | Resmî sonuçlar ve arşivin en iyi/son özetleri hesap ömrünce; normalize gönderimler 30 gün, operasyon logları 14 gün saklanır. Ham istek gövdeleri loglanmaz. |
| K36 | Sıralamanın ilk görünümü üst 50 ve oyuncunun kendi sırası; yeni eksik cevap düzeltmesinin kademesi aynı düzeltme sürümünde gerekçesiyle sabitlenir. |
| K37 | Takma ad 3–24 karakter; Türkçe/ASCII harf, rakam ve alt çizgi. Büyük/küçük harf ve Türkçe/ASCII farkı benzersizlikte yok sayılır. Sonradan değiştirilebilir; e-posta varsayılan ad olmaz. |
| K38 | Eşitlikte 1, 1, 3 sıralaması; ilk listede en fazla 50 kişi. Eşit puandaki alfabetik görünüm sıralamayı değiştirmez; oyuncunun kendi satırı ayrıca gösterilir. |
| K39 | Antrenman tur ayrıntıları ve yarım turlar şimdilik korunur; normalize gönderimlerin 30 günlük temizliği sürer. |
| K40 | Google hesabına bağlanmamış misafirlerin tur ve sonuçları son etkinlikten 30 gün sonra silinir. Girişli hesapların resmî sonuçları hesap ömrünce korunur. |
| K41 | **K43 ile kaldırıldı.** Önceki karar: üç kişilik kapalı beta geçici, sunucuda doğrulanan davet koduyla korunur; içeride misafir ve Google akışları sürer. Kod yalnız katılımcılara paylaşılır; gerçek kişi sayısını teknik olarak tespit etme iddiası yoktur. |
| K42 | Hosted ortam mevcut Supabase projesini kullanır; DB bağlantısı Git dışındaki yerel ayarlarda hazırlanır. Yeni ücretli proje/plan açılmaz. |
| K43 | Kullanıcı beta ortamı/davet kapısını kaldırdı. Cloudflare uygulaması ayrı `doksana` Worker olacak; kalıcı hedef `https://doksana.app`. Alan adını Cloudflare üzerinden satın aldığını bildirdi. Diğer uygulamanın ortak workers.dev alt alanı değiştirilmez. Alan adı alımı ücretli Workers/Supabase planı etkinleştirmez; içerik ve yayın kabul kontrolleri sürer. |
| K44 | Kullanıcının açıkça belirttiği doğrulanmış Google hesabına hosted yönetici yetkisi verilir; kişisel hesap tanımları Git’e yazılmaz. Yetkisiz `/yonetim` ve alt yol ziyaretleri gerçek HTTP 404 alır; API rol denetimi korunur. |
| K45 | Yönetimde kaynaklar ve inceleme onayı gösterilmez; bütün mevcut sorular onaylanmış kabul edilir. Yeni soruda ayrı onay/kilitleme ve yeni revizyon akışı yoktur. Teknik olarak eksiksiz soru doğrudan seçilir; günlük beşli planlandığında kullanılan içerik sabitlenir. Takvim tüm soru sayfalarını yükler. Kaynak kayıtları korunur fakat yayın için zorunlu değildir. |
| K46 | 7 Kasım 2026: `/yonetim` alanına yöneticiye özel gösterge paneli eklenir. Kayıtlı/misafir oyuncular, günlük yeni kayıtlar, açılan/başlanan/tamamlanan oyunlar, toplam ve soru başına puan/başarı ölçülür; tarih seçimi İstanbul gününe göredir. K40'ın 30 günlük misafir temizliği korunur; mevcut kayıt sayıları silinmiş geçmişi kapsayan ömür boyu sayaç gibi sunulmaz. [Tanımlar ve yayın sırası](GOSTERGE_PANELI.md). |
| K47 | 7 Kasım 2026: anlamlı kısa isimler ve sınırlı yazım hataları kabul edilir; genel “sportif/faaliyetler/spor” kelimeleri tek başına kabul edilmez. Tam doğru cevap önceliklidir. Aynı eşleşme düzeyinde birden fazla cevap varsa en yüksek puan seçilir. 1–3 harfte yakın yazım yok; 4–7 harfte 1, 8+ harfte 2 hata sınırı vardır. Kısa adlar cevap bazında yönetilebilir; yıl/sayısal bölüm ve geçmiş sonuçlar korunur. [Kurallar](ESNEK_ESLESTIRME.md). |
| K44 | 6 Kasım 2026: Uygulama için 50 soru hazırlanacak; soru başına en az 10–15 geçerli cevap isteniyor. Yalnız kadro soruları kullanılmayacak; takım cevaplı sorular da yer alacak. Bu teslimde alt eşik 15 seçildi. Nadirlikler 20/40/60/80/100 editoryal tahmin olarak atanır; ölçülmüş oyuncu frekansı gibi sunulmaz. |
| K48 | 7 Kasım 2026: PR birleştirmeden önce test paketleri çalıştırılmaz. GitHub Actions yalnız `main` push'unda bütün kontrolleri çalıştırır; PR/dal push tetikleyicileri kaldırılır. Tüm kontroller başarılıysa mevcut otomatik Cloudflare dağıtımı çalışır; başarısızsa canlı sürüm korunur. PR birleştirmesi kullanıcıya aittir. |
| K49 | 7 Kasım 2026: oyuncuya soru kapsamı gösterilmez. Sorular/gönderimler arasında cevap alanı ve klavye odağı korunur; mobil görünür alanda soru, animasyon, cevap ve gönderim birlikte kalır. Gol kutlaması, kazanılan puan ve nadirlik vurgulanır; ilk girişte nadir cevapların daha çok puan getirdiği açıkça anlatılır. Sunucu puanı, elle başlatılan süre ve sistemin azaltılmış hareket tercihi korunur. |
| K50 | 7 Kasım 2026: 50 sorunun dili sadeleşir; genel kapsam 2025–26 sezonu sonuna güncellenir. Tüm Süper Lig tarihini kapsayan sorularda genel tarih aralığı tekrarlanmaz. Belirli dönem/sezon/turnuva soruları ve cevabı etkileyen sınırlar korunur. Yeni sezonların geçerli cevapları da eklenir; eski yayın/sonuçlar değiştirilmez. [Güncelleme kaydı](SORU_GUNCELLEMESI_2025_26.md). |
| K51 | 7 Kasım 2026: gol/penaltı sahnesinde retro pixel art yönü seçildi. Koyu stadyum, sarı vurgu, özgün piksel kaleci/top ve kareli hareketler; puan/nadirlik kutlaması korunur. Ek görsel servisi, plugin veya bağımlılık kullanılmaz. Sunucu oyun kuralları, mobil klavye odağı ve azaltılmış hareket tercihi değişmez. |
| K52 | 7 Kasım 2026: kullanıcı geri bildirimiyle harf ölçüleri eşitlenir, kaleci atlayışı yeniden çizilir; aynı hedefe giden goller haritada ayrı işaretlenir. Yalnız çizim konumu ayrılır, gerçek hedef/puan değişmez. iPhone Chrome otomatik doldurma önerilerini azaltmak için cevap alanı/form özellikleri düzenlenir; yerel klavye çubuğunun kaldırılması garanti edilmez. |
| K53 | 7 Kasım 2026: animasyon alanı büyütülür; görünür “Top sende”, cevap altı boşluk ve sahne yan şeritleri kaldırılır. İlk sorudan sonra sonuç sunumu bitince otomatik geçiş (gol 2,6 sn, süre doldu 1,2 sn); son sorunun kutlaması bitmeden sonuç/scroll yok. Arka planda yeni soru başlamaz. Slogan logo altında “GÜNLÜK FUTBOL BİLMECESİ”, Google girişi sağ üstte; giriş açıklaması kaldırılır ve dikey boşluklar kısalır. |

## 2 İlk sürümün sınırları ve kabul ölçütleri

### Oyuncuya sunulacak bütün akış

Bir ziyaretçi giriş yapmadan bugünün oyununu açabilmeli, beş soruyu tamamlayabilmeli ve sonucu paylaşabilmeli. Google ile giriş yaptığında kendi turuna başka cihazdan erişebilmeli ve geçmiş günleri oynayabilmeli. Oyunun durumu, süre ve puan için sunucudaki kayıt belirleyici olacak.

İlk sürüm mobil tarayıcı ve masaüstü tarayıcıyı kapsayan bir web uygulaması olacak. Ana ekrana eklenebilen bir PWA öneriliyor. Ayrı App Store/Google Play uygulaması bu planda ilk sürümün parçası olarak önerilmiyor.

### Özellik bazında kabul ölçütleri

| Özellik | Tamamlanmış sayılması için gereken davranış |
| --- | --- |
| Günlük oyun | İstanbul tarihine göre herkes aynı onaylı beş soru sürümünü görür. |
| Süre | Her sorunun tek bir sunucu başlangıcı ve son zamanı vardır; yenileme bu zamanı değiştirmez. |
| Cevap | Geçerli ad ve onaylı yazım biçimleri aynı kanonik cevaba bağlanır. |
| Puan | Puan yalnız yayımlanmış nadirlik kademesinden gelir; istemciden gelen puan kabul edilmez. |
| Penaltı | Doğru cevap her cihazda gol görünür; farklı ekran boyutları puanı veya sonucu değiştirmez. |
| Yanlış deneme | Süre devam eder; sonraki doğru cevap aynı soru içinde kabul edilebilir. |
| Sonuç | Beş nihai sonuçtan hesaplanan toplam, tek tek soruların toplamıyla aynıdır. |
| Senkronizasyon | İki cihaz aynı aktif soruyu ve kalan son zamanı görür; eşzamanlı gönderimler iki kez puan yazamaz. |
| Arşiv | Hesap gerekir; yeni antrenman turları günlük resmî kaydı değiştirmez. |
| Sıralama | Yalnız uygun resmî turdan beslenir; Google hesabı ve takma ad gerekir, eşit puana eşit sıra verilir. Arşiv tekrarları ayrı kalır. |
| Yönetim | Kanıtı, tüm cevapları, takma yazımları ve puanları tamamlanmamış soru yayımlanamaz. |
| Dağıtım | Geri alınabilir uygulama sürümü, sürümlü veri değişiklikleri ve çalışan yedek geri yükleme prosedürü bulunur. |

## 3 Nadirlik nasıl belirlenecek

### Gün başında en nadir cevap nereden gelecek

**Gün başladığında nadirlik hesaplanmayacak; daha önce hazırlanıp onaylanmış cevap puanları kullanılacak.** Her soru sürümünün, geçerli cevapların tamamını ve her birinin 1–5 arasındaki nadirlik kademesini içeren bir kaydı olacak. Günlük yayın bu sürüme bağlanacak.

Örnek süreç:

1. Bir soru için geçerli cevapların tam listesi kaynaklarla çıkarılır.
2. Her cevap için ilk akla gelme ihtimalini değerlendirmeye yarayan bilgi toplanır.
3. Editör her cevaba 1–5 arasında bir kademe, kısa gerekçe ve güven düzeyi verir.
4. Verinin kapsamı, alias çakışmaları ve puanlar önizlemede kontrol edilir.
5. Günlük beşli, bu onaylanmış soru sürümlerine bağlanarak dondurulur.
6. İstanbul saatiyle gün açıldığında bütün oyuncular aynı puanlarla oynar.
7. O gün hangi cevabın kaç kez seçildiği sonraki editör değerlendirmesine yardımcı olabilir; geçmiş puanlar otomatik değiştirilmez.

Bu yöntem sıfır oyuncuyla da çalışır. Bir cevabın 100 puan alması için mutlaka bir kullanıcı yüzdesinin hesaplanması gerekmez.

### Popülerlik verisinin rolü

Arama ilgisi, oyuncunun genel tanınırlığını gösterebilir; ancak soruya özgü akla gelme olasılığını tek başına ölçmez. Çok tanınan bir futbolcunun az bilinen bir transferi, o soruda nadir bir cevap olabilir. Eski bir futbolcu hakkındaki ani haberler de arama ilgisini bilgi oyunu bağlamından bağımsız yükseltebilir.

Önerilen başlangıç yöntemi otomatik, ağırlıkları keyfî seçilmiş bir formül yerine **editörün doğrudan kademe ataması ve kanıtlı yardımcı sinyaller** kullanmasıdır. Yardımcı veriler mevcutsa değerlendirme kaydında saklanır; mevcut değilse boş bırakılır. Editör değerlendirmesi gerçek kullanıcı istatistiği gibi etiketlenmez.

Google Trends kullanılacaksa aynı coğrafya, zaman aralığı ve futbol bağlamı karşılaştırılmalı; ayrı sorgulardaki 0–100 değerleri doğrudan birleştirilmemelidir. Sıfır değer ölçülemeyecek kadar az veri anlamına gelebilir; otomatik olarak “en nadir” sayılmamalıdır. Trends göreli ve örneklenmiş veri sunar. [Google Trends veri açıklaması](https://support.google.com/trends/answer/4365533?hl=tr).

Trends otomasyonuna erişim varmış gibi plan yapılmayacak. Google’ın resmî API duyurusu sınırlı alfa erişimini tarif ediyor; kullanılabilirlik ayrıca doğrulanmadan oyun veya yayın süreci buna bağımlı olmayacak. İlk aşamada editörün belgelenmiş veri girişi yeterli. [Resmî API duyurusu](https://developers.google.com/search/blog/2025/07/trends-api).

### Kademe ve konum eşlemesi

Puanlar kabul edilmiş karardır. Aşağıdaki isimler ve kesin koordinatlar tasarım önerisidir; görsel denemede değiştirilebilir.

| Kademe | Puan | Önerilen ad | Kalede hedef bölge |
| --- | ---: | --- | --- |
| 1 | 20 | Ortaya | Kalecinin merkezine yakın, fakat kurala göre gol olan vuruş |
| 2 | 40 | Açığa | Merkezden biraz uzak |
| 3 | 60 | Köşeye | Belirgin yan bölge |
| 4 | 80 | Direk dibine | Direğe yakın, üst köşenin biraz altında |
| 5 | 100 | Doksana | Sağ veya sol üst köşe |

Sol/sağ seçiminin puanı değiştirmemesi öneriliyor. Aynı soru sürümü ve cevap aynı görsel tarafı üretebilir; böylece cihazlar arası tekrar gösterimde topun yönü değişmez. Kalecinin hareketi gol sonucunu görselleştirir; şans hesabı yapmaz.

Her soru mutlaka beş kademenin hepsinde cevap bulundurmak zorunda değil. Üç geçerli cevabı olan bir soruya sırf beş kademe dolsun diye sahte cevap veya yapay ayrım eklenmez. Birden çok cevap aynı en yüksek kademeyi paylaşabilir. Bu yayın kuralları inceleme sonrasında K33 kapsamında kabul edildi; her yayımlanan soruda en az bir 100 puanlık cevap bulunacak.

### Sürümleme ve düzeltme

`soru_sürümü`, `cevap_kümesi_sürümü` ve `puanlama_sürümü` günlük kayıtta sabitlenecek. Yeni editör değerlendirmesi yeni sürüm oluşturur. Oyuncunun tamamladığı tur eski sürümünü korur.

Gerçekten doğru bir cevabın unutulması ile editörün nadirlik fikrini değiştirmesi farklı olaylardır. İlki adalet düzeltmesi gerektirir; ikincisi gelecek yayınları etkilemelidir. K26 uyarınca kayıtlı cevaplar düzeltilmiş cevap kümesine göre bütün oyuncular için yeniden puanlanacaktır. Bölüm 12’deki düzeltme işlemi eski kayıtları silmeden yeni sonuç revizyonu oluşturur.

## 4 Soru havuzu ve kanıt sistemi

### Bu adımın içerik çıktısı

[35 soruluk inceleme havuzu](../research/SORU_HAVUZU_35.md), her soru için oyuncuya gösterilecek metni, geçerli cevapların tam kümesini, sınır koşullarını ve kaynakları içerir. [Yapılandırılmış karşılığı](../research/soru_havuzu_35.json) sonraki içerik aktarımının başlangıcıdır.

İlk 35 soruluk havuz **yayınlanmış içerik değildir**; tarihsel inceleme kaydı olarak korunur ve boş puanları değiştirilmez. 6 Kasım 2026 K44 talebiyle hazırlanan [50 soruluk havuz](../research/SORU_HAVUZU_50.md) ve [JSON karşılığı](../research/soru_havuzu_50.json), her soruda 16–75 cevap ve her cevaba editoryal nadirlik/puan içerir. 35 soru takım, 15 soru futbolcu cevaplıdır; yalnız 8 soru kadro üzerinedir. Altı eski soru yeniden kullanıldı; küçük cevaplı diğer eski sorular bu teslimin parçası değildir.

Bu yeni puanlar ölçülmüş popülerlik değildir. Her cevapta editoryal gerekçe ve güven belirtilir; araştırma paketi uygulamaya/yayın takvimine aktarılmış sayılmaz. Yakın dönem ve eşik varyantları aynı günlük beşliye konmaz. Kaynak erişimi ve veri tutarlılığı kontrol edildi; gerçek içerik eşleştiricisiyle aktarım/yayın kontrolü ayrıca uygulanır.

### Soru yazma standardı

- Tek doğru cevap zorunlu değildir; sorunun neyi istediği tek anlamlı olmalıdır. Oyuncu açıkça tanımlanan kümeden bir cevap verir.
- Dönem belirtilir: örneğin “2000–01 ile 2009–10 sezonları arasında, iki sınır dahil”.
- “Kadroda bulunmak”, “ilk 11 başlamak” ve “süre almak” birbirine karıştırılmaz.
- “Gol atmak” sorularında seri penaltılar ve kendi kalesine goller açıkça dışarıda tutulur; seri penaltı sorusu ayrıca adlandırılır.
- Transfer ve kulüp sorularında altyapı, rezerv takım, kiralık dönem ve resmî maç şartı açıkça belirtilir.
- Bir sonuç eşit paylaşılmışsa bütün hak sahipleri kabul edilir.
- K47 ile isim veya soyad birden çok geçerli kişiye uyarsa aynı eşleşme düzeyindeki en yüksek puanlı cevap seçilir; kabul edilen tam isim gösterilir.

### Kaynak kaydı

Her soru sürümünde kaynak URL’si, kaynağın adı/türü, incelenen bölüm, olay tarihi veya sezon, kontrol tarihi ve editör notu bulunacak. Geniş tarihçe sayfasındaki bir liste kullanılıyorsa sorunun tarih aralığı o listeden açık bir filtreyle üretilecek.

Futbolcu kapsamı için vatandaşlık veya millî temsil, kişinin adı ya da doğduğu şehirden çıkarılmayacak. Türkiye A millî takımında oynayan oyuncular resmî federasyon kaydıyla kapsamda olabilir. Başka millî takımda oynayan bir isim Türk vatandaşlığı üzerinden kapsama alınacaksa bunun için ayrıca güvenilir açık kaynak gerekir; özel kimlik belgesi toplanmaz.

### İçerik üretimi ve yönetim paneli

Panel; soru oluşturma, cevap ekleme, Türkçe/ASCII eşleşme önizlemesi, kaynak iliştirme, nadirlik gerekçesi, günlük beşli takvimi ve yayımlanacak sürüm özeti sunacak. “Taslak → doğrulandı → planlandı → yayımlandı → arşiv” durumları ayrı tutulacak.

Yayın öncesi kontroller: boş cevap kümesi, yinelenen cevap, çakışan kısa yazım, eksik kanıt, puansız cevap, geçmiş güne yanlışlıkla bağlanan yeni sürüm ve aynı güne birden çok günlük kayıt. Yayımlanmış nesne yerinde değiştirilmeyecek.

35 soru, beş soruluk turlar için matematiksel olarak yedi güne yeter; ancak ilişkili havuzları peş peşe kullanmamak kaliteyi artırır. Bu nedenle bu dosyadan doğrudan yedi günlük otomatik yayın takvimi çıkarılmıyor. Yayın öncesinde daha büyük bir içerik tamponu oluşturmak ayrıca öneriliyor; hedefi bölüm 17’de belirtiliyor.

## 5 Penaltı deneyimi ve sanat yönü

### Seçilen görsel yön

İlk tasarım için **gece stadında geçen, çizgisel ve hafif derinlikli 2D penaltı sahnesi** öneriyorum. Özgün kale, ağ, kaleci silueti, tribün katmanları ve top hareketi kullanılacak. Arayüz kartları spor yayını skor grafikleri kadar okunaklı, fakat bir takımın kimliğine bağlı olmayan bir yapıda olacak.

Önerilen renkler: koyu lacivert `#0B1420`, sıcak beyaz `#F3F4F6`, vurgu kırmızısı `#D72638`, nadirlik vurgusunda altın `#FFD166` ve yardımcı açık mavi `#53D6F4`. Kademe farkları yalnız renkle anlatılmayacak; isim ve puan birlikte gösterilecek.

Bu yön kullanıcının sanat seçimini bana bırakması kapsamında önerilmiştir. Sanat katmanı oyun kurallarından ayrılacak; daha sonra piksel, çizgi film veya başka bir üsluba geçmek için puanlama ve API yeniden yazılmayacak.

### Sahnenin teknik uygulaması

İlk sürüm için SVG + CSS + `requestAnimationFrame` yeterli bir başlangıç önerisi. Üç boyutlu motor, fizik sunucusu veya video akışı gerekmiyor. Topun bitiş konumu sunucunun döndürdüğü kademeden gelir; animasyon yalnız bu sonucu gösterir.

Oyun motoru; zaman, cevap ve puanı yönetir. Sahne bileşeni `gol`, `yanlış_deneme`, `süre_doldu` gibi olayları alır. Ses ve titreşim ayrı tercihlerdir. Hareket azaltma seçeneğinde sonuç kısa bir geçişle gösterilir; görsel gösterimin bitmesini beklemek cevabı kaydetmenin koşulu olmaz.

### Türk futbolu karakteri

Türkçe kısa eylemler kullanılacak: “Vur”, “Sonraki penaltı”, “Maç sonu”, “Bugünün sıralaması”, “Arşiv”, “Doksana!”. Stadyum dili, kırmızı-beyaz vurgular ve futbol hafızasına dayanan soru çeşitliliği atmosferi oluşturacak.

Kulüp bazlı taraftar marşları yerine özgün kısa tribün ve vuruş sesleri öneriliyor. Gerçek futbolcu portresi veya kulüp arması sahnenin teknik gereği olmayacak. Penaltının fiziksel uzaklığı gösterilecekse 11 metre yazılacak; puanlar metre veya mesafeye çevrilmeyecek. [IFAB saha ölçüleri](https://www.theifab.com/laws/latest/the-field-of-play/).

## 6 Ekranlar ve kullanıcı yolculukları

### Ekran haritası

| Ekran | İçerik ve eylemler |
| --- | --- |
| Ana sayfa | Doksana, İstanbul tarihli gün bilgisi, 5 soru/30 saniye açıklaması, oyuna giriş, hesap ve arşiv bağlantıları |
| Penaltı | Soru, süre, 5 ilerleme işareti, toplam puan, kale sahnesi, cevap alanı, vur düğmesi |
| Cevap sonucu | Kanonik isim, kademe, kazanılan puan, gol konumu, sıradaki soru |
| Maç sonu | Toplam/500, beş penaltının kale haritası, soru bazında sonuç, paylaşım, sonraki gün bilgisi |
| Günlük sıralama | Uygun resmî sonuçlar, kamuya açık takma ad, eşitlik gösterimi, tarih seçimi |
| Arşiv | Geçmiş günler, önceki sonuçlar, yeni antrenman turu, bugüne dönüş |
| Hesap | Google girişi, Türkçe karakterli takma ad, kayıtlı turlar, çıkış, hesap veri işlemleri |
| Yönetim | Soru/cevap/kanıt/nadirlik düzenleme, takvim, önizleme, doğrulama, yayın durumu ve işlem kaydı |

### Oyun durumları

```mermaid
stateDiagram-v2
    [*] --> Hazir
    Hazir --> Cevapliyor: Soruyu sunucuda başlat
    Cevapliyor --> Kontrol: Cevap gönder
    Kontrol --> Cevapliyor: Yanlış veya eksik isim
    Kontrol --> Gol: Doğru cevap
    Cevapliyor --> Sonuc: Süre doldu
    Kontrol --> Sonuc: Sunucuya göre geç kaldı
    Gol --> Sonuc: Kaydedilmiş golü göster
    Sonuc --> Cevapliyor: Sonraki soru
    Sonuc --> MacSonu: Beş soru tamamlandı
```

Yanlış deneme sırasında saat devam eder. Doğru cevap kaydedilince o sorunun saati biter. K53 ile sonuç sunumu tamamlanınca sonraki soru otomatik başlar; 30 saniye yine sunucunun başlatma işleminden itibaren işler. K24 uyarınca gece yarısı tur kapanır; kalan sorular 0 puandır.

### İlk sürüm kullanılabilirlik hedefleri

360 piksel genişlikte cevap alanı ve temel kontroller kırpılmayacak. Sanal klavye açıldığında kalan süre ve gönderim eylemi görünür kalacak. Enter ile gönderim, görünür klavye odağı, ekran okuyucuya metinsel sonuç ve ses kapatma bulunacak. Bildirimler yalnız renkle veya yalnız sesle anlaşılır olmayacak.

## 7 Tam yığın mimari ve alternatifler

### Önerilen bileşenler

| Katman | Öneri | Görevi |
| --- | --- | --- |
| Arayüz | React + TypeScript + Vite | Oyuncu ve yönetim ekranları; derlenmiş statik dağıtım |
| Görsel sahne | SVG, CSS, küçük animasyon modülü | Penaltı hedefi, top, kaleci ve sonuç haritası |
| İstemci veri yönetimi | Küçük oyun durum makinesi ve istek katmanı | Tek kaynaklı oyun durumu, tekrar gönderim ve bağlantı durumları |
| Sunucu | Hono + TypeScript, Cloudflare Workers | Aynı alan adında API, oturum, doğrulama ve erişim |
| Veritabanı | Supabase PostgreSQL | İlişkisel kayıt, işlem bütünlüğü, günlük sürümler ve puanlar |
| Kimlik | Supabase Auth, yalnız Google sağlayıcısı | OAuth kimliği ve hesap yaşam döngüsü |
| Veri erişimi | İlk aşamada Supabase HTTP/RPC; SQL migration’ları | Oyun işlemlerini tek veritabanı işlemiyle yürütmek |
| Statik dağıtım | Workers Static Assets | JS/CSS/font/özgün görselleri önbellekten sunmak |
| CI | GitHub Actions | Tür kontrolü, test, derleme, içerik kontrolü ve dağıtım |
| Gözlem | Sağlayıcı günlükleri ve uygulama ölçümleri | Hata, gecikme, kota ve maliyet takibi |

React SPA + Hono + Cloudflare Vite birlikte resmî olarak desteklenen bir kurulum yolu. Ayrı sunucu filosu yönetmeden tek depodan arayüz ve API yayımlamaya uygundur. [Cloudflare Hono rehberi](https://developers.cloudflare.com/workers/framework-guides/web-apps/more-web-frameworks/hono/).

### Önerilen depo düzeni

Tek depoda TypeScript çalışma alanları öneriliyor. Aşağıdaki yapı taslaktır; bu klasörlerde henüz uygulama oluşturulmadı.

```text
apps/web/                 oyuncu ve yönetim arayüzü, penaltı sahnesi
apps/api/                 Worker, Hono rotaları, oturum ve erişim
packages/contracts/       istek/yanıt tipleri, doğrulama şemaları
packages/game/            saf oyun durumları ve puan/konum sözleşmesi
supabase/migrations/      tablolar, indeksler, RLS ve atomik RPC'ler
tests/integration/        gerçek DB ile yetki, süre ve yarış testleri
tests/e2e/                tarayıcı kullanıcı akışları
research/                 kaynaklı içerik incelemesi; web paketine girmez
docs/                     kararlar, işletim ve içerik kuralları
.github/workflows/        CI ve kontrollü dağıtım
```

Arayüzdeki yönetim ekranı normal oyuncu API’sinden ayrı yetki denetimi gerektirir. Ortak paketler gizli cevap havuzunu içermez. Türkçe eşleme kuralları için tek otorite sunucudaki doğrulamadır; yönetim önizlemesi aynı kabul örnekleriyle karşılaştırılır. SQL ve TypeScript tarafında farklı normalleştirme sonuçları üreten iki bağımsız kural dizisi geliştirilmez.

Uygulama ortamları: yerel geliştirme, sentetik verili önizleme/test ve üretim. Her ortamın OAuth dönüş adresi, DB bağlantısı ve sırları ayrıdır. Üretim sırları GitHub/Worker secret yönetiminde tutulur; `.env.example` yalnız değişken adlarını ve güvenli açıklamaları içerir. DNS, TLS, Google izinli yönlendirmeleri ve hesap sahipliği yayın adımında kontrol edilir.

```mermaid
flowchart TD
    T[Tarayıcı: React ve penaltı sahnesi] --> S[Statik dosyalar: CDN]
    T --> A[Aynı alan adında Hono API]
    A --> O[Google OAuth: Supabase Auth]
    A --> V[PostgreSQL: oyun işlemleri ve içerik]
    V --> Y[Günlük sürümler ve cevaplar]
    V --> R[Turlar, soru durumları ve sonuçlar]
    V --> P[Sıralama ve toplulaştırılmış sayımlar]
    G[GitHub Actions] --> S
    G --> A
    G --> M[Sürümlü veritabanı değişiklikleri]
    M --> V
```

### Neden bu öneri

Oyun, aynı anda bütün oyuncuların birbirine bağlandığı bir gerçek zamanlı maç değil. Süre tarayıcıda görselleştirilip sunucuda denetlenebilir. Bu nedenle sürekli WebSocket, saniye başına veritabanı yazımı ve ayrı bir Redis servisi ilk ihtiyaçlar değil.

PostgreSQL; aynı cevabın iki cihazdan gönderilmesi, tek resmî tur, arşiv tekrarları, yayın sürümleri ve yönetici kayıtları için net benzersizlik ve işlem kuralları sağlar. Kimlik yönetimini mevcut bir hizmete bırakmak Google girişi ve hesap yaşam döngüsünde geliştirme işini azaltır.

Cloudflare tarafında uygulama sunucuları istekle ölçeklenebilir; bu, tek PostgreSQL örneğinin sınırsız yazma kapasitesine sahip olduğu anlamına gelmez. Veritabanı ölçümleri ve sorgular ayrı ölçekleme konusu olarak izlenecek.

### Alternatifler ve kararın durumu

| Alternatif | Güçlü tarafı | Bu proje için bedeli | Durum |
| --- | --- | --- | --- |
| Workers + Supabase | Hazır kimlik, PostgreSQL, yönetilen yedek ve taşınabilir SQL | Veritabanı için sabit ücret; iki sağlayıcı | Kabul edildi; bu mimariyle devam edilecek |
| Workers + D1 + Google OAuth çözümü | Daha düşük başlangıç tabanı; kullanım bazlı SQL | Ayrı kimlik/oturum çözümü; SQLite ve D1 sınırları; PostgreSQL’e geçiş ayrı çalışma | Düşük maliyet alternatifi |
| Vercel + Supabase | İyi dağıtım deneyimi ve mevcut eklenti seçeneği | Ek platform bedeli gündeme gelebilir; ticari kullanımda Hobby uygunluğu yok | Karşılaştırıldı, ana öneri değil |
| Tek VPS + PostgreSQL | Düşük sabit bedel ve tam kontrol | Sistem güncelleme, yedek, yüksek erişilebilirlik ve büyütme operasyonu | Kolay ölçekleme hedefi nedeniyle ikinci planda |

Vercel Hobby kişisel ve ticari olmayan kullanım için sınırlandırılıyor. Bu nedenle gelecekte gelir elde etme hedefi olan bir ürünün kalıcı ücretsiz üretim temeli olarak kabul edilmiyor. [Vercel plan açıklaması](https://vercel.com/docs/plans/hobby).

D1’in istek/satır ve depolama bazlı fiyatı avantaj sağlayabilir; düşük fiyat tek bir veritabanının sınırsız yazabileceği anlamına gelmez. Bu alternatif kabul edilirse şema ve oturum tasarımı PostgreSQL planından ayrı bir karar kaydıyla revize edilmeli. [D1 fiyatları](https://developers.cloudflare.com/d1/platform/pricing/).

### Bölge ve taşınabilirlik

Türkiye kullanıcıları için Avrupa bölgesinde bir PostgreSQL yerleşimi öneriliyor; sağlayıcının güncel bölgeleri ve gerçek ağ gecikmesi kurulum adımında ölçülecek. Bölge seçimi otomatik yapılmış kabul edilmiyor.

Standart SQL migration’ları, JSON içerik dışa aktarımı ve sağlayıcıya özel kodu ince bir erişim katmanında tutmak taşınmayı kolaylaştırır. Tamamen maliyetsiz veya anlık sağlayıcı değişikliği vaat edilmiyor. Kimlik ve geçmiş tur verisinin taşınması ayrıca planlanır.

## 8 Veri modeli ve değişmez kurallar

### Önerilen ana tablolar

| Tablo kavramı | Temel alanlar ve ilişki |
| --- | --- |
| Oyuncu | Opak kimlik, isteğe bağlı auth kullanıcı kimliği, oluşturulma zamanı; misafirden hesaba bağlanabilir |
| Profil | Kullanıcı kimliği, görünen takma ad, benzersiz ad anahtarı; e-posta kamuya açık değildir |
| Varlık | Futbolcu/kulüp/ülke, kanonik ad, tür ve editoryal kapsam kanıtı |
| Yazım biçimi | Varlık, normalize anahtar, kaynak/onay; tek anahtar birden çok varlığa işaret edebilir |
| Soru | Kalıcı kimlik, konu, editoryal durum |
| Soru sürümü | Kesin metin, kapsam, tarih sınırı, doğrulama durumu ve sürüm kimliği |
| Soru cevabı | Soru sürümü, varlık, kademe, puan, nadirlik gerekçesi/güveni |
| Kanıt | URL, kaynak, ilgili bölüm, kontrol tarihi; soru/cevap ilişkisi |
| Günlük yayın | İstanbul takvim tarihi, açılış/kapanış zamanları, durum ve puanlama sürümü |
| Günün soruları | Günlük yayın, 1–5 sıra, sabit soru sürümü |
| Tur | Oyuncu, günlük yayın, resmî/antrenman türü, durum, toplam ve bitiş |
| Tur sorusu | Tur, sıra, başlangıç, son zaman, nihai cevap/kademe/puan, sürüm sayacı |
| Gönderim | İstek kimliği, tur sorusu, normalize girdi veya varlık, sunucu zamanı ve sonuç |
| Günlük özet | Puan kovaları ve toplam uygun tur sayısı; tekrar tamamlamayla artmaz |
| İçerik düzeltmesi / sonuç revizyonu | Gerekçe ve kanıt, eski/yeni cevap sürümü, önceki/yeni sonuç, yeniden hesaplama durumu ve yetkili |
| Yönetim işlem kaydı | Yetkili, değişiklik türü, önceki/yeni sürüm ve zaman |

Bu tablo listesi uygulama şemasının önerisidir; henüz çalıştırılmış SQL değildir. Arşiv sınırsız tekrar için ayrı antrenman turları oluşturur. Aynı güne ait resmî tur benzersizliği antrenmanları engellemeyecek.

### Veritabanıyla korunacak kurallar

1. Bir oyuncunun bir günlük yayın için en fazla bir resmî turu olabilir. Kısmi benzersiz indeks bu koşulu yalnız resmî turlara uygular.
2. Her günlük yayının tam beş, sıraları benzersiz sorusu olur.
3. Her soru cevabının kademesi 1–5 ve puanı bu kademenin kabul edilmiş sabit eşlemesidir.
4. Bir tur sorusu normal oyunda en fazla bir nihai sonuca geçebilir. K26 kapsamındaki yetkili toplu düzeltme, eski sonucu koruyan yeni bir revizyon oluşturabilir.
5. Aynı gönderim kimliği yeniden işlenince ikinci bir etki yaratmaz.
6. Resmî tur toplamı 0–500 aralığında ve 20’nin katıdır.
7. Yayınlanmış günlük kayıt eski soru sürümlerine bağlı kalır.
8. Antrenman sonucu resmî sıralama veya günlük başarı kaydını değiştiremez.

### Türler ve indeksler

Olay zamanları UTC saklayan `timestamptz`; günlük kimlik için `date`; puanlar tam sayı; isimler `text` olarak tasarlanacak. Opak dış kimliklerde UUID, iç referanslarda uygun birincil anahtar kullanılacak. Değişebilen durumlar kontrollü değer kümesiyle sınırlandırılacak.

Sık erişimler için indeksler: `(oyuncu, gün)` resmî benzersizliği; `(tur, sıra)`; `(soru_sürümü, normalize_yazım)` eşleştirmesi; `(gün, puan DESC)` uygun sonuçlar; `(oyuncu, bitiş DESC)` geçmiş. Yabancı anahtarların ihtiyaç duyduğu indeksler ayrıca tanımlanacak. Bütün veriyi JSON sütunlarına yerleştirmek yerine temel ilişkiler normalize tutulacak.

### İşlem bütünlüğü

Cevap kontrolü, son zaman kontrolü, nihai sonuca geçiş ve puan etkisi tek PostgreSQL işlemi içinde yürütülecek. Birden fazla HTTP çağrısında önce kontrol edip sonra bağımsız güncelleme yapmak eşzamanlı iki cevaba açık bir aralık bırakır.

İlk öneri SQL fonksiyonlarını RPC üzerinden çağırmak; böylece her kritik işlem tek veritabanı gidiş-dönüşünde tamamlanabilir. Fonksiyon yetkileri varsayılan herkese açık durumda bırakılmayacak. Ayrıcalıklı fonksiyonlarda açık yetki, sahiplik denetimi ve güvenli `search_path` gerekir. [Supabase fonksiyon güvenliği](https://supabase.com/docs/guides/database/functions).

## 9 API ve oyun işlemleri

### Önerilen HTTP sözleşmesi

Yol adları teknik sözleşme önerisidir; oyuncuya gösterilen metinler Türkçe olacak.

| Uç nokta | İşlev ve önemli kısıt |
| --- | --- |
| `GET /api/gun/bugun` | Gün kimliği, soru sayısı ve yayın sürümü; cevap listesi/puan anahtarı içermez. Soru metni yalnız ilgili başlangıç akışında döndürülür. |
| `POST /api/turlar` | Bugünün tek resmî turunu oluşturur veya mevcut turu döndürür |
| `GET /api/turlar/:id` | Yalnız sahibine, devam için gerekli durum ve son zamanlar |
| `POST /api/turlar/:id/sorular/:sira/baslat` | İlk çağrıda soru metni ve en fazla 30 saniyelik pencere açar; günlük kapanışta kesilir. Tekrar aynı pencereyi döndürür. |
| `POST /api/turlar/:id/cevaplar` | Girdi ve tekil istek kimliği; sunucu kanonik cevap, sonuç ve puan döndürür |
| `POST /api/turlar/:id/sorular/:sira/bitir` | Süre dolmuş soruyu sıfırla bitirir; sunucu saati dolmamışsa erken sıfır sonucu yazmaz |
| `GET /api/turlar/:id/sonuc` | Kaydedilmiş beş sonuç ve toplam; tamamlanmamış turun gelecekteki cevaplarını açmaz |
| `GET /api/siralama?gun=...` | Kamuya açık sınırlı ve önbelleklenebilir görünüm; özel alan içermez |
| `GET /api/arsiv` | Girişli kullanıcı için geçmiş günlük yayınlar |
| `POST /api/arsiv/:gun/turlar` | Yeni antrenman turu; resmî tur benzersizliğinden ayrıdır |
| `GET /api/hesap` | Oturum ve profilin kullanıcıya ait görünümü |
| `POST /api/auth/google` / callback | Google OAuth başlangıcı ve sunucuda doğrulanan dönüş |
| `POST /api/auth/cikis` | Oturumu güvenli biçimde kapatır |
| `/api/yonetim/...` | Rol denetimli soru, kanıt, takvim ve yayın işlemleri |

### Bir cevap gönderildiğinde

1. Oturumdan oyuncu kimliği çözülür; istemcinin yazdığı kullanıcı kimliğine güvenilmez.
2. Boyut, tür, istek kimliği, köken ve hız sınırı denetlenir.
3. Aktif tur sorusu kilitlenir; önceki nihai sonuç varsa aynı sonuç döndürülür.
4. İşlem sırasında güncel sunucu zamanı alınır; kayıtlı son zamanla karşılaştırılır.
5. Normalize girdi, o soru sürümünün kabul edilmiş yazım ve varlıklarıyla eşleştirilir.
6. Yanlış cevap soru süresini sıfırlamaz. Doğru cevap nihai gol ve sabit puanı atomik kaydeder.
7. Beş soru tamamlanmışsa tur toplamı sunucuda türetilir ve resmî özet bir kez güncellenir.
8. İstemci, kaydedilmiş sonucu animasyonda gösterir.

### Bağlantı ve yarış durumları

Gönderimin cevabı ağda kaybolursa aynı istek kimliğiyle tekrar denenir; sistem yeni puan eklemek yerine önceki sonucu döndürür. Yanıtlar sıra numarası taşır; gecikmiş bir yanlış cevap animasyonu daha yeni doğru cevabın üstüne yazamaz.

Yeni soruya geçiş, önceki sorunun sunucuda kapanmasına bağlıdır. İki sekmeden veya iki cihazdan aynı anda başlatma yeni bir 30 saniye oluşturmaz. Cihazın saatini değiştirmek görüntüyü etkileyebilse bile sunucunun kabul zamanını değiştirmez.

K34 uyarınca ek ağ toleransı yoktur. Atomik cevap işleminde satır kilidinden sonra alınan güncel DB saati, kayıtlı son zamandan küçükse gönderim süre bakımından geçerlidir; eşit veya sonraysa reddedilir. İstemcinin “zamanında gönderdim” beyanı bu sınırı değiştirmez. Ağ/DB gecikmesi prototipte ölçülür; 30 saniyelik kural sessizce uzatılmaz.

## 10 Türkçe cevap eşleştirme

### Normalize etme zinciri

Görünen metin korunacak; karşılaştırma için ayrı bir anahtar üretilecek. Önerilen zincir: Unicode normalleştirme, boşluk düzenleme, Türkçe büyük/küçük harf ve nokta birleşimlerini ele alma, `ş/s`, `ğ/g`, `ç/c`, `ö/o`, `ü/u`, `ı/i` eşlemesi, onaylı noktalama farklarını sadeleştirme ve kayıtlı alias araması.

`I`, `İ`, `ı`, `i` ile birleşik nokta karakterinin farklı kodlanışları ayrı test edilecek. Yalnız İngilizce `toLowerCase()` çağrısına güvenilmeyecek. Gösterimde “İlhan Mansız” gibi doğru ad korunacak.

| Örnek girdiler | Aynı hedef |
| --- | --- |
| `İlhan Mansız`, `Ilhan Mansiz`, `ILHAN MANSIZ` | İlhan Mansız |
| `Rüştü Reçber`, `Rustu Recber` | Rüştü Reçber |
| `Oğuzhan Özyakup`, `Oguzhan Ozyakup` | Oğuzhan Özyakup |
| `Başakşehir`, `Basaksehir`, onaylı eski sponsorlu adlar | İlgili tek kulüp kimliği |

### Kısa ad ve yabancı isimler

K47 ile anlamlı kısa adlar kabul edilir. “Arda” iki geçerli cevaba uyuyorsa en yüksek puanlısı seçilir; “Arda Turan” tam doğru yazıldığında bu cevap önceliklidir. Spor/sportif/faaliyetler gibi genel kelimeler tek başına kabul edilmez. Kısa adlar cevap bazında otomatik üretilir veya elle tanımlanır.

“Alex”, “Fernandão”, “Vágner Love”, “Kazım Kazım”, “Colin Kazım-Richards” ve kulüp kısaltmaları normalize ad ve kayıtlı alias'larla ele alınır. K47 uyarınca aynı düzeyde birden fazla cevap varsa en yüksek puan seçilir; eşitlik sabit kuralla çözülür.

K47 ile tam eşleşme ve kısa adlardan sonra kontrollü yazım toleransı kullanılır: girdi/hedefin kısası 4–7 karakterde 1, her ikisi 8+ karakterde 2 hata. Üç harf ve altında, yıllarda ve değişen sayısal bölümlerde tolerans yoktur. Oyun ve önizleme aynı sunucu fonksiyonunu kullanır; dil modeli kullanılmaz. Geçmiş istekler/puanlar yeni kuralla yeniden yorumlanmaz. [Teknik kurallar](ESNEK_ESLESTIRME.md).

## 11 Giriş, misafir oyunu ve cihazlar arası senkronizasyon

### Google girişi

Supabase Auth Google sağlayıcısı, sunucu tarafında OAuth/PKCE akışıyla kullanılacak. Yönlendirme adresleri izinli listeyle sınırlanacak; `state`, kod doğrulayıcı ve güvenli dönüş yolu korunacak. Yalnız kimlik için gerekli profil/e-posta kapsamları kullanılacak; Gmail veya Drive erişimi istenmeyecek.

Önerilen oturum modeli aynı alan adında backend üzerinden `HttpOnly`, `Secure`, uygun `SameSite` çerezleri kullanır. Tarayıcıya refresh token yazan bir `localStorage` mimarisi önerilmiyor. Tarayıcı Supabase’e doğrudan özel oyun işlemi göndermeyecek; Google akışını ve token yenilemeyi backend yönetecek. Bu, tarayıcı istemcisi bekleyen standart SSR örneğinin aynen kopyalanması değildir; oturum prototipinde doğrulanacak ayrı bir seçimdir. [Supabase Google sağlayıcısı](https://supabase.com/docs/guides/auth/social-sign-in/auth-google).

### Misafir kimliği

Misafir, tahmin edilemeyen opak bir sunucu kimliğiyle ilişkilendirilecek. Veritabanındaki resmî tur bu kimliğe bağlanacak; istemcideki değiştirilebilir “oynadım” bayrağına bağlı kalmayacak.

Misafir kimliğini Supabase anonim hesabı açarak üretmek zorunlu değil. Ayrı oyun oyuncusu kaydı, her misafiri auth kullanıcısı olarak saymadan süre/puan denetimi sağlayabilir.

**Sınır:** Giriş yapmadan oynayan kişinin çerez silmesini veya başka tarayıcı açmasını “aynı gerçek kişi” olarak kesin tespit etmek mümkün değildir. İlk sürümde tek resmî tur kuralı misafir tarayıcı kimliği ve girişli hesap düzeyinde korunabilir. K27 doğrultusunda kamu sıralaması Google hesabı ve takma ad gerektirir; bu da aynı kişinin birden çok Google hesabını kesin engelleyen bir gerçek kişi doğrulaması değildir.

### Misafirden hesaba geçiş

Google girişi sonrasında mevcut misafir turunun hesaba bağlanması atomik yapılacak. K28 uyarınca hesabın o gün zaten resmî turu varsa hesaptaki mevcut tur korunur; misafir puanıyla değiştirilmez veya birleştirilmez. Hesapta resmî tur yoksa misafir turu bağlanabilir. Sahibi bilinmeyen bir turu yalnız kimliği tahmin ederek sahiplenmek mümkün olmayacak.

### Cihazlar arası devam

Girişli oyuncunun diğer cihazı güncel tur ve soru durumunu backend’den alır. Başlamış sorunun son zamanı aynıdır. Tamamlanan bir sorunun gol animasyonu yeniden gösterilebilir; puanı yeniden yazılmaz. Yerel depolama yalnız ses tercihi, son görünüm veya bağlantı koptuğunda yardımcı önbellek için kullanılabilir; resmî sonuç kaynağı değildir.

## 12 Günlük yayın, arşiv ve sıralama

### İstanbul tarihine göre günlük yayın

Günün kimliği sunucuda `Europe/Istanbul` takvim tarihinden üretilir. Açılış/kapanış zamanları UTC olay zamanları olarak saklanır. Kodun içine sabit `UTC+3` veya 86.400.000 milisaniyelik bir epoch dizisi gömmek yerine isimli saat dilimi kullanılacak.

Önceden planlanmış günlük yayın, zamanı geldiğinde sorguyla erişilebilir hale gelecek. Gece yarısı çalışan tek bir cron’un başarısı oyunun açılmasının koşulu olmayacak. Zamanlanmış görevler sonraki günlerin hazır olup olmadığını ve kapanan günlerin özetini kontrol edebilir.

Eksik gün için sessizce rastgele soru seçmek veya önceki günü bugünün yeni oyunu gibi sunmak önerilmiyor. Kontrollü bir Türkçe durum ekranı ve yönetici uyarısı kullanılacak. İçerik tamponu bu riski azaltır.

Oyuncu ilk soruyu kendi başlatır; K53 ile sonrakiler sonuç sunumundan sonra otomatik açılır. Başlamış sorunun etkin son zamanı `min(soru başlangıcı + 30 saniye, günlük kapanış)` olur. Örneğin 23.59.50’de başlayan soruya gün kapanana kadar 10 saniye kalır; bu durum başlamadan önce açıkça gösterilecek. 00.00’da aktif veya henüz başlanmamış kalan sorular 0 puanla kapanır. Yeni gün, eski turun ek süresi olarak kullanılmaz. Kapanışın uygulanması cron beklemez; her işlem sunucu zamanını kontrol eder. Eski turun tamamlanma kaydı ilk sonraki okuma veya arka plan uzlaştırmasıyla güvenli biçimde kesinleştirilir.

### İçerik hatasında toplu yeniden puanlama

K26 doğrultusunda düzeltme, yeni bir kanıtlı cevap kümesi revizyonu ve gerekçesiyle açılır. Önceki soru/puan sürümü ve özgün sonuç korunur. Etkilenen resmî turlar için yeni sonuç revizyonu hesaplanır; toplamlar ve günlük sıralama aynı düzeltme sürümüne geçirilir. Kullanıcı düzeltme bildirimini ve güncel puanını görür. Daha önce paylaşılmış indirilen görseller kendiliğinden değişmez; sonuç sayfası güncel revizyonu gösterir.

Bu iş için kabul edilmeyen cevapların da sunucu alım zamanı ve normalize edilmiş girdi anahtarı gerekir. Bunlar genel uygulama loglarına yazılmaz; erişimi sınırlı oyun gönderim kayıtlarında saklanır. K29 uyarınca süre içinde kaydedilmiş gönderimler kronolojik değerlendirilir ve düzeltilmiş kümeye göre ilk geçerli cevap sayılır; geçerli gönderim yoksa sonuç 0’dır. Yeni deneme hakkı verilmeyecek. Oyuncunun hiç göndermediği alternatif cevabı sonradan yeniden kurmak mümkün değildir. Sonradan değişen editör popülerlik kanaati bu istisnayı tetiklemez.

Yeniden hesaplama iki kez çalıştırıldığında ikinci puan artışı üretmeyecek. Önce kontrol raporu çıkarılır; küçük başlangıç hacminde tek transaction ile, büyüdüğünde sürümlü hazırlama ve tek yayın geçişiyle liste tutarlılığı korunabilir. Hesap silinmiş veya saklama süresi dolmuşsa yeniden hesaplanabilecek verinin sınırı kullanıcıya açıklanır; saklama penceresi Ö08’e bağlıdır.

### Arşiv tekrarları

Her yeniden oyun ayrı bir antrenman turudur. Tarihsel soru ve puan sürümü korunur. “Son deneme”, “en iyi antrenman” ve varsa o günün resmî sonucu birbirine karıştırılmaz. Arşiv, biten günlerden oluşur; henüz açılmamış günlük yayınlara hesap sahibi de erişemez.

K39 uyarınca antrenman tur ayrıntıları ve yarım turlar şimdilik korunur. Kullanıcıya gösterilecek en iyi/son özetler hesap ömrünce kalır; normalize gönderimler K35 uyarınca 30 gün saklanır. K40 uyarınca hesaba bağlanmamış misafir verisi son etkinlikten 30 gün sonra temizlenir.

### Sıralama ve karşılaştırma

K27 uyarınca Google ile giriş yapmış ve kamuya açık takma adı olan hesaplar sıralamaya girer; misafir kendi sonucunu görür ve giriş yaparak K28 sınırları içinde resmî turunu bağlayabilir. Aynı puana aynı sıra verilir; hız veya gizli saat avantajı eşitliği bozmaz.

Sunucu sıralamaya istemcinin gönderdiği toplamı eklemez. Tamamlanmış resmî turun beş sonucundan hesaplar. Günlük toplamlar 0–500 arasında 20’nin katları olduğundan yalnız 26 olası toplam vardır. Bu, puan dağılımını küçük bir günlük sayaç tablosuyla saklamayı mümkün kılar; büyük veri taraması yapmadan basit yüzdelik karşılaştırmalar üretilebilir.

Özetin güncellenmesi turu tamamlama işlemiyle tutarlı olacak; aynı turun ikinci tamamlanma çağrısı sayacı ikinci kez artırmayacak. Bu küçük tablo yoğun trafikte sıcak yazma noktası olursa ölçüm sonrası bölünmüş sayaç veya kuyruklu toplulaştırma eklenebilir. İlk günden dağıtık sayaç altyapısı zorunlu değil.

K36/K38 uyarınca ilk liste en fazla 50 sonuç ve kullanıcının kendi sırasıdır. Eşit puana aynı sıra verilir (1, 1, 3); eşit puanlı satırlar yalnız görünüm için takma ad anahtarına göre alfabetik dizilir. Kamu listesi kısa süreli önbelleklenebilir; oyuncunun kendi kayıtları özel ve önbellek dışı kalır.

### Paylaşım

Tarayıcıda oluşturulan 1080×1920 sonuç görseli ve kısa metin paylaşımı öneriliyor. Beş vuruşun renk/bölge özeti, toplam/500, gün ve Doksana adresi bulunur. Aynı gün başkalarının oyununu bozmamak için gerçek cevap isimleri görselde verilmez.

Yerel paylaşım desteklenmezse PNG indirme ve metin kopyalama yolları olur. Kullanıcı bir sosyal hesaba bağlanmak zorunda kalmaz. Tarih, görsel oluşturma anından değil oynanan İstanbul gününden alınır.

## 13 Altyapı maliyeti ve büyüme yolu

### Kabul edilen beta ve genel yayın aşamaları

**K43 ile kapalı beta kaldırıldı. Mevcut kaynaklar Workers Free + Supabase Free; ücretli genel yayın için Workers Paid + bir Supabase Pro projesi ve bütçe kontrolü korunur.** Aşağıdaki ücretli maliyet hesabı kapalı betanın değil genel yayın ortamının tabanıdır. Workers taban bedeli aylık 5 ABD doları, Supabase Pro başlangıcı 25 ABD dolarıdır. Supabase Pro’nun ilk Micro projesindeki compute kredisi nedeniyle bu senaryoda ayrıca ikinci bir 10 dolar eklemiyorum. Ödeme ekranında proje boyutu, ek hizmetler ve güncel fiyatlar yeniden kontrol edilecek. [Workers fiyatları](https://developers.cloudflare.com/workers/platform/pricing/), [Supabase fiyatları](https://supabase.com/pricing).

| Kalem | Aylık başlangıç | Amaç |
| --- | ---: | --- |
| Workers Paid | 5 USD | API, statik uygulama dağıtımı, başlangıç istek/CPU kotası |
| Supabase Pro, tek Micro proje | 25 USD | PostgreSQL, Google Auth, yönetilen günlük yedek |
| Toplam taban | **30 USD** | Kullanım aşımı ve ek hizmetler hariç |
| Alan adı | Ayrı | Kullanıcının bütçe tanımına göre bu hesabın dışında |

5 Kasım 2026 tarihli e-Devlet döviz satış değeri olan **1 USD = 50,0489 TL** ile 30 USD yaklaşık **1.501 TL** eder. Bu, kartın kuru veya vergi dahil kesin fatura değildir. 2.000 TL üst sınırına kadar yaklaşık 499 TL nominal boşluk kalır; satın alma gününde vergi, kur ve zorunlu ek kalemlerle toplam yeniden hesaplanır. [e-Devlet döviz kurları](https://turkiye.gov.tr/doviz-kurlari).

Pro’nun günlük yedeklerinin saklama penceresi fiyat sayfasında 7 gün olarak belirtiliyor. Ücretsiz planda otomatik yedek ve hareketsizliğe karşı aynı üretim koşulları yok. Bu nedenle ücretsiz Supabase’i inceleme/beta seçeneği olarak değerlendirmek, üretim bütçesinde yedeği baştan hesaba katmak daha uygun. İkinci ücretli proje/staging, PITR, özel alan adlı Auth veya başka ek ürün bu 30 dolara dahil kabul edilmiyor. [Supabase plan ayrıntıları](https://supabase.com/pricing).

### Daha ucuz alternatifler

| Seçenek | Taban | Karşılığında alınan sınır |
| --- | ---: | --- |
| Workers Free + Supabase Free | 0 USD | 3 kişilik kapalı beta için kabul edildi; ücretsiz istek/CPU/DB sınırları, hareketsizlik ve yedek sorumluluğu gözetilecek. Genel yayından önce Workers Paid + Supabase Pro’ya yükseltilecek. |
| Workers Free + Supabase Pro | 25 USD | Yönetilen DB yedeği; Worker ücretsiz günlük ve işlem CPU sınırları sürer |
| **Workers Paid + Supabase Pro** | **30 USD** | Genel yayından önce geçilecek kabul edilmiş üretim planı; daha rahat API bütçesi ve yönetilen DB |

Ücretsiz Worker kotası günlük 100 bin dinamik istek ve ücretsiz invocation başına 10 ms CPU gibi sınırlar içerir. Statik varlık istekleri ayrı ücretsiz modele sahiptir. Bunlar kullanıcı sayısı garantisi değildir. Ücretsiz planı seçmek bir ürün kararını değiştirmez; yük testi ve hizmet sınırlarına göre değerlendirilir. [Workers fiyatlandırması](https://developers.cloudflare.com/workers/platform/pricing/), [statik varlıkların ücretlendirilmesi](https://developers.cloudflare.com/workers/static-assets/billing-and-limitations/).

### Kullanım hesabı: tahmin varsayımlarını görünür tutmak

Aşağıdaki tablo ölçüm değildir. Her günlük oyuncunun bir tur oynadığı, tur başına **20 dinamik API isteği** üretildiği ve her isteğin **ortalama 5 ms Worker CPU** tükettiği örnek modeldir. 20 istek; beş soru başlangıcı, soru başına ortalama iki cevap denemesi ve tur/sonuç/liste çağrıları için yuvarlatılmış bir girdidir. Gerçek prototipte ölçülecek. Beklenen 100 günlük aktif oyuncu kullanıcı kararındandır; diğer satırlar büyüme senaryosudur.

| Günlük aktif | 30 günde dinamik istek | Model CPU | Yalnız Workers Paid örnek bedeli |
| ---: | ---: | ---: | ---: |
| 100 | 60.000 | 300.000 ms | 5 USD |
| 1.000 | 600.000 | 3.000.000 ms | 5 USD |
| 10.000 | 6.000.000 | 30.000.000 ms | 5 USD |
| 100.000 | 60.000.000 | 300.000.000 ms | 25,40 USD |

Hesap: ücretli tabana dahil 10 milyon istek ve 30 milyon CPU-ms sonrasında, milyon istek başına 0,30 USD ve milyon CPU-ms başına 0,02 USD kullanıldı. Son satır: `5 + 50×0,30 + 270×0,02`. Veritabanı compute, depolama, Auth MAU, dışa veri transferi, gözlemleme ve kötüye kullanım bu Worker hesabının dışında. **Bu tablo 100 bin oyuncunun Supabase’te 25 dolara çalışacağını söylemez.** DB darboğazı ayrıca ölçülür. [Workers ücret birimleri](https://developers.cloudflare.com/workers/platform/pricing/).

Günlük aktif ile aylık aktif aynı değildir. Her gün aynı 100 kişi ile her gün farklı 100 kişinin Auth yükü farklıdır. Misafir oyun kimliklerini ayrı saklamak Auth maliyetini azaltabilir; gerçek Google oturumları sağlayıcının MAU hesabına tabidir.

### Büyürken değişecekler

1. **100 günlük oyuncu:** tek DB, indeksli sorgular, tek cevap RPC’si, statik varlık önbelleği. İlk hedef basit işletimdir.
2. **1.000–10.000 günlük oyuncu:** cevap süreleri, DB bağlantı/CPU, kilit beklemeleri, yazma yükü ve egress ölçülür. Sıralama kısa süre önbelleklenir; kamu özetleri özel oturumlardan ayrılır. Gerekirse DB compute planı büyütülür.
3. **Daha yüksek veya ani trafik:** sıcak sayaçlar, pahalı sorgular ve kötüye kullanım ayrı ayrı düzeltilir. Kuyruk, okuma kopyası veya bağlantı havuzu ancak gözlenen darboğaz gerektiriyorsa eklenir. Ölçüm olmadan “serverless, dolayısıyla sınırsız” kabulü yapılmaz.
4. **Sağlayıcı değiştirme:** PostgreSQL migration’ları ve dışa aktarma korunur; Auth kullanıcı geçişi ve OAuth yönlendirmesi ayrı geçiş işi sayılır. Uygulama alan modeli sağlayıcı SDK’sından ayrılır.

Cloudflare’de statik dosyalar için gereksiz Worker çalıştırılmaması, her tuşta sunucu sorgulanmaması, WebSocket yerine olay bazlı istekler ve cevap için tek atomik DB işlemi başlangıç maliyetini düşürür. Video ve büyük ses dosyaları ilk sürüme gerekmez.

### Harcama denetimi

Öneri: sağlayıcı kullanımı ve fatura tahmini için bütçenin %60 / %80 / %95 noktalarında uyarı; Worker işlem başına CPU sınırı; yönetim ve cevap API’lerinde sınırlama; beklenmedik trafikte antrenman gibi ikincil işleri kısabilecek ayar. Supabase spend cap bütün ek ürünleri kapsayan evrensel bir sert tavan değildir. Cloudflare CPU sınırı da toplam faturaya mutlak tavan sağlamaz. Harcama önlemleri satın alınan ürün özelinde doğrulanacak.

Cloudflare log ücretlerinde 1 Aralık 2026 için duyurulan değişiklik ilk ayı etkileyebilir; tam istek gövdelerini kaydetmeden örneklenmiş operasyon logları kullanılacak ve güncel fiyat dağıtımdan önce tekrar okunacak. [Workers fiyat sayfası](https://developers.cloudflare.com/workers/platform/pricing/).

## 14 Güvenlik, kişisel veri ve işletim

### Yetki sınırları

- Oyun sahibi sunucuda oturumdan çıkarılır; istek gövdesindeki `player_id` kimlik kanıtı sayılmaz.
- Süre, geçerli cevap, nadirlik ve toplam sunucuda hesaplanır. Gelecek soruların cevapları JS paketine veya başlangıç JSON’una konulmaz.
- Yönetici rolü sunucu kayıtlarından kontrol edilir; yalnız arayüzde düğmeyi gizlemek yeterli değildir. Rol değişikliği ve yayın işlemleri audit kaydına girer.
- RLS ve fonksiyon izinleri migration ile açıkça tanımlanır. Ayrıcalıklı DB anahtarı tarayıcıya gönderilmez. Ayrıcalıklı backend bağlantısı kullanılırsa her RPC’nin sahiplik kontrolü yine zorunludur.
- RPC’lerde varsayılan çalıştırma izinleri daraltılır; gerekirse `security definer` için sabit `search_path`, kontrollü sahip ve açık giriş doğrulaması uygulanır. [Supabase DB fonksiyonları](https://supabase.com/docs/guides/database/functions), [RLS](https://supabase.com/docs/guides/database/postgres/row-level-security).

### Web ve kötüye kullanım

Çerezli yazma istekleri için Origin/CSRF denetimi, yalnız gereken CORS izinleri, CSP, güvenli metin gösterimi ve sınırlandırılmış girdi uzunluğu planlanıyor. Takma ad HTML olarak yorumlanmaz. API hata çıktıları cevap listesi, SQL veya anahtar içermez.

Rate limit hesap/misafir ve ağ düzeylerini birlikte ele alır; ortak ağdaki bütün kullanıcıları tek kişilik limite sıkıştırmaz. Yanlış cevap hakkını ürün kuralına aykırı sınırlamamak için normal insan yazımını kapsayan eşik yük testinde seçilir. Çok yüksek otomatik denemeler ve login saldırıları daha sıkı sınırlandırılır. IP adresinden tek başına kişi kimliği türetilmez.

### Kişisel veri yaşam döngüsü

Google’dan gerekli kimlik bilgileri, hesap/tur bağlantısı ve tercihler tutulur. Kamuya açık listede e-posta veya Google kimliği gösterilmez. E-posta adresi varsayılan takma ad yapılmaz. Yanlış cevap metinleri kişisel veri içerebilir; analiz için süresiz tutulmaz. K26’daki düzeltmenin yapılabilmesi için gereken normalize gönderim anahtarları erişimi sınırlı tabloda K35 uyarınca 30 gün saklanır; ham istek gövdesi operasyon loglarına yazılmaz.

K35’te kabul edilen saklama sürelerine göre şema ve silme görevleri kurulacak. Hesap silme, Auth sağlayıcısı ve uygulama tablolarında tutarlı yürütülmeli; anonim toplu istatistik ile silinecek kişisel kayıt ayrılmalı. Yedeklerin saklama penceresi ve silme sonrası geri yükleme prosedürü belgelenmeli.

KVKK aydınlatma metni, veri sorumlusu kimliği, amaçlar, başvurular ve seçilen sağlayıcıların yurt dışı veri aktarımı koşulları **yayından önce değerlendirilmesi gereken işlerdir**. Bu plan hukuki uygunluk tespiti değildir. Avrupa bölgesi seçimi tek başına Türkiye içi saklama veya hukuki uygunluk anlamına gelmez. İlk sürümde reklam/izleme SDK’sı önerilmiyor; ölçüm için gerekli en küçük ürün olayları kullanılabilir. Hukuki metinler hazırlanırken güncel resmî kaynaklarla ayrı doğrulama yapılacak. [KVKK — yurt dışına aktarım rehberi](https://www.kvkk.gov.tr/Icerik/8143/Kisisel-Verilerin-Yurt-Disina-Aktarilmasi-Rehberi).

### Yedek, gözlem ve olay yönetimi

Önerilen başlangıç hedefleri: DB yedeğine ek geri yükleme tatbikatı; günlük yedek kullanılıyorsa en kötü durumda bir güne yaklaşabilecek veri kaybı riskinin açık kabulü; belgelenmiş geri alma ve içerik durdurma prosedürü. Bunlar sağlayıcının kesintisizlik garantisi değildir. Daha kısa veri kaybı hedefi istenirse ek maliyetli PITR ayrıca değerlendirilir.

İzlenecek metrikler: cevap API hata oranı ve p95 yanıtı, DB RPC gecikmesi/kilit beklemesi, OAuth hataları, günlük tamamlanma oranı, içerik tamponu, DB büyümesi, faturalanan kullanım. Alarm metinlerine cevap veya token eklenmez. Günlük sorular hazır değilse, puan yazımı başarısızsa veya hata oranı artıyorsa operatöre anlamlı uyarı gider.

## 15 Test ve sürekli dağıtım planı

Testler görsel ayrıntıları kopyalamaktan çok puan adaletini ve veri bütünlüğünü koruyacak. Aşağıdaki araçlar öneridir: TypeScript için Vitest, gerçek PostgreSQL üzerinde entegrasyon testleri ve tarayıcı akışları için Playwright. Paket sürümleri uygulamaya başlanırken desteklenen güncel sürümlerden seçilip lockfile’a sabitlenecek. [Vitest](https://vitest.dev/guide/), [Playwright](https://playwright.dev/docs/intro).

| Katman | Kritik doğrulama |
| --- | --- |
| Cevap eşleme | Türkçe/ASCII eşleşmesi, Unicode birleşimleri, yabancı ad alias’ları, aynı kısa ada sahip iki oyuncunun ayrılması |
| Oyun alan mantığı | 5 soru, 30 saniye, 5 kademe, 500 üst sınır, yanlış sonrası doğru, süre dolunca cevap reddi |
| Gerçek DB işlemi | Aynı cevabın tekrar gönderilmesi, iki cihazın eşzamanlı cevabı, tek resmî tur benzersizliği, guest claim çatışması |
| Zaman | İstanbul gece yarısı, yanlış cihaz saati, açık sekmede tarih değişimi, yenileme, ağdan geciken istek |
| Yetki | Başkasının turuna erişim, anonim yönetim çağrısı, gelecek gün/cevap sızıntısı, ayrıcalıklı fonksiyona izinsiz çağrı |
| Tarayıcı | Misafir tam tur, Google dönüşü, cihazlar arası devam, arşiv tekrarı, paylaşım indirme, klavye/ekran okuyucu |
| İçerik | Tam cevap listesi, kaynak/kesim tarihi, normalize çakışmalar, eksik kademe, yayımlanmış sürümün değişmezliği |
| İşletim | Üretim benzeri migration, yedekten geri dönüş, uygulama geri alma, sağlayıcı kesintisi mesajı |

Dış Google giriş ekranını her CI çalışmasında gerçek hesapla otomatik geçmek yerine uygulamanın callback/oturum sınırı kontrollü test edilir. Gerçek Google sağlayıcısı, izinli test hesabıyla dağıtım öncesi ayrıca doğrulanır.

Önerilen CI sırası: bağımlılıkları lockfile ile yükle → biçim/lint → TypeScript → alan testleri → yerel DB migration ve entegrasyon testleri → üretim build → kritik tarayıcı senaryoları → gizli bilgi/bağımlılık kontrolü. Özel GitHub deposunun Actions kotası ve ücretli runner kullanımı ayrıca izlenecek; sınırsız ücretsiz CI varsayılmıyor.

Önizleme ortamı üretim verisini kopyalamaz; sentetik oyuncu verisi ve bu soru havuzunun inceleme sürümü kullanılır. İlk aşamada yerel Supabase/DB ile geliştirme öneriliyor. Kalıcı ikinci bulut projesi açmak bütçede ayrı kalemdir. Üretim deployment ve migration sırayla ilerler; geriye uyumlu ekleme, uygulama geçişi, sonra gerekirse eski alanı kaldırma uygulanır.

Performans için başlangıç **hedefleri**, henüz ölçülmüş sonuçlar değil: Türkiye bağlantısında mobil ilk görünümün hızlı açılması, normal yükte cevap API p95’inin 500 ms altında kalması ve 100 eşzamanlı oyuncu senaryosunda hatalı/çift puan olmaması. Bu hedefler seçilen DB bölgesinde ölçülüp gerçekçi hale getirilecek; Worker CPU süresiyle ağ dahil uçtan uca gecikme karıştırılmayacak.

## 16 Uygulama adımları ve commit sınırları

Bu plan kabul edilmiştir; kullanıcı 5 Kasım 2026’da 2. adımdan uygulamaya başlama talimatı verdi. Aşağıdaki küçük, çalışır dilimler sırayla ilerler. Her dilimde değişiklik, ilgili doğrulama ve GitHub commit/push birlikte tamamlanır. Kod için kısa ömürlü `codex/…` dalları kullanılabilir; commit içeriği tek amaca hizmet eder.

| Adım | Somut çıktı | Doğrulama / bitiş koşulu |
| --- | --- | --- |
| 0 — Bu plan | Kararlar, mimari, 35 kaynaklı soru | Tamamlandı; kaynaklı belgeler GitHub’da |
| 1 — Kararları kapatma | Ö01–Ö08 kabul kaydı, kabul edilmiş mimari ADR | Plan incelemesiyle tamamlandı; hesap/alan adı bilgileri ileride dağıtımda sağlanacak |
| 2 — İskelet ve yerel çalışma | React/TS/Vite, Hono Worker, Türkçe başlangıç ekranı, CI | Tamamlandı; tek komutla yerel çalışma, lint/tür/test/build ve sağlık uç noktası doğrulandı; ayrıntılar geliştirme devrinde |
| 3 — Şema ve kaynaklı içerik | Migration, varlık/alias, sürümlü soru/cevap, inceleme içe aktarma | Tamamlandı; gerçek PostgreSQL testleri, 35 sorunun yerel önizlemesi ve eksik içerikle yayın engeli doğrulandı |
| 4 — Tek soruluk uçtan uca tur | Misafir kimliği, sunucu zamanlayıcı, cevap RPC, basit sonuç | Tamamlandı; gerçek PostgreSQL/PostgREST ile yanlış→doğru, süre sonu, yenileme, yanıt kaybı/tekrar ve eşzamanlı istekte tek sonuç doğrulandı; sentetik prototip, resmî günlük tur değil |
| 5 — Günlük beşli | İstanbul günü, yayın sürümü, beş soru, 500 puan toplam | Tamamlandı; İstanbul yayınına bağlı tek resmî tur, beş soru ve 500 toplam; gece yarısı, yeni gün ve iki sekme testleri geçti. Yerel içerik sentetik; gerçek yayın henüz yok |
| 6 — Penaltı deneyimi | Beş görsel bölge, doğru/yanlış/süre bitti durumları, mobil giriş | Tamamlandı; sunucu sonucuna bağlı beş hedef ve maç sonu haritası, yanlış/süre doldu görünümleri, mobil form ve azaltılmış hareket doğrulandı. Gerçek telefon klavye kontrolü beta öncesinde yapılmalı |
| 7 — Google ve senkronizasyon | OAuth, sunucu çerezleri, guest claim, hesap sayfası | Tamamlandı; hesap üstünlüğü ve iki cihazda aynı tur/son zaman kontrollü HTTP sağlayıcısıyla doğrulandı. Gerçek Google giriş/yenileme/çıkış yerel sentetik oyunla geçti; iki fiziksel cihaz ve üretim hostu beta öncesi sınanmalı |
| 8 — Arşiv | Hesapla erişim, sınırsız ayrı antrenman turları | Tamamlandı; yalnız biten yayınlar, ayrı antrenman sonuçları ve son/en iyi özetler. İki cihaz/son zaman, açma yanıtı kaybı ve resmî sonuç ayrımı sınandı; gerçek Google oturumunda yerel 500/420 denemeleri doğrulandı |
| 9 — Sıralama ve paylaşım | Günlük liste, eşitlik kuralı, Türkçe PNG/metin | Tamamlandı; benzersiz takma ad, 1,1,3 ve en fazla 50 kişi + kendi sıra. Yalnız uygun tekil resmî sonuçtan okuma; cevap/kimlik içermeyen PNG/metin. Yerel tarayıcı ve DB/HTTP testleri geçti; fiziksel cihaz paylaşımı beta öncesi sınanmalı |
| 10 — Yönetim paneli | Kaynak, alias, kademe editörü; önizleme, yayın takvimi, audit | Tamamlandı; DB yönetici rolü, kaynak/cevap/alias/kademe editörü, ortak DB önizlemesi, 20 kayıt sayfalama, atomik/idempotent komutlar ve kilitli beşli takvimi. Gerçek yerel Google oturumunda sınandı; üretim rolü ve K26/K29 geçmiş sonuç düzeltmesi ayrıca tamamlanmalı |
| 11 — İşletim ve güvenlik | Harcama uyarıları, rate limit, silme/saklama, yedek prosedürü | Uygulandı: düzenli gün kapanışı/saklama, atomik ağ/oyuncu sınırları, yönetici işletim uyarıları, hesap silme kuyruğu, anahtar yenileme ve şifreli restore tatbikatı. Hosted görev/yedek/fatura bildirimleri dağıtımda kurulup doğrulanacak; [işletim rehberi](ISLETIM_VE_GUVENLIK.md) |
| 12 — Dağıtım ve kabul denemesi | K43: beta yok; ayrı doksana Worker ve doksana.app; 100 günlük oyuncu hedefi için yük/kullanılabilirlik incelemesi | Kritik hata yok; ölçülen maliyet/gecikme; içerik ve Türkçe son kontrol |
| 13 — İlk genel yayın | Workers Paid + Supabase Pro’ya geçiş, alan adı/sağlayıcı ayarları ve yayın kontrol listesi | Ücretli planlara geçilmiş; beşli yayın, Google dönüşü, tur tamamlama, sıralama ve izleme çalışıyor |

Süre taahhüdünü ekran sayısından türetmiyorum. İlk uçtan uca soru ve OAuth/DB prototipi bittiğinde belirsizlik azalır; ondan sonra takvim daha güvenilir tahmin edilir. Yönetim paneli canlı yayın öncesi zorunludur; geliştirmede ilk soru sürümleri kontrollü içe aktarmayla hazırlanabilir.

Her kod adımının incelemesinde ilgili test sonucu ve geri alma etkisi yazılır. Bir sonraki dilim, öncekinin puan veya yetki hatasını örtmek için büyütülmez.

## 17 Başlıca riskler ve yayın kontrolü

| Risk | İlk savunma | Yayından önce kanıt |
| --- | --- | --- |
| Eksik doğru cevap | Tam liste, kesim tarihi, birincil kaynak ve ikinci kontrol | Editör önizlemesinde tüm cevapların incelenmesi |
| Öznel nadirlik itirazı | Editör puanı olarak açık adlandırma, gerekçe, sürümleme | Ölçülmüş yüzde gibi sunulmayan Türkçe açıklama |
| Yenileyerek ek süre | DB’de saklanan başlangıç/son zaman | Yenileme ve cihaz değişimi testi |
| Çift puan | Transaction, satır kilidi, benzersizlik, idempotency | Eşzamanlı iki gönderim testi |
| Gün ortasında değişen puan | Değişmez yayın sürümü | Admin üzerinden eski sürümü değiştirme girişiminin reddi |
| Misafir yeniden hesap açar | Hesap düzeyinde resmî kayıt; liste uygunluk kuralı | Kimlik sınırının ürün metninde dürüst açıklaması |
| İçeriğin erken sızması | Cevapların sunucuda kalması, gelecek gün yetkisi | Build ve API yanıtlarında sızıntı kontrolü |
| Bir haftada içerik tükenmesi | 35 soruyu tek haftalık takvim saymamak; sürekli içerik üretimi | İlişkili havuzları ayıran yayın takvimi ve içerik sorumlusu |
| Trafikle fatura artışı | Kullanım uyarısı, cache, limit, ölçülmüş DB büyütme | Uyarı ve kısıtlama ayarlarının kontrolü |
| Üçüncü taraf görsel/ses sorunu | Özgün/lisansı kayıtlı çizim ve ses | Kullanılan varlıkların lisans listesi |

Önerilen yayın kapısı: kritik puan/kimlik testi açık kalmaması; 35 sorunun her birinin kaynak ve tam cevap kontrolü; kullanılan günler için tüm nadirliklerin atanması; en az birkaç gün önceden hazır içerik; mobil/klavye akışının tamamlanması; bütçenin ödeme ekranında doğrulanması; çalışan yedek ve geri alma; kullanıcıya açık gizlilik/kurallar/iletişim sayfaları.

## 18 İnceleme sonrası kabul edilen tercihler

5 Kasım 2026’da kullanıcı planı incelediğini ve değiştirmediği maddelerde önerilen seçenekle devam edilmesini bildirdi. Dosyadaki iki kullanıcı değişikliği diğer varsayılanlara üstün gelir. Aşağıdaki kayıt yeni bir onay turu gerektirmez. Sonraki 5 Kasım 2026 talimatıyla 2. adımdan uygulamaya başlandı.

| Kod | Konu | Son karar |
| --- | --- | --- |
| Ö01 | Teknoloji, plan ve DB bölgesi | **Kabul edildi.** React/Vite + Hono/Workers + Supabase. Üç kişilik kapalı beta Free + Free; genel yayından önce Paid + Pro. Avrupa DB bölgesi seçimi gecikme ölçümüyle netleştirilecek uygulama ayrıntısıdır. Satın alma günündeki toplam ve 2.000 TL tavanı kontrol edilir. |
| Ö02 | Küçük cevap havuzu ve konum | **Kabul edildi: K33.** Beş kademenin tamamı zorunlu değil; birden çok 100 olabilir; her soruda en az bir 100 bulunur. Sağ/sol cevap sürümünde sabit. Etiketler: Ortaya / Açığa / Köşeye / Direk dibine / Doksana. |
| Ö03 | Sıralama | **Kabul edildi: K27/K36.** Google hesabı + takma ad, eşit puana eşit sıra; üst 50 + kendi sıra. Misafir bağlama K28’e tabidir. |
| Ö04 | Gece yarısı / soru arası | **Güncel tercih: K24/K53.** 00.00 kapanış, bitmeyen soruya 0; ilk başlatma kullanıcıdan, sonraki geçişler sonuç sunumundan sonra otomatik. |
| Ö05 | Ağ gecikmesi sınırı | **Kabul edildi: K34.** Ek tolerans yok; atomik DB işlemindeki güncel sunucu saati son zamandan küçük olmalı. Prototip gecikme ölçer, kuralı otomatik uzatmaz. |
| Ö06 | İçerik hatası | **Kabul edildi: K26/K29/K36.** Herkes için yeniden hesaplama; ilk geçerli tarihsel gönderim sayılır. Yeni eklenen cevabın kademesi aynı düzeltme sürümünde gerekçesiyle sabitlenir. |
| Ö07 | Misafir / mevcut hesap turu | **Kabul edildi: K28.** Hesaptaki mevcut resmî tur korunur; yüksek olanı seçme veya puan birleştirme yok. |
| Ö08 | Saklama / silme | **Kabul edildi: K35/K39/K40.** Antrenman ayrıntıları ve yarım turlar şimdilik korunur; hesaba bağlanmamış misafirler 30 gün etkinlik görmezse silinir. Resmî sonuçlar ve en iyi/son arşiv özetleri hesap ömrünce; normalize gönderimler 30 gün; operasyon logları 14 gün. Ham istek gövdeleri loglanmaz. 30 günden eski düzeltmelerde tüm yanlış denemeler yeniden değerlendirilemez; bu sınır kullanıcıya açıklanır. |

Alan adı, kullanılacak Cloudflare hesabının sahipliği, üretim yönetici hesapları ve veri sorumlusu/iletişim bilgileri dağıtımda gerekecek; kurulmuş varsayılmıyor. Kullanıcı Supabase/Google Auth ayarlarını yerelde hazırladı; 6 Kasım 2026’da mevcut Google hesabının yalnız geçici yerel oyun DB’sinde yönetici yapılmasını onayladı. Üretim yöneticisi bu onayla seçilmiş sayılmaz. Bunlar yerel iskelet çalışmasının tekrar ürün onayına açılmasını gerektirmez. İlk sürüm ödeme/reklam içermez. Paket sürümleri, gerçek bölge gecikmesi, rate limit eşikleri ve performans ölçümleri ilgili uygulama adımında doğrulanacak ayrıntılardır.

6 Kasım 2026 ek tercihi: **K37/K38 kabul edildi.** Takma ad 3–24 karakter, Türkçe/ASCII harf–rakam–alt çizgi; Türkçe/ASCII ve harf büyüklüğü benzersizlikte eşdeğer, ad değiştirilebilir. Sıralama 1, 1, 3 ve en fazla 50 kişi; kendi sıra ayrıca gösterilir.

6 Kasım 2026 işletim tercihleri: **K39/K40 kabul edildi.** Antrenman ayrıntıları ve yarım turlar şimdilik korunur; hesaba bağlanmamış misafirler son etkinlikten 30 gün sonra silinir. Normalize gönderimlerin 30 günlük süresi değişmedi.

6 Kasım 2026: Başlangıçta K41/K42 seçildi. Sonraki açık talimat **K43**, beta/davet kapısını ve üç kişilik kapalı ortam yaklaşımını kaldırdı; `doksana` Worker ve satın alınan `doksana.app` seçildi. K42 mevcut proje kararı korunur. Ücretli planlar açılmadı; eski beta ifadeleri bu son kararla birlikte okunmalıdır.

6 Kasım 2026 içerik tercihi: **K44 kabul edildi.** 50 soruluk yeni paket, her soruda en az 15 cevap hedefi ve takım cevaplı içerik ağırlığıyla hazırlanır. Editoryal nadirlik atanması yetkilendirildi; bu, ölçülmüş frekans veya otomatik yayın onayı değildir. Teslim: [50 soru](../research/SORU_HAVUZU_50.md), [JSON](../research/soru_havuzu_50.json).

7 Kasım 2026 arayüz tercihi: Oyun içi hareket seçicisi, İstanbul günü/saati ibareleri, soruyu başlatma hatırlatması, günlük tek tur açıklaması ve tur sonundaki yenileme açıklaması kaldırılır. Sonuç haritası yalnız gol noktalarını gösterir; soru numaraları çizilmez. Tarihler ve sistemin azaltılmış hareket tercihi korunur.

7 Kasım 2026 GitHub yetkisi: Environment kod gönderebilir ve PR açabilir. PR kabulü/birleştirmesi kullanıcı tarafından yapılır; ajan birleştirme yapmaz.

7 Kasım 2026 dağıtım tercihi: Kullanıcı PR’ı birleştirdikten sonra `main` push çalışmasındaki bütün doğrulamalar başarılıysa arayüz ve Worker otomatik Cloudflare’e dağıtılır. PR kabulü/birleştirmesi kullanıcıdadır. Uygulama sırları mevcut Worker’da korunur; veritabanı migration’ları bu akışta otomatik uygulanmaz.


7 Kasım 2026 mobil oyun tercihi: **K49**, önceki sadeleştirmenin ardından kapsam açıklamasını oyuncu ekranından kaldırır; klavyeyi koruyan kesintisiz giriş ve daha belirgin nadirlik/gol deneyimi ekler. Kapsam bilgisi yönetim ve API'de kalır. Nadirlik ölçülmüş kullanıcı yüzdesi gibi sunulmaz. [Görsel ve mobil davranış](PENALTI_DENEYIMI.md).

7 Kasım 2026 içerik tercihi **K50**, 50 soruluk paketin eski 2023–24 genel kesimini 2025–26 sonuna taşır. Özel tarihli soruların dönemleri korunur; genel başlangıç/bitiş oyuncu metninden çıkarılır. İlk 35 soruluk araştırma tarihsel kayıt olarak korunur. Canlıya geçişte 24. migration yeni taslak sürümler oluşturur; otomatik günlük seçim ve geçmiş sonuç düzeltmesi yapmaz.

7 Kasım 2026 **K51**: kullanıcı retro pixel art önerisini kabul etti. İlk SVG sanat katmanının yerine piksel stadyum, file, projektörler, kalecinin hazırlık/atlayış kareleri ve top çizimi geçer; sonuç haritası da aynı stadyumu kullanır. Görsel üretim servisi bu dilim için gerekmez. [Sahne kaydı](PENALTI_DENEYIMI.md).

9 Kasım 2026 içerik talebi: **K54 kabul edildi.** Kullanıcı soruların doğal Türkçeyle yazılmasını, farklı yarışma ve kulüplere yayılmasını ve [Turkish Anti-AI Skill](https://github.com/yucezerey/turkish-anti-ai-skill) kullanılmasını istedi. [Yeni 50 soruluk paket](../research/SORU_HAVUZU_50_YENI.md) ve [JSON](../research/soru_havuzu_50_yeni.json), 19 kulüp, 29 futbolcu ve 2 millî takım cevaplı soru içerir. Her soruda 15-70 cevap vardır. Nadirlikler editoryaldir. Lig/kupa, farklı kulüplerin Avrupa maçları, millî turnuvalar, iki kulübün A takımında bulunanlar ve yurt dışı kariyerleri birlikte kullanılır. Aynı gün birden fazla kadro sorusu veya birbirini ele veren benzer küme seçilmez. İki A millî rekor sorusunun 25 Haziran 2026 sınırı metinde açıktır. Dünya Kupası/Avrupa Şampiyonası kesişim sorusu 2024 sonuyla sınırlıdır. Yeni D54 kimlikleriyle 50 taslak eklenir; eski yayın, takvim, puan, alias ve kısa adlar değişmez. K50 dosyaları önceki aktarımın tarihsel kaydıdır; günlük yayın seçimi kullanıcıda kalır.

9 Kasım 2026 **K55**: Kullanıcı bugünün sorularını değiştiremediğini bildirdi. Bugünün ve gelecek günün beşlisi, hiçbir ilk soru başlamamışsa yönetimde seçilebilir ve tek işlemle değiştirilebilir. Açılmış hazır turlar yeni sorulara birlikte geçer; aynı tur, gün, kapanış ve puanlama korunur. Başlamış/bitmiş oyunlar ve geçmiş günler kilitli kalır. Sunucu, yayın ve tur kilitlerini aldıktan sonra uygunluğu yeniden denetler; eski sekme ve yinelenen istekler revizyon/makbuzla korunur. Günlük seçimi kullanıcı yapar. [Yönetim akışı](YONETIM_PANELI.md).

15 Kasım 2026 **K56**: Günlük beş soruyu artık sistem otomatik seçip yayımlar. Bu karar, günlük seçimi kullanıcıya bırakan önceki kayıtların yerine geçer. Mevcut 10 dakikalık görev her çalışmada İstanbul gününden +7 güne kadar en yakın boş günü doldurur. Elle kaydedilmiş taslak ve yayınlar, başlamış günler ve geçmiş sonuçlar korunur. Farklı havuz grupları, en uzun süredir kullanılmayan sorular ve son teknik olarak hazır sürümler seçilir; kadro sorusu günde en fazla birdir. Sentetik içerik dışlanır. Bir günün seçimi tek transaction'da sabitlenir; aynı güne ikinci yayın veya yeni oyuncu turu oluşturulmaz. Kullanıcı, K55 sınırları içinde panelden değiştirebilir.

15 Kasım 2026 **K57**: [Yeni 50 soru](../research/SORU_HAVUZU_50_OTOMATIK.md), [JSON paket](../research/soru_havuzu_50_otomatik.json) ve [kanıt dizini](../research/soru_havuzu_50_otomatik_kanit.json) hazırlandı. 50 soru/157 cevap, oyuncu kariyerleri, lig/kupa başarıları, millî takım ve belirli maç olaylarından oluşur. D57 kimlikleri önceki 100 soruyu değiştirmez. Genel kesim 2025-26 sonu; 2026 Dünya Kupası hariçtir. Nadirlikler düşük güvenli editör tahminidir. Tek cevaplı sorunun tek cevabı 100 puandır. Migration 27 otomatik takvimi, migration 28 yeni içeriği ekler. Canlıya geçiş main doğrulaması ve belgelenen şifreli yedek/PG17 geri yükleme şartlarına bağlıdır.

15 Kasım 2026 **K58**: Kullanıcı 50 yeni sorunun toplam 157 cevapla dar kaldığını belirtti. D57 havuzu bir soru başına ortalama 3,14 cevapla bu oyun için uygun değildir. Yeni otomatik seçimde en az 15 geçerli cevap ve beş farklı seçim grubu şartı uygulanır. D57 geçmiş sonuçları/sürümleri korunur; yeni seçimde dışlanır. [D58 geniş paket](../research/SORU_HAVUZU_50_GENIS.md), 50 soru ve 1.895 cevap içerir: soru başına 18-88, ortalama 37,9. Ülke soruları kaynağın açık ülke kaydına dayanır; soyadından milliyet çıkarılmaz. Yaş grubu, resmî maç ve sezon sonu kadrosu sınırları metinde açıktır. Nadirlik düşük güvenli editör tahminidir. Güncel seçime alınması için migration 29/30, main doğrulaması ve şifreli yedek/PG17 provası gerekir; mevcut kayıtlı beşliler otomatik değiştirilmez.

## 19 Kullanılan beceriler, araçlar ve kaynak haritası

Plan hazırlanırken mevcut **documentation-and-adrs**, **incremental-implementation**, **postgresql-table-design**, **security-and-hardening** ve **git-workflow-and-versioning** becerileri kullanıldı. Mimariyi kaydetme, küçük doğrulanabilir adımlar, transaction/indeks tasarımı ve sunucu oturum sınırları bu incelemelerden yararlandı. Bunlar kullanıcının kabul etmediği yeni ürün kararları oluşturmaz.

**plugin-management** üzerinden barındırma/veritabanı araçları araştırıldı. Katalogda Supabase, Vercel, Neon ve Render kurulu görünse de mevcut çağrılabilir araçlarda bunların hesap yönetimi/dağıtım yeteneği doğrulanmadı. “Kurulu” kaydı kimlik doğrulanmış üretim erişimi olarak alınmadı. Bu aşamada yeni eklenti kurulmadı; web araştırması ve mevcut GitHub/CLI araçları yeterli oldu. Dağıtım aşamasında gerçek hesap bağlantısı ve yetkiler kontrol edilecek.

| Konu | Birincil başvuru |
| --- | --- |
| Referans oyun incelemesi | [Longshots ayrıntılı analiz](../LONGSHOTS_WEBSITE_ANALYSIS.md) ve [kanıt dizini](../research/longshots_evidence_index.json) |
| Doksana soru kanıtları | [35 soru ve tüm cevaplar](../research/SORU_HAVUZU_35.md), [JSON inceleme verisi](../research/soru_havuzu_35.json) |
| Worker + Hono + React | [Cloudflare Hono rehberi](https://developers.cloudflare.com/workers/framework-guides/web-apps/more-web-frameworks/hono/), [Hono Vite rehberi](https://hono.dev/docs/getting-started/cloudflare-workers-vite) |
| Supabase bağlantısı | [Workers entegrasyonu](https://developers.cloudflare.com/workers/databases/third-party-integrations/supabase/) |
| Giriş | [Supabase Google Auth](https://supabase.com/docs/guides/auth/social-sign-in/auth-google) |
| DB yetkisi | [PostgreSQL/RLS](https://supabase.com/docs/guides/database/postgres/row-level-security), [DB fonksiyonları](https://supabase.com/docs/guides/database/functions) |
| Fiyat kontrolü | [Workers](https://developers.cloudflare.com/workers/platform/pricing/), [statik varlıklar](https://developers.cloudflare.com/workers/static-assets/billing-and-limitations/), [Supabase](https://supabase.com/pricing), [D1](https://developers.cloudflare.com/d1/platform/pricing/), [Vercel Hobby sınırı](https://vercel.com/docs/plans/hobby) |
| Arama ilgisinin sınırları | [Google Trends verisi](https://support.google.com/trends/answer/4365533?hl=tr), [Trends API duyurusu](https://developers.google.com/search/blog/2025/07/trends-api) |
| Kur | [e-Devlet döviz kurları](https://turkiye.gov.tr/doviz-kurlari), kontrol tarihi 5 Kasım 2026 |

Bu dosya kabul edilmiş uygulama planıdır; uygulanmış sistem veya yük testi raporu değildir. Kullanıcının 5 Kasım 2026 başlangıç talimatıyla 2. adım olan yerel iskelet ve 3. adım olan içerik şeması/önizleme tamamlandı; gerçekleşen doğrulamalar geliştirme devrinde kaydedilir. Kararların kabulü ile ölçüm, içerik puanlama ve sağlayıcı kurulumu birbirinden ayrıdır.

10. aşama uygulama kaydı: [yönetim paneli](YONETIM_PANELI.md), [ADR 0006](decisions/0006-yonetici-yetkisi-ve-icerik-komutlari.md). K26/K29 toplu geçmiş sonuç düzeltmesi normal sürüm düzenlemesinden ayrıdır ve genel yayın öncesi tamamlanması gereken zorunlu bir dilim olarak sürer.

6 Kasım 2026 yönetim erişimi: **K44 kabul edildi ve uygulandı.** Kullanıcının belirttiği hesap mevcut DB fonksiyonuyla audit kayıtlı yetkilendirildi; gerçek tarayıcıda panel açıldı. Çerezsiz canlı `/yonetim` ve alt yollar 404, yetkili panel önbelleksiz 200 verir.

6 Kasım 2026: **K45**, önceki elle inceleme ve revizyon iş akışının yerine geçer. Teknik puan/yön/yazım koşulları, beş farklı soru ve eski sonuçların değişmezliği korunur. Günlük yayın seçimini kullanıcı yapar.
