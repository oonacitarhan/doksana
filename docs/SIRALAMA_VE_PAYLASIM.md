# Sıralama ve paylaşım — 9. aşama

6 Kasım 2026. Takma ad, günlük sıralama ve yanıta dair ipucu vermeyen paylaşım uygulanıyor.

K37: Takma ad 3–24 karakter; Türkçe/ASCII harf, rakam, alt çizgi. Büyük/küçük harf ve Türkçe/ASCII yazımlar aynı benzersiz anahtara karşılık gelir. Gösterim NFC'dir; e-posta varsayılan değildir. Ad değiştirilebilir, eski puan ve sıra değişmez; geçmiş listelerde güncel ad gösterilir. Kaydederken adın kamuya açık olacağı açıklanır.

K38: Aynı puana aynı sıra (1, 1, 3), en fazla 50 kişi ve ayrıca oyuncunun kendi satırı. Eşit puanlıların takma ad anahtarına göre alfabetik görünümü yalnız liste sırasıdır; hız/zaman gizli eşitlik bozucu olmaz. Sıralama yalnız Google hesabı + seçilmiş ad + tamamlanmış resmî sonuç + gerçek yayın birleşiminden gelir. Misafirler, antrenmanlar ve `is_demo=true` yayınlar hariçtir.

Puan kaynağı tekil `official_results` kaydıdır; sıralama için ikinci bir artırımlı sayaç veya istemci puanı yazılmaz. Aynı turun tekrar tamamlanması ikinci katılım oluşturmaz. Sıra ve toplam katılımcı aynı SQL okumasından türetilir. İlk hedef 100 günlük oyuncudur; üretim gecikmesi/kapasitesi ölçülmüş sayılmaz. Özet/sayaç optimizasyonu işletim ölçümünden sonra yapılabilir.

Gece yarısında dönüş yapmamış hesapların sonuçları ilk ilgili okumada en fazla 100'lük gruplarla kesinleştirilir. Tur → sorular kilitleri ve kilitlerden sonraki DB saati kullanılır. Bekleyen veya kilitli kayıt varsa kısmi sıralama gösterilmez; istemciye hazırlanıyor durumu döner. Düzenli kapanış işi 11. aşamada bağlanmalıdır.

Profil ve sıralama tabloları/RPC'leri istemci DB rollerine kapalıdır. Kamu HTTP yanıtı yalnız sıra, takma ad, puan, gün ve toplu sayıdır. Özel kendi sıra yanıtı hesap oturumundan çözülür; e-posta, Google/oyuncu kimliği, sahip özeti veya cevap dönmez. Kamu yanıtı kişisel çerez okumaz; özel yanıt önbelleğe alınmaz.

Paylaşım modeli yalnız tamamlanmış turun gününü, modunu, toplamını ve beş vuruşun puan/bölgesini alır. Soru/cevap isimleri, hesap/tur kimliği ve sorgu parçaları modelde bulunmaz. Sentetik/antrenman sonucu açık etiketlenir. Görsel 1080×1920 PNG olarak tarayıcıda çizilir; sunucuya veya sosyal platforma yüklenmez. Yerel paylaşım kullanıcı tıklamasıyla açılır; PNG indirme ve metin kopyalama ayrıca sunulur.
