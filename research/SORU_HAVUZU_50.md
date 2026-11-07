# Doksana — 50 soru ve editoryal nadirlikler

7 Kasım 2026 · **50 soru · 1608 soru–cevap kaydı · en az 16, en çok 77 cevap/soru.**

**35 takım cevaplı, 15 futbolcu cevaplı soru.** Bunların yalnız 8’i kadro sorusu; diğerleri katılım, tarih, sıralama, düşme/geri dönüş, gol/puan eşikleri, şehir, Avrupa rakipleri ve gol krallığı üzerinedir.

[JSON karşılığı](soru_havuzu_50.json). Bu dosya ile JSON aynı içerikten üretildi. İlk sürüm canlı yönetimde bulunur. Bu güncelleme ayrı içerik migration’ıyla yeni taslak sürümlere aktarılır; günlük takvime otomatik seçim yapmaz.

## Puanların anlamı

**20:** ilk akla gelen · **40:** yaygın · **60:** orta · **80:** zor · **100:** en zor. Bunlar editoryal tahminlerdir; gerçek oyuncu seçimi yüzdesi, araştırmayla ölçülmüş popülerlik veya Google Trends sonucu değildir. Hedef, Türk futbolunu genel olarak takip eden oyuncudur. Her cevabın gerekçesi ve güven düzeyi JSON’da bulunur; güven 100 puan için düşük, diğerlerinde ortadır.

Her soru bağlamında değerlendirme yapıldı. Örneğin Samet Akaydin EURO 2024 kadrosu sorusunda 40, tüm EURO golcüleri sorusunda 100 puandır: birinde yakın dönem kadro hatırası, diğerinde tek golünün geniş tarihsel kümede hatırlanması ölçüt alınır. Bursa 2009–10 katılımında 20 puandır. Kademelere eşit sayıda cevap zorlanmadı; bütün sorularda en az bir 100 var. Sağ/sol her cevap sürümünde sabittir.

## Kapsam ve kullanım

Genel tarih soruları **2025–26 sezonu sonuna kadar** güncellendi; 2026–27 dahil değildir. Belirli bir geçmiş sezonu, dönemi veya turnuvayı soran sorular kendi tarihlerini korur. Süper Lig’in tamamını kapsayan sorularda genel başlangıç/bitiş tarihi oyuncu metninde tekrarlanmaz. Üç puanlı dönem veya 1963–64 sonrası gibi cevap kümesini değiştiren sınırlar görünür kalır. Eski ulusal Millî Lig/1. Lig adları Süper Lig tarihine dahildir; bugünkü ikinci kademe 1. Lig ile karıştırılmaz. Kaynaklara göre her sorunun tam cevap kümesi çıkarıldı; listeler birkaç örnekten ibaret değildir. Aynı gruptaki yakın soruları aynı günlük beşliye koymamak gerekir. Özellikle dönem/sezon varyantları ve gol krallığı eşikleri cevapları paylaşır.

35 soruluk ilk dosya tarihsel araştırma olarak korundu. Q04, Q07–Q11 ilk sürüme alındı ve puanlandı; güncel kapsamlar aşağıdadır. Q02/Q03’ün 10 ve 9 cevaplı dönemleri genişletildi. Diğer küçük kümeler taşınmadı. Bu talep için kadro sayısı sekizle sınırlı tutuldu.

Kulüp ayrımları: Malatyaspor ≠ Yeni Malatyaspor; eski Erzurumspor ≠ Erzurumspor FK; eski Hacettepe ≠ Gençlerbirliği OFTAŞ/Hacettepespor. “Hacettepe” gibi birden fazla cevaba uyan anlamlı kısa adlar K47 ile aynı eşleşme düzeyinde en yüksek puanlı cevaba gider. Tarihsel ad değişimleri ve sponsorlar ayrı cevap değildir. Kayseri kulüplerinde tablo adları kullanılır; hukuki kulüp devamlılığı iddiası yapılmaz.


## Soru dizini

| ID | Soru | Cevap |
| --- | --- | ---: |
| [D50-01](#d50-01) | Süper Lig’de oynamış bir takım yaz. | 77 |
| [D50-02](#d50-02) | Süper Lig’in ilk sezonunda (1959) oynayan bir takım yaz. | 16 |
| [D50-03](#d50-03) | 1959–60 ile 1968–69 arasında Süper Lig’de oynayan bir takım yaz. | 27 |
| [D50-04](#d50-04) | 1969–70 ile 1978–79 arasında Süper Lig’de oynayan bir takım yaz. | 29 |
| [D50-05](#d50-05) | 1979–80 ile 1988–89 arasında Süper Lig’de oynayan bir takım yaz. | 31 |
| [D50-06](#d50-06) | 1989–90 ile 1998–99 arasında Süper Lig’de oynayan bir takım yaz. | 33 |
| [D50-07](#d50-07) | 1999–2000 ile 2008–09 arasında Süper Lig’de oynayan bir takım yaz. | 36 |
| [D50-08](#d50-08) | 2009–10 ile 2018–19 arasında Süper Lig’de oynayan bir takım yaz. | 34 |
| [D50-09](#d50-09) | 2019–20 ile 2025–26 arasında Süper Lig’de oynayan bir takım yaz. | 31 |
| [D50-10](#d50-10) | Süper Lig’de en az 10 sezon oynayan bir takım yaz. | 42 |
| [D50-11](#d50-11) | Süper Lig’de en az 20 sezon oynayan bir takım yaz. | 23 |
| [D50-12](#d50-12) | Süper Lig’i ilk 3’te bitiren bir takım yaz. | 18 |
| [D50-13](#d50-13) | Süper Lig’i ilk 4’te bitiren bir takım yaz. | 27 |
| [D50-14](#d50-14) | 1979–80 ile 1998–99 arasında Süper Lig’i ilk 5’te bitiren bir takım yaz. | 19 |
| [D50-15](#d50-15) | 1999–2000 ile 2025–26 arasında Süper Lig’i ilk 5’te bitiren bir takım yaz. | 22 |
| [D50-16](#d50-16) | 1959–60 ile 1998–99 arasında Süper Lig’den düşen bir takım yaz. | 48 |
| [D50-17](#d50-17) | 1959–60 ile 1998–99 arasında Süper Lig’e yükselen bir takım yaz. | 50 |
| [D50-18](#d50-18) | 1999–2000 ile 2025–26 arasında Süper Lig’den düşen bir takım yaz. | 47 |
| [D50-19](#d50-19) | 1999–2000 ile 2025–26 arasında Süper Lig’e yükselen bir takım yaz. | 48 |
| [D50-20](#d50-20) | Süper Lig’de oynayıp hiç şampiyon olamayan bir takım yaz. | 71 |
| [D50-21](#d50-21) | 1963–64’ten bu yana bir Süper Lig sezonunda en az 50 gol atan bir takım yaz. | 38 |
| [D50-22](#d50-22) | 1963–64’ten bu yana bir Süper Lig sezonunda en az 60 gol atan bir takım yaz. | 24 |
| [D50-23](#d50-23) | Üç puanlı dönemde bir Süper Lig sezonunda en az 50 puan alan bir takım yaz. | 34 |
| [D50-24](#d50-24) | Üç puanlı dönemde bir Süper Lig sezonunda en az 60 puan alan bir takım yaz. | 18 |
| [D50-25](#d50-25) | Hem 1989–90 ile 1998–99 hem de 2009–10 ile 2018–19 arasında Süper Lig’de oynayan bir takım yaz. | 16 |
| [D50-26](#d50-26) | Süper Lig’e ilk kez 1989–90 veya sonrasında katılan bir takım yaz. | 29 |
| [D50-27](#d50-27) | Süper Lig’de oynayan bir İstanbul takımı yaz. | 18 |
| [D50-28](#d50-28) | Süper Lig’de oynayan, İstanbul dışından bir takım yaz. | 59 |
| [D50-29](#d50-29) | 1999–2000 sezonunda Süper Lig’de oynayan bir takım yaz. | 18 |
| [D50-30](#d50-30) | 2009–10 sezonunda Süper Lig’de oynayan bir takım yaz. | 18 |
| [D50-31](#d50-31) | 2023–24 sezonunda Süper Lig’de oynayan bir takım yaz. | 20 |
| [D50-32](#d50-32) | 2020–21 sezonunda Süper Lig’de oynayan bir takım yaz. | 21 |
| [D50-33](#d50-33) | Galatasaray’ın Şampiyonlar Ligi’nde karşılaştığı bir takım yaz. | 69 |
| [D50-34](#d50-34) | Galatasaray’ın UEFA Kupası veya Avrupa Ligi’nde karşılaştığı bir takım yaz. | 56 |
| [D50-35](#d50-35) | 2000–01 ile 2009–10 arasında Galatasaray’ın Avrupa’da karşılaştığı bir takım yaz. | 44 |
| [D50-36](#d50-36) | Avrupa Şampiyonası finallerinde Türkiye adına gol atan bir futbolcu yaz. | 16 |
| [D50-37](#d50-37) | Türkiye’nin EURO 2008 kadrosundan bir futbolcu yaz. | 23 |
| [D50-38](#d50-38) | Türkiye’nin EURO 2016 kadrosundan bir futbolcu yaz. | 23 |
| [D50-39](#d50-39) | Türkiye’nin EURO 2020 kadrosundan bir futbolcu yaz. | 26 |
| [D50-40](#d50-40) | Türkiye’nin EURO 2024 kadrosundan bir futbolcu yaz. | 26 |
| [D50-41](#d50-41) | Türkiye’nin 2002 Dünya Kupası kadrosundan bir futbolcu yaz. | 23 |
| [D50-42](#d50-42) | Türkiye’nin EURO 1996 kadrosundan bir futbolcu yaz. | 22 |
| [D50-43](#d50-43) | Türkiye’nin EURO 2000 kadrosundan bir futbolcu yaz. | 22 |
| [D50-44](#d50-44) | Galatasaray’ın Eylül 2013’teki Şampiyonlar Ligi kadrosundan bir futbolcu yaz. | 25 |
| [D50-45](#d50-45) | Süper Lig’de gol kralı olan bir futbolcu yaz. | 51 |
| [D50-46](#d50-46) | 1959 ile 1999–2000 arasında Süper Lig’de gol kralı olan bir futbolcu yaz. | 26 |
| [D50-47](#d50-47) | 2000–01 ile 2025–26 arasında Süper Lig’de gol kralı olan bir futbolcu yaz. | 25 |
| [D50-48](#d50-48) | 1980–81 ile 2025–26 arasında Süper Lig’de gol kralı olan bir futbolcu yaz. | 36 |
| [D50-49](#d50-49) | En az 20 golle Süper Lig gol kralı olan bir futbolcu yaz. | 35 |
| [D50-50](#d50-50) | En az 25 golle Süper Lig gol kralı olan bir futbolcu yaz. | 18 |

<a id="d50-01"></a>
### D50-01 · Süper Lig’de oynamış bir takım yaz.

**77 cevap.** 1959 başlangıcından 2025–26 sonuna kadar erkekler ulusal en üst lig. Eski Millî Lig/1. Lig adları dahildir; bugünkü ikinci kademe 1. Lig dahil değildir. Sponsor adları ayrı cevap sayılmaz. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.

- **20 puan:** Beşiktaş; Fenerbahçe; Galatasaray; Trabzonspor.
- **40 puan:** Adana Demirspor; Antalyaspor; Bursaspor; Kayserispor; Konyaspor; Samsunspor; Sivasspor; İstanbul Başakşehir.
- **60 puan:** Alanyaspor; Altay; Denizlispor; Eskişehirspor; Fatih Karagümrük; Gaziantep FK; Gaziantepspor; Gençlerbirliği; Göztepe; Hatayspor; Kasımpaşa; Kocaelispor; MKE Ankaragücü; Çaykur Rizespor; Eyüpspor.
- **80 puan:** Adanaspor; Akhisarspor; Boluspor; Diyarbakırspor; Elazığspor; Giresunspor; Kardemir Karabükspor; Karşıyaka; Malatyaspor; Manisaspor; Mersin İdman Yurdu; Orduspor; Sakaryaspor; Sarıyer; Yeni Malatyaspor; İstanbulspor; Bodrum FK.
- **100 puan:** Adalet; Akçaabat Sebatspor; Altınordu; Ankara Demirspor; Ankaraspor; Aydınspor; Bakırköyspor; Balıkesirspor; Beykoz; Beyoğluspor; Bucaspor; Dardanelspor; Erzurumspor (eski kulüp); Erzurumspor FK; Feriköy; Hacettepe (OFTAŞ); Hacettepe (eski kulüp); Kahramanmaraşspor; Kayseri Erciyesspor; Kırıkkalespor; Pendikspor; Petrol Ofisi; Siirtspor; Türk Telekomspor; Vanspor (eski kulüp); Vefa; Yeşildirek; Yozgatspor; Zeytinburnuspor; Zonguldakspor; Ümraniyespor; İzmirspor; Şekerspor.

Kaynak: [LIG_TARIHI](https://www.rsssf.org/tablest/turkhist.html), [L1998](https://www.rsssf.org/tablest/tur98.html), [L1999](https://www.rsssf.org/tablest/tur99.html), [L2000](https://www.rsssf.org/tablest/tur00.html), [L2001](https://www.rsssf.org/tablest/tur01.html), [L2002](https://www.rsssf.org/tablest/tur02.html), [L2003](https://www.rsssf.org/tablest/tur03.html), [L2004](https://www.rsssf.org/tablest/tur04.html), [L2005](https://www.rsssf.org/tablest/tur05.html), [L2006](https://www.rsssf.org/tablest/tur06.html), [L2007](https://www.rsssf.org/tablest/tur07.html), [L2008](https://www.rsssf.org/tablest/tur08.html), [L2009](https://www.rsssf.org/tablest/tur09.html), [L2010](https://www.rsssf.org/tablest/tur2010.html), [L2011](https://www.rsssf.org/tablest/tur2011.html), [L2012](https://www.rsssf.org/tablest/tur2012.html), [L2013](https://www.rsssf.org/tablest/tur2013.html), [L2014](https://www.rsssf.org/tablest/tur2014.html), [L2015](https://www.rsssf.org/tablest/tur2015.html), [L2016](https://www.rsssf.org/tablest/tur2016.html), [L2017](https://www.rsssf.org/tablest/tur2017.html), [L2018](https://www.rsssf.org/tablest/tur2018.html), [L2019](https://www.rsssf.org/tablest/tur2019.html), [L2020](https://www.rsssf.org/tablest/tur2020.html), [L2021](https://www.rsssf.org/tablest/tur2021.html), [L2022](https://www.rsssf.org/tablest/tur2022.html), [L2023](https://www.rsssf.org/tablest/tur2023.html), [L2024](https://www.rsssf.org/tablest/tur2024.html), [L2025](https://www.rsssf.org/tablest/tur2025.html), [L2026](https://www.rsssf.org/tablest/tur2026.html).

<a id="d50-02"></a>
### D50-02 · Süper Lig’in ilk sezonunda (1959) oynayan bir takım yaz.

**16 cevap.** 1959 baharındaki Kırmızı ve Beyaz Grup; toplam 16 kulüp. 1959–60 sezonu ayrı tutulur.

- **20 puan:** Beşiktaş; Fenerbahçe; Galatasaray.
- **60 puan:** Altay; Fatih Karagümrük; Gençlerbirliği; Göztepe; MKE Ankaragücü.
- **80 puan:** Karşıyaka; İstanbulspor.
- **100 puan:** Adalet; Ankara Demirspor; Beykoz; Hacettepe (eski kulüp); Vefa; İzmirspor.

Kaynak: [LIG_TARIHI](https://www.rsssf.org/tablest/turkhist.html).

<a id="d50-03"></a>
### D50-03 · 1959–60 ile 1968–69 arasında Süper Lig’de oynayan bir takım yaz.

**27 cevap.** 1959–60 ile 1968–69, iki sınır dahil. Sezon içinde çekilmiş/ihraç edilmiş katılımcılar dahildir. Bir kulüp bir kez sayılır.

- **20 puan:** Beşiktaş; Fenerbahçe; Galatasaray.
- **40 puan:** Adana Demirspor; Bursaspor.
- **60 puan:** Altay; Eskişehirspor; Fatih Karagümrük; Gençlerbirliği; Göztepe; Kasımpaşa; MKE Ankaragücü.
- **80 puan:** Karşıyaka; Mersin İdman Yurdu; İstanbulspor.
- **100 puan:** Adalet; Altınordu; Ankara Demirspor; Beykoz; Beyoğluspor; Feriköy; Hacettepe (eski kulüp); Türk Telekomspor; Vefa; Yeşildirek; İzmirspor; Şekerspor.

Kaynak: [LIG_TARIHI](https://www.rsssf.org/tablest/turkhist.html).

<a id="d50-04"></a>
### D50-04 · 1969–70 ile 1978–79 arasında Süper Lig’de oynayan bir takım yaz.

**29 cevap.** 1969–70 ile 1978–79, iki sınır dahil. Sezon içinde çekilmiş/ihraç edilmiş katılımcılar dahildir. Bir kulüp bir kez sayılır.

- **20 puan:** Beşiktaş; Fenerbahçe; Galatasaray; Trabzonspor.
- **40 puan:** Adana Demirspor; Bursaspor; Kayserispor; Samsunspor.
- **60 puan:** Altay; Eskişehirspor; Gençlerbirliği; Göztepe; MKE Ankaragücü.
- **80 puan:** Adanaspor; Boluspor; Diyarbakırspor; Giresunspor; Karşıyaka; Mersin İdman Yurdu; Orduspor; İstanbulspor.
- **100 puan:** Altınordu; Ankara Demirspor; Balıkesirspor; Kırıkkalespor; Türk Telekomspor; Vefa; Zonguldakspor; Şekerspor.

Kaynak: [LIG_TARIHI](https://www.rsssf.org/tablest/turkhist.html).

<a id="d50-05"></a>
### D50-05 · 1979–80 ile 1988–89 arasında Süper Lig’de oynayan bir takım yaz.

**31 cevap.** 1979–80 ile 1988–89, iki sınır dahil. Sezon içinde çekilmiş/ihraç edilmiş katılımcılar dahildir. Bir kulüp bir kez sayılır.

- **20 puan:** Beşiktaş; Fenerbahçe; Galatasaray; Trabzonspor.
- **40 puan:** Adana Demirspor; Antalyaspor; Bursaspor; Kayserispor; Konyaspor; Samsunspor.
- **60 puan:** Altay; Denizlispor; Eskişehirspor; Fatih Karagümrük; Gaziantepspor; Gençlerbirliği; Göztepe; Kocaelispor; MKE Ankaragücü; Çaykur Rizespor.
- **80 puan:** Adanaspor; Boluspor; Diyarbakırspor; Karşıyaka; Malatyaspor; Mersin İdman Yurdu; Orduspor; Sakaryaspor; Sarıyer.
- **100 puan:** Kahramanmaraşspor; Zonguldakspor.

Kaynak: [LIG_TARIHI](https://www.rsssf.org/tablest/turkhist.html).

<a id="d50-06"></a>
### D50-06 · 1989–90 ile 1998–99 arasında Süper Lig’de oynayan bir takım yaz.

**33 cevap.** 1989–90 ile 1998–99, iki sınır dahil. Sezon içinde çekilmiş/ihraç edilmiş katılımcılar dahildir. Bir kulüp bir kez sayılır.

- **20 puan:** Beşiktaş; Fenerbahçe; Galatasaray; Trabzonspor.
- **40 puan:** Adana Demirspor; Antalyaspor; Bursaspor; Kayserispor; Konyaspor; Samsunspor.
- **60 puan:** Altay; Denizlispor; Eskişehirspor; Gaziantepspor; Gençlerbirliği; Kocaelispor; MKE Ankaragücü.
- **80 puan:** Adanaspor; Boluspor; Kardemir Karabükspor; Karşıyaka; Malatyaspor; Sakaryaspor; Sarıyer; İstanbulspor.
- **100 puan:** Aydınspor; Bakırköyspor; Dardanelspor; Erzurumspor (eski kulüp); Petrol Ofisi; Vanspor (eski kulüp); Zeytinburnuspor; Şekerspor.

Kaynak: [LIG_TARIHI](https://www.rsssf.org/tablest/turkhist.html), [L1998](https://www.rsssf.org/tablest/tur98.html), [L1999](https://www.rsssf.org/tablest/tur99.html).

<a id="d50-07"></a>
### D50-07 · 1999–2000 ile 2008–09 arasında Süper Lig’de oynayan bir takım yaz.

**36 cevap.** 1999–2000 ile 2008–09, iki sınır dahil. Sezon içinde çekilmiş/ihraç edilmiş katılımcılar dahildir. Bir kulüp bir kez sayılır.

- **20 puan:** Beşiktaş; Fenerbahçe; Galatasaray; Trabzonspor.
- **40 puan:** Antalyaspor; Bursaspor; Kayserispor; Konyaspor; Samsunspor; Sivasspor; İstanbul Başakşehir.
- **60 puan:** Altay; Denizlispor; Eskişehirspor; Gaziantepspor; Gençlerbirliği; Göztepe; Kasımpaşa; Kocaelispor; MKE Ankaragücü; Çaykur Rizespor.
- **80 puan:** Adanaspor; Diyarbakırspor; Elazığspor; Malatyaspor; Manisaspor; Sakaryaspor; İstanbulspor.
- **100 puan:** Akçaabat Sebatspor; Ankaraspor; Erzurumspor (eski kulüp); Hacettepe (OFTAŞ); Kayseri Erciyesspor; Siirtspor; Vanspor (eski kulüp); Yozgatspor.

Kaynak: [L2000](https://www.rsssf.org/tablest/tur00.html), [L2001](https://www.rsssf.org/tablest/tur01.html), [L2002](https://www.rsssf.org/tablest/tur02.html), [L2003](https://www.rsssf.org/tablest/tur03.html), [L2004](https://www.rsssf.org/tablest/tur04.html), [L2005](https://www.rsssf.org/tablest/tur05.html), [L2006](https://www.rsssf.org/tablest/tur06.html), [L2007](https://www.rsssf.org/tablest/tur07.html), [L2008](https://www.rsssf.org/tablest/tur08.html), [L2009](https://www.rsssf.org/tablest/tur09.html).

<a id="d50-08"></a>
### D50-08 · 2009–10 ile 2018–19 arasında Süper Lig’de oynayan bir takım yaz.

**34 cevap.** 2009–10 ile 2018–19, iki sınır dahil. Sezon içinde çekilmiş/ihraç edilmiş katılımcılar dahildir. Bir kulüp bir kez sayılır.

- **20 puan:** Beşiktaş; Fenerbahçe; Galatasaray; Trabzonspor.
- **40 puan:** Antalyaspor; Bursaspor; Kayserispor; Konyaspor; Samsunspor; Sivasspor; İstanbul Başakşehir.
- **60 puan:** Alanyaspor; Denizlispor; Eskişehirspor; Gaziantepspor; Gençlerbirliği; Göztepe; Kasımpaşa; MKE Ankaragücü; Çaykur Rizespor.
- **80 puan:** Adanaspor; Akhisarspor; Diyarbakırspor; Elazığspor; Kardemir Karabükspor; Manisaspor; Mersin İdman Yurdu; Orduspor; Yeni Malatyaspor.
- **100 puan:** Ankaraspor; Balıkesirspor; Bucaspor; Erzurumspor FK; Kayseri Erciyesspor.

Kaynak: [L2010](https://www.rsssf.org/tablest/tur2010.html), [L2011](https://www.rsssf.org/tablest/tur2011.html), [L2012](https://www.rsssf.org/tablest/tur2012.html), [L2013](https://www.rsssf.org/tablest/tur2013.html), [L2014](https://www.rsssf.org/tablest/tur2014.html), [L2015](https://www.rsssf.org/tablest/tur2015.html), [L2016](https://www.rsssf.org/tablest/tur2016.html), [L2017](https://www.rsssf.org/tablest/tur2017.html), [L2018](https://www.rsssf.org/tablest/tur2018.html), [L2019](https://www.rsssf.org/tablest/tur2019.html).

<a id="d50-09"></a>
### D50-09 · 2019–20 ile 2025–26 arasında Süper Lig’de oynayan bir takım yaz.

**31 cevap.** 2019–20 ile 2025–26, iki sınır dahil. Sezon içinde çekilmiş/ihraç edilmiş katılımcılar dahildir. Bir kulüp bir kez sayılır. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.

- **20 puan:** Beşiktaş; Fenerbahçe; Galatasaray; Trabzonspor.
- **40 puan:** Adana Demirspor; Antalyaspor; Kayserispor; Konyaspor; Samsunspor; Sivasspor; İstanbul Başakşehir.
- **60 puan:** Alanyaspor; Altay; Denizlispor; Fatih Karagümrük; Gaziantep FK; Gençlerbirliği; Göztepe; Hatayspor; Kasımpaşa; MKE Ankaragücü; Çaykur Rizespor; Eyüpspor; Kocaelispor.
- **80 puan:** Giresunspor; Yeni Malatyaspor; İstanbulspor; Bodrum FK.
- **100 puan:** Erzurumspor FK; Pendikspor; Ümraniyespor.

Kaynak: [L2020](https://www.rsssf.org/tablest/tur2020.html), [L2021](https://www.rsssf.org/tablest/tur2021.html), [L2022](https://www.rsssf.org/tablest/tur2022.html), [L2023](https://www.rsssf.org/tablest/tur2023.html), [L2024](https://www.rsssf.org/tablest/tur2024.html), [L2025](https://www.rsssf.org/tablest/tur2025.html), [L2026](https://www.rsssf.org/tablest/tur2026.html).

<a id="d50-10"></a>
### D50-10 · Süper Lig’de en az 10 sezon oynayan bir takım yaz.

**42 cevap.** 1959 tek sezon sayılır; grup/şampiyonluk aşamaları ek sezon oluşturmaz. 2009–10 Ankaraspor ve 2022–23 deprem nedeniyle çekilen kulüpler sezon katılımcısı sayılır. Kulüp ad değişimleri tekilleştirilir. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.

- **20 puan:** Beşiktaş; Fenerbahçe; Galatasaray; Trabzonspor.
- **40 puan:** Adana Demirspor; Antalyaspor; Bursaspor; Kayserispor; Konyaspor; Samsunspor; Sivasspor; İstanbul Başakşehir.
- **60 puan:** Altay; Denizlispor; Eskişehirspor; Fatih Karagümrük; Gaziantepspor; Gençlerbirliği; Göztepe; Kasımpaşa; Kocaelispor; MKE Ankaragücü; Çaykur Rizespor; Alanyaspor.
- **80 puan:** Adanaspor; Boluspor; Diyarbakırspor; Kardemir Karabükspor; Karşıyaka; Malatyaspor; Mersin İdman Yurdu; Orduspor; Sakaryaspor; Sarıyer; İstanbulspor.
- **100 puan:** Altınordu; Ankara Demirspor; Türk Telekomspor; Vefa; Zonguldakspor; İzmirspor; Şekerspor.

Kaynak: [LIG_TARIHI](https://www.rsssf.org/tablest/turkhist.html), [L1998](https://www.rsssf.org/tablest/tur98.html), [L1999](https://www.rsssf.org/tablest/tur99.html), [L2000](https://www.rsssf.org/tablest/tur00.html), [L2001](https://www.rsssf.org/tablest/tur01.html), [L2002](https://www.rsssf.org/tablest/tur02.html), [L2003](https://www.rsssf.org/tablest/tur03.html), [L2004](https://www.rsssf.org/tablest/tur04.html), [L2005](https://www.rsssf.org/tablest/tur05.html), [L2006](https://www.rsssf.org/tablest/tur06.html), [L2007](https://www.rsssf.org/tablest/tur07.html), [L2008](https://www.rsssf.org/tablest/tur08.html), [L2009](https://www.rsssf.org/tablest/tur09.html), [L2010](https://www.rsssf.org/tablest/tur2010.html), [L2011](https://www.rsssf.org/tablest/tur2011.html), [L2012](https://www.rsssf.org/tablest/tur2012.html), [L2013](https://www.rsssf.org/tablest/tur2013.html), [L2014](https://www.rsssf.org/tablest/tur2014.html), [L2015](https://www.rsssf.org/tablest/tur2015.html), [L2016](https://www.rsssf.org/tablest/tur2016.html), [L2017](https://www.rsssf.org/tablest/tur2017.html), [L2018](https://www.rsssf.org/tablest/tur2018.html), [L2019](https://www.rsssf.org/tablest/tur2019.html), [L2020](https://www.rsssf.org/tablest/tur2020.html), [L2021](https://www.rsssf.org/tablest/tur2021.html), [L2022](https://www.rsssf.org/tablest/tur2022.html), [L2023](https://www.rsssf.org/tablest/tur2023.html), [L2024](https://www.rsssf.org/tablest/tur2024.html), [L2025](https://www.rsssf.org/tablest/tur2025.html), [L2026](https://www.rsssf.org/tablest/tur2026.html).

<a id="d50-11"></a>
### D50-11 · Süper Lig’de en az 20 sezon oynayan bir takım yaz.

**23 cevap.** 1959 tek sezon sayılır; grup/şampiyonluk aşamaları ek sezon oluşturmaz. 2009–10 Ankaraspor ve 2022–23 deprem nedeniyle çekilen kulüpler sezon katılımcısı sayılır. Kulüp ad değişimleri tekilleştirilir. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.

- **20 puan:** Beşiktaş; Fenerbahçe; Galatasaray; Trabzonspor.
- **40 puan:** Adana Demirspor; Antalyaspor; Bursaspor; Kayserispor; Konyaspor; Samsunspor.
- **60 puan:** Altay; Denizlispor; Eskişehirspor; Gaziantepspor; Gençlerbirliği; Göztepe; Kasımpaşa; MKE Ankaragücü; Çaykur Rizespor.
- **80 puan:** Adanaspor; Boluspor; İstanbulspor.
- **100 puan:** Kocaelispor.

Kaynak: [LIG_TARIHI](https://www.rsssf.org/tablest/turkhist.html), [L1998](https://www.rsssf.org/tablest/tur98.html), [L1999](https://www.rsssf.org/tablest/tur99.html), [L2000](https://www.rsssf.org/tablest/tur00.html), [L2001](https://www.rsssf.org/tablest/tur01.html), [L2002](https://www.rsssf.org/tablest/tur02.html), [L2003](https://www.rsssf.org/tablest/tur03.html), [L2004](https://www.rsssf.org/tablest/tur04.html), [L2005](https://www.rsssf.org/tablest/tur05.html), [L2006](https://www.rsssf.org/tablest/tur06.html), [L2007](https://www.rsssf.org/tablest/tur07.html), [L2008](https://www.rsssf.org/tablest/tur08.html), [L2009](https://www.rsssf.org/tablest/tur09.html), [L2010](https://www.rsssf.org/tablest/tur2010.html), [L2011](https://www.rsssf.org/tablest/tur2011.html), [L2012](https://www.rsssf.org/tablest/tur2012.html), [L2013](https://www.rsssf.org/tablest/tur2013.html), [L2014](https://www.rsssf.org/tablest/tur2014.html), [L2015](https://www.rsssf.org/tablest/tur2015.html), [L2016](https://www.rsssf.org/tablest/tur2016.html), [L2017](https://www.rsssf.org/tablest/tur2017.html), [L2018](https://www.rsssf.org/tablest/tur2018.html), [L2019](https://www.rsssf.org/tablest/tur2019.html), [L2020](https://www.rsssf.org/tablest/tur2020.html), [L2021](https://www.rsssf.org/tablest/tur2021.html), [L2022](https://www.rsssf.org/tablest/tur2022.html), [L2023](https://www.rsssf.org/tablest/tur2023.html), [L2024](https://www.rsssf.org/tablest/tur2024.html), [L2025](https://www.rsssf.org/tablest/tur2025.html), [L2026](https://www.rsssf.org/tablest/tur2026.html).

<a id="d50-12"></a>
### D50-12 · Süper Lig’i ilk 3’te bitiren bir takım yaz.

**18 cevap.** Sezon sonu sırası esas. 1959 iki gruplu ilk sezon dahil değil. 1962–63 şampiyonluk grubu nihai sıralaması esas; ilk grup sıralaması değil. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.

- **20 puan:** Beşiktaş; Fenerbahçe; Galatasaray; Trabzonspor.
- **40 puan:** Bursaspor; Konyaspor; Samsunspor; Sivasspor; İstanbul Başakşehir.
- **60 puan:** Altay; Eskişehirspor; Gaziantepspor; Gençlerbirliği; Göztepe.
- **80 puan:** Adanaspor; Boluspor; Malatyaspor.
- **100 puan:** Zonguldakspor.

Kaynak: [LIG_TARIHI](https://www.rsssf.org/tablest/turkhist.html), [L1998](https://www.rsssf.org/tablest/tur98.html), [L1999](https://www.rsssf.org/tablest/tur99.html), [L2000](https://www.rsssf.org/tablest/tur00.html), [L2001](https://www.rsssf.org/tablest/tur01.html), [L2002](https://www.rsssf.org/tablest/tur02.html), [L2003](https://www.rsssf.org/tablest/tur03.html), [L2004](https://www.rsssf.org/tablest/tur04.html), [L2005](https://www.rsssf.org/tablest/tur05.html), [L2006](https://www.rsssf.org/tablest/tur06.html), [L2007](https://www.rsssf.org/tablest/tur07.html), [L2008](https://www.rsssf.org/tablest/tur08.html), [L2009](https://www.rsssf.org/tablest/tur09.html), [L2010](https://www.rsssf.org/tablest/tur2010.html), [L2011](https://www.rsssf.org/tablest/tur2011.html), [L2012](https://www.rsssf.org/tablest/tur2012.html), [L2013](https://www.rsssf.org/tablest/tur2013.html), [L2014](https://www.rsssf.org/tablest/tur2014.html), [L2015](https://www.rsssf.org/tablest/tur2015.html), [L2016](https://www.rsssf.org/tablest/tur2016.html), [L2017](https://www.rsssf.org/tablest/tur2017.html), [L2018](https://www.rsssf.org/tablest/tur2018.html), [L2019](https://www.rsssf.org/tablest/tur2019.html), [L2020](https://www.rsssf.org/tablest/tur2020.html), [L2021](https://www.rsssf.org/tablest/tur2021.html), [L2022](https://www.rsssf.org/tablest/tur2022.html), [L2023](https://www.rsssf.org/tablest/tur2023.html), [L2024](https://www.rsssf.org/tablest/tur2024.html), [L2025](https://www.rsssf.org/tablest/tur2025.html), [L2026](https://www.rsssf.org/tablest/tur2026.html).

<a id="d50-13"></a>
### D50-13 · Süper Lig’i ilk 4’te bitiren bir takım yaz.

**27 cevap.** Sezon sonu sırası esas. 1959 iki gruplu ilk sezon dahil değil. 1962–63 şampiyonluk grubu nihai sıralaması esas; ilk grup sıralaması değil. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.

- **20 puan:** Beşiktaş; Fenerbahçe; Galatasaray; Trabzonspor.
- **40 puan:** Adana Demirspor; Bursaspor; Konyaspor; Samsunspor; Sivasspor; İstanbul Başakşehir.
- **60 puan:** Altay; Eskişehirspor; Gaziantepspor; Gençlerbirliği; Göztepe; Kocaelispor; MKE Ankaragücü.
- **80 puan:** Adanaspor; Boluspor; Malatyaspor; Mersin İdman Yurdu; Orduspor; Sarıyer; İstanbulspor.
- **100 puan:** Beykoz; Zonguldakspor; İzmirspor.

Kaynak: [LIG_TARIHI](https://www.rsssf.org/tablest/turkhist.html), [L1998](https://www.rsssf.org/tablest/tur98.html), [L1999](https://www.rsssf.org/tablest/tur99.html), [L2000](https://www.rsssf.org/tablest/tur00.html), [L2001](https://www.rsssf.org/tablest/tur01.html), [L2002](https://www.rsssf.org/tablest/tur02.html), [L2003](https://www.rsssf.org/tablest/tur03.html), [L2004](https://www.rsssf.org/tablest/tur04.html), [L2005](https://www.rsssf.org/tablest/tur05.html), [L2006](https://www.rsssf.org/tablest/tur06.html), [L2007](https://www.rsssf.org/tablest/tur07.html), [L2008](https://www.rsssf.org/tablest/tur08.html), [L2009](https://www.rsssf.org/tablest/tur09.html), [L2010](https://www.rsssf.org/tablest/tur2010.html), [L2011](https://www.rsssf.org/tablest/tur2011.html), [L2012](https://www.rsssf.org/tablest/tur2012.html), [L2013](https://www.rsssf.org/tablest/tur2013.html), [L2014](https://www.rsssf.org/tablest/tur2014.html), [L2015](https://www.rsssf.org/tablest/tur2015.html), [L2016](https://www.rsssf.org/tablest/tur2016.html), [L2017](https://www.rsssf.org/tablest/tur2017.html), [L2018](https://www.rsssf.org/tablest/tur2018.html), [L2019](https://www.rsssf.org/tablest/tur2019.html), [L2020](https://www.rsssf.org/tablest/tur2020.html), [L2021](https://www.rsssf.org/tablest/tur2021.html), [L2022](https://www.rsssf.org/tablest/tur2022.html), [L2023](https://www.rsssf.org/tablest/tur2023.html), [L2024](https://www.rsssf.org/tablest/tur2024.html), [L2025](https://www.rsssf.org/tablest/tur2025.html), [L2026](https://www.rsssf.org/tablest/tur2026.html).

<a id="d50-14"></a>
### D50-14 · 1979–80 ile 1998–99 arasında Süper Lig’i ilk 5’te bitiren bir takım yaz.

**19 cevap.** 1979–80 ile 1998–99, iki sınır dahil; nihai lig tablosu.

- **20 puan:** Beşiktaş; Fenerbahçe; Galatasaray; Trabzonspor.
- **40 puan:** Bursaspor; Samsunspor.
- **60 puan:** Gaziantepspor; Gençlerbirliği; Kocaelispor; MKE Ankaragücü; Çaykur Rizespor.
- **80 puan:** Adanaspor; Boluspor; Malatyaspor; Sakaryaspor; Sarıyer; İstanbulspor.
- **100 puan:** Aydınspor; Zonguldakspor.

Kaynak: [LIG_TARIHI](https://www.rsssf.org/tablest/turkhist.html), [L1998](https://www.rsssf.org/tablest/tur98.html), [L1999](https://www.rsssf.org/tablest/tur99.html).

<a id="d50-15"></a>
### D50-15 · 1999–2000 ile 2025–26 arasında Süper Lig’i ilk 5’te bitiren bir takım yaz.

**22 cevap.** 1999–2000 ile 2025–26, iki sınır dahil; nihai lig tablosu. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.

- **20 puan:** Beşiktaş; Fenerbahçe; Galatasaray; Trabzonspor.
- **40 puan:** Adana Demirspor; Antalyaspor; Bursaspor; Kayserispor; Konyaspor; Sivasspor; İstanbul Başakşehir; Samsunspor.
- **60 puan:** Alanyaspor; Denizlispor; Eskişehirspor; Gaziantepspor; Gençlerbirliği; Kasımpaşa; MKE Ankaragücü.
- **80 puan:** Malatyaspor; Yeni Malatyaspor.
- **100 puan:** Ankaraspor.

Kaynak: [L2000](https://www.rsssf.org/tablest/tur00.html), [L2001](https://www.rsssf.org/tablest/tur01.html), [L2002](https://www.rsssf.org/tablest/tur02.html), [L2003](https://www.rsssf.org/tablest/tur03.html), [L2004](https://www.rsssf.org/tablest/tur04.html), [L2005](https://www.rsssf.org/tablest/tur05.html), [L2006](https://www.rsssf.org/tablest/tur06.html), [L2007](https://www.rsssf.org/tablest/tur07.html), [L2008](https://www.rsssf.org/tablest/tur08.html), [L2009](https://www.rsssf.org/tablest/tur09.html), [L2010](https://www.rsssf.org/tablest/tur2010.html), [L2011](https://www.rsssf.org/tablest/tur2011.html), [L2012](https://www.rsssf.org/tablest/tur2012.html), [L2013](https://www.rsssf.org/tablest/tur2013.html), [L2014](https://www.rsssf.org/tablest/tur2014.html), [L2015](https://www.rsssf.org/tablest/tur2015.html), [L2016](https://www.rsssf.org/tablest/tur2016.html), [L2017](https://www.rsssf.org/tablest/tur2017.html), [L2018](https://www.rsssf.org/tablest/tur2018.html), [L2019](https://www.rsssf.org/tablest/tur2019.html), [L2020](https://www.rsssf.org/tablest/tur2020.html), [L2021](https://www.rsssf.org/tablest/tur2021.html), [L2022](https://www.rsssf.org/tablest/tur2022.html), [L2023](https://www.rsssf.org/tablest/tur2023.html), [L2024](https://www.rsssf.org/tablest/tur2024.html), [L2025](https://www.rsssf.org/tablest/tur2025.html), [L2026](https://www.rsssf.org/tablest/tur2026.html).

<a id="d50-16"></a>
### D50-16 · 1959–60 ile 1998–99 arasında Süper Lig’den düşen bir takım yaz.

**48 cevap.** 1959–60 ile 1998–99, iki sınır dahil; RSSSF tablosunda Relegated olarak işaretlenen sezonlar. 1959–60 yükselme ligine giden ama üst ligde kalan takım düşmüş sayılmaz. 2019–20 düşmenin kaldırılması ve 2022–23 deprem çekilmeleri düşme sayılmaz.

- **40 puan:** Adana Demirspor; Antalyaspor; Kayserispor; Konyaspor; Samsunspor.
- **60 puan:** Altay; Denizlispor; Eskişehirspor; Fatih Karagümrük; Gaziantepspor; Gençlerbirliği; Göztepe; Kasımpaşa; Kocaelispor; MKE Ankaragücü; Çaykur Rizespor.
- **80 puan:** Adanaspor; Boluspor; Diyarbakırspor; Giresunspor; Kardemir Karabükspor; Karşıyaka; Malatyaspor; Mersin İdman Yurdu; Orduspor; Sakaryaspor; Sarıyer; İstanbulspor.
- **100 puan:** Altınordu; Ankara Demirspor; Aydınspor; Bakırköyspor; Balıkesirspor; Beykoz; Beyoğluspor; Dardanelspor; Feriköy; Hacettepe (eski kulüp); Kırıkkalespor; Petrol Ofisi; Türk Telekomspor; Vanspor (eski kulüp); Vefa; Yeşildirek; Zeytinburnuspor; Zonguldakspor; İzmirspor; Şekerspor.

Kaynak: [LIG_TARIHI](https://www.rsssf.org/tablest/turkhist.html), [L1998](https://www.rsssf.org/tablest/tur98.html), [L1999](https://www.rsssf.org/tablest/tur99.html).

<a id="d50-17"></a>
### D50-17 · 1959–60 ile 1998–99 arasında Süper Lig’e yükselen bir takım yaz.

**50 cevap.** 1959–60 ile 1998–99, iki sınır dahil. Bir önceki sezon üst ligde bulunmayıp bu sezon katılanlar: ilk katılım veya geri dönüş; alt lig şampiyonluğu kazanmış olma şartı yok. Yükselme: bir önceki sezon Süper Lig’de olmayan takımın lige katılması; ilk katılım ve geri dönüş dahil.

- **20 puan:** Trabzonspor.
- **40 puan:** Adana Demirspor; Antalyaspor; Bursaspor; Kayserispor; Konyaspor; Samsunspor.
- **60 puan:** Altay; Denizlispor; Eskişehirspor; Fatih Karagümrük; Gaziantepspor; Gençlerbirliği; Göztepe; Kasımpaşa; Kocaelispor; MKE Ankaragücü; Çaykur Rizespor.
- **80 puan:** Adanaspor; Boluspor; Diyarbakırspor; Giresunspor; Kardemir Karabükspor; Karşıyaka; Malatyaspor; Mersin İdman Yurdu; Orduspor; Sakaryaspor; Sarıyer; İstanbulspor.
- **100 puan:** Altınordu; Aydınspor; Bakırköyspor; Balıkesirspor; Beyoğluspor; Dardanelspor; Erzurumspor (eski kulüp); Feriköy; Hacettepe (eski kulüp); Kahramanmaraşspor; Kırıkkalespor; Petrol Ofisi; Türk Telekomspor; Vanspor (eski kulüp); Vefa; Yeşildirek; Zeytinburnuspor; Zonguldakspor; İzmirspor; Şekerspor.

Kaynak: [LIG_TARIHI](https://www.rsssf.org/tablest/turkhist.html), [L1998](https://www.rsssf.org/tablest/tur98.html), [L1999](https://www.rsssf.org/tablest/tur99.html).

<a id="d50-18"></a>
### D50-18 · 1999–2000 ile 2025–26 arasında Süper Lig’den düşen bir takım yaz.

**47 cevap.** 1999–2000 ile 2025–26, iki sınır dahil; RSSSF tablosunda Relegated olarak işaretlenen sezonlar. 1959–60 yükselme ligine giden ama üst ligde kalan takım düşmüş sayılmaz. 2019–20 düşmenin kaldırılması ve 2022–23 deprem çekilmeleri düşme sayılmaz. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.

- **40 puan:** Antalyaspor; Bursaspor; Kayserispor; Konyaspor; Samsunspor; Sivasspor; İstanbul Başakşehir; Adana Demirspor.
- **60 puan:** Altay; Denizlispor; Eskişehirspor; Fatih Karagümrük; Gaziantepspor; Gençlerbirliği; Göztepe; Kasımpaşa; Kocaelispor; MKE Ankaragücü; Çaykur Rizespor; Hatayspor.
- **80 puan:** Adanaspor; Akhisarspor; Diyarbakırspor; Elazığspor; Giresunspor; Kardemir Karabükspor; Malatyaspor; Manisaspor; Mersin İdman Yurdu; Orduspor; Sakaryaspor; Yeni Malatyaspor; İstanbulspor; Bodrum FK.
- **100 puan:** Akçaabat Sebatspor; Ankaraspor; Balıkesirspor; Bucaspor; Erzurumspor (eski kulüp); Erzurumspor FK; Hacettepe (OFTAŞ); Kayseri Erciyesspor; Pendikspor; Siirtspor; Vanspor (eski kulüp); Yozgatspor; Ümraniyespor.

Kaynak: [L2000](https://www.rsssf.org/tablest/tur00.html), [L2001](https://www.rsssf.org/tablest/tur01.html), [L2002](https://www.rsssf.org/tablest/tur02.html), [L2003](https://www.rsssf.org/tablest/tur03.html), [L2004](https://www.rsssf.org/tablest/tur04.html), [L2005](https://www.rsssf.org/tablest/tur05.html), [L2006](https://www.rsssf.org/tablest/tur06.html), [L2007](https://www.rsssf.org/tablest/tur07.html), [L2008](https://www.rsssf.org/tablest/tur08.html), [L2009](https://www.rsssf.org/tablest/tur09.html), [L2010](https://www.rsssf.org/tablest/tur2010.html), [L2011](https://www.rsssf.org/tablest/tur2011.html), [L2012](https://www.rsssf.org/tablest/tur2012.html), [L2013](https://www.rsssf.org/tablest/tur2013.html), [L2014](https://www.rsssf.org/tablest/tur2014.html), [L2015](https://www.rsssf.org/tablest/tur2015.html), [L2016](https://www.rsssf.org/tablest/tur2016.html), [L2017](https://www.rsssf.org/tablest/tur2017.html), [L2018](https://www.rsssf.org/tablest/tur2018.html), [L2019](https://www.rsssf.org/tablest/tur2019.html), [L2020](https://www.rsssf.org/tablest/tur2020.html), [L2021](https://www.rsssf.org/tablest/tur2021.html), [L2022](https://www.rsssf.org/tablest/tur2022.html), [L2023](https://www.rsssf.org/tablest/tur2023.html), [L2024](https://www.rsssf.org/tablest/tur2024.html), [L2025](https://www.rsssf.org/tablest/tur2025.html), [L2026](https://www.rsssf.org/tablest/tur2026.html).

<a id="d50-19"></a>
### D50-19 · 1999–2000 ile 2025–26 arasında Süper Lig’e yükselen bir takım yaz.

**48 cevap.** 1999–2000 ile 2025–26, iki sınır dahil. Bir önceki sezon üst ligde bulunmayıp bu sezon katılanlar: ilk katılım veya geri dönüş; alt lig şampiyonluğu kazanmış olma şartı yok. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir. Yükselme: bir önceki sezon Süper Lig’de olmayan takımın lige katılması; ilk katılım ve geri dönüş dahil.

- **40 puan:** Adana Demirspor; Antalyaspor; Bursaspor; Kayserispor; Konyaspor; Samsunspor; Sivasspor; İstanbul Başakşehir.
- **60 puan:** Alanyaspor; Altay; Denizlispor; Eskişehirspor; Fatih Karagümrük; Gaziantep FK; Gençlerbirliği; Göztepe; Hatayspor; Kasımpaşa; Kocaelispor; MKE Ankaragücü; Çaykur Rizespor; Eyüpspor.
- **80 puan:** Adanaspor; Akhisarspor; Diyarbakırspor; Elazığspor; Giresunspor; Kardemir Karabükspor; Malatyaspor; Manisaspor; Mersin İdman Yurdu; Orduspor; Sakaryaspor; Yeni Malatyaspor; İstanbulspor; Bodrum FK.
- **100 puan:** Akçaabat Sebatspor; Ankaraspor; Balıkesirspor; Bucaspor; Erzurumspor FK; Hacettepe (OFTAŞ); Kayseri Erciyesspor; Pendikspor; Siirtspor; Vanspor (eski kulüp); Yozgatspor; Ümraniyespor.

Kaynak: [L2000](https://www.rsssf.org/tablest/tur00.html), [L2001](https://www.rsssf.org/tablest/tur01.html), [L2002](https://www.rsssf.org/tablest/tur02.html), [L2003](https://www.rsssf.org/tablest/tur03.html), [L2004](https://www.rsssf.org/tablest/tur04.html), [L2005](https://www.rsssf.org/tablest/tur05.html), [L2006](https://www.rsssf.org/tablest/tur06.html), [L2007](https://www.rsssf.org/tablest/tur07.html), [L2008](https://www.rsssf.org/tablest/tur08.html), [L2009](https://www.rsssf.org/tablest/tur09.html), [L2010](https://www.rsssf.org/tablest/tur2010.html), [L2011](https://www.rsssf.org/tablest/tur2011.html), [L2012](https://www.rsssf.org/tablest/tur2012.html), [L2013](https://www.rsssf.org/tablest/tur2013.html), [L2014](https://www.rsssf.org/tablest/tur2014.html), [L2015](https://www.rsssf.org/tablest/tur2015.html), [L2016](https://www.rsssf.org/tablest/tur2016.html), [L2017](https://www.rsssf.org/tablest/tur2017.html), [L2018](https://www.rsssf.org/tablest/tur2018.html), [L2019](https://www.rsssf.org/tablest/tur2019.html), [L2020](https://www.rsssf.org/tablest/tur2020.html), [L2021](https://www.rsssf.org/tablest/tur2021.html), [L2022](https://www.rsssf.org/tablest/tur2022.html), [L2023](https://www.rsssf.org/tablest/tur2023.html), [L2024](https://www.rsssf.org/tablest/tur2024.html), [L2025](https://www.rsssf.org/tablest/tur2025.html), [L2026](https://www.rsssf.org/tablest/tur2026.html).

<a id="d50-20"></a>
### D50-20 · Süper Lig’de oynayıp hiç şampiyon olamayan bir takım yaz.

**71 cevap.** 1959–2025/26 Süper Lig unvanı; 1959 öncesi turnuvalardaki unvanlar bu sorunun ölçütü değildir. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.

- **40 puan:** Adana Demirspor; Antalyaspor; Kayserispor; Konyaspor; Samsunspor; Sivasspor.
- **60 puan:** Alanyaspor; Altay; Denizlispor; Eskişehirspor; Fatih Karagümrük; Gaziantep FK; Gaziantepspor; Gençlerbirliği; Göztepe; Hatayspor; Kasımpaşa; Kocaelispor; MKE Ankaragücü; Çaykur Rizespor; Eyüpspor.
- **80 puan:** Adanaspor; Akhisarspor; Boluspor; Diyarbakırspor; Elazığspor; Giresunspor; Kardemir Karabükspor; Karşıyaka; Malatyaspor; Manisaspor; Mersin İdman Yurdu; Orduspor; Sakaryaspor; Sarıyer; Yeni Malatyaspor; İstanbulspor; Bodrum FK.
- **100 puan:** Adalet; Akçaabat Sebatspor; Altınordu; Ankara Demirspor; Ankaraspor; Aydınspor; Bakırköyspor; Balıkesirspor; Beykoz; Beyoğluspor; Bucaspor; Dardanelspor; Erzurumspor (eski kulüp); Erzurumspor FK; Feriköy; Hacettepe (OFTAŞ); Hacettepe (eski kulüp); Kahramanmaraşspor; Kayseri Erciyesspor; Kırıkkalespor; Pendikspor; Petrol Ofisi; Siirtspor; Türk Telekomspor; Vanspor (eski kulüp); Vefa; Yeşildirek; Yozgatspor; Zeytinburnuspor; Zonguldakspor; Ümraniyespor; İzmirspor; Şekerspor.

Kaynak: [LIG_TARIHI](https://www.rsssf.org/tablest/turkhist.html), [L1998](https://www.rsssf.org/tablest/tur98.html), [L1999](https://www.rsssf.org/tablest/tur99.html), [L2000](https://www.rsssf.org/tablest/tur00.html), [L2001](https://www.rsssf.org/tablest/tur01.html), [L2002](https://www.rsssf.org/tablest/tur02.html), [L2003](https://www.rsssf.org/tablest/tur03.html), [L2004](https://www.rsssf.org/tablest/tur04.html), [L2005](https://www.rsssf.org/tablest/tur05.html), [L2006](https://www.rsssf.org/tablest/tur06.html), [L2007](https://www.rsssf.org/tablest/tur07.html), [L2008](https://www.rsssf.org/tablest/tur08.html), [L2009](https://www.rsssf.org/tablest/tur09.html), [L2010](https://www.rsssf.org/tablest/tur2010.html), [L2011](https://www.rsssf.org/tablest/tur2011.html), [L2012](https://www.rsssf.org/tablest/tur2012.html), [L2013](https://www.rsssf.org/tablest/tur2013.html), [L2014](https://www.rsssf.org/tablest/tur2014.html), [L2015](https://www.rsssf.org/tablest/tur2015.html), [L2016](https://www.rsssf.org/tablest/tur2016.html), [L2017](https://www.rsssf.org/tablest/tur2017.html), [L2018](https://www.rsssf.org/tablest/tur2018.html), [L2019](https://www.rsssf.org/tablest/tur2019.html), [L2020](https://www.rsssf.org/tablest/tur2020.html), [L2021](https://www.rsssf.org/tablest/tur2021.html), [L2022](https://www.rsssf.org/tablest/tur2022.html), [L2023](https://www.rsssf.org/tablest/tur2023.html), [L2024](https://www.rsssf.org/tablest/tur2024.html), [L2025](https://www.rsssf.org/tablest/tur2025.html), [L2026](https://www.rsssf.org/tablest/tur2026.html).

<a id="d50-21"></a>
### D50-21 · 1963–64’ten bu yana bir Süper Lig sezonunda en az 50 gol atan bir takım yaz.

**38 cevap.** Tek sezon lig tablosundaki toplam gol; hükmen sonuçlar tablodaki gibi dahildir. Kupa/Avrupa golleri eklenmez. Çok aşamalı 1962–63 dışarıda. 2011–12 için 34 haftalık normal sezon tablosu esas. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.

- **20 puan:** Beşiktaş; Fenerbahçe; Galatasaray; Trabzonspor.
- **40 puan:** Adana Demirspor; Antalyaspor; Bursaspor; Kayserispor; Konyaspor; Samsunspor; Sivasspor; İstanbul Başakşehir.
- **60 puan:** Alanyaspor; Altay; Denizlispor; Eskişehirspor; Fatih Karagümrük; Gaziantep FK; Gaziantepspor; Gençlerbirliği; Göztepe; Hatayspor; Kasımpaşa; Kocaelispor; MKE Ankaragücü; Çaykur Rizespor; Eyüpspor.
- **80 puan:** Adanaspor; Karşıyaka; Malatyaspor; Manisaspor; Mersin İdman Yurdu; Sakaryaspor; Sarıyer; İstanbulspor.
- **100 puan:** Ankaraspor; Bakırköyspor; Yozgatspor.

Kaynak: [LIG_TARIHI](https://www.rsssf.org/tablest/turkhist.html), [L1998](https://www.rsssf.org/tablest/tur98.html), [L1999](https://www.rsssf.org/tablest/tur99.html), [L2000](https://www.rsssf.org/tablest/tur00.html), [L2001](https://www.rsssf.org/tablest/tur01.html), [L2002](https://www.rsssf.org/tablest/tur02.html), [L2003](https://www.rsssf.org/tablest/tur03.html), [L2004](https://www.rsssf.org/tablest/tur04.html), [L2005](https://www.rsssf.org/tablest/tur05.html), [L2006](https://www.rsssf.org/tablest/tur06.html), [L2007](https://www.rsssf.org/tablest/tur07.html), [L2008](https://www.rsssf.org/tablest/tur08.html), [L2009](https://www.rsssf.org/tablest/tur09.html), [L2010](https://www.rsssf.org/tablest/tur2010.html), [L2011](https://www.rsssf.org/tablest/tur2011.html), [L2012](https://www.rsssf.org/tablest/tur2012.html), [L2013](https://www.rsssf.org/tablest/tur2013.html), [L2014](https://www.rsssf.org/tablest/tur2014.html), [L2015](https://www.rsssf.org/tablest/tur2015.html), [L2016](https://www.rsssf.org/tablest/tur2016.html), [L2017](https://www.rsssf.org/tablest/tur2017.html), [L2018](https://www.rsssf.org/tablest/tur2018.html), [L2019](https://www.rsssf.org/tablest/tur2019.html), [L2020](https://www.rsssf.org/tablest/tur2020.html), [L2021](https://www.rsssf.org/tablest/tur2021.html), [L2022](https://www.rsssf.org/tablest/tur2022.html), [L2023](https://www.rsssf.org/tablest/tur2023.html), [L2024](https://www.rsssf.org/tablest/tur2024.html), [L2025](https://www.rsssf.org/tablest/tur2025.html), [L2026](https://www.rsssf.org/tablest/tur2026.html).

<a id="d50-22"></a>
### D50-22 · 1963–64’ten bu yana bir Süper Lig sezonunda en az 60 gol atan bir takım yaz.

**24 cevap.** Tek sezon lig tablosundaki toplam gol; hükmen sonuçlar tablodaki gibi dahildir. Kupa/Avrupa golleri eklenmez. Çok aşamalı 1962–63 dışarıda. 2011–12 için 34 haftalık normal sezon tablosu esas. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.

- **20 puan:** Beşiktaş; Fenerbahçe; Galatasaray; Trabzonspor.
- **40 puan:** Adana Demirspor; Bursaspor; Kayserispor; Konyaspor; Sivasspor; İstanbul Başakşehir.
- **60 puan:** Alanyaspor; Altay; Denizlispor; Eskişehirspor; Fatih Karagümrük; Gaziantepspor; Gençlerbirliği; Hatayspor; Kasımpaşa; Kocaelispor; MKE Ankaragücü.
- **80 puan:** Malatyaspor; İstanbulspor.
- **100 puan:** Sarıyer.

Kaynak: [LIG_TARIHI](https://www.rsssf.org/tablest/turkhist.html), [L1998](https://www.rsssf.org/tablest/tur98.html), [L1999](https://www.rsssf.org/tablest/tur99.html), [L2000](https://www.rsssf.org/tablest/tur00.html), [L2001](https://www.rsssf.org/tablest/tur01.html), [L2002](https://www.rsssf.org/tablest/tur02.html), [L2003](https://www.rsssf.org/tablest/tur03.html), [L2004](https://www.rsssf.org/tablest/tur04.html), [L2005](https://www.rsssf.org/tablest/tur05.html), [L2006](https://www.rsssf.org/tablest/tur06.html), [L2007](https://www.rsssf.org/tablest/tur07.html), [L2008](https://www.rsssf.org/tablest/tur08.html), [L2009](https://www.rsssf.org/tablest/tur09.html), [L2010](https://www.rsssf.org/tablest/tur2010.html), [L2011](https://www.rsssf.org/tablest/tur2011.html), [L2012](https://www.rsssf.org/tablest/tur2012.html), [L2013](https://www.rsssf.org/tablest/tur2013.html), [L2014](https://www.rsssf.org/tablest/tur2014.html), [L2015](https://www.rsssf.org/tablest/tur2015.html), [L2016](https://www.rsssf.org/tablest/tur2016.html), [L2017](https://www.rsssf.org/tablest/tur2017.html), [L2018](https://www.rsssf.org/tablest/tur2018.html), [L2019](https://www.rsssf.org/tablest/tur2019.html), [L2020](https://www.rsssf.org/tablest/tur2020.html), [L2021](https://www.rsssf.org/tablest/tur2021.html), [L2022](https://www.rsssf.org/tablest/tur2022.html), [L2023](https://www.rsssf.org/tablest/tur2023.html), [L2024](https://www.rsssf.org/tablest/tur2024.html), [L2025](https://www.rsssf.org/tablest/tur2025.html), [L2026](https://www.rsssf.org/tablest/tur2026.html).

<a id="d50-23"></a>
### D50-23 · Üç puanlı dönemde bir Süper Lig sezonunda en az 50 puan alan bir takım yaz.

**34 cevap.** Üç puanlı dönem; ceza sonrası resmî tablo puanı. 2011–12 34 haftalık normal sezon; play-off puanları dahil değil. Eski RSSSF tablolarında P/3P çift sütununda 3P esas. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.

- **20 puan:** Beşiktaş; Fenerbahçe; Galatasaray; Trabzonspor.
- **40 puan:** Adana Demirspor; Antalyaspor; Bursaspor; Kayserispor; Konyaspor; Samsunspor; Sivasspor; İstanbul Başakşehir.
- **60 puan:** Alanyaspor; Denizlispor; Eskişehirspor; Fatih Karagümrük; Gaziantep FK; Gaziantepspor; Gençlerbirliği; Göztepe; Hatayspor; Kasımpaşa; Kocaelispor; MKE Ankaragücü; Çaykur Rizespor; Eyüpspor.
- **80 puan:** Boluspor; Kardemir Karabükspor; Karşıyaka; Malatyaspor; Sakaryaspor; Sarıyer; İstanbulspor.
- **100 puan:** Ankaraspor.

Kaynak: [LIG_TARIHI](https://www.rsssf.org/tablest/turkhist.html), [L1998](https://www.rsssf.org/tablest/tur98.html), [L1999](https://www.rsssf.org/tablest/tur99.html), [L2000](https://www.rsssf.org/tablest/tur00.html), [L2001](https://www.rsssf.org/tablest/tur01.html), [L2002](https://www.rsssf.org/tablest/tur02.html), [L2003](https://www.rsssf.org/tablest/tur03.html), [L2004](https://www.rsssf.org/tablest/tur04.html), [L2005](https://www.rsssf.org/tablest/tur05.html), [L2006](https://www.rsssf.org/tablest/tur06.html), [L2007](https://www.rsssf.org/tablest/tur07.html), [L2008](https://www.rsssf.org/tablest/tur08.html), [L2009](https://www.rsssf.org/tablest/tur09.html), [L2010](https://www.rsssf.org/tablest/tur2010.html), [L2011](https://www.rsssf.org/tablest/tur2011.html), [L2012](https://www.rsssf.org/tablest/tur2012.html), [L2013](https://www.rsssf.org/tablest/tur2013.html), [L2014](https://www.rsssf.org/tablest/tur2014.html), [L2015](https://www.rsssf.org/tablest/tur2015.html), [L2016](https://www.rsssf.org/tablest/tur2016.html), [L2017](https://www.rsssf.org/tablest/tur2017.html), [L2018](https://www.rsssf.org/tablest/tur2018.html), [L2019](https://www.rsssf.org/tablest/tur2019.html), [L2020](https://www.rsssf.org/tablest/tur2020.html), [L2021](https://www.rsssf.org/tablest/tur2021.html), [L2022](https://www.rsssf.org/tablest/tur2022.html), [L2023](https://www.rsssf.org/tablest/tur2023.html), [L2024](https://www.rsssf.org/tablest/tur2024.html), [L2025](https://www.rsssf.org/tablest/tur2025.html), [L2026](https://www.rsssf.org/tablest/tur2026.html).

<a id="d50-24"></a>
### D50-24 · Üç puanlı dönemde bir Süper Lig sezonunda en az 60 puan alan bir takım yaz.

**18 cevap.** Üç puanlı dönem; ceza sonrası resmî tablo puanı. 2011–12 34 haftalık normal sezon; play-off puanları dahil değil. Eski RSSSF tablolarında P/3P çift sütununda 3P esas. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.

- **20 puan:** Beşiktaş; Fenerbahçe; Galatasaray; Trabzonspor.
- **40 puan:** Adana Demirspor; Bursaspor; Konyaspor; Samsunspor; Sivasspor; İstanbul Başakşehir.
- **60 puan:** Alanyaspor; Fatih Karagümrük; Gaziantepspor; Gençlerbirliği; Hatayspor; MKE Ankaragücü.
- **80 puan:** Malatyaspor.
- **100 puan:** Sarıyer.

Kaynak: [LIG_TARIHI](https://www.rsssf.org/tablest/turkhist.html), [L1998](https://www.rsssf.org/tablest/tur98.html), [L1999](https://www.rsssf.org/tablest/tur99.html), [L2000](https://www.rsssf.org/tablest/tur00.html), [L2001](https://www.rsssf.org/tablest/tur01.html), [L2002](https://www.rsssf.org/tablest/tur02.html), [L2003](https://www.rsssf.org/tablest/tur03.html), [L2004](https://www.rsssf.org/tablest/tur04.html), [L2005](https://www.rsssf.org/tablest/tur05.html), [L2006](https://www.rsssf.org/tablest/tur06.html), [L2007](https://www.rsssf.org/tablest/tur07.html), [L2008](https://www.rsssf.org/tablest/tur08.html), [L2009](https://www.rsssf.org/tablest/tur09.html), [L2010](https://www.rsssf.org/tablest/tur2010.html), [L2011](https://www.rsssf.org/tablest/tur2011.html), [L2012](https://www.rsssf.org/tablest/tur2012.html), [L2013](https://www.rsssf.org/tablest/tur2013.html), [L2014](https://www.rsssf.org/tablest/tur2014.html), [L2015](https://www.rsssf.org/tablest/tur2015.html), [L2016](https://www.rsssf.org/tablest/tur2016.html), [L2017](https://www.rsssf.org/tablest/tur2017.html), [L2018](https://www.rsssf.org/tablest/tur2018.html), [L2019](https://www.rsssf.org/tablest/tur2019.html), [L2020](https://www.rsssf.org/tablest/tur2020.html), [L2021](https://www.rsssf.org/tablest/tur2021.html), [L2022](https://www.rsssf.org/tablest/tur2022.html), [L2023](https://www.rsssf.org/tablest/tur2023.html), [L2024](https://www.rsssf.org/tablest/tur2024.html), [L2025](https://www.rsssf.org/tablest/tur2025.html), [L2026](https://www.rsssf.org/tablest/tur2026.html).

<a id="d50-25"></a>
### D50-25 · Hem 1989–90 ile 1998–99 hem de 2009–10 ile 2018–19 arasında Süper Lig’de oynayan bir takım yaz.

**16 cevap.** Her iki kapalı aralıkta en az bir sezon; aradaki yıllarda kesintisiz katılım şartı yok.

- **20 puan:** Beşiktaş; Fenerbahçe; Galatasaray; Trabzonspor.
- **40 puan:** Antalyaspor; Bursaspor; Kayserispor; Konyaspor; Samsunspor.
- **60 puan:** Eskişehirspor; Gaziantepspor; Gençlerbirliği; MKE Ankaragücü.
- **80 puan:** Adanaspor; Kardemir Karabükspor.
- **100 puan:** Denizlispor.

Kaynak: [LIG_TARIHI](https://www.rsssf.org/tablest/turkhist.html), [L1998](https://www.rsssf.org/tablest/tur98.html), [L1999](https://www.rsssf.org/tablest/tur99.html), [L2000](https://www.rsssf.org/tablest/tur00.html), [L2001](https://www.rsssf.org/tablest/tur01.html), [L2002](https://www.rsssf.org/tablest/tur02.html), [L2003](https://www.rsssf.org/tablest/tur03.html), [L2004](https://www.rsssf.org/tablest/tur04.html), [L2005](https://www.rsssf.org/tablest/tur05.html), [L2006](https://www.rsssf.org/tablest/tur06.html), [L2007](https://www.rsssf.org/tablest/tur07.html), [L2008](https://www.rsssf.org/tablest/tur08.html), [L2009](https://www.rsssf.org/tablest/tur09.html), [L2010](https://www.rsssf.org/tablest/tur2010.html), [L2011](https://www.rsssf.org/tablest/tur2011.html), [L2012](https://www.rsssf.org/tablest/tur2012.html), [L2013](https://www.rsssf.org/tablest/tur2013.html), [L2014](https://www.rsssf.org/tablest/tur2014.html), [L2015](https://www.rsssf.org/tablest/tur2015.html), [L2016](https://www.rsssf.org/tablest/tur2016.html), [L2017](https://www.rsssf.org/tablest/tur2017.html), [L2018](https://www.rsssf.org/tablest/tur2018.html), [L2019](https://www.rsssf.org/tablest/tur2019.html), [L2020](https://www.rsssf.org/tablest/tur2020.html), [L2021](https://www.rsssf.org/tablest/tur2021.html), [L2022](https://www.rsssf.org/tablest/tur2022.html), [L2023](https://www.rsssf.org/tablest/tur2023.html), [L2024](https://www.rsssf.org/tablest/tur2024.html).

<a id="d50-26"></a>
### D50-26 · Süper Lig’e ilk kez 1989–90 veya sonrasında katılan bir takım yaz.

**29 cevap.** 1959–1988/89 üst lig tablolarında bulunmayan, 1989/90–2025/26 tablolarında bulunan kulüpler. Eski/yeni Erzurum ve Hacettepe kulüpleri ayrı. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.

- **40 puan:** Sivasspor; İstanbul Başakşehir.
- **60 puan:** Alanyaspor; Gaziantep FK; Hatayspor; Eyüpspor.
- **80 puan:** Akhisarspor; Elazığspor; Kardemir Karabükspor; Manisaspor; Yeni Malatyaspor; Bodrum FK.
- **100 puan:** Akçaabat Sebatspor; Ankaraspor; Aydınspor; Bakırköyspor; Bucaspor; Dardanelspor; Erzurumspor (eski kulüp); Erzurumspor FK; Hacettepe (OFTAŞ); Kayseri Erciyesspor; Pendikspor; Petrol Ofisi; Siirtspor; Vanspor (eski kulüp); Yozgatspor; Zeytinburnuspor; Ümraniyespor.

Kaynak: [LIG_TARIHI](https://www.rsssf.org/tablest/turkhist.html), [L1998](https://www.rsssf.org/tablest/tur98.html), [L1999](https://www.rsssf.org/tablest/tur99.html), [L2000](https://www.rsssf.org/tablest/tur00.html), [L2001](https://www.rsssf.org/tablest/tur01.html), [L2002](https://www.rsssf.org/tablest/tur02.html), [L2003](https://www.rsssf.org/tablest/tur03.html), [L2004](https://www.rsssf.org/tablest/tur04.html), [L2005](https://www.rsssf.org/tablest/tur05.html), [L2006](https://www.rsssf.org/tablest/tur06.html), [L2007](https://www.rsssf.org/tablest/tur07.html), [L2008](https://www.rsssf.org/tablest/tur08.html), [L2009](https://www.rsssf.org/tablest/tur09.html), [L2010](https://www.rsssf.org/tablest/tur2010.html), [L2011](https://www.rsssf.org/tablest/tur2011.html), [L2012](https://www.rsssf.org/tablest/tur2012.html), [L2013](https://www.rsssf.org/tablest/tur2013.html), [L2014](https://www.rsssf.org/tablest/tur2014.html), [L2015](https://www.rsssf.org/tablest/tur2015.html), [L2016](https://www.rsssf.org/tablest/tur2016.html), [L2017](https://www.rsssf.org/tablest/tur2017.html), [L2018](https://www.rsssf.org/tablest/tur2018.html), [L2019](https://www.rsssf.org/tablest/tur2019.html), [L2020](https://www.rsssf.org/tablest/tur2020.html), [L2021](https://www.rsssf.org/tablest/tur2021.html), [L2022](https://www.rsssf.org/tablest/tur2022.html), [L2023](https://www.rsssf.org/tablest/tur2023.html), [L2024](https://www.rsssf.org/tablest/tur2024.html), [L2025](https://www.rsssf.org/tablest/tur2025.html), [L2026](https://www.rsssf.org/tablest/tur2026.html).

<a id="d50-27"></a>
### D50-27 · Süper Lig’de oynayan bir İstanbul takımı yaz.

**18 cevap.** Kulübün İstanbul temsilcisi olduğu katılımlar; sponsorlar ve ilçe adları ayrıca takım sayılmaz. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.

- **20 puan:** Beşiktaş; Fenerbahçe; Galatasaray.
- **40 puan:** İstanbul Başakşehir.
- **60 puan:** Fatih Karagümrük; Kasımpaşa; Eyüpspor.
- **80 puan:** Sarıyer; İstanbulspor.
- **100 puan:** Adalet; Beykoz; Beyoğluspor; Feriköy; Pendikspor; Vefa; Yeşildirek; Zeytinburnuspor; Ümraniyespor.

Kaynak: [LIG_TARIHI](https://www.rsssf.org/tablest/turkhist.html), [L1998](https://www.rsssf.org/tablest/tur98.html), [L1999](https://www.rsssf.org/tablest/tur99.html), [L2000](https://www.rsssf.org/tablest/tur00.html), [L2001](https://www.rsssf.org/tablest/tur01.html), [L2002](https://www.rsssf.org/tablest/tur02.html), [L2003](https://www.rsssf.org/tablest/tur03.html), [L2004](https://www.rsssf.org/tablest/tur04.html), [L2005](https://www.rsssf.org/tablest/tur05.html), [L2006](https://www.rsssf.org/tablest/tur06.html), [L2007](https://www.rsssf.org/tablest/tur07.html), [L2008](https://www.rsssf.org/tablest/tur08.html), [L2009](https://www.rsssf.org/tablest/tur09.html), [L2010](https://www.rsssf.org/tablest/tur2010.html), [L2011](https://www.rsssf.org/tablest/tur2011.html), [L2012](https://www.rsssf.org/tablest/tur2012.html), [L2013](https://www.rsssf.org/tablest/tur2013.html), [L2014](https://www.rsssf.org/tablest/tur2014.html), [L2015](https://www.rsssf.org/tablest/tur2015.html), [L2016](https://www.rsssf.org/tablest/tur2016.html), [L2017](https://www.rsssf.org/tablest/tur2017.html), [L2018](https://www.rsssf.org/tablest/tur2018.html), [L2019](https://www.rsssf.org/tablest/tur2019.html), [L2020](https://www.rsssf.org/tablest/tur2020.html), [L2021](https://www.rsssf.org/tablest/tur2021.html), [L2022](https://www.rsssf.org/tablest/tur2022.html), [L2023](https://www.rsssf.org/tablest/tur2023.html), [L2024](https://www.rsssf.org/tablest/tur2024.html), [L2025](https://www.rsssf.org/tablest/tur2025.html), [L2026](https://www.rsssf.org/tablest/tur2026.html).

<a id="d50-28"></a>
### D50-28 · Süper Lig’de oynayan, İstanbul dışından bir takım yaz.

**59 cevap.** Kulübün tarihsel lig tablosunda temsil ettiği şehir esas; İstanbul kulüplerinin geçici tarafsız saha maçları dahil değil. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.

- **20 puan:** Trabzonspor.
- **40 puan:** Adana Demirspor; Antalyaspor; Bursaspor; Kayserispor; Konyaspor; Samsunspor; Sivasspor.
- **60 puan:** Alanyaspor; Altay; Denizlispor; Eskişehirspor; Gaziantep FK; Gaziantepspor; Gençlerbirliği; Göztepe; Hatayspor; Kocaelispor; MKE Ankaragücü; Çaykur Rizespor.
- **80 puan:** Adanaspor; Akhisarspor; Boluspor; Diyarbakırspor; Elazığspor; Giresunspor; Kardemir Karabükspor; Karşıyaka; Malatyaspor; Manisaspor; Mersin İdman Yurdu; Orduspor; Sakaryaspor; Yeni Malatyaspor; Bodrum FK.
- **100 puan:** Akçaabat Sebatspor; Altınordu; Ankara Demirspor; Ankaraspor; Aydınspor; Bakırköyspor; Balıkesirspor; Bucaspor; Dardanelspor; Erzurumspor (eski kulüp); Erzurumspor FK; Hacettepe (OFTAŞ); Hacettepe (eski kulüp); Kahramanmaraşspor; Kayseri Erciyesspor; Kırıkkalespor; Petrol Ofisi; Siirtspor; Türk Telekomspor; Vanspor (eski kulüp); Yozgatspor; Zonguldakspor; İzmirspor; Şekerspor.

Kaynak: [LIG_TARIHI](https://www.rsssf.org/tablest/turkhist.html), [L1998](https://www.rsssf.org/tablest/tur98.html), [L1999](https://www.rsssf.org/tablest/tur99.html), [L2000](https://www.rsssf.org/tablest/tur00.html), [L2001](https://www.rsssf.org/tablest/tur01.html), [L2002](https://www.rsssf.org/tablest/tur02.html), [L2003](https://www.rsssf.org/tablest/tur03.html), [L2004](https://www.rsssf.org/tablest/tur04.html), [L2005](https://www.rsssf.org/tablest/tur05.html), [L2006](https://www.rsssf.org/tablest/tur06.html), [L2007](https://www.rsssf.org/tablest/tur07.html), [L2008](https://www.rsssf.org/tablest/tur08.html), [L2009](https://www.rsssf.org/tablest/tur09.html), [L2010](https://www.rsssf.org/tablest/tur2010.html), [L2011](https://www.rsssf.org/tablest/tur2011.html), [L2012](https://www.rsssf.org/tablest/tur2012.html), [L2013](https://www.rsssf.org/tablest/tur2013.html), [L2014](https://www.rsssf.org/tablest/tur2014.html), [L2015](https://www.rsssf.org/tablest/tur2015.html), [L2016](https://www.rsssf.org/tablest/tur2016.html), [L2017](https://www.rsssf.org/tablest/tur2017.html), [L2018](https://www.rsssf.org/tablest/tur2018.html), [L2019](https://www.rsssf.org/tablest/tur2019.html), [L2020](https://www.rsssf.org/tablest/tur2020.html), [L2021](https://www.rsssf.org/tablest/tur2021.html), [L2022](https://www.rsssf.org/tablest/tur2022.html), [L2023](https://www.rsssf.org/tablest/tur2023.html), [L2024](https://www.rsssf.org/tablest/tur2024.html), [L2025](https://www.rsssf.org/tablest/tur2025.html), [L2026](https://www.rsssf.org/tablest/tur2026.html).

<a id="d50-29"></a>
### D50-29 · 1999–2000 sezonunda Süper Lig’de oynayan bir takım yaz.

**18 cevap.** Sezonun tüm üst lig katılımcıları. 2009–10 Ankaraspor: sezon içi ihraç ve iptal edilen maçlara rağmen katılımcı kulüp dahil.

- **20 puan:** Beşiktaş; Fenerbahçe; Galatasaray; Trabzonspor.
- **40 puan:** Antalyaspor; Bursaspor; Samsunspor.
- **60 puan:** Altay; Denizlispor; Gaziantepspor; Gençlerbirliği; Göztepe; Kocaelispor; MKE Ankaragücü.
- **80 puan:** Adanaspor; İstanbulspor.
- **100 puan:** Erzurumspor (eski kulüp); Vanspor (eski kulüp).

Kaynak: [L2000](https://www.rsssf.org/tablest/tur00.html).

<a id="d50-30"></a>
### D50-30 · 2009–10 sezonunda Süper Lig’de oynayan bir takım yaz.

**18 cevap.** Sezonun tüm üst lig katılımcıları. 2009–10 Ankaraspor: sezon içi ihraç ve iptal edilen maçlara rağmen katılımcı kulüp dahil.

- **20 puan:** Beşiktaş; Bursaspor; Fenerbahçe; Galatasaray; Trabzonspor.
- **40 puan:** Antalyaspor; Kayserispor; Sivasspor; İstanbul Başakşehir.
- **60 puan:** Denizlispor; Eskişehirspor; Gaziantepspor; Gençlerbirliği; Kasımpaşa; MKE Ankaragücü.
- **80 puan:** Diyarbakırspor; Manisaspor.
- **100 puan:** Ankaraspor.

Kaynak: [L2010](https://www.rsssf.org/tablest/tur2010.html).

<a id="d50-31"></a>
### D50-31 · 2023–24 sezonunda Süper Lig’de oynayan bir takım yaz.

**20 cevap.** Sezonun tüm üst lig katılımcıları. 2009–10 Ankaraspor: sezon içi ihraç ve iptal edilen maçlara rağmen katılımcı kulüp dahil.

- **20 puan:** Beşiktaş; Fenerbahçe; Galatasaray; Trabzonspor.
- **40 puan:** Adana Demirspor; Antalyaspor; Kayserispor; Konyaspor; Samsunspor; Sivasspor; İstanbul Başakşehir.
- **60 puan:** Alanyaspor; Fatih Karagümrük; Gaziantep FK; Hatayspor; Kasımpaşa; MKE Ankaragücü; Çaykur Rizespor.
- **80 puan:** İstanbulspor.
- **100 puan:** Pendikspor.

Kaynak: [L2024](https://www.rsssf.org/tablest/tur2024.html).

<a id="d50-32"></a>
### D50-32 · 2020–21 sezonunda Süper Lig’de oynayan bir takım yaz.

**21 cevap.** 2020–21 sezonunun 21 üst lig katılımcısı; 2019–20 düşmenin kaldırılmasının ardından oynanan sezon.

- **20 puan:** Beşiktaş; Fenerbahçe; Galatasaray; Trabzonspor.
- **40 puan:** Antalyaspor; Kayserispor; Konyaspor; Sivasspor; İstanbul Başakşehir.
- **60 puan:** Alanyaspor; Denizlispor; Fatih Karagümrük; Gaziantep FK; Gençlerbirliği; Göztepe; Hatayspor; Kasımpaşa; MKE Ankaragücü; Çaykur Rizespor.
- **80 puan:** Yeni Malatyaspor.
- **100 puan:** Erzurumspor FK.

Kaynak: [L2021](https://www.rsssf.org/tablest/tur2021.html).

<a id="d50-33"></a>
### D50-33 · Galatasaray’ın Şampiyonlar Ligi’nde karşılaştığı bir takım yaz.

**69 cevap.** Şampiyon Kulüpler Kupası eski adı dahil; eleme, grup/lig ve eleme aşaması maçları. 1955–56–2025–26; UEFA Kupası, Kupa Galipleri Kupası ve Süper Kupa hariç.

- **20 puan:** Barcelona; Bayern Münih; Borussia Dortmund; Chelsea; Juventus; Liverpool; Manchester United; Milan; Real Madrid; Arsenal; Manchester City.
- **40 puan:** Atletico Madrid; Lazio; PSV; Paris Saint-Germain; Rangers; Roma; Schalke 04; Benfica; Porto; Ajax.
- **60 puan:** Athletic Bilbao; Bordeaux; CSKA Moskova; Club Brugge; Deportivo La Coruna; Hertha Berlin; Kopenhag; Monaco; Olympiakos; Rapid Wien; Sparta Praha; Spartak Moskova; Sturm Graz; Anderlecht; Young Boys; Eintracht Frankfurt.
- **80 puan:** Braga; CFR Cluj; CSKA Sofya; Dinamo Bükreş; Ferencváros; Grasshoppers; IFK Göteborg; Levski Sofia; Lokomotiv Moskova; Nantes; Sion; St. Gallen; Steaua Bükreş; Zürich; Molde; Bodø/Glimt; Union Saint-Gilloise.
- **100 puan:** Avenir Beggen; Cork City; Legia Varşova; Mlada Boleslav; Neuchatel Xamax; Parma; Polonia Bytom; Real Sociedad; Rosenborg; Spartak Trnava; Vllaznia; Waterford; Astana; Žalgiris; Olimpija Ljubljana.

Kaynak: [GS_AVRUPA](https://www.galatasaray.org/s/avrupa-kupalarinda-galatasaray/26).

<a id="d50-34"></a>
### D50-34 · Galatasaray’ın UEFA Kupası veya Avrupa Ligi’nde karşılaştığı bir takım yaz.

**56 cevap.** 1975–76–2025–26 UEFA Kupası/Avrupa Ligi; elemeler dahil. Şampiyonlar Ligi, Kupa Galipleri Kupası ve Süper Kupa hariç.

- **20 puan:** Arsenal; Borussia Dortmund; Barcelona.
- **40 puan:** Atletico Madrid; Bayer Leverkusen; Benfica; Leeds United; Roma; Lazio; Rangers; Marsilya; Tottenham; Ajax.
- **60 puan:** Bordeaux; Crvena zvezda; Hamburg; Hertha Berlin; Mallorca; Olympiakos; Panathinaikos; Rapid Wien; Sparta Praha; Sturm Graz; Villarreal; Hajduk Split; Lokomotiv Moskova; PAOK; AZ Alkmaar; Malmö; Dinamo Kiev.
- **80 puan:** Austria Wien; Dinamo Bükreş; Helsingborg; Sion; Torpedo Moskova; Tromsø; West Bromwich Albion; Östersunds; Neftçi Bakü; Elfsborg.
- **100 puan:** Bellinzona; Bologna; Eintracht Frankfurt; GKS Katowice; Levadia Tallinn; Maccabi Netanya; Metalist Kharkiv; Panionios; Slaven Belupo; Tobol; Universitatea Craiova; OFK Belgrad; Karpaty Lviv; St. Johnstone; Randers; RFS.

Kaynak: [GS_AVRUPA](https://www.galatasaray.org/s/avrupa-kupalarinda-galatasaray/26).

<a id="d50-35"></a>
### D50-35 · 2000–01 ile 2009–10 arasında Galatasaray’ın Avrupa’da karşılaştığı bir takım yaz.

**44 cevap.** İki sezon sınırı dahil; Şampiyonlar Ligi ve UEFA Kupası/Avrupa Ligi elemeleri dahil. Ağustos 2000 UEFA Süper Kupa Real Madrid karşılaşması bu kümede ayrıca dahildir; maç kanıtı kulüp sayfasında 1999–2000 başlığı altında yer alır.

- **20 puan:** Barcelona; Juventus; Liverpool; Milan; Real Madrid.
- **40 puan:** Atletico Madrid; Bayer Leverkusen; Benfica; Lazio; PSV; Paris Saint-Germain; Rangers; Roma.
- **60 puan:** Bordeaux; Club Brugge; Deportivo La Coruna; Hamburg; Hertha Berlin; Monaco; Olympiakos; Panathinaikos; Sturm Graz; Villarreal.
- **80 puan:** Austria Wien; CSKA Sofya; Dinamo Bükreş; Helsingborg; Levski Sofia; Lokomotiv Moskova; Nantes; Sion; St. Gallen; Steaua Bükreş; Tromsø.
- **100 puan:** Bellinzona; Levadia Tallinn; Maccabi Netanya; Metalist Kharkiv; Mlada Boleslav; Panionios; Real Sociedad; Slaven Belupo; Tobol; Vllaznia.

Kaynak: [GS_AVRUPA](https://www.galatasaray.org/s/avrupa-kupalarinda-galatasaray/26).

<a id="d50-36"></a>
### D50-36 · Avrupa Şampiyonası finallerinde Türkiye adına gol atan bir futbolcu yaz.

**16 cevap.** Yalnız final turnuvaları; elemeler, seri penaltılar ve kendi kalesine goller hariç. Kesim EURO 2024 final turnuvası sonu.

- **20 puan:** Semih Şentürk; Arda Turan; Arda Güler.
- **40 puan:** Hakan Şükür; Merih Demiral; Nihat Kahveci; Burak Yılmaz.
- **60 puan:** Hakan Çalhanoğlu; Kerem Aktürkoğlu; Cenk Tosun.
- **80 puan:** İrfan Can Kahveci; Ozan Tufan; Mert Müldür.
- **100 puan:** Okan Buruk; Uğur Boral; Samet Akaydin.

Kaynak: [UEFA_EURO](https://www.uefa.com/news/0253-0d8226a55a87-32099f64e213-1000--uefa-european-championship-records-turkey/).

<a id="d50-37"></a>
### D50-37 · Türkiye’nin EURO 2008 kadrosundan bir futbolcu yaz.

**23 cevap.** Turnuva öncesindeki son 23 kişilik kadro; geniş aday kadro değil. Maçta süre alma şartı yok.

- **20 puan:** Rüştü Reçber; Arda Turan; Nihat Kahveci; Semih Şentürk.
- **40 puan:** Volkan Demirel; Emre Belözoğlu; Hamit Altıntop; Tuncay Şanlı.
- **60 puan:** Servet Çetin; Hakan Balta; Uğur Boral; Mehmet Aurélio; Mehmet Topal; Gökdeniz Karadeniz.
- **80 puan:** Sabri Sarıoğlu; Gökhan Zan; Emre Aşık; Tümer Metin; Colin Kazım-Richards.
- **100 puan:** Tolga Zengin; Emre Güngör; Ayhan Akman; Mevlüt Erdinç.

Kaynak: [TFF_08_SQUAD](https://www.tff.org/default.aspx?ftxtID=4190&pageID=715).

<a id="d50-38"></a>
### D50-38 · Türkiye’nin EURO 2016 kadrosundan bir futbolcu yaz.

**23 cevap.** Son turnuva listesi; geniş aday kadro değil. Maçta süre alma şartı yok.

- **20 puan:** Hakan Çalhanoğlu; Arda Turan; Burak Yılmaz.
- **40 puan:** Gökhan Gönül; Caner Erkin; Emre Mor; Nuri Şahin; Selçuk İnan.
- **60 puan:** Volkan Babacan; Mehmet Topal; Oğuzhan Özyakup; Ozan Tufan; Cenk Tosun.
- **80 puan:** Şener Özbayraklı; Hakan Balta; Semih Kaya; Volkan Şen; Olcay Şahan.
- **100 puan:** Harun Tekin; Onur Kıvrak; Ahmet Çalık; İsmail Köybaşı; Yunus Mallı.

Kaynak: [TFF_16_SQUAD](https://www.tff.org/default.aspx?ftxtID=25232&pageID=202).

<a id="d50-39"></a>
### D50-39 · Türkiye’nin EURO 2020 kadrosundan bir futbolcu yaz.

**26 cevap.** 2021’de oynanan EURO 2020. Nihai 26 kişilik liste; süre alma şartı yok.

- **20 puan:** Hakan Çalhanoğlu; Burak Yılmaz; Cengiz Ünder.
- **40 puan:** Uğurcan Çakır; Çağlar Söyüncü; Merih Demiral; Yusuf Yazıcı; Ozan Tufan.
- **60 puan:** Zeki Çelik; Kaan Ayhan; Mert Müldür; Ozan Kabak; İrfan Can Kahveci; Orkun Kökçü.
- **80 puan:** Altay Bayındır; Mert Günok; Umut Meraş; Okay Yokuşlu; Enes Ünal; Kerem Aktürkoğlu.
- **100 puan:** Rıdvan Yılmaz; Dorukhan Toköz; Taylan Antalyalı; Abdülkadir Ömür; Halil Dervişoğlu; Kenan Karaman.

Kaynak: [TFF_20_SQUAD](https://www.tff.org/Default.aspx?ftxtId=35271&pageId=200).

<a id="d50-40"></a>
### D50-40 · Türkiye’nin EURO 2024 kadrosundan bir futbolcu yaz.

**26 cevap.** Nihai turnuva listesi; ön aday listesi değil. Süre alma şartı yok.

- **20 puan:** Mert Günok; Ferdi Kadıoğlu; Merih Demiral; Arda Güler.
- **40 puan:** Mert Müldür; Samet Akaydin; Hakan Çalhanoğlu; Barış Alper Yılmaz; Kenan Yıldız.
- **60 puan:** Abdülkerim Bardakcı; İsmail Yüksek; Kaan Ayhan; Orkun Kökçü; Cenk Tosun.
- **80 puan:** Zeki Çelik; Okay Yokuşlu; Salih Özcan; İrfan Can Kahveci; Kerem Aktürkoğlu; Yunus Akgün.
- **100 puan:** Altay Bayındır; Uğurcan Çakır; Ahmetcan Kaplan; Bertuğ Yıldırım; Semih Kılıçsoy; Yusuf Yazıcı.

Kaynak: [TFF_24_SQUAD](https://www.tff.org/default.aspx?pageID=1645), [TFF_CZE24](https://www.tff.org/Default.aspx?ftxtId=44693&pageId=200).

<a id="d50-41"></a>
### D50-41 · Türkiye’nin 2002 Dünya Kupası kadrosundan bir futbolcu yaz.

**23 cevap.** Yalnız 2002 final turnuvasının forma numaralı nihai listesi; teknik ekip, eleme/aday kadro ve ek sezon kayıtları hariç.

- **20 puan:** Rüştü Reçber; Hakan Şükür; Hasan Şaş; İlhan Mansız.
- **40 puan:** Bülent Korkmaz; Alpay Özalan; Yıldıray Baştürk; Emre Belözoğlu; Ümit Davala.
- **60 puan:** Fatih Akyel; Ümit Özat; Hakan Ünsal; Okan Buruk; Tugay Kerimoğlu; Ergün Penbe.
- **80 puan:** Mustafa İzzet; Tayfur Havutçu; Abdullah Ercan; Arif Erdem; Nihat Kahveci.
- **100 puan:** Ömer Çatkıç; Zafer Özgültekin; Emre Aşık.

Kaynak: [DFB_02](https://datencenter.dfb.de/en/competitions/fifa-world-cup/seasons/2002-in-japan-south-korea/teams/tuerkiye?datacenter_name=data-center).

<a id="d50-42"></a>
### D50-42 · Türkiye’nin EURO 1996 kadrosundan bir futbolcu yaz.

**22 cevap.** Nihai 22 kişilik turnuva kadrosu. Aday kadro veya maçta süre alma şartı yok.

- **20 puan:** Rüştü Reçber; Hakan Şükür; Sergen Yalçın.
- **40 puan:** Hami Mandıralı; Tugay Kerimoğlu; Bülent Korkmaz; Alpay Özalan.
- **60 puan:** Oğuz Çetin; Abdullah Ercan; Arif Erdem; Ertuğrul Sağlam; Tayfun Korkut.
- **80 puan:** Recep Çetin; Ogün Temizkanoğlu; Tolunay Kafkas; Saffet Sancaklı; Orhan Çıkırıkçı.
- **100 puan:** Adnan Erkan; Şanver Göymen; Vedat İnceefe; Rahim Zafer; Faruk Yiğit.

Kaynak: [EURO1996](https://www.11v11.com/competitions/uefa-european-championship/1996/squads/turkey/).

<a id="d50-43"></a>
### D50-43 · Türkiye’nin EURO 2000 kadrosundan bir futbolcu yaz.

**22 cevap.** Nihai 22 kişilik turnuva kadrosu. Aday kadro veya maçta süre alma şartı yok.

- **20 puan:** Hakan Şükür; Rüştü Reçber; Sergen Yalçın.
- **40 puan:** Okan Buruk; Tugay Kerimoğlu; Alpay Özalan; Ümit Davala.
- **60 puan:** Arif Erdem; Ergün Penbe; Hakan Ünsal; Suat Kaya; Tayfur Havutçu; Fatih Akyel.
- **80 puan:** Ogün Temizkanoğlu; Tayfun Korkut; Abdullah Ercan; Oktay Derelioğlu; Mustafa İzzet.
- **100 puan:** Fevzi Tuncay; Ömer Çatkıç; Osman Özköylü; Ayhan Akman.

Kaynak: [EURO2000](https://www.11v11.com/competitions/uefa-european-championship/2000/squads/turkey/).

<a id="d50-44"></a>
### D50-44 · Galatasaray’ın Eylül 2013’teki Şampiyonlar Ligi kadrosundan bir futbolcu yaz.

**25 cevap.** Kulübün o tarihte bildirdiği 25 kişi; 2013–14 kış güncellemesi veya sezon boyunca süre alanlar listesi değil.

- **20 puan:** Didier Drogba; Wesley Sneijder; Fernando Muslera; Burak Yılmaz.
- **40 puan:** Felipe Melo; Selçuk İnan; Hamit Altıntop; Bruma.
- **60 puan:** Umut Bulut; Emmanuel Eboué; Albert Riera; Semih Kaya; Hakan Balta; Sabri Sarıoğlu.
- **80 puan:** Aurélien Chedjou; Nordin Amrabat; Dany Nounkeu; Emre Çolak; Gökhan Zan.
- **100 puan:** Ceyhun Gülselam; Aydın Yılmaz; Yekta Kurtuluş; Engin Baytar; Eray İşcan; Ufuk Ceylan.

Kaynak: [GS2013](https://www.galatasaray.org/haber/futbol/sampiyonlar-ligi/uefa-sampiyonlar-ligi-kadrosu-belli-oldu/6765).

<a id="d50-45"></a>
### D50-45 · Süper Lig’de gol kralı olan bir futbolcu yaz.

**51 cevap.** 1959–2025/26, tüm dönem; ortak gol kralları dahil. Erkekler ulusal üst lig; kupa/Avrupa golleri ve 1959 öncesi turnuvalar dışarıda. Aynı kişi tek cevap. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.

- **20 puan:** Alex de Souza; Burak Yılmaz; Hakan Şükür; Mauro Icardi; Metin Oktay; Tanju Çolak; Victor Osimhen.
- **40 puan:** Aykut Kocaman; Bafétimbi Gomis; Enner Valencia; Fatih Tekke; Feyyaz Uçar; Mario Gómez; Semih Şentürk; Şota Arveladze; Paul Onuachu.
- **60 puan:** Alexander Sørloth; Arif Erdem; Cemil Turan; Fethi Heper; Gökhan Ünal; Mbaye Diagne; Milan Baroš; Mustafa Denizli; Okan Yılmaz; Selçuk Yula; Serkan Aykut; Vágner Love; İlhan Mansız; Eldor Shomurodov.
- **80 puan:** Aaron Boupendza; Aatif Chahechouhe; Ariza Makukula; Bülent Uygun; Fernandão; Fevzi Zemzem; Necmi Perekli; Ogün Altıparmak; Osman Arpacıoğlu; Umut Bozok; Zafer Biryol.
- **100 puan:** Ali Osman Renklibay; Aykut Yiğit; Bahtiyar Yorulmaz; Bora Öztürk; Ertan Adatepe; Fikri Elma; Güven Önüt; Tarik Hodžić; Ömer Kaner; Özer Umdu.

Kaynak: [TFF_LIG](https://www.tff.org/default.aspx?pageID=545), [KRALLAR](https://www.rsssf.org/tablest/turktops.html).

<a id="d50-46"></a>
### D50-46 · 1959 ile 1999–2000 arasında Süper Lig’de gol kralı olan bir futbolcu yaz.

**26 cevap.** 1959–1999/2000 dahil. Erkekler ulusal üst lig; kupa/Avrupa golleri ve 1959 öncesi turnuvalar dışarıda. Aynı kişi tek cevap.

- **20 puan:** Hakan Şükür; Metin Oktay; Tanju Çolak.
- **40 puan:** Aykut Kocaman; Feyyaz Uçar; Şota Arveladze.
- **60 puan:** Cemil Turan; Fethi Heper; Mustafa Denizli; Selçuk Yula; Serkan Aykut.
- **80 puan:** Bülent Uygun; Fevzi Zemzem; Necmi Perekli; Ogün Altıparmak; Osman Arpacıoğlu.
- **100 puan:** Ali Osman Renklibay; Aykut Yiğit; Bahtiyar Yorulmaz; Bora Öztürk; Ertan Adatepe; Fikri Elma; Güven Önüt; Tarik Hodžić; Ömer Kaner; Özer Umdu.

Kaynak: [TFF_LIG](https://www.tff.org/default.aspx?pageID=545), [KRALLAR](https://www.rsssf.org/tablest/turktops.html).

<a id="d50-47"></a>
### D50-47 · 2000–01 ile 2025–26 arasında Süper Lig’de gol kralı olan bir futbolcu yaz.

**25 cevap.** 2000/01–2025/26 dahil. Eski havuzdaki 10 yıllık Q02/Q03 genişletildi; 10 ve 9 cevaplı eski sorular ayrı taşınmadı. Erkekler ulusal üst lig; kupa/Avrupa golleri ve 1959 öncesi turnuvalar dışarıda. Aynı kişi tek cevap. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.

- **20 puan:** Alex de Souza; Burak Yılmaz; Mauro Icardi; Victor Osimhen.
- **40 puan:** Bafétimbi Gomis; Enner Valencia; Fatih Tekke; Mario Gómez; Semih Şentürk; Paul Onuachu.
- **60 puan:** Alexander Sørloth; Arif Erdem; Gökhan Ünal; Mbaye Diagne; Milan Baroš; Okan Yılmaz; Vágner Love; İlhan Mansız; Eldor Shomurodov.
- **80 puan:** Aaron Boupendza; Aatif Chahechouhe; Ariza Makukula; Fernandão; Umut Bozok.
- **100 puan:** Zafer Biryol.

Kaynak: [TFF_LIG](https://www.tff.org/default.aspx?pageID=545), [KRALLAR](https://www.rsssf.org/tablest/turktops.html).

<a id="d50-48"></a>
### D50-48 · 1980–81 ile 2025–26 arasında Süper Lig’de gol kralı olan bir futbolcu yaz.

**36 cevap.** 1980/81–2025/26 dahil. Erkekler ulusal üst lig; kupa/Avrupa golleri ve 1959 öncesi turnuvalar dışarıda. Aynı kişi tek cevap. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.

- **20 puan:** Alex de Souza; Burak Yılmaz; Hakan Şükür; Mauro Icardi; Tanju Çolak; Victor Osimhen.
- **40 puan:** Aykut Kocaman; Bafétimbi Gomis; Enner Valencia; Fatih Tekke; Feyyaz Uçar; Mario Gómez; Semih Şentürk; Şota Arveladze; Paul Onuachu.
- **60 puan:** Alexander Sørloth; Arif Erdem; Gökhan Ünal; Mbaye Diagne; Milan Baroš; Okan Yılmaz; Selçuk Yula; Serkan Aykut; Vágner Love; İlhan Mansız; Eldor Shomurodov.
- **80 puan:** Aaron Boupendza; Aatif Chahechouhe; Ariza Makukula; Bülent Uygun; Fernandão; Umut Bozok; Zafer Biryol.
- **100 puan:** Aykut Yiğit; Bora Öztürk; Tarik Hodžić.

Kaynak: [TFF_LIG](https://www.tff.org/default.aspx?pageID=545), [KRALLAR](https://www.rsssf.org/tablest/turktops.html).

<a id="d50-49"></a>
### D50-49 · En az 20 golle Süper Lig gol kralı olan bir futbolcu yaz.

**35 cevap.** Yalnız gol kralı olduğu sezonun toplamı en az 20. Gol kralı olmadan 20 atanlar dahil değil. 1959–2025/26. Erkekler ulusal üst lig; kupa/Avrupa golleri ve 1959 öncesi turnuvalar dışarıda. Aynı kişi tek cevap. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.

- **20 puan:** Alex de Souza; Burak Yılmaz; Hakan Şükür; Mauro Icardi; Metin Oktay; Tanju Çolak; Victor Osimhen.
- **40 puan:** Aykut Kocaman; Bafétimbi Gomis; Enner Valencia; Fatih Tekke; Feyyaz Uçar; Mario Gómez; Şota Arveladze; Paul Onuachu.
- **60 puan:** Alexander Sørloth; Arif Erdem; Fethi Heper; Gökhan Ünal; Mbaye Diagne; Milan Baroš; Okan Yılmaz; Serkan Aykut; Vágner Love; İlhan Mansız; Eldor Shomurodov.
- **80 puan:** Aaron Boupendza; Ariza Makukula; Bülent Uygun; Fernandão; Umut Bozok; Zafer Biryol.
- **100 puan:** Aykut Yiğit; Ertan Adatepe; Fikri Elma.

Kaynak: [TFF_LIG](https://www.tff.org/default.aspx?pageID=545), [KRALLAR](https://www.rsssf.org/tablest/turktops.html).

<a id="d50-50"></a>
### D50-50 · En az 25 golle Süper Lig gol kralı olan bir futbolcu yaz.

**18 cevap.** Yalnız gol kralı olduğu sezonun toplamı en az 25. Gol kralı olmadan 25 atanlar dahil değil. 1959–2025/26. Erkekler ulusal üst lig; kupa/Avrupa golleri ve 1959 öncesi turnuvalar dışarıda. Aynı kişi tek cevap. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.

- **20 puan:** Alex de Souza; Burak Yılmaz; Hakan Şükür; Mauro Icardi; Metin Oktay; Tanju Çolak; Victor Osimhen.
- **40 puan:** Aykut Kocaman; Bafétimbi Gomis; Enner Valencia; Fatih Tekke; Feyyaz Uçar; Mario Gómez; Şota Arveladze.
- **60 puan:** Gökhan Ünal; Mbaye Diagne; Serkan Aykut.
- **100 puan:** Zafer Biryol.

Kaynak: [TFF_LIG](https://www.tff.org/default.aspx?pageID=545), [KRALLAR](https://www.rsssf.org/tablest/turktops.html).

## Kaynak dizini

- **LIG_TARIHI:** [RSSSF — Turkey, Final Tables (1959–1996/97)](https://www.rsssf.org/tablest/turkhist.html) — İkincil istatistik arşivi. Erdinç Sivritepe ve Baki Demirkıran. Yalnız ulusal üst lig; 1959 öncesi kayıtlar dışarıda. 1959 ve 1962/63 grupları sezon katılımında tekilleştirilir.
- **L1998:** [RSSSF — Turkey 1997/98](https://www.rsssf.org/tablest/tur98.html) — İkincil istatistik arşivi. Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur.
- **L1999:** [RSSSF — Turkey 1998/99](https://www.rsssf.org/tablest/tur99.html) — İkincil istatistik arşivi. Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur.
- **L2000:** [RSSSF — Turkey 1999/00](https://www.rsssf.org/tablest/tur00.html) — İkincil istatistik arşivi. Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur.
- **L2001:** [RSSSF — Turkey 2000/01](https://www.rsssf.org/tablest/tur01.html) — İkincil istatistik arşivi. Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur.
- **L2002:** [RSSSF — Turkey 2001/02](https://www.rsssf.org/tablest/tur02.html) — İkincil istatistik arşivi. Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur.
- **L2003:** [RSSSF — Turkey 2002/03](https://www.rsssf.org/tablest/tur03.html) — İkincil istatistik arşivi. Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur.
- **L2004:** [RSSSF — Turkey 2003/04](https://www.rsssf.org/tablest/tur04.html) — İkincil istatistik arşivi. Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur.
- **L2005:** [RSSSF — Turkey 2004/05](https://www.rsssf.org/tablest/tur05.html) — İkincil istatistik arşivi. Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur.
- **L2006:** [RSSSF — Turkey 2005/06](https://www.rsssf.org/tablest/tur06.html) — İkincil istatistik arşivi. Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur.
- **L2007:** [RSSSF — Turkey 2006/07](https://www.rsssf.org/tablest/tur07.html) — İkincil istatistik arşivi. Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur.
- **L2008:** [RSSSF — Turkey 2007/08](https://www.rsssf.org/tablest/tur08.html) — İkincil istatistik arşivi. Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur.
- **L2009:** [RSSSF — Turkey 2008/09](https://www.rsssf.org/tablest/tur09.html) — İkincil istatistik arşivi. Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur.
- **L2010:** [RSSSF — Turkey 2009/10](https://www.rsssf.org/tablest/tur2010.html) — İkincil istatistik arşivi. Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur.
- **L2011:** [RSSSF — Turkey 2010/11](https://www.rsssf.org/tablest/tur2011.html) — İkincil istatistik arşivi. Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur.
- **L2012:** [RSSSF — Turkey 2011/12](https://www.rsssf.org/tablest/tur2012.html) — İkincil istatistik arşivi. Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur.
- **L2013:** [RSSSF — Turkey 2012/13](https://www.rsssf.org/tablest/tur2013.html) — İkincil istatistik arşivi. Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur.
- **L2014:** [RSSSF — Turkey 2013/14](https://www.rsssf.org/tablest/tur2014.html) — İkincil istatistik arşivi. Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur.
- **L2015:** [RSSSF — Turkey 2014/15](https://www.rsssf.org/tablest/tur2015.html) — İkincil istatistik arşivi. Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur.
- **L2016:** [RSSSF — Turkey 2015/16](https://www.rsssf.org/tablest/tur2016.html) — İkincil istatistik arşivi. Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur.
- **L2017:** [RSSSF — Turkey 2016/17](https://www.rsssf.org/tablest/tur2017.html) — İkincil istatistik arşivi. Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur.
- **L2018:** [RSSSF — Turkey 2017/18](https://www.rsssf.org/tablest/tur2018.html) — İkincil istatistik arşivi. Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur.
- **L2019:** [RSSSF — Turkey 2018/19](https://www.rsssf.org/tablest/tur2019.html) — İkincil istatistik arşivi. Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur.
- **L2020:** [RSSSF — Turkey 2019/20](https://www.rsssf.org/tablest/tur2020.html) — İkincil istatistik arşivi. Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur.
- **L2021:** [RSSSF — Turkey 2020/21](https://www.rsssf.org/tablest/tur2021.html) — İkincil istatistik arşivi. Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur.
- **L2022:** [RSSSF — Turkey 2021/22](https://www.rsssf.org/tablest/tur2022.html) — İkincil istatistik arşivi. Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur.
- **L2023:** [RSSSF — Turkey 2022/23](https://www.rsssf.org/tablest/tur2023.html) — İkincil istatistik arşivi. Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur.
- **L2024:** [RSSSF — Turkey 2023/24](https://www.rsssf.org/tablest/tur2024.html) — İkincil istatistik arşivi. Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur.
- **TFF_LIG:** [TFF — Süper Lig tarihçesi, şampiyonlar ve gol kralları](https://www.tff.org/default.aspx?pageID=545) — Birincil: TFF. Süper Lig şampiyonları ve gol kralları; 2025–26 sezonu sonuna kadar. Ortak gol kralları birlikte kabul edilir.
- **KRALLAR:** [RSSSF — Turkey, List of Topscorers](https://www.rsssf.org/tablest/turktops.html) — İkincil istatistik arşivi. Yalnız Süper Lig; Millî Küme ve 1956–58 Federasyon Kupası dışarıda. Ortak krallar korunur.
- **GS_AVRUPA:** [Galatasaray — Avrupa Kupalarında Galatasaray](https://www.galatasaray.org/s/avrupa-kupalarinda-galatasaray/26) — Birincil: kulüp. Soru dönemi ve kupası ayrı filtrelenir. 2025–26 dahil, 2026–27 dışarıda. Kaynaktaki tarih/tur yazım hataları sonuç istatistiği olarak kullanılmaz. Şampiyon Kulüpler Kupası/Şampiyonlar Ligi, UEFA Kupası/Avrupa Ligi ve Süper Kupa ayrı tutulur.
- **UEFA_EURO:** [UEFA — Türkiye Avrupa Şampiyonası kayıtları](https://www.uefa.com/news/0253-0d8226a55a87-32099f64e213-1000--uefa-european-championship-records-turkey/) — Birincil: federasyon / organizatör / kulüp. EURO katılımları ve golcüler listesi 2024 finalleri sonuna kadar filtrelendi. Başka istatistikler bu sorular için kullanılmadı.
- **TFF_08_SQUAD:** [TFF — EURO 2008 nihai kadro](https://www.tff.org/default.aspx?ftxtID=4190&pageID=715) — Birincil: federasyon / organizatör / kulüp. 23 kişilik son kadro; daha önceki geniş aday liste kullanılmadı.
- **TFF_16_SQUAD:** [TFF — EURO 2016 nihai kadro](https://www.tff.org/default.aspx?ftxtID=25232&pageID=202) — Birincil: federasyon / organizatör / kulüp. 23 kişilik nihai turnuva listesi.
- **TFF_20_SQUAD:** [TFF — EURO 2020 nihai kadro](https://www.tff.org/Default.aspx?ftxtId=35271&pageId=200) — Birincil: federasyon / organizatör / kulüp. 2021 yılında oynanan EURO 2020 için 26 kişilik nihai liste.
- **TFF_24_SQUAD:** [TFF — EURO 2024 kadro](https://www.tff.org/default.aspx?pageID=1645) — Birincil: federasyon / organizatör / kulüp. 26 kişilik nihai liste; geniş aday liste ve sakatlıkla çıkarılan adaylar dahil değil.
- **TFF_CZE24:** [TFF — Çekya–Türkiye, 26 Haziran 2024](https://www.tff.org/Default.aspx?ftxtId=44693&pageId=200) — Birincil: federasyon / organizatör / kulüp. Hakan Çalhanoğlu ve Cenk Tosun golleri; turnuva son kadro tablosu da yer alır.
- **DFB_02:** [DFB — Türkiye, 2002 Dünya Kupası kadrosu ve maçları](https://datencenter.dfb.de/en/competitions/fifa-world-cup/seasons/2002-in-japan-south-korea/teams/tuerkiye?datacenter_name=data-center) — Birincil: federasyon / organizatör / kulüp. Kadro için yalnız 1–23 forma numaralı satırlar alındı. Numarasız ek sezon kayıtları ve teknik ekip dışlandı. Rakipler için turnuva maç programı kullanıldı.
- **EURO1996:** [11v11 — Türkiye EURO1996 nihai kadrosu](https://www.11v11.com/competitions/uefa-european-championship/1996/squads/turkey/) — İkincil: futbol kayıt arşivi. Forma numaralı 22 kişi. İsim yazımları Türkçe kanonik biçime getirildi; EURO 2000 Mustafa İzzet = Muzzy Izzet, Osman Ozkolylu = Osman Özköylü.
- **EURO2000:** [11v11 — Türkiye EURO2000 nihai kadrosu](https://www.11v11.com/competitions/uefa-european-championship/2000/squads/turkey/) — İkincil: futbol kayıt arşivi. Forma numaralı 22 kişi. İsim yazımları Türkçe kanonik biçime getirildi; EURO 2000 Mustafa İzzet = Muzzy Izzet, Osman Ozkolylu = Osman Özköylü.
- **GS2013:** [Galatasaray — 3 Eylül 2013 UEFA listesi](https://www.galatasaray.org/haber/futbol/sampiyonlar-ligi/uefa-sampiyonlar-ligi-kadrosu-belli-oldu/6765) — Birincil: kulüp. 3 Eylül 2013 tarihli 25 kişilik bildirim; kış transferi sonrası liste değil. Haberdeki Emmmanuel yazımı Emmanuel; Aurelion yazımı Aurélien olarak düzeltildi.
- **L2025:** [RSSSF — Turkey 2024/25](https://www.rsssf.org/tablest/tur2025.html) — İkincil istatistik arşivi. Yalnız Süper Lig nihai tablosu; alt lig ve kupa tabloları dışarıda. Katılım, sıra, gol, puan ve düşen takımlar kaynak tablosundan alındı.
- **L2026:** [RSSSF — Turkey 2025/26](https://www.rsssf.org/tablest/tur2026.html) — İkincil istatistik arşivi. Yalnız Süper Lig nihai tablosu; alt lig ve kupa tabloları dışarıda. Katılım, sıra, gol, puan ve düşen takımlar kaynak tablosundan alındı.
