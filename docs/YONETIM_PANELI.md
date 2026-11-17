# İçerik yönetimi

6 Kasım 2026 · K45 ile sadeleştirildi. `/yonetim` yalnız DB yönetici rolü olan Google hesabına açılır; diğerleri gerçek 404 alır. Her API çağrısı rolü yeniden doğrular.

## Soru ve günlük yayın

- Kaynaklar, kaynak bağları ve inceleme onayı alanları panelde gösterilmez. Önceden saklanan kaynaklar silinmez. Kaynak eklemek yayın koşulu değildir.
- Yeni revizyon oluşturma ve ayrı soru doğrulama/kilitleme işlemi kapalıdır. Mevcut 50 soru onaylanmış kabul edilir.
- Soru/cevap/puan/yön ve yazımlar kaydedilir. K47 ile tam cevap önceliklidir; kısa ad veya yakın yazım birden fazla cevaba uyarsa aynı eşleşme düzeyinde en yüksek puan seçilir. Kısa adlar cevap başına otomatik veya elle ayarlanır. [Kurallar](ESNEK_ESLESTIRME.md).
- Puan/yön veya gerekli cevap gibi teknik eksiği olmayan soru doğrudan yayına hazırdır. Boş cevaplı bir soru oynanabilir sayılmaz; eksikler kayıtlı soru durumunda gösterilir.
- Yayın takvimi bütün soru sayfalarını yükler; yalnız ilk 20 veya önceden açılan sorularla sınırlı değildir. Beş farklı soru ve İstanbul günü seçilir. Resmî yayın varsayılandır.
- K56: Günlük beşli artık otomatik seçilir. Mevcut 10 dakikalık görev, bugünden yedi gün ilerisine kadar en yakın boş günü her çalışmada doldurup yayımlar. İlk kurulumda sekiz boş günün tamamı en fazla sekiz başarılı görevde dolar; sonraki günler önceden hazır olur. Elle kaydedilmiş taslak ve yayınlar korunur. Otomatik seçilen ama henüz oynanmamış beşliyi aynı panelden değiştirebilirsin.
- K58: Yeni otomatik seçim, en az 15 geçerli cevabı olan sorular ve beş farklı seçim grubu kullanır. Dar D57 soruları eski sürüm ve sonuçlar için görünür kalır; yeni günlük seçime alınmaz. D58 paketi 50 geniş cevaplı soruyla onların yerini alır. Önceden kaydedilmiş beşliler bu içerik aktarımında değiştirilmez.
- Beşli kaydedilip planlandığında seçilen soru içerikleri otomatik sabitlenir. Soruyu daha önce tek tek kilitlemek gerekmez. Yayımlanmış soru metni ve cevapları değiştirilmez.
- K55: Bugünün veya gelecek günün beşlisinde henüz hiçbir oyuncu ilk soruyu başlatmadıysa **Beşliyi değiştir** düğmesi görünür. İşlem gerekçesini gir, beş farklı soru seç ve **Beşliyi değiştir ve yayımla** düğmesine bas. Yeni seçim tek işlemde yayımlanır; açılmış ama başlamamış turlar da yeni soruları kullanır. Gün ve resmî/deneme türü bu işlemde değiştirilmez. Bir oyun başlamışsa veya gün geçmişse panel kilidin nedenini gösterir.

DB işlemleri atomik; düzenleme sayacı iki editörün birbirini ezmesini önler, aynı istek tekrarı ikinci etki üretmez. API'de yeni revizyon komutu da reddedilir; yalnız düğmesi gizlenmez. DB/sağlayıcı arızası yetkisizlik gibi gösterilmez.

Migration 21 mevcut taslakların kontrol bayraklarını ve yazım durumlarını otomatik hazırlar; tarihsel içerik/süre/puan otoritesi ve hesap sahipliği değişmez. Kaynaklar için eski başvuru [içerik şeması](ICERIK_SEMASI.md); eski elle inceleme açıklamaları K45 ile birlikte okunmalıdır.

K55 için `202611090026_replace_unplayed_publication.sql` gerekir. Uygulama eski DB yanıtında değiştirme düğmesini kapalı tutar; migration uygulandıktan sonra uygunluk alanını kullanır. Komut yayın ve tur kilitlerini aldıktan sonra oynanmamış olma koşulunu yeniden okur, beşliyi ve tur sorularını birlikte değiştirir. İstek makbuzu, beklenen revizyon ve eski/yeni seçimli audit kaydı tutulur. Aynı anda ilk soru başlamışsa işlem bütünüyle reddedilir; yayımlanmış kayıtları doğrudan değiştiren eski SQL yolları kapalıdır.

İlk başlangıçta yalnız yayın kimliğini tutan özel bir işaret kaydedilir. Oyuncu hesabı/turu silinse de bu işaret kalır; gün tekrar değiştirilebilir hâle gelmez. Mevcut başlamış yayınlar migration sırasında işaretlenir. İşaret tablosunda oyuncu kimliği veya cevap yoktur; başlangıcın tur→soru kilit sırasını ters çevirecek bir yayın FK kilidi alınmaz.
