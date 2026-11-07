# Yönetim gösterge paneli

`/yonetim` açıldığında **Genel bakış** sekmesi kullanıcı, oyun ve günlük puan raporunu gösterir. Sorular, yayın takvimi, işlem günlüğü ve işletim sekmeleri korunur. Gün varsayılan olarak İstanbul'da bugündür; tarih seçimi geçmiş günleri getirir. İstatistikleri yenile düğmesi güncel bir rapor alır.

## Ölçümlerin anlamı

| Ölçüm | Tanım |
| --- | --- |
| Mevcut kullanıcı kimliği | Mevcut kayıtlı hesap ve misafir oyuncu sayısının toplamı. İki grubun sayıları kartta ayrıca gösterilir. |
| Toplam kayıtlı kullanıcı | Uygulamada mevcut Google hesaplarının sayısı. Tarih seçiminden bağımsızdır. |
| Mevcut misafir oyuncu | En az bir gerçek tur açmış ve şu anda hesaba bağlı olmayan farklı oyuncu kimlikleri. Henüz oynamamış bir tarayıcı cookie'si kullanıcı sayılmaz. |
| Günün oyuncuları | Seçilen günün resmî turunu açan veya seçilen İstanbul takvim gününde arşiv turu açan/oynayan farklı oyuncu kimlikleri; kayıtlı/misafir ayrı gösterilir. İki grupta birden oynayan hesap bir kez sayılır. |
| Yeni kayıtlar | Uygulama hesabı ilk kez seçilen İstanbul gününde oluşturulanlar. Eski hesabın yeniden girişi yeni kayıt değildir. |
| Toplam oynanan oyun | Mevcut kayıtlarda en az bir sorusu başlatılmış resmî ve arşiv turları. İki tür ayrıca gösterilir. |
| Günlük oyunu açan / başlayan | Seçilen yayının resmî turunu açanlar / o turda en az bir soru başlatanlar. Yalnız ana sayfayı açmak otomatik tur açabildiği için bu iki sayı ayrılır. |
| Tamamlayan / devam eden | Başlatılmış günlük turların beş sorusu da kesinleşenleri / henüz kesinleşmeyenleri. Hiç soru başlatmayanlar bu iki gruba katılmaz. |
| Yeni arşiv antrenmanı | İlk sorusu seçilen İstanbul takvim gününde başlatılan antrenman turları. Eski bir antrenmana devam etmek bu sayacı yeniden artırmaz. |
| Günün toplam / ortalama / en düşük / en yüksek puanı | Yalnız tamamlanmış ve en az bir sorusu başlatılmış resmî turlar. Antrenmanlar ve yarım turlar katılmaz. Tamamlanmış tur yoksa ortalama/minimum/maksimum boş (`—`), toplam 0 olur. Gerçek 0 puanlı sonuç ise 0 gösterilir. |
| Puan dağılımı | Tamamlanan resmî turların 0, 1–100, 101–200, 201–300, 301–400 ve 401–500 puan aralıklarındaki sayıları. |
| Soru performansı | Başlatılmış resmî turlarda her soruyu başlatanlar, sonucu kesinleşenler, goller, gol/kesinleşen başarı oranı ve kesinleşenlerin ortalama puanı. Gün kapanışında başlanmamış sorular da 0 puandır. |

Kayıtlı/misafir ayrımı rapor anındaki hesap bağlantısına göredir. Hesaba taşınmış tur aynı kimlikle tekrar sayılmaz. Cookie silme veya farklı tarayıcı kullanımı farklı misafir oluşturabilir; bu istatistik gerçek kişi ya da tekil ziyaretçi doğrulaması değildir. Oyunla ilgisi olmayan sayfa ziyaretleri ölçülmez.

Misafir verilerinin son etkinlikten 30 gün sonra silinmesi değişmez. Hesap silme de ilgili kayıtları kaldırır. Bu nedenle mevcut misafir ve toplam oyun sayıları, silinmiş geçmişi kapsayan ömür boyu sayaçlar değildir. Tarih seçimi mevcut günlük kayıtları sorgular; ayrı bir kişisel etkinlik arşivi veya analitik takip servisi kurulmaz. Sentetik yayınlar ve eski prototipler bütün oyun metriklerinden dışlanır; hesap sayıları mevcut uygulama hesaplarını sayar.

## Yetki ve çalışma biçimi

`GET /api/yonetim/dashboard` bugünü, `?day=YYYY-MM-DD` seçilen günü okur. Geçersiz, yinelenen, fazla parametreler ve gelecek gün reddedilir. Mevcut hesap oturumu ve güncel yönetici rolü her istekte yeniden doğrulanır. Yanıt `no-store` ile yalnız sayılar, soru metinleri ve rapor tarihlerini içerir; oyuncu listesi, e-posta, kullanıcı kimliği, token, gönderim veya cevap anahtarı içermez. Backend ve frontend aynı dar yanıt sözleşmesini denetler.

Migration `202611070022_admin_dashboard.sql` yönetici denetimli tek RPC ve hesap oluşturulma zamanı indeksi ekler. RPC anonim/normal Auth rollerine kapalıdır; `service_role` çağrısında da yönetici denetimi gerekir. Soru son zamanı ve günlük kapanış rapor anındaki sunucu saatine göre okunur; gecikmiş bakım görevi nedeniyle bitmiş oyun devam ediyor görünmez. Dashboard tur/soru/sonuç kayıtlarını değiştirmez, zaman tanımaz veya puan hesaplama kurallarını değiştirmez.

Toplamlar mevcut tur/soru kayıtlarını toplulaştırır; ayrı analitik bağımlılığı, servis ücreti, yeni takip cookie'si veya sürekli sayaç tablosu yoktur. Veri büyürse gerçek sorgu gecikmesi ve sorgu planıyla yeniden değerlendirilmelidir; üretim kapasitesi ölçülmeden sınırsızlık iddiası yoktur.

## Yayın sırası

Yeni frontend kullanılmadan önce migration uygulanmalıdır. Değişiklik eski frontend ile uyumludur. [Bulut geliştirme rehberindeki](BULUT_GELISTIRME.md) temiz kaynak, şifreli yedek/ayrı PG17 restore provası ve checksum korumalı migration akışı kullanılır. Kod PR'ını yalnız kullanıcı birleştirir; main doğrulaması sonrasında mevcut otomatik dağıtım çalışır. Dashboard'un yokluğunda diğer yönetim sekmeleri çalışmayı sürdürür.

## Canlı veritabanı hazırlığı — 7 Kasım 2026

Kullanıcının açık onayıyla `228ba40` kaynağından migration 22 uygulandı. Öncesinde `.local/https-backup-2026-11-07T09-11-49.121Z.json` şifreli uygulama yedeği alındı; diskten çözülerek ayrı PostgreSQL 17 üzerinde şema, veri, sequence ve anonim erişim kontrolüyle geri yüklendi. Yedek Git dışında ve 0600 iznindedir. Migration transaction'ı ve bütün checksum kayıtları doğrulandı; DB/depo 22/22 durumunda.

Canlı sorgunun beş sorulu bugünkü yanıtı aynı uygulama sözleşmesinden geçti. Rapor fonksiyonu ve indeks mevcut; anonim ve normal Auth rollerinde doğrudan çağrı kapalı, yalnız service role çağrısı ve içeride güncel yönetici kontrolü açık. Oyun, hesap ve puan kayıtları değiştirilmedi. Bu işlem frontend dağıtımı değildir; PR #23 kullanıcı tarafından birleştirilmelidir.

## Doğrulama

71 hızlı test, lint/tür/üretim derlemesi ve 139 gerçek PostgreSQL/HTTP/migration/yük testi geçti. Yeni testler yönetici olmayanın ve rolü iptal edilenin reddini, İstanbul kayıt sınırlarını, aynı turu hesaba taşımada çift sayım olmamasını, sıfır puan/boş gün ayrımını, başlamayan/yarım/bitmiş turları ve sentetik yayınların dışlanmasını kapsar. Migration zinciri PostgreSQL 17 testlerinde de uygulanır.

Üretim varlıkları ve güvenlik başlıklarıyla yerel Chromium'da yönetici girişi, bugünün boş görünümü, tarih seçimi, 2 kayıtlı + 2 misafir oyuncunun ayrımı, tamamlanan 3 turun 300 puan ortalaması, beş soru satırı, masaüstü/390 px mobil görünüm, ağ hatasından kurtarma ve soru editörüne geçiş doğrulandı. Misafir API'den 401, sıradan hesap 403 ve `/yonetim` HTML yolundan 404 aldı. Sayfa hatası ve tüm sayfada yatay taşma yoktu. Bunlar geçici sentetik DB/Auth testleridir; canlı kullanıcı hesabı veya puanı değiştirilmedi.

[Yönetim paneli](YONETIM_PANELI.md) · [İşletim](ISLETIM_VE_GUVENLIK.md)
