# Sıralama ve paylaşım — 9. aşama

6 Kasım 2026. Takma ad, günlük sıralama ve cevap isimlerini açıklamayan paylaşım tamamlandı.

K37: Takma ad 3–24 karakter; Türkçe/ASCII harf, rakam, alt çizgi. Büyük/küçük harf ve Türkçe/ASCII yazımlar aynı benzersiz anahtara karşılık gelir. Gösterim NFC'dir; e-posta varsayılan değildir. Ad değiştirilebilir, eski puan ve sıra değişmez; geçmiş listelerde güncel ad gösterilir. Kaydederken adın kamuya açık olacağı açıklanır.

K38: Aynı puana aynı sıra (1, 1, 3), en fazla 50 kişi ve ayrıca oyuncunun kendi satırı. Eşit puanlıların takma ad anahtarına göre alfabetik görünümü yalnız liste sırasıdır; hız/zaman gizli eşitlik bozucu olmaz. Sıralama yalnız Google hesabı + seçilmiş ad + tamamlanmış resmî sonuç + gerçek yayın birleşiminden gelir. Misafirler, antrenmanlar ve `is_demo=true` yayınlar hariçtir.

Puan kaynağı tekil `official_results` kaydıdır; sıralama için ikinci bir artırımlı sayaç veya istemci puanı yazılmaz. Aynı turun tekrar tamamlanması ikinci katılım oluşturmaz. Sıra ve toplam katılımcı aynı SQL okumasından türetilir. İlk hedef 100 günlük oyuncudur; üretim gecikmesi/kapasitesi ölçülmüş sayılmaz. Özet/sayaç optimizasyonu işletim ölçümünden sonra yapılabilir.

Gece yarısında dönüş yapmamış hesapların sonuçları ilk ilgili okumada en fazla 100'lük gruplarla kesinleştirilir. Tur → sorular kilitleri ve kilitlerden sonraki DB saati kullanılır. Bekleyen veya kilitli kayıt varsa kısmi sıralama gösterilmez; istemciye hazırlanıyor durumu döner. Düzenli kapanış işi 11. aşamada bağlanmalıdır.

Profil tablosu ve sıralama RPC'leri istemci DB rollerine kapalıdır. Kamu HTTP yanıtı yalnız sıra, takma ad, puan, gün ve toplu sayıdır. Özel kendi sıra yanıtı hesap oturumundan çözülür; e-posta, Google/oyuncu kimliği, sahip özeti veya cevap dönmez. Kamu yanıtı kişisel çerez okumaz; özel yanıt önbelleğe alınmaz.

Paylaşım modeli yalnız tamamlanmış turun gününü, modunu, toplamını ve beş vuruşun puan/bölgesini alır. Soru/cevap isimleri, hesap/tur kimliği ve sorgu parçaları modelde bulunmaz. Sentetik/antrenman sonucu açık etiketlenir. Görsel 1080×1920 PNG olarak tarayıcıda çizilir; sunucuya veya sosyal platforma yüklenmez. Yerel paylaşım kullanıcı tıklamasıyla açılır; PNG indirme ve metin kopyalama ayrıca sunulur.

## API ve arayüz

| Yol | Erişim / sonuç |
| --- | --- |
| `GET /api/profil` | Google oturumu; yalnız `{nickname}` veya `null` |
| `POST /api/profil/takma-ad` | Aynı origin, Google oturumu; yalnız `{nickname}` gövdesi. Çakışma 409, geçersiz yazım 400 |
| `GET /api/siralama?day=YYYY-MM-DD` | Kamu; gün verilmezse İstanbul'da bugün. En fazla 50 satır, uygun oyuncu sayısı; demo/yayımlanmamış gün açıkça ayrılır |
| `GET /api/siralama/ben?day=YYYY-MM-DD` | Oturum sahibinin sırası veya katılamama nedeni. Kimlik istemci parametresinden alınmaz |

Bütün yanıtlar `no-store`; kamu yanıtı oturum okumaz. İstemci parser'ları da izin verilen alanları seçer. Liste `/siralama`, takma ad `/hesap` sayfasındadır. Günü kapatan 100 kayıtlık grup tamamlanmadığında arayüz yeniden yükleme sunar. Takma ad değişikliği geçmiş listelerde de görünür; geçmiş puan/sıra değişmez. İsimsiz hesap listelenmez; e-posta varsayılan ad yapılmaz.

Tamamlanmış günlük ve arşiv turlarında 1080 × 1920 PNG tarayıcıda Canvas ile üretilir. Soru/cevap adları, takma ad, e-posta, kullanıcı/tur kimliği ve URL sorgu/fragment'i modele alınmaz. Beş vuruşun puanı, sabit kale bölgesi, gün ve toplam görünür. Arşiv ve sentetik denemeler açıkça etiketlenir. Görsel sunucuya yüklenmez; ek hizmet veya paket yoktur.

PNG kullanıcı tıklamadan önce hazırlanır. Yerel paylaşım dosya desteğini denetler; destek yoksa metin yolunu kullanır. İptal başarı sayılmaz. PNG indirme, metin kopyalama ve kopyalanabilir metin alanı her zaman yedektir. Web Share güvenli bağlam ve kullanıcı hareketi gerektirir; desteği tarayıcı/cihaza bağlıdır ([Navigator.share](https://developer.mozilla.org/en-US/docs/Web/API/Navigator/share)). PNG üretimi standart `toBlob` kullanır; `null` sonucu hata olarak ele alınır ([Canvas.toBlob](https://developer.mozilla.org/en-US/docs/Web/API/HTMLCanvasElement/toBlob)). İşletim sisteminin paylaşım penceresine iletilmesi gönderimin alıcıya ulaştığı iddiası değildir.

## Doğrulama ve sınırlar

- Toplam 87 PostgreSQL/PostgREST/HTTP/migration testi ve 40 hızlı test geçti; lint, TypeScript ve istemci/Worker build başarılı. Yeni kapsam: 9 DB, 3 HTTP, 2 parser, 2 paylaşım modeli ve 2 yerel paylaşım testi.
- İki hesap aynı Türkçe/ASCII adı eşzamanlı istediğinde yalnız biri alır. Yetkisiz profil/kendi sıra erişimi, CSRF, fazla alan ve bozuk/gelecek tarih reddedilir. Antrenman, misafir, adsız hesap ve demo puanı kamu listesine girmez.
- 1,1,3; ilk 50 dışında kendi sıra; 101 yarım turun iki grupta ve tek sonuçla kesinleşmesi; ad değişiminde puanın korunması sınandı. `rank()` geçici olarak `dense_rank()` yapıldığında eşitlik testi 1,1,2 ürettiği için başarısız oldu; özgün kod geri yüklenip 9 DB testi yeniden geçti.
- Gerçek Google oturumuyla yeni geçici yerel ortamda `Deneme_9` kaydedildi. Beş sentetik gol/500 puan sonrası PNG indirildi ve görsel olarak incelendi; metin kopyalama ve desteklenmeyen yerel paylaşımın yedek yolları çalıştı. Yerel demo kamu sıralamasına alınmadı. 360×800 görünümde taşma yoktu; hata konsolu temizdi. Uzun Türkçe ad ve 1,1,3 tablo satırları kamu verisini değiştirmeyen ayrı sentetik bileşen önizlemesinde 360 pikselde kontrol edildi.
- Doğruluk, okunabilirlik/sadelik, mimari, güvenlik ve performans diff incelemesi yapıldı. Ham profil tablosu erişimi kapalı, yeni bağımlılık yok; liste 50 kişi, kapanış işi 100 turla sınırlı. Gerçek üretim yükü/gecikmesi ölçülmedi. Sıralama sorgusu hesap sayısıyla büyür; 100 günlük oyuncu hedefiyle beta ölçümü, önbellek/toplulaştırma gereksinimini belirlemeli.
- Hosted oyun migration'ı/dağıtımı ve gerçek içerik yayını yapılmadı. Fiziksel iOS/Android dosya paylaşımı 12. aşamada doğrulanmalı. Düzenli gün kapanışı ve rate limit/hesap silme/saklama 11. aşamada, üretim sağlayıcı ayarları 13. aşamada tamamlanmalıdır. Yeni servis, ücretli plan veya sürekli maliyet eklenmedi.

## Geri alma

Yalnız geçici DB ile denendiğinden kod değişiklikleri geri alınabilir. Kalıcı kullanım başlarsa profil/sonuç tablolarını silmek geri alma yöntemi değildir; özelliği kapatıp kayıtları koruyan ileri migration hazırlanır. Resmî sonuçların otoritesi ve önceki süre/puan kuralları değişmez.
