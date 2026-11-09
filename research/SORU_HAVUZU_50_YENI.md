# Doksana: yeni 50 soru

9 Kasım 2026 · K54 · **50 soru, 1420 geçerli cevap kaydı.**

Soru dili [Turkish Anti-AI Skill](https://github.com/yucezerey/turkish-anti-ai-skill/blob/513e4277eb4e6de0256b2c0a6e182c1f1181470a/SKILL.md) rehberiyle gözden geçirildi. Kısa oyun cümleleri, tanıdık futbol dili ve açık cevap sınırları kullanıldı. On yıllık lig listeleri ve aynı gol eşiğinin farklı sürümleri yerine kupalar, Avrupa rakipleri, iki kulüpte oynayanlar, yurt dışı kariyerleri ve farklı kulüplerin hatırlanan sezonları seçildi.

Her soruda **15-70 cevap** var. Puanlar editoryal tahmindir; ölçülmüş popülerlik değildir. Türkçe ve ASCII yazımlar ile anlamlı kısa adlar birlikte kaydedildi. Aynı cevap birden fazla soruda geçebilir; toplam sayı benzersiz futbolcu/kulüp sayısı değildir.

Genel sınır 2025-26 sezonu sonu. D54-13 ve D54-14, oyuncu metninde belirtildiği üzere 25 Haziran 2026 tarihli A millî kayıtla sınırlı; D54-16 ve D54-46, 2026 Dünya Kupası’nı kapsamıyor.

[JSON paketi](soru_havuzu_50_yeni.json) mevcut içe aktarım biçimini korur. D54 kimlikleri K50’nin soru kimliklerini değiştirmez. [Yeni migration](../supabase/migrations/202611090025_varied_question_pool.sql) mevcut 50 soruluk havuz bulunan kurulumlarda bu paketi 50 yeni taslak olarak ekler. Günlük takvimi değiştirmez ve soru yayımlamaz. Eski sürümler ve editör tercihleri korunur. Bu dosyanın hazırlanması canlı veritabanına aktarım değildir.

## Soru listesi

| Kimlik | Oyuncunun göreceği soru | Cevap |
| --- | --- | ---: |
| [D54-01](#d54-01) | Takvim 1959. İlk lig sezonundan bir takım hatırlıyor musun? | 16 |
| [D54-02](#d54-02) | Süper Lig’i ilk üçte bitirmiş bir takım söyle. | 18 |
| [D54-03](#d54-03) | Süper Lig’de İstanbul’u temsil etmiş bir takım söyle. | 18 |
| [D54-04](#d54-04) | Gol krallığı deyince aklına kim geliyor? Süper Lig’den bir isim yaz. | 51 |
| [D54-05](#d54-05) | Türkiye adına Avrupa Şampiyonası’nda gol sevinci yaşamış bir futbolcu söyle. | 16 |
| [D54-06](#d54-06) | 2002’de dünya üçüncüsü olan kadrodan kimi hatırlıyorsun? | 23 |
| [D54-07](#d54-07) | EURO 2008’deki Türkiye kadrosundan bir isim söyle. | 23 |
| [D54-08](#d54-08) | EURO 2024’e giden Türkiye kadrosundan bir futbolcu yaz. | 26 |
| [D54-09](#d54-09) | Türkiye Kupası’nı müzesine götürmüş bir takım söyle. | 16 |
| [D54-10](#d54-10) | Türkiye Kupası finalinde oynamış bir takım yaz. Kupayı alması şart değil. | 24 |
| [D54-11](#d54-11) | 1966-2025 arasında Süper Kupa ya da Cumhurbaşkanlığı Kupası maçına çıkmış bir takım söyle. | 18 |
| [D54-12](#d54-12) | Süper Lig’de 100 gol barajına ulaşmış bir futbolcu yaz. | 35 |
| [D54-13](#d54-13) | 25 Haziran 2026’ya kadar Türkiye A Millî Takımı’nda en az 50 maça çıkan bir futbolcu söyle. | 38 |
| [D54-14](#d54-14) | Türkiye A Millî Takımı’nda en az 10 gol atan bir isim yaz. 25 Haziran 2026’ya kadar. | 16 |
| [D54-15](#d54-15) | Süper Lig’den bir gol kralı çıkarmış takım söyle. | 20 |
| [D54-16](#d54-16) | Türkiye’nin Dünya Kupası ya da Avrupa Şampiyonası finallerinde karşılaştığı bir millî takım söyle. | 21 |
| [D54-17](#d54-17) | Dünya Kupası elemelerinde Türkiye’nin karşısına çıkmış bir millî takım yaz. | 44 |
| [D54-18](#d54-18) | Avrupa kupalarında Türkiye’yi temsil etmiş bir kulüp söyle. | 34 |
| [D54-19](#d54-19) | Galatasaray’ın Şampiyonlar Ligi’nde karşısına çıkmış bir takım yaz. | 69 |
| [D54-20](#d54-20) | Fenerbahçe’nin Şampiyonlar Ligi’nde oynadığı bir rakibi söyle. | 45 |
| [D54-21](#d54-21) | Beşiktaş’ın Şampiyonlar Ligi’nde oynadığı bir rakibi söyle. | 39 |
| [D54-22](#d54-22) | Trabzonspor’un Avrupa’da karşılaştığı bir takım yaz. | 70 |
| [D54-23](#d54-23) | Başakşehir’in Avrupa’da karşılaştığı bir takım yaz. | 36 |
| [D54-24](#d54-24) | Konferans Ligi’nde bir İstanbul takımına rakip olmuş kulüp söyle. | 35 |
| [D54-25](#d54-25) | Sivasspor’un Avrupa’da karşılaştığı bir takımı hatırlıyor musun? | 15 |
| [D54-26](#d54-26) | Premier League’de sahaya çıkmış bir Türk futbolcu söyle. | 25 |
| [D54-27](#d54-27) | Serie A’da oynamış bir Türk futbolcu söyle. | 23 |
| [D54-28](#d54-28) | La Liga’da forma giymiş bir Türk futbolcu hatırlıyor musun? | 24 |
| [D54-29](#d54-29) | Fransa’da Ligue 1 maçı oynamış bir Türk futbolcu söyle. | 19 |
| [D54-30](#d54-30) | Premier League’de bir Türk futbolcu oynatmış kulüp yaz. | 22 |
| [D54-31](#d54-31) | Serie A’da bir Türk futbolcu oynatmış kulüp yaz. | 20 |
| [D54-32](#d54-32) | Bundesliga’da bir Türk futbolcu oynatmış kulüp yaz. | 35 |
| [D54-33](#d54-33) | Ligue 1’de bir Türk futbolcu oynatmış kulüp yaz. | 15 |
| [D54-34](#d54-34) | 1992’den bu yana Galatasaray ve Fenerbahçe A takımlarında yer almış bir futbolcu yaz. | 32 |
| [D54-35](#d54-35) | 1992’den bu yana Fenerbahçe ve Beşiktaş A takımlarında yer almış bir futbolcu yaz. | 37 |
| [D54-36](#d54-36) | 1992’den bu yana Galatasaray ve Beşiktaş A takımlarında yer almış bir futbolcu yaz. | 20 |
| [D54-37](#d54-37) | 1999-2000’de UEFA Kupası’nı kazanan Galatasaray’dan bir futbolcu söyle. | 30 |
| [D54-38](#d54-38) | Fenerbahçe’nin Şampiyonlar Ligi’nde çeyrek final oynadığı 2007-08 kadrosundan bir isim yaz. | 28 |
| [D54-39](#d54-39) | 2016-17’de lig şampiyonu olan Beşiktaş kadrosundan kimi hatırlıyorsun? | 35 |
| [D54-40](#d54-40) | 2011-12’de Şampiyonlar Ligi’ne giden Trabzonspor kadrosundan bir futbolcu yaz. | 31 |
| [D54-41](#d54-41) | Bursaspor’un 2009-10 şampiyonluk kadrosundan bir isim söyle. | 31 |
| [D54-42](#d54-42) | Başakşehir 2019-20’de şampiyon oldu. O kadrodan bir futbolcu yaz. | 27 |
| [D54-43](#d54-43) | Sivasspor’a 2021-22’de ilk Türkiye Kupası’nı getiren kadrodan bir isim söyle. | 32 |
| [D54-44](#d54-44) | Galatasaray’ın Eylül 2013 Şampiyonlar Ligi listesinden bir futbolcu söyle. | 25 |
| [D54-45](#d54-45) | EURO 2000’de çeyrek final oynayan Türkiye kadrosundan bir futbolcu söyle. | 22 |
| [D54-46](#d54-46) | Hem Dünya Kupası hem Avrupa Şampiyonası kadrosuna girmiş bir Türk futbolcu söyle. 2024 sonuna kadar. | 18 |
| [D54-47](#d54-47) | 2016-17’de Türkiye Kupası’nı kazanan Konyaspor kadrosundan bir futbolcu söyle. | 24 |
| [D54-48](#d54-48) | 2017-18’de Türkiye Kupası’nı kazanan Akhisarspor’dan bir futbolcu yaz. | 28 |
| [D54-49](#d54-49) | Türkiye’nin üçüncü olduğu 2003 Konfederasyonlar Kupası kadrosundan bir isim söyle. | 23 |
| [D54-50](#d54-50) | Süper Lig’de en az 400 maça çıkmış bir futbolcu yaz. | 28 |

## Günlük beşli seçimi

Her güne lig/kupa, millî takım, Avrupa ve yurt dışı başlıklarından sorular dağıt. Aynı kulübün kadrosuyla Avrupa rakiplerini veya aynı ülkenin futbolcularıyla kulüplerini birlikte sorma. D54-09/10, D54-04/15, D54-06/46 ve D54-34/35/36 birbirine yakın kümelerdir. Benzer soruları farklı günlere ayır; aynı beşlide birden fazla kadro sorusu kullanma. Soru metni cevap vermemeli; futbolcu örneği ekleme.

## Cevap anahtarları ve sınırlar

<a id="d54-01"></a>
### D54-01 · Takvim 1959. İlk lig sezonundan bir takım hatırlıyor musun?

1959 baharındaki Kırmızı ve Beyaz Grup; toplam 16 kulüp. 1959–60 sezonu ayrı tutulur. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Beşiktaş; Fenerbahçe; Galatasaray.
- **60 puan:** Altay; Fatih Karagümrük; Gençlerbirliği; Göztepe; MKE Ankaragücü.
- **80 puan:** Karşıyaka; İstanbulspor.
- **100 puan:** Adalet; Ankara Demirspor; Beykoz; Hacettepe; Vefa; İzmirspor.

Kaynak: [RSSSF — Turkey, Final Tables (1959–1996/97)](https://www.rsssf.org/tablest/turkhist.html).

Cevap kümesi önceki K50 kaydından taşındı; bu çalışmada tarihsel kaynak baştan taranmadı. Yeni soru kimliği eski yayını değiştirmez.

<a id="d54-02"></a>
### D54-02 · Süper Lig’i ilk üçte bitirmiş bir takım söyle.

Sezon sonu sırası esas. 1959 iki gruplu ilk sezon dahil değil. 1962–63 şampiyonluk grubu nihai sıralaması esas; ilk grup sıralaması değil. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Beşiktaş; Fenerbahçe; Galatasaray; Trabzonspor.
- **40 puan:** Bursaspor; Konyaspor; Samsunspor; Sivasspor; İstanbul Başakşehir.
- **60 puan:** Altay; Eskişehirspor; Gaziantepspor; Gençlerbirliği; Göztepe.
- **80 puan:** Adanaspor; Boluspor; Malatyaspor.
- **100 puan:** Zonguldakspor.

Kaynak: [RSSSF — Turkey, Final Tables (1959–1996/97)](https://www.rsssf.org/tablest/turkhist.html), [RSSSF — Turkey 1997/98](https://www.rsssf.org/tablest/tur98.html), [RSSSF — Turkey 1998/99](https://www.rsssf.org/tablest/tur99.html), [RSSSF — Turkey 1999/00](https://www.rsssf.org/tablest/tur00.html), [RSSSF — Turkey 2000/01](https://www.rsssf.org/tablest/tur01.html), [RSSSF — Turkey 2001/02](https://www.rsssf.org/tablest/tur02.html), [RSSSF — Turkey 2002/03](https://www.rsssf.org/tablest/tur03.html), [RSSSF — Turkey 2003/04](https://www.rsssf.org/tablest/tur04.html), [RSSSF — Turkey 2004/05](https://www.rsssf.org/tablest/tur05.html), [RSSSF — Turkey 2005/06](https://www.rsssf.org/tablest/tur06.html), [RSSSF — Turkey 2006/07](https://www.rsssf.org/tablest/tur07.html), [RSSSF — Turkey 2007/08](https://www.rsssf.org/tablest/tur08.html), [RSSSF — Turkey 2008/09](https://www.rsssf.org/tablest/tur09.html), [RSSSF — Turkey 2009/10](https://www.rsssf.org/tablest/tur2010.html), [RSSSF — Turkey 2010/11](https://www.rsssf.org/tablest/tur2011.html), [RSSSF — Turkey 2011/12](https://www.rsssf.org/tablest/tur2012.html), [RSSSF — Turkey 2012/13](https://www.rsssf.org/tablest/tur2013.html), [RSSSF — Turkey 2013/14](https://www.rsssf.org/tablest/tur2014.html), [RSSSF — Turkey 2014/15](https://www.rsssf.org/tablest/tur2015.html), [RSSSF — Turkey 2015/16](https://www.rsssf.org/tablest/tur2016.html), [RSSSF — Turkey 2016/17](https://www.rsssf.org/tablest/tur2017.html), [RSSSF — Turkey 2017/18](https://www.rsssf.org/tablest/tur2018.html), [RSSSF — Turkey 2018/19](https://www.rsssf.org/tablest/tur2019.html), [RSSSF — Turkey 2019/20](https://www.rsssf.org/tablest/tur2020.html), [RSSSF — Turkey 2020/21](https://www.rsssf.org/tablest/tur2021.html), [RSSSF — Turkey 2021/22](https://www.rsssf.org/tablest/tur2022.html), [RSSSF — Turkey 2022/23](https://www.rsssf.org/tablest/tur2023.html), [RSSSF — Turkey 2023/24](https://www.rsssf.org/tablest/tur2024.html), [RSSSF — Turkey 2024/25](https://www.rsssf.org/tablest/tur2025.html), [RSSSF — Turkey 2025/26](https://www.rsssf.org/tablest/tur2026.html).

Cevap kümesi önceki K50 kaydından taşındı; bu çalışmada tarihsel kaynak baştan taranmadı. Yeni soru kimliği eski yayını değiştirmez.

<a id="d54-03"></a>
### D54-03 · Süper Lig’de İstanbul’u temsil etmiş bir takım söyle.

Kulübün İstanbul temsilcisi olduğu katılımlar; sponsorlar ve ilçe adları ayrıca takım sayılmaz. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Beşiktaş; Fenerbahçe; Galatasaray.
- **40 puan:** İstanbul Başakşehir.
- **60 puan:** Fatih Karagümrük; Kasımpaşa; Eyüpspor.
- **80 puan:** Sarıyer; İstanbulspor.
- **100 puan:** Adalet; Beykoz; Beyoğluspor; Feriköy; Pendikspor; Vefa; Yeşildirek; Zeytinburnuspor; Ümraniyespor.

Kaynak: [RSSSF — Turkey, Final Tables (1959–1996/97)](https://www.rsssf.org/tablest/turkhist.html), [RSSSF — Turkey 1997/98](https://www.rsssf.org/tablest/tur98.html), [RSSSF — Turkey 1998/99](https://www.rsssf.org/tablest/tur99.html), [RSSSF — Turkey 1999/00](https://www.rsssf.org/tablest/tur00.html), [RSSSF — Turkey 2000/01](https://www.rsssf.org/tablest/tur01.html), [RSSSF — Turkey 2001/02](https://www.rsssf.org/tablest/tur02.html), [RSSSF — Turkey 2002/03](https://www.rsssf.org/tablest/tur03.html), [RSSSF — Turkey 2003/04](https://www.rsssf.org/tablest/tur04.html), [RSSSF — Turkey 2004/05](https://www.rsssf.org/tablest/tur05.html), [RSSSF — Turkey 2005/06](https://www.rsssf.org/tablest/tur06.html), [RSSSF — Turkey 2006/07](https://www.rsssf.org/tablest/tur07.html), [RSSSF — Turkey 2007/08](https://www.rsssf.org/tablest/tur08.html), [RSSSF — Turkey 2008/09](https://www.rsssf.org/tablest/tur09.html), [RSSSF — Turkey 2009/10](https://www.rsssf.org/tablest/tur2010.html), [RSSSF — Turkey 2010/11](https://www.rsssf.org/tablest/tur2011.html), [RSSSF — Turkey 2011/12](https://www.rsssf.org/tablest/tur2012.html), [RSSSF — Turkey 2012/13](https://www.rsssf.org/tablest/tur2013.html), [RSSSF — Turkey 2013/14](https://www.rsssf.org/tablest/tur2014.html), [RSSSF — Turkey 2014/15](https://www.rsssf.org/tablest/tur2015.html), [RSSSF — Turkey 2015/16](https://www.rsssf.org/tablest/tur2016.html), [RSSSF — Turkey 2016/17](https://www.rsssf.org/tablest/tur2017.html), [RSSSF — Turkey 2017/18](https://www.rsssf.org/tablest/tur2018.html), [RSSSF — Turkey 2018/19](https://www.rsssf.org/tablest/tur2019.html), [RSSSF — Turkey 2019/20](https://www.rsssf.org/tablest/tur2020.html), [RSSSF — Turkey 2020/21](https://www.rsssf.org/tablest/tur2021.html), [RSSSF — Turkey 2021/22](https://www.rsssf.org/tablest/tur2022.html), [RSSSF — Turkey 2022/23](https://www.rsssf.org/tablest/tur2023.html), [RSSSF — Turkey 2023/24](https://www.rsssf.org/tablest/tur2024.html), [RSSSF — Turkey 2024/25](https://www.rsssf.org/tablest/tur2025.html), [RSSSF — Turkey 2025/26](https://www.rsssf.org/tablest/tur2026.html).

Cevap kümesi önceki K50 kaydından taşındı; bu çalışmada tarihsel kaynak baştan taranmadı. Yeni soru kimliği eski yayını değiştirmez.

<a id="d54-04"></a>
### D54-04 · Gol krallığı deyince aklına kim geliyor? Süper Lig’den bir isim yaz.

1959–2025/26, tüm dönem; ortak gol kralları dahil. Erkekler ulusal üst lig; kupa/Avrupa golleri ve 1959 öncesi turnuvalar dışarıda. Aynı kişi tek cevap. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Alex de Souza; Burak Yılmaz; Hakan Şükür; Mauro Icardi; Metin Oktay; Tanju Çolak; Victor Osimhen.
- **40 puan:** Aykut Kocaman; Bafétimbi Gomis; Enner Valencia; Fatih Tekke; Feyyaz Uçar; Mario Gómez; Semih Şentürk; Şota Arveladze; Paul Onuachu.
- **60 puan:** Alexander Sørloth; Arif Erdem; Cemil Turan; Fethi Heper; Gökhan Ünal; Mbaye Diagne; Milan Baroš; Mustafa Denizli; Okan Yılmaz; Selçuk Yula; Serkan Aykut; Vágner Love; İlhan Mansız; Eldor Shomurodov.
- **80 puan:** Aaron Boupendza; Aatif Chahechouhe; Ariza Makukula; Bülent Uygun; Fernandão; Fevzi Zemzem; Necmi Perekli; Ogün Altıparmak; Osman Arpacıoğlu; Umut Bozok; Zafer Biryol.
- **100 puan:** Ali Osman Renklibay; Aykut Yiğit; Bahtiyar Yorulmaz; Bora Öztürk; Ertan Adatepe; Fikri Elma; Güven Önüt; Tarik Hodžić; Ömer Kaner; Özer Umdu.

Kaynak: [TFF — Süper Lig tarihçesi, şampiyonlar ve gol kralları](https://www.tff.org/default.aspx?pageID=545), [RSSSF — Turkey, List of Topscorers](https://www.rsssf.org/tablest/turktops.html).

Cevap kümesi önceki K50 kaydından taşındı; bu çalışmada tarihsel kaynak baştan taranmadı. Yeni soru kimliği eski yayını değiştirmez.

<a id="d54-05"></a>
### D54-05 · Türkiye adına Avrupa Şampiyonası’nda gol sevinci yaşamış bir futbolcu söyle.

Yalnız final turnuvaları; elemeler, seri penaltılar ve kendi kalesine goller hariç. Kesim EURO 2024 final turnuvası sonu. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Semih Şentürk; Arda Turan; Arda Güler.
- **40 puan:** Hakan Şükür; Merih Demiral; Nihat Kahveci; Burak Yılmaz.
- **60 puan:** Hakan Çalhanoğlu; Kerem Aktürkoğlu; Cenk Tosun.
- **80 puan:** İrfan Can Kahveci; Ozan Tufan; Mert Müldür.
- **100 puan:** Okan Buruk; Uğur Boral; Samet Akaydin.

Kaynak: [UEFA — Türkiye Avrupa Şampiyonası kayıtları](https://www.uefa.com/news/0253-0d8226a55a87-32099f64e213-1000--uefa-european-championship-records-turkey/).

Cevap kümesi önceki K50 kaydından taşındı; bu çalışmada tarihsel kaynak baştan taranmadı. Yeni soru kimliği eski yayını değiştirmez.

<a id="d54-06"></a>
### D54-06 · 2002’de dünya üçüncüsü olan kadrodan kimi hatırlıyorsun?

Yalnız 2002 final turnuvasının forma numaralı nihai listesi; teknik ekip, eleme/aday kadro ve ek sezon kayıtları hariç. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Rüştü Reçber; Hakan Şükür; Hasan Şaş; İlhan Mansız.
- **40 puan:** Bülent Korkmaz; Alpay Özalan; Yıldıray Baştürk; Emre Belözoğlu; Ümit Davala.
- **60 puan:** Fatih Akyel; Ümit Özat; Hakan Ünsal; Okan Buruk; Tugay Kerimoğlu; Ergün Penbe.
- **80 puan:** Mustafa İzzet; Tayfur Havutçu; Abdullah Ercan; Arif Erdem; Nihat Kahveci.
- **100 puan:** Ömer Çatkıç; Zafer Özgültekin; Emre Aşık.

Kaynak: [DFB — Türkiye, 2002 Dünya Kupası kadrosu ve maçları](https://datencenter.dfb.de/en/competitions/fifa-world-cup/seasons/2002-in-japan-south-korea/teams/tuerkiye?datacenter_name=data-center).

Cevap kümesi önceki K50 kaydından taşındı; bu çalışmada tarihsel kaynak baştan taranmadı. Yeni soru kimliği eski yayını değiştirmez.

<a id="d54-07"></a>
### D54-07 · EURO 2008’deki Türkiye kadrosundan bir isim söyle.

Turnuva öncesindeki son 23 kişilik kadro; geniş aday kadro değil. Maçta süre alma şartı yok. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Rüştü Reçber; Arda Turan; Nihat Kahveci; Semih Şentürk.
- **40 puan:** Volkan Demirel; Emre Belözoğlu; Hamit Altıntop; Tuncay Şanlı.
- **60 puan:** Servet Çetin; Hakan Balta; Uğur Boral; Mehmet Aurélio; Mehmet Topal; Gökdeniz Karadeniz.
- **80 puan:** Sabri Sarıoğlu; Gökhan Zan; Emre Aşık; Tümer Metin; Colin Kazım-Richards.
- **100 puan:** Tolga Zengin; Emre Güngör; Ayhan Akman; Mevlüt Erdinç.

Kaynak: [TFF — EURO 2008 nihai kadro](https://www.tff.org/default.aspx?ftxtID=4190&pageID=715).

Cevap kümesi önceki K50 kaydından taşındı; bu çalışmada tarihsel kaynak baştan taranmadı. Yeni soru kimliği eski yayını değiştirmez.

<a id="d54-08"></a>
### D54-08 · EURO 2024’e giden Türkiye kadrosundan bir futbolcu yaz.

Nihai turnuva listesi; ön aday listesi değil. Süre alma şartı yok. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Mert Günok; Ferdi Kadıoğlu; Merih Demiral; Arda Güler.
- **40 puan:** Mert Müldür; Samet Akaydin; Hakan Çalhanoğlu; Barış Alper Yılmaz; Kenan Yıldız.
- **60 puan:** Abdülkerim Bardakcı; İsmail Yüksek; Kaan Ayhan; Orkun Kökçü; Cenk Tosun.
- **80 puan:** Zeki Çelik; Okay Yokuşlu; Salih Özcan; İrfan Can Kahveci; Kerem Aktürkoğlu; Yunus Akgün.
- **100 puan:** Altay Bayındır; Uğurcan Çakır; Ahmetcan Kaplan; Bertuğ Yıldırım; Semih Kılıçsoy; Yusuf Yazıcı.

Kaynak: [TFF — EURO 2024 kadro](https://www.tff.org/default.aspx?pageID=1645), [TFF — Çekya–Türkiye, 26 Haziran 2024](https://www.tff.org/Default.aspx?ftxtId=44693&pageId=200).

Cevap kümesi önceki K50 kaydından taşındı; bu çalışmada tarihsel kaynak baştan taranmadı. Yeni soru kimliği eski yayını değiştirmez.

<a id="d54-09"></a>
### D54-09 · Türkiye Kupası’nı müzesine götürmüş bir takım söyle.

1962-63’ten 2025-26 sonuna kadar Türkiye Kupası şampiyonları. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Galatasaray; Beşiktaş; Trabzonspor; Fenerbahçe.
- **60 puan:** Altay; Gençlerbirliği; MKE Ankaragücü; Göztepe; Kocaelispor; Bursaspor; Akhisarspor; Kayserispor; Konyaspor; Sivasspor.
- **100 puan:** Eskişehirspor; Sakaryaspor.

Kaynak: [RSSSF: Türkiye Kupası finalleri](https://www.rsssf.org/tablest/turkcuphist.html).

<a id="d54-10"></a>
### D54-10 · Türkiye Kupası finalinde oynamış bir takım yaz. Kupayı alması şart değil.

1962-63 ile 2025-26 arasındaki final eşleşmeleri; çift maçlı final tek katılımdır. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Galatasaray; Beşiktaş; Trabzonspor; Fenerbahçe.
- **60 puan:** Altay; Gençlerbirliği; MKE Ankaragücü; Göztepe; Kocaelispor; Bursaspor; Akhisarspor; Kayserispor; Konyaspor; Sivasspor; İstanbul Başakşehir; Antalyaspor; Alanyaspor; Adana Demirspor; Mersin İdman Yurdu; Samsunspor.
- **100 puan:** Eskişehirspor; Sakaryaspor; Boluspor; Kayseri Erciyesspor.

Kaynak: [RSSSF: Türkiye Kupası finalleri](https://www.rsssf.org/tablest/turkcuphist.html).

<a id="d54-11"></a>
### D54-11 · 1966-2025 arasında Süper Kupa ya da Cumhurbaşkanlığı Kupası maçına çıkmış bir takım söyle.

Süper Kupa ve eski Cumhurbaşkanlığı Kupası; 1981’deki adı Devlet Başkanlığı Kupası. 2000 Atatürk Kupası hariç. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Galatasaray; Beşiktaş; Fenerbahçe; Trabzonspor.
- **60 puan:** Akhisarspor; MKE Ankaragücü; Göztepe; Konyaspor; Bursaspor; Altay; Antalyaspor; Gençlerbirliği; İstanbul Başakşehir; Kayserispor; Kocaelispor; Sivasspor.
- **100 puan:** Eskişehirspor; Sakaryaspor.

Kaynak: [RSSSF: Cumhurbaşkanlığı Kupası ve Süper Kupa finalleri](https://www.rsssf.org/tablest/turksupcuphist.html).

<a id="d54-12"></a>
### D54-12 · Süper Lig’de 100 gol barajına ulaşmış bir futbolcu yaz.

1959’dan beri Süper Lig’de en az 100 gol; kupalar hariç. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Hakan Şükür; Tanju Çolak; Metin Oktay; Burak Yılmaz; Alex de Souza; Edin Višća.
- **60 puan:** Hami Mandıralı; Aykut Kocaman; Feyyaz Uçar; Serkan Aykut; Fevzi Zemzem; Necati Ateş; Cenk İşler; Ümit Karan; Saffet Sancaklı; Fatih Tekke; Mehmet Özdilek; Elvir Bolić; Ertan Adatepe; Mustafa Denizli; Oktay Derelioğlu; Cemil Turan; Osman Arpacıoğlu; Cenk Tosun; Mert Nobre; Zafer Tüzün; Ogün Altıparmak; Sergen Yalçın; Arif Erdem; Gökmen Özdenak; Gökhan Ünal.
- **100 puan:** Umut Bulut; Fikri Elma; Ertuğrul Sağlam; Halil İbrahim Eren.

Kaynak: [Süper Lig: 100’ler kulübü](https://tr.wikipedia.org/wiki/100%27ler_kul%C3%BCb%C3%BC).

<a id="d54-13"></a>
### D54-13 · 25 Haziran 2026’ya kadar Türkiye A Millî Takımı’nda en az 50 maça çıkan bir futbolcu söyle.

RSSSF’nin 25 Haziran 2026 tarihli son maça kadar saydığı A millî maçlar. Genç millî takımlar dahil değil. Bu sorunun özel bitiş tarihi 25 Haziran 2026’dır.

- **20 puan:** Rüştü Reçber; Hakan Şükür; Hakan Çalhanoğlu; Emre Belözoğlu; Arda Turan; Tuncay Şanlı; Burak Yılmaz; Nihat Kahveci.
- **60 puan:** Bülent Korkmaz; Tugay Kerimoğlu; Alpay Özalan; Hamit Altıntop; Mehmet Topal; Ogün Temizkanoğlu; Kaan Ayhan; Oğuz Çetin; Gökhan Gönül; Ozan Tufan; Merih Demiral; Caner Erkin; Fatih Akyel; Zeki Çelik; Volkan Demirel; Selçuk İnan; Çağlar Söyüncü; Arif Erdem; Servet Çetin; Okan Buruk; Kerem Aktürkoğlu; Orkun Kökçü; Cenk Tosun; Nuri Şahin; Fatih Terim; Cengiz Ünder; Gökdeniz Karadeniz.
- **100 puan:** Abdullah Ercan; Recep Çetin; Hakan Balta.

Kaynak: [RSSSF: Türkiye millî takım rekorları](https://www.rsssf.org/miscellaneous/tur-recintlp.html).

<a id="d54-14"></a>
### D54-14 · Türkiye A Millî Takımı’nda en az 10 gol atan bir isim yaz. 25 Haziran 2026’ya kadar.

RSSSF’nin son dahil ettiği maç 25 Haziran 2026; yalnız erkek A millî maçları. Bu sorunun özel bitiş tarihi 25 Haziran 2026’dır.

- **20 puan:** Hakan Şükür; Burak Yılmaz; Hakan Çalhanoğlu; Tuncay Şanlı; Metin Oktay; Nihat Kahveci; Arda Turan.
- **60 puan:** Lefter Küçükandonyadis; Cenk Tosun; Cemil Turan; Kerem Aktürkoğlu; Cengiz Ünder; Arif Erdem.
- **100 puan:** Zeki Rıza Sporel; Ertuğrul Sağlam; Umut Bulut.

Kaynak: [RSSSF: Türkiye millî takım rekorları](https://www.rsssf.org/miscellaneous/tur-recintlp.html).

<a id="d54-15"></a>
### D54-15 · Süper Lig’den bir gol kralı çıkarmış takım söyle.

1959 ile 2025-26 arasında gol kralının o sezon ligde oynadığı kulüpler; ortak krallar dahil. Diagne’nin 2018-19’daki iki takımı da kabul edilir. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Galatasaray; Fenerbahçe; Trabzonspor; Beşiktaş.
- **60 puan:** Bursaspor; MKE Ankaragücü; Samsunspor; Kayserispor; Adanaspor; Kasımpaşa; Göztepe; Altay; Konyaspor; Sivasspor; Alanyaspor; Hatayspor; İstanbul Başakşehir.
- **100 puan:** Eskişehirspor; Ankara Demirspor; Sakaryaspor.

Kaynak: [TFF: Süper Lig gol kralları](https://www.tff.org/default.aspx?pageID=545).

<a id="d54-16"></a>
### D54-16 · Türkiye’nin Dünya Kupası ya da Avrupa Şampiyonası finallerinde karşılaştığı bir millî takım söyle.

1954 ve 2002 Dünya Kupaları; 1996-2024 Avrupa Şampiyonaları. Elemeler dahil değil. Batı Almanya tarihsel adıyla ayrı kabul edilir. 2026 Dünya Kupası bu sorunun kapsamında değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **60 puan:** Avusturya; Belçika; Hırvatistan; Çekya; Danimarka; Gürcistan; Almanya; İtalya; Hollanda; Portekiz; İspanya; İsveç; İsviçre; Galler; Brezilya; Kosta Rika; Japonya; Senegal; Güney Kore.
- **100 puan:** Çin; Batı Almanya.

Kaynak: [Türkiye: Avrupa Şampiyonası maçları](https://en.wikipedia.org/wiki/Turkey_at_the_UEFA_European_Championship), [DFB — Türkiye, 2002 Dünya Kupası kadrosu ve maçları](https://datencenter.dfb.de/en/competitions/fifa-world-cup/seasons/2002-in-japan-south-korea/teams/tuerkiye?datacenter_name=data-center), [RSSSF: Türkiye A millî maç arşivi](https://www.rsssf.org/tablest/turk-intres.html).

<a id="d54-17"></a>
### D54-17 · Dünya Kupası elemelerinde Türkiye’nin karşısına çıkmış bir millî takım yaz.

Arşivde World Cup Qualifying olarak işaretli, 1 Haziran 2026 öncesinde oynanan A millî maçlar. Final turnuvaları ve hazırlık maçları dahil değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **60 puan:** İspanya; Norveç; Sovyetler Birliği; Portekiz; Romanya; Çekoslovakya; Kuzey İrlanda; Lüksemburg; İtalya; İsviçre; Malta; Avusturya; İzlanda; Galler; Finlandiya; İngiltere; Polonya; San Marino; Hollanda; Belçika; Moldova; İsveç; Azerbaycan; Slovakya; Kuzey Makedonya; Gürcistan; Yunanistan; Kazakistan; Danimarka; Ukrayna; Arnavutluk; Ermenistan; Bosna-Hersek; Estonya; Macaristan; Andorra; Hırvatistan; Kosova; Letonya; Karadağ; Cebelitarık; Bulgaristan.
- **100 puan:** Suriye; Doğu Almanya.

Kaynak: [RSSSF: Türkiye A millî maç arşivi](https://www.rsssf.org/tablest/turk-intres.html).

<a id="d54-18"></a>
### D54-18 · Avrupa kupalarında Türkiye’yi temsil etmiş bir kulüp söyle.

UEFA kulüp turnuvaları; eleme ve Intertoto dahil. Balkan Kupası ve kadın futbolu dahil değil. İlk katılım 2026-27 veya sonrasıysa alınmaz. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Galatasaray; Fenerbahçe; Beşiktaş; Trabzonspor.
- **60 puan:** İstanbul Başakşehir; Bursaspor; Sivasspor; Ankaraspor; Gaziantepspor; Gençlerbirliği; Samsunspor; Kocaelispor; Antalyaspor; Altay; İstanbulspor; Kayserispor; Konyaspor; Göztepe; Denizlispor; Adana Demirspor; MKE Ankaragücü; Yeni Malatyaspor; Kardemir Karabükspor; Adanaspor; Malatyaspor; Orduspor; Mersin İdman Yurdu; Akhisarspor; Alanyaspor; Çaykur Rizespor.
- **100 puan:** Eskişehirspor; Kayseri Erciyesspor; Sakaryaspor; Boluspor.

Kaynak: [Türk kulüplerinin Avrupa kupaları geçmişi](https://en.wikipedia.org/wiki/Turkish_football_clubs_in_European_competitions).

<a id="d54-19"></a>
### D54-19 · Galatasaray’ın Şampiyonlar Ligi’nde karşısına çıkmış bir takım yaz.

Şampiyon Kulüpler Kupası eski adı dahil; eleme, grup/lig ve eleme aşaması maçları. 1955–56–2025–26; UEFA Kupası, Kupa Galipleri Kupası ve Süper Kupa hariç. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Barcelona; Bayern Münih; Borussia Dortmund; Chelsea; Juventus; Liverpool; Manchester United; Milan; Real Madrid; Arsenal; Manchester City.
- **40 puan:** Atletico Madrid; Lazio; PSV; Paris Saint-Germain; Rangers; Roma; Schalke 04; Benfica; Porto; Ajax.
- **60 puan:** Athletic Bilbao; Bordeaux; CSKA Moskova; Club Brugge; Deportivo La Coruna; Hertha Berlin; Kopenhag; Monaco; Olympiakos; Rapid Wien; Sparta Praha; Spartak Moskova; Sturm Graz; Anderlecht; Young Boys; Eintracht Frankfurt.
- **80 puan:** Braga; CFR Cluj; CSKA Sofya; Dinamo Bükreş; Ferencváros; Grasshoppers; IFK Göteborg; Levski Sofia; Lokomotiv Moskova; Nantes; Sion; St. Gallen; Steaua Bükreş; FC Zürich; Molde; Bodø/Glimt; Union Saint-Gilloise.
- **100 puan:** Avenir Beggen; Cork City; Legia Varşova; Mlada Boleslav; Neuchatel Xamax; Parma; Polonia Bytom; Real Sociedad; Rosenborg; Spartak Trnava; Vllaznia; Waterford; Astana; Žalgiris; Olimpija Ljubljana.

Kaynak: [Galatasaray — Avrupa Kupalarında Galatasaray](https://www.galatasaray.org/s/avrupa-kupalarinda-galatasaray/26).

Cevap kümesi önceki K50 kaydından taşındı; bu çalışmada tarihsel kaynak baştan taranmadı. Yeni soru kimliği eski yayını değiştirmez.

<a id="d54-20"></a>
### D54-20 · Fenerbahçe’nin Şampiyonlar Ligi’nde oynadığı bir rakibi söyle.

Şampiyon Kulüpler Kupası ve Şampiyonlar Ligi; elemeler dahil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Juventus; Manchester United; Barcelona; Milan; Inter.
- **60 puan:** Nice; 1. FC Nürnberg; Anderlecht; Manchester City; Ajax; Jeunesse Esch; Ruch Chorzów; Benfica; PSV Eindhoven; Bohemians Praha; Bordeaux; IFK Göteborg; Sparta Prag; Maccabi Tel Aviv; Rapid Wien; Rangers; Bayer Leverkusen; Lyon; Feyenoord; Schalke 04; B36; Dinamo Kiev; CSKA Moskova; Sevilla; Chelsea; MTK Budapest; Partizan; Porto; Arsenal; Young Boys; FC Vaslui; Spartak Moscow; Red Bull Salzburg; Shakhtar Donetsk; Monaco; Lugano; Lille.
- **100 puan:** Csepel; DWS; Carl Zeiss Jena.

Kaynak: [Fenerbahçe: Avrupa maçları](https://en.wikipedia.org/wiki/Fenerbah%C3%A7e_S.K._in_European_football).

<a id="d54-21"></a>
### D54-21 · Beşiktaş’ın Şampiyonlar Ligi’nde oynadığı bir rakibi söyle.

Şampiyon Kulüpler Kupası ve Şampiyonlar Ligi; elemeler dahil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Real Madrid; Bayern Münih; Milan; Barcelona; Liverpool; Manchester United.
- **60 puan:** Rapid Wien; Ajax; Aston Villa; Dinamo Kiev; Malmö; PSV Eindhoven; IFK Göteborg; Rosenborg; Maribor; Paris Saint-Germain; Hapoel Haifa; Levski Sofia; Lokomotiv Moskova; Leeds United; Chelsea; Sparta Prag; Lazio; Sheriff Tiraspol; FC Zürich; Porto; Marseille; CSKA Moskova; Wolfsburg; Feyenoord; Arsenal; Napoli; Benfica; RB Leipzig; Monaco; PAOK; Sporting CP; Borussia Dortmund.
- **100 puan:** Dinamo Tirana.

Kaynak: [Beşiktaş: Avrupa maçları](https://en.wikipedia.org/wiki/Be%C5%9Fikta%C5%9F_J.K._in_European_football).

<a id="d54-22"></a>
### D54-22 · Trabzonspor’un Avrupa’da karşılaştığı bir takım yaz.

UEFA kulüp kupaları; elemeler ve Intertoto dahil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Liverpool; Inter; Barcelona; Juventus.
- **60 puan:** B 1903; Hajduk Split; Szombierki Bytom; Dinamo Kiev; 1. FC Kaiserslautern; Dnipro Dnipropetrovsk; Bray Wanderers; Dinamo Zagreb; Lyon; TPS; Atlético Madrid; Valletta; Cagliari; Dinamo București; Aston Villa; Lazio; Žalgiris; Deportivo La Coruña; Slovan Bratislava; Bodø/Glimt; Schalke 04; Dundee United; VfL Bochum; Wisła Kraków; Perugia; Hamburger SV; Villarreal; Skonto; Athletic Bilbao; Anorthosis Famagusta; APOEL; Osasuna; Vllaznia Shkodër; Oțelul Galați; Toulouse; Benfica; Lille; CSKA Moskova; PSV Eindhoven; Videoton; Derry City; Dinamo Minsk; Kukësi; Apollon Limassol; Legia Warsaw; Rostov; Metalist Kharkiv; Lokeren; Napoli; Rabotnički; Sparta Prag; AEK Athens; Getafe; Basel; Krasnodar; Molde; Roma; FC København; Ferencváros; Red Star Belgrade; Monaco; Ružomberok; Rapid Wien; St. Gallen.
- **100 puan:** ÍA; Differdange 03.

Kaynak: [Trabzonspor: Avrupa maçları](https://en.wikipedia.org/wiki/Trabzonspor_in_European_football).

<a id="d54-23"></a>
### D54-23 · Başakşehir’in Avrupa’da karşılaştığı bir takım yaz.

UEFA kulüp kupaları; elemeler ve Intertoto dahil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Manchester United.
- **60 puan:** AZ Alkmaar; Rijeka; Shakhtar Donetsk; Club Brugge; Sevilla; Braga; Ludogorets Razgrad; Hoffenheim; Burnley; Olympiacos; Roma; Borussia Mönchengladbach; Wolfsberger AC; Sporting CP; FC København; Paris Saint-Germain; RB Leipzig; Maccabi Netanya; Antwerp; Fiorentina; Heart of Midlothian; Gent; Iberia 1999; St Patrick's Athletic; Rapid Wien; Celje; 1. FC Heidenheim; Cercle Brugge; Cherno More; Viking; Universitatea Craiova.
- **100 puan:** Breiðablik; RFS; La Fiorita; Petrocub Hîncești.

Kaynak: [Başakşehir: Avrupa maçları](https://en.wikipedia.org/wiki/%C4%B0stanbul_Ba%C5%9Fak%C5%9Fehir_F.K.).

<a id="d54-24"></a>
### D54-24 · Konferans Ligi’nde bir İstanbul takımına rakip olmuş kulüp söyle.

2021-22 ile 2025-26 arası Konferans Ligi. Fenerbahçe, Beşiktaş ve Başakşehir’in oynadığı maçlar; elemeler dahil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **60 puan:** Slavia Prague; Zimbru Chișinău; Maribor; Twente; Ludogorets Razgrad; Nordsjælland; Spartak Trnava; Union Saint-Gilloise; Olympiacos; Tirana; Neftçi; Dinamo Kiev; Club Brugge; Lugano; Bodø/Glimt; St Patrick's Athletic; Lausanne-Sport; Maccabi Netanya; Antwerp; Fiorentina; Heart of Midlothian; Gent; Iberia 1999; Rapid Wien; Celje; FC København; 1. FC Heidenheim; Cercle Brugge; Cherno More; Viking; Universitatea Craiova.
- **100 puan:** Breiðablik; RFS; La Fiorita; Petrocub Hîncești.

Kaynak: [Fenerbahçe: Avrupa maçları](https://en.wikipedia.org/wiki/Fenerbah%C3%A7e_S.K._in_European_football), [Beşiktaş: Avrupa maçları](https://en.wikipedia.org/wiki/Be%C5%9Fikta%C5%9F_J.K._in_European_football), [Başakşehir: Avrupa maçları](https://en.wikipedia.org/wiki/%C4%B0stanbul_Ba%C5%9Fak%C5%9Fehir_F.K.).

<a id="d54-25"></a>
### D54-25 · Sivasspor’un Avrupa’da karşılaştığı bir takımı hatırlıyor musun?

Intertoto dahil, UEFA kulüp turnuvaları ve elemeler. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **60 puan:** Braga; Anderlecht; Shakhtar Donetsk; Villarreal; Maccabi Tel Aviv; Qarabağ; Dinamo Batumi; FC København; Malmö; CFR Cluj; Slavia Prague; Fiorentina.
- **100 puan:** Grbalj; Petrocub Hîncești; Ballkani.

Kaynak: [Sivasspor: Avrupa kupası maçları](https://en.wikipedia.org/wiki/Sivasspor).

<a id="d54-26"></a>
### D54-26 · Premier League’de sahaya çıkmış bir Türk futbolcu söyle.

Kaynakta Türkiye başlığı altında listelenen futbolcular. En az bir lig maçı; alt lig, altyapı ve yalnız sözleşme imzalayanlar dahil değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Emre Belözoğlu; Tuncay Şanlı; Hakan Şükür.
- **60 puan:** Yıldıray Baştürk; Altay Bayındır; Halil Dervişoğlu; Kerim Frei; Mustafa İzzet; Ozan Kabak; Ferdi Kadıoğlu; Colin Kazim-Richards; Tugay Kerimoğlu; Alpay Özalan; Nuri Şahin; Çağlar Söyüncü; Gökhan Töre; Cenk Tosun; Ozan Tufan; Enes Ünal; Cengiz Ünder; Hakan Ünsal; Okay Yokuşlu.
- **100 puan:** Bülent Akın; Jem Karacan; Yunus Emre Konak.

Kaynak: [Premier League: Türk futbolcular](https://en.wikipedia.org/wiki/List_of_foreign_Premier_League_players).

<a id="d54-27"></a>
### D54-27 · Serie A’da oynamış bir Türk futbolcu söyle.

Kaynakta Türkiye başlığı altında listelenen futbolcular. En az bir lig maçı; alt lig, altyapı ve yalnız sözleşme imzalayanlar dahil değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Hakan Çalhanoğlu; Emre Belözoğlu; Hakan Şükür; Metin Oktay; Kenan Yıldız.
- **60 puan:** Kaan Ayhan; Zeki Çelik; Mert Çetin; Ümit Davala; Merih Demiral; Can Bartu; Emirhan İlkhan; Semih Kılıçsoy; Lefter Küçükandonyadis; Berkan Kutlu; Mert Müldür; Okan Buruk; Salih Uçan; Cengiz Ünder.
- **100 puan:** Bülent Esel; Bülent Eken; Şükrü Gülesin; İsak Vural.

Kaynak: [Serie A: Türk futbolcular](https://en.wikipedia.org/wiki/List_of_foreign_Serie_A_players).

<a id="d54-28"></a>
### D54-28 · La Liga’da forma giymiş bir Türk futbolcu hatırlıyor musun?

Kaynakta Türkiye başlığı altında listelenen futbolcular. En az bir lig maçı; alt lig, altyapı ve yalnız sözleşme imzalayanlar dahil değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Emre Belözoğlu; Arda Güler; Nihat Kahveci; Rüştü Reçber; Arda Turan.
- **60 puan:** Hamit Altıntop; Emre Çolak; Oktay Derelioğlu; Arif Erdem; Serdar Gürler; Tayfun Korkut; İsmail Köybaşı; Ersen Martin; Mehmet Aurélio; Emre Mor; Cenk Özkacar; Nuri Şahin; Çağlar Söyüncü; Mehmet Topal; Enes Ünal; Bertuğ Yıldırım; Okay Yokuşlu.
- **100 puan:** İbrahim Kaş; Naci Ünüvar.

Kaynak: [La Liga: Türk futbolcular](https://en.wikipedia.org/wiki/List_of_foreign_La_Liga_players).

<a id="d54-29"></a>
### D54-29 · Fransa’da Ligue 1 maçı oynamış bir Türk futbolcu söyle.

Kaynakta Türkiye başlığı altında listelenen futbolcular. En az bir lig maçı; alt lig, altyapı ve yalnız sözleşme imzalayanlar dahil değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Burak Yılmaz.
- **60 puan:** Doğan Alemdar; Umut Bozok; Zeki Çelik; Mevlüt Erdinç; Serdar Gürler; Deniz Hümmet; Hasan Kabze; Colin Kazim-Richards; Lefter Küçükandonyadis; Berke Özer; Yusuf Sarı; Cengiz Ünder; Engin Verel; Yusuf Yazıcı; Bertuğ Yıldırım.
- **100 puan:** Metehan Güçlü; Atila Turan; Bülent Üçüncü.

Kaynak: [Ligue 1: Türk futbolcular](https://en.wikipedia.org/wiki/List_of_foreign_Ligue_1_players:_T).

<a id="d54-30"></a>
### D54-30 · Premier League’de bir Türk futbolcu oynatmış kulüp yaz.

Kaynakta Türkiye başlığındaki bir futbolcunun en az bir üst lig maçına çıktığı kulüpler. 2026-27’de ilk kez oluşan bağlantılar dahil değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Manchester United; Liverpool.
- **60 puan:** Bolton Wanderers; Blackburn Rovers; Newcastle United; Brentford; Fulham; Leicester City; Norwich City; Brighton & Hove Albion; Sheffield United; Aston Villa; Middlesbrough; Stoke City; West Ham United; Everton; Crystal Palace; Watford; Bournemouth; West Bromwich Albion.
- **100 puan:** Birmingham City; Reading.

Kaynak: [Premier League: Türk futbolcular](https://en.wikipedia.org/wiki/List_of_foreign_Premier_League_players).

<a id="d54-31"></a>
### D54-31 · Serie A’da bir Türk futbolcu oynatmış kulüp yaz.

Kaynakta Türkiye başlığındaki bir futbolcunun en az bir üst lig maçına çıktığı kulüpler. 2026-27’de ilk kez oluşan bağlantılar dahil değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Milan; Inter; Juventus.
- **60 puan:** Sassuolo; Roma; Hellas Verona; Lecce; Atalanta; Palermo; Fiorentina; Lazio; Torino; Parma; Sampdoria; Cagliari; Genoa; Empoli; Pisa.
- **100 puan:** SPAL; Venezia.

Kaynak: [Serie A: Türk futbolcular](https://en.wikipedia.org/wiki/List_of_foreign_Serie_A_players).

<a id="d54-32"></a>
### D54-32 · Bundesliga’da bir Türk futbolcu oynatmış kulüp yaz.

Kaynakta Türkiye başlığındaki bir futbolcunun en az bir üst lig maçına çıktığı kulüpler. 2026-27’de ilk kez oluşan bağlantılar dahil değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Bayern Münih.
- **60 puan:** Borussia Dortmund; VfL Bochum; Werder Bremen; Arminia Bielefeld; Hamburger SV; 1. FC Kaiserslautern; Schalke 04; Eintracht Frankfurt; FC Augsburg; Darmstadt 98; Energie Cottbus; Bayer Leverkusen; Fortuna Düsseldorf; FC St. Pauli; Hertha BSC; VfB Stuttgart; Hannover 96; SC Freiburg; Union Berlin; 1. FC Köln; Wolfsburg; Borussia Mönchengladbach; 1. FC Nürnberg; MSV Duisburg; Hoffenheim; Karlsruher SC; Mainz 05; Greuther Fürth; Eintracht Braunschweig; 1860 Munich; Hansa Rostock.
- **100 puan:** Alemannia Aachen; SC Paderborn; Blau-Weiß 90 Berlin.

Kaynak: [Bundesliga: Türk futbolcular ve kulüpleri](https://en.wikipedia.org/wiki/List_of_foreign_Bundesliga_players).

<a id="d54-33"></a>
### D54-33 · Ligue 1’de bir Türk futbolcu oynatmış kulüp yaz.

Kaynakta Türkiye başlığındaki bir futbolcunun en az bir üst lig maçına çıktığı kulüpler. 2026-27’de ilk kez oluşan bağlantılar dahil değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **60 puan:** Rennes; Lorient; Lille; Sochaux; Paris Saint-Germain; Saint-Étienne; Guingamp; Metz; Montpellier; Toulouse; Nice; Marseille; Reims.
- **100 puan:** Nîmes; Troyes.

Kaynak: [Ligue 1: Türk futbolcular](https://en.wikipedia.org/wiki/List_of_foreign_Ligue_1_players:_T).

<a id="d54-34"></a>
### D54-34 · 1992’den bu yana Galatasaray ve Fenerbahçe A takımlarında yer almış bir futbolcu yaz.

Her iki kulübün A takım kadrosunda da 1992 veya sonrası bir tarihte bulunmak yeterli. Süre alma şartı yok; yalnız altyapı yeterli değil. Doğrudan transfer şart değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Emre Belözoğlu; Burak Yılmaz.
- **60 puan:** Mustafa Yücedağ; Elvir Bolić; Saffet Sancaklı; Fatih Akyel; Mehmet Yozgatlı; Caner Erkin; Mehmet Topal; Tolga Ciğerci; Serdar Aziz; Garry Rodrigues; Sinan Gümüş; Emre Mor; Bruma; Bartuğ Elmaz; Kerem Aktürkoğlu; Emre Aşık; Elvir Baljić; Sergen Yalçın; Haim Revivo; Servet Çetin; Stjepan Tomas; Colin Kazim-Richards; Olcan Adın; Bilal Kısa; Şener Özbayraklı; Michy Batshuayi.
- **100 puan:** Benhur Babaoğlu; Sedat Balkanlı; Ahmet Yıldırım; Abdullah Ercan.

Kaynak: [Galatasaray ile Fenerbahçe: ortak futbolcular](https://en.wikipedia.org/wiki/The_Intercontinental_Derby_(football)).

<a id="d54-35"></a>
### D54-35 · 1992’den bu yana Fenerbahçe ve Beşiktaş A takımlarında yer almış bir futbolcu yaz.

Her iki kulübün A takım kadrosunda da 1992 veya sonrası bir tarihte bulunmak yeterli. Süre alma şartı yok; yalnız altyapı yeterli değil. Doğrudan transfer şart değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Burak Yılmaz; Rüştü Reçber.
- **60 puan:** Feyyaz Uçar; Saffet Sancaklı; Sergen Yalçın; Alpay Özalan; Oktay Derelioğlu; Tümer Metin; Egemen Korkmaz; İsmail Köybaşı; Tolgay Arslan; José Sosa; Michy Batshuayi; Umut Nayir; Cenk Tosun; Talisca; Tayfur Havutçu; Emre Aşık; Ali Güneş; Murat Şahin; Mustafa Doğan; Tayfun Korkut; Mert Nobre; Mehmet Yozgatlı; Yusuf Şimşek; Mehmet Aurélio; Uğur Boral; Mamadou Niang; Gökhan Gönül; Caner Erkin; Jeremain Lens; Josef de Souza; Salih Uçan; Mehmet Topal; Mert Günok.
- **100 puan:** Ahmet Yıldırım; Fahri Tatan.

Kaynak: [Fenerbahçe ile Beşiktaş: ortak futbolcular](https://en.wikipedia.org/wiki/Be%C5%9Fikta%C5%9F%E2%80%93Fenerbah%C3%A7e_rivalry_(football)).

<a id="d54-36"></a>
### D54-36 · 1992’den bu yana Galatasaray ve Beşiktaş A takımlarında yer almış bir futbolcu yaz.

Her iki kulübün A takım kadrosunda da 1992 veya sonrası bir tarihte bulunmak yeterli. Süre alma şartı yok; yalnız altyapı yeterli değil. Doğrudan transfer şart değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Burak Yılmaz.
- **60 puan:** Sergen Yalçın; Ayhan Akman; Gökhan Zan; Serdar Özkan; Cenk Gönen; Ryan Babel; Günay Güvenç; Emre Aşık; Adrian Ilie; Okan Buruk; Mehmet Yozgatlı; Dany Nounkeu; Caner Erkin; Mehmet Topal; Gedson Fernandes; Milot Rashica; Michy Batshuayi.
- **100 puan:** Ahmet Yıldırım; Berkant Göktan.

Kaynak: [Galatasaray ile Beşiktaş: ortak futbolcular](https://en.wikipedia.org/wiki/Be%C5%9Fikta%C5%9F%E2%80%93Galatasaray_rivalry).

<a id="d54-37"></a>
### D54-37 · 1999-2000’de UEFA Kupası’nı kazanan Galatasaray’dan bir futbolcu söyle.

1999-2000 sezonu resmî maçlarında en az bir kez oynayan oyuncular. Yalnız finalin ilk 11’i sorulmuyor. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Claudio Taffarel; Emre Belözoğlu; Gheorghe Hagi; Hakan Şükür.
- **60 puan:** Capone; Gheorghe Popescu; Bülent Korkmaz; Fatih Akyel; Bruno Quadros; Vedat İnceefe; Emrah Eren; Hakan Ünsal; Ergün Penbe; Okan Buruk; Hasan Şaş; Sergen Yalçın; Tugay Kerimoğlu; Suat Kaya; Ümit Davala; Osman Coşkun; Mehmet Yozgatlı; Saffet Akyüz; Arif Erdem.
- **100 puan:** Mehmet Bölükbaşı; Kerem İnan; Alper Tezcan; Gündüz Gürol Azer; Ceyhun Müderrisoğlu; Ahmet Yıldırım; Márcio Mixirica.

Kaynak: [1999-2000’de UEFA Kupası’nı kazanan Galatasaray’dan bir futbolcu söyle.](https://en.wikipedia.org/wiki/1999%E2%80%932000_Galatasaray_S.K._season).

<a id="d54-38"></a>
### D54-38 · Fenerbahçe’nin Şampiyonlar Ligi’nde çeyrek final oynadığı 2007-08 kadrosundan bir isim yaz.

2007-08 sezonu A takım kadrosu; sezon içi katılanlar dahil. Şampiyonlar Ligi listesiyle veya ilk 11’le sınırlı değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Roberto Carlos; Alex de Souza.
- **60 puan:** Volkan Demirel; Diego Lugano; Stephen Appiah; Yasin Çakmak; Gökçek Vederson; Kemal Aslan; Colin Kazim-Richards; Mateja Kežman; Mehmet Aurélio; Can Arat; Önder Turacı; Selçuk Şahin; Serdar Kulbilge; Semih Şentürk; Deniz Barış; Uğur Boral; Claudio Maldonado; Edu Dracena; İlhan Parlak; Gökhan Gönül; Volkan Babacan; Mert Günok; Deivid.
- **100 puan:** Ali Bilgin; Gürhan Gürsoy; Uğur Arslan Kuru.

Kaynak: [Fenerbahçe’nin Şampiyonlar Ligi’nde çeyrek final oynadığı 2007-08 kadrosundan bir isim yaz.](https://en.wikipedia.org/wiki/2007%E2%80%9308_Fenerbah%C3%A7e_S.K._season).

<a id="d54-39"></a>
### D54-39 · 2016-17’de lig şampiyonu olan Beşiktaş kadrosundan kimi hatırlıyorsun?

Sezon boyunca resmî maçta süre alan Beşiktaş oyuncuları; sezon içinde ayrılanlar dahil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Demba Ba.
- **60 puan:** Fabricio; Matej Mitrović; Adriano; Duško Tošić; Ricardo Quaresma; Veli Kavlak; Vincent Aboubakar; Atiba Hutchinson; Fatih Aksoy; Oğuzhan Özyakup; Ömer Şişmanoğlu; Tolgay Arslan; Necip Uysal; Aras Özbiliz; Cenk Tosun; Tolga Zengin; Marcelo; Andreas Beck; Atınç Nukan; Rhodolfo; Ryan Babel; Muhammed Enes Durmuş; Gökhan Gönül; Gökhan İnler; Caner Erkin; Talisca; Utku Yuvakuran; Sedat Şahintürk; Olcay Şahan; Kerim Frei.
- **100 puan:** Oğuzhan Aydoğan; Hamza Küçükköylü; Eslem Öztürk; İbrahim Tekeli.

Kaynak: [2016-17’de lig şampiyonu olan Beşiktaş kadrosundan kimi hatırlıyorsun?](https://en.wikipedia.org/wiki/2016%E2%80%9317_Be%C5%9Fikta%C5%9F_J.K._season).

<a id="d54-40"></a>
### D54-40 · 2011-12’de Şampiyonlar Ligi’ne giden Trabzonspor kadrosundan bir futbolcu yaz.

2011-12 sezonu A takım kadrosu; sezon içi transferler dahil. Yalnız Şampiyonlar Ligi listesi değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Burak Yılmaz.
- **60 puan:** Onur Kıvrak; Tolga Zengin; Marek Čech; Arkadiusz Głowacki; Piotr Brożek; Tayfun Cora; Mustafa Yumlu; Giray Kaçar; Ondřej Čelůstka; Serkan Balcı; Ferhat Öztorun; Sercan Kaya; Barış Özbek; Adrian Mierzejewski; Didier Zokora; Eren Albayrak; Gustavo Colman; Barış Ataş; Aykut Akgün; Alanzinho; Marek Sapara; Drago Gabrić; Volkan Şen; Olcan Adın; Halil Altıntop; Robert Vittek; Paulo Henrique; Paweł Brożek.
- **100 puan:** Zeki Ayvaz; Bora Sevim.

Kaynak: [2011-12’de Şampiyonlar Ligi’ne giden Trabzonspor kadrosundan bir futbolcu yaz.](https://en.wikipedia.org/wiki/2011%E2%80%9312_Trabzonspor_season).

<a id="d54-41"></a>
### D54-41 · Bursaspor’un 2009-10 şampiyonluk kadrosundan bir isim söyle.

2009-10 sezonu A takım kadrosu; sezon içinde ayrılanlar ve katılanlar dahil. Yalnız şampiyonluk maçındaki ilk 11 değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Pablo Batalla.
- **60 puan:** Yavuz Özkan; Serdar Aziz; Ömer Erdoğan; Hüseyin Çimşir; Bekir Ozan Has; Giani Kiriţă; Sercan Yıldırım; Volkan Şen; Eren Albayrak; Veli Acar; Ali Tandoğan; Turgay Bahadır; Mustafa Keçeli; Ivan Ergić; Tomáš Zápotočný; Dimitar Ivankov; Leonardo Iglesias; Yenal Tuncer; Ozan İpek; Tuna Üzümcü; İbrahim Öztürk; Halil Zeybek; Ramazan Sal; Muhammet Demir; Cihan Kaptan; Shin Young-rok; Tadeu; İsmail Özgür Göktaş.
- **100 puan:** İsa Bağcı; Ceyhun Demircan.

Kaynak: [Bursaspor’un 2009-10 şampiyonluk kadrosundan bir isim söyle.](https://en.wikipedia.org/wiki/2009%E2%80%9310_Bursaspor_season).

<a id="d54-42"></a>
### D54-42 · Başakşehir 2019-20’de şampiyon oldu. O kadrodan bir futbolcu yaz.

2019-20 sezonu A takım kadrosu; sezon içinde katılanlar ve ayrılanlar dahil. Süre alma şartı yok. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Edin Višća; Demba Ba.
- **60 puan:** Volkan Babacan; Gaël Clichy; Mehmet Topal; Alexandru Epureanu; Fredrik Gulbrandsen; Eljero Elia; İrfan Can Kahveci; Mahmut Tekdemir; Aziz Behich; Miguel Vieira; Ponck; Enzo Crivelli; Kerim Frei; Uğur Uçar; Mert Günok; Martin Škrtel; Berkay Özcan; Azubuike Okechukwu; Robinho; Júnior Caiçara; Gökhan İnler; Danijel Aleksić.
- **100 puan:** Ahmet Kıvanç; Muhammet Arslantaş; Onur Güney.

Kaynak: [Başakşehir 2019-20’de şampiyon oldu. O kadrodan bir futbolcu yaz.](https://en.wikipedia.org/wiki/2019%E2%80%9320_%C4%B0stanbul_Ba%C5%9Fak%C5%9Fehir_F.K._season).

<a id="d54-43"></a>
### D54-43 · Sivasspor’a 2021-22’de ilk Türkiye Kupası’nı getiren kadrodan bir isim söyle.

2021-22 sezonu resmî maçlarında süre alan A takım oyuncuları; yalnız final kadrosu değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **60 puan:** Uğur Çiftçi; Aaron Appindangoyé; Isaac Cofie; Dimitrios Goutas; Max Gradel; Olarenwaju Kayode; Mustapha Yatabaré; Sefa Yılmaz; Jorge Félix; Samba Camara; Moussa Konaté; Kerem Atakan Kesgin; Koray Altınay; Fredrik Ulvestad; Muammer Yıldırım; Ali Şaşal Vural; Hakan Arslan; Ziya Erdal; Fayçal Fajr; Ahmet Oğuz; Caner Osmanpaşa; Leke James; Mehmet Albayrak; Muhammed Ergin; Pedro Henrique; Azubuike Okechukwu.
- **100 puan:** Erdoğan Yeşilyurt; Emirhan Tak; Özkan Yiğiter; Emre Satılmış; Halit Çokyaşar; Kaan Onaran.

Kaynak: [Sivasspor’a 2021-22’de ilk Türkiye Kupası’nı getiren kadrodan bir isim söyle.](https://en.wikipedia.org/wiki/2021%E2%80%9322_Sivasspor_season).

<a id="d54-44"></a>
### D54-44 · Galatasaray’ın Eylül 2013 Şampiyonlar Ligi listesinden bir futbolcu söyle.

Kulübün o tarihte bildirdiği 25 kişi; 2013–14 kış güncellemesi veya sezon boyunca süre alanlar listesi değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Didier Drogba; Wesley Sneijder; Fernando Muslera; Burak Yılmaz.
- **40 puan:** Felipe Melo; Selçuk İnan; Hamit Altıntop; Bruma.
- **60 puan:** Umut Bulut; Emmanuel Eboué; Albert Riera; Semih Kaya; Hakan Balta; Sabri Sarıoğlu.
- **80 puan:** Aurélien Chedjou; Nordin Amrabat; Dany Nounkeu; Emre Çolak; Gökhan Zan.
- **100 puan:** Ceyhun Gülselam; Aydın Yılmaz; Yekta Kurtuluş; Engin Baytar; Eray İşcan; Ufuk Ceylan.

Kaynak: [Galatasaray — 3 Eylül 2013 UEFA listesi](https://www.galatasaray.org/haber/futbol/sampiyonlar-ligi/uefa-sampiyonlar-ligi-kadrosu-belli-oldu/6765).

Cevap kümesi önceki K50 kaydından taşındı; bu çalışmada tarihsel kaynak baştan taranmadı. Yeni soru kimliği eski yayını değiştirmez.

<a id="d54-45"></a>
### D54-45 · EURO 2000’de çeyrek final oynayan Türkiye kadrosundan bir futbolcu söyle.

Nihai 22 kişilik turnuva kadrosu. Aday kadro veya maçta süre alma şartı yok. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Hakan Şükür; Rüştü Reçber; Sergen Yalçın.
- **40 puan:** Okan Buruk; Tugay Kerimoğlu; Alpay Özalan; Ümit Davala.
- **60 puan:** Arif Erdem; Ergün Penbe; Hakan Ünsal; Suat Kaya; Tayfur Havutçu; Fatih Akyel.
- **80 puan:** Ogün Temizkanoğlu; Tayfun Korkut; Abdullah Ercan; Oktay Derelioğlu; Mustafa İzzet.
- **100 puan:** Fevzi Tuncay; Ömer Çatkıç; Osman Özköylü; Ayhan Akman.

Kaynak: [11v11 — Türkiye EURO2000 nihai kadrosu](https://www.11v11.com/competitions/uefa-european-championship/2000/squads/turkey/).

Cevap kümesi önceki K50 kaydından taşındı; bu çalışmada tarihsel kaynak baştan taranmadı. Yeni soru kimliği eski yayını değiştirmez.

<a id="d54-46"></a>
### D54-46 · Hem Dünya Kupası hem Avrupa Şampiyonası kadrosuna girmiş bir Türk futbolcu söyle. 2024 sonuna kadar.

1954/2002 Dünya Kupaları ile 1996-2024 Avrupa Şampiyonaları nihai kadroları. Maçta süre alma şartı yok. Türkiye’nin 1954 kadrosundan EURO kadrosuna giren olmadığı için kesişim 2002 kadrosundan oluşur. 2026 Dünya Kupası dahil değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Rüştü Reçber; Hakan Şükür.
- **40 puan:** Bülent Korkmaz; Alpay Özalan; Emre Belözoğlu; Ümit Davala.
- **60 puan:** Fatih Akyel; Hakan Ünsal; Okan Buruk; Tugay Kerimoğlu; Ergün Penbe.
- **80 puan:** Mustafa İzzet; Tayfur Havutçu; Abdullah Ercan; Arif Erdem; Nihat Kahveci.
- **100 puan:** Ömer Çatkıç; Emre Aşık.

Kaynak: [DFB — Türkiye, 2002 Dünya Kupası kadrosu ve maçları](https://datencenter.dfb.de/en/competitions/fifa-world-cup/seasons/2002-in-japan-south-korea/teams/tuerkiye?datacenter_name=data-center), [11v11 — Türkiye EURO1996 nihai kadrosu](https://www.11v11.com/competitions/uefa-european-championship/1996/squads/turkey/), [11v11 — Türkiye EURO2000 nihai kadrosu](https://www.11v11.com/competitions/uefa-european-championship/2000/squads/turkey/), [TFF — EURO 2008 nihai kadro](https://www.tff.org/default.aspx?ftxtID=4190&pageID=715).

<a id="d54-47"></a>
### D54-47 · 2016-17’de Türkiye Kupası’nı kazanan Konyaspor kadrosundan bir futbolcu söyle.

O sezonun A takım kadrosu; sadece finalin ilk 11’i değil. Sezon içi transferler dahil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **60 puan:** Volkan Fındıklı; Barry Douglas; Ali Turan; Jens Jønsson; Ömer Ali Şahiner; Ali Çamdalı; Dimitar Rangelov; Riad Bajić; Deni Milošević; Marc Kibong Mbamba; Emre Can Atila; Amir Hadžiahmetović; Moryké Fofana; Abdulaziz Demircan; Jagoš Vuković; Alban Meha; Mehmet Uslu; Halil İbrahim Sönmez; Ioan Hora; Mücahit Can Akçay.
- **100 puan:** Kaya Tarakcı; Selim Ay; Can Demir Aktav; Serkan Kırıntılı.

Kaynak: [Konyaspor’un 2016-17 Türkiye Kupası kadrosundan bir futbolcu hatırlıyor musun?](https://tr.wikipedia.org/wiki/Konyaspor_2016-17_sezonu).

<a id="d54-48"></a>
### D54-48 · 2017-18’de Türkiye Kupası’nı kazanan Akhisarspor’dan bir futbolcu yaz.

O sezonun A takım kadrosu; sadece finalin ilk 11’i değil. Sezon içi transferler dahil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **60 puan:** Milan Lukač; Eray Ataseven; Aykut Çeviker; Hélder Barbosa; Muğdat Çelik; Ioan Hora; Soner Aydoğdu; Onur Ayık; Paulo Henrique; Miguel Lopes; Orhan Taşdelen; Ömer Bayram; Abdoul Sissoko; Yevhen Seleznyov; Mustafa Yumlu; Dany Nounkeu; Bilal Kısa; Olcan Adın; Daniel Larsson; Marvin Emnes; Serginho; Caner Osmanpaşa; Kadir Keleş; Fatih Öztürk.
- **100 puan:** Alperen Babacan; Hasan Ali Adıgüzel; Bora Körk; Geoffrey Mujangi Bia.

Kaynak: [2017-18’de Türkiye Kupası’nı kazanan Akhisarspor’dan bir futbolcu yaz.](https://en.wikipedia.org/wiki/2017%E2%80%9318_Akhisar_Belediyespor_season).

<a id="d54-49"></a>
### D54-49 · Türkiye’nin üçüncü olduğu 2003 Konfederasyonlar Kupası kadrosundan bir isim söyle.

23 kişilik nihai turnuva kadrosu; maçta süre alma şartı yok. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Rüştü Reçber; Tuncay Şanlı; Nihat Kahveci.
- **60 puan:** Fatih Sonkaya; Bülent Korkmaz; Fatih Akyel; Alpay Özalan; Ergün Penbe; Serkan Balcı; Volkan Arslan; Yıldıray Baştürk; Ömer Çatkıç; Deniz Barış; İbrahim Üzülmez; Okan Yılmaz; Servet Çetin; Hüseyin Kartal; Necati Ateş; Selçuk Şahin; İbrahim Toraman; Gökdeniz Karadeniz; Murat Şahin.
- **100 puan:** Ahmet Yıldırım.

Kaynak: [2003 Konfederasyonlar Kupası: Türkiye nihai kadrosu](https://en.wikipedia.org/wiki/2003_FIFA_Confederations_Cup_squads).

<a id="d54-50"></a>
### D54-50 · Süper Lig’de en az 400 maça çıkmış bir futbolcu yaz.

1959’dan beri en üst ligde toplam en az 400 maç. Türkiye Kupası, Avrupa ve alt lig maçları dahil değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.

- **20 puan:** Hakan Şükür; Edin Višća.
- **60 puan:** Oğuz Çetin; Rıza Çalımbay; Hami Mandıralı; Kemal Yıldırım; Mehmet Nas; Veysel Sarı; Fernando Muslera; Güray Vural; Müjdat Yetkiner; Bülent Korkmaz; Ömer Çatkıç; Cüneyt Tanman; Serkan Balcı; Gökhan Keskin; Selçuk İnan; Gökhan Gönül; Caner Erkin; Ayhan Akman; Ogün Temizkanoğlu; Turgay Semercioğlu; Mustafa Denizli.
- **100 puan:** Umut Bulut; Recep Çetin; İsmail Arca; Ulvi Güveneroğlu; Muammer Birdal.

Kaynak: [Süper Lig: en az 400 lig maçı oynayanlar](https://de.wikipedia.org/wiki/Liste_der_Fu%C3%9Fballspieler_mit_den_meisten_S%C3%BCper-Lig-Eins%C3%A4tzen).

## Doğrulama ve aktarım

JSON ile bu metin aynı paketten üretildi. Her sorunun cevap sayısı, kaynak referansları, 20/40/60/80/100 puanları, sağ/sol yönü, en az bir 100 puanlık cevabı ve normalleştirilmiş yazımları statik olarak denetlenir. Yeni kaynak kayıtları 9 Kasım 2026’da okundu; K50’den alınan kümelerin önceki kanıt tarihleri korundu. Eski arşivler bütünüyle yeniden araştırılmış sayılmaz.

K48 gereği PR öncesinde test paketi ve migration çalıştırılmaz. Main sonrasındaki DB kontrolü yeni taslakların içe aktarımını, eski yayımların korunmasını ve aynı paketin ikinci kez aktarılmamasını doğrular. Canlı aktarım mevcut yedekli migration akışını izler.

Paket özeti (boşluksuz JSON, SHA-256): `b36c391e1553e0b601c0faec71c6d04dae8c8cd56847f5809c639a3e1156ae65`.
