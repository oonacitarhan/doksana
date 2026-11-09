begin;
-- K54: yeni kimliklerle 50 farklı soru. Eski soru/yayın/takvim değişmez.
-- Kaynak: research/soru_havuzu_50_yeni.json; boşluksuz JSON SHA-256: b36c391e1553e0b601c0faec71c6d04dae8c8cd56847f5809c639a3e1156ae65
do $varied$
declare
 document jsonb := $pool${
  "surum": 1,
  "tarih": "2026-11-09",
  "dil": "tr-TR",
  "durum": "K54: daha doğal Türkçe ve farklı futbol hikâyeleriyle hazırlanmış yeni 50 soruluk paket. Eski K50 dosyaları tarihsel kayıt olarak korunur.",
  "nadirlik_durumu": "Her cevaba 20/40/60/80/100 editoryal puan atandı. Oyuncu ölçümü, seçim olasılığı veya Google Trends sonucu değildir.",
  "hedef_kitle": "Türk erkek futbolunu genel olarak takip eden oyuncular",
  "kesim": "Genel sınır 2025-26 sezonu sonu. D54-13 ve D54-14, oyuncu metninde belirtildiği üzere 25 Haziran 2026 tarihli A millî kayıtla sınırlı; D54-16 ve D54-46, 2026 Dünya Kupası’nı kapsamıyor.",
  "puanlama_yontemi": {
    "1": {
      "puan": 20,
      "anlam": "İlk akla gelmesi beklenen"
    },
    "2": {
      "puan": 40,
      "anlam": "Yaygın hatırlanabilir"
    },
    "3": {
      "puan": 60,
      "anlam": "Orta güçlükte"
    },
    "4": {
      "puan": 80,
      "anlam": "Zor hatırlanabilir"
    },
    "5": {
      "puan": 100,
      "anlam": "En zor hatırlanması beklenen"
    },
    "sinir": "Özneldir. Frekans yüzdesi uydurulmadı. Editör değişikliği yalnız gelecek yayın sürümlerine uygulanır."
  },
  "yazim_becerisi": {
    "url": "https://github.com/yucezerey/turkish-anti-ai-skill/blob/513e4277eb4e6de0256b2c0a6e182c1f1181470a/SKILL.md",
    "uygulama": "Kısa oyun soruları; doğal hitap, somut futbol bağlamı, dolgusuz cümleler. Yapay samimiyet, süslü sıfatlar ve sırf ritim için eklenen sözler çıkarıldı."
  },
  "yayin_notlari": [
    "Aynı benzer_havuz_grubu içindeki soruları aynı günlük beşliye koyma.",
    "Aynı gün aynı kulübün kadrosu ve Avrupa rakipleri birlikte seçilmesin; cevap kümeleri birbirine ipucu verebilir.",
    "Nadirlikler editoryal tahmindir; oyuncu frekansı ölçülmedi.",
    "Kapsam notu oyun sırasında görünmediği için özel sezon, A takım, kadro ve maç şartı oyuncu metniyle çelişmemeli.",
    "Yeni D54 kimlikleri eski yayımları, takvimi, editör puanlarını ve sonuçları değiştirmez. Günlük yayın seçimi kullanıcıda kalır."
  ],
  "kaynaklar": {
    "LIG_TARIHI": {
      "ad": "RSSSF — Turkey, Final Tables (1959–1996/97)",
      "url": "https://www.rsssf.org/tablest/turkhist.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Erdinç Sivritepe ve Baki Demirkıran. Yalnız ulusal üst lig; 1959 öncesi kayıtlar dışarıda. 1959 ve 1962/63 grupları sezon katılımında tekilleştirilir."
    },
    "L1998": {
      "ad": "RSSSF — Turkey 1997/98",
      "url": "https://www.rsssf.org/tablest/tur98.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur."
    },
    "L1999": {
      "ad": "RSSSF — Turkey 1998/99",
      "url": "https://www.rsssf.org/tablest/tur99.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur."
    },
    "L2000": {
      "ad": "RSSSF — Turkey 1999/00",
      "url": "https://www.rsssf.org/tablest/tur00.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur."
    },
    "L2001": {
      "ad": "RSSSF — Turkey 2000/01",
      "url": "https://www.rsssf.org/tablest/tur01.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur."
    },
    "L2002": {
      "ad": "RSSSF — Turkey 2001/02",
      "url": "https://www.rsssf.org/tablest/tur02.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur."
    },
    "L2003": {
      "ad": "RSSSF — Turkey 2002/03",
      "url": "https://www.rsssf.org/tablest/tur03.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur."
    },
    "L2004": {
      "ad": "RSSSF — Turkey 2003/04",
      "url": "https://www.rsssf.org/tablest/tur04.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur."
    },
    "L2005": {
      "ad": "RSSSF — Turkey 2004/05",
      "url": "https://www.rsssf.org/tablest/tur05.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur."
    },
    "L2006": {
      "ad": "RSSSF — Turkey 2005/06",
      "url": "https://www.rsssf.org/tablest/tur06.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur."
    },
    "L2007": {
      "ad": "RSSSF — Turkey 2006/07",
      "url": "https://www.rsssf.org/tablest/tur07.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur."
    },
    "L2008": {
      "ad": "RSSSF — Turkey 2007/08",
      "url": "https://www.rsssf.org/tablest/tur08.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur."
    },
    "L2009": {
      "ad": "RSSSF — Turkey 2008/09",
      "url": "https://www.rsssf.org/tablest/tur09.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur."
    },
    "L2010": {
      "ad": "RSSSF — Turkey 2009/10",
      "url": "https://www.rsssf.org/tablest/tur2010.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur."
    },
    "L2011": {
      "ad": "RSSSF — Turkey 2010/11",
      "url": "https://www.rsssf.org/tablest/tur2011.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur."
    },
    "L2012": {
      "ad": "RSSSF — Turkey 2011/12",
      "url": "https://www.rsssf.org/tablest/tur2012.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur."
    },
    "L2013": {
      "ad": "RSSSF — Turkey 2012/13",
      "url": "https://www.rsssf.org/tablest/tur2013.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur."
    },
    "L2014": {
      "ad": "RSSSF — Turkey 2013/14",
      "url": "https://www.rsssf.org/tablest/tur2014.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur."
    },
    "L2015": {
      "ad": "RSSSF — Turkey 2014/15",
      "url": "https://www.rsssf.org/tablest/tur2015.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur."
    },
    "L2016": {
      "ad": "RSSSF — Turkey 2015/16",
      "url": "https://www.rsssf.org/tablest/tur2016.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur."
    },
    "L2017": {
      "ad": "RSSSF — Turkey 2016/17",
      "url": "https://www.rsssf.org/tablest/tur2017.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur."
    },
    "L2018": {
      "ad": "RSSSF — Turkey 2017/18",
      "url": "https://www.rsssf.org/tablest/tur2018.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur."
    },
    "L2019": {
      "ad": "RSSSF — Turkey 2018/19",
      "url": "https://www.rsssf.org/tablest/tur2019.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur."
    },
    "L2020": {
      "ad": "RSSSF — Turkey 2019/20",
      "url": "https://www.rsssf.org/tablest/tur2020.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur."
    },
    "L2021": {
      "ad": "RSSSF — Turkey 2020/21",
      "url": "https://www.rsssf.org/tablest/tur2021.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur."
    },
    "L2022": {
      "ad": "RSSSF — Turkey 2021/22",
      "url": "https://www.rsssf.org/tablest/tur2022.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur."
    },
    "L2023": {
      "ad": "RSSSF — Turkey 2022/23",
      "url": "https://www.rsssf.org/tablest/tur2023.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur."
    },
    "L2024": {
      "ad": "RSSSF — Turkey 2023/24",
      "url": "https://www.rsssf.org/tablest/tur2024.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Yalnız ilk ulusal üst lig tablosu. Hükmen sonuçlar ve ihraç/çekilme kayıtları kaynakta gösterildiği gibi korunur."
    },
    "L2025": {
      "ad": "RSSSF — Turkey 2024/25",
      "url": "https://www.rsssf.org/tablest/tur2025.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-07",
      "inceleme_notu": "Yalnız Süper Lig nihai tablosu; alt lig ve kupa tabloları dışarıda. Katılım, sıra, gol, puan ve düşen takımlar kaynak tablosundan alındı."
    },
    "L2026": {
      "ad": "RSSSF — Turkey 2025/26",
      "url": "https://www.rsssf.org/tablest/tur2026.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-07",
      "inceleme_notu": "Yalnız Süper Lig nihai tablosu; alt lig ve kupa tabloları dışarıda. Katılım, sıra, gol, puan ve düşen takımlar kaynak tablosundan alındı."
    },
    "TFF_LIG": {
      "ad": "TFF — Süper Lig tarihçesi, şampiyonlar ve gol kralları",
      "url": "https://www.tff.org/default.aspx?pageID=545",
      "tur": "Birincil: TFF",
      "kontrol_tarihi": "2026-11-07",
      "inceleme_notu": "Süper Lig şampiyonları ve gol kralları; 2025–26 sezonu sonuna kadar. Ortak gol kralları birlikte kabul edilir."
    },
    "KRALLAR": {
      "ad": "RSSSF — Turkey, List of Topscorers",
      "url": "https://www.rsssf.org/tablest/turktops.html",
      "tur": "İkincil istatistik arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Yalnız Süper Lig; Millî Küme ve 1956–58 Federasyon Kupası dışarıda. Ortak krallar korunur."
    },
    "UEFA_EURO": {
      "ad": "UEFA — Türkiye Avrupa Şampiyonası kayıtları",
      "url": "https://www.uefa.com/news/0253-0d8226a55a87-32099f64e213-1000--uefa-european-championship-records-turkey/",
      "tur": "Birincil: federasyon / organizatör / kulüp",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "EURO katılımları ve golcüler listesi 2024 finalleri sonuna kadar filtrelendi. Başka istatistikler bu sorular için kullanılmadı."
    },
    "DFB_02": {
      "ad": "DFB — Türkiye, 2002 Dünya Kupası kadrosu ve maçları",
      "url": "https://datencenter.dfb.de/en/competitions/fifa-world-cup/seasons/2002-in-japan-south-korea/teams/tuerkiye?datacenter_name=data-center",
      "tur": "Birincil: federasyon / organizatör / kulüp",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Kadro için yalnız 1–23 forma numaralı satırlar alındı. Numarasız ek sezon kayıtları ve teknik ekip dışlandı. Rakipler için turnuva maç programı kullanıldı."
    },
    "TFF_08_SQUAD": {
      "ad": "TFF — EURO 2008 nihai kadro",
      "url": "https://www.tff.org/default.aspx?ftxtID=4190&pageID=715",
      "tur": "Birincil: federasyon / organizatör / kulüp",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "23 kişilik son kadro; daha önceki geniş aday liste kullanılmadı."
    },
    "TFF_24_SQUAD": {
      "ad": "TFF — EURO 2024 kadro",
      "url": "https://www.tff.org/default.aspx?pageID=1645",
      "tur": "Birincil: federasyon / organizatör / kulüp",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "26 kişilik nihai liste; geniş aday liste ve sakatlıkla çıkarılan adaylar dahil değil."
    },
    "TFF_CZE24": {
      "ad": "TFF — Çekya–Türkiye, 26 Haziran 2024",
      "url": "https://www.tff.org/Default.aspx?ftxtId=44693&pageId=200",
      "tur": "Birincil: federasyon / organizatör / kulüp",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Hakan Çalhanoğlu ve Cenk Tosun golleri; turnuva son kadro tablosu da yer alır."
    },
    "cup": {
      "ad": "RSSSF: Türkiye Kupası finalleri",
      "url": "https://www.rsssf.org/tablest/turkcuphist.html",
      "tur": "İstatistik arşivi: RSSSF",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "1962-63 ile 2025-26 finalleri; aynı kulübün eski adları birleştirildi."
    },
    "super": {
      "ad": "RSSSF: Cumhurbaşkanlığı Kupası ve Süper Kupa finalleri",
      "url": "https://www.rsssf.org/tablest/turksupcuphist.html",
      "tur": "İstatistik arşivi: RSSSF",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "1966-2025; 1981 Devlet Başkanlığı Kupası dahildir. Atatürk Kupası dışarıda. Yalnız oynanan maçlarda yer alan takımlar; 2026 dörtlü formatı bu tarihli soruda yok."
    },
    "goals": {
      "ad": "Süper Lig: 100’ler kulübü",
      "url": "https://tr.wikipedia.org/wiki/100%27ler_kul%C3%BCb%C3%BC",
      "tur": "İkincil: kaynak bağlantıları bulunan futbol arşivi",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "Tablodaki en az 100 lig golü olan oyuncular. Kupa ve Avrupa golleri sayılmaz; 2025-26 sonu. Güncel toplamlar iddia edilmez."
    },
    "caps": {
      "ad": "RSSSF: Türkiye millî takım rekorları",
      "url": "https://www.rsssf.org/miscellaneous/tur-recintlp.html",
      "tur": "İstatistik arşivi: RSSSF",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "Son dahil edilen maç 25 Haziran 2026. En az 50 maç veya en az 10 gol eşikleri kullanılır. O tarihten sonraki maçlar dahil edilmez; genel sorulardan farklı tarih oyuncu metninde açıktır."
    },
    "scorerclubs": {
      "ad": "TFF: Süper Lig gol kralları",
      "url": "https://www.tff.org/default.aspx?pageID=545",
      "tur": "İkincil: kaynak bağlantıları bulunan futbol arşivi",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "Tablo başlığı, sezon veya millî temsil filtresi soru kapsamında belirtilir."
    },
    "euro": {
      "ad": "Türkiye: Avrupa Şampiyonası maçları",
      "url": "https://en.wikipedia.org/wiki/Turkey_at_the_UEFA_European_Championship",
      "tur": "İkincil: kaynak bağlantıları bulunan futbol arşivi",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "1996-2024 finallerinin rakip tablosu; elemeler hariç. Dünya Kupası rakipleri ayrıca önceki DFB 2002 kaydından eklenir; 1954’teki Batı Almanya ayrı tarihsel temsil olarak alınır."
    },
    "ints": {
      "ad": "RSSSF: Türkiye A millî maç arşivi",
      "url": "https://www.rsssf.org/tablest/turk-intres.html",
      "tur": "İstatistik arşivi: RSSSF",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "Yalnız numaralı A millî maçlar; B takımı ve sayılmayan maçlar dışarıda. World Cup Qualifying etiketli, 1 Haziran 2026’dan önceki fiilen oynanmış karşılaşmalar; hükmen veya kura ile tur geçmek maç sayılmaz."
    },
    "europe": {
      "ad": "Türk kulüplerinin Avrupa kupaları geçmişi",
      "url": "https://en.wikipedia.org/wiki/Turkish_football_clubs_in_European_competitions",
      "tur": "İkincil: kaynak bağlantıları bulunan futbol arşivi",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "Erkek kulüplerinin UEFA turnuvaları; Intertoto dahil, Balkan Kupası hariç. Genel toplam tablosundaki 2026-27 ilk katılımları dışarıda."
    },
    "GS_AVRUPA": {
      "ad": "Galatasaray — Avrupa Kupalarında Galatasaray",
      "url": "https://www.galatasaray.org/s/avrupa-kupalarinda-galatasaray/26",
      "tur": "Birincil: kulüp",
      "kontrol_tarihi": "2026-11-07",
      "inceleme_notu": "Soru dönemi ve kupası ayrı filtrelenir. 2025–26 dahil, 2026–27 dışarıda. Kaynaktaki tarih/tur yazım hataları sonuç istatistiği olarak kullanılmaz. Şampiyon Kulüpler Kupası/Şampiyonlar Ligi, UEFA Kupası/Avrupa Ligi ve Süper Kupa ayrı tutulur."
    },
    "fb": {
      "ad": "Fenerbahçe: Avrupa maçları",
      "url": "https://en.wikipedia.org/wiki/Fenerbah%C3%A7e_S.K._in_European_football",
      "tur": "İkincil: kaynak bağlantıları bulunan futbol arşivi",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "Oynanan maçlar tekilleştirilir; 2026-27 hariç. Eleme maçları dahil. Hükmen tur geçilen fakat oynanmayan eşleşmeler kabul edilmez."
    },
    "bjk": {
      "ad": "Beşiktaş: Avrupa maçları",
      "url": "https://en.wikipedia.org/wiki/Be%C5%9Fikta%C5%9F_J.K._in_European_football",
      "tur": "İkincil: kaynak bağlantıları bulunan futbol arşivi",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "Oynanan maçlar tekilleştirilir; 2026-27 hariç. Eleme maçları dahil. Hükmen tur geçilen fakat oynanmayan eşleşmeler kabul edilmez."
    },
    "ts": {
      "ad": "Trabzonspor: Avrupa maçları",
      "url": "https://en.wikipedia.org/wiki/Trabzonspor_in_European_football",
      "tur": "İkincil: kaynak bağlantıları bulunan futbol arşivi",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "Oynanan maçlar tekilleştirilir; 2026-27 hariç. Eleme maçları dahil. Hükmen tur geçilen fakat oynanmayan eşleşmeler kabul edilmez."
    },
    "ibb": {
      "ad": "Başakşehir: Avrupa maçları",
      "url": "https://en.wikipedia.org/wiki/%C4%B0stanbul_Ba%C5%9Fak%C5%9Fehir_F.K.",
      "tur": "İkincil: kaynak bağlantıları bulunan futbol arşivi",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "Oynanan maçlar tekilleştirilir; 2026-27 hariç. Eleme maçları dahil. Hükmen tur geçilen fakat oynanmayan eşleşmeler kabul edilmez."
    },
    "sivas": {
      "ad": "Sivasspor: Avrupa kupası maçları",
      "url": "https://en.wikipedia.org/wiki/Sivasspor",
      "tur": "İkincil: kaynak bağlantıları bulunan futbol arşivi",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "2008-2022/23 UEFA maçları; Intertoto ve elemeler dahil. Son Avrupa katılımı 2022-23."
    },
    "pl": {
      "ad": "Premier League: Türk futbolcular",
      "url": "https://en.wikipedia.org/wiki/List_of_foreign_Premier_League_players",
      "tur": "İkincil: kaynak bağlantıları bulunan futbol arşivi",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "Türkiye başlığı altındaki futbol milliyeti açıkça listelenen oyuncular; köken veya addan vatandaşlık çıkarılmaz. En az bir üst lig maçı gerekir; yalnız transfer ve altyapı dahil değil. 2026-27 ilk çıkışları çıkarıldı."
    },
    "ita": {
      "ad": "Serie A: Türk futbolcular",
      "url": "https://en.wikipedia.org/wiki/List_of_foreign_Serie_A_players",
      "tur": "İkincil: kaynak bağlantıları bulunan futbol arşivi",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "Türkiye başlığı altındaki futbol milliyeti açıkça listelenen oyuncular; köken veya addan vatandaşlık çıkarılmaz. En az bir üst lig maçı gerekir; yalnız transfer ve altyapı dahil değil. 2026-27 ilk çıkışları çıkarıldı."
    },
    "spa": {
      "ad": "La Liga: Türk futbolcular",
      "url": "https://en.wikipedia.org/wiki/List_of_foreign_La_Liga_players",
      "tur": "İkincil: kaynak bağlantıları bulunan futbol arşivi",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "Türkiye başlığı altındaki futbol milliyeti açıkça listelenen oyuncular; köken veya addan vatandaşlık çıkarılmaz. En az bir üst lig maçı gerekir; yalnız transfer ve altyapı dahil değil. 2026-27 ilk çıkışları çıkarıldı."
    },
    "fra": {
      "ad": "Ligue 1: Türk futbolcular",
      "url": "https://en.wikipedia.org/wiki/List_of_foreign_Ligue_1_players:_T",
      "tur": "İkincil: kaynak bağlantıları bulunan futbol arşivi",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "Türkiye başlığı altındaki futbol milliyeti açıkça listelenen oyuncular; köken veya addan vatandaşlık çıkarılmaz. En az bir üst lig maçı gerekir; yalnız transfer ve altyapı dahil değil. 2026-27 ilk çıkışları çıkarıldı."
    },
    "ger": {
      "ad": "Bundesliga: Türk futbolcular ve kulüpleri",
      "url": "https://en.wikipedia.org/wiki/List_of_foreign_Bundesliga_players",
      "tur": "İkincil: kaynak bağlantıları bulunan futbol arşivi",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "Türkiye başlığı altındaki lig maçı oynayan futbolcuların kulüpleri. 2026-27 yeni katılımları hariç. Milliyet kaynakta açıkça kayıtlıdır."
    },
    "crossgf": {
      "ad": "Galatasaray ile Fenerbahçe: ortak futbolcular",
      "url": "https://en.wikipedia.org/wiki/The_Intercontinental_Derby_(football)",
      "tur": "İkincil: kaynak bağlantıları bulunan futbol arşivi",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "İki kulübün A takım kadrosunda da 1992 veya sonrasında bulunma şartı. Hazırlık/rezerv takım ve yalnız altyapı geçmişi yeterli değil. İki kulüp arasında doğrudan transfer şartı yok; araya başka kulüp girebilir."
    },
    "crossfb": {
      "ad": "Fenerbahçe ile Beşiktaş: ortak futbolcular",
      "url": "https://en.wikipedia.org/wiki/Be%C5%9Fikta%C5%9F%E2%80%93Fenerbah%C3%A7e_rivalry_(football)",
      "tur": "İkincil: kaynak bağlantıları bulunan futbol arşivi",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "İki kulübün A takım kadrosunda da 1992 veya sonrasında bulunma şartı. Hazırlık/rezerv takım ve yalnız altyapı geçmişi yeterli değil. İki kulüp arasında doğrudan transfer şartı yok; araya başka kulüp girebilir."
    },
    "crossgb": {
      "ad": "Galatasaray ile Beşiktaş: ortak futbolcular",
      "url": "https://en.wikipedia.org/wiki/Be%C5%9Fikta%C5%9F%E2%80%93Galatasaray_rivalry",
      "tur": "İkincil: kaynak bağlantıları bulunan futbol arşivi",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "İki kulübün A takım kadrosunda da 1992 veya sonrasında bulunma şartı. Hazırlık/rezerv takım ve yalnız altyapı geçmişi yeterli değil. İki kulüp arasında doğrudan transfer şartı yok; araya başka kulüp girebilir."
    },
    "gs00": {
      "ad": "1999-2000’de UEFA Kupası’nı kazanan Galatasaray’dan bir futbolcu söyle.",
      "url": "https://en.wikipedia.org/wiki/1999%E2%80%932000_Galatasaray_S.K._season",
      "tur": "İkincil: kaynak bağlantıları bulunan futbol arşivi",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "1999-2000 sezonu resmî maçlarında en az bir kez oynayan oyuncular. Yalnız finalin ilk 11’i sorulmuyor."
    },
    "fb08": {
      "ad": "Fenerbahçe’nin Şampiyonlar Ligi’nde çeyrek final oynadığı 2007-08 kadrosundan bir isim yaz.",
      "url": "https://en.wikipedia.org/wiki/2007%E2%80%9308_Fenerbah%C3%A7e_S.K._season",
      "tur": "İkincil: kaynak bağlantıları bulunan futbol arşivi",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "2007-08 sezonu A takım kadrosu; sezon içi katılanlar dahil. Şampiyonlar Ligi listesiyle veya ilk 11’le sınırlı değil."
    },
    "bjk17": {
      "ad": "2016-17’de lig şampiyonu olan Beşiktaş kadrosundan kimi hatırlıyorsun?",
      "url": "https://en.wikipedia.org/wiki/2016%E2%80%9317_Be%C5%9Fikta%C5%9F_J.K._season",
      "tur": "İkincil: kaynak bağlantıları bulunan futbol arşivi",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "Sezon boyunca resmî maçta süre alan Beşiktaş oyuncuları; sezon içinde ayrılanlar dahil."
    },
    "ts12": {
      "ad": "2011-12’de Şampiyonlar Ligi’ne giden Trabzonspor kadrosundan bir futbolcu yaz.",
      "url": "https://en.wikipedia.org/wiki/2011%E2%80%9312_Trabzonspor_season",
      "tur": "İkincil: kaynak bağlantıları bulunan futbol arşivi",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "2011-12 sezonu A takım kadrosu; sezon içi transferler dahil. Yalnız Şampiyonlar Ligi listesi değil."
    },
    "bursa10": {
      "ad": "Bursaspor’un 2009-10 şampiyonluk kadrosundan bir isim söyle.",
      "url": "https://en.wikipedia.org/wiki/2009%E2%80%9310_Bursaspor_season",
      "tur": "İkincil: kaynak bağlantıları bulunan futbol arşivi",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "2009-10 sezonu A takım kadrosu; sezon içinde ayrılanlar ve katılanlar dahil. Yalnız şampiyonluk maçındaki ilk 11 değil."
    },
    "ibb20": {
      "ad": "Başakşehir 2019-20’de şampiyon oldu. O kadrodan bir futbolcu yaz.",
      "url": "https://en.wikipedia.org/wiki/2019%E2%80%9320_%C4%B0stanbul_Ba%C5%9Fak%C5%9Fehir_F.K._season",
      "tur": "İkincil: kaynak bağlantıları bulunan futbol arşivi",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "2019-20 sezonu A takım kadrosu; sezon içinde katılanlar ve ayrılanlar dahil. Süre alma şartı yok."
    },
    "sivas22": {
      "ad": "Sivasspor’a 2021-22’de ilk Türkiye Kupası’nı getiren kadrodan bir isim söyle.",
      "url": "https://en.wikipedia.org/wiki/2021%E2%80%9322_Sivasspor_season",
      "tur": "İkincil: kaynak bağlantıları bulunan futbol arşivi",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "2021-22 sezonu resmî maçlarında süre alan A takım oyuncuları; yalnız final kadrosu değil."
    },
    "GS2013": {
      "ad": "Galatasaray — 3 Eylül 2013 UEFA listesi",
      "url": "https://www.galatasaray.org/haber/futbol/sampiyonlar-ligi/uefa-sampiyonlar-ligi-kadrosu-belli-oldu/6765",
      "tur": "Birincil: kulüp",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "3 Eylül 2013 tarihli 25 kişilik bildirim; kış transferi sonrası liste değil. Haberdeki Emmmanuel yazımı Emmanuel; Aurelion yazımı Aurélien olarak düzeltildi."
    },
    "EURO2000": {
      "ad": "11v11 — Türkiye EURO2000 nihai kadrosu",
      "url": "https://www.11v11.com/competitions/uefa-european-championship/2000/squads/turkey/",
      "tur": "İkincil: futbol kayıt arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Forma numaralı 22 kişi. İsim yazımları Türkçe kanonik biçime getirildi; EURO 2000 Mustafa İzzet = Muzzy Izzet, Osman Ozkolylu = Osman Özköylü."
    },
    "EURO1996": {
      "ad": "11v11 — Türkiye EURO1996 nihai kadrosu",
      "url": "https://www.11v11.com/competitions/uefa-european-championship/1996/squads/turkey/",
      "tur": "İkincil: futbol kayıt arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Forma numaralı 22 kişi. İsim yazımları Türkçe kanonik biçime getirildi; EURO 2000 Mustafa İzzet = Muzzy Izzet, Osman Ozkolylu = Osman Özköylü."
    },
    "konya17": {
      "ad": "Konyaspor’un 2016-17 Türkiye Kupası kadrosundan bir futbolcu hatırlıyor musun?",
      "url": "https://tr.wikipedia.org/wiki/Konyaspor_2016-17_sezonu",
      "tur": "İkincil: kaynak bağlantıları bulunan futbol arşivi",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "Sezonun A takım kadrosu; yalnız kupa finali kadrosu değil. Süre alma şartı yok."
    },
    "akhisar18": {
      "ad": "2017-18’de Türkiye Kupası’nı kazanan Akhisarspor’dan bir futbolcu yaz.",
      "url": "https://en.wikipedia.org/wiki/2017%E2%80%9318_Akhisar_Belediyespor_season",
      "tur": "İkincil: kaynak bağlantıları bulunan futbol arşivi",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "Sezonun A takım kadrosu; yalnız kupa finali kadrosu değil. Süre alma şartı yok."
    },
    "confed": {
      "ad": "2003 Konfederasyonlar Kupası: Türkiye nihai kadrosu",
      "url": "https://en.wikipedia.org/wiki/2003_FIFA_Confederations_Cup_squads",
      "tur": "İkincil: kaynak bağlantıları bulunan futbol arşivi",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "Türkiye’nin 23 kişilik turnuva kadrosu; diğer ülkeler, teknik ekip ve geniş aday listesi dahil değil."
    },
    "appear": {
      "ad": "Süper Lig: en az 400 lig maçı oynayanlar",
      "url": "https://de.wikipedia.org/wiki/Liste_der_Fu%C3%9Fballspieler_mit_den_meisten_S%C3%BCper-Lig-Eins%C3%A4tzen",
      "tur": "İkincil: kaynak bağlantıları bulunan futbol arşivi",
      "kontrol_tarihi": "2026-11-09",
      "inceleme_notu": "Üst tablodaki 400 maç eşiği kullanılır. Kaynağın 2026-27 toplamları oyuncuya gösterilmez; dahil edilenlerin tamamı 2025-26 sonuna kadar eşiğe ulaşmış olmalıdır."
    }
  },
  "sorular": [
    {
      "id": "D54-01",
      "konu": "Lig / ilk sezon",
      "soru": "Takvim 1959. İlk lig sezonundan bir takım hatırlıyor musun?",
      "sinirlar": "1959 baharındaki Kırmızı ve Beyaz Grup; toplam 16 kulüp. 1959–60 sezonu ayrı tutulur. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 16,
      "cevaplar": [
        {
          "ad": "Beşiktaş",
          "ascii_yazim": "Besiktas",
          "ek_yazimlar": [
            "BJK"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Türk futbolunun en görünür dört kulübünden; bu koşulda ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1959",
            "kaynak_adi": "Beşiktaş Istanbul",
            "sira": 2,
            "mac": 14,
            "gol": 22,
            "puan": 18
          },
          "yon": "sol"
        },
        {
          "ad": "Fenerbahçe",
          "ascii_yazim": "Fenerbahce",
          "ek_yazimlar": [
            "FB"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Türk futbolunun en görünür dört kulübünden; bu koşulda ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1959",
            "kaynak_adi": "Fenerbahçe Istanbul",
            "sira": 1,
            "mac": 14,
            "gol": 29,
            "puan": 26
          },
          "yon": "sağ"
        },
        {
          "ad": "Galatasaray",
          "ascii_yazim": "Galatasaray",
          "ek_yazimlar": [
            "GS"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Türk futbolunun en görünür dört kulübünden; bu koşulda ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1959",
            "kaynak_adi": "Galatasaray Istanbul",
            "sira": 1,
            "mac": 14,
            "gol": 18,
            "puan": 20
          },
          "yon": "sağ"
        },
        {
          "ad": "Altay",
          "ascii_yazim": "Altay",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli lig takipçisinin tanıyacağı; ilk büyük kulüplerden sonra gelmesi beklenen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1959",
            "kaynak_adi": "Altay İzmir",
            "sira": 3,
            "mac": 14,
            "gol": 18,
            "puan": 15
          },
          "yon": "sağ"
        },
        {
          "ad": "Fatih Karagümrük",
          "ascii_yazim": "Fatih Karagumruk",
          "ek_yazimlar": [
            "Karagümrük"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli lig takipçisinin tanıyacağı; ilk büyük kulüplerden sonra gelmesi beklenen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1959",
            "kaynak_adi": "Karagümrük Istanbul",
            "sira": 5,
            "mac": 14,
            "gol": 17,
            "puan": 12
          },
          "yon": "sağ"
        },
        {
          "ad": "Gençlerbirliği",
          "ascii_yazim": "Genclerbirligi",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli lig takipçisinin tanıyacağı; ilk büyük kulüplerden sonra gelmesi beklenen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1959",
            "kaynak_adi": "Ankara Gençlerbirliği",
            "sira": 7,
            "mac": 14,
            "gol": 10,
            "puan": 10
          },
          "yon": "sağ"
        },
        {
          "ad": "Göztepe",
          "ascii_yazim": "Goztepe",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli lig takipçisinin tanıyacağı; ilk büyük kulüplerden sonra gelmesi beklenen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1959",
            "kaynak_adi": "Göztepe İzmir",
            "sira": 4,
            "mac": 14,
            "gol": 23,
            "puan": 15
          },
          "yon": "sol"
        },
        {
          "ad": "MKE Ankaragücü",
          "ascii_yazim": "MKE Ankaragucu",
          "ek_yazimlar": [
            "Ankaragücü"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli lig takipçisinin tanıyacağı; ilk büyük kulüplerden sonra gelmesi beklenen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1959",
            "kaynak_adi": "Ankaragücü",
            "sira": 5,
            "mac": 14,
            "gol": 16,
            "puan": 13
          },
          "yon": "sağ"
        },
        {
          "ad": "Karşıyaka",
          "ascii_yazim": "Karsiyaka",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Geçmiş lig dönemi ya da daha sınırlı ulusal görünürlük nedeniyle daha az hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1959",
            "kaynak_adi": "Karşıyaka İzmir",
            "sira": 6,
            "mac": 14,
            "gol": 13,
            "puan": 10
          },
          "yon": "sol"
        },
        {
          "ad": "İstanbulspor",
          "ascii_yazim": "Istanbulspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Geçmiş lig dönemi ya da daha sınırlı ulusal görünürlük nedeniyle daha az hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1959",
            "kaynak_adi": "Istanbulspor",
            "sira": 8,
            "mac": 14,
            "gol": 6,
            "puan": 6
          },
          "yon": "sol"
        },
        {
          "ad": "Adalet",
          "ascii_yazim": "Adalet",
          "ek_yazimlar": [
            "Adaletspor"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kısa/eski lig geçmişi veya bu koşuldaki daha az bilinen başarısı nedeniyle en zor hatırlanan gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1959",
            "kaynak_adi": "Adalet Istanbul",
            "sira": 8,
            "mac": 14,
            "gol": 12,
            "puan": 9
          },
          "yon": "sağ"
        },
        {
          "ad": "Ankara Demirspor",
          "ascii_yazim": "Ankara Demirspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kısa/eski lig geçmişi veya bu koşuldaki daha az bilinen başarısı nedeniyle en zor hatırlanan gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1959",
            "kaynak_adi": "Ankara Demirspor",
            "sira": 3,
            "mac": 14,
            "gol": 12,
            "puan": 16
          },
          "yon": "sağ"
        },
        {
          "ad": "Beykoz",
          "ascii_yazim": "Beykoz",
          "ek_yazimlar": [
            "Beykozspor"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kısa/eski lig geçmişi veya bu koşuldaki daha az bilinen başarısı nedeniyle en zor hatırlanan gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1959",
            "kaynak_adi": "Beykoz Istanbul",
            "sira": 7,
            "mac": 14,
            "gol": 17,
            "puan": 10
          },
          "yon": "sağ"
        },
        {
          "ad": "Hacettepe",
          "ascii_yazim": "Hacettepe",
          "ek_yazimlar": [
            "Hacettepe SK",
            "Hacettepe Gençlik Kulübü"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kısa/eski lig geçmişi veya bu koşuldaki daha az bilinen başarısı nedeniyle en zor hatırlanan gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1959",
            "kaynak_adi": "Hacettepe Ankara",
            "sira": 6,
            "mac": 14,
            "gol": 15,
            "puan": 11
          },
          "yon": "sağ"
        },
        {
          "ad": "Vefa",
          "ascii_yazim": "Vefa",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kısa/eski lig geçmişi veya bu koşuldaki daha az bilinen başarısı nedeniyle en zor hatırlanan gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1959",
            "kaynak_adi": "Vefa Istanbul",
            "sira": 2,
            "mac": 14,
            "gol": 21,
            "puan": 20
          },
          "yon": "sağ"
        },
        {
          "ad": "İzmirspor",
          "ascii_yazim": "Izmirspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kısa/eski lig geçmişi veya bu koşuldaki daha az bilinen başarısı nedeniyle en zor hatırlanan gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1959",
            "kaynak_adi": "İzmirspor",
            "sira": 4,
            "mac": 14,
            "gol": 11,
            "puan": 13
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "LIG_TARIHI"
      ],
      "benzer_havuz_grubu": "lig-nostalji",
      "editor_notu": "Cevap kümesi önceki K50 kaydından taşındı; bu çalışmada tarihsel kaynak baştan taranmadı. Yeni soru kimliği eski yayını değiştirmez.",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-02",
      "konu": "Lig / Anadolu",
      "soru": "Süper Lig’i ilk üçte bitirmiş bir takım söyle.",
      "sinirlar": "Sezon sonu sırası esas. 1959 iki gruplu ilk sezon dahil değil. 1962–63 şampiyonluk grubu nihai sıralaması esas; ilk grup sıralaması değil. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 18,
      "cevaplar": [
        {
          "ad": "Beşiktaş",
          "ascii_yazim": "Besiktas",
          "ek_yazimlar": [
            "BJK"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Türk futbolunun en görünür dört kulübünden; bu koşulda ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon_bitis": 1960,
            "sira": 1,
            "kaynak_adi": "Beşiktaş Istanbul"
          },
          "yon": "sağ"
        },
        {
          "ad": "Fenerbahçe",
          "ascii_yazim": "Fenerbahce",
          "ek_yazimlar": [
            "FB"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Türk futbolunun en görünür dört kulübünden; bu koşulda ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon_bitis": 1960,
            "sira": 2,
            "kaynak_adi": "Fenerbahçe Istanbul (L)"
          },
          "yon": "sağ"
        },
        {
          "ad": "Galatasaray",
          "ascii_yazim": "Galatasaray",
          "ek_yazimlar": [
            "GS"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Türk futbolunun en görünür dört kulübünden; bu koşulda ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon_bitis": 1960,
            "sira": 3,
            "kaynak_adi": "Galatasaray Istanbul"
          },
          "yon": "sol"
        },
        {
          "ad": "Trabzonspor",
          "ascii_yazim": "Trabzonspor",
          "ek_yazimlar": [
            "TS"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Türk futbolunun en görünür dört kulübünden; bu koşulda ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon_bitis": 1976,
            "sira": 1,
            "kaynak_adi": "Trabzonspor"
          },
          "yon": "sol"
        },
        {
          "ad": "Bursaspor",
          "ascii_yazim": "Bursaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Yakın dönem Süper Lig görünürlüğü veya belirgin başarısı nedeniyle kolay hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "L2010",
            "sezon_bitis": 2010,
            "sira": 1,
            "kaynak_adi": "Bursaspor K"
          },
          "yon": "sağ"
        },
        {
          "ad": "Konyaspor",
          "ascii_yazim": "Konyaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Yakın dönem Süper Lig görünürlüğü veya belirgin başarısı nedeniyle kolay hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "L2016",
            "sezon_bitis": 2016,
            "sira": 3,
            "kaynak_adi": "Torku Konyaspor K"
          },
          "yon": "sağ"
        },
        {
          "ad": "Samsunspor",
          "ascii_yazim": "Samsunspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Yakın dönem Süper Lig görünürlüğü veya belirgin başarısı nedeniyle kolay hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon_bitis": 1986,
            "sira": 3,
            "kaynak_adi": "Samsunspor (N)"
          },
          "yon": "sağ"
        },
        {
          "ad": "Sivasspor",
          "ascii_yazim": "Sivasspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Yakın dönem Süper Lig görünürlüğü veya belirgin başarısı nedeniyle kolay hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "L2009",
            "sezon_bitis": 2009,
            "sira": 2,
            "kaynak_adi": "Sivasspor K"
          },
          "yon": "sol"
        },
        {
          "ad": "İstanbul Başakşehir",
          "ascii_yazim": "Istanbul Basaksehir",
          "ek_yazimlar": [
            "Başakşehir",
            "İstanbul Büyükşehir Belediyespor",
            "İstanbul BB",
            "İBB"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Yakın dönem Süper Lig görünürlüğü veya belirgin başarısı nedeniyle kolay hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "L2017",
            "sezon_bitis": 2017,
            "sira": 2,
            "kaynak_adi": "İstanbul Başakşehir FK"
          },
          "yon": "sol"
        },
        {
          "ad": "Altay",
          "ascii_yazim": "Altay",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli lig takipçisinin tanıyacağı; ilk büyük kulüplerden sonra gelmesi beklenen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon_bitis": 1970,
            "sira": 3,
            "kaynak_adi": "Altay İzmir"
          },
          "yon": "sol"
        },
        {
          "ad": "Eskişehirspor",
          "ascii_yazim": "Eskisehirspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli lig takipçisinin tanıyacağı; ilk büyük kulüplerden sonra gelmesi beklenen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon_bitis": 1969,
            "sira": 2,
            "kaynak_adi": "Eskişehirspor"
          },
          "yon": "sağ"
        },
        {
          "ad": "Gaziantepspor",
          "ascii_yazim": "Gaziantepspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli lig takipçisinin tanıyacağı; ilk büyük kulüplerden sonra gelmesi beklenen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "L2000",
            "sezon_bitis": 2000,
            "sira": 3,
            "kaynak_adi": "Gaziantepspor K"
          },
          "yon": "sağ"
        },
        {
          "ad": "Gençlerbirliği",
          "ascii_yazim": "Genclerbirligi",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli lig takipçisinin tanıyacağı; ilk büyük kulüplerden sonra gelmesi beklenen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon_bitis": 1966,
            "sira": 3,
            "kaynak_adi": "Ankara Gençlerbirliği"
          },
          "yon": "sağ"
        },
        {
          "ad": "Göztepe",
          "ascii_yazim": "Goztepe",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli lig takipçisinin tanıyacağı; ilk büyük kulüplerden sonra gelmesi beklenen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon_bitis": 1971,
            "sira": 3,
            "kaynak_adi": "Göztepe İzmir (C)"
          },
          "yon": "sol"
        },
        {
          "ad": "Adanaspor",
          "ascii_yazim": "Adanaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Geçmiş lig dönemi ya da daha sınırlı ulusal görünürlük nedeniyle daha az hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon_bitis": 1981,
            "sira": 2,
            "kaynak_adi": "Adanaspor"
          },
          "yon": "sol"
        },
        {
          "ad": "Boluspor",
          "ascii_yazim": "Boluspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Geçmiş lig dönemi ya da daha sınırlı ulusal görünürlük nedeniyle daha az hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon_bitis": 1974,
            "sira": 3,
            "kaynak_adi": "Boluspor"
          },
          "yon": "sol"
        },
        {
          "ad": "Malatyaspor",
          "ascii_yazim": "Malatyaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Geçmiş lig dönemi ya da daha sınırlı ulusal görünürlük nedeniyle daha az hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon_bitis": 1988,
            "sira": 3,
            "kaynak_adi": "Malatyaspor"
          },
          "yon": "sol"
        },
        {
          "ad": "Zonguldakspor",
          "ascii_yazim": "Zonguldakspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kısa/eski lig geçmişi veya bu koşuldaki daha az bilinen başarısı nedeniyle en zor hatırlanan gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon_bitis": 1980,
            "sira": 3,
            "kaynak_adi": "Zonguldakspor"
          },
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "LIG_TARIHI",
        "L1998",
        "L1999",
        "L2000",
        "L2001",
        "L2002",
        "L2003",
        "L2004",
        "L2005",
        "L2006",
        "L2007",
        "L2008",
        "L2009",
        "L2010",
        "L2011",
        "L2012",
        "L2013",
        "L2014",
        "L2015",
        "L2016",
        "L2017",
        "L2018",
        "L2019",
        "L2020",
        "L2021",
        "L2022",
        "L2023",
        "L2024",
        "L2025",
        "L2026"
      ],
      "benzer_havuz_grubu": "lig-derece",
      "editor_notu": "Cevap kümesi önceki K50 kaydından taşındı; bu çalışmada tarihsel kaynak baştan taranmadı. Yeni soru kimliği eski yayını değiştirmez.",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-03",
      "konu": "Lig / İstanbul",
      "soru": "Süper Lig’de İstanbul’u temsil etmiş bir takım söyle.",
      "sinirlar": "Kulübün İstanbul temsilcisi olduğu katılımlar; sponsorlar ve ilçe adları ayrıca takım sayılmaz. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 18,
      "cevaplar": [
        {
          "ad": "Beşiktaş",
          "ascii_yazim": "Besiktas",
          "ek_yazimlar": [
            "BJK"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Türk futbolunun en görünür dört kulübünden; bu koşulda ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1959",
            "kaynak_adi": "Beşiktaş Istanbul",
            "sira": 2,
            "mac": 14,
            "gol": 22,
            "puan": 18
          },
          "yon": "sol"
        },
        {
          "ad": "Fenerbahçe",
          "ascii_yazim": "Fenerbahce",
          "ek_yazimlar": [
            "FB"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Türk futbolunun en görünür dört kulübünden; bu koşulda ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1959",
            "kaynak_adi": "Fenerbahçe Istanbul",
            "sira": 1,
            "mac": 14,
            "gol": 29,
            "puan": 26
          },
          "yon": "sol"
        },
        {
          "ad": "Galatasaray",
          "ascii_yazim": "Galatasaray",
          "ek_yazimlar": [
            "GS"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Türk futbolunun en görünür dört kulübünden; bu koşulda ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1959",
            "kaynak_adi": "Galatasaray Istanbul",
            "sira": 1,
            "mac": 14,
            "gol": 18,
            "puan": 20
          },
          "yon": "sol"
        },
        {
          "ad": "İstanbul Başakşehir",
          "ascii_yazim": "Istanbul Basaksehir",
          "ek_yazimlar": [
            "Başakşehir",
            "İstanbul Büyükşehir Belediyespor",
            "İstanbul BB",
            "İBB"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Yakın dönem Süper Lig görünürlüğü veya belirgin başarısı nedeniyle kolay hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "L2008",
            "sezon": "2007–08",
            "kaynak_adi": "İstanbul BB SK",
            "sira": 12,
            "mac": 34,
            "gol": 44,
            "puan": 38
          },
          "yon": "sağ"
        },
        {
          "ad": "Fatih Karagümrük",
          "ascii_yazim": "Fatih Karagumruk",
          "ek_yazimlar": [
            "Karagümrük"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli lig takipçisinin tanıyacağı; ilk büyük kulüplerden sonra gelmesi beklenen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1959",
            "kaynak_adi": "Karagümrük Istanbul",
            "sira": 5,
            "mac": 14,
            "gol": 17,
            "puan": 12
          },
          "yon": "sağ"
        },
        {
          "ad": "Kasımpaşa",
          "ascii_yazim": "Kasimpasa",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli lig takipçisinin tanıyacağı; ilk büyük kulüplerden sonra gelmesi beklenen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1959–60",
            "kaynak_adi": "Kasımpaşa Istanbul (N)",
            "sira": 13,
            "mac": 38,
            "gol": 31,
            "puan": 33
          },
          "yon": "sol"
        },
        {
          "ad": "Sarıyer",
          "ascii_yazim": "Sariyer",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Geçmiş lig dönemi ya da daha sınırlı ulusal görünürlük nedeniyle daha az hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1982–83",
            "kaynak_adi": "Sarıyer Istanbul (N)",
            "sira": 12,
            "mac": 34,
            "gol": 35,
            "puan": 31
          },
          "yon": "sağ"
        },
        {
          "ad": "İstanbulspor",
          "ascii_yazim": "Istanbulspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Geçmiş lig dönemi ya da daha sınırlı ulusal görünürlük nedeniyle daha az hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1959",
            "kaynak_adi": "Istanbulspor",
            "sira": 8,
            "mac": 14,
            "gol": 6,
            "puan": 6
          },
          "yon": "sol"
        },
        {
          "ad": "Adalet",
          "ascii_yazim": "Adalet",
          "ek_yazimlar": [
            "Adaletspor"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kısa/eski lig geçmişi veya bu koşuldaki daha az bilinen başarısı nedeniyle en zor hatırlanan gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1959",
            "kaynak_adi": "Adalet Istanbul",
            "sira": 8,
            "mac": 14,
            "gol": 12,
            "puan": 9
          },
          "yon": "sağ"
        },
        {
          "ad": "Beykoz",
          "ascii_yazim": "Beykoz",
          "ek_yazimlar": [
            "Beykozspor"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kısa/eski lig geçmişi veya bu koşuldaki daha az bilinen başarısı nedeniyle en zor hatırlanan gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1959",
            "kaynak_adi": "Beykoz Istanbul",
            "sira": 7,
            "mac": 14,
            "gol": 17,
            "puan": 10
          },
          "yon": "sol"
        },
        {
          "ad": "Beyoğluspor",
          "ascii_yazim": "Beyogluspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kısa/eski lig geçmişi veya bu koşuldaki daha az bilinen başarısı nedeniyle en zor hatırlanan gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1962–63",
            "kaynak_adi": "Beyoğluspor Istanbul (N)",
            "sira": 8,
            "mac": 20,
            "gol": 23,
            "puan": 19
          },
          "yon": "sağ"
        },
        {
          "ad": "Feriköy",
          "ascii_yazim": "Ferikoy",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kısa/eski lig geçmişi veya bu koşuldaki daha az bilinen başarısı nedeniyle en zor hatırlanan gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1959–60",
            "kaynak_adi": "Feriköy Istanbul (N)",
            "sira": 7,
            "mac": 38,
            "gol": 44,
            "puan": 40
          },
          "yon": "sağ"
        },
        {
          "ad": "Pendikspor",
          "ascii_yazim": "Pendikspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kısa/eski lig geçmişi veya bu koşuldaki daha az bilinen başarısı nedeniyle en zor hatırlanan gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "L2024",
            "sezon": "2023–24",
            "kaynak_adi": "Pendikspor Futbal AŞ",
            "sira": 19,
            "mac": 38,
            "gol": 42,
            "puan": 37
          },
          "yon": "sağ"
        },
        {
          "ad": "Vefa",
          "ascii_yazim": "Vefa",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kısa/eski lig geçmişi veya bu koşuldaki daha az bilinen başarısı nedeniyle en zor hatırlanan gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1959",
            "kaynak_adi": "Vefa Istanbul",
            "sira": 2,
            "mac": 14,
            "gol": 21,
            "puan": 20
          },
          "yon": "sağ"
        },
        {
          "ad": "Yeşildirek",
          "ascii_yazim": "Yesildirek",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kısa/eski lig geçmişi veya bu koşuldaki daha az bilinen başarısı nedeniyle en zor hatırlanan gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1961–62",
            "kaynak_adi": "Yeşildirek Istanbul (N)",
            "sira": 16,
            "mac": 38,
            "gol": 40,
            "puan": 32
          },
          "yon": "sağ"
        },
        {
          "ad": "Zeytinburnuspor",
          "ascii_yazim": "Zeytinburnuspor",
          "ek_yazimlar": [
            "Zeytinburnu"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kısa/eski lig geçmişi veya bu koşuldaki daha az bilinen başarısı nedeniyle en zor hatırlanan gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "LIG_TARIHI",
            "sezon": "1989–90",
            "kaynak_adi": "Zeytinburnu Istanbul (N)",
            "sira": 10,
            "mac": 34,
            "gol": 39,
            "puan": 32
          },
          "yon": "sağ"
        },
        {
          "ad": "Ümraniyespor",
          "ascii_yazim": "Umraniyespor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kısa/eski lig geçmişi veya bu koşuldaki daha az bilinen başarısı nedeniyle en zor hatırlanan gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "L2023",
            "sezon": "2022–23",
            "kaynak_adi": "Ümraniyespor (İstanbul)",
            "sira": 17,
            "mac": 36,
            "gol": 47,
            "puan": 30
          },
          "yon": "sağ"
        },
        {
          "ad": "Eyüpspor",
          "ascii_yazim": "Eyupspor",
          "ek_yazimlar": [
            "Eyüp"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlaması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "L2025",
            "sezon": "2024–25",
            "kaynak_adi": "Eyüpspor",
            "sira": 6,
            "mac": 36,
            "gol": 52,
            "puan": 53
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "LIG_TARIHI",
        "L1998",
        "L1999",
        "L2000",
        "L2001",
        "L2002",
        "L2003",
        "L2004",
        "L2005",
        "L2006",
        "L2007",
        "L2008",
        "L2009",
        "L2010",
        "L2011",
        "L2012",
        "L2013",
        "L2014",
        "L2015",
        "L2016",
        "L2017",
        "L2018",
        "L2019",
        "L2020",
        "L2021",
        "L2022",
        "L2023",
        "L2024",
        "L2025",
        "L2026"
      ],
      "benzer_havuz_grubu": "lig-istanbul",
      "editor_notu": "Cevap kümesi önceki K50 kaydından taşındı; bu çalışmada tarihsel kaynak baştan taranmadı. Yeni soru kimliği eski yayını değiştirmez.",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-04",
      "konu": "Lig / gol kralları",
      "soru": "Gol krallığı deyince aklına kim geliyor? Süper Lig’den bir isim yaz.",
      "sinirlar": "1959–2025/26, tüm dönem; ortak gol kralları dahil. Erkekler ulusal üst lig; kupa/Avrupa golleri ve 1959 öncesi turnuvalar dışarıda. Aynı kişi tek cevap. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 51,
      "cevaplar": [
        {
          "ad": "Alex de Souza",
          "ascii_yazim": "Alex de Souza",
          "ek_yazimlar": [
            "Alex",
            "Alexsandro de Souza",
            "Souza"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Gol krallığıyla çok güçlü özdeşleşen isim; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 2006,
            "gol": 19,
            "kaynak_adi": "Alex"
          },
          "yon": "sol"
        },
        {
          "ad": "Burak Yılmaz",
          "ascii_yazim": "Burak Yilmaz",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Gol krallığıyla çok güçlü özdeşleşen isim; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 2011,
            "gol": 33,
            "kaynak_adi": "Burak Yılmaz"
          },
          "yon": "sol"
        },
        {
          "ad": "Hakan Şükür",
          "ascii_yazim": "Hakan Sukur",
          "ek_yazimlar": [
            "Şükür"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Gol krallığıyla çok güçlü özdeşleşen isim; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 1996,
            "gol": 38,
            "kaynak_adi": "Hakan Şükür"
          },
          "yon": "sağ"
        },
        {
          "ad": "Mauro Icardi",
          "ascii_yazim": "Mauro Icardi",
          "ek_yazimlar": [
            "Mauro Emanuel Icardi",
            "Icardi"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Gol krallığıyla çok güçlü özdeşleşen isim; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 2023,
            "gol": 25,
            "kaynak_adi": "Mauro Icardi"
          },
          "yon": "sağ"
        },
        {
          "ad": "Metin Oktay",
          "ascii_yazim": "Metin Oktay",
          "ek_yazimlar": [
            "Oktay"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Gol krallığıyla çok güçlü özdeşleşen isim; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 1959,
            "gol": 11,
            "kaynak_adi": "Metin Oktay"
          },
          "yon": "sol"
        },
        {
          "ad": "Tanju Çolak",
          "ascii_yazim": "Tanju Colak",
          "ek_yazimlar": [
            "Çolak"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Gol krallığıyla çok güçlü özdeşleşen isim; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 1985,
            "gol": 33,
            "kaynak_adi": "Tanju Çolak"
          },
          "yon": "sol"
        },
        {
          "ad": "Aykut Kocaman",
          "ascii_yazim": "Aykut Kocaman",
          "ek_yazimlar": [
            "Kocaman"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Tanınmış yıldız ve belirgin gol krallığı; yaygın hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 1988,
            "gol": 29,
            "kaynak_adi": "Aykut Kocaman"
          },
          "yon": "sol"
        },
        {
          "ad": "Bafétimbi Gomis",
          "ascii_yazim": "Bafetimbi Gomis",
          "ek_yazimlar": [
            "Bafetimbi Gomis",
            "Bafetibi Gomis",
            "Gomis"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Tanınmış yıldız ve belirgin gol krallığı; yaygın hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 2017,
            "gol": 29,
            "kaynak_adi": "Bafétimbi Gomis"
          },
          "yon": "sol"
        },
        {
          "ad": "Enner Valencia",
          "ascii_yazim": "Enner Valencia",
          "ek_yazimlar": [
            "Valencia"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Tanınmış yıldız ve belirgin gol krallığı; yaygın hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 2022,
            "gol": 29,
            "kaynak_adi": "Enner Valencia"
          },
          "yon": "sol"
        },
        {
          "ad": "Fatih Tekke",
          "ascii_yazim": "Fatih Tekke",
          "ek_yazimlar": [
            "Tekke"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Tanınmış yıldız ve belirgin gol krallığı; yaygın hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 2004,
            "gol": 31,
            "kaynak_adi": "Fatih Tekke"
          },
          "yon": "sağ"
        },
        {
          "ad": "Feyyaz Uçar",
          "ascii_yazim": "Feyyaz Ucar",
          "ek_yazimlar": [
            "Uçar"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Tanınmış yıldız ve belirgin gol krallığı; yaygın hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 1989,
            "gol": 28,
            "kaynak_adi": "Feyyaz Uçar"
          },
          "yon": "sol"
        },
        {
          "ad": "Mario Gómez",
          "ascii_yazim": "Mario Gomez",
          "ek_yazimlar": [
            "Gómez"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Tanınmış yıldız ve belirgin gol krallığı; yaygın hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 2015,
            "gol": 26,
            "kaynak_adi": "Mario Gómez"
          },
          "yon": "sol"
        },
        {
          "ad": "Semih Şentürk",
          "ascii_yazim": "Semih Senturk",
          "ek_yazimlar": [
            "Şentürk"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Tanınmış yıldız ve belirgin gol krallığı; yaygın hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 2007,
            "gol": 17,
            "kaynak_adi": "Semih Şentürk"
          },
          "yon": "sağ"
        },
        {
          "ad": "Şota Arveladze",
          "ascii_yazim": "Sota Arveladze",
          "ek_yazimlar": [
            "Shota Arveladze",
            "Arveladze"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Tanınmış yıldız ve belirgin gol krallığı; yaygın hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 1995,
            "gol": 25,
            "kaynak_adi": "Shota Arveladze"
          },
          "yon": "sol"
        },
        {
          "ad": "Alexander Sørloth",
          "ascii_yazim": "Alexander Sorloth",
          "ek_yazimlar": [
            "Alexander Sörloth",
            "Sörloth",
            "Sørloth"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Ligi takip edenlerin hatırlayabileceği, orta güçlükte gol kralı.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 2019,
            "gol": 24,
            "kaynak_adi": "Alexander Sørloth"
          },
          "yon": "sol"
        },
        {
          "ad": "Arif Erdem",
          "ascii_yazim": "Arif Erdem",
          "ek_yazimlar": [
            "Erdem"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Ligi takip edenlerin hatırlayabileceği, orta güçlükte gol kralı.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 2001,
            "gol": 21,
            "kaynak_adi": "Arif Erdem"
          },
          "yon": "sol"
        },
        {
          "ad": "Cemil Turan",
          "ascii_yazim": "Cemil Turan",
          "ek_yazimlar": [
            "Turan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Ligi takip edenlerin hatırlayabileceği, orta güçlükte gol kralı.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 1973,
            "gol": 14,
            "kaynak_adi": "Cemil Turan"
          },
          "yon": "sağ"
        },
        {
          "ad": "Fethi Heper",
          "ascii_yazim": "Fethi Heper",
          "ek_yazimlar": [
            "Heper"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Ligi takip edenlerin hatırlayabileceği, orta güçlükte gol kralı.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 1969,
            "gol": 13,
            "kaynak_adi": "Fethi Heper"
          },
          "yon": "sağ"
        },
        {
          "ad": "Gökhan Ünal",
          "ascii_yazim": "Gokhan Unal",
          "ek_yazimlar": [
            "Ünal"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Ligi takip edenlerin hatırlayabileceği, orta güçlükte gol kralı.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 2005,
            "gol": 25,
            "kaynak_adi": "Gökhan Ünal"
          },
          "yon": "sağ"
        },
        {
          "ad": "Mbaye Diagne",
          "ascii_yazim": "Mbaye Diagne",
          "ek_yazimlar": [
            "Diagne"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Ligi takip edenlerin hatırlayabileceği, orta güçlükte gol kralı.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 2018,
            "gol": 30,
            "kaynak_adi": "Mbaye Diagne"
          },
          "yon": "sol"
        },
        {
          "ad": "Milan Baroš",
          "ascii_yazim": "Milan Baros",
          "ek_yazimlar": [
            "Baroš"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Ligi takip edenlerin hatırlayabileceği, orta güçlükte gol kralı.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 2008,
            "gol": 20,
            "kaynak_adi": "Milan Baroš"
          },
          "yon": "sağ"
        },
        {
          "ad": "Mustafa Denizli",
          "ascii_yazim": "Mustafa Denizli",
          "ek_yazimlar": [
            "Denizli"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Ligi takip edenlerin hatırlayabileceği, orta güçlükte gol kralı.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 1979,
            "gol": 12,
            "kaynak_adi": "Mustafa Denizli"
          },
          "yon": "sağ"
        },
        {
          "ad": "Okan Yılmaz",
          "ascii_yazim": "Okan Yilmaz",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Ligi takip edenlerin hatırlayabileceği, orta güçlükte gol kralı.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 2000,
            "gol": 23,
            "kaynak_adi": "Okan Yılmaz"
          },
          "yon": "sol"
        },
        {
          "ad": "Selçuk Yula",
          "ascii_yazim": "Selcuk Yula",
          "ek_yazimlar": [
            "Yula"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Ligi takip edenlerin hatırlayabileceği, orta güçlükte gol kralı.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 1981,
            "gol": 16,
            "kaynak_adi": "Selçuk Yula"
          },
          "yon": "sol"
        },
        {
          "ad": "Serkan Aykut",
          "ascii_yazim": "Serkan Aykut",
          "ek_yazimlar": [
            "Aykut"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Ligi takip edenlerin hatırlayabileceği, orta güçlükte gol kralı.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 1999,
            "gol": 30,
            "kaynak_adi": "Serkan Aykut"
          },
          "yon": "sağ"
        },
        {
          "ad": "Vágner Love",
          "ascii_yazim": "Vagner Love",
          "ek_yazimlar": [
            "Vagner Love",
            "Vagner Silva de Souza",
            "Love"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Ligi takip edenlerin hatırlayabileceği, orta güçlükte gol kralı.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 2016,
            "gol": 23,
            "kaynak_adi": "Vágner Love"
          },
          "yon": "sol"
        },
        {
          "ad": "İlhan Mansız",
          "ascii_yazim": "Ilhan Mansiz",
          "ek_yazimlar": [
            "Mansız"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Ligi takip edenlerin hatırlayabileceği, orta güçlükte gol kralı.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 2001,
            "gol": 21,
            "kaynak_adi": "İlhan Mansız"
          },
          "yon": "sol"
        },
        {
          "ad": "Aaron Boupendza",
          "ascii_yazim": "Aaron Boupendza",
          "ek_yazimlar": [
            "Boupendza"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı veya eski gol krallığı nedeniyle daha zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 2020,
            "gol": 22,
            "kaynak_adi": "Aaron Boupendza"
          },
          "yon": "sol"
        },
        {
          "ad": "Aatif Chahechouhe",
          "ascii_yazim": "Aatif Chahechouhe",
          "ek_yazimlar": [
            "Chahechouhe"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı veya eski gol krallığı nedeniyle daha zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 2013,
            "gol": 17,
            "kaynak_adi": "Aatif Chahechouhe"
          },
          "yon": "sol"
        },
        {
          "ad": "Ariza Makukula",
          "ascii_yazim": "Ariza Makukula",
          "ek_yazimlar": [
            "Makukula",
            "Aziza Makakula"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı veya eski gol krallığı nedeniyle daha zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 2009,
            "gol": 21,
            "kaynak_adi": "Ariza Makukula"
          },
          "yon": "sağ"
        },
        {
          "ad": "Bülent Uygun",
          "ascii_yazim": "Bulent Uygun",
          "ek_yazimlar": [
            "Uygun"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı veya eski gol krallığı nedeniyle daha zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 1993,
            "gol": 22,
            "kaynak_adi": "Bülent Uygun"
          },
          "yon": "sol"
        },
        {
          "ad": "Fernandão",
          "ascii_yazim": "Fernandao",
          "ek_yazimlar": [
            "Fernandao",
            "Jose Fernando Viana de Santana"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı veya eski gol krallığı nedeniyle daha zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 2014,
            "gol": 22,
            "kaynak_adi": "Fernandão"
          },
          "yon": "sağ"
        },
        {
          "ad": "Fevzi Zemzem",
          "ascii_yazim": "Fevzi Zemzem",
          "ek_yazimlar": [
            "Zemzem"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı veya eski gol krallığı nedeniyle daha zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 1967,
            "gol": 19,
            "kaynak_adi": "Fevzi Zemzem"
          },
          "yon": "sağ"
        },
        {
          "ad": "Necmi Perekli",
          "ascii_yazim": "Necmi Perekli",
          "ek_yazimlar": [
            "Perekli"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı veya eski gol krallığı nedeniyle daha zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 1976,
            "gol": 18,
            "kaynak_adi": "Necmi Perekli"
          },
          "yon": "sağ"
        },
        {
          "ad": "Ogün Altıparmak",
          "ascii_yazim": "Ogun Altiparmak",
          "ek_yazimlar": [
            "Altıparmak"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı veya eski gol krallığı nedeniyle daha zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 1970,
            "gol": 16,
            "kaynak_adi": "Ogün Altıparmak"
          },
          "yon": "sağ"
        },
        {
          "ad": "Osman Arpacıoğlu",
          "ascii_yazim": "Osman Arpacioglu",
          "ek_yazimlar": [
            "Arpacıoğlu"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı veya eski gol krallığı nedeniyle daha zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 1972,
            "gol": 16,
            "kaynak_adi": "Osman Arpacıoğlu"
          },
          "yon": "sol"
        },
        {
          "ad": "Umut Bozok",
          "ascii_yazim": "Umut Bozok",
          "ek_yazimlar": [
            "Umut Dilan Bozok",
            "Bozok"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı veya eski gol krallığı nedeniyle daha zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 2021,
            "gol": 20,
            "kaynak_adi": "Umut Bozok"
          },
          "yon": "sağ"
        },
        {
          "ad": "Zafer Biryol",
          "ascii_yazim": "Zafer Biryol",
          "ek_yazimlar": [
            "Biryol"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı veya eski gol krallığı nedeniyle daha zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 2003,
            "gol": 25,
            "kaynak_adi": "Zafer Biryol"
          },
          "yon": "sol"
        },
        {
          "ad": "Ali Osman Renklibay",
          "ascii_yazim": "Ali Osman Renklibay",
          "ek_yazimlar": [
            "Renklibay"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu dönem/eşik koşulundaki daha az hatırlanan gol krallığı; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 1975,
            "gol": 17,
            "kaynak_adi": "Ali Osman Renklibay"
          },
          "yon": "sağ"
        },
        {
          "ad": "Aykut Yiğit",
          "ascii_yazim": "Aykut Yigit",
          "ek_yazimlar": [
            "Yiğit"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu dönem/eşik koşulundaki daha az hatırlanan gol krallığı; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 1984,
            "gol": 20,
            "kaynak_adi": "Aykut Yiğit"
          },
          "yon": "sağ"
        },
        {
          "ad": "Bahtiyar Yorulmaz",
          "ascii_yazim": "Bahtiyar Yorulmaz",
          "ek_yazimlar": [
            "Yorulmaz"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu dönem/eşik koşulundaki daha az hatırlanan gol krallığı; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 1979,
            "gol": 12,
            "kaynak_adi": "Bahtiyar Yorulmaz"
          },
          "yon": "sol"
        },
        {
          "ad": "Bora Öztürk",
          "ascii_yazim": "Bora Ozturk",
          "ek_yazimlar": [
            "Öztürk"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu dönem/eşik koşulundaki daha az hatırlanan gol krallığı; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 1980,
            "gol": 15,
            "kaynak_adi": "Bora Öztürk"
          },
          "yon": "sağ"
        },
        {
          "ad": "Ertan Adatepe",
          "ascii_yazim": "Ertan Adatepe",
          "ek_yazimlar": [
            "Adatepe"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu dönem/eşik koşulundaki daha az hatırlanan gol krallığı; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 1965,
            "gol": 20,
            "kaynak_adi": "Ertan Adatepe"
          },
          "yon": "sağ"
        },
        {
          "ad": "Fikri Elma",
          "ascii_yazim": "Fikri Elma",
          "ek_yazimlar": [
            "Elma"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu dönem/eşik koşulundaki daha az hatırlanan gol krallığı; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 1961,
            "gol": 21,
            "kaynak_adi": "Fikri Elma"
          },
          "yon": "sol"
        },
        {
          "ad": "Güven Önüt",
          "ascii_yazim": "Guven Onut",
          "ek_yazimlar": [
            "Önüt"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu dönem/eşik koşulundaki daha az hatırlanan gol krallığı; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 1963,
            "gol": 19,
            "kaynak_adi": "Güven Önüt"
          },
          "yon": "sağ"
        },
        {
          "ad": "Tarik Hodžić",
          "ascii_yazim": "Tarik Hodzic",
          "ek_yazimlar": [
            "Tarik Hodzic",
            "Hodžić"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu dönem/eşik koşulundaki daha az hatırlanan gol krallığı; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 1983,
            "gol": 16,
            "kaynak_adi": "Tarik Hodžić"
          },
          "yon": "sağ"
        },
        {
          "ad": "Ömer Kaner",
          "ascii_yazim": "Omer Kaner",
          "ek_yazimlar": [
            "Kaner"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu dönem/eşik koşulundaki daha az hatırlanan gol krallığı; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 1974,
            "gol": 14,
            "kaynak_adi": "Ömer Kaner"
          },
          "yon": "sol"
        },
        {
          "ad": "Özer Umdu",
          "ascii_yazim": "Ozer Umdu",
          "ek_yazimlar": [
            "Umdu"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu dönem/eşik koşulundaki daha az hatırlanan gol krallığı; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "KRALLAR",
            "sezon_baslangic": 1978,
            "gol": 15,
            "kaynak_adi": "Özer Umdu"
          },
          "yon": "sağ"
        },
        {
          "ad": "Victor Osimhen",
          "ascii_yazim": "Victor Osimhen",
          "ek_yazimlar": [
            "Osimhen",
            "Victor James Osimhen"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Yakın dönemde çok görünür; bu soruda ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_LIG",
            "sezon_baslangic": 2024,
            "gol": 26,
            "kaynak_adi": "Victor Osimhen"
          },
          "yon": "sağ"
        },
        {
          "ad": "Paul Onuachu",
          "ascii_yazim": "Paul Onuachu",
          "ek_yazimlar": [
            "Onuachu",
            "Ebere Paul Onuachu"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Yakın dönem futbol takipçisinin kolay hatırlaması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_LIG",
            "sezon_baslangic": 2025,
            "gol": 22,
            "kaynak_adi": "Paul Onuachu"
          },
          "yon": "sağ"
        },
        {
          "ad": "Eldor Shomurodov",
          "ascii_yazim": "Eldor Shomurodov",
          "ek_yazimlar": [
            "Shomurodov",
            "Eldar Şomurodov",
            "Eldor Şomurodov",
            "Şomurodov",
            "Eldar Şahmuradov",
            "Şahmuradov"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlaması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_LIG",
            "sezon_baslangic": 2025,
            "gol": 22,
            "kaynak_adi": "Eldor Shomurodov"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "TFF_LIG",
        "KRALLAR"
      ],
      "benzer_havuz_grubu": "gol-krallari",
      "editor_notu": "Cevap kümesi önceki K50 kaydından taşındı; bu çalışmada tarihsel kaynak baştan taranmadı. Yeni soru kimliği eski yayını değiştirmez.",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-05",
      "konu": "Millî takım / gol",
      "soru": "Türkiye adına Avrupa Şampiyonası’nda gol sevinci yaşamış bir futbolcu söyle.",
      "sinirlar": "Yalnız final turnuvaları; elemeler, seri penaltılar ve kendi kalesine goller hariç. Kesim EURO 2024 final turnuvası sonu. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 16,
      "cevaplar": [
        {
          "ad": "Semih Şentürk",
          "ascii_yazim": "Semih Senturk",
          "ek_yazimlar": [
            "Şentürk"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu sorunun turnuvasıyla güçlü biçimde özdeşleşen yıldız veya kritik gol/performans; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "UEFA_EURO",
            "onceki_soru_id": "Q04"
          },
          "yon": "sağ"
        },
        {
          "ad": "Hakan Şükür",
          "ascii_yazim": "Hakan Sukur",
          "ek_yazimlar": [
            "Şükür"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "UEFA_EURO",
            "onceki_soru_id": "Q04"
          },
          "yon": "sağ"
        },
        {
          "ad": "Merih Demiral",
          "ascii_yazim": "Merih Demiral",
          "ek_yazimlar": [
            "Demiral"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "UEFA_EURO",
            "onceki_soru_id": "Q04"
          },
          "yon": "sağ"
        },
        {
          "ad": "Nihat Kahveci",
          "ascii_yazim": "Nihat Kahveci",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "UEFA_EURO",
            "onceki_soru_id": "Q04"
          },
          "yon": "sağ"
        },
        {
          "ad": "Arda Turan",
          "ascii_yazim": "Arda Turan",
          "ek_yazimlar": [
            "Turan"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu sorunun turnuvasıyla güçlü biçimde özdeşleşen yıldız veya kritik gol/performans; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "UEFA_EURO",
            "onceki_soru_id": "Q04"
          },
          "yon": "sağ"
        },
        {
          "ad": "İrfan Can Kahveci",
          "ascii_yazim": "Irfan Can Kahveci",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı turnuva rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "UEFA_EURO",
            "onceki_soru_id": "Q04"
          },
          "yon": "sağ"
        },
        {
          "ad": "Okan Buruk",
          "ascii_yazim": "Okan Buruk",
          "ek_yazimlar": [
            "Buruk"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kadroda az/hiç süre almayan veya bu turnuvayla daha az ilişkilendirilen isim; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "UEFA_EURO",
            "onceki_soru_id": "Q04"
          },
          "yon": "sağ"
        },
        {
          "ad": "Uğur Boral",
          "ascii_yazim": "Ugur Boral",
          "ek_yazimlar": [
            "Boral"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kadroda az/hiç süre almayan veya bu turnuvayla daha az ilişkilendirilen isim; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "UEFA_EURO",
            "onceki_soru_id": "Q04"
          },
          "yon": "sol"
        },
        {
          "ad": "Hakan Çalhanoğlu",
          "ascii_yazim": "Hakan Calhanoglu",
          "ek_yazimlar": [
            "Çalhanoğlu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "UEFA_EURO",
            "onceki_soru_id": "Q04"
          },
          "yon": "sol"
        },
        {
          "ad": "Ozan Tufan",
          "ascii_yazim": "Ozan Tufan",
          "ek_yazimlar": [
            "Tufan"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı turnuva rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "UEFA_EURO",
            "onceki_soru_id": "Q04"
          },
          "yon": "sağ"
        },
        {
          "ad": "Burak Yılmaz",
          "ascii_yazim": "Burak Yilmaz",
          "ek_yazimlar": [
            "Yılmaz"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "UEFA_EURO",
            "onceki_soru_id": "Q04"
          },
          "yon": "sol"
        },
        {
          "ad": "Mert Müldür",
          "ascii_yazim": "Mert Muldur",
          "ek_yazimlar": [
            "Müldür"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı turnuva rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "UEFA_EURO",
            "onceki_soru_id": "Q04"
          },
          "yon": "sol"
        },
        {
          "ad": "Arda Güler",
          "ascii_yazim": "Arda Guler",
          "ek_yazimlar": [
            "Güler"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu sorunun turnuvasıyla güçlü biçimde özdeşleşen yıldız veya kritik gol/performans; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "UEFA_EURO",
            "onceki_soru_id": "Q04"
          },
          "yon": "sol"
        },
        {
          "ad": "Kerem Aktürkoğlu",
          "ascii_yazim": "Kerem Akturkoglu",
          "ek_yazimlar": [
            "Muhammed Kerem Aktürkoğlu",
            "Aktürkoğlu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "UEFA_EURO",
            "onceki_soru_id": "Q04"
          },
          "yon": "sol"
        },
        {
          "ad": "Cenk Tosun",
          "ascii_yazim": "Cenk Tosun",
          "ek_yazimlar": [
            "Tosun"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "UEFA_EURO",
            "onceki_soru_id": "Q04"
          },
          "yon": "sağ"
        },
        {
          "ad": "Samet Akaydin",
          "ascii_yazim": "Samet Akaydin",
          "ek_yazimlar": [
            "Samet Akaydın",
            "Akaydin"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kadroda az/hiç süre almayan veya bu turnuvayla daha az ilişkilendirilen isim; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "UEFA_EURO",
            "onceki_soru_id": "Q04"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "UEFA_EURO"
      ],
      "benzer_havuz_grubu": "milli-euro-gol",
      "editor_notu": "Cevap kümesi önceki K50 kaydından taşındı; bu çalışmada tarihsel kaynak baştan taranmadı. Yeni soru kimliği eski yayını değiştirmez.",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-06",
      "konu": "Millî takım / 2002",
      "soru": "2002’de dünya üçüncüsü olan kadrodan kimi hatırlıyorsun?",
      "sinirlar": "Yalnız 2002 final turnuvasının forma numaralı nihai listesi; teknik ekip, eleme/aday kadro ve ek sezon kayıtları hariç. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 23,
      "cevaplar": [
        {
          "ad": "Rüştü Reçber",
          "ascii_yazim": "Rustu Recber",
          "ek_yazimlar": [
            "Reçber"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu sorunun turnuvasıyla güçlü biçimde özdeşleşen yıldız veya kritik gol/performans; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sağ"
        },
        {
          "ad": "Ömer Çatkıç",
          "ascii_yazim": "Omer Catkic",
          "ek_yazimlar": [
            "Çatkıç"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kadroda az/hiç süre almayan veya bu turnuvayla daha az ilişkilendirilen isim; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sol"
        },
        {
          "ad": "Zafer Özgültekin",
          "ascii_yazim": "Zafer Ozgultekin",
          "ek_yazimlar": [
            "Özgültekin"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kadroda az/hiç süre almayan veya bu turnuvayla daha az ilişkilendirilen isim; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sağ"
        },
        {
          "ad": "Emre Aşık",
          "ascii_yazim": "Emre Asik",
          "ek_yazimlar": [
            "Aşık"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kadroda az/hiç süre almayan veya bu turnuvayla daha az ilişkilendirilen isim; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sağ"
        },
        {
          "ad": "Bülent Korkmaz",
          "ascii_yazim": "Bulent Korkmaz",
          "ek_yazimlar": [
            "Korkmaz"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sağ"
        },
        {
          "ad": "Fatih Akyel",
          "ascii_yazim": "Fatih Akyel",
          "ek_yazimlar": [
            "Akyel"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sağ"
        },
        {
          "ad": "Alpay Özalan",
          "ascii_yazim": "Alpay Ozalan",
          "ek_yazimlar": [
            "Özalan",
            "Alpay"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sol"
        },
        {
          "ad": "Ümit Özat",
          "ascii_yazim": "Umit Ozat",
          "ek_yazimlar": [
            "Özat"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sol"
        },
        {
          "ad": "Hakan Ünsal",
          "ascii_yazim": "Hakan Unsal",
          "ek_yazimlar": [
            "Ünsal"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sağ"
        },
        {
          "ad": "Okan Buruk",
          "ascii_yazim": "Okan Buruk",
          "ek_yazimlar": [
            "Buruk"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sol"
        },
        {
          "ad": "Tugay Kerimoğlu",
          "ascii_yazim": "Tugay Kerimoglu",
          "ek_yazimlar": [
            "Kerimoğlu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sağ"
        },
        {
          "ad": "Yıldıray Baştürk",
          "ascii_yazim": "Yildiray Basturk",
          "ek_yazimlar": [
            "Baştürk"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sol"
        },
        {
          "ad": "Mustafa İzzet",
          "ascii_yazim": "Mustafa Izzet",
          "ek_yazimlar": [
            "Muzzy Izzet",
            "Mustafa Kemal İzzet",
            "İzzet"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı turnuva rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sol"
        },
        {
          "ad": "Tayfur Havutçu",
          "ascii_yazim": "Tayfur Havutcu",
          "ek_yazimlar": [
            "Havutçu"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı turnuva rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sağ"
        },
        {
          "ad": "Ergün Penbe",
          "ascii_yazim": "Ergun Penbe",
          "ek_yazimlar": [
            "Penbe"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sol"
        },
        {
          "ad": "Abdullah Ercan",
          "ascii_yazim": "Abdullah Ercan",
          "ek_yazimlar": [
            "Ercan"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı turnuva rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sağ"
        },
        {
          "ad": "Emre Belözoğlu",
          "ascii_yazim": "Emre Belozoglu",
          "ek_yazimlar": [
            "Belözoğlu"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sol"
        },
        {
          "ad": "Ümit Davala",
          "ascii_yazim": "Umit Davala",
          "ek_yazimlar": [
            "Davala"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sağ"
        },
        {
          "ad": "Arif Erdem",
          "ascii_yazim": "Arif Erdem",
          "ek_yazimlar": [
            "Erdem"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı turnuva rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sağ"
        },
        {
          "ad": "Hakan Şükür",
          "ascii_yazim": "Hakan Sukur",
          "ek_yazimlar": [
            "Şükür"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu sorunun turnuvasıyla güçlü biçimde özdeşleşen yıldız veya kritik gol/performans; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sağ"
        },
        {
          "ad": "Hasan Şaş",
          "ascii_yazim": "Hasan Sas",
          "ek_yazimlar": [
            "Şaş"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu sorunun turnuvasıyla güçlü biçimde özdeşleşen yıldız veya kritik gol/performans; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sol"
        },
        {
          "ad": "Nihat Kahveci",
          "ascii_yazim": "Nihat Kahveci",
          "ek_yazimlar": [
            "Kahveci"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı turnuva rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sol"
        },
        {
          "ad": "İlhan Mansız",
          "ascii_yazim": "Ilhan Mansiz",
          "ek_yazimlar": [
            "Mansız"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu sorunun turnuvasıyla güçlü biçimde özdeşleşen yıldız veya kritik gol/performans; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "DFB_02"
      ],
      "benzer_havuz_grubu": "milli-2002",
      "editor_notu": "Cevap kümesi önceki K50 kaydından taşındı; bu çalışmada tarihsel kaynak baştan taranmadı. Yeni soru kimliği eski yayını değiştirmez.",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-07",
      "konu": "Millî takım / 2008",
      "soru": "EURO 2008’deki Türkiye kadrosundan bir isim söyle.",
      "sinirlar": "Turnuva öncesindeki son 23 kişilik kadro; geniş aday kadro değil. Maçta süre alma şartı yok. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 23,
      "cevaplar": [
        {
          "ad": "Volkan Demirel",
          "ascii_yazim": "Volkan Demirel",
          "ek_yazimlar": [
            "Demirel"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_08_SQUAD",
            "onceki_soru_id": "Q07"
          },
          "yon": "sağ"
        },
        {
          "ad": "Rüştü Reçber",
          "ascii_yazim": "Rustu Recber",
          "ek_yazimlar": [
            "Reçber"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu sorunun turnuvasıyla güçlü biçimde özdeşleşen yıldız veya kritik gol/performans; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_08_SQUAD",
            "onceki_soru_id": "Q07"
          },
          "yon": "sol"
        },
        {
          "ad": "Tolga Zengin",
          "ascii_yazim": "Tolga Zengin",
          "ek_yazimlar": [
            "Zengin"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kadroda az/hiç süre almayan veya bu turnuvayla daha az ilişkilendirilen isim; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_08_SQUAD",
            "onceki_soru_id": "Q07"
          },
          "yon": "sol"
        },
        {
          "ad": "Sabri Sarıoğlu",
          "ascii_yazim": "Sabri Sarioglu",
          "ek_yazimlar": [
            "Sarıoğlu"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı turnuva rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_08_SQUAD",
            "onceki_soru_id": "Q07"
          },
          "yon": "sağ"
        },
        {
          "ad": "Gökhan Zan",
          "ascii_yazim": "Gokhan Zan",
          "ek_yazimlar": [
            "Zan"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı turnuva rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_08_SQUAD",
            "onceki_soru_id": "Q07"
          },
          "yon": "sol"
        },
        {
          "ad": "Emre Aşık",
          "ascii_yazim": "Emre Asik",
          "ek_yazimlar": [
            "Aşık"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı turnuva rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_08_SQUAD",
            "onceki_soru_id": "Q07"
          },
          "yon": "sağ"
        },
        {
          "ad": "Servet Çetin",
          "ascii_yazim": "Servet Cetin",
          "ek_yazimlar": [
            "Çetin"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_08_SQUAD",
            "onceki_soru_id": "Q07"
          },
          "yon": "sağ"
        },
        {
          "ad": "Hakan Balta",
          "ascii_yazim": "Hakan Balta",
          "ek_yazimlar": [
            "Hakan Kadir Balta",
            "Balta"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_08_SQUAD",
            "onceki_soru_id": "Q07"
          },
          "yon": "sağ"
        },
        {
          "ad": "Uğur Boral",
          "ascii_yazim": "Ugur Boral",
          "ek_yazimlar": [
            "Boral"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_08_SQUAD",
            "onceki_soru_id": "Q07"
          },
          "yon": "sol"
        },
        {
          "ad": "Emre Güngör",
          "ascii_yazim": "Emre Gungor",
          "ek_yazimlar": [
            "Güngör"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kadroda az/hiç süre almayan veya bu turnuvayla daha az ilişkilendirilen isim; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_08_SQUAD",
            "onceki_soru_id": "Q07"
          },
          "yon": "sol"
        },
        {
          "ad": "Mehmet Aurélio",
          "ascii_yazim": "Mehmet Aurelio",
          "ek_yazimlar": [
            "Mehmet Aurelio",
            "Marco Aurélio",
            "Aurélio",
            "Marco Aurelio"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_08_SQUAD",
            "onceki_soru_id": "Q07"
          },
          "yon": "sol"
        },
        {
          "ad": "Mehmet Topal",
          "ascii_yazim": "Mehmet Topal",
          "ek_yazimlar": [
            "Topal"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_08_SQUAD",
            "onceki_soru_id": "Q07"
          },
          "yon": "sol"
        },
        {
          "ad": "Emre Belözoğlu",
          "ascii_yazim": "Emre Belozoglu",
          "ek_yazimlar": [
            "Belözoğlu"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_08_SQUAD",
            "onceki_soru_id": "Q07"
          },
          "yon": "sağ"
        },
        {
          "ad": "Tümer Metin",
          "ascii_yazim": "Tumer Metin",
          "ek_yazimlar": [
            "Metin"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı turnuva rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_08_SQUAD",
            "onceki_soru_id": "Q07"
          },
          "yon": "sağ"
        },
        {
          "ad": "Hamit Altıntop",
          "ascii_yazim": "Hamit Altintop",
          "ek_yazimlar": [
            "Altıntop"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_08_SQUAD",
            "onceki_soru_id": "Q07"
          },
          "yon": "sağ"
        },
        {
          "ad": "Ayhan Akman",
          "ascii_yazim": "Ayhan Akman",
          "ek_yazimlar": [
            "Akman"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kadroda az/hiç süre almayan veya bu turnuvayla daha az ilişkilendirilen isim; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_08_SQUAD",
            "onceki_soru_id": "Q07"
          },
          "yon": "sağ"
        },
        {
          "ad": "Arda Turan",
          "ascii_yazim": "Arda Turan",
          "ek_yazimlar": [
            "Turan"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu sorunun turnuvasıyla güçlü biçimde özdeşleşen yıldız veya kritik gol/performans; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_08_SQUAD",
            "onceki_soru_id": "Q07"
          },
          "yon": "sağ"
        },
        {
          "ad": "Tuncay Şanlı",
          "ascii_yazim": "Tuncay Sanli",
          "ek_yazimlar": [
            "Şanlı"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_08_SQUAD",
            "onceki_soru_id": "Q07"
          },
          "yon": "sağ"
        },
        {
          "ad": "Colin Kazım-Richards",
          "ascii_yazim": "Colin Kazim-Richards",
          "ek_yazimlar": [
            "Kazım Kazım",
            "Colin Kazım Richards",
            "Colin Kazim-Richards",
            "Kazım-Richards"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı turnuva rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_08_SQUAD",
            "onceki_soru_id": "Q07"
          },
          "yon": "sol"
        },
        {
          "ad": "Gökdeniz Karadeniz",
          "ascii_yazim": "Gokdeniz Karadeniz",
          "ek_yazimlar": [
            "Karadeniz"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_08_SQUAD",
            "onceki_soru_id": "Q07"
          },
          "yon": "sol"
        },
        {
          "ad": "Nihat Kahveci",
          "ascii_yazim": "Nihat Kahveci",
          "ek_yazimlar": [
            "Kahveci"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu sorunun turnuvasıyla güçlü biçimde özdeşleşen yıldız veya kritik gol/performans; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_08_SQUAD",
            "onceki_soru_id": "Q07"
          },
          "yon": "sol"
        },
        {
          "ad": "Semih Şentürk",
          "ascii_yazim": "Semih Senturk",
          "ek_yazimlar": [
            "Şentürk"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu sorunun turnuvasıyla güçlü biçimde özdeşleşen yıldız veya kritik gol/performans; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_08_SQUAD",
            "onceki_soru_id": "Q07"
          },
          "yon": "sol"
        },
        {
          "ad": "Mevlüt Erdinç",
          "ascii_yazim": "Mevlut Erdinc",
          "ek_yazimlar": [
            "Erdinç"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kadroda az/hiç süre almayan veya bu turnuvayla daha az ilişkilendirilen isim; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_08_SQUAD",
            "onceki_soru_id": "Q07"
          },
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "TFF_08_SQUAD"
      ],
      "benzer_havuz_grubu": "milli-2008",
      "editor_notu": "Cevap kümesi önceki K50 kaydından taşındı; bu çalışmada tarihsel kaynak baştan taranmadı. Yeni soru kimliği eski yayını değiştirmez.",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-08",
      "konu": "Millî takım / 2024",
      "soru": "EURO 2024’e giden Türkiye kadrosundan bir futbolcu yaz.",
      "sinirlar": "Nihai turnuva listesi; ön aday listesi değil. Süre alma şartı yok. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 26,
      "cevaplar": [
        {
          "ad": "Altay Bayındır",
          "ascii_yazim": "Altay Bayindir",
          "ek_yazimlar": [
            "Bayındır"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kadroda az/hiç süre almayan veya bu turnuvayla daha az ilişkilendirilen isim; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_24_SQUAD",
            "onceki_soru_id": "Q10"
          },
          "yon": "sol"
        },
        {
          "ad": "Mert Günok",
          "ascii_yazim": "Mert Gunok",
          "ek_yazimlar": [
            "Fehmi Mert Günok",
            "Günok"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu sorunun turnuvasıyla güçlü biçimde özdeşleşen yıldız veya kritik gol/performans; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_24_SQUAD",
            "onceki_soru_id": "Q10"
          },
          "yon": "sağ"
        },
        {
          "ad": "Uğurcan Çakır",
          "ascii_yazim": "Ugurcan Cakir",
          "ek_yazimlar": [
            "Çakır"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kadroda az/hiç süre almayan veya bu turnuvayla daha az ilişkilendirilen isim; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_24_SQUAD",
            "onceki_soru_id": "Q10"
          },
          "yon": "sol"
        },
        {
          "ad": "Abdülkerim Bardakcı",
          "ascii_yazim": "Abdulkerim Bardakci",
          "ek_yazimlar": [
            "Bardakcı"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_24_SQUAD",
            "onceki_soru_id": "Q10"
          },
          "yon": "sağ"
        },
        {
          "ad": "Ahmetcan Kaplan",
          "ascii_yazim": "Ahmetcan Kaplan",
          "ek_yazimlar": [
            "Kaplan"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kadroda az/hiç süre almayan veya bu turnuvayla daha az ilişkilendirilen isim; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_24_SQUAD",
            "onceki_soru_id": "Q10"
          },
          "yon": "sol"
        },
        {
          "ad": "Ferdi Kadıoğlu",
          "ascii_yazim": "Ferdi Kadioglu",
          "ek_yazimlar": [
            "Kadıoğlu"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu sorunun turnuvasıyla güçlü biçimde özdeşleşen yıldız veya kritik gol/performans; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_24_SQUAD",
            "onceki_soru_id": "Q10"
          },
          "yon": "sağ"
        },
        {
          "ad": "Merih Demiral",
          "ascii_yazim": "Merih Demiral",
          "ek_yazimlar": [
            "Demiral"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu sorunun turnuvasıyla güçlü biçimde özdeşleşen yıldız veya kritik gol/performans; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_24_SQUAD",
            "onceki_soru_id": "Q10"
          },
          "yon": "sağ"
        },
        {
          "ad": "Mert Müldür",
          "ascii_yazim": "Mert Muldur",
          "ek_yazimlar": [
            "Müldür"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_24_SQUAD",
            "onceki_soru_id": "Q10"
          },
          "yon": "sol"
        },
        {
          "ad": "Samet Akaydin",
          "ascii_yazim": "Samet Akaydin",
          "ek_yazimlar": [
            "Samet Akaydın",
            "Akaydin"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_24_SQUAD",
            "onceki_soru_id": "Q10"
          },
          "yon": "sol"
        },
        {
          "ad": "Zeki Çelik",
          "ascii_yazim": "Zeki Celik",
          "ek_yazimlar": [
            "Mehmet Zeki Çelik",
            "Çelik"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı turnuva rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_24_SQUAD",
            "onceki_soru_id": "Q10"
          },
          "yon": "sağ"
        },
        {
          "ad": "Hakan Çalhanoğlu",
          "ascii_yazim": "Hakan Calhanoglu",
          "ek_yazimlar": [
            "Çalhanoğlu"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_24_SQUAD",
            "onceki_soru_id": "Q10"
          },
          "yon": "sağ"
        },
        {
          "ad": "İsmail Yüksek",
          "ascii_yazim": "Ismail Yuksek",
          "ek_yazimlar": [
            "Yüksek"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_24_SQUAD",
            "onceki_soru_id": "Q10"
          },
          "yon": "sağ"
        },
        {
          "ad": "Kaan Ayhan",
          "ascii_yazim": "Kaan Ayhan",
          "ek_yazimlar": [
            "Ayhan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_24_SQUAD",
            "onceki_soru_id": "Q10"
          },
          "yon": "sol"
        },
        {
          "ad": "Okay Yokuşlu",
          "ascii_yazim": "Okay Yokuslu",
          "ek_yazimlar": [
            "Yokuşlu"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı turnuva rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_24_SQUAD",
            "onceki_soru_id": "Q10"
          },
          "yon": "sağ"
        },
        {
          "ad": "Orkun Kökçü",
          "ascii_yazim": "Orkun Kokcu",
          "ek_yazimlar": [
            "Kökçü"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_24_SQUAD",
            "onceki_soru_id": "Q10"
          },
          "yon": "sol"
        },
        {
          "ad": "Salih Özcan",
          "ascii_yazim": "Salih Ozcan",
          "ek_yazimlar": [
            "Özcan"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı turnuva rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_24_SQUAD",
            "onceki_soru_id": "Q10"
          },
          "yon": "sağ"
        },
        {
          "ad": "Arda Güler",
          "ascii_yazim": "Arda Guler",
          "ek_yazimlar": [
            "Güler"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu sorunun turnuvasıyla güçlü biçimde özdeşleşen yıldız veya kritik gol/performans; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_24_SQUAD",
            "onceki_soru_id": "Q10"
          },
          "yon": "sol"
        },
        {
          "ad": "Barış Alper Yılmaz",
          "ascii_yazim": "Baris Alper Yilmaz",
          "ek_yazimlar": [
            "Yılmaz"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_24_SQUAD",
            "onceki_soru_id": "Q10"
          },
          "yon": "sağ"
        },
        {
          "ad": "Bertuğ Yıldırım",
          "ascii_yazim": "Bertug Yildirim",
          "ek_yazimlar": [
            "Yıldırım"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kadroda az/hiç süre almayan veya bu turnuvayla daha az ilişkilendirilen isim; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_24_SQUAD",
            "onceki_soru_id": "Q10"
          },
          "yon": "sağ"
        },
        {
          "ad": "Cenk Tosun",
          "ascii_yazim": "Cenk Tosun",
          "ek_yazimlar": [
            "Tosun"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_24_SQUAD",
            "onceki_soru_id": "Q10"
          },
          "yon": "sağ"
        },
        {
          "ad": "İrfan Can Kahveci",
          "ascii_yazim": "Irfan Can Kahveci",
          "ek_yazimlar": [
            "Kahveci"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı turnuva rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_24_SQUAD",
            "onceki_soru_id": "Q10"
          },
          "yon": "sol"
        },
        {
          "ad": "Kenan Yıldız",
          "ascii_yazim": "Kenan Yildiz",
          "ek_yazimlar": [
            "Yıldız"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_24_SQUAD",
            "onceki_soru_id": "Q10"
          },
          "yon": "sol"
        },
        {
          "ad": "Kerem Aktürkoğlu",
          "ascii_yazim": "Kerem Akturkoglu",
          "ek_yazimlar": [
            "Muhammed Kerem Aktürkoğlu",
            "Aktürkoğlu"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı turnuva rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_24_SQUAD",
            "onceki_soru_id": "Q10"
          },
          "yon": "sol"
        },
        {
          "ad": "Semih Kılıçsoy",
          "ascii_yazim": "Semih Kilicsoy",
          "ek_yazimlar": [
            "Kılıçsoy"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kadroda az/hiç süre almayan veya bu turnuvayla daha az ilişkilendirilen isim; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_24_SQUAD",
            "onceki_soru_id": "Q10"
          },
          "yon": "sol"
        },
        {
          "ad": "Yunus Akgün",
          "ascii_yazim": "Yunus Akgun",
          "ek_yazimlar": [
            "Akgün"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı turnuva rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_24_SQUAD",
            "onceki_soru_id": "Q10"
          },
          "yon": "sağ"
        },
        {
          "ad": "Yusuf Yazıcı",
          "ascii_yazim": "Yusuf Yazici",
          "ek_yazimlar": [
            "Yazıcı"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kadroda az/hiç süre almayan veya bu turnuvayla daha az ilişkilendirilen isim; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "TFF_24_SQUAD",
            "onceki_soru_id": "Q10"
          },
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "TFF_24_SQUAD",
        "TFF_CZE24"
      ],
      "benzer_havuz_grubu": "milli-2024",
      "editor_notu": "Cevap kümesi önceki K50 kaydından taşındı; bu çalışmada tarihsel kaynak baştan taranmadı. Yeni soru kimliği eski yayını değiştirmez.",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-09",
      "konu": "Kupa / şampiyonlar",
      "soru": "Türkiye Kupası’nı müzesine götürmüş bir takım söyle.",
      "sinirlar": "1962-63’ten 2025-26 sonuna kadar Türkiye Kupası şampiyonları. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 16,
      "cevaplar": [
        {
          "ad": "Galatasaray",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Galatasaray"
          },
          "ascii_yazim": "Galatasaray",
          "ek_yazimlar": [
            "GS"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Beşiktaş",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Beşiktaş"
          },
          "ascii_yazim": "Besiktas",
          "ek_yazimlar": [
            "BJK"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Trabzonspor",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Trabzonspor"
          },
          "ascii_yazim": "Trabzonspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Fenerbahçe",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Fenerbahçe"
          },
          "ascii_yazim": "Fenerbahce",
          "ek_yazimlar": [
            "FB"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Altay",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Altay"
          },
          "ascii_yazim": "Altay",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Gençlerbirliği",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Gençlerbirliği"
          },
          "ascii_yazim": "Genclerbirligi",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "MKE Ankaragücü",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "MKE Ankaragücü"
          },
          "ascii_yazim": "MKE Ankaragucu",
          "ek_yazimlar": [
            "Ankaragücü"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Göztepe",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Göztepe"
          },
          "ascii_yazim": "Goztepe",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Kocaelispor",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Kocaelispor"
          },
          "ascii_yazim": "Kocaelispor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Bursaspor",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Bursaspor"
          },
          "ascii_yazim": "Bursaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Eskişehirspor",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Eskişehirspor"
          },
          "ascii_yazim": "Eskisehirspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Akhisarspor",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Akhisarspor"
          },
          "ascii_yazim": "Akhisarspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Kayserispor",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Kayserispor"
          },
          "ascii_yazim": "Kayserispor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Konyaspor",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Konyaspor"
          },
          "ascii_yazim": "Konyaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Sakaryaspor",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Sakaryaspor"
          },
          "ascii_yazim": "Sakaryaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Sivasspor",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Sivasspor"
          },
          "ascii_yazim": "Sivasspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "cup"
      ],
      "benzer_havuz_grubu": "turkiye-kupasi",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-10",
      "konu": "Kupa / finaller",
      "soru": "Türkiye Kupası finalinde oynamış bir takım yaz. Kupayı alması şart değil.",
      "sinirlar": "1962-63 ile 2025-26 arasındaki final eşleşmeleri; çift maçlı final tek katılımdır. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 24,
      "cevaplar": [
        {
          "ad": "Galatasaray",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Galatasaray"
          },
          "ascii_yazim": "Galatasaray",
          "ek_yazimlar": [
            "GS"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Beşiktaş",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Beşiktaş"
          },
          "ascii_yazim": "Besiktas",
          "ek_yazimlar": [
            "BJK"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Trabzonspor",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Trabzonspor"
          },
          "ascii_yazim": "Trabzonspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Fenerbahçe",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Fenerbahçe"
          },
          "ascii_yazim": "Fenerbahce",
          "ek_yazimlar": [
            "FB"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Altay",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Altay"
          },
          "ascii_yazim": "Altay",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Gençlerbirliği",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Gençlerbirliği"
          },
          "ascii_yazim": "Genclerbirligi",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "MKE Ankaragücü",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "MKE Ankaragücü"
          },
          "ascii_yazim": "MKE Ankaragucu",
          "ek_yazimlar": [
            "Ankaragücü"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Göztepe",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Göztepe"
          },
          "ascii_yazim": "Goztepe",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Kocaelispor",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Kocaelispor"
          },
          "ascii_yazim": "Kocaelispor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Bursaspor",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Bursaspor"
          },
          "ascii_yazim": "Bursaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Eskişehirspor",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Eskişehirspor"
          },
          "ascii_yazim": "Eskisehirspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Akhisarspor",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Akhisarspor"
          },
          "ascii_yazim": "Akhisarspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Kayserispor",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Kayserispor"
          },
          "ascii_yazim": "Kayserispor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Konyaspor",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Konyaspor"
          },
          "ascii_yazim": "Konyaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Sakaryaspor",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Sakaryaspor"
          },
          "ascii_yazim": "Sakaryaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Sivasspor",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Sivasspor"
          },
          "ascii_yazim": "Sivasspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "İstanbul Başakşehir",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "İstanbul Başakşehir"
          },
          "ascii_yazim": "Istanbul Basaksehir",
          "ek_yazimlar": [
            "Başakşehir",
            "İstanbul BB",
            "İBB"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Antalyaspor",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Antalyaspor"
          },
          "ascii_yazim": "Antalyaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Alanyaspor",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Alanyaspor"
          },
          "ascii_yazim": "Alanyaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Boluspor",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Boluspor"
          },
          "ascii_yazim": "Boluspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Adana Demirspor",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Adana Demirspor"
          },
          "ascii_yazim": "Adana Demirspor",
          "ek_yazimlar": [
            "Adana Demir"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Kayseri Erciyesspor",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Kayseri Erciyesspor"
          },
          "ascii_yazim": "Kayseri Erciyesspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Mersin İdman Yurdu",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Mersin İdman Yurdu"
          },
          "ascii_yazim": "Mersin Idman Yurdu",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Samsunspor",
          "kanit": {
            "kaynak": "cup",
            "kaynak_adi": "Samsunspor"
          },
          "ascii_yazim": "Samsunspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "cup"
      ],
      "benzer_havuz_grubu": "turkiye-kupasi",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-11",
      "konu": "Süper Kupa / geçmiş",
      "soru": "1966-2025 arasında Süper Kupa ya da Cumhurbaşkanlığı Kupası maçına çıkmış bir takım söyle.",
      "sinirlar": "Süper Kupa ve eski Cumhurbaşkanlığı Kupası; 1981’deki adı Devlet Başkanlığı Kupası. 2000 Atatürk Kupası hariç. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 18,
      "cevaplar": [
        {
          "ad": "Galatasaray",
          "kanit": {
            "kaynak": "super",
            "kaynak_adi": "Galatasaray"
          },
          "ascii_yazim": "Galatasaray",
          "ek_yazimlar": [
            "GS"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Beşiktaş",
          "kanit": {
            "kaynak": "super",
            "kaynak_adi": "Beşiktaş"
          },
          "ascii_yazim": "Besiktas",
          "ek_yazimlar": [
            "BJK"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Fenerbahçe",
          "kanit": {
            "kaynak": "super",
            "kaynak_adi": "Fenerbahçe"
          },
          "ascii_yazim": "Fenerbahce",
          "ek_yazimlar": [
            "FB"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Trabzonspor",
          "kanit": {
            "kaynak": "super",
            "kaynak_adi": "Trabzonspor"
          },
          "ascii_yazim": "Trabzonspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Akhisarspor",
          "kanit": {
            "kaynak": "super",
            "kaynak_adi": "Akhisarspor"
          },
          "ascii_yazim": "Akhisarspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "MKE Ankaragücü",
          "kanit": {
            "kaynak": "super",
            "kaynak_adi": "MKE Ankaragücü"
          },
          "ascii_yazim": "MKE Ankaragucu",
          "ek_yazimlar": [
            "Ankaragücü"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Göztepe",
          "kanit": {
            "kaynak": "super",
            "kaynak_adi": "Göztepe"
          },
          "ascii_yazim": "Goztepe",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Eskişehirspor",
          "kanit": {
            "kaynak": "super",
            "kaynak_adi": "Eskişehirspor"
          },
          "ascii_yazim": "Eskisehirspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Konyaspor",
          "kanit": {
            "kaynak": "super",
            "kaynak_adi": "Konyaspor"
          },
          "ascii_yazim": "Konyaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Bursaspor",
          "kanit": {
            "kaynak": "super",
            "kaynak_adi": "Bursaspor"
          },
          "ascii_yazim": "Bursaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Altay",
          "kanit": {
            "kaynak": "super",
            "kaynak_adi": "Altay"
          },
          "ascii_yazim": "Altay",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Antalyaspor",
          "kanit": {
            "kaynak": "super",
            "kaynak_adi": "Antalyaspor"
          },
          "ascii_yazim": "Antalyaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Gençlerbirliği",
          "kanit": {
            "kaynak": "super",
            "kaynak_adi": "Gençlerbirliği"
          },
          "ascii_yazim": "Genclerbirligi",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "İstanbul Başakşehir",
          "kanit": {
            "kaynak": "super",
            "kaynak_adi": "İstanbul Başakşehir"
          },
          "ascii_yazim": "Istanbul Basaksehir",
          "ek_yazimlar": [
            "Başakşehir",
            "İstanbul BB",
            "İBB"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Kayserispor",
          "kanit": {
            "kaynak": "super",
            "kaynak_adi": "Kayserispor"
          },
          "ascii_yazim": "Kayserispor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Kocaelispor",
          "kanit": {
            "kaynak": "super",
            "kaynak_adi": "Kocaelispor"
          },
          "ascii_yazim": "Kocaelispor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Sakaryaspor",
          "kanit": {
            "kaynak": "super",
            "kaynak_adi": "Sakaryaspor"
          },
          "ascii_yazim": "Sakaryaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Sivasspor",
          "kanit": {
            "kaynak": "super",
            "kaynak_adi": "Sivasspor"
          },
          "ascii_yazim": "Sivasspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "super"
      ],
      "benzer_havuz_grubu": "super-kupa",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-12",
      "konu": "Lig / 100 gol",
      "soru": "Süper Lig’de 100 gol barajına ulaşmış bir futbolcu yaz.",
      "sinirlar": "1959’dan beri Süper Lig’de en az 100 gol; kupalar hariç. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 35,
      "cevaplar": [
        {
          "ad": "Hakan Şükür",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Hakan Şükür",
            "esik": 100
          },
          "ascii_yazim": "Hakan Sukur",
          "ek_yazimlar": [
            "Şükür"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Tanju Çolak",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Tanju Çolak",
            "esik": 100
          },
          "ascii_yazim": "Tanju Colak",
          "ek_yazimlar": [
            "Çolak"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Hami Mandıralı",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Hami Mandıralı",
            "esik": 100
          },
          "ascii_yazim": "Hami Mandirali",
          "ek_yazimlar": [
            "Mandıralı"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Metin Oktay",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Metin Oktay",
            "esik": 100
          },
          "ascii_yazim": "Metin Oktay",
          "ek_yazimlar": [
            "Oktay"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Aykut Kocaman",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Aykut Kocaman",
            "esik": 100
          },
          "ascii_yazim": "Aykut Kocaman",
          "ek_yazimlar": [
            "Kocaman"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Feyyaz Uçar",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Feyyaz Uçar",
            "esik": 100
          },
          "ascii_yazim": "Feyyaz Ucar",
          "ek_yazimlar": [
            "Uçar"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Burak Yılmaz",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Burak Yılmaz",
            "esik": 100
          },
          "ascii_yazim": "Burak Yilmaz",
          "ek_yazimlar": [
            "Yılmaz"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Serkan Aykut",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Serkan Aykut",
            "esik": 100
          },
          "ascii_yazim": "Serkan Aykut",
          "ek_yazimlar": [
            "Aykut"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Umut Bulut",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Umut Bulut",
            "esik": 100
          },
          "ascii_yazim": "Umut Bulut",
          "ek_yazimlar": [
            "Bulut"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Fevzi Zemzem",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Fevzi Zemzem",
            "esik": 100
          },
          "ascii_yazim": "Fevzi Zemzem",
          "ek_yazimlar": [
            "Zemzem"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Necati Ateş",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Necati Ateş",
            "esik": 100
          },
          "ascii_yazim": "Necati Ates",
          "ek_yazimlar": [
            "Ateş"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Cenk İşler",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Cenk İşler",
            "esik": 100
          },
          "ascii_yazim": "Cenk Isler",
          "ek_yazimlar": [
            "İşler"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Alex de Souza",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Alex de Souza",
            "esik": 100
          },
          "ascii_yazim": "Alex de Souza",
          "ek_yazimlar": [
            "Alex",
            "Souza"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Fikri Elma",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Fikri Elma",
            "esik": 100
          },
          "ascii_yazim": "Fikri Elma",
          "ek_yazimlar": [
            "Elma"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ümit Karan",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Ümit Karan",
            "esik": 100
          },
          "ascii_yazim": "Umit Karan",
          "ek_yazimlar": [
            "Karan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Saffet Sancaklı",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Saffet Sancaklı",
            "esik": 100
          },
          "ascii_yazim": "Saffet Sancakli",
          "ek_yazimlar": [
            "Sancaklı"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Fatih Tekke",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Fatih Tekke",
            "esik": 100
          },
          "ascii_yazim": "Fatih Tekke",
          "ek_yazimlar": [
            "Tekke"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Mehmet Özdilek",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Mehmet Özdilek",
            "esik": 100
          },
          "ascii_yazim": "Mehmet Ozdilek",
          "ek_yazimlar": [
            "Özdilek"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Elvir Bolić",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Elvir Bolić",
            "esik": 100
          },
          "ascii_yazim": "Elvir Bolic",
          "ek_yazimlar": [
            "Bolić"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Ertan Adatepe",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Ertan Adatepe",
            "esik": 100
          },
          "ascii_yazim": "Ertan Adatepe",
          "ek_yazimlar": [
            "Adatepe"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ertuğrul Sağlam",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Ertuğrul Sağlam",
            "esik": 100
          },
          "ascii_yazim": "Ertugrul Saglam",
          "ek_yazimlar": [
            "Sağlam"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Mustafa Denizli",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Mustafa Denizli",
            "esik": 100
          },
          "ascii_yazim": "Mustafa Denizli",
          "ek_yazimlar": [
            "Denizli"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Oktay Derelioğlu",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Oktay Derelioğlu",
            "esik": 100
          },
          "ascii_yazim": "Oktay Derelioglu",
          "ek_yazimlar": [
            "Derelioğlu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Cemil Turan",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Cemil Turan",
            "esik": 100
          },
          "ascii_yazim": "Cemil Turan",
          "ek_yazimlar": [
            "Turan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Halil İbrahim Eren",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Halil İbrahim Eren",
            "esik": 100
          },
          "ascii_yazim": "Halil Ibrahim Eren",
          "ek_yazimlar": [
            "Eren"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Osman Arpacıoğlu",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Osman Arpacıoğlu",
            "esik": 100
          },
          "ascii_yazim": "Osman Arpacioglu",
          "ek_yazimlar": [
            "Arpacıoğlu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Cenk Tosun",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Cenk Tosun",
            "esik": 100
          },
          "ascii_yazim": "Cenk Tosun",
          "ek_yazimlar": [
            "Tosun"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Mert Nobre",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Mert Nobre",
            "esik": 100
          },
          "ascii_yazim": "Mert Nobre",
          "ek_yazimlar": [
            "Nobre"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Zafer Tüzün",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Zafer Tüzün",
            "esik": 100
          },
          "ascii_yazim": "Zafer Tuzun",
          "ek_yazimlar": [
            "Tüzün"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Ogün Altıparmak",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Ogün Altıparmak",
            "esik": 100
          },
          "ascii_yazim": "Ogun Altiparmak",
          "ek_yazimlar": [
            "Altıparmak"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Sergen Yalçın",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Sergen Yalçın",
            "esik": 100
          },
          "ascii_yazim": "Sergen Yalcin",
          "ek_yazimlar": [
            "Yalçın"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Arif Erdem",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Arif Erdem",
            "esik": 100
          },
          "ascii_yazim": "Arif Erdem",
          "ek_yazimlar": [
            "Erdem"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Gökmen Özdenak",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Gökmen Özdenak",
            "esik": 100
          },
          "ascii_yazim": "Gokmen Ozdenak",
          "ek_yazimlar": [
            "Özdenak"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Edin Višća",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Edin Višća",
            "esik": 100
          },
          "ascii_yazim": "Edin Visca",
          "ek_yazimlar": [
            "Visca",
            "Višća"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Gökhan Ünal",
          "kanit": {
            "kaynak": "goals",
            "kaynak_adi": "Gökhan Ünal",
            "esik": 100
          },
          "ascii_yazim": "Gokhan Unal",
          "ek_yazimlar": [
            "Ünal"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "goals"
      ],
      "benzer_havuz_grubu": "lig-100-gol",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-13",
      "konu": "Millî takım / tecrübe",
      "soru": "25 Haziran 2026’ya kadar Türkiye A Millî Takımı’nda en az 50 maça çıkan bir futbolcu söyle.",
      "sinirlar": "RSSSF’nin 25 Haziran 2026 tarihli son maça kadar saydığı A millî maçlar. Genç millî takımlar dahil değil. Bu sorunun özel bitiş tarihi 25 Haziran 2026’dır.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 38,
      "cevaplar": [
        {
          "ad": "Rüştü Reçber",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Rüştü Reçber"
          },
          "ascii_yazim": "Rustu Recber",
          "ek_yazimlar": [
            "Reçber"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Hakan Şükür",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Hakan Şükür"
          },
          "ascii_yazim": "Hakan Sukur",
          "ek_yazimlar": [
            "Şükür"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Hakan Çalhanoğlu",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Hakan Çalhanoğlu"
          },
          "ascii_yazim": "Hakan Calhanoglu",
          "ek_yazimlar": [
            "Çalhanoğlu"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Bülent Korkmaz",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Bülent Korkmaz"
          },
          "ascii_yazim": "Bulent Korkmaz",
          "ek_yazimlar": [
            "Korkmaz"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Emre Belözoğlu",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Emre Belözoğlu"
          },
          "ascii_yazim": "Emre Belozoglu",
          "ek_yazimlar": [
            "Belözoğlu"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Arda Turan",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Arda Turan"
          },
          "ascii_yazim": "Arda Turan",
          "ek_yazimlar": [
            "Turan"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Tugay Kerimoğlu",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Tugay Kerimoğlu"
          },
          "ascii_yazim": "Tugay Kerimoglu",
          "ek_yazimlar": [
            "Kerimoğlu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Alpay Özalan",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Alpay Özalan"
          },
          "ascii_yazim": "Alpay Ozalan",
          "ek_yazimlar": [
            "Alpay",
            "Özalan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Hamit Altıntop",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Hamit Altıntop"
          },
          "ascii_yazim": "Hamit Altintop",
          "ek_yazimlar": [
            "Altıntop"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Mehmet Topal",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Mehmet Topal"
          },
          "ascii_yazim": "Mehmet Topal",
          "ek_yazimlar": [
            "Topal"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Tuncay Şanlı",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Tuncay Şanlı"
          },
          "ascii_yazim": "Tuncay Sanli",
          "ek_yazimlar": [
            "Şanlı"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Burak Yılmaz",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Burak Yılmaz"
          },
          "ascii_yazim": "Burak Yilmaz",
          "ek_yazimlar": [
            "Yılmaz"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ogün Temizkanoğlu",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Ogün Temizkanoğlu"
          },
          "ascii_yazim": "Ogun Temizkanoglu",
          "ek_yazimlar": [
            "Temizkanoğlu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Kaan Ayhan",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Kaan Ayhan"
          },
          "ascii_yazim": "Kaan Ayhan",
          "ek_yazimlar": [
            "Ayhan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Abdullah Ercan",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Abdullah Ercan"
          },
          "ascii_yazim": "Abdullah Ercan",
          "ek_yazimlar": [
            "Ercan"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Oğuz Çetin",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Oğuz Çetin"
          },
          "ascii_yazim": "Oguz Cetin",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Nihat Kahveci",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Nihat Kahveci"
          },
          "ascii_yazim": "Nihat Kahveci",
          "ek_yazimlar": [
            "Kahveci"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Gökhan Gönül",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Gökhan Gönül"
          },
          "ascii_yazim": "Gokhan Gonul",
          "ek_yazimlar": [
            "Gönül"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ozan Tufan",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Ozan Tufan"
          },
          "ascii_yazim": "Ozan Tufan",
          "ek_yazimlar": [
            "Tufan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Merih Demiral",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Merih Demiral"
          },
          "ascii_yazim": "Merih Demiral",
          "ek_yazimlar": [
            "Demiral"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Caner Erkin",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Caner Erkin"
          },
          "ascii_yazim": "Caner Erkin",
          "ek_yazimlar": [
            "Erkin"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Fatih Akyel",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Fatih Akyel"
          },
          "ascii_yazim": "Fatih Akyel",
          "ek_yazimlar": [
            "Akyel"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Zeki Çelik",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Zeki Çelik"
          },
          "ascii_yazim": "Zeki Celik",
          "ek_yazimlar": [
            "Çelik"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Volkan Demirel",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Volkan Demirel"
          },
          "ascii_yazim": "Volkan Demirel",
          "ek_yazimlar": [
            "Demirel"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Selçuk İnan",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Selçuk İnan"
          },
          "ascii_yazim": "Selcuk Inan",
          "ek_yazimlar": [
            "İnan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Çağlar Söyüncü",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Çağlar Söyüncü"
          },
          "ascii_yazim": "Caglar Soyuncu",
          "ek_yazimlar": [
            "Söyüncü"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Arif Erdem",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Arif Erdem"
          },
          "ascii_yazim": "Arif Erdem",
          "ek_yazimlar": [
            "Erdem"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Servet Çetin",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Servet Çetin"
          },
          "ascii_yazim": "Servet Cetin",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Okan Buruk",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Okan Buruk"
          },
          "ascii_yazim": "Okan Buruk",
          "ek_yazimlar": [
            "Buruk"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Recep Çetin",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Recep Çetin"
          },
          "ascii_yazim": "Recep Cetin",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Kerem Aktürkoğlu",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Kerem Aktürkoğlu"
          },
          "ascii_yazim": "Kerem Akturkoglu",
          "ek_yazimlar": [
            "Aktürkoğlu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Orkun Kökçü",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Orkun Kökçü"
          },
          "ascii_yazim": "Orkun Kokcu",
          "ek_yazimlar": [
            "Kökçü"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Cenk Tosun",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Cenk Tosun"
          },
          "ascii_yazim": "Cenk Tosun",
          "ek_yazimlar": [
            "Tosun"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Nuri Şahin",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Nuri Şahin"
          },
          "ascii_yazim": "Nuri Sahin",
          "ek_yazimlar": [
            "Şahin"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Fatih Terim",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Fatih Terim"
          },
          "ascii_yazim": "Fatih Terim",
          "ek_yazimlar": [
            "Terim"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Cengiz Ünder",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Cengiz Ünder"
          },
          "ascii_yazim": "Cengiz Under",
          "ek_yazimlar": [
            "Ünder"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Hakan Balta",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Hakan Balta"
          },
          "ascii_yazim": "Hakan Balta",
          "ek_yazimlar": [
            "Balta"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Gökdeniz Karadeniz",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Gökdeniz Karadeniz"
          },
          "ascii_yazim": "Gokdeniz Karadeniz",
          "ek_yazimlar": [
            "Karadeniz"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "caps"
      ],
      "benzer_havuz_grubu": "milli-rekor",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-14",
      "konu": "Millî takım / golcüler",
      "soru": "Türkiye A Millî Takımı’nda en az 10 gol atan bir isim yaz. 25 Haziran 2026’ya kadar.",
      "sinirlar": "RSSSF’nin son dahil ettiği maç 25 Haziran 2026; yalnız erkek A millî maçları. Bu sorunun özel bitiş tarihi 25 Haziran 2026’dır.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 16,
      "cevaplar": [
        {
          "ad": "Hakan Şükür",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Hakan Şükür"
          },
          "ascii_yazim": "Hakan Sukur",
          "ek_yazimlar": [
            "Şükür"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Burak Yılmaz",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Burak Yılmaz"
          },
          "ascii_yazim": "Burak Yilmaz",
          "ek_yazimlar": [
            "Yılmaz"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Hakan Çalhanoğlu",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Hakan Çalhanoğlu"
          },
          "ascii_yazim": "Hakan Calhanoglu",
          "ek_yazimlar": [
            "Çalhanoğlu"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Tuncay Şanlı",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Tuncay Şanlı"
          },
          "ascii_yazim": "Tuncay Sanli",
          "ek_yazimlar": [
            "Şanlı"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Lefter Küçükandonyadis",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Lefter Küçükandonyadis"
          },
          "ascii_yazim": "Lefter Kucukandonyadis",
          "ek_yazimlar": [
            "Lefter",
            "Küçükandonyadis"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Cenk Tosun",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Cenk Tosun"
          },
          "ascii_yazim": "Cenk Tosun",
          "ek_yazimlar": [
            "Tosun"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Cemil Turan",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Cemil Turan"
          },
          "ascii_yazim": "Cemil Turan",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Metin Oktay",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Metin Oktay"
          },
          "ascii_yazim": "Metin Oktay",
          "ek_yazimlar": [
            "Oktay"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Nihat Kahveci",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Nihat Kahveci"
          },
          "ascii_yazim": "Nihat Kahveci",
          "ek_yazimlar": [
            "Kahveci"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Arda Turan",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Arda Turan"
          },
          "ascii_yazim": "Arda Turan",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Kerem Aktürkoğlu",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Kerem Aktürkoğlu"
          },
          "ascii_yazim": "Kerem Akturkoglu",
          "ek_yazimlar": [
            "Aktürkoğlu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Zeki Rıza Sporel",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Zeki Rıza Sporel"
          },
          "ascii_yazim": "Zeki Riza Sporel",
          "ek_yazimlar": [
            "Sporel"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Cengiz Ünder",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Cengiz Ünder"
          },
          "ascii_yazim": "Cengiz Under",
          "ek_yazimlar": [
            "Ünder"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Arif Erdem",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Arif Erdem"
          },
          "ascii_yazim": "Arif Erdem",
          "ek_yazimlar": [
            "Erdem"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ertuğrul Sağlam",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Ertuğrul Sağlam"
          },
          "ascii_yazim": "Ertugrul Saglam",
          "ek_yazimlar": [
            "Sağlam"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Umut Bulut",
          "kanit": {
            "kaynak": "caps",
            "kaynak_adi": "Umut Bulut"
          },
          "ascii_yazim": "Umut Bulut",
          "ek_yazimlar": [
            "Bulut"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "caps"
      ],
      "benzer_havuz_grubu": "milli-rekor",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-15",
      "konu": "Lig / gol kralları ve kulüpler",
      "soru": "Süper Lig’den bir gol kralı çıkarmış takım söyle.",
      "sinirlar": "1959 ile 2025-26 arasında gol kralının o sezon ligde oynadığı kulüpler; ortak krallar dahil. Diagne’nin 2018-19’daki iki takımı da kabul edilir. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 20,
      "cevaplar": [
        {
          "ad": "Galatasaray",
          "kanit": {
            "kaynak": "scorerclubs",
            "kaynak_adi": "Galatasaray"
          },
          "ascii_yazim": "Galatasaray",
          "ek_yazimlar": [
            "GS"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Fenerbahçe",
          "kanit": {
            "kaynak": "scorerclubs",
            "kaynak_adi": "Fenerbahçe"
          },
          "ascii_yazim": "Fenerbahce",
          "ek_yazimlar": [
            "FB"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Trabzonspor",
          "kanit": {
            "kaynak": "scorerclubs",
            "kaynak_adi": "Trabzonspor"
          },
          "ascii_yazim": "Trabzonspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Beşiktaş",
          "kanit": {
            "kaynak": "scorerclubs",
            "kaynak_adi": "Beşiktaş"
          },
          "ascii_yazim": "Besiktas",
          "ek_yazimlar": [
            "BJK"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Bursaspor",
          "kanit": {
            "kaynak": "scorerclubs",
            "kaynak_adi": "Bursaspor"
          },
          "ascii_yazim": "Bursaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Eskişehirspor",
          "kanit": {
            "kaynak": "scorerclubs",
            "kaynak_adi": "Eskişehirspor"
          },
          "ascii_yazim": "Eskisehirspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "MKE Ankaragücü",
          "kanit": {
            "kaynak": "scorerclubs",
            "kaynak_adi": "MKE Ankaragücü"
          },
          "ascii_yazim": "MKE Ankaragucu",
          "ek_yazimlar": [
            "Ankaragücü"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Samsunspor",
          "kanit": {
            "kaynak": "scorerclubs",
            "kaynak_adi": "Samsunspor"
          },
          "ascii_yazim": "Samsunspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Kayserispor",
          "kanit": {
            "kaynak": "scorerclubs",
            "kaynak_adi": "Kayserispor"
          },
          "ascii_yazim": "Kayserispor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Adanaspor",
          "kanit": {
            "kaynak": "scorerclubs",
            "kaynak_adi": "Adanaspor"
          },
          "ascii_yazim": "Adanaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Kasımpaşa",
          "kanit": {
            "kaynak": "scorerclubs",
            "kaynak_adi": "Kasımpaşa"
          },
          "ascii_yazim": "Kasimpasa",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Ankara Demirspor",
          "kanit": {
            "kaynak": "scorerclubs",
            "kaynak_adi": "Ankara Demirspor"
          },
          "ascii_yazim": "Ankara Demirspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Göztepe",
          "kanit": {
            "kaynak": "scorerclubs",
            "kaynak_adi": "Göztepe"
          },
          "ascii_yazim": "Goztepe",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Altay",
          "kanit": {
            "kaynak": "scorerclubs",
            "kaynak_adi": "Altay"
          },
          "ascii_yazim": "Altay",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Sakaryaspor",
          "kanit": {
            "kaynak": "scorerclubs",
            "kaynak_adi": "Sakaryaspor"
          },
          "ascii_yazim": "Sakaryaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Konyaspor",
          "kanit": {
            "kaynak": "scorerclubs",
            "kaynak_adi": "Konyaspor"
          },
          "ascii_yazim": "Konyaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Sivasspor",
          "kanit": {
            "kaynak": "scorerclubs",
            "kaynak_adi": "Sivasspor"
          },
          "ascii_yazim": "Sivasspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Alanyaspor",
          "kanit": {
            "kaynak": "scorerclubs",
            "kaynak_adi": "Alanyaspor"
          },
          "ascii_yazim": "Alanyaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Hatayspor",
          "kanit": {
            "kaynak": "scorerclubs",
            "kaynak_adi": "Hatayspor"
          },
          "ascii_yazim": "Hatayspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "İstanbul Başakşehir",
          "kanit": {
            "kaynak": "scorerclubs",
            "kaynak_adi": "İstanbul Başakşehir"
          },
          "ascii_yazim": "Istanbul Basaksehir",
          "ek_yazimlar": [
            "Başakşehir",
            "İstanbul BB",
            "İBB"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "scorerclubs"
      ],
      "benzer_havuz_grubu": "gol-krallari",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-16",
      "konu": "Millî takım / turnuva rakipleri",
      "soru": "Türkiye’nin Dünya Kupası ya da Avrupa Şampiyonası finallerinde karşılaştığı bir millî takım söyle.",
      "sinirlar": "1954 ve 2002 Dünya Kupaları; 1996-2024 Avrupa Şampiyonaları. Elemeler dahil değil. Batı Almanya tarihsel adıyla ayrı kabul edilir. 2026 Dünya Kupası bu sorunun kapsamında değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "millî takım",
      "cevap_sayisi": 21,
      "cevaplar": [
        {
          "ad": "Avusturya",
          "kanit": {
            "kaynak": "euro",
            "kaynak_adi": "Avusturya"
          },
          "ascii_yazim": "Avusturya",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Belçika",
          "kanit": {
            "kaynak": "euro",
            "kaynak_adi": "Belçika"
          },
          "ascii_yazim": "Belcika",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Hırvatistan",
          "kanit": {
            "kaynak": "euro",
            "kaynak_adi": "Hırvatistan"
          },
          "ascii_yazim": "Hirvatistan",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Çekya",
          "kanit": {
            "kaynak": "euro",
            "kaynak_adi": "Çekya"
          },
          "ascii_yazim": "Cekya",
          "ek_yazimlar": [
            "Çek Cumhuriyeti",
            "Czech Republic",
            "Czechia"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Danimarka",
          "kanit": {
            "kaynak": "euro",
            "kaynak_adi": "Danimarka"
          },
          "ascii_yazim": "Danimarka",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Gürcistan",
          "kanit": {
            "kaynak": "euro",
            "kaynak_adi": "Gürcistan"
          },
          "ascii_yazim": "Gurcistan",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Almanya",
          "kanit": {
            "kaynak": "euro",
            "kaynak_adi": "Almanya"
          },
          "ascii_yazim": "Almanya",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "İtalya",
          "kanit": {
            "kaynak": "euro",
            "kaynak_adi": "İtalya"
          },
          "ascii_yazim": "Italya",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Hollanda",
          "kanit": {
            "kaynak": "euro",
            "kaynak_adi": "Hollanda"
          },
          "ascii_yazim": "Hollanda",
          "ek_yazimlar": [
            "Netherlands"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Portekiz",
          "kanit": {
            "kaynak": "euro",
            "kaynak_adi": "Portekiz"
          },
          "ascii_yazim": "Portekiz",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "İspanya",
          "kanit": {
            "kaynak": "euro",
            "kaynak_adi": "İspanya"
          },
          "ascii_yazim": "Ispanya",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "İsveç",
          "kanit": {
            "kaynak": "euro",
            "kaynak_adi": "İsveç"
          },
          "ascii_yazim": "Isvec",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "İsviçre",
          "kanit": {
            "kaynak": "euro",
            "kaynak_adi": "İsviçre"
          },
          "ascii_yazim": "Isvicre",
          "ek_yazimlar": [
            "Switzerland"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Galler",
          "kanit": {
            "kaynak": "euro",
            "kaynak_adi": "Galler"
          },
          "ascii_yazim": "Galler",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Brezilya",
          "kanit": {
            "kaynak": "DFB_02",
            "kaynak_adi": "Brezilya"
          },
          "ascii_yazim": "Brezilya",
          "ek_yazimlar": [
            "Brazil"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Çin",
          "kanit": {
            "kaynak": "DFB_02",
            "kaynak_adi": "Çin"
          },
          "ascii_yazim": "Cin",
          "ek_yazimlar": [
            "Çin Halk Cumhuriyeti"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Kosta Rika",
          "kanit": {
            "kaynak": "DFB_02",
            "kaynak_adi": "Kosta Rika"
          },
          "ascii_yazim": "Kosta Rika",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Japonya",
          "kanit": {
            "kaynak": "DFB_02",
            "kaynak_adi": "Japonya"
          },
          "ascii_yazim": "Japonya",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Senegal",
          "kanit": {
            "kaynak": "DFB_02",
            "kaynak_adi": "Senegal"
          },
          "ascii_yazim": "Senegal",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Güney Kore",
          "kanit": {
            "kaynak": "DFB_02",
            "kaynak_adi": "Güney Kore"
          },
          "ascii_yazim": "Guney Kore",
          "ek_yazimlar": [
            "Kore Cumhuriyeti"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Batı Almanya",
          "kanit": {
            "kaynak": "ints",
            "tarih": "1954-06-17",
            "skor": "4-1"
          },
          "ascii_yazim": "Bati Almanya",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "euro",
        "DFB_02",
        "ints"
      ],
      "benzer_havuz_grubu": "milli-rakip",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-17",
      "konu": "Millî takım / elemeler",
      "soru": "Dünya Kupası elemelerinde Türkiye’nin karşısına çıkmış bir millî takım yaz.",
      "sinirlar": "Arşivde World Cup Qualifying olarak işaretli, 1 Haziran 2026 öncesinde oynanan A millî maçlar. Final turnuvaları ve hazırlık maçları dahil değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "millî takım",
      "cevap_sayisi": 44,
      "cevaplar": [
        {
          "ad": "Suriye",
          "kanit": {
            "kaynak": "ints",
            "mac": "33 20.11.1949 Ankara Turkey-Syria 7-0 World Cup Qualifying"
          },
          "ascii_yazim": "Suriye",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "İspanya",
          "kanit": {
            "kaynak": "ints",
            "mac": "45 06.01.1954 Madrid Spain-Turkey 4-1 World Cup Qualifying"
          },
          "ascii_yazim": "Ispanya",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Norveç",
          "kanit": {
            "kaynak": "ints",
            "mac": "72 01.06.1961 Oslo Norway-Turkey 0-1 World Cup Qualifying"
          },
          "ascii_yazim": "Norvec",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Sovyetler Birliği",
          "kanit": {
            "kaynak": "ints",
            "mac": "73 18.06.1961 Moskva Soviet Union-Turkey 1-0 World Cup Qualifying"
          },
          "ascii_yazim": "Sovyetler Birligi",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Portekiz",
          "kanit": {
            "kaynak": "ints",
            "mac": "92 24.01.1965 Lisboa Portugal-Turkey 5-1 World Cup Qualifying"
          },
          "ascii_yazim": "Portekiz",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Romanya",
          "kanit": {
            "kaynak": "ints",
            "mac": "94 02.05.1965 Bucuresti Romania-Turkey 3-0 World Cup Qualifying"
          },
          "ascii_yazim": "Romanya",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Çekoslovakya",
          "kanit": {
            "kaynak": "ints",
            "mac": "98 09.10.1965 Istanbul Turkey-Czechoslovakia 0-6 World Cup Qualifying"
          },
          "ascii_yazim": "Cekoslovakya",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Kuzey İrlanda",
          "kanit": {
            "kaynak": "ints",
            "mac": "117 23.10.1968 Belfast Northern Ireland-Turkey 4-1 World Cup Qualifying"
          },
          "ascii_yazim": "Kuzey Irlanda",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Lüksemburg",
          "kanit": {
            "kaynak": "ints",
            "mac": "134 22.10.1972 Esch Luxembourg-Turkey 2-0 World Cup Qualifying"
          },
          "ascii_yazim": "Luksemburg",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "İtalya",
          "kanit": {
            "kaynak": "ints",
            "mac": "136 13.01.1973 Napoli Italy-Turkey 0-0 World Cup Qualifying"
          },
          "ascii_yazim": "Italya",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "İsviçre",
          "kanit": {
            "kaynak": "ints",
            "mac": "140 09.05.1973 Basel Switzerland-Turkey 0-0 World Cup Qualifying"
          },
          "ascii_yazim": "Isvicre",
          "ek_yazimlar": [
            "Switzerland"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Malta",
          "kanit": {
            "kaynak": "ints",
            "mac": "160 31.10.1976 Izmir Turkey-Malta 4-0 World Cup Qualifying"
          },
          "ascii_yazim": "Malta",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Doğu Almanya",
          "kanit": {
            "kaynak": "ints",
            "mac": "161 17.11.1976 Dresden East Germany-Turkey 1-1 World Cup Qualifying"
          },
          "ascii_yazim": "Dogu Almanya",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Avusturya",
          "kanit": {
            "kaynak": "ints",
            "mac": "165 17.04.1977 Wien Austria-Turkey 1-0 World Cup Qualifying"
          },
          "ascii_yazim": "Avusturya",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "İzlanda",
          "kanit": {
            "kaynak": "ints",
            "mac": "182 24.09.1980 Izmir Turkey-Iceland 1-3 World Cup Qualifying"
          },
          "ascii_yazim": "Izlanda",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Galler",
          "kanit": {
            "kaynak": "ints",
            "mac": "186 15.10.1980 Cardiff Wales-Turkey 4-0 World Cup Qualifying"
          },
          "ascii_yazim": "Galler",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Finlandiya",
          "kanit": {
            "kaynak": "ints",
            "mac": "212 31.10.1984 Antalya Turkey-Finland 1-2 World Cup Qualifying"
          },
          "ascii_yazim": "Finlandiya",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "İngiltere",
          "kanit": {
            "kaynak": "ints",
            "mac": "213 14.11.1984 Istanbul Turkey-England 0-8 World Cup Qualifying"
          },
          "ascii_yazim": "Ingiltere",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Polonya",
          "kanit": {
            "kaynak": "ints",
            "mac": "264 23.09.1992 Poznan Poland-Turkey 1-0 World Cup Qualifying"
          },
          "ascii_yazim": "Polonya",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "San Marino",
          "kanit": {
            "kaynak": "ints",
            "mac": "265 28.10.1992 Ankara Turkey-San Marino 4-1 World Cup Qualifying"
          },
          "ascii_yazim": "San Marino",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Hollanda",
          "kanit": {
            "kaynak": "ints",
            "mac": "267 16.12.1992 Istanbul Turkey-Netherlands 1-3 World Cup Qualifying"
          },
          "ascii_yazim": "Hollanda",
          "ek_yazimlar": [
            "Netherlands"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Belçika",
          "kanit": {
            "kaynak": "ints",
            "mac": "306 31.08.1996 Brussels Belgium-Turkey 2-1 World Cup Qualifying"
          },
          "ascii_yazim": "Belcika",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Moldova",
          "kanit": {
            "kaynak": "ints",
            "mac": "337 02.09.2000 Istanbul Turkey-Moldova 2-0 World Cup Qualifying"
          },
          "ascii_yazim": "Moldova",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "İsveç",
          "kanit": {
            "kaynak": "ints",
            "mac": "338 07.10.2000 G�teborg Sweden-Turkey 1-1 World Cup Qualifying"
          },
          "ascii_yazim": "Isvec",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Azerbaycan",
          "kanit": {
            "kaynak": "ints",
            "mac": "339 11.10.2000 Baku Azerbaijan-Turkey 0-1 World Cup Qualifying"
          },
          "ascii_yazim": "Azerbaycan",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Slovakya",
          "kanit": {
            "kaynak": "ints",
            "mac": "342 24.03.2001 Istanbul Turkey-Slovakia 1-1 World Cup Qualifying"
          },
          "ascii_yazim": "Slovakya",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Kuzey Makedonya",
          "kanit": {
            "kaynak": "ints",
            "mac": "343 28.03.2001 Skopje Macedonia-Turkey 1-2 World Cup Qualifying"
          },
          "ascii_yazim": "Kuzey Makedonya",
          "ek_yazimlar": [
            "Makedonya"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Gürcistan",
          "kanit": {
            "kaynak": "ints",
            "mac": "393 04.09.2004 Trabzon Turkey-Georgia 1-1 World Cup Qualifying"
          },
          "ascii_yazim": "Gurcistan",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Yunanistan",
          "kanit": {
            "kaynak": "ints",
            "mac": "394 08.09.2004 Piraeus Greece-Turkey 0-0 World Cup Qualifying"
          },
          "ascii_yazim": "Yunanistan",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Kazakistan",
          "kanit": {
            "kaynak": "ints",
            "mac": "395 09.10.2004 Istanbul Turkey-Kazakhstan 4-0 World Cup Qualifying"
          },
          "ascii_yazim": "Kazakistan",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Danimarka",
          "kanit": {
            "kaynak": "ints",
            "mac": "396 13.10.2004 K�benhavn Denmark-Turkey 1-1 World Cup Qualifying"
          },
          "ascii_yazim": "Danimarka",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Ukrayna",
          "kanit": {
            "kaynak": "ints",
            "mac": "397 17.11.2004 Istanbul Turkey-Ukraine 0-3 World Cup Qualifying"
          },
          "ascii_yazim": "Ukrayna",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Arnavutluk",
          "kanit": {
            "kaynak": "ints",
            "mac": "398 26.03.2005 Istanbul Turkey-Albania 2-0 World Cup Qualifying"
          },
          "ascii_yazim": "Arnavutluk",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Ermenistan",
          "kanit": {
            "kaynak": "ints",
            "mac": "445 06.09.2008 Yerevan Armenia-Turkey 0-2 World Cup Qualifying"
          },
          "ascii_yazim": "Ermenistan",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Bosna-Hersek",
          "kanit": {
            "kaynak": "ints",
            "mac": "447 11.10.2008 Istanbul Turkey-Bosnia Herzegovina 2-1 World Cup Qualifying"
          },
          "ascii_yazim": "Bosna-Hersek",
          "ek_yazimlar": [
            "Bosna Hersek"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Estonya",
          "kanit": {
            "kaynak": "ints",
            "mac": "448 15.10.2008 Tallinn Estonia-Turkey 0-0 World Cup Qualifying"
          },
          "ascii_yazim": "Estonya",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Macaristan",
          "kanit": {
            "kaynak": "ints",
            "mac": "490 16.10.2012 Budapest Hungary-Turkey 3-1 World Cup Qualifying"
          },
          "ascii_yazim": "Macaristan",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Andorra",
          "kanit": {
            "kaynak": "ints",
            "mac": "493 22.03.2013 La Vella Andorra-Turkey 0-2 World Cup Qualifying"
          },
          "ascii_yazim": "Andorra",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Hırvatistan",
          "kanit": {
            "kaynak": "ints",
            "mac": "533 05.09.2016 Zagreb Croatia-Turkey 1-1 World Cup Qualifying"
          },
          "ascii_yazim": "Hirvatistan",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Kosova",
          "kanit": {
            "kaynak": "ints",
            "mac": "536 12.11.2016 Antalya Turkey-Kosovo 2-0 World Cup Qualifying"
          },
          "ascii_yazim": "Kosova",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Letonya",
          "kanit": {
            "kaynak": "ints",
            "mac": "580 30.03.2021 Istanbul Turkey-Latvia 3-3 World Cup Qualifying"
          },
          "ascii_yazim": "Letonya",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Karadağ",
          "kanit": {
            "kaynak": "ints",
            "mac": "587 01.09.2021 Istanbul Turkey-Montenegro 2-2 World Cup Qualifying"
          },
          "ascii_yazim": "Karadag",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Cebelitarık",
          "kanit": {
            "kaynak": "ints",
            "mac": "588 04.09.2021 Gibraltar Gibraltar-Turkey 0-3 World Cup Qualifying"
          },
          "ascii_yazim": "Cebelitarik",
          "ek_yazimlar": [
            "Gibraltar"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Bulgaristan",
          "kanit": {
            "kaynak": "ints",
            "mac": "635 11.10.2025 Sofia Bulgaria-Turkey 1-6 World Cup Qualifying"
          },
          "ascii_yazim": "Bulgaristan",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "ints"
      ],
      "benzer_havuz_grubu": "milli-rakip",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-18",
      "konu": "Avrupa / Türkiye temsilcileri",
      "soru": "Avrupa kupalarında Türkiye’yi temsil etmiş bir kulüp söyle.",
      "sinirlar": "UEFA kulüp turnuvaları; eleme ve Intertoto dahil. Balkan Kupası ve kadın futbolu dahil değil. İlk katılım 2026-27 veya sonrasıysa alınmaz. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 34,
      "cevaplar": [
        {
          "ad": "Galatasaray",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "1956–57 EC"
          },
          "ascii_yazim": "Galatasaray",
          "ek_yazimlar": [
            "GS"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Fenerbahçe",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "1959–60 EC"
          },
          "ascii_yazim": "Fenerbahce",
          "ek_yazimlar": [
            "FB"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Beşiktaş",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "1958–59 EC"
          },
          "ascii_yazim": "Besiktas",
          "ek_yazimlar": [
            "BJK"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Trabzonspor",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "1976–77 EC"
          },
          "ascii_yazim": "Trabzonspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "İstanbul Başakşehir",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "2015–16 UEL"
          },
          "ascii_yazim": "Istanbul Basaksehir",
          "ek_yazimlar": [
            "Başakşehir",
            "İstanbul BB",
            "İBB"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Bursaspor",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "1974–75 CWC"
          },
          "ascii_yazim": "Bursaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Sivasspor",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "2008 UIC"
          },
          "ascii_yazim": "Sivasspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Ankaraspor",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "2005 UIC"
          },
          "ascii_yazim": "Ankaraspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Gaziantepspor",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "1996 UIC"
          },
          "ascii_yazim": "Gaziantepspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Gençlerbirliği",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "1987–88 CWC"
          },
          "ascii_yazim": "Genclerbirligi",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Samsunspor",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "1997 UIC"
          },
          "ascii_yazim": "Samsunspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Kocaelispor",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "1993–94 UC"
          },
          "ascii_yazim": "Kocaelispor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Antalyaspor",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "1996 UIC"
          },
          "ascii_yazim": "Antalyaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Altay",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "1967–68 CWC"
          },
          "ascii_yazim": "Altay",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "İstanbulspor",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "1997 UIC"
          },
          "ascii_yazim": "Istanbulspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Kayserispor",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "2006 UIC"
          },
          "ascii_yazim": "Kayserispor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Konyaspor",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "2016–17 UEL"
          },
          "ascii_yazim": "Konyaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Göztepe",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "1969–70 CWC"
          },
          "ascii_yazim": "Goztepe",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Denizlispor",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "2001 UIC"
          },
          "ascii_yazim": "Denizlispor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Adana Demirspor",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "2023–24 UECL"
          },
          "ascii_yazim": "Adana Demirspor",
          "ek_yazimlar": [
            "Adana Demir"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "MKE Ankaragücü",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "1972–73 CWC"
          },
          "ascii_yazim": "MKE Ankaragucu",
          "ek_yazimlar": [
            "Ankaragücü"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Eskişehirspor",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "1971–72 CWC"
          },
          "ascii_yazim": "Eskisehirspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Yeni Malatyaspor",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "2019–20 UEL"
          },
          "ascii_yazim": "Yeni Malatyaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Kardemir Karabükspor",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "2014–15 UEL"
          },
          "ascii_yazim": "Kardemir Karabukspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Kayseri Erciyesspor",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "2007–08 UC"
          },
          "ascii_yazim": "Kayseri Erciyesspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Adanaspor",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "1976–77 UC"
          },
          "ascii_yazim": "Adanaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Malatyaspor",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "2003–04 UC"
          },
          "ascii_yazim": "Malatyaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Orduspor",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "1979–80 UC"
          },
          "ascii_yazim": "Orduspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Sakaryaspor",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "1988–89 CWC"
          },
          "ascii_yazim": "Sakaryaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Mersin İdman Yurdu",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "1983–84 CWC"
          },
          "ascii_yazim": "Mersin Idman Yurdu",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Akhisarspor",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "2018–19 UEL"
          },
          "ascii_yazim": "Akhisarspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Alanyaspor",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "2020–21 UEL"
          },
          "ascii_yazim": "Alanyaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Çaykur Rizespor",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "2001 UIC"
          },
          "ascii_yazim": "Caykur Rizespor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Boluspor",
          "kanit": {
            "kaynak": "europe",
            "ilk_katilim": "1974–75 UC"
          },
          "ascii_yazim": "Boluspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "europe"
      ],
      "benzer_havuz_grubu": "avrupa-temsilci",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-19",
      "konu": "Avrupa / Galatasaray",
      "soru": "Galatasaray’ın Şampiyonlar Ligi’nde karşısına çıkmış bir takım yaz.",
      "sinirlar": "Şampiyon Kulüpler Kupası eski adı dahil; eleme, grup/lig ve eleme aşaması maçları. 1955–56–2025–26; UEFA Kupası, Kupa Galipleri Kupası ve Süper Kupa hariç. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 69,
      "cevaplar": [
        {
          "ad": "Barcelona",
          "ascii_yazim": "Barcelona",
          "ek_yazimlar": [
            "Barcelona FC",
            "FC Barcelona"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Avrupa futbolunda çok görünür rakip; bu eşleşmenin kolay hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1993,
            "kupa": "ŞL",
            "kaynak_rakip": "FC Barcelona"
          },
          "yon": "sağ"
        },
        {
          "ad": "Bayern Münih",
          "ascii_yazim": "Bayern Munih",
          "ek_yazimlar": [
            "Bayern Munich",
            "Bayern München",
            "Bayern"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Avrupa futbolunda çok görünür rakip; bu eşleşmenin kolay hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1972,
            "kupa": "ŞKK",
            "kaynak_rakip": "Bayern Münih"
          },
          "yon": "sağ"
        },
        {
          "ad": "Borussia Dortmund",
          "ascii_yazim": "Borussia Dortmund",
          "ek_yazimlar": [
            "B. Dortmund"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Avrupa futbolunda çok görünür rakip; bu eşleşmenin kolay hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1997,
            "kupa": "ŞL",
            "kaynak_rakip": "Borussia Dortmund"
          },
          "yon": "sağ"
        },
        {
          "ad": "Chelsea",
          "ascii_yazim": "Chelsea",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Avrupa futbolunda çok görünür rakip; bu eşleşmenin kolay hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1999,
            "kupa": "ŞL",
            "kaynak_rakip": "Chelsea"
          },
          "yon": "sol"
        },
        {
          "ad": "Juventus",
          "ascii_yazim": "Juventus",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Avrupa futbolunda çok görünür rakip; bu eşleşmenin kolay hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1998,
            "kupa": "ŞL",
            "kaynak_rakip": "Juventus"
          },
          "yon": "sol"
        },
        {
          "ad": "Liverpool",
          "ascii_yazim": "Liverpool",
          "ek_yazimlar": [
            "Liverpool FC"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Avrupa futbolunda çok görünür rakip; bu eşleşmenin kolay hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2001,
            "kupa": "ŞL",
            "kaynak_rakip": "Liverpool FC"
          },
          "yon": "sağ"
        },
        {
          "ad": "Manchester United",
          "ascii_yazim": "Manchester United",
          "ek_yazimlar": [
            "Man United",
            "Man Utd"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Avrupa futbolunda çok görünür rakip; bu eşleşmenin kolay hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1993,
            "kupa": "ŞL",
            "kaynak_rakip": "Manchester United"
          },
          "yon": "sağ"
        },
        {
          "ad": "Milan",
          "ascii_yazim": "Milan",
          "ek_yazimlar": [
            "AC Milan"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Avrupa futbolunda çok görünür rakip; bu eşleşmenin kolay hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1962,
            "kupa": "ŞKK",
            "kaynak_rakip": "AC Milan"
          },
          "yon": "sağ"
        },
        {
          "ad": "Real Madrid",
          "ascii_yazim": "Real Madrid",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Avrupa futbolunda çok görünür rakip; bu eşleşmenin kolay hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2000,
            "kupa": "ŞL",
            "kaynak_rakip": "Real Madrid"
          },
          "yon": "sağ"
        },
        {
          "ad": "Atletico Madrid",
          "ascii_yazim": "Atletico Madrid",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Tanınmış rakip ve belirgin Avrupa eşleşmesi; yaygın hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1973,
            "kupa": "ŞKK",
            "kaynak_rakip": "Atletico Madrid"
          },
          "yon": "sağ"
        },
        {
          "ad": "Lazio",
          "ascii_yazim": "Lazio",
          "ek_yazimlar": [
            "SS Lazio"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Tanınmış rakip ve belirgin Avrupa eşleşmesi; yaygın hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2001,
            "kupa": "ŞL",
            "kaynak_rakip": "SS Lazio"
          },
          "yon": "sağ"
        },
        {
          "ad": "PSV",
          "ascii_yazim": "PSV",
          "ek_yazimlar": [
            "PSV Eindhoven"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Tanınmış rakip ve belirgin Avrupa eşleşmesi; yaygın hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1987,
            "kupa": "ŞKK",
            "kaynak_rakip": "PSV Eindhoven"
          },
          "yon": "sağ"
        },
        {
          "ad": "Paris Saint-Germain",
          "ascii_yazim": "Paris Saint-Germain",
          "ek_yazimlar": [
            "Paris St. Germain",
            "PSG",
            "Paris SG"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Tanınmış rakip ve belirgin Avrupa eşleşmesi; yaygın hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2000,
            "kupa": "ŞL",
            "kaynak_rakip": "Paris St. Germain"
          },
          "yon": "sağ"
        },
        {
          "ad": "Rangers",
          "ascii_yazim": "Rangers",
          "ek_yazimlar": [
            "Glasgow Rangers"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Tanınmış rakip ve belirgin Avrupa eşleşmesi; yaygın hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2000,
            "kupa": "ŞL",
            "kaynak_rakip": "Glasgow Rangers"
          },
          "yon": "sağ"
        },
        {
          "ad": "Roma",
          "ascii_yazim": "Roma",
          "ek_yazimlar": [
            "AC Roma",
            "AS Roma"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Tanınmış rakip ve belirgin Avrupa eşleşmesi; yaygın hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2001,
            "kupa": "ŞL",
            "kaynak_rakip": "AS Roma"
          },
          "yon": "sol"
        },
        {
          "ad": "Schalke 04",
          "ascii_yazim": "Schalke 04",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Tanınmış rakip ve belirgin Avrupa eşleşmesi; yaygın hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2012,
            "kupa": "ŞL",
            "kaynak_rakip": "Schalke 04"
          },
          "yon": "sağ"
        },
        {
          "ad": "Athletic Bilbao",
          "ascii_yazim": "Athletic Bilbao",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Avrupa takipçisinin hatırlayabileceği, ilk büyük rakiplerden sonra gelen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1998,
            "kupa": "ŞL",
            "kaynak_rakip": "Athletic Bilbao"
          },
          "yon": "sağ"
        },
        {
          "ad": "Bordeaux",
          "ascii_yazim": "Bordeaux",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Avrupa takipçisinin hatırlayabileceği, ilk büyük rakiplerden sonra gelen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2006,
            "kupa": "ŞL",
            "kaynak_rakip": "Bordeaux"
          },
          "yon": "sağ"
        },
        {
          "ad": "CSKA Moskova",
          "ascii_yazim": "CSKA Moskova",
          "ek_yazimlar": [
            "CSKA Moscow"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Avrupa takipçisinin hatırlayabileceği, ilk büyük rakiplerden sonra gelen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1971,
            "kupa": "ŞKK",
            "kaynak_rakip": "CSKA Moskova"
          },
          "yon": "sağ"
        },
        {
          "ad": "Club Brugge",
          "ascii_yazim": "Club Brugge",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Avrupa takipçisinin hatırlayabileceği, ilk büyük rakiplerden sonra gelen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2002,
            "kupa": "ŞL",
            "kaynak_rakip": "Club Brugge"
          },
          "yon": "sağ"
        },
        {
          "ad": "Deportivo La Coruna",
          "ascii_yazim": "Deportivo La Coruna",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Avrupa takipçisinin hatırlayabileceği, ilk büyük rakiplerden sonra gelen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2000,
            "kupa": "ŞL",
            "kaynak_rakip": "Deportivo La Coruna"
          },
          "yon": "sol"
        },
        {
          "ad": "Hertha Berlin",
          "ascii_yazim": "Hertha Berlin",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Avrupa takipçisinin hatırlayabileceği, ilk büyük rakiplerden sonra gelen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1999,
            "kupa": "ŞL",
            "kaynak_rakip": "Hertha Berlin"
          },
          "yon": "sağ"
        },
        {
          "ad": "Kopenhag",
          "ascii_yazim": "Kopenhag",
          "ek_yazimlar": [
            "FC Copenhagen"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Avrupa takipçisinin hatırlayabileceği, ilk büyük rakiplerden sonra gelen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2013,
            "kupa": "ŞL",
            "kaynak_rakip": "FC Copenhagen"
          },
          "yon": "sağ"
        },
        {
          "ad": "Monaco",
          "ascii_yazim": "Monaco",
          "ek_yazimlar": [
            "AS Monaco"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Avrupa takipçisinin hatırlayabileceği, ilk büyük rakiplerden sonra gelen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1988,
            "kupa": "ŞKK",
            "kaynak_rakip": "AS Monaco"
          },
          "yon": "sağ"
        },
        {
          "ad": "Olympiakos",
          "ascii_yazim": "Olympiakos",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Avrupa takipçisinin hatırlayabileceği, ilk büyük rakiplerden sonra gelen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2002,
            "kupa": "ŞL",
            "kaynak_rakip": "Olympiakos"
          },
          "yon": "sol"
        },
        {
          "ad": "Rapid Wien",
          "ascii_yazim": "Rapid Wien",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Avrupa takipçisinin hatırlayabileceği, ilk büyük rakiplerden sonra gelen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1988,
            "kupa": "ŞKK",
            "kaynak_rakip": "Rapid Wien"
          },
          "yon": "sağ"
        },
        {
          "ad": "Sparta Praha",
          "ascii_yazim": "Sparta Praha",
          "ek_yazimlar": [
            "Sparta Prag"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Avrupa takipçisinin hatırlayabileceği, ilk büyük rakiplerden sonra gelen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1997,
            "kupa": "ŞL",
            "kaynak_rakip": "Sparta Prag"
          },
          "yon": "sağ"
        },
        {
          "ad": "Spartak Moskova",
          "ascii_yazim": "Spartak Moskova",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Avrupa takipçisinin hatırlayabileceği, ilk büyük rakiplerden sonra gelen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1993,
            "kupa": "ŞL",
            "kaynak_rakip": "Spartak Moskova"
          },
          "yon": "sağ"
        },
        {
          "ad": "Sturm Graz",
          "ascii_yazim": "Sturm Graz",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Avrupa takipçisinin hatırlayabileceği, ilk büyük rakiplerden sonra gelen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2000,
            "kupa": "ŞL",
            "kaynak_rakip": "Sturm Graz"
          },
          "yon": "sol"
        },
        {
          "ad": "Braga",
          "ascii_yazim": "Braga",
          "ek_yazimlar": [
            "SC Braga"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha eski veya daha sınırlı hatırlanan eşleşme; zor gruba kondu.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2012,
            "kupa": "ŞL",
            "kaynak_rakip": "SC Braga"
          },
          "yon": "sağ"
        },
        {
          "ad": "CFR Cluj",
          "ascii_yazim": "CFR Cluj",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha eski veya daha sınırlı hatırlanan eşleşme; zor gruba kondu.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2012,
            "kupa": "ŞL",
            "kaynak_rakip": "CFR Cluj"
          },
          "yon": "sağ"
        },
        {
          "ad": "CSKA Sofya",
          "ascii_yazim": "CSKA Sofya",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha eski veya daha sınırlı hatırlanan eşleşme; zor gruba kondu.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2002,
            "kupa": "ŞL",
            "kaynak_rakip": "CSKA Sofya"
          },
          "yon": "sağ"
        },
        {
          "ad": "Dinamo Bükreş",
          "ascii_yazim": "Dinamo Bukres",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha eski veya daha sınırlı hatırlanan eşleşme; zor gruba kondu.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1955,
            "kupa": "ŞKK",
            "kaynak_rakip": "Dinamo Bükreş"
          },
          "yon": "sol"
        },
        {
          "ad": "Ferencváros",
          "ascii_yazim": "Ferencvaros",
          "ek_yazimlar": [
            "Ferençvaros"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha eski veya daha sınırlı hatırlanan eşleşme; zor gruba kondu.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1963,
            "kupa": "ŞKK",
            "kaynak_rakip": "Ferençvaros"
          },
          "yon": "sağ"
        },
        {
          "ad": "Grasshoppers",
          "ascii_yazim": "Grasshoppers",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha eski veya daha sınırlı hatırlanan eşleşme; zor gruba kondu.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1998,
            "kupa": "ŞL",
            "kaynak_rakip": "Grasshoppers"
          },
          "yon": "sol"
        },
        {
          "ad": "IFK Göteborg",
          "ascii_yazim": "IFK Goteborg",
          "ek_yazimlar": [
            "IFK Goteborg",
            "Göteborg",
            "Goteborg"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha eski veya daha sınırlı hatırlanan eşleşme; zor gruba kondu.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1994,
            "kupa": "ŞL",
            "kaynak_rakip": "IFK Goteborg"
          },
          "yon": "sağ"
        },
        {
          "ad": "Levski Sofia",
          "ascii_yazim": "Levski Sofia",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha eski veya daha sınırlı hatırlanan eşleşme; zor gruba kondu.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2001,
            "kupa": "ŞL",
            "kaynak_rakip": "Levski Sofia"
          },
          "yon": "sağ"
        },
        {
          "ad": "Lokomotiv Moskova",
          "ascii_yazim": "Lokomotiv Moskova",
          "ek_yazimlar": [
            "Lokomotiv Moscow"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha eski veya daha sınırlı hatırlanan eşleşme; zor gruba kondu.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2002,
            "kupa": "ŞL",
            "kaynak_rakip": "Lokomotiv Moscow"
          },
          "yon": "sol"
        },
        {
          "ad": "Nantes",
          "ascii_yazim": "Nantes",
          "ek_yazimlar": [
            "FC Nantes"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha eski veya daha sınırlı hatırlanan eşleşme; zor gruba kondu.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2001,
            "kupa": "ŞL",
            "kaynak_rakip": "FC Nantes"
          },
          "yon": "sağ"
        },
        {
          "ad": "Sion",
          "ascii_yazim": "Sion",
          "ek_yazimlar": [
            "FC Sion"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha eski veya daha sınırlı hatırlanan eşleşme; zor gruba kondu.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1997,
            "kupa": "ŞL",
            "kaynak_rakip": "FC Sion"
          },
          "yon": "sağ"
        },
        {
          "ad": "St. Gallen",
          "ascii_yazim": "St. Gallen",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha eski veya daha sınırlı hatırlanan eşleşme; zor gruba kondu.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2000,
            "kupa": "ŞL",
            "kaynak_rakip": "St. Gallen"
          },
          "yon": "sol"
        },
        {
          "ad": "Steaua Bükreş",
          "ascii_yazim": "Steaua Bukres",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha eski veya daha sınırlı hatırlanan eşleşme; zor gruba kondu.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1988,
            "kupa": "ŞKK",
            "kaynak_rakip": "Steaua Bükreş"
          },
          "yon": "sol"
        },
        {
          "ad": "FC Zürich",
          "ascii_yazim": "FC Zurich",
          "ek_yazimlar": [
            "FC Zurich",
            "Zürich"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha eski veya daha sınırlı hatırlanan eşleşme; zor gruba kondu.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1963,
            "kupa": "ŞKK",
            "kaynak_rakip": "FC Zurich"
          },
          "yon": "sağ"
        },
        {
          "ad": "Avenir Beggen",
          "ascii_yazim": "Avenir Beggen",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Az bilinen veya kısa Avrupa eşleşmesi nedeniyle en nadir gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1994,
            "kupa": "ŞL",
            "kaynak_rakip": "Avenir Beggen"
          },
          "yon": "sağ"
        },
        {
          "ad": "Cork City",
          "ascii_yazim": "Cork City",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Az bilinen veya kısa Avrupa eşleşmesi nedeniyle en nadir gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1993,
            "kupa": "ŞL",
            "kaynak_rakip": "Cork City"
          },
          "yon": "sağ"
        },
        {
          "ad": "Legia Varşova",
          "ascii_yazim": "Legia Varsova",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Az bilinen veya kısa Avrupa eşleşmesi nedeniyle en nadir gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1969,
            "kupa": "ŞKK",
            "kaynak_rakip": "Legia Varşova"
          },
          "yon": "sol"
        },
        {
          "ad": "Mlada Boleslav",
          "ascii_yazim": "Mlada Boleslav",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Az bilinen veya kısa Avrupa eşleşmesi nedeniyle en nadir gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2006,
            "kupa": "ŞL",
            "kaynak_rakip": "Mlada Boleslav"
          },
          "yon": "sol"
        },
        {
          "ad": "Neuchatel Xamax",
          "ascii_yazim": "Neuchatel Xamax",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Az bilinen veya kısa Avrupa eşleşmesi nedeniyle en nadir gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1988,
            "kupa": "ŞKK",
            "kaynak_rakip": "Neuchatel Xamax"
          },
          "yon": "sağ"
        },
        {
          "ad": "Parma",
          "ascii_yazim": "Parma",
          "ek_yazimlar": [
            "Parma AC"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Az bilinen veya kısa Avrupa eşleşmesi nedeniyle en nadir gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1997,
            "kupa": "ŞL",
            "kaynak_rakip": "Parma AC"
          },
          "yon": "sol"
        },
        {
          "ad": "Polonia Bytom",
          "ascii_yazim": "Polonia Bytom",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Az bilinen veya kısa Avrupa eşleşmesi nedeniyle en nadir gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1962,
            "kupa": "ŞKK",
            "kaynak_rakip": "Polonia Bytom"
          },
          "yon": "sağ"
        },
        {
          "ad": "Real Sociedad",
          "ascii_yazim": "Real Sociedad",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Az bilinen veya kısa Avrupa eşleşmesi nedeniyle en nadir gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2002,
            "kupa": "ŞL",
            "kaynak_rakip": "Real Sociedad"
          },
          "yon": "sol"
        },
        {
          "ad": "Rosenborg",
          "ascii_yazim": "Rosenborg",
          "ek_yazimlar": [
            "Rosenborg BK"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Az bilinen veya kısa Avrupa eşleşmesi nedeniyle en nadir gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1998,
            "kupa": "ŞL",
            "kaynak_rakip": "Rosenborg"
          },
          "yon": "sol"
        },
        {
          "ad": "Spartak Trnava",
          "ascii_yazim": "Spartak Trnava",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Az bilinen veya kısa Avrupa eşleşmesi nedeniyle en nadir gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1969,
            "kupa": "ŞKK",
            "kaynak_rakip": "Spartak Trnava"
          },
          "yon": "sol"
        },
        {
          "ad": "Vllaznia",
          "ascii_yazim": "Vllaznia",
          "ek_yazimlar": [
            "KSVllaznia",
            "KS Vllaznia"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Az bilinen veya kısa Avrupa eşleşmesi nedeniyle en nadir gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2001,
            "kupa": "ŞL",
            "kaynak_rakip": "KSVllaznia"
          },
          "yon": "sağ"
        },
        {
          "ad": "Waterford",
          "ascii_yazim": "Waterford",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Az bilinen veya kısa Avrupa eşleşmesi nedeniyle en nadir gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 1969,
            "kupa": "ŞKK",
            "kaynak_rakip": "Waterford"
          },
          "yon": "sağ"
        },
        {
          "ad": "Arsenal",
          "ascii_yazim": "Arsenal",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Yakın dönemde çok görünür; bu soruda ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2014,
            "kupa": "ŞL",
            "kaynak_rakip": "Arsenal"
          },
          "yon": "sol"
        },
        {
          "ad": "Anderlecht",
          "ascii_yazim": "Anderlecht",
          "ek_yazimlar": [
            "RSC Anderlecht"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlaması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2014,
            "kupa": "ŞL",
            "kaynak_rakip": "Anderlecht"
          },
          "yon": "sağ"
        },
        {
          "ad": "Astana",
          "ascii_yazim": "Astana",
          "ek_yazimlar": [
            "FC Astana"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Eski/kısa katılımı veya bu bağlamdaki az hatırlanan yeri nedeniyle en zor grupta.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2015,
            "kupa": "ŞL",
            "kaynak_rakip": "Astana"
          },
          "yon": "sol"
        },
        {
          "ad": "Benfica",
          "ascii_yazim": "Benfica",
          "ek_yazimlar": [
            "SL Benfica"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Yakın dönem futbol takipçisinin kolay hatırlaması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2015,
            "kupa": "ŞL",
            "kaynak_rakip": "Benfica"
          },
          "yon": "sağ"
        },
        {
          "ad": "Porto",
          "ascii_yazim": "Porto",
          "ek_yazimlar": [
            "FC Porto"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Yakın dönem futbol takipçisinin kolay hatırlaması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2018,
            "kupa": "ŞL",
            "kaynak_rakip": "Porto"
          },
          "yon": "sağ"
        },
        {
          "ad": "Žalgiris",
          "ascii_yazim": "Zalgiris",
          "ek_yazimlar": [
            "Zalgiris",
            "Zalgiris Vilnius"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Eski/kısa katılımı veya bu bağlamdaki az hatırlanan yeri nedeniyle en zor grupta.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2023,
            "kupa": "ŞL",
            "kaynak_rakip": "Žalgiris"
          },
          "yon": "sol"
        },
        {
          "ad": "Olimpija Ljubljana",
          "ascii_yazim": "Olimpija Ljubljana",
          "ek_yazimlar": [
            "Olimpija",
            "NK Olimpija Ljubljana"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Eski/kısa katılımı veya bu bağlamdaki az hatırlanan yeri nedeniyle en zor grupta.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2023,
            "kupa": "ŞL",
            "kaynak_rakip": "Olimpija Ljubljana"
          },
          "yon": "sağ"
        },
        {
          "ad": "Molde",
          "ascii_yazim": "Molde",
          "ek_yazimlar": [
            "Molde FK"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu koşuldaki yeri daha az hatırlanması beklenen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2023,
            "kupa": "ŞL",
            "kaynak_rakip": "Molde"
          },
          "yon": "sağ"
        },
        {
          "ad": "Young Boys",
          "ascii_yazim": "Young Boys",
          "ek_yazimlar": [
            "BSC Young Boys"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlaması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2024,
            "kupa": "ŞL",
            "kaynak_rakip": "Young Boys"
          },
          "yon": "sol"
        },
        {
          "ad": "Eintracht Frankfurt",
          "ascii_yazim": "Eintracht Frankfurt",
          "ek_yazimlar": [
            "Frankfurt"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlaması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2025,
            "kupa": "ŞL",
            "kaynak_rakip": "Eintracht Frankfurt"
          },
          "yon": "sağ"
        },
        {
          "ad": "Bodø/Glimt",
          "ascii_yazim": "Bodo/Glimt",
          "ek_yazimlar": [
            "Bodo Glimt",
            "Bodo/Glimt",
            "Bodo"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu koşuldaki yeri daha az hatırlanması beklenen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2025,
            "kupa": "ŞL",
            "kaynak_rakip": "Bodø/Glimt"
          },
          "yon": "sağ"
        },
        {
          "ad": "Ajax",
          "ascii_yazim": "Ajax",
          "ek_yazimlar": [
            "AFC Ajax"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Yakın dönem futbol takipçisinin kolay hatırlaması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2025,
            "kupa": "ŞL",
            "kaynak_rakip": "Ajax"
          },
          "yon": "sağ"
        },
        {
          "ad": "Union Saint-Gilloise",
          "ascii_yazim": "Union Saint-Gilloise",
          "ek_yazimlar": [
            "Union SG",
            "Union Saint Gilloise",
            "U.S. Gilloise",
            "USG"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu koşuldaki yeri daha az hatırlanması beklenen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2025,
            "kupa": "ŞL",
            "kaynak_rakip": "Union Saint-Gilloise"
          },
          "yon": "sağ"
        },
        {
          "ad": "Manchester City",
          "ascii_yazim": "Manchester City",
          "ek_yazimlar": [
            "Man City"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Yakın dönemde çok görünür; bu soruda ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2025,
            "kupa": "ŞL",
            "kaynak_rakip": "Manchester City"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "GS_AVRUPA"
      ],
      "benzer_havuz_grubu": "avrupa-gs",
      "editor_notu": "Cevap kümesi önceki K50 kaydından taşındı; bu çalışmada tarihsel kaynak baştan taranmadı. Yeni soru kimliği eski yayını değiştirmez.",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-20",
      "konu": "Avrupa / Fenerbahçe",
      "soru": "Fenerbahçe’nin Şampiyonlar Ligi’nde oynadığı bir rakibi söyle.",
      "sinirlar": "Şampiyon Kulüpler Kupası ve Şampiyonlar Ligi; elemeler dahil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 45,
      "cevaplar": [
        {
          "ad": "Csepel",
          "kanit": {
            "kaynak": "fb",
            "sezon": "1959–60",
            "rakip": "Csepel",
            "sonuc": "1–1 / 3–2"
          },
          "ascii_yazim": "Csepel",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Nice",
          "kanit": {
            "kaynak": "fb",
            "sezon": "1959–60",
            "rakip": "Nice",
            "sonuc": "2–1 / 1–2"
          },
          "ascii_yazim": "Nice",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "1. FC Nürnberg",
          "kanit": {
            "kaynak": "fb",
            "sezon": "1961–62",
            "rakip": "1. FC Nürnberg",
            "sonuc": "1–2 / 0–1"
          },
          "ascii_yazim": "1. FC Nurnberg",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "DWS",
          "kanit": {
            "kaynak": "fb",
            "sezon": "1964–65",
            "rakip": "DWS",
            "sonuc": "0–1 / 1–3"
          },
          "ascii_yazim": "DWS",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Anderlecht",
          "kanit": {
            "kaynak": "fb",
            "sezon": "1965–66",
            "rakip": "Anderlecht",
            "sonuc": "0–0 / 1–5"
          },
          "ascii_yazim": "Anderlecht",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Manchester City",
          "kanit": {
            "kaynak": "fb",
            "sezon": "1968–69",
            "rakip": "Manchester City",
            "sonuc": "2–1 / 0–0"
          },
          "ascii_yazim": "Manchester City",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ajax",
          "kanit": {
            "kaynak": "fb",
            "sezon": "1968–69",
            "rakip": "Ajax",
            "sonuc": "0–2 / 0–2"
          },
          "ascii_yazim": "Ajax",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Carl Zeiss Jena",
          "kanit": {
            "kaynak": "fb",
            "sezon": "1970–71",
            "rakip": "Carl Zeiss Jena",
            "sonuc": "0–4 / 0–1"
          },
          "ascii_yazim": "Carl Zeiss Jena",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Jeunesse Esch",
          "kanit": {
            "kaynak": "fb",
            "sezon": "1974–75",
            "rakip": "Jeunesse Esch",
            "sonuc": "2–0 / 3–2"
          },
          "ascii_yazim": "Jeunesse Esch",
          "ek_yazimlar": [
            "Jeunesse"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Ruch Chorzów",
          "kanit": {
            "kaynak": "fb",
            "sezon": "1974–75",
            "rakip": "Ruch Chorzów",
            "sonuc": "0–2 / 1–2"
          },
          "ascii_yazim": "Ruch Chorzow",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Benfica",
          "kanit": {
            "kaynak": "fb",
            "sezon": "1975–76",
            "rakip": "Benfica",
            "sonuc": "1–0 / 0–7"
          },
          "ascii_yazim": "Benfica",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "PSV Eindhoven",
          "kanit": {
            "kaynak": "fb",
            "sezon": "1978–79",
            "rakip": "PSV Eindhoven",
            "sonuc": "2–1 / 1–6"
          },
          "ascii_yazim": "PSV Eindhoven",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Bohemians Praha",
          "kanit": {
            "kaynak": "fb",
            "sezon": "1983–84",
            "rakip": "Bohemians Praha",
            "sonuc": "0–1 / 0–4"
          },
          "ascii_yazim": "Bohemians Praha",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Bordeaux",
          "kanit": {
            "kaynak": "fb",
            "sezon": "1985–86",
            "rakip": "Bordeaux",
            "sonuc": "0–0 / 3–2"
          },
          "ascii_yazim": "Bordeaux",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "IFK Göteborg",
          "kanit": {
            "kaynak": "fb",
            "sezon": "1985–86",
            "rakip": "IFK Göteborg",
            "sonuc": "2–1 / 0–4"
          },
          "ascii_yazim": "IFK Goteborg",
          "ek_yazimlar": [
            "IFK Goteborg",
            "Göteborg",
            "Goteborg"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Sparta Prag",
          "kanit": {
            "kaynak": "fb",
            "sezon": "1989–90",
            "rakip": "Sparta Prague",
            "sonuc": "1–2 / 1–3"
          },
          "ascii_yazim": "Sparta Prag",
          "ek_yazimlar": [
            "Sparta Prague"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Maccabi Tel Aviv",
          "kanit": {
            "kaynak": "fb",
            "sezon": "1996–97",
            "rakip": "Maccabi Tel Aviv",
            "sonuc": "1–1 / 1–0"
          },
          "ascii_yazim": "Maccabi Tel Aviv",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Juventus",
          "kanit": {
            "kaynak": "fb",
            "sezon": "1996–97",
            "rakip": "Juventus",
            "sonuc": "0–1 / 0–2"
          },
          "ascii_yazim": "Juventus",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Manchester United",
          "kanit": {
            "kaynak": "fb",
            "sezon": "1996–97",
            "rakip": "Manchester United",
            "sonuc": "0–2 / 1–0"
          },
          "ascii_yazim": "Manchester United",
          "ek_yazimlar": [
            "Man United",
            "Man Utd"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Rapid Wien",
          "kanit": {
            "kaynak": "fb",
            "sezon": "1996–97",
            "rakip": "Rapid Wien",
            "sonuc": "1–0 / 1–1"
          },
          "ascii_yazim": "Rapid Wien",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Rangers",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2001–02",
            "rakip": "Rangers",
            "sonuc": "2–1 / 0–0"
          },
          "ascii_yazim": "Rangers",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Barcelona",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2001–02",
            "rakip": "Barcelona",
            "sonuc": "0–3 / 0–1"
          },
          "ascii_yazim": "Barcelona",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Bayer Leverkusen",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2001–02",
            "rakip": "Bayer Leverkusen",
            "sonuc": "1–2 / 1–2"
          },
          "ascii_yazim": "Bayer Leverkusen",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Lyon",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2001–02",
            "rakip": "Lyon",
            "sonuc": "0–1 / 1–3"
          },
          "ascii_yazim": "Lyon",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Feyenoord",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2002–03",
            "rakip": "Feyenoord",
            "sonuc": "0–2 / 0–1"
          },
          "ascii_yazim": "Feyenoord",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Milan",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2005–06",
            "rakip": "Milan",
            "sonuc": "0–4 / 1–3"
          },
          "ascii_yazim": "Milan",
          "ek_yazimlar": [
            "AC Milan"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Schalke 04",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2005–06",
            "rakip": "Schalke 04",
            "sonuc": "3–3 / 0–2"
          },
          "ascii_yazim": "Schalke 04",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "B36",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2006–07",
            "rakip": "B36",
            "sonuc": "4–0 / 5–0"
          },
          "ascii_yazim": "B36",
          "ek_yazimlar": [
            "B36 Torshavn"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Dinamo Kiev",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2006–07",
            "rakip": "Dynamo Kyiv",
            "sonuc": "2–2 / 1–3"
          },
          "ascii_yazim": "Dinamo Kiev",
          "ek_yazimlar": [
            "Dynamo Kyiv",
            "Dinamo Kyiv"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Inter",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2007–08",
            "rakip": "Inter Milan",
            "sonuc": "1–0 / 0–3"
          },
          "ascii_yazim": "Inter",
          "ek_yazimlar": [
            "Internazionale",
            "Inter Milan"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "CSKA Moskova",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2007–08",
            "rakip": "CSKA Moscow",
            "sonuc": "3–1 / 2–2"
          },
          "ascii_yazim": "CSKA Moskova",
          "ek_yazimlar": [
            "CSKA Moscow"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Sevilla",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2007–08",
            "rakip": "Sevilla",
            "sonuc": "3–2 / 2–3 ( a.e.t. )"
          },
          "ascii_yazim": "Sevilla",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Chelsea",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2007–08",
            "rakip": "Chelsea",
            "sonuc": "2–1 / 0–2"
          },
          "ascii_yazim": "Chelsea",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "MTK Budapest",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2008–09",
            "rakip": "MTK Budapest",
            "sonuc": "2–0 / 5–0"
          },
          "ascii_yazim": "MTK Budapest",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Partizan",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2008–09",
            "rakip": "Partizan",
            "sonuc": "2–1 / 2–2"
          },
          "ascii_yazim": "Partizan",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Porto",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2008–09",
            "rakip": "Porto",
            "sonuc": "1–2 / 1–3"
          },
          "ascii_yazim": "Porto",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Arsenal",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2008–09",
            "rakip": "Arsenal",
            "sonuc": "2–5 / 0–0"
          },
          "ascii_yazim": "Arsenal",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Young Boys",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2010–11",
            "rakip": "Young Boys",
            "sonuc": "0–1 / 2–2"
          },
          "ascii_yazim": "Young Boys",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "FC Vaslui",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2012–13",
            "rakip": "Vaslui",
            "sonuc": "1–1 / 4–1"
          },
          "ascii_yazim": "FC Vaslui",
          "ek_yazimlar": [
            "Vaslui"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Spartak Moscow",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2012–13",
            "rakip": "Spartak Moscow",
            "sonuc": "1–1 / 1–2"
          },
          "ascii_yazim": "Spartak Moscow",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Red Bull Salzburg",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2013–14",
            "rakip": "Red Bull Salzburg",
            "sonuc": "3–1 / 1–1"
          },
          "ascii_yazim": "Red Bull Salzburg",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Shakhtar Donetsk",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2015–16",
            "rakip": "Shakhtar Donetsk",
            "sonuc": "0–0 / 0–3"
          },
          "ascii_yazim": "Shakhtar Donetsk",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Monaco",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2016–17",
            "rakip": "Monaco",
            "sonuc": "2–1 / 1–3"
          },
          "ascii_yazim": "Monaco",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Lugano",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2024–25",
            "rakip": "Lugano",
            "sonuc": "2–1 / 4–3"
          },
          "ascii_yazim": "Lugano",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Lille",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2024–25",
            "rakip": "Lille",
            "sonuc": "1–1 ( a.e.t. ) / 1–2"
          },
          "ascii_yazim": "Lille",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "fb"
      ],
      "benzer_havuz_grubu": "avrupa-fb",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-21",
      "konu": "Avrupa / Beşiktaş",
      "soru": "Beşiktaş’ın Şampiyonlar Ligi’nde oynadığı bir rakibi söyle.",
      "sinirlar": "Şampiyon Kulüpler Kupası ve Şampiyonlar Ligi; elemeler dahil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 39,
      "cevaplar": [
        {
          "ad": "Real Madrid",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "1958–59",
            "rakip": "Real Madrid",
            "sonuc": "1–1 / 0–2"
          },
          "ascii_yazim": "Real Madrid",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Rapid Wien",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "1960–61",
            "rakip": "Rapid Wien",
            "sonuc": "1–0 / 0–4"
          },
          "ascii_yazim": "Rapid Wien",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ajax",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "1966–67",
            "rakip": "Ajax",
            "sonuc": "1–2 / 0–2"
          },
          "ascii_yazim": "Ajax",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Aston Villa",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "1982–83",
            "rakip": "Aston Villa",
            "sonuc": "0–0 / 1–3"
          },
          "ascii_yazim": "Aston Villa",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Dinamo Tirana",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "1986–87",
            "rakip": "Dinamo Tirana",
            "sonuc": "2–0 / 1–0"
          },
          "ascii_yazim": "Dinamo Tirana",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Dinamo Kiev",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "1986–87",
            "rakip": "Dynamo Kyiv",
            "sonuc": "0–5 / 0–2"
          },
          "ascii_yazim": "Dinamo Kiev",
          "ek_yazimlar": [
            "Dynamo Kyiv",
            "Dinamo Kyiv"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Malmö",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "1990–91",
            "rakip": "Malmö FF",
            "sonuc": "2–2 / 2–3"
          },
          "ascii_yazim": "Malmo",
          "ek_yazimlar": [
            "Malmö FF",
            "Malmo"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "PSV Eindhoven",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "1991–92",
            "rakip": "PSV Eindhoven",
            "sonuc": "1–1 / 1–2"
          },
          "ascii_yazim": "PSV Eindhoven",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "IFK Göteborg",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "1992–93",
            "rakip": "Göteborg",
            "sonuc": "2–1 / 0–2"
          },
          "ascii_yazim": "IFK Goteborg",
          "ek_yazimlar": [
            "IFK Goteborg",
            "Göteborg",
            "Goteborg"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Rosenborg",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "1995–96",
            "rakip": "Rosenborg",
            "sonuc": "3–1 / 0–3"
          },
          "ascii_yazim": "Rosenborg",
          "ek_yazimlar": [
            "Rosenborg BK"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Maribor",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "1997–98",
            "rakip": "Maribor",
            "sonuc": "0–0 / 3–1"
          },
          "ascii_yazim": "Maribor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Bayern Münih",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "1997–98",
            "rakip": "Bayern Munich",
            "sonuc": "0–2 / 0–2"
          },
          "ascii_yazim": "Bayern Munih",
          "ek_yazimlar": [
            "Bayern Munich",
            "Bayern München",
            "Bayern"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Paris Saint-Germain",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "1997–98",
            "rakip": "Paris Saint-Germain",
            "sonuc": "3–1 / 1–2"
          },
          "ascii_yazim": "Paris Saint-Germain",
          "ek_yazimlar": [
            "PSG",
            "Paris SG"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Hapoel Haifa",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "1999–2000",
            "rakip": "Hapoel Haifa",
            "sonuc": "1–1 / 0–0"
          },
          "ascii_yazim": "Hapoel Haifa",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Levski Sofia",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2000–01",
            "rakip": "Levski Sofia",
            "sonuc": "1–0 / 1–1"
          },
          "ascii_yazim": "Levski Sofia",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Lokomotiv Moskova",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2000–01",
            "rakip": "Lokomotiv Moscow",
            "sonuc": "3–0 / 3–1"
          },
          "ascii_yazim": "Lokomotiv Moskova",
          "ek_yazimlar": [
            "Lokomotiv Moscow"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Milan",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2000–01",
            "rakip": "Milan",
            "sonuc": "0–2 / 1–4"
          },
          "ascii_yazim": "Milan",
          "ek_yazimlar": [
            "AC Milan"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Leeds United",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2000–01",
            "rakip": "Leeds United",
            "sonuc": "0–0 / 0–6"
          },
          "ascii_yazim": "Leeds United",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Barcelona",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2000–01",
            "rakip": "Barcelona",
            "sonuc": "3–0 / 0–5"
          },
          "ascii_yazim": "Barcelona",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Chelsea",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2003–04",
            "rakip": "Chelsea",
            "sonuc": "0–2 / 2–0"
          },
          "ascii_yazim": "Chelsea",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Sparta Prag",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2003–04",
            "rakip": "Sparta Prague",
            "sonuc": "1–0 / 1–2"
          },
          "ascii_yazim": "Sparta Prag",
          "ek_yazimlar": [
            "Sparta Prague"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Lazio",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2003–04",
            "rakip": "Lazio",
            "sonuc": "0–2 / 1–1"
          },
          "ascii_yazim": "Lazio",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Sheriff Tiraspol",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2007–08",
            "rakip": "Sheriff Tiraspol",
            "sonuc": "1–0 / 3–0"
          },
          "ascii_yazim": "Sheriff Tiraspol",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "FC Zürich",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2007–08",
            "rakip": "Zürich",
            "sonuc": "2–0 / 1–1"
          },
          "ascii_yazim": "FC Zurich",
          "ek_yazimlar": [
            "FC Zurich",
            "Zürich"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Porto",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2007–08",
            "rakip": "Porto",
            "sonuc": "0–1 / 0–2"
          },
          "ascii_yazim": "Porto",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Liverpool",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2007–08",
            "rakip": "Liverpool",
            "sonuc": "2–1 / 0–8"
          },
          "ascii_yazim": "Liverpool",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Marseille",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2007–08",
            "rakip": "Marseille",
            "sonuc": "2–1 / 0–2"
          },
          "ascii_yazim": "Marseille",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Manchester United",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2009–10",
            "rakip": "Manchester United",
            "sonuc": "0–1 / 1–0"
          },
          "ascii_yazim": "Manchester United",
          "ek_yazimlar": [
            "Man United",
            "Man Utd"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "CSKA Moskova",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2009–10",
            "rakip": "CSKA Moscow",
            "sonuc": "1–2 / 1–2"
          },
          "ascii_yazim": "CSKA Moskova",
          "ek_yazimlar": [
            "CSKA Moscow"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Wolfsburg",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2009–10",
            "rakip": "VfL Wolfsburg",
            "sonuc": "0–3 / 0–0"
          },
          "ascii_yazim": "Wolfsburg",
          "ek_yazimlar": [
            "VfL Wolfsburg"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Feyenoord",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2014–15",
            "rakip": "Feyenoord",
            "sonuc": "3–1 / 2–1"
          },
          "ascii_yazim": "Feyenoord",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Arsenal",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2014–15",
            "rakip": "Arsenal",
            "sonuc": "0–0 / 0–1"
          },
          "ascii_yazim": "Arsenal",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Napoli",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2016–17",
            "rakip": "Napoli",
            "sonuc": "1–1 / 3–2"
          },
          "ascii_yazim": "Napoli",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Benfica",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2016–17",
            "rakip": "Benfica",
            "sonuc": "3–3 / 1–1"
          },
          "ascii_yazim": "Benfica",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "RB Leipzig",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2017–18",
            "rakip": "RB Leipzig",
            "sonuc": "2–0 / 2–1"
          },
          "ascii_yazim": "RB Leipzig",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Monaco",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2017–18",
            "rakip": "Monaco",
            "sonuc": "1–1 / 2–1"
          },
          "ascii_yazim": "Monaco",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "PAOK",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2020–21",
            "rakip": "PAOK",
            "sonuc": "— N/a / 1–3"
          },
          "ascii_yazim": "PAOK",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Sporting CP",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2021–22",
            "rakip": "Sporting CP",
            "sonuc": "1–4 / 0–4"
          },
          "ascii_yazim": "Sporting CP",
          "ek_yazimlar": [
            "Sporting Lizbon",
            "Sporting Lisbon"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Borussia Dortmund",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2021–22",
            "rakip": "Borussia Dortmund",
            "sonuc": "1–2 / 0–5"
          },
          "ascii_yazim": "Borussia Dortmund",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "bjk"
      ],
      "benzer_havuz_grubu": "avrupa-bjk",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-22",
      "konu": "Avrupa / Trabzonspor",
      "soru": "Trabzonspor’un Avrupa’da karşılaştığı bir takım yaz.",
      "sinirlar": "UEFA kulüp kupaları; elemeler ve Intertoto dahil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 70,
      "cevaplar": [
        {
          "ad": "ÍA",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1976–77 European Cup",
            "rakip": "ÍA",
            "sonuc": "3–1 / 3–2"
          },
          "ascii_yazim": "IA",
          "ek_yazimlar": [
            "IA Akranes",
            "Akranes"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Liverpool",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1976–77 European Cup",
            "rakip": "Liverpool",
            "sonuc": "1–0 / 0–3"
          },
          "ascii_yazim": "Liverpool",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "B 1903",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1977–78 European Cup",
            "rakip": "B 1903",
            "sonuc": "1–0 / 0–2"
          },
          "ascii_yazim": "B 1903",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Hajduk Split",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1979–80 European Cup",
            "rakip": "Hajduk Split",
            "sonuc": "0–1 / 0–1"
          },
          "ascii_yazim": "Hajduk Split",
          "ek_yazimlar": [
            "Hajduk"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Szombierki Bytom",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1980–81 European Cup",
            "rakip": "Szombierki Bytom",
            "sonuc": "2–1 / 0–3"
          },
          "ascii_yazim": "Szombierki Bytom",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Dinamo Kiev",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1981–82 European Cup",
            "rakip": "Dynamo Kyiv",
            "sonuc": "1–1 / 0–1"
          },
          "ascii_yazim": "Dinamo Kiev",
          "ek_yazimlar": [
            "Dynamo Kyiv",
            "Dinamo Kyiv"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "1. FC Kaiserslautern",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1982–83 UEFA Cup",
            "rakip": "1. FC Kaiserslautern",
            "sonuc": "0–3 / 0–3"
          },
          "ascii_yazim": "1. FC Kaiserslautern",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Inter",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1983–84 UEFA Cup",
            "rakip": "Inter Milan",
            "sonuc": "1–0 / 0–2"
          },
          "ascii_yazim": "Inter",
          "ek_yazimlar": [
            "Internazionale",
            "Inter Milan"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Dnipro Dnipropetrovsk",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1984–85 European Cup",
            "rakip": "Dnipro Dnipropetrovsk",
            "sonuc": "1–0 / 0–3"
          },
          "ascii_yazim": "Dnipro Dnipropetrovsk",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Bray Wanderers",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1990–91 Cup Winners' Cup",
            "rakip": "Bray Wanderers",
            "sonuc": "2–0 / 1–1"
          },
          "ascii_yazim": "Bray Wanderers",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Barcelona",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1990–91 Cup Winners' Cup",
            "rakip": "Barcelona",
            "sonuc": "1–0 / 2–7"
          },
          "ascii_yazim": "Barcelona",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Dinamo Zagreb",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1991–92 UEFA Cup",
            "rakip": "Dinamo Zagreb",
            "sonuc": "1–1 / 3–2"
          },
          "ascii_yazim": "Dinamo Zagreb",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Lyon",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1991–92 UEFA Cup",
            "rakip": "Lyon",
            "sonuc": "4–1 / 4–3"
          },
          "ascii_yazim": "Lyon",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "TPS",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1992–93 Cup Winners' Cup",
            "rakip": "TPS",
            "sonuc": "2–0 / 2–2"
          },
          "ascii_yazim": "TPS",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Atlético Madrid",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1992–93 Cup Winners' Cup",
            "rakip": "Atlético Madrid",
            "sonuc": "0–2 / 0–0"
          },
          "ascii_yazim": "Atletico Madrid",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Valletta",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1993–94 UEFA Cup",
            "rakip": "Valletta",
            "sonuc": "3–1 / 3–1"
          },
          "ascii_yazim": "Valletta",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Cagliari",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1993–94 UEFA Cup",
            "rakip": "Cagliari",
            "sonuc": "1–1 / 0–0"
          },
          "ascii_yazim": "Cagliari",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Dinamo București",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1994–95 UEFA Cup",
            "rakip": "Dinamo București",
            "sonuc": "2–1 / 3–3"
          },
          "ascii_yazim": "Dinamo Bucuresti",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Aston Villa",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1994–95 UEFA Cup",
            "rakip": "Aston Villa",
            "sonuc": "1–0 / 1–2"
          },
          "ascii_yazim": "Aston Villa",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Lazio",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1994–95 UEFA Cup",
            "rakip": "Lazio",
            "sonuc": "1–2 / 1–2"
          },
          "ascii_yazim": "Lazio",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Žalgiris",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1995–96 Cup Winners' Cup",
            "rakip": "Žalgiris",
            "sonuc": "1–0 / 2–2"
          },
          "ascii_yazim": "Zalgiris",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Deportivo La Coruña",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1995–96 Cup Winners' Cup",
            "rakip": "Deportivo La Coruña",
            "sonuc": "0–1 / 0–3"
          },
          "ascii_yazim": "Deportivo La Coruna",
          "ek_yazimlar": [
            "Deportivo",
            "Deportivo La Coruna"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Slovan Bratislava",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1996–97 UEFA Cup",
            "rakip": "Slovan Bratislava",
            "sonuc": "4–1 / 1–2"
          },
          "ascii_yazim": "Slovan Bratislava",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Bodø/Glimt",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1996–97 UEFA Cup",
            "rakip": "Bodø/Glimt",
            "sonuc": "3–1 / 2–1"
          },
          "ascii_yazim": "Bodo/Glimt",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Schalke 04",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1996–97 UEFA Cup",
            "rakip": "Schalke 04",
            "sonuc": "3–3 / 0–1"
          },
          "ascii_yazim": "Schalke 04",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Dundee United",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1997–98 UEFA Cup",
            "rakip": "Dundee United",
            "sonuc": "1–0 / 1–1"
          },
          "ascii_yazim": "Dundee United",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "VfL Bochum",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1997–98 UEFA Cup",
            "rakip": "VfL Bochum",
            "sonuc": "2–1 / 3–5"
          },
          "ascii_yazim": "VfL Bochum",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Wisła Kraków",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1998–99 UEFA Cup",
            "rakip": "Wisła Kraków",
            "sonuc": "1–2 / 1–5"
          },
          "ascii_yazim": "Wisla Krakow",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Perugia",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1999 Intertoto Cup",
            "rakip": "Perugia",
            "sonuc": "1–2 / 1–3 ( a.e.t. ) (0–3)"
          },
          "ascii_yazim": "Perugia",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Hamburger SV",
          "kanit": {
            "kaynak": "ts",
            "sezon": "1999 Intertoto Cup",
            "rakip": "Hamburger SV",
            "sonuc": "2–2 / 1–4"
          },
          "ascii_yazim": "Hamburger SV",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Villarreal",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2003–04 UEFA Cup",
            "rakip": "Villarreal",
            "sonuc": "0–0 / 2–3"
          },
          "ascii_yazim": "Villarreal",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Skonto",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2004–05 Champions League",
            "rakip": "Skonto",
            "sonuc": "3–0 / 1–1"
          },
          "ascii_yazim": "Skonto",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Athletic Bilbao",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2004–05 UEFA Cup",
            "rakip": "Athletic Bilbao",
            "sonuc": "3–2 / 0–2"
          },
          "ascii_yazim": "Athletic Bilbao",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Anorthosis Famagusta",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2005–06 Champions League",
            "rakip": "Anorthosis Famagusta",
            "sonuc": "1–0 / 1–3"
          },
          "ascii_yazim": "Anorthosis Famagusta",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "APOEL",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2006–07 UEFA Cup",
            "rakip": "APOEL",
            "sonuc": "1–0 / 1–1"
          },
          "ascii_yazim": "APOEL",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Osasuna",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2006–07 UEFA Cup",
            "rakip": "Osasuna",
            "sonuc": "2–2 / 0–0"
          },
          "ascii_yazim": "Osasuna",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Vllaznia Shkodër",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2007 Intertoto Cup",
            "rakip": "Vllaznia Shkodër",
            "sonuc": "6–0 / 4–0"
          },
          "ascii_yazim": "Vllaznia Shkoder",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Oțelul Galați",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2007 Intertoto Cup",
            "rakip": "Oțelul Galați",
            "sonuc": "1–2 / 1–2"
          },
          "ascii_yazim": "Otelul Galati",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Toulouse",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2009–10 Europa League",
            "rakip": "Toulouse",
            "sonuc": "1–3 / 1–0"
          },
          "ascii_yazim": "Toulouse",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Benfica",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2011–12 Champions League",
            "rakip": "Benfica",
            "sonuc": "1–1 / 0–2"
          },
          "ascii_yazim": "Benfica",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Lille",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2011–12 Champions League",
            "rakip": "Lille",
            "sonuc": "1–1 / 0–0"
          },
          "ascii_yazim": "Lille",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "CSKA Moskova",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2011–12 Champions League",
            "rakip": "CSKA Moscow",
            "sonuc": "0–0 / 0–3"
          },
          "ascii_yazim": "CSKA Moskova",
          "ek_yazimlar": [
            "CSKA Moscow"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "PSV Eindhoven",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2011–12 Europa League",
            "rakip": "PSV Eindhoven",
            "sonuc": "1–2 / 1–4"
          },
          "ascii_yazim": "PSV Eindhoven",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Videoton",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2012–13 Europa League",
            "rakip": "Videoton",
            "sonuc": "0–0 / 0–0 ( a.e.t. )"
          },
          "ascii_yazim": "Videoton",
          "ek_yazimlar": [
            "Fehervar",
            "MOL Fehervar"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Derry City",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2013–14 Europa League",
            "rakip": "Derry City",
            "sonuc": "4–2 / 3–0"
          },
          "ascii_yazim": "Derry City",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Dinamo Minsk",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2013–14 Europa League",
            "rakip": "Dinamo Minsk",
            "sonuc": "0–0 / 1–0"
          },
          "ascii_yazim": "Dinamo Minsk",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Kukësi",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2013–14 Europa League",
            "rakip": "Kukësi",
            "sonuc": "3–1 / 2–0"
          },
          "ascii_yazim": "Kukesi",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Apollon Limassol",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2013–14 Europa League",
            "rakip": "Apollon Limassol",
            "sonuc": "4–2 / 2–1"
          },
          "ascii_yazim": "Apollon Limassol",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Legia Warsaw",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2013–14 Europa League",
            "rakip": "Legia Warsaw",
            "sonuc": "2–0 / 2–0"
          },
          "ascii_yazim": "Legia Warsaw",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Juventus",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2013–14 Europa League",
            "rakip": "Juventus",
            "sonuc": "0–2 / 0–2"
          },
          "ascii_yazim": "Juventus",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Rostov",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2014–15 Europa League",
            "rakip": "Rostov",
            "sonuc": "2–0 / 0–0"
          },
          "ascii_yazim": "Rostov",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Metalist Kharkiv",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2014–15 Europa League",
            "rakip": "Metalist Kharkiv",
            "sonuc": "3–1 / 2–1"
          },
          "ascii_yazim": "Metalist Kharkiv",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Lokeren",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2014–15 Europa League",
            "rakip": "Lokeren",
            "sonuc": "2–0 / 1–1"
          },
          "ascii_yazim": "Lokeren",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Napoli",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2014–15 Europa League",
            "rakip": "Napoli",
            "sonuc": "0–4 / 0–1"
          },
          "ascii_yazim": "Napoli",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Differdange 03",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2015–16 Europa League",
            "rakip": "Differdange 03",
            "sonuc": "1–0 / 2–1"
          },
          "ascii_yazim": "Differdange 03",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Rabotnički",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2015–16 Europa League",
            "rakip": "Rabotnički",
            "sonuc": "1–1 ( a.e.t. ) / 0–1"
          },
          "ascii_yazim": "Rabotnicki",
          "ek_yazimlar": [
            "Rabotnicki"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Sparta Prag",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2019–20 Europa League",
            "rakip": "Sparta Prague",
            "sonuc": "2–1 / 2–2"
          },
          "ascii_yazim": "Sparta Prag",
          "ek_yazimlar": [
            "Sparta Prague"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "AEK Athens",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2019–20 Europa League",
            "rakip": "AEK Athens",
            "sonuc": "0–2 / 3–1"
          },
          "ascii_yazim": "AEK Athens",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Getafe",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2019–20 Europa League",
            "rakip": "Getafe",
            "sonuc": "0–1 / 0–1"
          },
          "ascii_yazim": "Getafe",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Basel",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2019–20 Europa League",
            "rakip": "Basel",
            "sonuc": "2–2 / 0–2"
          },
          "ascii_yazim": "Basel",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Krasnodar",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2019–20 Europa League",
            "rakip": "Krasnodar",
            "sonuc": "0–2 / 1–3"
          },
          "ascii_yazim": "Krasnodar",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Molde",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2021–22 Europa Conference League",
            "rakip": "Molde",
            "sonuc": "3–3 / 1–1 ( a.e.t. )"
          },
          "ascii_yazim": "Molde",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Roma",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2021–22 Europa Conference League",
            "rakip": "Roma",
            "sonuc": "1–2 / 0–3"
          },
          "ascii_yazim": "Roma",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "FC København",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2022–23 Champions League",
            "rakip": "Copenhagen",
            "sonuc": "0–0 / 1–2"
          },
          "ascii_yazim": "FC Kobenhavn",
          "ek_yazimlar": [
            "Kopenhag",
            "Copenhagen",
            "FC Copenhagen"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ferencváros",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2022–23 Europa League",
            "rakip": "Ferencváros",
            "sonuc": "1–0 / 2–3"
          },
          "ascii_yazim": "Ferencvaros",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Red Star Belgrade",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2022–23 Europa League",
            "rakip": "Red Star Belgrade",
            "sonuc": "2–1 / 1–2"
          },
          "ascii_yazim": "Red Star Belgrade",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Monaco",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2022–23 Europa League",
            "rakip": "Monaco",
            "sonuc": "4–0 / 1–3"
          },
          "ascii_yazim": "Monaco",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Ružomberok",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2024–25 Europa League",
            "rakip": "Ružomberok",
            "sonuc": "1–0 / 2–0"
          },
          "ascii_yazim": "Ruzomberok",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Rapid Wien",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2024–25 Europa League",
            "rakip": "Rapid Wien",
            "sonuc": "0–1 / 0–2"
          },
          "ascii_yazim": "Rapid Wien",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "St. Gallen",
          "kanit": {
            "kaynak": "ts",
            "sezon": "2024–25 Conference League",
            "rakip": "St. Gallen",
            "sonuc": "1–1 ( a.e.t. ) / 0–0"
          },
          "ascii_yazim": "St. Gallen",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "ts"
      ],
      "benzer_havuz_grubu": "avrupa-ts",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-23",
      "konu": "Avrupa / Başakşehir",
      "soru": "Başakşehir’in Avrupa’da karşılaştığı bir takım yaz.",
      "sinirlar": "UEFA kulüp kupaları; elemeler ve Intertoto dahil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 36,
      "cevaplar": [
        {
          "ad": "AZ Alkmaar",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2015–16",
            "rakip": "AZ",
            "sonuc": "1–2 / 0–2"
          },
          "ascii_yazim": "AZ Alkmaar",
          "ek_yazimlar": [
            "AZ"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Rijeka",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2016–17",
            "rakip": "Rijeka",
            "sonuc": "0–0 / 2–2"
          },
          "ascii_yazim": "Rijeka",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Shakhtar Donetsk",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2016–17",
            "rakip": "Shakhtar Donetsk",
            "sonuc": "1–2 / 0–2"
          },
          "ascii_yazim": "Shakhtar Donetsk",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Club Brugge",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2017–18",
            "rakip": "Club Brugge",
            "sonuc": "2–0 / 3–3"
          },
          "ascii_yazim": "Club Brugge",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Sevilla",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2017–18",
            "rakip": "Sevilla",
            "sonuc": "1–2 / 2–2"
          },
          "ascii_yazim": "Sevilla",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Braga",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2017–18",
            "rakip": "Braga",
            "sonuc": "2–1 / 1–2"
          },
          "ascii_yazim": "Braga",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ludogorets Razgrad",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2017–18",
            "rakip": "Ludogorets Razgrad",
            "sonuc": "0–0 / 2–1"
          },
          "ascii_yazim": "Ludogorets Razgrad",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Hoffenheim",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2017–18",
            "rakip": "1899 Hoffenheim",
            "sonuc": "1–1 / 1–3"
          },
          "ascii_yazim": "Hoffenheim",
          "ek_yazimlar": [
            "TSG Hoffenheim",
            "1899 Hoffenheim"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Burnley",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2018–19",
            "rakip": "Burnley",
            "sonuc": "0–0 / 0–1"
          },
          "ascii_yazim": "Burnley",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Olympiacos",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2019–20",
            "rakip": "Olympiacos",
            "sonuc": "0–1 / 0–2"
          },
          "ascii_yazim": "Olympiacos",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Roma",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2019–20",
            "rakip": "Roma",
            "sonuc": "0–3 / 0–4"
          },
          "ascii_yazim": "Roma",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Borussia Mönchengladbach",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2019–20",
            "rakip": "Borussia Mönchengladbach",
            "sonuc": "1–1 / 2–1"
          },
          "ascii_yazim": "Borussia Monchengladbach",
          "ek_yazimlar": [
            "Mönchengladbach",
            "Gladbach"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Wolfsberger AC",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2019–20",
            "rakip": "Wolfsberger AC",
            "sonuc": "1–0 / 3–0"
          },
          "ascii_yazim": "Wolfsberger AC",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Sporting CP",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2019–20",
            "rakip": "Sporting CP",
            "sonuc": "4–1 ( a.e.t. ) / 1–3"
          },
          "ascii_yazim": "Sporting CP",
          "ek_yazimlar": [
            "Sporting Lizbon",
            "Sporting Lisbon"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "FC København",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2019–20",
            "rakip": "Copenhagen",
            "sonuc": "1–0 / 0–3"
          },
          "ascii_yazim": "FC Kobenhavn",
          "ek_yazimlar": [
            "Kopenhag",
            "Copenhagen",
            "FC Copenhagen"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Paris Saint-Germain",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2020–21",
            "rakip": "Paris Saint-Germain",
            "sonuc": "0–2 / 1–5"
          },
          "ascii_yazim": "Paris Saint-Germain",
          "ek_yazimlar": [
            "PSG",
            "Paris SG"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "RB Leipzig",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2020–21",
            "rakip": "RB Leipzig",
            "sonuc": "3–4 / 0–2"
          },
          "ascii_yazim": "RB Leipzig",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Manchester United",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2020–21",
            "rakip": "Manchester United",
            "sonuc": "2–1 / 1–4"
          },
          "ascii_yazim": "Manchester United",
          "ek_yazimlar": [
            "Man United",
            "Man Utd"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Maccabi Netanya",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2022–23",
            "rakip": "Maccabi Netanya",
            "sonuc": "1–1 / 1–0"
          },
          "ascii_yazim": "Maccabi Netanya",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Breiðablik",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2022–23",
            "rakip": "Breiðablik",
            "sonuc": "3–0 / 3–1"
          },
          "ascii_yazim": "Breiðablik",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Antwerp",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2022–23",
            "rakip": "Antwerp",
            "sonuc": "1–1 / 3–1"
          },
          "ascii_yazim": "Antwerp",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Fiorentina",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2022–23",
            "rakip": "Fiorentina",
            "sonuc": "3–0 / 1–2"
          },
          "ascii_yazim": "Fiorentina",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Heart of Midlothian",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2022–23",
            "rakip": "Heart of Midlothian",
            "sonuc": "3–1 / 4–0"
          },
          "ascii_yazim": "Heart of Midlothian",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "RFS",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2022–23",
            "rakip": "RFS",
            "sonuc": "3–0 / 0–0"
          },
          "ascii_yazim": "RFS",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Gent",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2022–23",
            "rakip": "Gent",
            "sonuc": "1–4 / 1–1"
          },
          "ascii_yazim": "Gent",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "La Fiorita",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2024–25",
            "rakip": "La Fiorita",
            "sonuc": "6–1 / 4–0"
          },
          "ascii_yazim": "La Fiorita",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Iberia 1999",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2024–25",
            "rakip": "Iberia 1999",
            "sonuc": "2–0 / 1–0"
          },
          "ascii_yazim": "Iberia 1999",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "St Patrick's Athletic",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2024–25",
            "rakip": "St Patrick's Athletic",
            "sonuc": "2–0 / 0–0"
          },
          "ascii_yazim": "St Patrick's Athletic",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Rapid Wien",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2024–25",
            "rakip": "Rapid Wien",
            "sonuc": "1–2 / — N/a"
          },
          "ascii_yazim": "Rapid Wien",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Celje",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2024–25",
            "rakip": "Celje",
            "sonuc": "— N/a / 1–5"
          },
          "ascii_yazim": "Celje",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Petrocub Hîncești",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2024–25",
            "rakip": "Petrocub Hîncești",
            "sonuc": "1–1 / — N/a"
          },
          "ascii_yazim": "Petrocub Hincesti",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "1. FC Heidenheim",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2024–25",
            "rakip": "1. FC Heidenheim",
            "sonuc": "3–1 / — N/a"
          },
          "ascii_yazim": "1. FC Heidenheim",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Cercle Brugge",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2024–25",
            "rakip": "Cercle Brugge",
            "sonuc": "— N/a / 1–1"
          },
          "ascii_yazim": "Cercle Brugge",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Cherno More",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2025–26",
            "rakip": "Cherno More",
            "sonuc": "4–0 / 1–0"
          },
          "ascii_yazim": "Cherno More",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Viking",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2025–26",
            "rakip": "Viking",
            "sonuc": "1–1 / 3–1"
          },
          "ascii_yazim": "Viking",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Universitatea Craiova",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2025–26",
            "rakip": "Universitatea Craiova",
            "sonuc": "1–2 / 1–3"
          },
          "ascii_yazim": "Universitatea Craiova",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "ibb"
      ],
      "benzer_havuz_grubu": "avrupa-ibb",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-24",
      "konu": "Avrupa / Konferans Ligi",
      "soru": "Konferans Ligi’nde bir İstanbul takımına rakip olmuş kulüp söyle.",
      "sinirlar": "2021-22 ile 2025-26 arası Konferans Ligi. Fenerbahçe, Beşiktaş ve Başakşehir’in oynadığı maçlar; elemeler dahil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 35,
      "cevaplar": [
        {
          "ad": "Slavia Prague",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2021–22",
            "kupa": "UEFA Europa Conference League"
          },
          "ascii_yazim": "Slavia Prague",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Zimbru Chișinău",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2023–24",
            "kupa": "UEFA Europa Conference League"
          },
          "ascii_yazim": "Zimbru Chisinau",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Maribor",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2023–24",
            "kupa": "UEFA Europa Conference League"
          },
          "ascii_yazim": "Maribor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Twente",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2023–24",
            "kupa": "UEFA Europa Conference League"
          },
          "ascii_yazim": "Twente",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ludogorets Razgrad",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2023–24",
            "kupa": "UEFA Europa Conference League"
          },
          "ascii_yazim": "Ludogorets Razgrad",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Nordsjælland",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2023–24",
            "kupa": "UEFA Europa Conference League"
          },
          "ascii_yazim": "Nordsjaelland",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Spartak Trnava",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2023–24",
            "kupa": "UEFA Europa Conference League"
          },
          "ascii_yazim": "Spartak Trnava",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Union Saint-Gilloise",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2023–24",
            "kupa": "UEFA Europa Conference League"
          },
          "ascii_yazim": "Union Saint-Gilloise",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Olympiacos",
          "kanit": {
            "kaynak": "fb",
            "sezon": "2023–24",
            "kupa": "UEFA Europa Conference League"
          },
          "ascii_yazim": "Olympiacos",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Tirana",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2023–24",
            "kupa": "Konferans Ligi"
          },
          "ascii_yazim": "Tirana",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Neftçi",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2023–24",
            "kupa": "Konferans Ligi"
          },
          "ascii_yazim": "Neftci",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Dinamo Kiev",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2023–24",
            "kupa": "Konferans Ligi"
          },
          "ascii_yazim": "Dinamo Kiev",
          "ek_yazimlar": [
            "Dynamo Kyiv",
            "Dinamo Kyiv"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Club Brugge",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2023–24",
            "kupa": "Konferans Ligi"
          },
          "ascii_yazim": "Club Brugge",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Lugano",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2023–24",
            "kupa": "Konferans Ligi"
          },
          "ascii_yazim": "Lugano",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Bodø/Glimt",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2023–24",
            "kupa": "Konferans Ligi"
          },
          "ascii_yazim": "Bodo/Glimt",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "St Patrick's Athletic",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2025–26",
            "kupa": "Konferans Ligi"
          },
          "ascii_yazim": "St Patrick's Athletic",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Lausanne-Sport",
          "kanit": {
            "kaynak": "bjk",
            "sezon": "2025–26",
            "kupa": "Konferans Ligi"
          },
          "ascii_yazim": "Lausanne-Sport",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Maccabi Netanya",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2022–23",
            "kupa": "UEFA Europa Conference League"
          },
          "ascii_yazim": "Maccabi Netanya",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Breiðablik",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2022–23",
            "kupa": "UEFA Europa Conference League"
          },
          "ascii_yazim": "Breiðablik",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Antwerp",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2022–23",
            "kupa": "UEFA Europa Conference League"
          },
          "ascii_yazim": "Antwerp",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Fiorentina",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2022–23",
            "kupa": "UEFA Europa Conference League"
          },
          "ascii_yazim": "Fiorentina",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Heart of Midlothian",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2022–23",
            "kupa": "UEFA Europa Conference League"
          },
          "ascii_yazim": "Heart of Midlothian",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "RFS",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2022–23",
            "kupa": "UEFA Europa Conference League"
          },
          "ascii_yazim": "RFS",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Gent",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2022–23",
            "kupa": "UEFA Europa Conference League"
          },
          "ascii_yazim": "Gent",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "La Fiorita",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2024–25",
            "kupa": "UEFA Conference League"
          },
          "ascii_yazim": "La Fiorita",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Iberia 1999",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2024–25",
            "kupa": "UEFA Conference League"
          },
          "ascii_yazim": "Iberia 1999",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Rapid Wien",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2024–25",
            "kupa": "UEFA Conference League"
          },
          "ascii_yazim": "Rapid Wien",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Celje",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2024–25",
            "kupa": "UEFA Conference League"
          },
          "ascii_yazim": "Celje",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "FC København",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2024–25",
            "kupa": "UEFA Conference League"
          },
          "ascii_yazim": "FC Kobenhavn",
          "ek_yazimlar": [
            "Kopenhag",
            "Copenhagen",
            "FC Copenhagen"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Petrocub Hîncești",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2024–25",
            "kupa": "UEFA Conference League"
          },
          "ascii_yazim": "Petrocub Hincesti",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "1. FC Heidenheim",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2024–25",
            "kupa": "UEFA Conference League"
          },
          "ascii_yazim": "1. FC Heidenheim",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Cercle Brugge",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2024–25",
            "kupa": "UEFA Conference League"
          },
          "ascii_yazim": "Cercle Brugge",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Cherno More",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2025–26",
            "kupa": "UEFA Conference League"
          },
          "ascii_yazim": "Cherno More",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Viking",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2025–26",
            "kupa": "UEFA Conference League"
          },
          "ascii_yazim": "Viking",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Universitatea Craiova",
          "kanit": {
            "kaynak": "ibb",
            "sezon": "2025–26",
            "kupa": "UEFA Conference League"
          },
          "ascii_yazim": "Universitatea Craiova",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "fb",
        "bjk",
        "ibb"
      ],
      "benzer_havuz_grubu": "avrupa-istanbul",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-25",
      "konu": "Avrupa / Sivasspor",
      "soru": "Sivasspor’un Avrupa’da karşılaştığı bir takımı hatırlıyor musun?",
      "sinirlar": "Intertoto dahil, UEFA kulüp turnuvaları ve elemeler. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 15,
      "cevaplar": [
        {
          "ad": "Grbalj",
          "kanit": {
            "kaynak": "sivas",
            "sezon": "2008",
            "kupa": "UEFA Intertoto Cup",
            "rakip": "Grbalj"
          },
          "ascii_yazim": "Grbalj",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Braga",
          "kanit": {
            "kaynak": "sivas",
            "sezon": "2008",
            "kupa": "UEFA Intertoto Cup",
            "rakip": "Braga"
          },
          "ascii_yazim": "Braga",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Anderlecht",
          "kanit": {
            "kaynak": "sivas",
            "sezon": "2009–10",
            "kupa": "UEFA Champions League",
            "rakip": "Anderlecht"
          },
          "ascii_yazim": "Anderlecht",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Shakhtar Donetsk",
          "kanit": {
            "kaynak": "sivas",
            "sezon": "2009–10",
            "kupa": "UEFA Europa League",
            "rakip": "Shakhtar Donetsk"
          },
          "ascii_yazim": "Shakhtar Donetsk",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Villarreal",
          "kanit": {
            "kaynak": "sivas",
            "sezon": "2020–21",
            "kupa": "UEFA Europa League",
            "rakip": "Villarreal"
          },
          "ascii_yazim": "Villarreal",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Maccabi Tel Aviv",
          "kanit": {
            "kaynak": "sivas",
            "sezon": "2020–21",
            "kupa": "UEFA Europa League",
            "rakip": "Maccabi Tel Aviv"
          },
          "ascii_yazim": "Maccabi Tel Aviv",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Qarabağ",
          "kanit": {
            "kaynak": "sivas",
            "sezon": "2020–21",
            "kupa": "UEFA Europa League",
            "rakip": "Qarabağ"
          },
          "ascii_yazim": "Qarabag",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Petrocub Hîncești",
          "kanit": {
            "kaynak": "sivas",
            "sezon": "2021–22",
            "kupa": "UEFA Europa Conference League",
            "rakip": "Petrocub Hîncești"
          },
          "ascii_yazim": "Petrocub Hincesti",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Dinamo Batumi",
          "kanit": {
            "kaynak": "sivas",
            "sezon": "2021–22",
            "kupa": "UEFA Europa Conference League",
            "rakip": "Dinamo Batumi"
          },
          "ascii_yazim": "Dinamo Batumi",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "FC København",
          "kanit": {
            "kaynak": "sivas",
            "sezon": "2021–22",
            "kupa": "UEFA Europa Conference League",
            "rakip": "Copenhagen"
          },
          "ascii_yazim": "FC Kobenhavn",
          "ek_yazimlar": [
            "Kopenhag",
            "Copenhagen",
            "FC Copenhagen"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Malmö",
          "kanit": {
            "kaynak": "sivas",
            "sezon": "2022–23",
            "kupa": "UEFA Europa League",
            "rakip": "Malmö"
          },
          "ascii_yazim": "Malmo",
          "ek_yazimlar": [
            "Malmö FF",
            "Malmo"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "CFR Cluj",
          "kanit": {
            "kaynak": "sivas",
            "sezon": "2022–23",
            "kupa": "UEFA Europa Conference League",
            "rakip": "CFR Cluj"
          },
          "ascii_yazim": "CFR Cluj",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Slavia Prague",
          "kanit": {
            "kaynak": "sivas",
            "sezon": "2022–23",
            "kupa": "UEFA Europa Conference League",
            "rakip": "Slavia Prague"
          },
          "ascii_yazim": "Slavia Prague",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Ballkani",
          "kanit": {
            "kaynak": "sivas",
            "sezon": "2022–23",
            "kupa": "UEFA Europa Conference League",
            "rakip": "Ballkani"
          },
          "ascii_yazim": "Ballkani",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Fiorentina",
          "kanit": {
            "kaynak": "sivas",
            "sezon": "2022–23",
            "kupa": "UEFA Europa Conference League",
            "rakip": "Fiorentina"
          },
          "ascii_yazim": "Fiorentina",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "sivas"
      ],
      "benzer_havuz_grubu": "avrupa-sivas",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-26",
      "konu": "Yurt dışı / Premier League",
      "soru": "Premier League’de sahaya çıkmış bir Türk futbolcu söyle.",
      "sinirlar": "Kaynakta Türkiye başlığı altında listelenen futbolcular. En az bir lig maçı; alt lig, altyapı ve yalnız sözleşme imzalayanlar dahil değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 25,
      "cevaplar": [
        {
          "ad": "Bülent Akın",
          "kanit": {
            "kaynak": "pl",
            "kayit": "Bülent Akın – Bolton Wanderers – 2002–03"
          },
          "ascii_yazim": "Bulent Akin",
          "ek_yazimlar": [
            "Akın"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Yıldıray Baştürk",
          "kanit": {
            "kaynak": "pl",
            "kayit": "Yıldıray Baştürk – Blackburn Rovers – 2009–10"
          },
          "ascii_yazim": "Yildiray Basturk",
          "ek_yazimlar": [
            "Baştürk"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Altay Bayındır",
          "kanit": {
            "kaynak": "pl",
            "kayit": "Altay Bayındır – Manchester United – 2024–26"
          },
          "ascii_yazim": "Altay Bayindir",
          "ek_yazimlar": [
            "Bayındır"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Emre Belözoğlu",
          "kanit": {
            "kaynak": "pl",
            "kayit": "Emre Belözoğlu – Newcastle United – 2005–08"
          },
          "ascii_yazim": "Emre Belozoglu",
          "ek_yazimlar": [
            "Belözoğlu"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Halil Dervişoğlu",
          "kanit": {
            "kaynak": "pl",
            "kayit": "Halil Dervişoğlu – Brentford – 2022–23"
          },
          "ascii_yazim": "Halil Dervisoglu",
          "ek_yazimlar": [
            "Dervişoğlu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Kerim Frei",
          "kanit": {
            "kaynak": "pl",
            "kayit": "Kerim Frei – Fulham – 2011–13"
          },
          "ascii_yazim": "Kerim Frei",
          "ek_yazimlar": [
            "Frei"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Mustafa İzzet",
          "kanit": {
            "kaynak": "pl",
            "kayit": "Muzzy Izzet ( 248 ) – Leicester City , Birmingham City – 1996–2002, 2003–06"
          },
          "ascii_yazim": "Mustafa Izzet",
          "ek_yazimlar": [
            "Muzzy Izzet",
            "İzzet"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Ozan Kabak",
          "kanit": {
            "kaynak": "pl",
            "kayit": "Ozan Kabak – Liverpool , Norwich City – 2020–22"
          },
          "ascii_yazim": "Ozan Kabak",
          "ek_yazimlar": [
            "Kabak"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ferdi Kadıoğlu",
          "kanit": {
            "kaynak": "pl",
            "kayit": "Ferdi Kadıoğlu – Brighton & Hove Albion – 2024–"
          },
          "ascii_yazim": "Ferdi Kadioglu",
          "ek_yazimlar": [
            "Kadıoğlu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Jem Karacan",
          "kanit": {
            "kaynak": "pl",
            "kayit": "Jem Karacan – Reading – 2012–13"
          },
          "ascii_yazim": "Jem Karacan",
          "ek_yazimlar": [
            "Karacan"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Colin Kazim-Richards",
          "kanit": {
            "kaynak": "pl",
            "kayit": "Colin Kazim-Richards – Sheffield United – 2006–07"
          },
          "ascii_yazim": "Colin Kazim-Richards",
          "ek_yazimlar": [
            "Colin Kazım Richards",
            "Colin Kazım",
            "Kazım Kazım",
            "Kazim Richards",
            "Kazim-Richards"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Tugay Kerimoğlu",
          "kanit": {
            "kaynak": "pl",
            "kayit": "Tugay Kerimoğlu – Blackburn Rovers – 2001–09"
          },
          "ascii_yazim": "Tugay Kerimoglu",
          "ek_yazimlar": [
            "Kerimoğlu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Yunus Emre Konak",
          "kanit": {
            "kaynak": "pl",
            "kayit": "Yunus Emre Konak – Brentford – 2024–25"
          },
          "ascii_yazim": "Yunus Emre Konak",
          "ek_yazimlar": [
            "Konak"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Alpay Özalan",
          "kanit": {
            "kaynak": "pl",
            "kayit": "Alpay Özalan – Aston Villa – 2000–04"
          },
          "ascii_yazim": "Alpay Ozalan",
          "ek_yazimlar": [
            "Alpay",
            "Özalan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Tuncay Şanlı",
          "kanit": {
            "kaynak": "pl",
            "kayit": "Tuncay Şanlı – Middlesbrough , Stoke City , Bolton Wanderers – 2007–12"
          },
          "ascii_yazim": "Tuncay Sanli",
          "ek_yazimlar": [
            "Şanlı"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Nuri Şahin",
          "kanit": {
            "kaynak": "pl",
            "kayit": "Nuri Şahin – Liverpool – 2012–13"
          },
          "ascii_yazim": "Nuri Sahin",
          "ek_yazimlar": [
            "Şahin"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Çağlar Söyüncü",
          "kanit": {
            "kaynak": "pl",
            "kayit": "Çağlar Söyüncü – Leicester City – 2018–23"
          },
          "ascii_yazim": "Caglar Soyuncu",
          "ek_yazimlar": [
            "Söyüncü"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Hakan Şükür",
          "kanit": {
            "kaynak": "pl",
            "kayit": "Hakan Şükür – Blackburn Rovers – 2002–03"
          },
          "ascii_yazim": "Hakan Sukur",
          "ek_yazimlar": [
            "Şükür"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Gökhan Töre",
          "kanit": {
            "kaynak": "pl",
            "kayit": "Gökhan Töre – West Ham United – 2016–17"
          },
          "ascii_yazim": "Gokhan Tore",
          "ek_yazimlar": [
            "Töre"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Cenk Tosun",
          "kanit": {
            "kaynak": "pl",
            "kayit": "Cenk Tosun – Everton , Crystal Palace – 2017–22"
          },
          "ascii_yazim": "Cenk Tosun",
          "ek_yazimlar": [
            "Tosun"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ozan Tufan",
          "kanit": {
            "kaynak": "pl",
            "kayit": "Ozan Tufan – Watford – 2021–22"
          },
          "ascii_yazim": "Ozan Tufan",
          "ek_yazimlar": [
            "Tufan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Enes Ünal",
          "kanit": {
            "kaynak": "pl",
            "kayit": "Enes Ünal – Bournemouth – 2023–26"
          },
          "ascii_yazim": "Enes Unal",
          "ek_yazimlar": [
            "Ünal"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Cengiz Ünder",
          "kanit": {
            "kaynak": "pl",
            "kayit": "Cengiz Ünder – Leicester City – 2020–21"
          },
          "ascii_yazim": "Cengiz Under",
          "ek_yazimlar": [
            "Ünder"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Hakan Ünsal",
          "kanit": {
            "kaynak": "pl",
            "kayit": "Hakan Ünsal – Blackburn Rovers – 2001–02"
          },
          "ascii_yazim": "Hakan Unsal",
          "ek_yazimlar": [
            "Ünsal"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Okay Yokuşlu",
          "kanit": {
            "kaynak": "pl",
            "kayit": "Okay Yokuşlu – West Bromwich Albion – 2020–21"
          },
          "ascii_yazim": "Okay Yokuslu",
          "ek_yazimlar": [
            "Yokuşlu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "pl"
      ],
      "benzer_havuz_grubu": "yurtdisi-pl",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-27",
      "konu": "Yurt dışı / Serie A",
      "soru": "Serie A’da oynamış bir Türk futbolcu söyle.",
      "sinirlar": "Kaynakta Türkiye başlığı altında listelenen futbolcular. En az bir lig maçı; alt lig, altyapı ve yalnız sözleşme imzalayanlar dahil değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 23,
      "cevaplar": [
        {
          "ad": "Kaan Ayhan",
          "kanit": {
            "kaynak": "ita",
            "kayit": "Kaan Ayhan – Sassuolo – 2020–23"
          },
          "ascii_yazim": "Kaan Ayhan",
          "ek_yazimlar": [
            "Ayhan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Hakan Çalhanoğlu",
          "kanit": {
            "kaynak": "ita",
            "kayit": "Hakan Çalhanoğlu – Milan, Inter – 2017–"
          },
          "ascii_yazim": "Hakan Calhanoglu",
          "ek_yazimlar": [
            "Çalhanoğlu"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Zeki Çelik",
          "kanit": {
            "kaynak": "ita",
            "kayit": "Zeki Çelik – Roma, Juventus – 2022–"
          },
          "ascii_yazim": "Zeki Celik",
          "ek_yazimlar": [
            "Çelik"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Mert Çetin",
          "kanit": {
            "kaynak": "ita",
            "kayit": "Mert Çetin – Roma, Verona, Lecce – 2019–23"
          },
          "ascii_yazim": "Mert Cetin",
          "ek_yazimlar": [
            "Çetin"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ümit Davala",
          "kanit": {
            "kaynak": "ita",
            "kayit": "Ümit Davala – Milan – 2001–02"
          },
          "ascii_yazim": "Umit Davala",
          "ek_yazimlar": [
            "Davala"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Merih Demiral",
          "kanit": {
            "kaynak": "ita",
            "kayit": "Merih Demiral – Sassuolo, Juventus, Atalanta – 2018–23"
          },
          "ascii_yazim": "Merih Demiral",
          "ek_yazimlar": [
            "Demiral"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Bülent Esel",
          "kanit": {
            "kaynak": "ita",
            "kayit": "Bülent Esel – Spal – 1951–54"
          },
          "ascii_yazim": "Bulent Esel",
          "ek_yazimlar": [
            "Bulent Esel",
            "Esel"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Bülent Eken",
          "kanit": {
            "kaynak": "ita",
            "kayit": "Bülent Eken – Palermo – 1951–52"
          },
          "ascii_yazim": "Bulent Eken",
          "ek_yazimlar": [
            "Eken"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Can Bartu",
          "kanit": {
            "kaynak": "ita",
            "kayit": "Can Bartu – Fiorentina, Venezia, Lazio – 1961–67"
          },
          "ascii_yazim": "Can Bartu",
          "ek_yazimlar": [
            "Bartu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Emre Belözoğlu",
          "kanit": {
            "kaynak": "ita",
            "kayit": "Emre Belözoğlu – Inter – 2001–05"
          },
          "ascii_yazim": "Emre Belozoglu",
          "ek_yazimlar": [
            "Belözoğlu"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Hakan Şükür",
          "kanit": {
            "kaynak": "ita",
            "kayit": "Hakan Şükür – Torino, Inter, Parma – 1995–96, 2000–02"
          },
          "ascii_yazim": "Hakan Sukur",
          "ek_yazimlar": [
            "Şükür"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Emirhan İlkhan",
          "kanit": {
            "kaynak": "ita",
            "kayit": "Emirhan İlkhan – Torino , Sampdoria – 2022–23, 2025–"
          },
          "ascii_yazim": "Emirhan Ilkhan",
          "ek_yazimlar": [
            "İlkhan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Semih Kılıçsoy",
          "kanit": {
            "kaynak": "ita",
            "kayit": "Semih Kılıçsoy – Cagliari – 2025–26"
          },
          "ascii_yazim": "Semih Kilicsoy",
          "ek_yazimlar": [
            "Kılıçsoy"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Lefter Küçükandonyadis",
          "kanit": {
            "kaynak": "ita",
            "kayit": "Lefter Küçükandonyadis – Fiorentina – 1951–52"
          },
          "ascii_yazim": "Lefter Kucukandonyadis",
          "ek_yazimlar": [
            "Lefter",
            "Küçükandonyadis"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Berkan Kutlu",
          "kanit": {
            "kaynak": "ita",
            "kayit": "Berkan Kutlu – Genoa – 2023–24"
          },
          "ascii_yazim": "Berkan Kutlu",
          "ek_yazimlar": [
            "Kutlu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Mert Müldür",
          "kanit": {
            "kaynak": "ita",
            "kayit": "Mert Müldür – Sassuolo – 2019–23"
          },
          "ascii_yazim": "Mert Muldur",
          "ek_yazimlar": [
            "Müldür"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Metin Oktay",
          "kanit": {
            "kaynak": "ita",
            "kayit": "Metin Oktay – Palermo – 1961–62"
          },
          "ascii_yazim": "Metin Oktay",
          "ek_yazimlar": [
            "Oktay"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Okan Buruk",
          "kanit": {
            "kaynak": "ita",
            "kayit": "Okan Buruk – Inter – 2001–04"
          },
          "ascii_yazim": "Okan Buruk",
          "ek_yazimlar": [
            "Buruk"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Şükrü Gülesin",
          "kanit": {
            "kaynak": "ita",
            "kayit": "Şükrü Gülesin – Palermo, Lazio – 1950–53"
          },
          "ascii_yazim": "Sukru Gulesin",
          "ek_yazimlar": [
            "Gülesin"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Salih Uçan",
          "kanit": {
            "kaynak": "ita",
            "kayit": "Salih Uçan – Roma, Empoli – 2014–16, 2018–19"
          },
          "ascii_yazim": "Salih Ucan",
          "ek_yazimlar": [
            "Uçan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Cengiz Ünder",
          "kanit": {
            "kaynak": "ita",
            "kayit": "Cengiz Ünder – Roma – 2017–20"
          },
          "ascii_yazim": "Cengiz Under",
          "ek_yazimlar": [
            "Ünder"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "İsak Vural",
          "kanit": {
            "kaynak": "ita",
            "kayit": "İsak Vural – Pisa – 2025–26"
          },
          "ascii_yazim": "Isak Vural",
          "ek_yazimlar": [
            "Vural"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Kenan Yıldız",
          "kanit": {
            "kaynak": "ita",
            "kayit": "Kenan Yıldız – Juventus – 2023–"
          },
          "ascii_yazim": "Kenan Yildiz",
          "ek_yazimlar": [
            "Yıldız"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "ita"
      ],
      "benzer_havuz_grubu": "yurtdisi-ita",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-28",
      "konu": "Yurt dışı / La Liga",
      "soru": "La Liga’da forma giymiş bir Türk futbolcu hatırlıyor musun?",
      "sinirlar": "Kaynakta Türkiye başlığı altında listelenen futbolcular. En az bir lig maçı; alt lig, altyapı ve yalnız sözleşme imzalayanlar dahil değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 24,
      "cevaplar": [
        {
          "ad": "Hamit Altıntop",
          "kanit": {
            "kaynak": "spa",
            "kayit": "Hamit Altıntop – Real Madrid – 2011–12"
          },
          "ascii_yazim": "Hamit Altintop",
          "ek_yazimlar": [
            "Altıntop"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Emre Belözoğlu",
          "kanit": {
            "kaynak": "spa",
            "kayit": "Emre Belözoğlu – Atlético Madrid – 2012–13"
          },
          "ascii_yazim": "Emre Belozoglu",
          "ek_yazimlar": [
            "Belözoğlu"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Emre Çolak",
          "kanit": {
            "kaynak": "spa",
            "kayit": "Emre Çolak – Deportivo – 2016–18"
          },
          "ascii_yazim": "Emre Colak",
          "ek_yazimlar": [
            "Çolak"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Oktay Derelioğlu",
          "kanit": {
            "kaynak": "spa",
            "kayit": "Oktay Derelioğlu – Las Palmas – 2000–01"
          },
          "ascii_yazim": "Oktay Derelioglu",
          "ek_yazimlar": [
            "Derelioğlu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Arif Erdem",
          "kanit": {
            "kaynak": "spa",
            "kayit": "Arif Erdem – Real Sociedad – 2000–01"
          },
          "ascii_yazim": "Arif Erdem",
          "ek_yazimlar": [
            "Erdem"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Arda Güler",
          "kanit": {
            "kaynak": "spa",
            "kayit": "Arda Güler – Real Madrid – 2023–"
          },
          "ascii_yazim": "Arda Guler",
          "ek_yazimlar": [
            "Güler"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Serdar Gürler",
          "kanit": {
            "kaynak": "spa",
            "kayit": "Serdar Gürler – Huesca – 2018–19"
          },
          "ascii_yazim": "Serdar Gurler",
          "ek_yazimlar": [
            "Gürler"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Nihat Kahveci",
          "kanit": {
            "kaynak": "spa",
            "kayit": "Nihat Kahveci – Real Sociedad , Villarreal – 2001–09"
          },
          "ascii_yazim": "Nihat Kahveci",
          "ek_yazimlar": [
            "Kahveci"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "İbrahim Kaş",
          "kanit": {
            "kaynak": "spa",
            "kayit": "İbrahim Kaş – Getafe – 2008–09"
          },
          "ascii_yazim": "Ibrahim Kas",
          "ek_yazimlar": [
            "Kaş"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Tayfun Korkut",
          "kanit": {
            "kaynak": "spa",
            "kayit": "Tayfun Korkut – Real Sociedad , Espanyol – 2000–04"
          },
          "ascii_yazim": "Tayfun Korkut",
          "ek_yazimlar": [
            "Korkut"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "İsmail Köybaşı",
          "kanit": {
            "kaynak": "spa",
            "kayit": "İsmail Köybaşı – Granada – 2019–20"
          },
          "ascii_yazim": "Ismail Koybasi",
          "ek_yazimlar": [
            "Köybaşı"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Ersen Martin",
          "kanit": {
            "kaynak": "spa",
            "kayit": "Ersen Martin – Recreativo – 2007–09"
          },
          "ascii_yazim": "Ersen Martin",
          "ek_yazimlar": [
            "Martin"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Mehmet Aurélio",
          "kanit": {
            "kaynak": "spa",
            "kayit": "Mehmet Aurélio – Betis – 2008–09"
          },
          "ascii_yazim": "Mehmet Aurelio",
          "ek_yazimlar": [
            "Mehmet Aurelio",
            "Marco Aurelio",
            "Aurélio"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Emre Mor",
          "kanit": {
            "kaynak": "spa",
            "kayit": "Emre Mor – Celta – 2017–19, 20–21"
          },
          "ascii_yazim": "Emre Mor",
          "ek_yazimlar": [
            "Mor"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Cenk Özkacar",
          "kanit": {
            "kaynak": "spa",
            "kayit": "Cenk Özkacar – Valencia , Valladolid – 2022–25"
          },
          "ascii_yazim": "Cenk Ozkacar",
          "ek_yazimlar": [
            "Özkacar"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Rüştü Reçber",
          "kanit": {
            "kaynak": "spa",
            "kayit": "Rüştü Reçber – Barcelona – 2003–04"
          },
          "ascii_yazim": "Rustu Recber",
          "ek_yazimlar": [
            "Reçber"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Nuri Şahin",
          "kanit": {
            "kaynak": "spa",
            "kayit": "Nuri Şahin – Real Madrid – 2011–12"
          },
          "ascii_yazim": "Nuri Sahin",
          "ek_yazimlar": [
            "Şahin"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Çağlar Söyüncü",
          "kanit": {
            "kaynak": "spa",
            "kayit": "Çağlar Söyüncü – Atlético Madrid – 2023–24"
          },
          "ascii_yazim": "Caglar Soyuncu",
          "ek_yazimlar": [
            "Söyüncü"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Mehmet Topal",
          "kanit": {
            "kaynak": "spa",
            "kayit": "Mehmet Topal – Valencia – 2010–12"
          },
          "ascii_yazim": "Mehmet Topal",
          "ek_yazimlar": [
            "Topal"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Arda Turan",
          "kanit": {
            "kaynak": "spa",
            "kayit": "Arda Turan – Atlético Madrid , Barcelona – 2011–17"
          },
          "ascii_yazim": "Arda Turan",
          "ek_yazimlar": [
            "Turan"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Enes Ünal",
          "kanit": {
            "kaynak": "spa",
            "kayit": "Enes Ünal – Villarreal , Levante , Valladolid , Getafe – 2017–24, 26–"
          },
          "ascii_yazim": "Enes Unal",
          "ek_yazimlar": [
            "Ünal"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Naci Ünüvar",
          "kanit": {
            "kaynak": "spa",
            "kayit": "Naci Ünüvar – Espanyol – 2024–25"
          },
          "ascii_yazim": "Naci Unuvar",
          "ek_yazimlar": [
            "Ünüvar"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Bertuğ Yıldırım",
          "kanit": {
            "kaynak": "spa",
            "kayit": "Bertuğ Yıldırım – Getafe – 2024–25"
          },
          "ascii_yazim": "Bertug Yildirim",
          "ek_yazimlar": [
            "Yıldırım"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Okay Yokuşlu",
          "kanit": {
            "kaynak": "spa",
            "kayit": "Okay Yokuşlu – Celta , Getafe – 2018–21, 21–22"
          },
          "ascii_yazim": "Okay Yokuslu",
          "ek_yazimlar": [
            "Yokuşlu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "spa"
      ],
      "benzer_havuz_grubu": "yurtdisi-spa",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-29",
      "konu": "Yurt dışı / Ligue 1",
      "soru": "Fransa’da Ligue 1 maçı oynamış bir Türk futbolcu söyle.",
      "sinirlar": "Kaynakta Türkiye başlığı altında listelenen futbolcular. En az bir lig maçı; alt lig, altyapı ve yalnız sözleşme imzalayanlar dahil değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 19,
      "cevaplar": [
        {
          "ad": "Doğan Alemdar",
          "kanit": {
            "kaynak": "fra",
            "kayit": "Doğan Alemdar – Rennes – 2021–23"
          },
          "ascii_yazim": "Dogan Alemdar",
          "ek_yazimlar": [
            "Alemdar"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Umut Bozok",
          "kanit": {
            "kaynak": "fra",
            "kayit": "Umut Bozok – Nîmes , Lorient – 2018–19, 2020–21"
          },
          "ascii_yazim": "Umut Bozok",
          "ek_yazimlar": [
            "Bozok"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Zeki Çelik",
          "kanit": {
            "kaynak": "fra",
            "kayit": "Zeki Çelik – Lille – 2018–22"
          },
          "ascii_yazim": "Zeki Celik",
          "ek_yazimlar": [
            "Çelik"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Mevlüt Erdinç",
          "kanit": {
            "kaynak": "fra",
            "kayit": "Mevlüt Erdinç – Sochaux , Paris SG , Rennes , Saint-Étienne , Guingamp , Metz – 2005–17"
          },
          "ascii_yazim": "Mevlut Erdinc",
          "ek_yazimlar": [
            "Erdinç"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Metehan Güçlü",
          "kanit": {
            "kaynak": "fra",
            "kayit": "Metehan Güçlü – Paris SG – 2018–19"
          },
          "ascii_yazim": "Metehan Guclu",
          "ek_yazimlar": [
            "Güçlü"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Serdar Gürler",
          "kanit": {
            "kaynak": "fra",
            "kayit": "Serdar Gürler – Sochaux – 2009–10"
          },
          "ascii_yazim": "Serdar Gurler",
          "ek_yazimlar": [
            "Gürler"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Deniz Hümmet",
          "kanit": {
            "kaynak": "fra",
            "kayit": "Deniz Hümmet – Troyes – 2015–16"
          },
          "ascii_yazim": "Deniz Hummet",
          "ek_yazimlar": [
            "Hümmet"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Hasan Kabze",
          "kanit": {
            "kaynak": "fra",
            "kayit": "Hasan Kabze – Montpellier – 2010–12"
          },
          "ascii_yazim": "Hasan Kabze",
          "ek_yazimlar": [
            "Kabze"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Colin Kazim-Richards",
          "kanit": {
            "kaynak": "fra",
            "kayit": "Colin Kazim-Richards – Toulouse – 2009–10"
          },
          "ascii_yazim": "Colin Kazim-Richards",
          "ek_yazimlar": [
            "Colin Kazım Richards",
            "Colin Kazım",
            "Kazım Kazım",
            "Kazim Richards",
            "Kazim-Richards"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Lefter Küçükandonyadis",
          "kanit": {
            "kaynak": "fra",
            "kayit": "Lefter Küçükandonyadis – Nice – 1952–53"
          },
          "ascii_yazim": "Lefter Kucukandonyadis",
          "ek_yazimlar": [
            "Lefter",
            "Küçükandonyadis"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Berke Özer",
          "kanit": {
            "kaynak": "fra",
            "kayit": "Berke Özer – Lille – 2025–"
          },
          "ascii_yazim": "Berke Ozer",
          "ek_yazimlar": [
            "Özer"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Yusuf Sarı",
          "kanit": {
            "kaynak": "fra",
            "kayit": "Yusuf Sari – Marseille – 2017–18"
          },
          "ascii_yazim": "Yusuf Sari",
          "ek_yazimlar": [
            "Sarı"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Atila Turan",
          "kanit": {
            "kaynak": "fra",
            "kayit": "Atila Turan – Reims – 2013–14, 2015–16"
          },
          "ascii_yazim": "Atila Turan",
          "ek_yazimlar": [
            "Turan"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Bülent Üçüncü",
          "kanit": {
            "kaynak": "fra",
            "kayit": "Bülent Üçüncü – Lorient – 1998–99"
          },
          "ascii_yazim": "Bulent Ucuncu",
          "ek_yazimlar": [
            "Üçüncü"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Cengiz Ünder",
          "kanit": {
            "kaynak": "fra",
            "kayit": "Cengiz Ünder – Marseille – 2021–23"
          },
          "ascii_yazim": "Cengiz Under",
          "ek_yazimlar": [
            "Ünder"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Engin Verel",
          "kanit": {
            "kaynak": "fra",
            "kayit": "Engin Verel – Lille – 1981–83"
          },
          "ascii_yazim": "Engin Verel",
          "ek_yazimlar": [
            "Verel"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Yusuf Yazıcı",
          "kanit": {
            "kaynak": "fra",
            "kayit": "Yusuf Yazıcı – Lille – 2019–24"
          },
          "ascii_yazim": "Yusuf Yazici",
          "ek_yazimlar": [
            "Yazıcı"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Bertuğ Yıldırım",
          "kanit": {
            "kaynak": "fra",
            "kayit": "Bertuğ Yıldırım – Rennes – 2023–24, 2025–26"
          },
          "ascii_yazim": "Bertug Yildirim",
          "ek_yazimlar": [
            "Yıldırım"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Burak Yılmaz",
          "kanit": {
            "kaynak": "fra",
            "kayit": "Burak Yılmaz – Lille – 2020–22"
          },
          "ascii_yazim": "Burak Yilmaz",
          "ek_yazimlar": [
            "Yılmaz"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "fra"
      ],
      "benzer_havuz_grubu": "yurtdisi-fra",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-30",
      "konu": "Yurt dışı / Premier League kulüpleri",
      "soru": "Premier League’de bir Türk futbolcu oynatmış kulüp yaz.",
      "sinirlar": "Kaynakta Türkiye başlığındaki bir futbolcunun en az bir üst lig maçına çıktığı kulüpler. 2026-27’de ilk kez oluşan bağlantılar dahil değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 22,
      "cevaplar": [
        {
          "ad": "Bolton Wanderers",
          "kanit": {
            "kaynak": "pl",
            "futbolcu": "Bülent Akın",
            "kayit": "Bülent Akın – Bolton Wanderers – 2002–03"
          },
          "ascii_yazim": "Bolton Wanderers",
          "ek_yazimlar": [
            "Bolton"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Blackburn Rovers",
          "kanit": {
            "kaynak": "pl",
            "futbolcu": "Yıldıray Baştürk",
            "kayit": "Yıldıray Baştürk – Blackburn Rovers – 2009–10"
          },
          "ascii_yazim": "Blackburn Rovers",
          "ek_yazimlar": [
            "Blackburn"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Manchester United",
          "kanit": {
            "kaynak": "pl",
            "futbolcu": "Altay Bayındır",
            "kayit": "Altay Bayındır – Manchester United – 2024–26"
          },
          "ascii_yazim": "Manchester United",
          "ek_yazimlar": [
            "Man United",
            "Man Utd"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Newcastle United",
          "kanit": {
            "kaynak": "pl",
            "futbolcu": "Emre Belözoğlu",
            "kayit": "Emre Belözoğlu – Newcastle United – 2005–08"
          },
          "ascii_yazim": "Newcastle United",
          "ek_yazimlar": [
            "Newcastle"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Brentford",
          "kanit": {
            "kaynak": "pl",
            "futbolcu": "Halil Dervişoğlu",
            "kayit": "Halil Dervişoğlu – Brentford – 2022–23"
          },
          "ascii_yazim": "Brentford",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Fulham",
          "kanit": {
            "kaynak": "pl",
            "futbolcu": "Kerim Frei",
            "kayit": "Kerim Frei – Fulham – 2011–13"
          },
          "ascii_yazim": "Fulham",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Leicester City",
          "kanit": {
            "kaynak": "pl",
            "futbolcu": "Mustafa İzzet",
            "kayit": "Muzzy Izzet ( 248 ) – Leicester City , Birmingham City – 1996–2002, 2003–06"
          },
          "ascii_yazim": "Leicester City",
          "ek_yazimlar": [
            "Leicester"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Birmingham City",
          "kanit": {
            "kaynak": "pl",
            "futbolcu": "Mustafa İzzet",
            "kayit": "Muzzy Izzet ( 248 ) – Leicester City , Birmingham City – 1996–2002, 2003–06"
          },
          "ascii_yazim": "Birmingham City",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Liverpool",
          "kanit": {
            "kaynak": "pl",
            "futbolcu": "Ozan Kabak",
            "kayit": "Ozan Kabak – Liverpool , Norwich City – 2020–22"
          },
          "ascii_yazim": "Liverpool",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Norwich City",
          "kanit": {
            "kaynak": "pl",
            "futbolcu": "Ozan Kabak",
            "kayit": "Ozan Kabak – Liverpool , Norwich City – 2020–22"
          },
          "ascii_yazim": "Norwich City",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Brighton & Hove Albion",
          "kanit": {
            "kaynak": "pl",
            "futbolcu": "Ferdi Kadıoğlu",
            "kayit": "Ferdi Kadıoğlu – Brighton & Hove Albion – 2024–"
          },
          "ascii_yazim": "Brighton & Hove Albion",
          "ek_yazimlar": [
            "Brighton"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Reading",
          "kanit": {
            "kaynak": "pl",
            "futbolcu": "Jem Karacan",
            "kayit": "Jem Karacan – Reading – 2012–13"
          },
          "ascii_yazim": "Reading",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Sheffield United",
          "kanit": {
            "kaynak": "pl",
            "futbolcu": "Colin Kazim-Richards",
            "kayit": "Colin Kazim-Richards – Sheffield United – 2006–07"
          },
          "ascii_yazim": "Sheffield United",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Aston Villa",
          "kanit": {
            "kaynak": "pl",
            "futbolcu": "Alpay Özalan",
            "kayit": "Alpay Özalan – Aston Villa – 2000–04"
          },
          "ascii_yazim": "Aston Villa",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Middlesbrough",
          "kanit": {
            "kaynak": "pl",
            "futbolcu": "Tuncay Şanlı",
            "kayit": "Tuncay Şanlı – Middlesbrough , Stoke City , Bolton Wanderers – 2007–12"
          },
          "ascii_yazim": "Middlesbrough",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Stoke City",
          "kanit": {
            "kaynak": "pl",
            "futbolcu": "Tuncay Şanlı",
            "kayit": "Tuncay Şanlı – Middlesbrough , Stoke City , Bolton Wanderers – 2007–12"
          },
          "ascii_yazim": "Stoke City",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "West Ham United",
          "kanit": {
            "kaynak": "pl",
            "futbolcu": "Gökhan Töre",
            "kayit": "Gökhan Töre – West Ham United – 2016–17"
          },
          "ascii_yazim": "West Ham United",
          "ek_yazimlar": [
            "West Ham"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Everton",
          "kanit": {
            "kaynak": "pl",
            "futbolcu": "Cenk Tosun",
            "kayit": "Cenk Tosun – Everton , Crystal Palace – 2017–22"
          },
          "ascii_yazim": "Everton",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Crystal Palace",
          "kanit": {
            "kaynak": "pl",
            "futbolcu": "Cenk Tosun",
            "kayit": "Cenk Tosun – Everton , Crystal Palace – 2017–22"
          },
          "ascii_yazim": "Crystal Palace",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Watford",
          "kanit": {
            "kaynak": "pl",
            "futbolcu": "Ozan Tufan",
            "kayit": "Ozan Tufan – Watford – 2021–22"
          },
          "ascii_yazim": "Watford",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Bournemouth",
          "kanit": {
            "kaynak": "pl",
            "futbolcu": "Enes Ünal",
            "kayit": "Enes Ünal – Bournemouth – 2023–26"
          },
          "ascii_yazim": "Bournemouth",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "West Bromwich Albion",
          "kanit": {
            "kaynak": "pl",
            "futbolcu": "Okay Yokuşlu",
            "kayit": "Okay Yokuşlu – West Bromwich Albion – 2020–21"
          },
          "ascii_yazim": "West Bromwich Albion",
          "ek_yazimlar": [
            "West Brom"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "pl"
      ],
      "benzer_havuz_grubu": "yurtdisi-pl",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-31",
      "konu": "Yurt dışı / Serie A kulüpleri",
      "soru": "Serie A’da bir Türk futbolcu oynatmış kulüp yaz.",
      "sinirlar": "Kaynakta Türkiye başlığındaki bir futbolcunun en az bir üst lig maçına çıktığı kulüpler. 2026-27’de ilk kez oluşan bağlantılar dahil değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 20,
      "cevaplar": [
        {
          "ad": "Sassuolo",
          "kanit": {
            "kaynak": "ita",
            "futbolcu": "Kaan Ayhan",
            "kayit": "Kaan Ayhan – Sassuolo – 2020–23"
          },
          "ascii_yazim": "Sassuolo",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Milan",
          "kanit": {
            "kaynak": "ita",
            "futbolcu": "Hakan Çalhanoğlu",
            "kayit": "Hakan Çalhanoğlu – Milan, Inter – 2017–"
          },
          "ascii_yazim": "Milan",
          "ek_yazimlar": [
            "AC Milan"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Inter",
          "kanit": {
            "kaynak": "ita",
            "futbolcu": "Hakan Çalhanoğlu",
            "kayit": "Hakan Çalhanoğlu – Milan, Inter – 2017–"
          },
          "ascii_yazim": "Inter",
          "ek_yazimlar": [
            "Internazionale",
            "Inter Milan"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Roma",
          "kanit": {
            "kaynak": "ita",
            "futbolcu": "Zeki Çelik",
            "kayit": "Zeki Çelik – Roma, Juventus – 2022–"
          },
          "ascii_yazim": "Roma",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Juventus",
          "kanit": {
            "kaynak": "ita",
            "futbolcu": "Zeki Çelik",
            "kayit": "Zeki Çelik – Roma, Juventus – 2022–"
          },
          "ascii_yazim": "Juventus",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Hellas Verona",
          "kanit": {
            "kaynak": "ita",
            "futbolcu": "Mert Çetin",
            "kayit": "Mert Çetin – Roma, Verona, Lecce – 2019–23"
          },
          "ascii_yazim": "Hellas Verona",
          "ek_yazimlar": [
            "Verona"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Lecce",
          "kanit": {
            "kaynak": "ita",
            "futbolcu": "Mert Çetin",
            "kayit": "Mert Çetin – Roma, Verona, Lecce – 2019–23"
          },
          "ascii_yazim": "Lecce",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Atalanta",
          "kanit": {
            "kaynak": "ita",
            "futbolcu": "Merih Demiral",
            "kayit": "Merih Demiral – Sassuolo, Juventus, Atalanta – 2018–23"
          },
          "ascii_yazim": "Atalanta",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "SPAL",
          "kanit": {
            "kaynak": "ita",
            "futbolcu": "Bülent Esel",
            "kayit": "Bülent Esel – Spal – 1951–54"
          },
          "ascii_yazim": "SPAL",
          "ek_yazimlar": [
            "Spal"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Palermo",
          "kanit": {
            "kaynak": "ita",
            "futbolcu": "Bülent Eken",
            "kayit": "Bülent Eken – Palermo – 1951–52"
          },
          "ascii_yazim": "Palermo",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Fiorentina",
          "kanit": {
            "kaynak": "ita",
            "futbolcu": "Can Bartu",
            "kayit": "Can Bartu – Fiorentina, Venezia, Lazio – 1961–67"
          },
          "ascii_yazim": "Fiorentina",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Venezia",
          "kanit": {
            "kaynak": "ita",
            "futbolcu": "Can Bartu",
            "kayit": "Can Bartu – Fiorentina, Venezia, Lazio – 1961–67"
          },
          "ascii_yazim": "Venezia",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Lazio",
          "kanit": {
            "kaynak": "ita",
            "futbolcu": "Can Bartu",
            "kayit": "Can Bartu – Fiorentina, Venezia, Lazio – 1961–67"
          },
          "ascii_yazim": "Lazio",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Torino",
          "kanit": {
            "kaynak": "ita",
            "futbolcu": "Hakan Şükür",
            "kayit": "Hakan Şükür – Torino, Inter, Parma – 1995–96, 2000–02"
          },
          "ascii_yazim": "Torino",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Parma",
          "kanit": {
            "kaynak": "ita",
            "futbolcu": "Hakan Şükür",
            "kayit": "Hakan Şükür – Torino, Inter, Parma – 1995–96, 2000–02"
          },
          "ascii_yazim": "Parma",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Sampdoria",
          "kanit": {
            "kaynak": "ita",
            "futbolcu": "Emirhan İlkhan",
            "kayit": "Emirhan İlkhan – Torino , Sampdoria – 2022–23, 2025–"
          },
          "ascii_yazim": "Sampdoria",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Cagliari",
          "kanit": {
            "kaynak": "ita",
            "futbolcu": "Semih Kılıçsoy",
            "kayit": "Semih Kılıçsoy – Cagliari – 2025–26"
          },
          "ascii_yazim": "Cagliari",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Genoa",
          "kanit": {
            "kaynak": "ita",
            "futbolcu": "Berkan Kutlu",
            "kayit": "Berkan Kutlu – Genoa – 2023–24"
          },
          "ascii_yazim": "Genoa",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Empoli",
          "kanit": {
            "kaynak": "ita",
            "futbolcu": "Salih Uçan",
            "kayit": "Salih Uçan – Roma, Empoli – 2014–16, 2018–19"
          },
          "ascii_yazim": "Empoli",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Pisa",
          "kanit": {
            "kaynak": "ita",
            "futbolcu": "İsak Vural",
            "kayit": "İsak Vural – Pisa – 2025–26"
          },
          "ascii_yazim": "Pisa",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "ita"
      ],
      "benzer_havuz_grubu": "yurtdisi-ita",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-32",
      "konu": "Yurt dışı / Bundesliga kulüpleri",
      "soru": "Bundesliga’da bir Türk futbolcu oynatmış kulüp yaz.",
      "sinirlar": "Kaynakta Türkiye başlığındaki bir futbolcunun en az bir üst lig maçına çıktığı kulüpler. 2026-27’de ilk kez oluşan bağlantılar dahil değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 35,
      "cevaplar": [
        {
          "ad": "Borussia Dortmund",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Mehmet Akgün",
            "kayit": "Mehmet Akgün – Borussia Dortmund – 2004–05, 2007–08"
          },
          "ascii_yazim": "Borussia Dortmund",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "VfL Bochum",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Fatih Akyel",
            "kayit": "Fatih Akyel – VfL Bochum – 2004–05"
          },
          "ascii_yazim": "VfL Bochum",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Werder Bremen",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Erhan Albayrak",
            "kayit": "Erhan Albayrak – Werder Bremen , Arminia Bielefeld – 1995–96, 2002–03"
          },
          "ascii_yazim": "Werder Bremen",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Arminia Bielefeld",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Erhan Albayrak",
            "kayit": "Erhan Albayrak – Werder Bremen , Arminia Bielefeld – 1995–96, 2002–03"
          },
          "ascii_yazim": "Arminia Bielefeld",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Hamburger SV",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Batuhan Altıntaş",
            "kayit": "Batuhan Altıntaş – Hamburger SV – 2015–16"
          },
          "ascii_yazim": "Hamburger SV",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "1. FC Kaiserslautern",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Halil Altıntop",
            "kayit": "Halil Altıntop – 1. FC Kaiserslautern , Schalke 04 , Eintracht Frankfurt , FC Augsburg – 2003–11, 2013–17"
          },
          "ascii_yazim": "1. FC Kaiserslautern",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Schalke 04",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Halil Altıntop",
            "kayit": "Halil Altıntop – 1. FC Kaiserslautern , Schalke 04 , Eintracht Frankfurt , FC Augsburg – 2003–11, 2013–17"
          },
          "ascii_yazim": "Schalke 04",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Eintracht Frankfurt",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Halil Altıntop",
            "kayit": "Halil Altıntop – 1. FC Kaiserslautern , Schalke 04 , Eintracht Frankfurt , FC Augsburg – 2003–11, 2013–17"
          },
          "ascii_yazim": "Eintracht Frankfurt",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "FC Augsburg",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Halil Altıntop",
            "kayit": "Halil Altıntop – 1. FC Kaiserslautern , Schalke 04 , Eintracht Frankfurt , FC Augsburg – 2003–11, 2013–17"
          },
          "ascii_yazim": "FC Augsburg",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Bayern Münih",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Hamit Altıntop",
            "kayit": "Hamit Altıntop – Schalke 04 , Bayern Munich , Darmstadt 98 – 2003–11, 2016–17"
          },
          "ascii_yazim": "Bayern Munih",
          "ek_yazimlar": [
            "Bayern Munich",
            "Bayern München",
            "Bayern"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Darmstadt 98",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Hamit Altıntop",
            "kayit": "Hamit Altıntop – Schalke 04 , Bayern Munich , Darmstadt 98 – 2003–11, 2016–17"
          },
          "ascii_yazim": "Darmstadt 98",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Energie Cottbus",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Çağdaş Atan",
            "kayit": "Çağdaş Atan – Energie Cottbus – 2008–09"
          },
          "ascii_yazim": "Energie Cottbus",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Bayer Leverkusen",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Okan Aydın",
            "kayit": "Okan Aydın – Bayer Leverkusen – 2012–13"
          },
          "ascii_yazim": "Bayer Leverkusen",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Fortuna Düsseldorf",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Kaan Ayhan",
            "kayit": "Kaan Ayhan – Schalke 04 , Eintracht Frankfurt , Fortuna Düsseldorf – 2013–16, 2018–20"
          },
          "ascii_yazim": "Fortuna Dusseldorf",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "FC St. Pauli",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Deniz Barış",
            "kayit": "Deniz Barış – FC St. Pauli – 2001–02"
          },
          "ascii_yazim": "FC St. Pauli",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Hertha BSC",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Yıldıray Baştürk",
            "kayit": "Yıldıray Baştürk – VfL Bochum , Bayer Leverkusen , Hertha BSC , VfB Stuttgart – 1997–99, 2000–10"
          },
          "ascii_yazim": "Hertha BSC",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "VfB Stuttgart",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Yıldıray Baştürk",
            "kayit": "Yıldıray Baştürk – VfL Bochum , Bayer Leverkusen , Hertha BSC , VfB Stuttgart – 1997–99, 2000–10"
          },
          "ascii_yazim": "VfB Stuttgart",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Hannover 96",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Ferhat Bıkmaz",
            "kayit": "Ferhat Bıkmaz – Hannover 96 – 2007–08"
          },
          "ascii_yazim": "Hannover 96",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "SC Freiburg",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Onur Bulut",
            "kayit": "Onur Bulut – SC Freiburg – 2016–18"
          },
          "ascii_yazim": "SC Freiburg",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Union Berlin",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Livan Burcu",
            "kayit": "Livan Burcu – Union Berlin – 2025–"
          },
          "ascii_yazim": "Union Berlin",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "1. FC Köln",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Mahmut Çalışkan",
            "kayit": "Mahmut Çalışkan – 1. FC Köln – 1992–93"
          },
          "ascii_yazim": "1. FC Koln",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Wolfsburg",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Tolga Ciğerci",
            "kayit": "Tolga Ciğerci – VfL Wolfsburg , Borussia M'gladbach , Hertha BSC – 2010–16"
          },
          "ascii_yazim": "Wolfsburg",
          "ek_yazimlar": [
            "VfL Wolfsburg"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Borussia Mönchengladbach",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Tolga Ciğerci",
            "kayit": "Tolga Ciğerci – VfL Wolfsburg , Borussia M'gladbach , Hertha BSC – 2010–16"
          },
          "ascii_yazim": "Borussia Monchengladbach",
          "ek_yazimlar": [
            "Mönchengladbach",
            "Gladbach"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "1. FC Nürnberg",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Mehmet Ekici",
            "kayit": "Mehmet Ekici – 1. FC Nürnberg , Werder Bremen – 2010–14"
          },
          "ascii_yazim": "1. FC Nurnberg",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "MSV Duisburg",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Sercan Güvenışık",
            "kayit": "Sercan Güvenışık – MSV Duisburg – 1999–2000"
          },
          "ascii_yazim": "MSV Duisburg",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Hoffenheim",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Ozan Kabak",
            "kayit": "Ozan Kabak – VfB Stuttgart , Schalke 04 , TSG Hoffenheim – 2018–21, 2022–"
          },
          "ascii_yazim": "Hoffenheim",
          "ek_yazimlar": [
            "TSG Hoffenheim",
            "1899 Hoffenheim"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Karlsruher SC",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Oktay Kuday",
            "kayit": "Oktay Kuday – Karlsruher SC – 1997–98"
          },
          "ascii_yazim": "Karlsruher SC",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Mainz 05",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Yunus Mallı",
            "kayit": "Yunus Mallı – Mainz 05 , VfL Wolfsburg , Union Berlin – 2011–21"
          },
          "ascii_yazim": "Mainz 05",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Alemannia Aachen",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Abdulkadir Özgen",
            "kayit": "Abdulkadir Özgen – Alemannia Aachen – 2006–07"
          },
          "ascii_yazim": "Alemannia Aachen",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "SC Paderborn",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Mahir Sağlık",
            "kayit": "Mahir Sağlık – VfL Wolfsburg , Karlsruher SC , SC Paderborn – 2008–09, 2014–15"
          },
          "ascii_yazim": "SC Paderborn",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Greuther Fürth",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Sercan Sararer",
            "kayit": "Sercan Sararer – Greuther Fürth , VfB Stuttgart – 2012–15"
          },
          "ascii_yazim": "Greuther Furth",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Eintracht Braunschweig",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Aykut Ünyazıcı",
            "kayit": "Aykut Ünyazıcı – Eintracht Braunschweig – 1963–65"
          },
          "ascii_yazim": "Eintracht Braunschweig",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "1860 Munich",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Timur Yanyalı",
            "kayit": "Timur Yanyalı – 1860 Munich – 1994–95"
          },
          "ascii_yazim": "1860 Munich",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Hansa Rostock",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Zafer Yelen",
            "kayit": "Zafer Yelen – Hansa Rostock – 2007–08"
          },
          "ascii_yazim": "Hansa Rostock",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Blau-Weiß 90 Berlin",
          "kanit": {
            "kaynak": "ger",
            "futbolcu": "Selçuk Yula",
            "kayit": "Selçuk Yula – Blau-Weiß 90 Berlin – 1986–87"
          },
          "ascii_yazim": "Blau-Weiss 90 Berlin",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "ger"
      ],
      "benzer_havuz_grubu": "yurtdisi-ger",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-33",
      "konu": "Yurt dışı / Ligue 1 kulüpleri",
      "soru": "Ligue 1’de bir Türk futbolcu oynatmış kulüp yaz.",
      "sinirlar": "Kaynakta Türkiye başlığındaki bir futbolcunun en az bir üst lig maçına çıktığı kulüpler. 2026-27’de ilk kez oluşan bağlantılar dahil değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 15,
      "cevaplar": [
        {
          "ad": "Rennes",
          "kanit": {
            "kaynak": "fra",
            "futbolcu": "Doğan Alemdar",
            "kayit": "Doğan Alemdar – Rennes – 2021–23"
          },
          "ascii_yazim": "Rennes",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Nîmes",
          "kanit": {
            "kaynak": "fra",
            "futbolcu": "Umut Bozok",
            "kayit": "Umut Bozok – Nîmes , Lorient – 2018–19, 2020–21"
          },
          "ascii_yazim": "Nimes",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Lorient",
          "kanit": {
            "kaynak": "fra",
            "futbolcu": "Umut Bozok",
            "kayit": "Umut Bozok – Nîmes , Lorient – 2018–19, 2020–21"
          },
          "ascii_yazim": "Lorient",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Lille",
          "kanit": {
            "kaynak": "fra",
            "futbolcu": "Zeki Çelik",
            "kayit": "Zeki Çelik – Lille – 2018–22"
          },
          "ascii_yazim": "Lille",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Sochaux",
          "kanit": {
            "kaynak": "fra",
            "futbolcu": "Mevlüt Erdinç",
            "kayit": "Mevlüt Erdinç – Sochaux , Paris SG , Rennes , Saint-Étienne , Guingamp , Metz – 2005–17"
          },
          "ascii_yazim": "Sochaux",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Paris Saint-Germain",
          "kanit": {
            "kaynak": "fra",
            "futbolcu": "Mevlüt Erdinç",
            "kayit": "Mevlüt Erdinç – Sochaux , Paris SG , Rennes , Saint-Étienne , Guingamp , Metz – 2005–17"
          },
          "ascii_yazim": "Paris Saint-Germain",
          "ek_yazimlar": [
            "PSG",
            "Paris SG"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Saint-Étienne",
          "kanit": {
            "kaynak": "fra",
            "futbolcu": "Mevlüt Erdinç",
            "kayit": "Mevlüt Erdinç – Sochaux , Paris SG , Rennes , Saint-Étienne , Guingamp , Metz – 2005–17"
          },
          "ascii_yazim": "Saint-Etienne",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Guingamp",
          "kanit": {
            "kaynak": "fra",
            "futbolcu": "Mevlüt Erdinç",
            "kayit": "Mevlüt Erdinç – Sochaux , Paris SG , Rennes , Saint-Étienne , Guingamp , Metz – 2005–17"
          },
          "ascii_yazim": "Guingamp",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Metz",
          "kanit": {
            "kaynak": "fra",
            "futbolcu": "Mevlüt Erdinç",
            "kayit": "Mevlüt Erdinç – Sochaux , Paris SG , Rennes , Saint-Étienne , Guingamp , Metz – 2005–17"
          },
          "ascii_yazim": "Metz",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Troyes",
          "kanit": {
            "kaynak": "fra",
            "futbolcu": "Deniz Hümmet",
            "kayit": "Deniz Hümmet – Troyes – 2015–16"
          },
          "ascii_yazim": "Troyes",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Montpellier",
          "kanit": {
            "kaynak": "fra",
            "futbolcu": "Hasan Kabze",
            "kayit": "Hasan Kabze – Montpellier – 2010–12"
          },
          "ascii_yazim": "Montpellier",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Toulouse",
          "kanit": {
            "kaynak": "fra",
            "futbolcu": "Colin Kazim-Richards",
            "kayit": "Colin Kazim-Richards – Toulouse – 2009–10"
          },
          "ascii_yazim": "Toulouse",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Nice",
          "kanit": {
            "kaynak": "fra",
            "futbolcu": "Lefter Küçükandonyadis",
            "kayit": "Lefter Küçükandonyadis – Nice – 1952–53"
          },
          "ascii_yazim": "Nice",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Marseille",
          "kanit": {
            "kaynak": "fra",
            "futbolcu": "Yusuf Sarı",
            "kayit": "Yusuf Sari – Marseille – 2017–18"
          },
          "ascii_yazim": "Marseille",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Reims",
          "kanit": {
            "kaynak": "fra",
            "futbolcu": "Atila Turan",
            "kayit": "Atila Turan – Reims – 2013–14, 2015–16"
          },
          "ascii_yazim": "Reims",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "fra"
      ],
      "benzer_havuz_grubu": "yurtdisi-fra",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-34",
      "konu": "Kulüpler / iki forma",
      "soru": "1992’den bu yana Galatasaray ve Fenerbahçe A takımlarında yer almış bir futbolcu yaz.",
      "sinirlar": "Her iki kulübün A takım kadrosunda da 1992 veya sonrası bir tarihte bulunmak yeterli. Süre alma şartı yok; yalnız altyapı yeterli değil. Doğrudan transfer şart değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 32,
      "cevaplar": [
        {
          "ad": "Mustafa Yücedağ",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Mustafa Yücedağ"
          },
          "ascii_yazim": "Mustafa Yucedag",
          "ek_yazimlar": [
            "Yücedağ"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Benhur Babaoğlu",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Benhur Babaoğlu"
          },
          "ascii_yazim": "Benhur Babaoglu",
          "ek_yazimlar": [
            "Babaoğlu"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Elvir Bolić",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Elvir Bolić"
          },
          "ascii_yazim": "Elvir Bolic",
          "ek_yazimlar": [
            "Bolić"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Emre Belözoğlu",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Emre Belözoğlu"
          },
          "ascii_yazim": "Emre Belozoglu",
          "ek_yazimlar": [
            "Belözoğlu"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Sedat Balkanlı",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Sedat Balkanlı"
          },
          "ascii_yazim": "Sedat Balkanli",
          "ek_yazimlar": [
            "Balkanlı"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Saffet Sancaklı",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Saffet Sancaklı"
          },
          "ascii_yazim": "Saffet Sancakli",
          "ek_yazimlar": [
            "Sancaklı"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Fatih Akyel",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Fatih Akyel"
          },
          "ascii_yazim": "Fatih Akyel",
          "ek_yazimlar": [
            "Akyel"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Mehmet Yozgatlı",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Mehmet Yozgatlı"
          },
          "ascii_yazim": "Mehmet Yozgatli",
          "ek_yazimlar": [
            "Yozgatlı"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Caner Erkin",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Caner Erkin"
          },
          "ascii_yazim": "Caner Erkin",
          "ek_yazimlar": [
            "Erkin"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Mehmet Topal",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Mehmet Topal"
          },
          "ascii_yazim": "Mehmet Topal",
          "ek_yazimlar": [
            "Topal"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Tolga Ciğerci",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Tolga Ciğerci"
          },
          "ascii_yazim": "Tolga Cigerci",
          "ek_yazimlar": [
            "Ciğerci"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Serdar Aziz",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Serdar Aziz"
          },
          "ascii_yazim": "Serdar Aziz",
          "ek_yazimlar": [
            "Aziz"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Garry Rodrigues",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Garry Rodrigues"
          },
          "ascii_yazim": "Garry Rodrigues",
          "ek_yazimlar": [
            "Rodrigues"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Sinan Gümüş",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Sinan Gümüş"
          },
          "ascii_yazim": "Sinan Gumus",
          "ek_yazimlar": [
            "Gümüş"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Emre Mor",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Emre Mor"
          },
          "ascii_yazim": "Emre Mor",
          "ek_yazimlar": [
            "Mor"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Bruma",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Bruma"
          },
          "ascii_yazim": "Bruma",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Bartuğ Elmaz",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Bartuğ Elmaz"
          },
          "ascii_yazim": "Bartug Elmaz",
          "ek_yazimlar": [
            "Elmaz"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Kerem Aktürkoğlu",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Kerem Aktürkoğlu"
          },
          "ascii_yazim": "Kerem Akturkoglu",
          "ek_yazimlar": [
            "Aktürkoğlu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Emre Aşık",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Emre Aşık"
          },
          "ascii_yazim": "Emre Asik",
          "ek_yazimlar": [
            "Aşık"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Ahmet Yıldırım",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Ahmet Yıldırım"
          },
          "ascii_yazim": "Ahmet Yildirim",
          "ek_yazimlar": [
            "Yıldırım"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Elvir Baljić",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Elvir Baljić"
          },
          "ascii_yazim": "Elvir Baljic",
          "ek_yazimlar": [
            "Baljić"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Abdullah Ercan",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Abdullah Ercan"
          },
          "ascii_yazim": "Abdullah Ercan",
          "ek_yazimlar": [
            "Ercan"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Sergen Yalçın",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Sergen Yalçın"
          },
          "ascii_yazim": "Sergen Yalcin",
          "ek_yazimlar": [
            "Yalçın"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Haim Revivo",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Haim Revivo"
          },
          "ascii_yazim": "Haim Revivo",
          "ek_yazimlar": [
            "Revivo"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Servet Çetin",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Servet Çetin"
          },
          "ascii_yazim": "Servet Cetin",
          "ek_yazimlar": [
            "Çetin"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Stjepan Tomas",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Stjepan Tomas"
          },
          "ascii_yazim": "Stjepan Tomas",
          "ek_yazimlar": [
            "Tomas"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Colin Kazim-Richards",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Colin Kazim-Richards"
          },
          "ascii_yazim": "Colin Kazim-Richards",
          "ek_yazimlar": [
            "Colin Kazım Richards",
            "Colin Kazım",
            "Kazım Kazım",
            "Kazim Richards",
            "Kazim-Richards"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Burak Yılmaz",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Burak Yılmaz"
          },
          "ascii_yazim": "Burak Yilmaz",
          "ek_yazimlar": [
            "Yılmaz"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Olcan Adın",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Olcan Adın"
          },
          "ascii_yazim": "Olcan Adin",
          "ek_yazimlar": [
            "Adın"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Bilal Kısa",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Bilal Kısa"
          },
          "ascii_yazim": "Bilal Kisa",
          "ek_yazimlar": [
            "Kısa"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Şener Özbayraklı",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Şener Özbayraklı"
          },
          "ascii_yazim": "Sener Ozbayrakli",
          "ek_yazimlar": [
            "Özbayraklı"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Michy Batshuayi",
          "kanit": {
            "kaynak": "crossgf",
            "kaynak_adi": "Michy Batshuayi"
          },
          "ascii_yazim": "Michy Batshuayi",
          "ek_yazimlar": [
            "Batshuayi"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "crossgf"
      ],
      "benzer_havuz_grubu": "iki-forma",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-35",
      "konu": "Kulüpler / iki forma",
      "soru": "1992’den bu yana Fenerbahçe ve Beşiktaş A takımlarında yer almış bir futbolcu yaz.",
      "sinirlar": "Her iki kulübün A takım kadrosunda da 1992 veya sonrası bir tarihte bulunmak yeterli. Süre alma şartı yok; yalnız altyapı yeterli değil. Doğrudan transfer şart değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 37,
      "cevaplar": [
        {
          "ad": "Feyyaz Uçar",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Feyyaz Uçar"
          },
          "ascii_yazim": "Feyyaz Ucar",
          "ek_yazimlar": [
            "Uçar"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Saffet Sancaklı",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Saffet Sancaklı"
          },
          "ascii_yazim": "Saffet Sancakli",
          "ek_yazimlar": [
            "Sancaklı"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Sergen Yalçın",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Sergen Yalçın"
          },
          "ascii_yazim": "Sergen Yalcin",
          "ek_yazimlar": [
            "Yalçın"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Alpay Özalan",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Alpay Özalan"
          },
          "ascii_yazim": "Alpay Ozalan",
          "ek_yazimlar": [
            "Alpay",
            "Özalan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Oktay Derelioğlu",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Oktay Derelioğlu"
          },
          "ascii_yazim": "Oktay Derelioglu",
          "ek_yazimlar": [
            "Derelioğlu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Tümer Metin",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Tümer Metin"
          },
          "ascii_yazim": "Tumer Metin",
          "ek_yazimlar": [
            "Metin"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Burak Yılmaz",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Burak Yılmaz"
          },
          "ascii_yazim": "Burak Yilmaz",
          "ek_yazimlar": [
            "Yılmaz"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Egemen Korkmaz",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Egemen Korkmaz"
          },
          "ascii_yazim": "Egemen Korkmaz",
          "ek_yazimlar": [
            "Korkmaz"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "İsmail Köybaşı",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "İsmail Köybaşı"
          },
          "ascii_yazim": "Ismail Koybasi",
          "ek_yazimlar": [
            "Köybaşı"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Tolgay Arslan",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Tolgay Arslan"
          },
          "ascii_yazim": "Tolgay Arslan",
          "ek_yazimlar": [
            "Arslan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "José Sosa",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "José Sosa"
          },
          "ascii_yazim": "Jose Sosa",
          "ek_yazimlar": [
            "Sosa"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Michy Batshuayi",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Michy Batshuayi"
          },
          "ascii_yazim": "Michy Batshuayi",
          "ek_yazimlar": [
            "Batshuayi"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Umut Nayir",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Umut Nayir"
          },
          "ascii_yazim": "Umut Nayir",
          "ek_yazimlar": [
            "Nayir"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Cenk Tosun",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Cenk Tosun"
          },
          "ascii_yazim": "Cenk Tosun",
          "ek_yazimlar": [
            "Tosun"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Talisca",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Talisca"
          },
          "ascii_yazim": "Talisca",
          "ek_yazimlar": [
            "Anderson Talisca"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Tayfur Havutçu",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Tayfur Havutçu"
          },
          "ascii_yazim": "Tayfur Havutcu",
          "ek_yazimlar": [
            "Havutçu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ahmet Yıldırım",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Ahmet Yıldırım"
          },
          "ascii_yazim": "Ahmet Yildirim",
          "ek_yazimlar": [
            "Yıldırım"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Emre Aşık",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Emre Aşık"
          },
          "ascii_yazim": "Emre Asik",
          "ek_yazimlar": [
            "Aşık"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ali Güneş",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Ali Güneş"
          },
          "ascii_yazim": "Ali Gunes",
          "ek_yazimlar": [
            "Güneş"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Murat Şahin",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Murat Şahin"
          },
          "ascii_yazim": "Murat Sahin",
          "ek_yazimlar": [
            "Şahin"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Mustafa Doğan",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Mustafa Doğan"
          },
          "ascii_yazim": "Mustafa Dogan",
          "ek_yazimlar": [
            "Doğan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Tayfun Korkut",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Tayfun Korkut"
          },
          "ascii_yazim": "Tayfun Korkut",
          "ek_yazimlar": [
            "Korkut"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Fahri Tatan",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Fahri Tatan"
          },
          "ascii_yazim": "Fahri Tatan",
          "ek_yazimlar": [
            "Tatan"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Mert Nobre",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Mert Nobre"
          },
          "ascii_yazim": "Mert Nobre",
          "ek_yazimlar": [
            "Nobre"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Mehmet Yozgatlı",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Mehmet Yozgatlı"
          },
          "ascii_yazim": "Mehmet Yozgatli",
          "ek_yazimlar": [
            "Yozgatlı"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Rüştü Reçber",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Rüştü Reçber"
          },
          "ascii_yazim": "Rustu Recber",
          "ek_yazimlar": [
            "Reçber"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Yusuf Şimşek",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Yusuf Şimşek"
          },
          "ascii_yazim": "Yusuf Simsek",
          "ek_yazimlar": [
            "Şimşek"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Mehmet Aurélio",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Mehmet Aurélio"
          },
          "ascii_yazim": "Mehmet Aurelio",
          "ek_yazimlar": [
            "Mehmet Aurelio",
            "Marco Aurelio",
            "Aurélio"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Uğur Boral",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Uğur Boral"
          },
          "ascii_yazim": "Ugur Boral",
          "ek_yazimlar": [
            "Boral"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Mamadou Niang",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Mamadou Niang"
          },
          "ascii_yazim": "Mamadou Niang",
          "ek_yazimlar": [
            "Niang"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Gökhan Gönül",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Gökhan Gönül"
          },
          "ascii_yazim": "Gokhan Gonul",
          "ek_yazimlar": [
            "Gönül"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Caner Erkin",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Caner Erkin"
          },
          "ascii_yazim": "Caner Erkin",
          "ek_yazimlar": [
            "Erkin"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Jeremain Lens",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Jeremain Lens"
          },
          "ascii_yazim": "Jeremain Lens",
          "ek_yazimlar": [
            "Lens"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Josef de Souza",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Josef de Souza"
          },
          "ascii_yazim": "Josef de Souza",
          "ek_yazimlar": [
            "Souza"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Salih Uçan",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Salih Uçan"
          },
          "ascii_yazim": "Salih Ucan",
          "ek_yazimlar": [
            "Uçan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Mehmet Topal",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Mehmet Topal"
          },
          "ascii_yazim": "Mehmet Topal",
          "ek_yazimlar": [
            "Topal"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Mert Günok",
          "kanit": {
            "kaynak": "crossfb",
            "kaynak_adi": "Mert Günok"
          },
          "ascii_yazim": "Mert Gunok",
          "ek_yazimlar": [
            "Günok"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "crossfb"
      ],
      "benzer_havuz_grubu": "iki-forma",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-36",
      "konu": "Kulüpler / iki forma",
      "soru": "1992’den bu yana Galatasaray ve Beşiktaş A takımlarında yer almış bir futbolcu yaz.",
      "sinirlar": "Her iki kulübün A takım kadrosunda da 1992 veya sonrası bir tarihte bulunmak yeterli. Süre alma şartı yok; yalnız altyapı yeterli değil. Doğrudan transfer şart değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 20,
      "cevaplar": [
        {
          "ad": "Sergen Yalçın",
          "kanit": {
            "kaynak": "crossgb",
            "kaynak_adi": "Sergen Yalçın"
          },
          "ascii_yazim": "Sergen Yalcin",
          "ek_yazimlar": [
            "Yalçın"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Ayhan Akman",
          "kanit": {
            "kaynak": "crossgb",
            "kaynak_adi": "Ayhan Akman"
          },
          "ascii_yazim": "Ayhan Akman",
          "ek_yazimlar": [
            "Akman"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Gökhan Zan",
          "kanit": {
            "kaynak": "crossgb",
            "kaynak_adi": "Gökhan Zan"
          },
          "ascii_yazim": "Gokhan Zan",
          "ek_yazimlar": [
            "Zan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Serdar Özkan",
          "kanit": {
            "kaynak": "crossgb",
            "kaynak_adi": "Serdar Özkan"
          },
          "ascii_yazim": "Serdar Ozkan",
          "ek_yazimlar": [
            "Özkan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Burak Yılmaz",
          "kanit": {
            "kaynak": "crossgb",
            "kaynak_adi": "Burak Yılmaz"
          },
          "ascii_yazim": "Burak Yilmaz",
          "ek_yazimlar": [
            "Yılmaz"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Cenk Gönen",
          "kanit": {
            "kaynak": "crossgb",
            "kaynak_adi": "Cenk Gönen"
          },
          "ascii_yazim": "Cenk Gonen",
          "ek_yazimlar": [
            "Gönen"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ryan Babel",
          "kanit": {
            "kaynak": "crossgb",
            "kaynak_adi": "Ryan Babel"
          },
          "ascii_yazim": "Ryan Babel",
          "ek_yazimlar": [
            "Babel"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Günay Güvenç",
          "kanit": {
            "kaynak": "crossgb",
            "kaynak_adi": "Günay Güvenç"
          },
          "ascii_yazim": "Gunay Guvenc",
          "ek_yazimlar": [
            "Güvenç"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ahmet Yıldırım",
          "kanit": {
            "kaynak": "crossgb",
            "kaynak_adi": "Ahmet Yıldırım"
          },
          "ascii_yazim": "Ahmet Yildirim",
          "ek_yazimlar": [
            "Yıldırım"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Emre Aşık",
          "kanit": {
            "kaynak": "crossgb",
            "kaynak_adi": "Emre Aşık"
          },
          "ascii_yazim": "Emre Asik",
          "ek_yazimlar": [
            "Aşık"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Adrian Ilie",
          "kanit": {
            "kaynak": "crossgb",
            "kaynak_adi": "Adrian Ilie"
          },
          "ascii_yazim": "Adrian Ilie",
          "ek_yazimlar": [
            "Ilie"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Okan Buruk",
          "kanit": {
            "kaynak": "crossgb",
            "kaynak_adi": "Okan Buruk"
          },
          "ascii_yazim": "Okan Buruk",
          "ek_yazimlar": [
            "Buruk"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Berkant Göktan",
          "kanit": {
            "kaynak": "crossgb",
            "kaynak_adi": "Berkant Göktan"
          },
          "ascii_yazim": "Berkant Goktan",
          "ek_yazimlar": [
            "Göktan"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Mehmet Yozgatlı",
          "kanit": {
            "kaynak": "crossgb",
            "kaynak_adi": "Mehmet Yozgatlı"
          },
          "ascii_yazim": "Mehmet Yozgatli",
          "ek_yazimlar": [
            "Yozgatlı"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Dany Nounkeu",
          "kanit": {
            "kaynak": "crossgb",
            "kaynak_adi": "Dany Nounkeu"
          },
          "ascii_yazim": "Dany Nounkeu",
          "ek_yazimlar": [
            "Nounkeu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Caner Erkin",
          "kanit": {
            "kaynak": "crossgb",
            "kaynak_adi": "Caner Erkin"
          },
          "ascii_yazim": "Caner Erkin",
          "ek_yazimlar": [
            "Erkin"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Mehmet Topal",
          "kanit": {
            "kaynak": "crossgb",
            "kaynak_adi": "Mehmet Topal"
          },
          "ascii_yazim": "Mehmet Topal",
          "ek_yazimlar": [
            "Topal"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Gedson Fernandes",
          "kanit": {
            "kaynak": "crossgb",
            "kaynak_adi": "Gedson Fernandes"
          },
          "ascii_yazim": "Gedson Fernandes",
          "ek_yazimlar": [
            "Fernandes"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Milot Rashica",
          "kanit": {
            "kaynak": "crossgb",
            "kaynak_adi": "Milot Rashica"
          },
          "ascii_yazim": "Milot Rashica",
          "ek_yazimlar": [
            "Rashica"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Michy Batshuayi",
          "kanit": {
            "kaynak": "crossgb",
            "kaynak_adi": "Michy Batshuayi"
          },
          "ascii_yazim": "Michy Batshuayi",
          "ek_yazimlar": [
            "Batshuayi"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "crossgb"
      ],
      "benzer_havuz_grubu": "iki-forma",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-37",
      "konu": "Kulüpler / hatırlanan sezon",
      "soru": "1999-2000’de UEFA Kupası’nı kazanan Galatasaray’dan bir futbolcu söyle.",
      "sinirlar": "1999-2000 sezonu resmî maçlarında en az bir kez oynayan oyuncular. Yalnız finalin ilk 11’i sorulmuyor. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 30,
      "cevaplar": [
        {
          "ad": "Claudio Taffarel",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Claudio Taffarel"
          },
          "ascii_yazim": "Claudio Taffarel",
          "ek_yazimlar": [
            "Taffarel",
            "Cláudio Taffarel"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Mehmet Bölükbaşı",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Mehmet Bölükbaşı"
          },
          "ascii_yazim": "Mehmet Bolukbasi",
          "ek_yazimlar": [
            "Bölükbaşı"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Kerem İnan",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Kerem İnan"
          },
          "ascii_yazim": "Kerem Inan",
          "ek_yazimlar": [
            "İnan"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Alper Tezcan",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Alper Tezcan"
          },
          "ascii_yazim": "Alper Tezcan",
          "ek_yazimlar": [
            "Tezcan"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Capone",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Capone"
          },
          "ascii_yazim": "Capone",
          "ek_yazimlar": [
            "Carlos Alberto de Oliveira"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Gheorghe Popescu",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Gheorghe Popescu"
          },
          "ascii_yazim": "Gheorghe Popescu",
          "ek_yazimlar": [
            "Popescu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Bülent Korkmaz",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Bülent Korkmaz"
          },
          "ascii_yazim": "Bulent Korkmaz",
          "ek_yazimlar": [
            "Korkmaz"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Fatih Akyel",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Fatih Akyel"
          },
          "ascii_yazim": "Fatih Akyel",
          "ek_yazimlar": [
            "Akyel"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Bruno Quadros",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Bruno Quadros"
          },
          "ascii_yazim": "Bruno Quadros",
          "ek_yazimlar": [
            "Quadros"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Vedat İnceefe",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Vedat İnceefe"
          },
          "ascii_yazim": "Vedat Inceefe",
          "ek_yazimlar": [
            "İnceefe"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Emrah Eren",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Emrah Eren"
          },
          "ascii_yazim": "Emrah Eren",
          "ek_yazimlar": [
            "Eren"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Hakan Ünsal",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Hakan Ünsal"
          },
          "ascii_yazim": "Hakan Unsal",
          "ek_yazimlar": [
            "Ünsal"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Gündüz Gürol Azer",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Gündüz Gürol Azer"
          },
          "ascii_yazim": "Gunduz Gurol Azer",
          "ek_yazimlar": [
            "Azer"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Ceyhun Müderrisoğlu",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Ceyhun Müderrisoğlu"
          },
          "ascii_yazim": "Ceyhun Muderrisoglu",
          "ek_yazimlar": [
            "Müderrisoğlu"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ergün Penbe",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Ergün Penbe"
          },
          "ascii_yazim": "Ergun Penbe",
          "ek_yazimlar": [
            "Penbe"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Okan Buruk",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Okan Buruk"
          },
          "ascii_yazim": "Okan Buruk",
          "ek_yazimlar": [
            "Buruk"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Hasan Şaş",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Hasan Şaş"
          },
          "ascii_yazim": "Hasan Sas",
          "ek_yazimlar": [
            "Şaş"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Sergen Yalçın",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Sergen Yalçın"
          },
          "ascii_yazim": "Sergen Yalcin",
          "ek_yazimlar": [
            "Yalçın"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Tugay Kerimoğlu",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Tugay Kerimoğlu"
          },
          "ascii_yazim": "Tugay Kerimoglu",
          "ek_yazimlar": [
            "Kerimoğlu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Suat Kaya",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Suat Kaya"
          },
          "ascii_yazim": "Suat Kaya",
          "ek_yazimlar": [
            "Kaya"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Emre Belözoğlu",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Emre Belözoğlu"
          },
          "ascii_yazim": "Emre Belozoglu",
          "ek_yazimlar": [
            "Belözoğlu"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Ümit Davala",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Ümit Davala"
          },
          "ascii_yazim": "Umit Davala",
          "ek_yazimlar": [
            "Davala"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Gheorghe Hagi",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Gheorghe Hagi"
          },
          "ascii_yazim": "Gheorghe Hagi",
          "ek_yazimlar": [
            "Hagi"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Ahmet Yıldırım",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Ahmet Yıldırım"
          },
          "ascii_yazim": "Ahmet Yildirim",
          "ek_yazimlar": [
            "Yıldırım"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Osman Coşkun",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Osman Coşkun"
          },
          "ascii_yazim": "Osman Coskun",
          "ek_yazimlar": [
            "Coşkun"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Mehmet Yozgatlı",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Mehmet Yozgatlı"
          },
          "ascii_yazim": "Mehmet Yozgatli",
          "ek_yazimlar": [
            "Yozgatlı"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Saffet Akyüz",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Saffet Akyüz"
          },
          "ascii_yazim": "Saffet Akyuz",
          "ek_yazimlar": [
            "Akyüz"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Márcio Mixirica",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Márcio Mixirica"
          },
          "ascii_yazim": "Marcio Mixirica",
          "ek_yazimlar": [
            "Mixirica"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Arif Erdem",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Arif Erdem"
          },
          "ascii_yazim": "Arif Erdem",
          "ek_yazimlar": [
            "Erdem"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Hakan Şükür",
          "kanit": {
            "kaynak": "gs00",
            "kaynak_adi": "Hakan Şükür"
          },
          "ascii_yazim": "Hakan Sukur",
          "ek_yazimlar": [
            "Şükür"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "gs00"
      ],
      "benzer_havuz_grubu": "kulup-gs00",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-38",
      "konu": "Kulüpler / hatırlanan sezon",
      "soru": "Fenerbahçe’nin Şampiyonlar Ligi’nde çeyrek final oynadığı 2007-08 kadrosundan bir isim yaz.",
      "sinirlar": "2007-08 sezonu A takım kadrosu; sezon içi katılanlar dahil. Şampiyonlar Ligi listesiyle veya ilk 11’le sınırlı değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 28,
      "cevaplar": [
        {
          "ad": "Volkan Demirel",
          "kanit": {
            "kaynak": "fb08",
            "kaynak_adi": "Volkan Demirel"
          },
          "ascii_yazim": "Volkan Demirel",
          "ek_yazimlar": [
            "Demirel"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Diego Lugano",
          "kanit": {
            "kaynak": "fb08",
            "kaynak_adi": "Diego Lugano"
          },
          "ascii_yazim": "Diego Lugano",
          "ek_yazimlar": [
            "Lugano"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Roberto Carlos",
          "kanit": {
            "kaynak": "fb08",
            "kaynak_adi": "Roberto Carlos"
          },
          "ascii_yazim": "Roberto Carlos",
          "ek_yazimlar": [
            "Carlos"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Stephen Appiah",
          "kanit": {
            "kaynak": "fb08",
            "kaynak_adi": "Stephen Appiah"
          },
          "ascii_yazim": "Stephen Appiah",
          "ek_yazimlar": [
            "Appiah"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Yasin Çakmak",
          "kanit": {
            "kaynak": "fb08",
            "kaynak_adi": "Yasin Çakmak"
          },
          "ascii_yazim": "Yasin Cakmak",
          "ek_yazimlar": [
            "Çakmak"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Gökçek Vederson",
          "kanit": {
            "kaynak": "fb08",
            "kaynak_adi": "Gökçek Vederson"
          },
          "ascii_yazim": "Gokcek Vederson",
          "ek_yazimlar": [
            "Vederson"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Kemal Aslan",
          "kanit": {
            "kaynak": "fb08",
            "kaynak_adi": "Kemal Aslan"
          },
          "ascii_yazim": "Kemal Aslan",
          "ek_yazimlar": [
            "Aslan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Colin Kazim-Richards",
          "kanit": {
            "kaynak": "fb08",
            "kaynak_adi": "Colin Kazim-Richards"
          },
          "ascii_yazim": "Colin Kazim-Richards",
          "ek_yazimlar": [
            "Colin Kazım Richards",
            "Colin Kazım",
            "Kazım Kazım",
            "Kazim Richards",
            "Kazim-Richards"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Mateja Kežman",
          "kanit": {
            "kaynak": "fb08",
            "kaynak_adi": "Mateja Kežman"
          },
          "ascii_yazim": "Mateja Kezman",
          "ek_yazimlar": [
            "Kezman",
            "Kežman"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Mehmet Aurélio",
          "kanit": {
            "kaynak": "fb08",
            "kaynak_adi": "Mehmet Aurélio"
          },
          "ascii_yazim": "Mehmet Aurelio",
          "ek_yazimlar": [
            "Mehmet Aurelio",
            "Marco Aurelio",
            "Aurélio"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Can Arat",
          "kanit": {
            "kaynak": "fb08",
            "kaynak_adi": "Can Arat"
          },
          "ascii_yazim": "Can Arat",
          "ek_yazimlar": [
            "Arat"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Ali Bilgin",
          "kanit": {
            "kaynak": "fb08",
            "kaynak_adi": "Ali Bilgin"
          },
          "ascii_yazim": "Ali Bilgin",
          "ek_yazimlar": [
            "Bilgin"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Önder Turacı",
          "kanit": {
            "kaynak": "fb08",
            "kaynak_adi": "Önder Turacı"
          },
          "ascii_yazim": "Onder Turaci",
          "ek_yazimlar": [
            "Turacı"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Alex de Souza",
          "kanit": {
            "kaynak": "fb08",
            "kaynak_adi": "Alex de Souza"
          },
          "ascii_yazim": "Alex de Souza",
          "ek_yazimlar": [
            "Alex",
            "Souza"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Selçuk Şahin",
          "kanit": {
            "kaynak": "fb08",
            "kaynak_adi": "Selçuk Şahin"
          },
          "ascii_yazim": "Selcuk Sahin",
          "ek_yazimlar": [
            "Şahin"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Serdar Kulbilge",
          "kanit": {
            "kaynak": "fb08",
            "kaynak_adi": "Serdar Kulbilge"
          },
          "ascii_yazim": "Serdar Kulbilge",
          "ek_yazimlar": [
            "Kulbilge"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Semih Şentürk",
          "kanit": {
            "kaynak": "fb08",
            "kaynak_adi": "Semih Şentürk"
          },
          "ascii_yazim": "Semih Senturk",
          "ek_yazimlar": [
            "Şentürk"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Deniz Barış",
          "kanit": {
            "kaynak": "fb08",
            "kaynak_adi": "Deniz Barış"
          },
          "ascii_yazim": "Deniz Baris",
          "ek_yazimlar": [
            "Barış"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Uğur Boral",
          "kanit": {
            "kaynak": "fb08",
            "kaynak_adi": "Uğur Boral"
          },
          "ascii_yazim": "Ugur Boral",
          "ek_yazimlar": [
            "Boral"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Gürhan Gürsoy",
          "kanit": {
            "kaynak": "fb08",
            "kaynak_adi": "Gürhan Gürsoy"
          },
          "ascii_yazim": "Gurhan Gursoy",
          "ek_yazimlar": [
            "Gürsoy"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Claudio Maldonado",
          "kanit": {
            "kaynak": "fb08",
            "kaynak_adi": "Claudio Maldonado"
          },
          "ascii_yazim": "Claudio Maldonado",
          "ek_yazimlar": [
            "Maldonado"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Edu Dracena",
          "kanit": {
            "kaynak": "fb08",
            "kaynak_adi": "Edu Dracena"
          },
          "ascii_yazim": "Edu Dracena",
          "ek_yazimlar": [
            "Dracena"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "İlhan Parlak",
          "kanit": {
            "kaynak": "fb08",
            "kaynak_adi": "İlhan Parlak"
          },
          "ascii_yazim": "Ilhan Parlak",
          "ek_yazimlar": [
            "Parlak"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Gökhan Gönül",
          "kanit": {
            "kaynak": "fb08",
            "kaynak_adi": "Gökhan Gönül"
          },
          "ascii_yazim": "Gokhan Gonul",
          "ek_yazimlar": [
            "Gönül"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Uğur Arslan Kuru",
          "kanit": {
            "kaynak": "fb08",
            "kaynak_adi": "Uğur Arslan Kuru"
          },
          "ascii_yazim": "Ugur Arslan Kuru",
          "ek_yazimlar": [
            "Kuru"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Volkan Babacan",
          "kanit": {
            "kaynak": "fb08",
            "kaynak_adi": "Volkan Babacan"
          },
          "ascii_yazim": "Volkan Babacan",
          "ek_yazimlar": [
            "Babacan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Mert Günok",
          "kanit": {
            "kaynak": "fb08",
            "kaynak_adi": "Mert Günok"
          },
          "ascii_yazim": "Mert Gunok",
          "ek_yazimlar": [
            "Günok"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Deivid",
          "kanit": {
            "kaynak": "fb08",
            "kaynak_adi": "Deivid"
          },
          "ascii_yazim": "Deivid",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "fb08"
      ],
      "benzer_havuz_grubu": "kulup-fb08",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-39",
      "konu": "Kulüpler / hatırlanan sezon",
      "soru": "2016-17’de lig şampiyonu olan Beşiktaş kadrosundan kimi hatırlıyorsun?",
      "sinirlar": "Sezon boyunca resmî maçta süre alan Beşiktaş oyuncuları; sezon içinde ayrılanlar dahil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 35,
      "cevaplar": [
        {
          "ad": "Fabricio",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Fabricio"
          },
          "ascii_yazim": "Fabricio",
          "ek_yazimlar": [
            "Fabri",
            "Fabricio Agosto"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Matej Mitrović",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Matej Mitrović"
          },
          "ascii_yazim": "Matej Mitrovic",
          "ek_yazimlar": [
            "Mitrović"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Adriano",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Adriano"
          },
          "ascii_yazim": "Adriano",
          "ek_yazimlar": [
            "Adriano Correia"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Duško Tošić",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Duško Tošić"
          },
          "ascii_yazim": "Dusko Tosic",
          "ek_yazimlar": [
            "Tošić"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ricardo Quaresma",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Ricardo Quaresma"
          },
          "ascii_yazim": "Ricardo Quaresma",
          "ek_yazimlar": [
            "Quaresma"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Veli Kavlak",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Veli Kavlak"
          },
          "ascii_yazim": "Veli Kavlak",
          "ek_yazimlar": [
            "Kavlak"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Vincent Aboubakar",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Vincent Aboubakar"
          },
          "ascii_yazim": "Vincent Aboubakar",
          "ek_yazimlar": [
            "Aboubakar"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Atiba Hutchinson",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Atiba Hutchinson"
          },
          "ascii_yazim": "Atiba Hutchinson",
          "ek_yazimlar": [
            "Hutchinson"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Fatih Aksoy",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Fatih Aksoy"
          },
          "ascii_yazim": "Fatih Aksoy",
          "ek_yazimlar": [
            "Aksoy"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Oğuzhan Özyakup",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Oğuzhan Özyakup"
          },
          "ascii_yazim": "Oguzhan Ozyakup",
          "ek_yazimlar": [
            "Özyakup"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ömer Şişmanoğlu",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Ömer Şişmanoğlu"
          },
          "ascii_yazim": "Omer Sismanoglu",
          "ek_yazimlar": [
            "Şişmanoğlu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Tolgay Arslan",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Tolgay Arslan"
          },
          "ascii_yazim": "Tolgay Arslan",
          "ek_yazimlar": [
            "Arslan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Oğuzhan Aydoğan",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Oğuzhan Aydoğan"
          },
          "ascii_yazim": "Oguzhan Aydogan",
          "ek_yazimlar": [
            "Aydoğan"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Necip Uysal",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Necip Uysal"
          },
          "ascii_yazim": "Necip Uysal",
          "ek_yazimlar": [
            "Uysal"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Aras Özbiliz",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Aras Özbiliz"
          },
          "ascii_yazim": "Aras Ozbiliz",
          "ek_yazimlar": [
            "Özbiliz"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Cenk Tosun",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Cenk Tosun"
          },
          "ascii_yazim": "Cenk Tosun",
          "ek_yazimlar": [
            "Tosun"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Tolga Zengin",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Tolga Zengin"
          },
          "ascii_yazim": "Tolga Zengin",
          "ek_yazimlar": [
            "Zengin"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Marcelo",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Marcelo"
          },
          "ascii_yazim": "Marcelo",
          "ek_yazimlar": [
            "Marcelo Guedes"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Andreas Beck",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Andreas Beck"
          },
          "ascii_yazim": "Andreas Beck",
          "ek_yazimlar": [
            "Beck"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Atınç Nukan",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Atınç Nukan"
          },
          "ascii_yazim": "Atinc Nukan",
          "ek_yazimlar": [
            "Nukan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Rhodolfo",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Rhodolfo"
          },
          "ascii_yazim": "Rhodolfo",
          "ek_yazimlar": [
            "Luiz Rhodolfo"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Ryan Babel",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Ryan Babel"
          },
          "ascii_yazim": "Ryan Babel",
          "ek_yazimlar": [
            "Babel"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Hamza Küçükköylü",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Hamza Küçükköylü"
          },
          "ascii_yazim": "Hamza Kucukkoylu",
          "ek_yazimlar": [
            "Küçükköylü"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Muhammed Enes Durmuş",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Muhammed Enes Durmuş"
          },
          "ascii_yazim": "Muhammed Enes Durmus",
          "ek_yazimlar": [
            "Durmuş"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Gökhan Gönül",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Gökhan Gönül"
          },
          "ascii_yazim": "Gokhan Gonul",
          "ek_yazimlar": [
            "Gönül"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Gökhan İnler",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Gökhan İnler"
          },
          "ascii_yazim": "Gokhan Inler",
          "ek_yazimlar": [
            "İnler",
            "Gökhan Inler"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Caner Erkin",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Caner Erkin"
          },
          "ascii_yazim": "Caner Erkin",
          "ek_yazimlar": [
            "Erkin"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Talisca",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Talisca"
          },
          "ascii_yazim": "Talisca",
          "ek_yazimlar": [
            "Anderson Talisca"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Utku Yuvakuran",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Utku Yuvakuran"
          },
          "ascii_yazim": "Utku Yuvakuran",
          "ek_yazimlar": [
            "Yuvakuran"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Demba Ba",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Demba Ba"
          },
          "ascii_yazim": "Demba Ba",
          "ek_yazimlar": [
            "Ba"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Eslem Öztürk",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Eslem Öztürk"
          },
          "ascii_yazim": "Eslem Ozturk",
          "ek_yazimlar": [
            "Öztürk"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "İbrahim Tekeli",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "İbrahim Tekeli"
          },
          "ascii_yazim": "Ibrahim Tekeli",
          "ek_yazimlar": [
            "Tekeli"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Sedat Şahintürk",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Sedat Şahintürk"
          },
          "ascii_yazim": "Sedat Sahinturk",
          "ek_yazimlar": [
            "Şahintürk"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Olcay Şahan",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Olcay Şahan"
          },
          "ascii_yazim": "Olcay Sahan",
          "ek_yazimlar": [
            "Şahan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Kerim Frei",
          "kanit": {
            "kaynak": "bjk17",
            "kaynak_adi": "Kerim Frei"
          },
          "ascii_yazim": "Kerim Frei",
          "ek_yazimlar": [
            "Frei"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "bjk17"
      ],
      "benzer_havuz_grubu": "kulup-bjk17",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-40",
      "konu": "Kulüpler / hatırlanan sezon",
      "soru": "2011-12’de Şampiyonlar Ligi’ne giden Trabzonspor kadrosundan bir futbolcu yaz.",
      "sinirlar": "2011-12 sezonu A takım kadrosu; sezon içi transferler dahil. Yalnız Şampiyonlar Ligi listesi değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 31,
      "cevaplar": [
        {
          "ad": "Onur Kıvrak",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Onur Kıvrak"
          },
          "ascii_yazim": "Onur Kivrak",
          "ek_yazimlar": [
            "Kıvrak"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Tolga Zengin",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Tolga Zengin"
          },
          "ascii_yazim": "Tolga Zengin",
          "ek_yazimlar": [
            "Zengin"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Zeki Ayvaz",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Zeki Ayvaz"
          },
          "ascii_yazim": "Zeki Ayvaz",
          "ek_yazimlar": [
            "Ayvaz"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Bora Sevim",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Bora Sevim"
          },
          "ascii_yazim": "Bora Sevim",
          "ek_yazimlar": [
            "Sevim"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Marek Čech",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Marek Čech"
          },
          "ascii_yazim": "Marek Cech",
          "ek_yazimlar": [
            "Čech"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Arkadiusz Głowacki",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Arkadiusz Głowacki"
          },
          "ascii_yazim": "Arkadiusz Glowacki",
          "ek_yazimlar": [
            "Głowacki"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Piotr Brożek",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Piotr Brożek"
          },
          "ascii_yazim": "Piotr Brozek",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Tayfun Cora",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Tayfun Cora"
          },
          "ascii_yazim": "Tayfun Cora",
          "ek_yazimlar": [
            "Cora"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Mustafa Yumlu",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Mustafa Yumlu"
          },
          "ascii_yazim": "Mustafa Yumlu",
          "ek_yazimlar": [
            "Yumlu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Giray Kaçar",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Giray Kaçar"
          },
          "ascii_yazim": "Giray Kacar",
          "ek_yazimlar": [
            "Kaçar"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ondřej Čelůstka",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Ondřej Čelůstka"
          },
          "ascii_yazim": "Ondrej Celustka",
          "ek_yazimlar": [
            "Čelůstka"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Serkan Balcı",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Serkan Balcı"
          },
          "ascii_yazim": "Serkan Balci",
          "ek_yazimlar": [
            "Balcı"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ferhat Öztorun",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Ferhat Öztorun"
          },
          "ascii_yazim": "Ferhat Oztorun",
          "ek_yazimlar": [
            "Öztorun"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Sercan Kaya",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Sercan Kaya"
          },
          "ascii_yazim": "Sercan Kaya",
          "ek_yazimlar": [
            "Kaya"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Barış Özbek",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Barış Özbek"
          },
          "ascii_yazim": "Baris Ozbek",
          "ek_yazimlar": [
            "Özbek"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Adrian Mierzejewski",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Adrian Mierzejewski"
          },
          "ascii_yazim": "Adrian Mierzejewski",
          "ek_yazimlar": [
            "Mierzejewski"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Didier Zokora",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Didier Zokora"
          },
          "ascii_yazim": "Didier Zokora",
          "ek_yazimlar": [
            "Zokora"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Eren Albayrak",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Eren Albayrak"
          },
          "ascii_yazim": "Eren Albayrak",
          "ek_yazimlar": [
            "Albayrak"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Gustavo Colman",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Gustavo Colman"
          },
          "ascii_yazim": "Gustavo Colman",
          "ek_yazimlar": [
            "Colman"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Barış Ataş",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Barış Ataş"
          },
          "ascii_yazim": "Baris Atas",
          "ek_yazimlar": [
            "Ataş"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Aykut Akgün",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Aykut Akgün"
          },
          "ascii_yazim": "Aykut Akgun",
          "ek_yazimlar": [
            "Akgün"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Alanzinho",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Alanzinho"
          },
          "ascii_yazim": "Alanzinho",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Marek Sapara",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Marek Sapara"
          },
          "ascii_yazim": "Marek Sapara",
          "ek_yazimlar": [
            "Sapara"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Drago Gabrić",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Drago Gabrić"
          },
          "ascii_yazim": "Drago Gabric",
          "ek_yazimlar": [
            "Gabrić"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Volkan Şen",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Volkan Şen"
          },
          "ascii_yazim": "Volkan Sen",
          "ek_yazimlar": [
            "Şen"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Olcan Adın",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Olcan Adın"
          },
          "ascii_yazim": "Olcan Adin",
          "ek_yazimlar": [
            "Adın"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Halil Altıntop",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Halil Altıntop"
          },
          "ascii_yazim": "Halil Altintop",
          "ek_yazimlar": [
            "Altıntop"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Robert Vittek",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Robert Vittek"
          },
          "ascii_yazim": "Robert Vittek",
          "ek_yazimlar": [
            "Vittek"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Paulo Henrique",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Paulo Henrique"
          },
          "ascii_yazim": "Paulo Henrique",
          "ek_yazimlar": [
            "Henrique"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Burak Yılmaz",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Burak Yılmaz"
          },
          "ascii_yazim": "Burak Yilmaz",
          "ek_yazimlar": [
            "Yılmaz"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Paweł Brożek",
          "kanit": {
            "kaynak": "ts12",
            "kaynak_adi": "Paweł Brożek"
          },
          "ascii_yazim": "Pawel Brozek",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "ts12"
      ],
      "benzer_havuz_grubu": "kulup-ts12",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-41",
      "konu": "Kulüpler / hatırlanan sezon",
      "soru": "Bursaspor’un 2009-10 şampiyonluk kadrosundan bir isim söyle.",
      "sinirlar": "2009-10 sezonu A takım kadrosu; sezon içinde ayrılanlar ve katılanlar dahil. Yalnız şampiyonluk maçındaki ilk 11 değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 31,
      "cevaplar": [
        {
          "ad": "Yavuz Özkan",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "Yavuz Özkan"
          },
          "ascii_yazim": "Yavuz Ozkan",
          "ek_yazimlar": [
            "Özkan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Serdar Aziz",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "Serdar Aziz"
          },
          "ascii_yazim": "Serdar Aziz",
          "ek_yazimlar": [
            "Aziz"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ömer Erdoğan",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "Ömer Erdoğan"
          },
          "ascii_yazim": "Omer Erdogan",
          "ek_yazimlar": [
            "Erdoğan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Hüseyin Çimşir",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "Hüseyin Çimşir"
          },
          "ascii_yazim": "Huseyin Cimsir",
          "ek_yazimlar": [
            "Çimşir"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Bekir Ozan Has",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "Bekir Ozan Has"
          },
          "ascii_yazim": "Bekir Ozan Has",
          "ek_yazimlar": [
            "Has"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Giani Kiriţă",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "Giani Kiriţă"
          },
          "ascii_yazim": "Giani Kirita",
          "ek_yazimlar": [
            "Kiriţă"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Sercan Yıldırım",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "Sercan Yıldırım"
          },
          "ascii_yazim": "Sercan Yildirim",
          "ek_yazimlar": [
            "Yıldırım"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Volkan Şen",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "Volkan Şen"
          },
          "ascii_yazim": "Volkan Sen",
          "ek_yazimlar": [
            "Şen"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Eren Albayrak",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "Eren Albayrak"
          },
          "ascii_yazim": "Eren Albayrak",
          "ek_yazimlar": [
            "Albayrak"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Pablo Batalla",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "Pablo Batalla"
          },
          "ascii_yazim": "Pablo Batalla",
          "ek_yazimlar": [
            "Batalla"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "İsa Bağcı",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "İsa Bağcı"
          },
          "ascii_yazim": "Isa Bagci",
          "ek_yazimlar": [
            "Bağcı"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Veli Acar",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "Veli Acar"
          },
          "ascii_yazim": "Veli Acar",
          "ek_yazimlar": [
            "Acar"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ali Tandoğan",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "Ali Tandoğan"
          },
          "ascii_yazim": "Ali Tandogan",
          "ek_yazimlar": [
            "Tandoğan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Turgay Bahadır",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "Turgay Bahadır"
          },
          "ascii_yazim": "Turgay Bahadir",
          "ek_yazimlar": [
            "Bahadır"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Mustafa Keçeli",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "Mustafa Keçeli"
          },
          "ascii_yazim": "Mustafa Keceli",
          "ek_yazimlar": [
            "Keçeli"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Ivan Ergić",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "Ivan Ergić"
          },
          "ascii_yazim": "Ivan Ergic",
          "ek_yazimlar": [
            "Ergić"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Tomáš Zápotočný",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "Tomáš Zápotočný"
          },
          "ascii_yazim": "Tomas Zapotocny",
          "ek_yazimlar": [
            "Zápotočný"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Dimitar Ivankov",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "Dimitar Ivankov"
          },
          "ascii_yazim": "Dimitar Ivankov",
          "ek_yazimlar": [
            "Ivankov"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Leonardo Iglesias",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "Leonardo Iglesias"
          },
          "ascii_yazim": "Leonardo Iglesias",
          "ek_yazimlar": [
            "Iglesias"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Yenal Tuncer",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "Yenal Tuncer"
          },
          "ascii_yazim": "Yenal Tuncer",
          "ek_yazimlar": [
            "Tuncer"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ozan İpek",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "Ozan İpek"
          },
          "ascii_yazim": "Ozan Ipek",
          "ek_yazimlar": [
            "İpek"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Tuna Üzümcü",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "Tuna Üzümcü"
          },
          "ascii_yazim": "Tuna Uzumcu",
          "ek_yazimlar": [
            "Üzümcü"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "İbrahim Öztürk",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "İbrahim Öztürk"
          },
          "ascii_yazim": "Ibrahim Ozturk",
          "ek_yazimlar": [
            "Öztürk"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Halil Zeybek",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "Halil Zeybek"
          },
          "ascii_yazim": "Halil Zeybek",
          "ek_yazimlar": [
            "Zeybek"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ramazan Sal",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "Ramazan Sal"
          },
          "ascii_yazim": "Ramazan Sal",
          "ek_yazimlar": [
            "Sal"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Muhammet Demir",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "Muhammet Demir"
          },
          "ascii_yazim": "Muhammet Demir",
          "ek_yazimlar": [
            "Demir"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ceyhun Demircan",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "Ceyhun Demircan"
          },
          "ascii_yazim": "Ceyhun Demircan",
          "ek_yazimlar": [
            "Demircan"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Cihan Kaptan",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "Cihan Kaptan"
          },
          "ascii_yazim": "Cihan Kaptan",
          "ek_yazimlar": [
            "Kaptan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Shin Young-rok",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "Shin Young-rok"
          },
          "ascii_yazim": "Shin Young-rok",
          "ek_yazimlar": [
            "Young-rok"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Tadeu",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "Tadeu"
          },
          "ascii_yazim": "Tadeu",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "İsmail Özgür Göktaş",
          "kanit": {
            "kaynak": "bursa10",
            "kaynak_adi": "İsmail Özgür Göktaş"
          },
          "ascii_yazim": "Ismail Ozgur Goktas",
          "ek_yazimlar": [
            "Göktaş"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "bursa10"
      ],
      "benzer_havuz_grubu": "kulup-bursa10",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-42",
      "konu": "Kulüpler / hatırlanan sezon",
      "soru": "Başakşehir 2019-20’de şampiyon oldu. O kadrodan bir futbolcu yaz.",
      "sinirlar": "2019-20 sezonu A takım kadrosu; sezon içinde katılanlar ve ayrılanlar dahil. Süre alma şartı yok. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 27,
      "cevaplar": [
        {
          "ad": "Volkan Babacan",
          "kanit": {
            "kaynak": "ibb20",
            "kaynak_adi": "Volkan Babacan"
          },
          "ascii_yazim": "Volkan Babacan",
          "ek_yazimlar": [
            "Babacan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Gaël Clichy",
          "kanit": {
            "kaynak": "ibb20",
            "kaynak_adi": "Gaël Clichy"
          },
          "ascii_yazim": "Gael Clichy",
          "ek_yazimlar": [
            "Clichy"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Mehmet Topal",
          "kanit": {
            "kaynak": "ibb20",
            "kaynak_adi": "Mehmet Topal"
          },
          "ascii_yazim": "Mehmet Topal",
          "ek_yazimlar": [
            "Topal"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Alexandru Epureanu",
          "kanit": {
            "kaynak": "ibb20",
            "kaynak_adi": "Alexandru Epureanu"
          },
          "ascii_yazim": "Alexandru Epureanu",
          "ek_yazimlar": [
            "Epureanu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Edin Višća",
          "kanit": {
            "kaynak": "ibb20",
            "kaynak_adi": "Edin Višća"
          },
          "ascii_yazim": "Edin Visca",
          "ek_yazimlar": [
            "Visca",
            "Višća"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Fredrik Gulbrandsen",
          "kanit": {
            "kaynak": "ibb20",
            "kaynak_adi": "Fredrik Gulbrandsen"
          },
          "ascii_yazim": "Fredrik Gulbrandsen",
          "ek_yazimlar": [
            "Gulbrandsen"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Eljero Elia",
          "kanit": {
            "kaynak": "ibb20",
            "kaynak_adi": "Eljero Elia"
          },
          "ascii_yazim": "Eljero Elia",
          "ek_yazimlar": [
            "Elia"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Ahmet Kıvanç",
          "kanit": {
            "kaynak": "ibb20",
            "kaynak_adi": "Ahmet Kıvanç"
          },
          "ascii_yazim": "Ahmet Kivanc",
          "ek_yazimlar": [
            "Kıvanç"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "İrfan Can Kahveci",
          "kanit": {
            "kaynak": "ibb20",
            "kaynak_adi": "İrfan Can Kahveci"
          },
          "ascii_yazim": "Irfan Can Kahveci",
          "ek_yazimlar": [
            "Kahveci"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Muhammet Arslantaş",
          "kanit": {
            "kaynak": "ibb20",
            "kaynak_adi": "Muhammet Arslantaş"
          },
          "ascii_yazim": "Muhammet Arslantas",
          "ek_yazimlar": [
            "Arslantaş"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Demba Ba",
          "kanit": {
            "kaynak": "ibb20",
            "kaynak_adi": "Demba Ba"
          },
          "ascii_yazim": "Demba Ba",
          "ek_yazimlar": [
            "Ba"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Mahmut Tekdemir",
          "kanit": {
            "kaynak": "ibb20",
            "kaynak_adi": "Mahmut Tekdemir"
          },
          "ascii_yazim": "Mahmut Tekdemir",
          "ek_yazimlar": [
            "Tekdemir"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Aziz Behich",
          "kanit": {
            "kaynak": "ibb20",
            "kaynak_adi": "Aziz Behich"
          },
          "ascii_yazim": "Aziz Behich",
          "ek_yazimlar": [
            "Behich"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Miguel Vieira",
          "kanit": {
            "kaynak": "ibb20",
            "kaynak_adi": "Miguel Vieira"
          },
          "ascii_yazim": "Miguel Vieira",
          "ek_yazimlar": [
            "Vieira"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ponck",
          "kanit": {
            "kaynak": "ibb20",
            "kaynak_adi": "Ponck"
          },
          "ascii_yazim": "Ponck",
          "ek_yazimlar": [
            "Carlos Ponck"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Enzo Crivelli",
          "kanit": {
            "kaynak": "ibb20",
            "kaynak_adi": "Enzo Crivelli"
          },
          "ascii_yazim": "Enzo Crivelli",
          "ek_yazimlar": [
            "Crivelli"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Kerim Frei",
          "kanit": {
            "kaynak": "ibb20",
            "kaynak_adi": "Kerim Frei"
          },
          "ascii_yazim": "Kerim Frei",
          "ek_yazimlar": [
            "Frei"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Uğur Uçar",
          "kanit": {
            "kaynak": "ibb20",
            "kaynak_adi": "Uğur Uçar"
          },
          "ascii_yazim": "Ugur Ucar",
          "ek_yazimlar": [
            "Uçar"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Mert Günok",
          "kanit": {
            "kaynak": "ibb20",
            "kaynak_adi": "Mert Günok"
          },
          "ascii_yazim": "Mert Gunok",
          "ek_yazimlar": [
            "Günok"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Martin Škrtel",
          "kanit": {
            "kaynak": "ibb20",
            "kaynak_adi": "Martin Škrtel"
          },
          "ascii_yazim": "Martin Skrtel",
          "ek_yazimlar": [
            "Škrtel"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Berkay Özcan",
          "kanit": {
            "kaynak": "ibb20",
            "kaynak_adi": "Berkay Özcan"
          },
          "ascii_yazim": "Berkay Ozcan",
          "ek_yazimlar": [
            "Özcan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Azubuike Okechukwu",
          "kanit": {
            "kaynak": "ibb20",
            "kaynak_adi": "Azubuike Okechukwu"
          },
          "ascii_yazim": "Azubuike Okechukwu",
          "ek_yazimlar": [
            "Okechukwu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Onur Güney",
          "kanit": {
            "kaynak": "ibb20",
            "kaynak_adi": "Onur Güney"
          },
          "ascii_yazim": "Onur Guney",
          "ek_yazimlar": [
            "Güney"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Robinho",
          "kanit": {
            "kaynak": "ibb20",
            "kaynak_adi": "Robinho"
          },
          "ascii_yazim": "Robinho",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Júnior Caiçara",
          "kanit": {
            "kaynak": "ibb20",
            "kaynak_adi": "Júnior Caiçara"
          },
          "ascii_yazim": "Junior Caicara",
          "ek_yazimlar": [
            "Caiçara"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Gökhan İnler",
          "kanit": {
            "kaynak": "ibb20",
            "kaynak_adi": "Gökhan İnler"
          },
          "ascii_yazim": "Gokhan Inler",
          "ek_yazimlar": [
            "İnler",
            "Gökhan Inler"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Danijel Aleksić",
          "kanit": {
            "kaynak": "ibb20",
            "kaynak_adi": "Danijel Aleksić"
          },
          "ascii_yazim": "Danijel Aleksic",
          "ek_yazimlar": [
            "Aleksić"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "ibb20"
      ],
      "benzer_havuz_grubu": "kulup-ibb20",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-43",
      "konu": "Kulüpler / hatırlanan sezon",
      "soru": "Sivasspor’a 2021-22’de ilk Türkiye Kupası’nı getiren kadrodan bir isim söyle.",
      "sinirlar": "2021-22 sezonu resmî maçlarında süre alan A takım oyuncuları; yalnız final kadrosu değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 32,
      "cevaplar": [
        {
          "ad": "Uğur Çiftçi",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Uğur Çiftçi"
          },
          "ascii_yazim": "Ugur Ciftci",
          "ek_yazimlar": [
            "Çiftçi"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Aaron Appindangoyé",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Aaron Appindangoyé"
          },
          "ascii_yazim": "Aaron Appindangoye",
          "ek_yazimlar": [
            "Appindangoyé"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Isaac Cofie",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Isaac Cofie"
          },
          "ascii_yazim": "Isaac Cofie",
          "ek_yazimlar": [
            "Cofie"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Dimitrios Goutas",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Dimitrios Goutas"
          },
          "ascii_yazim": "Dimitrios Goutas",
          "ek_yazimlar": [
            "Goutas"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Max Gradel",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Max Gradel"
          },
          "ascii_yazim": "Max Gradel",
          "ek_yazimlar": [
            "Gradel"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Olarenwaju Kayode",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Olarenwaju Kayode"
          },
          "ascii_yazim": "Olarenwaju Kayode",
          "ek_yazimlar": [
            "Kayode"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Mustapha Yatabaré",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Mustapha Yatabaré"
          },
          "ascii_yazim": "Mustapha Yatabare",
          "ek_yazimlar": [
            "Yatabaré"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Sefa Yılmaz",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Sefa Yılmaz"
          },
          "ascii_yazim": "Sefa Yilmaz",
          "ek_yazimlar": [
            "Yılmaz"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Jorge Félix",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Jorge Félix"
          },
          "ascii_yazim": "Jorge Felix",
          "ek_yazimlar": [
            "Félix"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Samba Camara",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Samba Camara"
          },
          "ascii_yazim": "Samba Camara",
          "ek_yazimlar": [
            "Camara"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Moussa Konaté",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Moussa Konaté"
          },
          "ascii_yazim": "Moussa Konate",
          "ek_yazimlar": [
            "Konaté"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Erdoğan Yeşilyurt",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Erdoğan Yeşilyurt"
          },
          "ascii_yazim": "Erdogan Yesilyurt",
          "ek_yazimlar": [
            "Yeşilyurt"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Kerem Atakan Kesgin",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Kerem Atakan Kesgin"
          },
          "ascii_yazim": "Kerem Atakan Kesgin",
          "ek_yazimlar": [
            "Kesgin",
            "Kerem Kesgin"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Koray Altınay",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Koray Altınay"
          },
          "ascii_yazim": "Koray Altinay",
          "ek_yazimlar": [
            "Altınay"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Emirhan Tak",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Emirhan Tak"
          },
          "ascii_yazim": "Emirhan Tak",
          "ek_yazimlar": [
            "Tak"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Fredrik Ulvestad",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Fredrik Ulvestad"
          },
          "ascii_yazim": "Fredrik Ulvestad",
          "ek_yazimlar": [
            "Ulvestad"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Muammer Yıldırım",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Muammer Yıldırım"
          },
          "ascii_yazim": "Muammer Yildirim",
          "ek_yazimlar": [
            "Yıldırım"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Ali Şaşal Vural",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Ali Şaşal Vural"
          },
          "ascii_yazim": "Ali Sasal Vural",
          "ek_yazimlar": [
            "Vural",
            "Ali Vural"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Hakan Arslan",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Hakan Arslan"
          },
          "ascii_yazim": "Hakan Arslan",
          "ek_yazimlar": [
            "Arslan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Ziya Erdal",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Ziya Erdal"
          },
          "ascii_yazim": "Ziya Erdal",
          "ek_yazimlar": [
            "Erdal"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Özkan Yiğiter",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Özkan Yiğiter"
          },
          "ascii_yazim": "Ozkan Yigiter",
          "ek_yazimlar": [
            "Yiğiter"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Fayçal Fajr",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Fayçal Fajr"
          },
          "ascii_yazim": "Faycal Fajr",
          "ek_yazimlar": [
            "Fajr"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ahmet Oğuz",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Ahmet Oğuz"
          },
          "ascii_yazim": "Ahmet Oguz",
          "ek_yazimlar": [
            "Oğuz"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Emre Satılmış",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Emre Satılmış"
          },
          "ascii_yazim": "Emre Satilmis",
          "ek_yazimlar": [
            "Satılmış"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Caner Osmanpaşa",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Caner Osmanpaşa"
          },
          "ascii_yazim": "Caner Osmanpasa",
          "ek_yazimlar": [
            "Osmanpaşa"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Leke James",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Leke James"
          },
          "ascii_yazim": "Leke James",
          "ek_yazimlar": [
            "James"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Halit Çokyaşar",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Halit Çokyaşar"
          },
          "ascii_yazim": "Halit Cokyasar",
          "ek_yazimlar": [
            "Çokyaşar"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Kaan Onaran",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Kaan Onaran"
          },
          "ascii_yazim": "Kaan Onaran",
          "ek_yazimlar": [
            "Onaran"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Mehmet Albayrak",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Mehmet Albayrak"
          },
          "ascii_yazim": "Mehmet Albayrak",
          "ek_yazimlar": [
            "Albayrak"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Muhammed Ergin",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Muhammed Ergin"
          },
          "ascii_yazim": "Muhammed Ergin",
          "ek_yazimlar": [
            "Ergin"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Pedro Henrique",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Pedro Henrique"
          },
          "ascii_yazim": "Pedro Henrique",
          "ek_yazimlar": [
            "Henrique"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Azubuike Okechukwu",
          "kanit": {
            "kaynak": "sivas22",
            "kaynak_adi": "Azubuike Okechukwu"
          },
          "ascii_yazim": "Azubuike Okechukwu",
          "ek_yazimlar": [
            "Okechukwu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "sivas22"
      ],
      "benzer_havuz_grubu": "kulup-sivas22",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-44",
      "konu": "Kulüpler / Galatasaray 2013",
      "soru": "Galatasaray’ın Eylül 2013 Şampiyonlar Ligi listesinden bir futbolcu söyle.",
      "sinirlar": "Kulübün o tarihte bildirdiği 25 kişi; 2013–14 kış güncellemesi veya sezon boyunca süre alanlar listesi değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 25,
      "cevaplar": [
        {
          "ad": "Didier Drogba",
          "ascii_yazim": "Didier Drogba",
          "ek_yazimlar": [
            "Drogba"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu sorunun Avrupa sezonusıyla güçlü biçimde özdeşleşen yıldız veya kritik gol/performans; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS2013"
          },
          "yon": "sol"
        },
        {
          "ad": "Wesley Sneijder",
          "ascii_yazim": "Wesley Sneijder",
          "ek_yazimlar": [
            "Sneijder"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu sorunun Avrupa sezonusıyla güçlü biçimde özdeşleşen yıldız veya kritik gol/performans; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS2013"
          },
          "yon": "sol"
        },
        {
          "ad": "Fernando Muslera",
          "ascii_yazim": "Fernando Muslera",
          "ek_yazimlar": [
            "Muslera"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu sorunun Avrupa sezonusıyla güçlü biçimde özdeşleşen yıldız veya kritik gol/performans; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS2013"
          },
          "yon": "sol"
        },
        {
          "ad": "Burak Yılmaz",
          "ascii_yazim": "Burak Yilmaz",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu sorunun Avrupa sezonusıyla güçlü biçimde özdeşleşen yıldız veya kritik gol/performans; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS2013"
          },
          "yon": "sağ"
        },
        {
          "ad": "Felipe Melo",
          "ascii_yazim": "Felipe Melo",
          "ek_yazimlar": [
            "Melo"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS2013"
          },
          "yon": "sağ"
        },
        {
          "ad": "Selçuk İnan",
          "ascii_yazim": "Selcuk Inan",
          "ek_yazimlar": [
            "İnan"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS2013"
          },
          "yon": "sağ"
        },
        {
          "ad": "Hamit Altıntop",
          "ascii_yazim": "Hamit Altintop",
          "ek_yazimlar": [
            "Altıntop"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS2013"
          },
          "yon": "sol"
        },
        {
          "ad": "Bruma",
          "ascii_yazim": "Bruma",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS2013"
          },
          "yon": "sağ"
        },
        {
          "ad": "Umut Bulut",
          "ascii_yazim": "Umut Bulut",
          "ek_yazimlar": [
            "Bulut"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS2013"
          },
          "yon": "sol"
        },
        {
          "ad": "Emmanuel Eboué",
          "ascii_yazim": "Emmanuel Eboue",
          "ek_yazimlar": [
            "Emmanuel Eboue",
            "Eboué"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS2013"
          },
          "yon": "sol"
        },
        {
          "ad": "Albert Riera",
          "ascii_yazim": "Albert Riera",
          "ek_yazimlar": [
            "Riera"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS2013"
          },
          "yon": "sol"
        },
        {
          "ad": "Semih Kaya",
          "ascii_yazim": "Semih Kaya",
          "ek_yazimlar": [
            "Kaya"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS2013"
          },
          "yon": "sağ"
        },
        {
          "ad": "Hakan Balta",
          "ascii_yazim": "Hakan Balta",
          "ek_yazimlar": [
            "Balta"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS2013"
          },
          "yon": "sol"
        },
        {
          "ad": "Sabri Sarıoğlu",
          "ascii_yazim": "Sabri Sarioglu",
          "ek_yazimlar": [
            "Sarıoğlu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS2013"
          },
          "yon": "sağ"
        },
        {
          "ad": "Aurélien Chedjou",
          "ascii_yazim": "Aurelien Chedjou",
          "ek_yazimlar": [
            "Aurelien Chedjou",
            "Aurelion Chedjou",
            "Chedjou"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı Avrupa sezonu rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS2013"
          },
          "yon": "sağ"
        },
        {
          "ad": "Nordin Amrabat",
          "ascii_yazim": "Nordin Amrabat",
          "ek_yazimlar": [
            "Amrabat"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı Avrupa sezonu rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS2013"
          },
          "yon": "sol"
        },
        {
          "ad": "Dany Nounkeu",
          "ascii_yazim": "Dany Nounkeu",
          "ek_yazimlar": [
            "Nounkeu"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı Avrupa sezonu rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS2013"
          },
          "yon": "sol"
        },
        {
          "ad": "Emre Çolak",
          "ascii_yazim": "Emre Colak",
          "ek_yazimlar": [
            "Çolak"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı Avrupa sezonu rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS2013"
          },
          "yon": "sol"
        },
        {
          "ad": "Gökhan Zan",
          "ascii_yazim": "Gokhan Zan",
          "ek_yazimlar": [
            "Zan"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı Avrupa sezonu rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS2013"
          },
          "yon": "sol"
        },
        {
          "ad": "Ceyhun Gülselam",
          "ascii_yazim": "Ceyhun Gulselam",
          "ek_yazimlar": [
            "Gülselam"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kadroda az/hiç süre almayan veya bu Avrupa sezonuyla daha az ilişkilendirilen isim; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS2013"
          },
          "yon": "sağ"
        },
        {
          "ad": "Aydın Yılmaz",
          "ascii_yazim": "Aydin Yilmaz",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kadroda az/hiç süre almayan veya bu Avrupa sezonuyla daha az ilişkilendirilen isim; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS2013"
          },
          "yon": "sol"
        },
        {
          "ad": "Yekta Kurtuluş",
          "ascii_yazim": "Yekta Kurtulus",
          "ek_yazimlar": [
            "Kurtuluş"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kadroda az/hiç süre almayan veya bu Avrupa sezonuyla daha az ilişkilendirilen isim; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS2013"
          },
          "yon": "sağ"
        },
        {
          "ad": "Engin Baytar",
          "ascii_yazim": "Engin Baytar",
          "ek_yazimlar": [
            "Baytar"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kadroda az/hiç süre almayan veya bu Avrupa sezonuyla daha az ilişkilendirilen isim; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS2013"
          },
          "yon": "sağ"
        },
        {
          "ad": "Eray İşcan",
          "ascii_yazim": "Eray Iscan",
          "ek_yazimlar": [
            "İşcan"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kadroda az/hiç süre almayan veya bu Avrupa sezonuyla daha az ilişkilendirilen isim; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS2013"
          },
          "yon": "sağ"
        },
        {
          "ad": "Ufuk Ceylan",
          "ascii_yazim": "Ufuk Ceylan",
          "ek_yazimlar": [
            "Ceylan"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kadroda az/hiç süre almayan veya bu Avrupa sezonuyla daha az ilişkilendirilen isim; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS2013"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "GS2013"
      ],
      "benzer_havuz_grubu": "kulup-gs13",
      "editor_notu": "Cevap kümesi önceki K50 kaydından taşındı; bu çalışmada tarihsel kaynak baştan taranmadı. Yeni soru kimliği eski yayını değiştirmez.",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-45",
      "konu": "Millî takım / 2000",
      "soru": "EURO 2000’de çeyrek final oynayan Türkiye kadrosundan bir futbolcu söyle.",
      "sinirlar": "Nihai 22 kişilik turnuva kadrosu. Aday kadro veya maçta süre alma şartı yok. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 22,
      "cevaplar": [
        {
          "ad": "Hakan Şükür",
          "ascii_yazim": "Hakan Sukur",
          "ek_yazimlar": [
            "Şükür"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu sorunun turnuvasıyla güçlü biçimde özdeşleşen yıldız veya kritik gol/performans; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "EURO2000"
          },
          "yon": "sağ"
        },
        {
          "ad": "Rüştü Reçber",
          "ascii_yazim": "Rustu Recber",
          "ek_yazimlar": [
            "Reçber"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu sorunun turnuvasıyla güçlü biçimde özdeşleşen yıldız veya kritik gol/performans; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "EURO2000"
          },
          "yon": "sağ"
        },
        {
          "ad": "Sergen Yalçın",
          "ascii_yazim": "Sergen Yalcin",
          "ek_yazimlar": [
            "Yalçın"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu sorunun turnuvasıyla güçlü biçimde özdeşleşen yıldız veya kritik gol/performans; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "EURO2000"
          },
          "yon": "sağ"
        },
        {
          "ad": "Okan Buruk",
          "ascii_yazim": "Okan Buruk",
          "ek_yazimlar": [
            "Buruk"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "EURO2000"
          },
          "yon": "sağ"
        },
        {
          "ad": "Tugay Kerimoğlu",
          "ascii_yazim": "Tugay Kerimoglu",
          "ek_yazimlar": [
            "Kerimoğlu"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "EURO2000"
          },
          "yon": "sağ"
        },
        {
          "ad": "Alpay Özalan",
          "ascii_yazim": "Alpay Ozalan",
          "ek_yazimlar": [
            "Özalan",
            "Alpay"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "EURO2000"
          },
          "yon": "sağ"
        },
        {
          "ad": "Ümit Davala",
          "ascii_yazim": "Umit Davala",
          "ek_yazimlar": [
            "Davala"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "EURO2000"
          },
          "yon": "sol"
        },
        {
          "ad": "Arif Erdem",
          "ascii_yazim": "Arif Erdem",
          "ek_yazimlar": [
            "Erdem"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "EURO2000"
          },
          "yon": "sol"
        },
        {
          "ad": "Ergün Penbe",
          "ascii_yazim": "Ergun Penbe",
          "ek_yazimlar": [
            "Penbe"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "EURO2000"
          },
          "yon": "sol"
        },
        {
          "ad": "Hakan Ünsal",
          "ascii_yazim": "Hakan Unsal",
          "ek_yazimlar": [
            "Ünsal"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "EURO2000"
          },
          "yon": "sağ"
        },
        {
          "ad": "Suat Kaya",
          "ascii_yazim": "Suat Kaya",
          "ek_yazimlar": [
            "Kaya"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "EURO2000"
          },
          "yon": "sağ"
        },
        {
          "ad": "Tayfur Havutçu",
          "ascii_yazim": "Tayfur Havutcu",
          "ek_yazimlar": [
            "Havutçu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "EURO2000"
          },
          "yon": "sol"
        },
        {
          "ad": "Fatih Akyel",
          "ascii_yazim": "Fatih Akyel",
          "ek_yazimlar": [
            "Akyel"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "EURO2000"
          },
          "yon": "sol"
        },
        {
          "ad": "Ogün Temizkanoğlu",
          "ascii_yazim": "Ogun Temizkanoglu",
          "ek_yazimlar": [
            "Temizkanoğlu"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı turnuva rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "EURO2000"
          },
          "yon": "sol"
        },
        {
          "ad": "Tayfun Korkut",
          "ascii_yazim": "Tayfun Korkut",
          "ek_yazimlar": [
            "Korkut"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı turnuva rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "EURO2000"
          },
          "yon": "sağ"
        },
        {
          "ad": "Abdullah Ercan",
          "ascii_yazim": "Abdullah Ercan",
          "ek_yazimlar": [
            "Ercan"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı turnuva rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "EURO2000"
          },
          "yon": "sağ"
        },
        {
          "ad": "Oktay Derelioğlu",
          "ascii_yazim": "Oktay Derelioglu",
          "ek_yazimlar": [
            "Derelioğlu"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı turnuva rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "EURO2000"
          },
          "yon": "sol"
        },
        {
          "ad": "Mustafa İzzet",
          "ascii_yazim": "Mustafa Izzet",
          "ek_yazimlar": [
            "Muzzy Izzet",
            "Muzzy İzzet",
            "İzzet"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı turnuva rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "EURO2000"
          },
          "yon": "sağ"
        },
        {
          "ad": "Fevzi Tuncay",
          "ascii_yazim": "Fevzi Tuncay",
          "ek_yazimlar": [
            "Tuncay"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kadroda az/hiç süre almayan veya bu turnuvayla daha az ilişkilendirilen isim; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "EURO2000"
          },
          "yon": "sağ"
        },
        {
          "ad": "Ömer Çatkıç",
          "ascii_yazim": "Omer Catkic",
          "ek_yazimlar": [
            "Çatkıç"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kadroda az/hiç süre almayan veya bu turnuvayla daha az ilişkilendirilen isim; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "EURO2000"
          },
          "yon": "sol"
        },
        {
          "ad": "Osman Özköylü",
          "ascii_yazim": "Osman Ozkoylu",
          "ek_yazimlar": [
            "Özköylü"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kadroda az/hiç süre almayan veya bu turnuvayla daha az ilişkilendirilen isim; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "EURO2000"
          },
          "yon": "sağ"
        },
        {
          "ad": "Ayhan Akman",
          "ascii_yazim": "Ayhan Akman",
          "ek_yazimlar": [
            "Akman"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kadroda az/hiç süre almayan veya bu turnuvayla daha az ilişkilendirilen isim; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "EURO2000"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "EURO2000"
      ],
      "benzer_havuz_grubu": "milli-2000",
      "editor_notu": "Cevap kümesi önceki K50 kaydından taşındı; bu çalışmada tarihsel kaynak baştan taranmadı. Yeni soru kimliği eski yayını değiştirmez.",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-46",
      "konu": "Millî takım / iki turnuva",
      "soru": "Hem Dünya Kupası hem Avrupa Şampiyonası kadrosuna girmiş bir Türk futbolcu söyle. 2024 sonuna kadar.",
      "sinirlar": "1954/2002 Dünya Kupaları ile 1996-2024 Avrupa Şampiyonaları nihai kadroları. Maçta süre alma şartı yok. Türkiye’nin 1954 kadrosundan EURO kadrosuna giren olmadığı için kesişim 2002 kadrosundan oluşur. 2026 Dünya Kupası dahil değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 18,
      "cevaplar": [
        {
          "ad": "Rüştü Reçber",
          "ascii_yazim": "Rustu Recber",
          "ek_yazimlar": [
            "Reçber"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu sorunun turnuvasıyla güçlü biçimde özdeşleşen yıldız veya kritik gol/performans; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sağ"
        },
        {
          "ad": "Ömer Çatkıç",
          "ascii_yazim": "Omer Catkic",
          "ek_yazimlar": [
            "Çatkıç"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kadroda az/hiç süre almayan veya bu turnuvayla daha az ilişkilendirilen isim; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sol"
        },
        {
          "ad": "Emre Aşık",
          "ascii_yazim": "Emre Asik",
          "ek_yazimlar": [
            "Aşık"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Kadroda az/hiç süre almayan veya bu turnuvayla daha az ilişkilendirilen isim; en zor gruba kondu.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sağ"
        },
        {
          "ad": "Bülent Korkmaz",
          "ascii_yazim": "Bulent Korkmaz",
          "ek_yazimlar": [
            "Korkmaz"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sağ"
        },
        {
          "ad": "Fatih Akyel",
          "ascii_yazim": "Fatih Akyel",
          "ek_yazimlar": [
            "Akyel"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sağ"
        },
        {
          "ad": "Alpay Özalan",
          "ascii_yazim": "Alpay Ozalan",
          "ek_yazimlar": [
            "Özalan",
            "Alpay"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sol"
        },
        {
          "ad": "Hakan Ünsal",
          "ascii_yazim": "Hakan Unsal",
          "ek_yazimlar": [
            "Ünsal"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sağ"
        },
        {
          "ad": "Okan Buruk",
          "ascii_yazim": "Okan Buruk",
          "ek_yazimlar": [
            "Buruk"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sol"
        },
        {
          "ad": "Tugay Kerimoğlu",
          "ascii_yazim": "Tugay Kerimoglu",
          "ek_yazimlar": [
            "Kerimoğlu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sağ"
        },
        {
          "ad": "Mustafa İzzet",
          "ascii_yazim": "Mustafa Izzet",
          "ek_yazimlar": [
            "Muzzy Izzet",
            "Mustafa Kemal İzzet",
            "İzzet"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı turnuva rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sol"
        },
        {
          "ad": "Tayfur Havutçu",
          "ascii_yazim": "Tayfur Havutcu",
          "ek_yazimlar": [
            "Havutçu"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı turnuva rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sağ"
        },
        {
          "ad": "Ergün Penbe",
          "ascii_yazim": "Ergun Penbe",
          "ek_yazimlar": [
            "Penbe"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin ilişkilendirebileceği, orta güçlükte cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sol"
        },
        {
          "ad": "Abdullah Ercan",
          "ascii_yazim": "Abdullah Ercan",
          "ek_yazimlar": [
            "Ercan"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı turnuva rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sağ"
        },
        {
          "ad": "Emre Belözoğlu",
          "ascii_yazim": "Emre Belozoglu",
          "ek_yazimlar": [
            "Belözoğlu"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sol"
        },
        {
          "ad": "Ümit Davala",
          "ascii_yazim": "Umit Davala",
          "ek_yazimlar": [
            "Davala"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Dönemin çok tanınan oyuncusu; soruya uygunluğu kolay hatırlanabilir.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sağ"
        },
        {
          "ad": "Arif Erdem",
          "ascii_yazim": "Arif Erdem",
          "ek_yazimlar": [
            "Erdem"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı turnuva rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sağ"
        },
        {
          "ad": "Hakan Şükür",
          "ascii_yazim": "Hakan Sukur",
          "ek_yazimlar": [
            "Şükür"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu sorunun turnuvasıyla güçlü biçimde özdeşleşen yıldız veya kritik gol/performans; ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sağ"
        },
        {
          "ad": "Nihat Kahveci",
          "ascii_yazim": "Nihat Kahveci",
          "ek_yazimlar": [
            "Kahveci"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Daha sınırlı turnuva rolü veya daha eski bağlantısı nedeniyle zor hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "DFB_02",
            "onceki_soru_id": "Q11"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "DFB_02",
        "EURO1996",
        "EURO2000",
        "TFF_08_SQUAD"
      ],
      "benzer_havuz_grubu": "milli-2002",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-47",
      "konu": "Kupa / Anadolu kadroları",
      "soru": "2016-17’de Türkiye Kupası’nı kazanan Konyaspor kadrosundan bir futbolcu söyle.",
      "sinirlar": "O sezonun A takım kadrosu; sadece finalin ilk 11’i değil. Sezon içi transferler dahil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 24,
      "cevaplar": [
        {
          "ad": "Kaya Tarakcı",
          "kanit": {
            "kaynak": "konya17",
            "kaynak_adi": "Kaya Tarakcı"
          },
          "ascii_yazim": "Kaya Tarakci",
          "ek_yazimlar": [
            "Kaya Tarakçı",
            "Tarakcı"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Volkan Fındıklı",
          "kanit": {
            "kaynak": "konya17",
            "kaynak_adi": "Volkan Fındıklı"
          },
          "ascii_yazim": "Volkan Findikli",
          "ek_yazimlar": [
            "Fındıklı"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Barry Douglas",
          "kanit": {
            "kaynak": "konya17",
            "kaynak_adi": "Barry Douglas"
          },
          "ascii_yazim": "Barry Douglas",
          "ek_yazimlar": [
            "Douglas"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Ali Turan",
          "kanit": {
            "kaynak": "konya17",
            "kaynak_adi": "Ali Turan"
          },
          "ascii_yazim": "Ali Turan",
          "ek_yazimlar": [
            "Turan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Selim Ay",
          "kanit": {
            "kaynak": "konya17",
            "kaynak_adi": "Selim Ay"
          },
          "ascii_yazim": "Selim Ay",
          "ek_yazimlar": [
            "Ay"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Jens Jønsson",
          "kanit": {
            "kaynak": "konya17",
            "kaynak_adi": "Jens Jønsson"
          },
          "ascii_yazim": "Jens Jonsson",
          "ek_yazimlar": [
            "Jønsson",
            "Jens Jonsson"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ömer Ali Şahiner",
          "kanit": {
            "kaynak": "konya17",
            "kaynak_adi": "Ömer Ali Şahiner"
          },
          "ascii_yazim": "Omer Ali Sahiner",
          "ek_yazimlar": [
            "Şahiner"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Ali Çamdalı",
          "kanit": {
            "kaynak": "konya17",
            "kaynak_adi": "Ali Çamdalı"
          },
          "ascii_yazim": "Ali Camdali",
          "ek_yazimlar": [
            "Çamdalı"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Dimitar Rangelov",
          "kanit": {
            "kaynak": "konya17",
            "kaynak_adi": "Dimitar Rangelov"
          },
          "ascii_yazim": "Dimitar Rangelov",
          "ek_yazimlar": [
            "Rangelov"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Riad Bajić",
          "kanit": {
            "kaynak": "konya17",
            "kaynak_adi": "Riad Bajić"
          },
          "ascii_yazim": "Riad Bajic",
          "ek_yazimlar": [
            "Bajić"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Deni Milošević",
          "kanit": {
            "kaynak": "konya17",
            "kaynak_adi": "Deni Milošević"
          },
          "ascii_yazim": "Deni Milosevic",
          "ek_yazimlar": [
            "Milošević"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Marc Kibong Mbamba",
          "kanit": {
            "kaynak": "konya17",
            "kaynak_adi": "Marc Kibong Mbamba"
          },
          "ascii_yazim": "Marc Kibong Mbamba",
          "ek_yazimlar": [
            "Mbamba"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Emre Can Atila",
          "kanit": {
            "kaynak": "konya17",
            "kaynak_adi": "Emre Can Atila"
          },
          "ascii_yazim": "Emre Can Atila",
          "ek_yazimlar": [
            "Atila"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Amir Hadžiahmetović",
          "kanit": {
            "kaynak": "konya17",
            "kaynak_adi": "Amir Hadžiahmetović"
          },
          "ascii_yazim": "Amir Hadziahmetovic",
          "ek_yazimlar": [
            "Hadžiahmetović"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Can Demir Aktav",
          "kanit": {
            "kaynak": "konya17",
            "kaynak_adi": "Can Demir Aktav"
          },
          "ascii_yazim": "Can Demir Aktav",
          "ek_yazimlar": [
            "Aktav"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Moryké Fofana",
          "kanit": {
            "kaynak": "konya17",
            "kaynak_adi": "Moryké Fofana"
          },
          "ascii_yazim": "Moryke Fofana",
          "ek_yazimlar": [
            "Fofana"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Abdulaziz Demircan",
          "kanit": {
            "kaynak": "konya17",
            "kaynak_adi": "Abdulaziz Demircan"
          },
          "ascii_yazim": "Abdulaziz Demircan",
          "ek_yazimlar": [
            "Demircan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Jagoš Vuković",
          "kanit": {
            "kaynak": "konya17",
            "kaynak_adi": "Jagoš Vuković"
          },
          "ascii_yazim": "Jagos Vukovic",
          "ek_yazimlar": [
            "Vuković"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Alban Meha",
          "kanit": {
            "kaynak": "konya17",
            "kaynak_adi": "Alban Meha"
          },
          "ascii_yazim": "Alban Meha",
          "ek_yazimlar": [
            "Meha"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Serkan Kırıntılı",
          "kanit": {
            "kaynak": "konya17",
            "kaynak_adi": "Serkan Kırıntılı"
          },
          "ascii_yazim": "Serkan Kirintili",
          "ek_yazimlar": [
            "Kırıntılı"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Mehmet Uslu",
          "kanit": {
            "kaynak": "konya17",
            "kaynak_adi": "Mehmet Uslu"
          },
          "ascii_yazim": "Mehmet Uslu",
          "ek_yazimlar": [
            "Uslu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Halil İbrahim Sönmez",
          "kanit": {
            "kaynak": "konya17",
            "kaynak_adi": "Halil İbrahim Sönmez"
          },
          "ascii_yazim": "Halil Ibrahim Sonmez",
          "ek_yazimlar": [
            "Sönmez"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ioan Hora",
          "kanit": {
            "kaynak": "konya17",
            "kaynak_adi": "Ioan Hora"
          },
          "ascii_yazim": "Ioan Hora",
          "ek_yazimlar": [
            "Hora"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Mücahit Can Akçay",
          "kanit": {
            "kaynak": "konya17",
            "kaynak_adi": "Mücahit Can Akçay"
          },
          "ascii_yazim": "Mucahit Can Akcay",
          "ek_yazimlar": [
            "Akçay"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "konya17"
      ],
      "benzer_havuz_grubu": "kulup-konya17",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-48",
      "konu": "Kupa / Anadolu kadroları",
      "soru": "2017-18’de Türkiye Kupası’nı kazanan Akhisarspor’dan bir futbolcu yaz.",
      "sinirlar": "O sezonun A takım kadrosu; sadece finalin ilk 11’i değil. Sezon içi transferler dahil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 28,
      "cevaplar": [
        {
          "ad": "Milan Lukač",
          "kanit": {
            "kaynak": "akhisar18",
            "kaynak_adi": "Milan Lukač"
          },
          "ascii_yazim": "Milan Lukac",
          "ek_yazimlar": [
            "Lukač"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Alperen Babacan",
          "kanit": {
            "kaynak": "akhisar18",
            "kaynak_adi": "Alperen Babacan"
          },
          "ascii_yazim": "Alperen Babacan",
          "ek_yazimlar": [
            "Babacan"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Eray Ataseven",
          "kanit": {
            "kaynak": "akhisar18",
            "kaynak_adi": "Eray Ataseven"
          },
          "ascii_yazim": "Eray Ataseven",
          "ek_yazimlar": [
            "Ataseven"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Aykut Çeviker",
          "kanit": {
            "kaynak": "akhisar18",
            "kaynak_adi": "Aykut Çeviker"
          },
          "ascii_yazim": "Aykut Ceviker",
          "ek_yazimlar": [
            "Çeviker"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Hélder Barbosa",
          "kanit": {
            "kaynak": "akhisar18",
            "kaynak_adi": "Hélder Barbosa"
          },
          "ascii_yazim": "Helder Barbosa",
          "ek_yazimlar": [
            "Barbosa"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Muğdat Çelik",
          "kanit": {
            "kaynak": "akhisar18",
            "kaynak_adi": "Muğdat Çelik"
          },
          "ascii_yazim": "Mugdat Celik",
          "ek_yazimlar": [
            "Çelik"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ioan Hora",
          "kanit": {
            "kaynak": "akhisar18",
            "kaynak_adi": "Ioan Hora"
          },
          "ascii_yazim": "Ioan Hora",
          "ek_yazimlar": [
            "Hora"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Soner Aydoğdu",
          "kanit": {
            "kaynak": "akhisar18",
            "kaynak_adi": "Soner Aydoğdu"
          },
          "ascii_yazim": "Soner Aydogdu",
          "ek_yazimlar": [
            "Aydoğdu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Onur Ayık",
          "kanit": {
            "kaynak": "akhisar18",
            "kaynak_adi": "Onur Ayık"
          },
          "ascii_yazim": "Onur Ayik",
          "ek_yazimlar": [
            "Ayık"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Paulo Henrique",
          "kanit": {
            "kaynak": "akhisar18",
            "kaynak_adi": "Paulo Henrique"
          },
          "ascii_yazim": "Paulo Henrique",
          "ek_yazimlar": [
            "Henrique"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Miguel Lopes",
          "kanit": {
            "kaynak": "akhisar18",
            "kaynak_adi": "Miguel Lopes"
          },
          "ascii_yazim": "Miguel Lopes",
          "ek_yazimlar": [
            "Lopes"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Orhan Taşdelen",
          "kanit": {
            "kaynak": "akhisar18",
            "kaynak_adi": "Orhan Taşdelen"
          },
          "ascii_yazim": "Orhan Tasdelen",
          "ek_yazimlar": [
            "Taşdelen"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Hasan Ali Adıgüzel",
          "kanit": {
            "kaynak": "akhisar18",
            "kaynak_adi": "Hasan Ali Adıgüzel"
          },
          "ascii_yazim": "Hasan Ali Adiguzel",
          "ek_yazimlar": [
            "Adıgüzel"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Ömer Bayram",
          "kanit": {
            "kaynak": "akhisar18",
            "kaynak_adi": "Ömer Bayram"
          },
          "ascii_yazim": "Omer Bayram",
          "ek_yazimlar": [
            "Bayram"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Abdoul Sissoko",
          "kanit": {
            "kaynak": "akhisar18",
            "kaynak_adi": "Abdoul Sissoko"
          },
          "ascii_yazim": "Abdoul Sissoko",
          "ek_yazimlar": [
            "Sissoko"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Yevhen Seleznyov",
          "kanit": {
            "kaynak": "akhisar18",
            "kaynak_adi": "Yevhen Seleznyov"
          },
          "ascii_yazim": "Yevhen Seleznyov",
          "ek_yazimlar": [
            "Seleznyov"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Mustafa Yumlu",
          "kanit": {
            "kaynak": "akhisar18",
            "kaynak_adi": "Mustafa Yumlu"
          },
          "ascii_yazim": "Mustafa Yumlu",
          "ek_yazimlar": [
            "Yumlu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Dany Nounkeu",
          "kanit": {
            "kaynak": "akhisar18",
            "kaynak_adi": "Dany Nounkeu"
          },
          "ascii_yazim": "Dany Nounkeu",
          "ek_yazimlar": [
            "Nounkeu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Bilal Kısa",
          "kanit": {
            "kaynak": "akhisar18",
            "kaynak_adi": "Bilal Kısa"
          },
          "ascii_yazim": "Bilal Kisa",
          "ek_yazimlar": [
            "Kısa"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Olcan Adın",
          "kanit": {
            "kaynak": "akhisar18",
            "kaynak_adi": "Olcan Adın"
          },
          "ascii_yazim": "Olcan Adin",
          "ek_yazimlar": [
            "Adın"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Daniel Larsson",
          "kanit": {
            "kaynak": "akhisar18",
            "kaynak_adi": "Daniel Larsson"
          },
          "ascii_yazim": "Daniel Larsson",
          "ek_yazimlar": [
            "Larsson"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Bora Körk",
          "kanit": {
            "kaynak": "akhisar18",
            "kaynak_adi": "Bora Körk"
          },
          "ascii_yazim": "Bora Kork",
          "ek_yazimlar": [
            "Körk"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Marvin Emnes",
          "kanit": {
            "kaynak": "akhisar18",
            "kaynak_adi": "Marvin Emnes"
          },
          "ascii_yazim": "Marvin Emnes",
          "ek_yazimlar": [
            "Emnes"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Geoffrey Mujangi Bia",
          "kanit": {
            "kaynak": "akhisar18",
            "kaynak_adi": "Geoffrey Mujangi Bia"
          },
          "ascii_yazim": "Geoffrey Mujangi Bia",
          "ek_yazimlar": [
            "Bia"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Serginho",
          "kanit": {
            "kaynak": "akhisar18",
            "kaynak_adi": "Serginho"
          },
          "ascii_yazim": "Serginho",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Caner Osmanpaşa",
          "kanit": {
            "kaynak": "akhisar18",
            "kaynak_adi": "Caner Osmanpaşa"
          },
          "ascii_yazim": "Caner Osmanpasa",
          "ek_yazimlar": [
            "Osmanpaşa"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Kadir Keleş",
          "kanit": {
            "kaynak": "akhisar18",
            "kaynak_adi": "Kadir Keleş"
          },
          "ascii_yazim": "Kadir Keles",
          "ek_yazimlar": [
            "Keleş"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Fatih Öztürk",
          "kanit": {
            "kaynak": "akhisar18",
            "kaynak_adi": "Fatih Öztürk"
          },
          "ascii_yazim": "Fatih Ozturk",
          "ek_yazimlar": [
            "Öztürk"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "akhisar18"
      ],
      "benzer_havuz_grubu": "kulup-akhisar18",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-49",
      "konu": "Millî takım / Konfederasyonlar Kupası",
      "soru": "Türkiye’nin üçüncü olduğu 2003 Konfederasyonlar Kupası kadrosundan bir isim söyle.",
      "sinirlar": "23 kişilik nihai turnuva kadrosu; maçta süre alma şartı yok. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 23,
      "cevaplar": [
        {
          "ad": "Rüştü Reçber",
          "kanit": {
            "kaynak": "confed",
            "kaynak_adi": "Rüştü Reçber"
          },
          "ascii_yazim": "Rustu Recber",
          "ek_yazimlar": [
            "Reçber"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Fatih Sonkaya",
          "kanit": {
            "kaynak": "confed",
            "kaynak_adi": "Fatih Sonkaya"
          },
          "ascii_yazim": "Fatih Sonkaya",
          "ek_yazimlar": [
            "Sonkaya"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Bülent Korkmaz",
          "kanit": {
            "kaynak": "confed",
            "kaynak_adi": "Bülent Korkmaz"
          },
          "ascii_yazim": "Bulent Korkmaz",
          "ek_yazimlar": [
            "Korkmaz"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Fatih Akyel",
          "kanit": {
            "kaynak": "confed",
            "kaynak_adi": "Fatih Akyel"
          },
          "ascii_yazim": "Fatih Akyel",
          "ek_yazimlar": [
            "Akyel"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Alpay Özalan",
          "kanit": {
            "kaynak": "confed",
            "kaynak_adi": "Alpay Özalan"
          },
          "ascii_yazim": "Alpay Ozalan",
          "ek_yazimlar": [
            "Alpay",
            "Özalan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Ergün Penbe",
          "kanit": {
            "kaynak": "confed",
            "kaynak_adi": "Ergün Penbe"
          },
          "ascii_yazim": "Ergun Penbe",
          "ek_yazimlar": [
            "Penbe"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Serkan Balcı",
          "kanit": {
            "kaynak": "confed",
            "kaynak_adi": "Serkan Balcı"
          },
          "ascii_yazim": "Serkan Balci",
          "ek_yazimlar": [
            "Balcı"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Volkan Arslan",
          "kanit": {
            "kaynak": "confed",
            "kaynak_adi": "Volkan Arslan"
          },
          "ascii_yazim": "Volkan Arslan",
          "ek_yazimlar": [
            "Arslan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Tuncay Şanlı",
          "kanit": {
            "kaynak": "confed",
            "kaynak_adi": "Tuncay Şanlı"
          },
          "ascii_yazim": "Tuncay Sanli",
          "ek_yazimlar": [
            "Şanlı"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Yıldıray Baştürk",
          "kanit": {
            "kaynak": "confed",
            "kaynak_adi": "Yıldıray Baştürk"
          },
          "ascii_yazim": "Yildiray Basturk",
          "ek_yazimlar": [
            "Baştürk"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Nihat Kahveci",
          "kanit": {
            "kaynak": "confed",
            "kaynak_adi": "Nihat Kahveci"
          },
          "ascii_yazim": "Nihat Kahveci",
          "ek_yazimlar": [
            "Kahveci"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Ömer Çatkıç",
          "kanit": {
            "kaynak": "confed",
            "kaynak_adi": "Ömer Çatkıç"
          },
          "ascii_yazim": "Omer Catkic",
          "ek_yazimlar": [
            "Çatkıç"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ahmet Yıldırım",
          "kanit": {
            "kaynak": "confed",
            "kaynak_adi": "Ahmet Yıldırım"
          },
          "ascii_yazim": "Ahmet Yildirim",
          "ek_yazimlar": [
            "Yıldırım"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Deniz Barış",
          "kanit": {
            "kaynak": "confed",
            "kaynak_adi": "Deniz Barış"
          },
          "ascii_yazim": "Deniz Baris",
          "ek_yazimlar": [
            "Barış"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "İbrahim Üzülmez",
          "kanit": {
            "kaynak": "confed",
            "kaynak_adi": "İbrahim Üzülmez"
          },
          "ascii_yazim": "Ibrahim Uzulmez",
          "ek_yazimlar": [
            "Üzülmez"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Okan Yılmaz",
          "kanit": {
            "kaynak": "confed",
            "kaynak_adi": "Okan Yılmaz"
          },
          "ascii_yazim": "Okan Yilmaz",
          "ek_yazimlar": [
            "Yılmaz"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Servet Çetin",
          "kanit": {
            "kaynak": "confed",
            "kaynak_adi": "Servet Çetin"
          },
          "ascii_yazim": "Servet Cetin",
          "ek_yazimlar": [
            "Çetin"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Hüseyin Kartal",
          "kanit": {
            "kaynak": "confed",
            "kaynak_adi": "Hüseyin Kartal"
          },
          "ascii_yazim": "Huseyin Kartal",
          "ek_yazimlar": [
            "Kartal"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Necati Ateş",
          "kanit": {
            "kaynak": "confed",
            "kaynak_adi": "Necati Ateş"
          },
          "ascii_yazim": "Necati Ates",
          "ek_yazimlar": [
            "Ateş"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Selçuk Şahin",
          "kanit": {
            "kaynak": "confed",
            "kaynak_adi": "Selçuk Şahin"
          },
          "ascii_yazim": "Selcuk Sahin",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "İbrahim Toraman",
          "kanit": {
            "kaynak": "confed",
            "kaynak_adi": "İbrahim Toraman"
          },
          "ascii_yazim": "Ibrahim Toraman",
          "ek_yazimlar": [
            "Toraman"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Gökdeniz Karadeniz",
          "kanit": {
            "kaynak": "confed",
            "kaynak_adi": "Gökdeniz Karadeniz"
          },
          "ascii_yazim": "Gokdeniz Karadeniz",
          "ek_yazimlar": [
            "Karadeniz"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Murat Şahin",
          "kanit": {
            "kaynak": "confed",
            "kaynak_adi": "Murat Şahin"
          },
          "ascii_yazim": "Murat Sahin",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "confed"
      ],
      "benzer_havuz_grubu": "milli-2003",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D54-50",
      "konu": "Lig / uzun kariyer",
      "soru": "Süper Lig’de en az 400 maça çıkmış bir futbolcu yaz.",
      "sinirlar": "1959’dan beri en üst ligde toplam en az 400 maç. Türkiye Kupası, Avrupa ve alt lig maçları dahil değil. Genel bilgi sınırı 2025-26 sezonu sonudur. 2026-27 dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 28,
      "cevaplar": [
        {
          "ad": "Umut Bulut",
          "kanit": {
            "kaynak": "appear",
            "kaynak_adi": "Umut Bulut",
            "esik": 400
          },
          "ascii_yazim": "Umut Bulut",
          "ek_yazimlar": [
            "Bulut"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Oğuz Çetin",
          "kanit": {
            "kaynak": "appear",
            "kaynak_adi": "Oğuz Çetin",
            "esik": 400
          },
          "ascii_yazim": "Oguz Cetin",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Rıza Çalımbay",
          "kanit": {
            "kaynak": "appear",
            "kaynak_adi": "Rıza Çalımbay",
            "esik": 400
          },
          "ascii_yazim": "Riza Calimbay",
          "ek_yazimlar": [
            "Çalımbay"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Hakan Şükür",
          "kanit": {
            "kaynak": "appear",
            "kaynak_adi": "Hakan Şükür",
            "esik": 400
          },
          "ascii_yazim": "Hakan Sukur",
          "ek_yazimlar": [
            "Şükür"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Hami Mandıralı",
          "kanit": {
            "kaynak": "appear",
            "kaynak_adi": "Hami Mandıralı",
            "esik": 400
          },
          "ascii_yazim": "Hami Mandirali",
          "ek_yazimlar": [
            "Mandıralı"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Kemal Yıldırım",
          "kanit": {
            "kaynak": "appear",
            "kaynak_adi": "Kemal Yıldırım",
            "esik": 400
          },
          "ascii_yazim": "Kemal Yildirim",
          "ek_yazimlar": [
            "Yıldırım"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Mehmet Nas",
          "kanit": {
            "kaynak": "appear",
            "kaynak_adi": "Mehmet Nas",
            "esik": 400
          },
          "ascii_yazim": "Mehmet Nas",
          "ek_yazimlar": [
            "Nas"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Veysel Sarı",
          "kanit": {
            "kaynak": "appear",
            "kaynak_adi": "Veysel Sarı",
            "esik": 400
          },
          "ascii_yazim": "Veysel Sari",
          "ek_yazimlar": [
            "Sarı"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Fernando Muslera",
          "kanit": {
            "kaynak": "appear",
            "kaynak_adi": "Fernando Muslera",
            "esik": 400
          },
          "ascii_yazim": "Fernando Muslera",
          "ek_yazimlar": [
            "Muslera"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Recep Çetin",
          "kanit": {
            "kaynak": "appear",
            "kaynak_adi": "Recep Çetin",
            "esik": 400
          },
          "ascii_yazim": "Recep Cetin",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Güray Vural",
          "kanit": {
            "kaynak": "appear",
            "kaynak_adi": "Güray Vural",
            "esik": 400
          },
          "ascii_yazim": "Guray Vural",
          "ek_yazimlar": [
            "Vural"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Müjdat Yetkiner",
          "kanit": {
            "kaynak": "appear",
            "kaynak_adi": "Müjdat Yetkiner",
            "esik": 400
          },
          "ascii_yazim": "Mujdat Yetkiner",
          "ek_yazimlar": [
            "Yetkiner"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Bülent Korkmaz",
          "kanit": {
            "kaynak": "appear",
            "kaynak_adi": "Bülent Korkmaz",
            "esik": 400
          },
          "ascii_yazim": "Bulent Korkmaz",
          "ek_yazimlar": [
            "Korkmaz"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Ömer Çatkıç",
          "kanit": {
            "kaynak": "appear",
            "kaynak_adi": "Ömer Çatkıç",
            "esik": 400
          },
          "ascii_yazim": "Omer Catkic",
          "ek_yazimlar": [
            "Çatkıç"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Cüneyt Tanman",
          "kanit": {
            "kaynak": "appear",
            "kaynak_adi": "Cüneyt Tanman",
            "esik": 400
          },
          "ascii_yazim": "Cuneyt Tanman",
          "ek_yazimlar": [
            "Tanman"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Serkan Balcı",
          "kanit": {
            "kaynak": "appear",
            "kaynak_adi": "Serkan Balcı",
            "esik": 400
          },
          "ascii_yazim": "Serkan Balci",
          "ek_yazimlar": [
            "Balcı"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "İsmail Arca",
          "kanit": {
            "kaynak": "appear",
            "kaynak_adi": "İsmail Arca",
            "esik": 400
          },
          "ascii_yazim": "Ismail Arca",
          "ek_yazimlar": [
            "Arca"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Edin Višća",
          "kanit": {
            "kaynak": "appear",
            "kaynak_adi": "Edin Višća",
            "esik": 400
          },
          "ascii_yazim": "Edin Visca",
          "ek_yazimlar": [
            "Visca",
            "Višća"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Bu soruyla kolay ilişkilendirilebilen, çok tanınan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Gökhan Keskin",
          "kanit": {
            "kaynak": "appear",
            "kaynak_adi": "Gökhan Keskin",
            "esik": 400
          },
          "ascii_yazim": "Gokhan Keskin",
          "ek_yazimlar": [
            "Keskin"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Selçuk İnan",
          "kanit": {
            "kaynak": "appear",
            "kaynak_adi": "Selçuk İnan",
            "esik": 400
          },
          "ascii_yazim": "Selcuk Inan",
          "ek_yazimlar": [
            "İnan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Gökhan Gönül",
          "kanit": {
            "kaynak": "appear",
            "kaynak_adi": "Gökhan Gönül",
            "esik": 400
          },
          "ascii_yazim": "Gokhan Gonul",
          "ek_yazimlar": [
            "Gönül"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Caner Erkin",
          "kanit": {
            "kaynak": "appear",
            "kaynak_adi": "Caner Erkin",
            "esik": 400
          },
          "ascii_yazim": "Caner Erkin",
          "ek_yazimlar": [
            "Erkin"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ayhan Akman",
          "kanit": {
            "kaynak": "appear",
            "kaynak_adi": "Ayhan Akman",
            "esik": 400
          },
          "ascii_yazim": "Ayhan Akman",
          "ek_yazimlar": [
            "Akman"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Ulvi Güveneroğlu",
          "kanit": {
            "kaynak": "appear",
            "kaynak_adi": "Ulvi Güveneroğlu",
            "esik": 400
          },
          "ascii_yazim": "Ulvi Guveneroglu",
          "ek_yazimlar": [
            "Güveneroğlu"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Ogün Temizkanoğlu",
          "kanit": {
            "kaynak": "appear",
            "kaynak_adi": "Ogün Temizkanoğlu",
            "esik": 400
          },
          "ascii_yazim": "Ogun Temizkanoglu",
          "ek_yazimlar": [
            "Temizkanoğlu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Turgay Semercioğlu",
          "kanit": {
            "kaynak": "appear",
            "kaynak_adi": "Turgay Semercioğlu",
            "esik": 400
          },
          "ascii_yazim": "Turgay Semercioglu",
          "ek_yazimlar": [
            "Semercioğlu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        },
        {
          "ad": "Muammer Birdal",
          "kanit": {
            "kaynak": "appear",
            "kaynak_adi": "Muammer Birdal",
            "esik": 400
          },
          "ascii_yazim": "Muammer Birdal",
          "ek_yazimlar": [
            "Birdal"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu bağlantısı daha az bilinen veya dönemi daha eski olan cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sol"
        },
        {
          "ad": "Mustafa Denizli",
          "kanit": {
            "kaynak": "appear",
            "kaynak_adi": "Mustafa Denizli",
            "esik": 400
          },
          "ascii_yazim": "Mustafa Denizli",
          "ek_yazimlar": [
            "Denizli"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlayabileceği cevap.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "appear"
      ],
      "benzer_havuz_grubu": "lig-400-mac",
      "editor_notu": "",
      "durum": "Yeni editoryal paket; canlı takvimden bağımsız taslak.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    }
  ]
}$pool$::jsonb;
 package_digest text := 'b36c391e1553e0b601c0faec71c6d04dae8c8cd56847f5809c639a3e1156ae65';
 item jsonb; answer jsonb; version_id uuid; answer_id uuid; source_id uuid; present integer; issues text[];
begin
 perform pg_advisory_xact_lock(903,3);
 if exists(select 1 from doksana_content.research_imports where digest=package_digest) then return; end if;
 -- Boş kuruluma veya daha küçük test havuzlarına içerik ekleme.
 select count(*) into present from doksana_content.questions where key ~ '^D50-[0-9]{2}$';
 if present=0 then return; end if;
 if present<>50 then raise exception 'K54 için önceki 50 soruluk havuzun tamamı gerekli.'; end if;
 if exists(select 1 from doksana_content.questions where key in(select value->>'id' from jsonb_array_elements(document->'sorular'))) then
  raise exception 'K54 soru kimliği başka bir pakette kullanılmış; aktarım iptal edildi.';
 end if;
 perform doksana_content.import_research(document,package_digest);
 update doksana_content.research_imports set file_name='research/soru_havuzu_50_yeni.json' where digest=package_digest;
 for item in select value from jsonb_array_elements(document->'sorular') loop
  select id into strict version_id from doksana_content.question_versions where question_key=item->>'id' and import_digest=package_digest;
  for answer in select value from jsonb_array_elements(item->'cevaplar') loop
   select id into strict answer_id from doksana_content.answers where question_version_id=version_id and display_name=answer->>'ad';
   update doksana_content.answers a set goal_side=case answer->>'yon' when 'sol' then 'left' else 'right' end,
    rarity_confidence=case answer->>'nadirlik_guveni' when 'düşük' then 'low' when 'orta' then 'medium' else 'high' end where a.id=answer_id;
   select id into strict source_id from doksana_content.evidence where question_version_id=version_id and source_key=answer#>>'{kanit,kaynak}';
   insert into doksana_content.answer_evidence(question_version_id,answer_id,evidence_id) values(version_id,answer_id,source_id);
  end loop;
  perform doksana_admin.prepare_question(version_id);
  issues:=doksana_content.publication_issues(version_id);
  if cardinality(issues)>0 then raise exception 'K54 soru koşulları sağlanamadı: % / %',item->>'id',issues; end if;
 end loop;
end;
$varied$;
commit;
