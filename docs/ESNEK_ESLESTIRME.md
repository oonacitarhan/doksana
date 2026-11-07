# Kısa ad ve yazım toleransı

K47: Oyuncu tam adı, ayırt edici kısa adı veya küçük bir yazım hatasıyla cevabı bulabilir. Eşleştirme yalnız o sorunun cevap kümesinde, sunucuda yapılır. Oyun ve yönetim önizlemesi `doksana_content.match_answers` fonksiyonunu kullanır; dil modeli veya dış eşleştirme servisi yoktur.

## Öncelik ve puan

1. Normalize edilmiş tam görünen cevap adı varsa o cevap seçilir. “Arda Turan” doğru yazıldığında daha yüksek puanlı “Arda Güler”e çevrilmez.
2. Tam ad bulunmazsa kayıtlı alias ve kısa adlarda kesin eşleşme aranır. Birden fazla cevap uyarsa en yüksek puan seçilir.
3. Kesin eşleşme de yoksa izin verilen yakın yazımlar değerlendirilir. Bu grupta da en yüksek puan seçilir. Aynı puanda daha düşük uzaklık, ardından normalize ad ve sabit cevap kimliği eşitliği çözer.

Seçilen cevabın mevcut puanı ve sabit kale yönü kullanılır. Oyuncuya kabul edilen tam cevap gösterilir. Yönetim önizlemesi seçilen cevabı, aynı düzeydeki adayları, eşleşme türünü ve hata sayısını gösterir.

| Girdi | Örnek davranış |
| --- | --- |
| `Fatihspor` | Tam cevap önceliklidir. |
| `Fatih` | O soruda Fatihspor/Fatih Karagümrük gibi birden fazla geçerli kısa ada uyarsa en yüksek puan seçilir. |
| `Amed` veya `Amed Sportif` | Amed Sportif Faaliyetler'e karşılık gelebilir. |
| `sportif`, `faaliyetler`, `spor` | Tek başına kimlik belirtmez; kabul edilmez. |
| `Arda Gluer` | Komşu harf değişimiyle Arda Güler'e karşılık gelebilir. |
| `Can` / `Cam` | Üç harflik doğru kısa ad kabul edilebilir; hatalı benzeri otomatik kabul edilmez. |
| `2003` | `2002` yerine yakın yıl olarak kabul edilmez. |

## Yazım toleransı

Mevcut Türkçe/ASCII, büyük-küçük harf, boşluk ve noktalama normalleştirmesi korunur. Eşik normalleştirilmiş adın boşluksuz uzunluğuna göre belirlenir; boşluk eklemek daha yüksek tolerans kazandırmaz. Sonrasında ekleme, silme, yanlış harf ve komşu harf değişimi ölçülür. Bantlı Damerau–Levenshtein'in OSA biçimi kullanılır; eşik aşılınca hesap kısa kesilir.

- Girdi ve hedefin kısası 1–3 karakterse yakın yazım yoktur; doğru yazım veya tanımlı kısaltma gerekir.
- Kısası 4–7 karakterse en fazla 1 hata kabul edilir.
- Her ikisi de en az 8 karakterse en fazla 2 hata kabul edilir.
- Yıl cevapları bulanık eşleştirilmez. Sayı içeren isimlerde sayısal bölüm aynı kalmalıdır; örneğin `1960 München`, `1860 München` yerine kabul edilmez.

Rastgele alt dize/prefix kabulü yoktur. Otomatik kısa adlar tam anlamlı kelimelerden ve temizlenmiş anlamlı ad grubundan oluşur. Yalnız kulüplerde birleşik `spor` son eki en az üç harflik kök bırakıyorsa ayrılabilir (`Vanspor → van`, `Fatihspor → fatih`). Spor, sportif, faaliyetler, futbol, kulübü, SK/FK/FC ve benzeri genel parçalar tek başına aday üretmez. Genel kelimelerden ibaret olmayan girdiler hem özgün hem temizlenmiş biçimleriyle değerlendirilir; böylece tam ad içindeki bir yazım hatası da kaybolmaz.

## Editör ayarı

Her cevapta **Kısa adları otomatik üret** varsayılan açıktır (`short_forms=null`). Kapatıldığında en fazla 20 kısa ad, her biri en fazla 120 karakter olacak şekilde satır satır girilir. Elle liste otomatik kısa adların yerini alır; boş liste otomatik kısa adları tamamen kapatır. Tam ad ve ayrıca tanımlanan alias'lar korunur. Bir alias da kaldırılmak isteniyorsa ilgili yazım kaydı çıkarılmalıdır. Genel kelimelerden ibaret bir elle kısa ad DB sınırında reddedilir.

Ayar normal soru kaydı ve audit'e dahildir; kopyalanan taslağa taşınır. Kullanılan/yayımlanmış sorunun içerik kilidi korunur. Eski istemci kısa ad alanını göndermediğinde mevcut ayarı silmez.

## Eski sonuçlar ve yayın

Migration `202611070023_tolerant_matching.sql` yeni eşleştirmeyi, kısa ad alanını ve gönderimlerde `matcher_version` kaydını ekler. Eski gönderimler `exact-v1`, yeni gönderimler `tolerant-v2` olarak ayırt edilir. Eski istek UUID'si tekrarlandığında aynı eski sonuç döner; yeni kuralla yeniden yorumlanmaz. Tamamlanmış sorunun/günün puanı yükseltilmez ve geçmiş yanlışlar yeniden puanlanmaz. Süre, soru sırası, sahiplik, tek etkili gönderim ve sabit gol yönü değişmez.

Migration frontend/Worker güncellemesinden önce uygulanmalıdır. Eski yönetim ayrıntı RPC'si yeni alanı döndürmez; eski Worker'ın katı yanıt sözleşmesi korunur. Yeni Worker, yönetici kontrolü aynı olan `doksana_admin_matching_detail` üzerinden kısa ad ayarını alır. Eski önizleme istemcileri de temel cevap/puan/yön alanlarını kullanabilir. Ortak eşleştirme ve yardımcı fonksiyonlar doğrudan anonim/Auth/service rollerine kapalıdır; yalnız yetkili oyun/yönetim RPC'leri üzerinden çalışır.

Canlı migration'dan önce [şifreli yedek ve ayrı PG17 geri yükleme doğrulaması](BULUT_GELISTIRME.md) gerekir. PR birleştirmesi kullanıcıya aittir. Yeni kural migration'ın uygulanmasıyla sonraki oyun gönderimlerinde etkinleşir; admin kısa ad kontrolleri yeni Worker/arayüz dağıtımıyla görünür.

## Test kapsamı

Tam ad önceliği, çoklu kısa adda en yüksek puan, genel kelime reddi, komşu harf değişimi, eksik/fazla harf, kısa isim/yıl sınırları, aynı puanda kararlılık, soru kapsamı ve DB yetkileri sınanır. Bantlı uzaklık bağımsız tam matris hesabıyla 768 kombinasyonda karşılaştırılır. Ayrı bir 22→23 migration denemesi eski belirsiz gönderimin tekrarını ve kazanılmış 40 puanın korunmasını doğrular. Editör kaydı, audit, kopyalama, eski ayrıntı yanıtı ve yayın kilidi ayrıca sınanır.

72 hızlı test ve lint/tür/üretim derlemesi geçti. Tam DB/HTTP/migration/yük paketi 148 testle geçti; boşluksuz eşik ve eşit puan sınırları eklendikten sonra 10 özel eşleştirme/geçiş testi ayrıca geçti. Üretim varlıklarıyla gerçek Chromium'da elle kısa ad kaydı, aynı kurallı önizleme, tam ad önceliği, genel kelime reddi ve `Arda Gluer` ile 100 puanlık gol doğrulandı. Soru son zamanı ve yenileme sonucu korundu; 390 px mobilde yatay taşma ve sayfa hatası yoktu. Bu denemeler yalnız geçici sentetik DB ve sahte Auth kullandı; canlı kullanıcı puanı değiştirilmedi.

## Canlı geçiş — 7 Kasım 2026

Onaylanan K47 için `6b4b45c` kaynağından migration 23 uygulandı. Önce `.local/https-backup-2026-11-07T09-46-44.201Z.json` şifreli uygulama yedeği diskten çözülüp ayrı PostgreSQL 17 üzerinde şema/veri/sequence ve anonim erişim kontrolleriyle geri yüklendi. Yedek Git dışında, 0600 iznindedir. Migration transaction'ı ve checksum geçmişi doğrulandı; DB/depo 23/23.

Canlıda yeni sütunlar, özel eşleştiricinin anonim/Auth/doğrudan service role çağrısına kapalı oluşu, yeni yönetim RPC'si, genel kelime filtresi, Fatihspor kökü ve komşu harf değişimi doğrulandı. Mevcut yayımlanmış cevapta tam eşleşme ve eski/yeni yönetim ayrıntı sözleşmeleri geçti. Doğrulama gerçek tur veya gönderim açmadı, puan yazmadı. Yeni kurallar sonraki oyun gönderimlerinde etkin; yönetimdeki yeni kontroller için PR #24 kullanıcı tarafından birleştirilmelidir.
