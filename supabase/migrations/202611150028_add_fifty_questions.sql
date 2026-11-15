begin;
-- K57: Eski sürüm ve takvime dokunmadan 50 yeni taslak.
do $automatic_pool$
declare document jsonb := $pool$
{
  "surum": 1,
  "tarih": "2026-11-15",
  "dil": "tr",
  "durum": "K57: 50 yeni taslak soru; otomatik seçime uygun teknik alanlarla aktarılır.",
  "nadirlik_durumu": "Düşük güvenli editoryal tahmin; ölçülmüş veri yok.",
  "kesim": "2025-26 sonu; 2026 Dünya Kupası hariç.",
  "puanlama_yontemi": "20/40/60/80/100; her soruda en az bir 100 puan. Tek cevaplı soruda tek cevap 100 puan.",
  "kaynaklar": {
    "S01": {
      "ad": "Nihat Kahveci",
      "url": "https://en.wikipedia.org/wiki/Nihat_Kahveci",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "Yalnız İspanya en üst ligindeki A takım lig maçları. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: 830d0ff75894950e1d777201a03ce6f252606f1c82640eb71e96566c916c4890"
    },
    "S02": {
      "ad": "Tugay Kerimoğlu",
      "url": "https://en.wikipedia.org/wiki/Tugay_Kerimo%C4%9Flu",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "İngiltere ve İskoçya A takım lig maçları. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: a5c68fe773ae75fae5e03d77740e0d24f257df9bc76f222dfe8315c549032d3b"
    },
    "S03": {
      "ad": "Tuncay Şanlı",
      "url": "https://en.wikipedia.org/wiki/Tuncay_%C5%9Eanl%C4%B1",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "Kiralık dönemler dahil, A takım lig maçları. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: 5977bc8cb8378ce3f1f0641da0b632cf4e3ed9517ae5c8010e349f0fb102c67b"
    },
    "S04": {
      "ad": "Hakan Şükür",
      "url": "https://en.wikipedia.org/wiki/Hakan_%C5%9E%C3%BCk%C3%BCr",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "İtalya en üst ligindeki A takım maçları. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: b80d4bbb081b15484aeaa30fa3a62564e13b37198d921bcfc59590a22610e31e"
    },
    "S05": {
      "ad": "Arda Turan",
      "url": "https://en.wikipedia.org/wiki/Arda_Turan",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "Yalnız futbolcu olarak A takım lig maçları. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: d983c491fc6a588cce463a99f50b7b83c93456ba01601c7275686d4fa049c23d"
    },
    "S06": {
      "ad": "Emre Belözoğlu",
      "url": "https://en.wikipedia.org/wiki/Emre_Bel%C3%B6zo%C4%9Flu",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "Futbolcu olarak A takım lig maçları; teknik direktörlük dahil değil. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: a74c9913124440a6390795983f89277855d837b4de440f0c16dc2ca2ba9604e9"
    },
    "S07": {
      "ad": "Yıldıray Baştürk",
      "url": "https://en.wikipedia.org/wiki/Y%C4%B1ld%C4%B1ray_Ba%C5%9Ft%C3%BCrk",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "Yalnız Almanya en üst ligi; Wattenscheid’in alt lig maçları dahil değil. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: 20b6d05d6696410edcfff79b323b60b7f45246d8ec7aa882f2e15a3727480090"
    },
    "S08": {
      "ad": "Nuri Şahin",
      "url": "https://en.wikipedia.org/wiki/Nuri_%C5%9Eahin",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "Rezerv takım hariç; kiralık dönemler dahil. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: bec03066a87074f8792137ffba10e927b67b0492efffc2f89ca3b795624670e1"
    },
    "S09": {
      "ad": "Hamit Altıntop",
      "url": "https://en.wikipedia.org/wiki/Hamit_Alt%C4%B1ntop",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "Yalnız Almanya en üst ligi; Wattenscheid dahil değil. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: 38be716e58d4696590f2a9d86d875ffd602a4957a2b0c58c68111f861dc88efc"
    },
    "S10": {
      "ad": "Hakan Çalhanoğlu",
      "url": "https://en.wikipedia.org/wiki/Hakan_%C3%87alhano%C4%9Flu",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "2025-26 sezonu sonuna kadar A takım lig maçları. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: c430c19c6047142be1d91cd31f4e4af34f5a70cb2e4d94eb86923b849e22eb6d"
    },
    "S11": {
      "ad": "Sergen Yalçın",
      "url": "https://en.wikipedia.org/wiki/Sergen_Yal%C3%A7%C4%B1n",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "Futbolcu olarak en üst lig maçları; tescilli olup oynamadığı Siirt ve alt ligler hariç. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: 47c06beb62b464942fd5e8a462e4cb6f5d11b10c8c779fe4ae3544006fe42309"
    },
    "S12": {
      "ad": "Okan Buruk",
      "url": "https://en.wikipedia.org/wiki/Okan_Buruk",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "A takım lig maçları. İstanbul Büyükşehir Belediyespor, bugünkü Başakşehir ile tek cevap. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: 347bc6b4662b88c06cbee0ab1f902a9c828e1da7122394c768c8b40dccf00bc1"
    },
    "S13": {
      "ad": "Fatih Tekke",
      "url": "https://en.wikipedia.org/wiki/Fatih_Tekke",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "Futbolcu olarak Rusya en üst ligindeki maçlar. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: f9c92739344be9cba207ced3ff8d962b4ea3ef9f96919acea56f0beb7cda5ff0"
    },
    "S14": {
      "ad": "Mevlüt Erdinç",
      "url": "https://en.wikipedia.org/wiki/Mevl%C3%BCt_Erdin%C3%A7",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "Yalnız Fransa en üst ligindeki A takım maçları; Besançon’da lig maçına çıkmadı. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: 4f6e3d618772f449d3498b3649986a0ae289aab894e201047df673af620ba111"
    },
    "S15": {
      "ad": "Burak Yılmaz",
      "url": "https://en.wikipedia.org/wiki/Burak_Y%C4%B1lmaz",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "Futbolcu olarak A takım lig maçları; Çin dahil. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: 737cc54453471e3da078ecfff035c4521042bcad5c2cb4734b39098e55e0f0f4"
    },
    "S16": {
      "ad": "Cenk Tosun",
      "url": "https://en.wikipedia.org/wiki/Cenk_Tosun",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "İngiltere en üst ligi; kiralık dönem dahil. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: 61b6f07594bff83b00fa238554309cf49a9a5ccf3fb2f02966873ef6dbd1818c"
    },
    "S17": {
      "ad": "Alpay Özalan",
      "url": "https://en.wikipedia.org/wiki/Alpay_%C3%96zalan",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "Futbolcu olarak A takım lig maçları; Almanya’da ikinci lig maçları da dahil. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: eaa5054bc688e2383919eac9cce9b09b67380ca9cff51d45c1a7df80d063d921"
    },
    "S18": {
      "ad": "Rüştü Reçber",
      "url": "https://en.wikipedia.org/wiki/R%C3%BC%C5%9Ft%C3%BC_Re%C3%A7ber",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "Türkiye en üst ligindeki maçlar; Burdurgücü ve Barcelona dahil değil. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: 7e1c7e82be0cc75b893ab607ba04b91d8aeb0b37e5cdfe9b100383d60b93fa9b"
    },
    "S19": {
      "ad": "Hasan Şaş",
      "url": "https://en.wikipedia.org/wiki/Hasan_%C5%9Ea%C5%9F",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "A takım lig maçları; teknik ekip görevleri dahil değil. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: f4699e7c9f4a456fe30ed3e0ce45e4f415608381b7a5e995c29381f1b226b790"
    },
    "S20": {
      "ad": "Semih Şentürk",
      "url": "https://en.wikipedia.org/wiki/Semih_%C5%9Eent%C3%BCrk",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "Profesyonel lig maçları ve kiralık dönemler dahil. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: c3ec5e33afc35cba671fc32bd3e5ec6d5973b090210daca533d3c264bf1cb0fb"
    },
    "S21": {
      "ad": "List of Turkish football champions",
      "url": "https://en.wikipedia.org/wiki/List_of_Turkish_football_champions",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "1959 başlangıcından 2025-26 sonuna kadar. 1959 öncesi ulusal turnuvalar dahil değil. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: 554411a75bd6b231a10a3415f54e02a2c5322d6461935b182755fb7245db8037"
    },
    "S22": {
      "ad": "Football records and statistics in Turkey",
      "url": "https://en.wikipedia.org/wiki/Football_records_and_statistics_in_Turkey",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "1985-86 Galatasaray ve 1991-92 Beşiktaş; normal sezonun tamamı. Şampiyon olma şartı yok. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: 6e2538f5ddb512bf986918d40d5bbf08343d267e38af6938531a94556b7d48fe"
    },
    "S23": {
      "ad": "Double (association football)",
      "url": "https://en.wikipedia.org/wiki/Double_%28association_football%29",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "2025-26 sezonu sonuna kadar aynı sezondaki iki kupa. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: cff5f64353bf4f4dcb33e37197bc1c0d8e6bcb90685a93d076523a36caaafd43"
    },
    "S24": {
      "ad": "Balkans Cup",
      "url": "https://en.wikipedia.org/wiki/Balkans_Cup",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "1961-1994 kulüpler turnuvası. Eskişehirspor finalisttir, kazanan değildir. Millî takımlar Balkan Kupası hariç. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: 39ad7043e3a8cbc045f35e9fb7461a20d3a21df57d6ddd6f113c619cb7668e52"
    },
    "S25": {
      "ad": "2002 FIFA World Cup",
      "url": "https://en.wikipedia.org/wiki/2002_FIFA_World_Cup",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "Yalnız 2002 finalleri; uzatmada kazanılan Senegal maçı dahil. Kosta Rika beraberliği hariç. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: 73fbba7556ae1a57d729cd04d15e9566fb123736b0b36abc1dcf2a67e6dbf1a6"
    },
    "S26": {
      "ad": "Turkey at the FIFA World Cup",
      "url": "https://en.wikipedia.org/wiki/Turkey_at_the_FIFA_World_Cup",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "1954 ve 2002 finalleri. Elemeler ve 2026 turnuvası dahil değil. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: f59ad60d98c843024b1d1a1d7e207e98c58b4159474cdea12e2cff126a3d47ba"
    },
    "S27": {
      "ad": "UEFA Euro 2008 knockout stage",
      "url": "https://en.wikipedia.org/wiki/UEFA_Euro_2008_knockout_stage",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "20 Haziran 2008 çeyrek finalinin seri penaltıları; maç içi gol ayrı. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: 37bb2ed668f83b9fc2cb5f4f3a0e59b4eceaeea3cf5bdc892131fc9bec9ab627"
    },
    "S28": {
      "ad": "UEFA Euro 2024",
      "url": "https://en.wikipedia.org/wiki/UEFA_Euro_2024",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "Yalnız 2024 finalleri. Kendi kalesine goller cevap koşulunu sağlamaz. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: b66ef8cd86cae9d043d97e93222ab95851741dc2bc4ef6e5c7305057ae73e0e2"
    },
    "S29": {
      "ad": "2003 FIFA Confederations Cup",
      "url": "https://en.wikipedia.org/wiki/2003_FIFA_Confederations_Cup",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "Okan Yılmaz 3, Tuncay Şanlı 3 ve Gökdeniz Karadeniz 2 gol. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: c06c2e9f4195bac486be3544ef7e70b7705900650220b65240bdf3b21d313428"
    },
    "S30": {
      "ad": "2000 UEFA Cup final",
      "url": "https://en.wikipedia.org/wiki/2000_UEFA_Cup_final",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "17 Mayıs 2000 Arsenal finali; normal süre ve uzatma 0-0. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: f97fb0156d821fd2bd092fb0df8d26ee6c560401da7145571b7f44784f9f3f5a"
    },
    "S31": {
      "ad": "2000 UEFA Super Cup",
      "url": "https://en.wikipedia.org/wiki/2000_UEFA_Super_Cup",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "25 Ağustos 2000 Real Madrid maçı; yalnız ilk 11, sonradan girenler hariç. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: 926c77d4f13b389dbe7c098a0d3390a336a09c372154e735d3dc5c847098e9e5"
    },
    "S32": {
      "ad": "1993–94 Galatasaray S.K. season",
      "url": "https://en.wikipedia.org/wiki/1993%E2%80%9394_Galatasaray_S.K._season",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "20 Ekim 1993 Old Trafford. Hakan Şükür’ün kendi kalesine golü hariç. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: de4063c4598d0152cb43646c0278c3145f9e3da6e52dd1e1fe96217985a712f8"
    },
    "S33": {
      "ad": "2007–08 Fenerbahçe S.K. season",
      "url": "https://en.wikipedia.org/wiki/2007%E2%80%9308_Fenerbah%C3%A7e_S.K._season",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "2 Nisan 2008 Şampiyonlar Ligi çeyrek final ilk maçı; Deivid’in kendi kalesine golü ayrı. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: 328260e5f9c9b75d9d57e4330ad3ea8ae71f35202adbd07d86507d57126d5445"
    },
    "S34": {
      "ad": "2016–17 Beşiktaş J.K. season",
      "url": "https://en.wikipedia.org/wiki/2016%E2%80%9317_Be%C5%9Fikta%C5%9F_J.K._season",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "19 Ekim 2016 Şampiyonlar Ligi. Adriano 12, Aboubakar 38 ve 86. dakika. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: f94f0572948e12d87416eeff02773b276888d9ca27b983e120c2f4b037bbbd35"
    },
    "S35": {
      "ad": "Ondřej Čelůstka",
      "url": "https://en.wikipedia.org/wiki/Ond%C5%99ej_%C4%8Cel%C5%AFstka",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "14 Eylül 2011 Şampiyonlar Ligi, Inter 0-1 Trabzonspor. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: 9e0795ab23de8a1fe16f6512e588f319a76294013914cc8fc543784e794508b9"
    },
    "S36": {
      "ad": "Turkey at the FIFA World Cup",
      "url": "https://en.wikipedia.org/wiki/Turkey_at_the_FIFA_World_Cup",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "29 Haziran 2002, Güney Kore 2-3 Türkiye. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: f59ad60d98c843024b1d1a1d7e207e98c58b4159474cdea12e2cff126a3d47ba"
    },
    "S37": {
      "ad": "2002 FIFA World Cup",
      "url": "https://en.wikipedia.org/wiki/2002_FIFA_World_Cup",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "Turnuvanın 16 kişilik All-Star seçimi; tahmin veya basının ayrı ilk 11 listeleri değil. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: 73fbba7556ae1a57d729cd04d15e9566fb123736b0b36abc1dcf2a67e6dbf1a6"
    },
    "S38": {
      "ad": "Hamit Altıntop",
      "url": "https://en.wikipedia.org/wiki/Hamit_Alt%C4%B1ntop",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "3 Eylül 2010, EURO 2012 elemesi. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: 38be716e58d4696590f2a9d86d875ffd602a4957a2b0c58c68111f861dc88efc"
    },
    "S39": {
      "ad": "List of Turkish football champions",
      "url": "https://en.wikipedia.org/wiki/List_of_Turkish_football_champions",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "2025-26 sonuna kadar. Tanju: Samsunspor, Galatasaray, Fenerbahçe. Burak: Trabzonspor, Galatasaray. Aynı sezon iki kulüpte oynamak yeterli değil. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: 554411a75bd6b231a10a3415f54e02a2c5322d6461935b182755fb7245db8037"
    },
    "S40": {
      "ad": "Tuncay Şanlı",
      "url": "https://en.wikipedia.org/wiki/Tuncay_%C5%9Eanl%C4%B1",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "8 Aralık 2004 Şampiyonlar Ligi, Fenerbahçe 3-0 Manchester United. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: 5977bc8cb8378ce3f1f0641da0b632cf4e3ed9517ae5c8010e349f0fb102c67b"
    },
    "S41": {
      "ad": "2000 UEFA Cup final",
      "url": "https://en.wikipedia.org/wiki/2000_UEFA_Cup_final",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "83. dakikada Hakan Ünsal, 95. dakikada Ahmet Yıldırım ve Hasan Şaş. Kullanılmayan yedekler hariç. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: f97fb0156d821fd2bd092fb0df8d26ee6c560401da7145571b7f44784f9f3f5a"
    },
    "S42": {
      "ad": "2002 FIFA World Cup Group C",
      "url": "https://en.wikipedia.org/wiki/2002_FIFA_World_Cup_Group_C",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "3 Haziran 2002 grup maçı. İkinci sarıdan ihraç dahil. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: 9a82a1bb5b2c56898a571a01b2c04508c790e35821cc6f4453103871241d62af"
    },
    "S43": {
      "ad": "UEFA Euro 2024",
      "url": "https://en.wikipedia.org/wiki/UEFA_Euro_2024",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "Samet: Portekiz, Mert: Hollanda maçı. Rakip kaleye goller ayrı tutulur. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: b66ef8cd86cae9d043d97e93222ab95851741dc2bc4ef6e5c7305057ae73e0e2"
    },
    "S44": {
      "ad": "2000 UEFA Cup final",
      "url": "https://en.wikipedia.org/wiki/2000_UEFA_Cup_final",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "17 Mayıs 2000 Arsenal finalinde sahaya çıkan kaleci. Yedek kaleci hariç. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: f97fb0156d821fd2bd092fb0df8d26ee6c560401da7145571b7f44784f9f3f5a"
    },
    "S45": {
      "ad": "2000 UEFA Cup final",
      "url": "https://en.wikipedia.org/wiki/2000_UEFA_Cup_final",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "17 Mayıs 2000 Arsenal finali, uzatmada 94. dakika. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: f97fb0156d821fd2bd092fb0df8d26ee6c560401da7145571b7f44784f9f3f5a"
    },
    "S46": {
      "ad": "UEFA Euro 2024",
      "url": "https://en.wikipedia.org/wiki/UEFA_Euro_2024",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "Yalnız 2024 finalleri; Portekiz 3-0, Hollanda 2-1. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: b66ef8cd86cae9d043d97e93222ab95851741dc2bc4ef6e5c7305057ae73e0e2"
    },
    "S47": {
      "ad": "2002 FIFA World Cup",
      "url": "https://en.wikipedia.org/wiki/2002_FIFA_World_Cup",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "Türkiye, Brezilya ile grup maçında ve yarı finalde karşılaştı. Diğer rakiplerle birer kez oynadı. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: 73fbba7556ae1a57d729cd04d15e9566fb123736b0b36abc1dcf2a67e6dbf1a6"
    },
    "S48": {
      "ad": "UEFA Euro 2008 knockout stage",
      "url": "https://en.wikipedia.org/wiki/UEFA_Euro_2008_knockout_stage",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "25 Haziran 2008 Almanya 3-2 Türkiye; yalnız Türk takımının golleri. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: 37bb2ed668f83b9fc2cb5f4f3a0e59b4eceaeea3cf5bdc892131fc9bec9ab627"
    },
    "S49": {
      "ad": "2000 UEFA Cup final",
      "url": "https://en.wikipedia.org/wiki/2000_UEFA_Cup_final",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "17 Mayıs 2000 Galatasaray-Arsenal finali. Ray Parlour penaltısını gole çevirdi. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: f97fb0156d821fd2bd092fb0df8d26ee6c560401da7145571b7f44784f9f3f5a"
    },
    "S50": {
      "ad": "2000 UEFA Super Cup",
      "url": "https://en.wikipedia.org/wiki/2000_UEFA_Super_Cup",
      "tur": "İkincil: kaynak bağlantılı futbol kayıt özeti",
      "kontrol_tarihi": "2026-11-15",
      "inceleme_notu": "25 Ağustos 2000, Real Madrid 1-2 Galatasaray; Raúl penaltıdan attı. Yanıt kümesi makale tablo/metninden kontrol edildi. Genel kapsam 2025-26 sonu; 2026 Dünya Kupası hariç. HTML SHA-256: 926c77d4f13b389dbe7c098a0d3390a336a09c372154e735d3dc5c847098e9e5"
    }
  },
  "sorular": [
    {
      "id": "D57-01",
      "konu": "Oyuncu kariyeri",
      "soru": "Nihat Kahveci’nin La Liga’da oynadığı bir kulüp yaz.",
      "sinirlar": "Yalnız İspanya en üst ligindeki A takım lig maçları. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 2,
      "cevaplar": [
        {
          "ad": "Real Sociedad",
          "ascii_yazim": "Real Sociedad",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S01",
            "kayit": "Yalnız İspanya en üst ligindeki A takım lig maçları.",
            "cevap": "Real Sociedad"
          },
          "yon": "sağ"
        },
        {
          "ad": "Villarreal",
          "ascii_yazim": "Villarreal",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S01",
            "kayit": "Yalnız İspanya en üst ligindeki A takım lig maçları.",
            "cevap": "Villarreal"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "S01"
      ],
      "benzer_havuz_grubu": "kariyer-yurtdisi",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-02",
      "konu": "Oyuncu kariyeri",
      "soru": "Tugay Kerimoğlu’nun Britanya’da forma giydiği bir kulüp yaz.",
      "sinirlar": "İngiltere ve İskoçya A takım lig maçları. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 2,
      "cevaplar": [
        {
          "ad": "Blackburn Rovers",
          "ascii_yazim": "Blackburn Rovers",
          "ek_yazimlar": [
            "Blackburn"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S02",
            "kayit": "İngiltere ve İskoçya A takım lig maçları.",
            "cevap": "Blackburn Rovers"
          },
          "yon": "sol"
        },
        {
          "ad": "Rangers",
          "ascii_yazim": "Rangers",
          "ek_yazimlar": [
            "Glasgow Rangers"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S02",
            "kayit": "İngiltere ve İskoçya A takım lig maçları.",
            "cevap": "Rangers"
          },
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "S02"
      ],
      "benzer_havuz_grubu": "kariyer-yurtdisi",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-03",
      "konu": "Oyuncu kariyeri",
      "soru": "Tuncay Şanlı’nın İngiltere’de lig maçına çıktığı bir takım yaz.",
      "sinirlar": "Kiralık dönemler dahil, A takım lig maçları. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 3,
      "cevaplar": [
        {
          "ad": "Middlesbrough",
          "ascii_yazim": "Middlesbrough",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S03",
            "kayit": "Kiralık dönemler dahil, A takım lig maçları.",
            "cevap": "Middlesbrough"
          },
          "yon": "sağ"
        },
        {
          "ad": "Stoke City",
          "ascii_yazim": "Stoke City",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S03",
            "kayit": "Kiralık dönemler dahil, A takım lig maçları.",
            "cevap": "Stoke City"
          },
          "yon": "sol"
        },
        {
          "ad": "Bolton Wanderers",
          "ascii_yazim": "Bolton Wanderers",
          "ek_yazimlar": [
            "Bolton"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S03",
            "kayit": "Kiralık dönemler dahil, A takım lig maçları.",
            "cevap": "Bolton Wanderers"
          },
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "S03"
      ],
      "benzer_havuz_grubu": "kariyer-yurtdisi",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-04",
      "konu": "Oyuncu kariyeri",
      "soru": "Hakan Şükür’ün Serie A’da oynadığı bir kulüp yaz.",
      "sinirlar": "İtalya en üst ligindeki A takım maçları. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 3,
      "cevaplar": [
        {
          "ad": "Inter",
          "ascii_yazim": "Inter",
          "ek_yazimlar": [
            "Internazionale",
            "Inter Milan",
            "İnter"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S04",
            "kayit": "İtalya en üst ligindeki A takım maçları.",
            "cevap": "Inter"
          },
          "yon": "sağ"
        },
        {
          "ad": "Torino",
          "ascii_yazim": "Torino",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S04",
            "kayit": "İtalya en üst ligindeki A takım maçları.",
            "cevap": "Torino"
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
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S04",
            "kayit": "İtalya en üst ligindeki A takım maçları.",
            "cevap": "Parma"
          },
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "S04"
      ],
      "benzer_havuz_grubu": "kariyer-yurtdisi",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-05",
      "konu": "Oyuncu kariyeri",
      "soru": "Arda Turan’ın İspanya’da oynadığı bir kulüp yaz.",
      "sinirlar": "Yalnız futbolcu olarak A takım lig maçları. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 2,
      "cevaplar": [
        {
          "ad": "Barcelona",
          "ascii_yazim": "Barcelona",
          "ek_yazimlar": [
            "Barcelona FC",
            "FC Barcelona"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S05",
            "kayit": "Yalnız futbolcu olarak A takım lig maçları.",
            "cevap": "Barcelona"
          },
          "yon": "sağ"
        },
        {
          "ad": "Atlético Madrid",
          "ascii_yazim": "Atletico Madrid",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S05",
            "kayit": "Yalnız futbolcu olarak A takım lig maçları.",
            "cevap": "Atlético Madrid"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "S05"
      ],
      "benzer_havuz_grubu": "kariyer-yurtdisi",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-06",
      "konu": "Oyuncu kariyeri",
      "soru": "Emre Belözoğlu’nun Türkiye dışında lig maçına çıktığı bir kulüp yaz.",
      "sinirlar": "Futbolcu olarak A takım lig maçları; teknik direktörlük dahil değil. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 3,
      "cevaplar": [
        {
          "ad": "Inter",
          "ascii_yazim": "Inter",
          "ek_yazimlar": [
            "Internazionale",
            "Inter Milan",
            "İnter"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S06",
            "kayit": "Futbolcu olarak A takım lig maçları; teknik direktörlük dahil değil.",
            "cevap": "Inter"
          },
          "yon": "sağ"
        },
        {
          "ad": "Newcastle United",
          "ascii_yazim": "Newcastle United",
          "ek_yazimlar": [
            "Newcastle"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S06",
            "kayit": "Futbolcu olarak A takım lig maçları; teknik direktörlük dahil değil.",
            "cevap": "Newcastle United"
          },
          "yon": "sol"
        },
        {
          "ad": "Atlético Madrid",
          "ascii_yazim": "Atletico Madrid",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S06",
            "kayit": "Futbolcu olarak A takım lig maçları; teknik direktörlük dahil değil.",
            "cevap": "Atlético Madrid"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "S06"
      ],
      "benzer_havuz_grubu": "kariyer-yurtdisi",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-07",
      "konu": "Oyuncu kariyeri",
      "soru": "Yıldıray Baştürk’ün Bundesliga’da oynadığı bir kulüp yaz.",
      "sinirlar": "Yalnız Almanya en üst ligi; Wattenscheid’in alt lig maçları dahil değil. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 4,
      "cevaplar": [
        {
          "ad": "Bayer Leverkusen",
          "ascii_yazim": "Bayer Leverkusen",
          "ek_yazimlar": [
            "B. Leverkusen"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S07",
            "kayit": "Yalnız Almanya en üst ligi; Wattenscheid’in alt lig maçları dahil değil.",
            "cevap": "Bayer Leverkusen"
          },
          "yon": "sol"
        },
        {
          "ad": "Hertha Berlin",
          "ascii_yazim": "Hertha Berlin",
          "ek_yazimlar": [
            "Hertha BSC",
            "Hertha"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S07",
            "kayit": "Yalnız Almanya en üst ligi; Wattenscheid’in alt lig maçları dahil değil.",
            "cevap": "Hertha Berlin"
          },
          "yon": "sol"
        },
        {
          "ad": "Stuttgart",
          "ascii_yazim": "Stuttgart",
          "ek_yazimlar": [
            "VfB Stuttgart"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 4/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S07",
            "kayit": "Yalnız Almanya en üst ligi; Wattenscheid’in alt lig maçları dahil değil.",
            "cevap": "Stuttgart"
          },
          "yon": "sol"
        },
        {
          "ad": "Bochum",
          "ascii_yazim": "Bochum",
          "ek_yazimlar": [
            "VfL Bochum"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S07",
            "kayit": "Yalnız Almanya en üst ligi; Wattenscheid’in alt lig maçları dahil değil.",
            "cevap": "Bochum"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "S07"
      ],
      "benzer_havuz_grubu": "kariyer-yurtdisi",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-08",
      "konu": "Oyuncu kariyeri",
      "soru": "Nuri Şahin’in Türkiye dışında A takım lig maçına çıktığı bir kulüp yaz.",
      "sinirlar": "Rezerv takım hariç; kiralık dönemler dahil. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 5,
      "cevaplar": [
        {
          "ad": "Borussia Dortmund",
          "ascii_yazim": "Borussia Dortmund",
          "ek_yazimlar": [
            "B. Dortmund"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 2/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S08",
            "kayit": "Rezerv takım hariç; kiralık dönemler dahil.",
            "cevap": "Borussia Dortmund"
          },
          "yon": "sol"
        },
        {
          "ad": "Real Madrid",
          "ascii_yazim": "Real Madrid",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 2/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S08",
            "kayit": "Rezerv takım hariç; kiralık dönemler dahil.",
            "cevap": "Real Madrid"
          },
          "yon": "sol"
        },
        {
          "ad": "Liverpool",
          "ascii_yazim": "Liverpool",
          "ek_yazimlar": [
            "Liverpool FC"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S08",
            "kayit": "Rezerv takım hariç; kiralık dönemler dahil.",
            "cevap": "Liverpool"
          },
          "yon": "sağ"
        },
        {
          "ad": "Werder Bremen",
          "ascii_yazim": "Werder Bremen",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 4/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S08",
            "kayit": "Rezerv takım hariç; kiralık dönemler dahil.",
            "cevap": "Werder Bremen"
          },
          "yon": "sol"
        },
        {
          "ad": "Feyenoord",
          "ascii_yazim": "Feyenoord",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S08",
            "kayit": "Rezerv takım hariç; kiralık dönemler dahil.",
            "cevap": "Feyenoord"
          },
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "S08"
      ],
      "benzer_havuz_grubu": "kariyer-yurtdisi",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-09",
      "konu": "Oyuncu kariyeri",
      "soru": "Hamit Altıntop’un Bundesliga’da oynadığı bir kulüp yaz.",
      "sinirlar": "Yalnız Almanya en üst ligi; Wattenscheid dahil değil. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 3,
      "cevaplar": [
        {
          "ad": "Bayern Münih",
          "ascii_yazim": "Bayern Munih",
          "ek_yazimlar": [
            "Bayern München",
            "Bayern Munich",
            "Bayern"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S09",
            "kayit": "Yalnız Almanya en üst ligi; Wattenscheid dahil değil.",
            "cevap": "Bayern Münih"
          },
          "yon": "sol"
        },
        {
          "ad": "Schalke 04",
          "ascii_yazim": "Schalke 04",
          "ek_yazimlar": [
            "Schalke"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S09",
            "kayit": "Yalnız Almanya en üst ligi; Wattenscheid dahil değil.",
            "cevap": "Schalke 04"
          },
          "yon": "sağ"
        },
        {
          "ad": "Darmstadt 98",
          "ascii_yazim": "Darmstadt 98",
          "ek_yazimlar": [
            "Darmstadt"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S09",
            "kayit": "Yalnız Almanya en üst ligi; Wattenscheid dahil değil.",
            "cevap": "Darmstadt 98"
          },
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "S09"
      ],
      "benzer_havuz_grubu": "kariyer-yurtdisi",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-10",
      "konu": "Oyuncu kariyeri",
      "soru": "Hakan Çalhanoğlu’nun Serie A’da oynadığı bir kulüp yaz.",
      "sinirlar": "2025-26 sezonu sonuna kadar A takım lig maçları. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 2,
      "cevaplar": [
        {
          "ad": "Inter",
          "ascii_yazim": "Inter",
          "ek_yazimlar": [
            "Internazionale",
            "Inter Milan",
            "İnter"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S10",
            "kayit": "2025-26 sezonu sonuna kadar A takım lig maçları.",
            "cevap": "Inter"
          },
          "yon": "sol"
        },
        {
          "ad": "Milan",
          "ascii_yazim": "Milan",
          "ek_yazimlar": [
            "AC Milan"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S10",
            "kayit": "2025-26 sezonu sonuna kadar A takım lig maçları.",
            "cevap": "Milan"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "S10"
      ],
      "benzer_havuz_grubu": "kariyer-yurtdisi",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-11",
      "konu": "Oyuncu kariyeri",
      "soru": "Sergen Yalçın’ın Süper Lig’de formasını giydiği bir takım yaz.",
      "sinirlar": "Futbolcu olarak en üst lig maçları; tescilli olup oynamadığı Siirt ve alt ligler hariç. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 5,
      "cevaplar": [
        {
          "ad": "Beşiktaş",
          "ascii_yazim": "Besiktas",
          "ek_yazimlar": [
            "BJK"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 2/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S11",
            "kayit": "Futbolcu olarak en üst lig maçları; tescilli olup oynamadığı Siirt ve alt ligler hariç.",
            "cevap": "Beşiktaş"
          },
          "yon": "sol"
        },
        {
          "ad": "Galatasaray",
          "ascii_yazim": "Galatasaray",
          "ek_yazimlar": [
            "GS"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 2/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S11",
            "kayit": "Futbolcu olarak en üst lig maçları; tescilli olup oynamadığı Siirt ve alt ligler hariç.",
            "cevap": "Galatasaray"
          },
          "yon": "sağ"
        },
        {
          "ad": "Fenerbahçe",
          "ascii_yazim": "Fenerbahce",
          "ek_yazimlar": [
            "FB"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S11",
            "kayit": "Futbolcu olarak en üst lig maçları; tescilli olup oynamadığı Siirt ve alt ligler hariç.",
            "cevap": "Fenerbahçe"
          },
          "yon": "sol"
        },
        {
          "ad": "Trabzonspor",
          "ascii_yazim": "Trabzonspor",
          "ek_yazimlar": [
            "TS"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 4/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S11",
            "kayit": "Futbolcu olarak en üst lig maçları; tescilli olup oynamadığı Siirt ve alt ligler hariç.",
            "cevap": "Trabzonspor"
          },
          "yon": "sol"
        },
        {
          "ad": "İstanbulspor",
          "ascii_yazim": "Istanbulspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S11",
            "kayit": "Futbolcu olarak en üst lig maçları; tescilli olup oynamadığı Siirt ve alt ligler hariç.",
            "cevap": "İstanbulspor"
          },
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "S11"
      ],
      "benzer_havuz_grubu": "kariyer-turkiye",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-12",
      "konu": "Oyuncu kariyeri",
      "soru": "Okan Buruk’un futbolcu olarak oynadığı bir kulüp yaz.",
      "sinirlar": "A takım lig maçları. İstanbul Büyükşehir Belediyespor, bugünkü Başakşehir ile tek cevap. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 4,
      "cevaplar": [
        {
          "ad": "Galatasaray",
          "ascii_yazim": "Galatasaray",
          "ek_yazimlar": [
            "GS"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S12",
            "kayit": "A takım lig maçları. İstanbul Büyükşehir Belediyespor, bugünkü Başakşehir ile tek cevap.",
            "cevap": "Galatasaray"
          },
          "yon": "sol"
        },
        {
          "ad": "Beşiktaş",
          "ascii_yazim": "Besiktas",
          "ek_yazimlar": [
            "BJK"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S12",
            "kayit": "A takım lig maçları. İstanbul Büyükşehir Belediyespor, bugünkü Başakşehir ile tek cevap.",
            "cevap": "Beşiktaş"
          },
          "yon": "sol"
        },
        {
          "ad": "Inter",
          "ascii_yazim": "Inter",
          "ek_yazimlar": [
            "Internazionale",
            "Inter Milan",
            "İnter"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 4/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S12",
            "kayit": "A takım lig maçları. İstanbul Büyükşehir Belediyespor, bugünkü Başakşehir ile tek cevap.",
            "cevap": "Inter"
          },
          "yon": "sağ"
        },
        {
          "ad": "Başakşehir",
          "ascii_yazim": "Basaksehir",
          "ek_yazimlar": [
            "İstanbul Başakşehir",
            "İstanbul Büyükşehir Belediyespor",
            "İBB"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S12",
            "kayit": "A takım lig maçları. İstanbul Büyükşehir Belediyespor, bugünkü Başakşehir ile tek cevap.",
            "cevap": "Başakşehir"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "S12"
      ],
      "benzer_havuz_grubu": "kariyer-turkiye",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-13",
      "konu": "Oyuncu kariyeri",
      "soru": "Fatih Tekke’nin Rusya’da oynadığı bir kulüp yaz.",
      "sinirlar": "Futbolcu olarak Rusya en üst ligindeki maçlar. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 2,
      "cevaplar": [
        {
          "ad": "Zenit",
          "ascii_yazim": "Zenit",
          "ek_yazimlar": [
            "Zenit Saint Petersburg",
            "Zenit St Petersburg"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S13",
            "kayit": "Futbolcu olarak Rusya en üst ligindeki maçlar.",
            "cevap": "Zenit"
          },
          "yon": "sağ"
        },
        {
          "ad": "Rubin Kazan",
          "ascii_yazim": "Rubin Kazan",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S13",
            "kayit": "Futbolcu olarak Rusya en üst ligindeki maçlar.",
            "cevap": "Rubin Kazan"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "S13"
      ],
      "benzer_havuz_grubu": "kariyer-yurtdisi",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-14",
      "konu": "Oyuncu kariyeri",
      "soru": "Mevlüt Erdinç’in Ligue 1’de oynadığı bir kulüp yaz.",
      "sinirlar": "Yalnız Fransa en üst ligindeki A takım maçları; Besançon’da lig maçına çıkmadı. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 6,
      "cevaplar": [
        {
          "ad": "Paris Saint-Germain",
          "ascii_yazim": "Paris Saint-Germain",
          "ek_yazimlar": [
            "Paris St. Germain",
            "PSG",
            "Paris Saint Germain"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 2/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S14",
            "kayit": "Yalnız Fransa en üst ligindeki A takım maçları; Besançon’da lig maçına çıkmadı.",
            "cevap": "Paris Saint-Germain"
          },
          "yon": "sağ"
        },
        {
          "ad": "Saint-Étienne",
          "ascii_yazim": "Saint-Etienne",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 2/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S14",
            "kayit": "Yalnız Fransa en üst ligindeki A takım maçları; Besançon’da lig maçına çıkmadı.",
            "cevap": "Saint-Étienne"
          },
          "yon": "sol"
        },
        {
          "ad": "Rennes",
          "ascii_yazim": "Rennes",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S14",
            "kayit": "Yalnız Fransa en üst ligindeki A takım maçları; Besançon’da lig maçına çıkmadı.",
            "cevap": "Rennes"
          },
          "yon": "sol"
        },
        {
          "ad": "Sochaux",
          "ascii_yazim": "Sochaux",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 4/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S14",
            "kayit": "Yalnız Fransa en üst ligindeki A takım maçları; Besançon’da lig maçına çıkmadı.",
            "cevap": "Sochaux"
          },
          "yon": "sol"
        },
        {
          "ad": "Metz",
          "ascii_yazim": "Metz",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 4/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S14",
            "kayit": "Yalnız Fransa en üst ligindeki A takım maçları; Besançon’da lig maçına çıkmadı.",
            "cevap": "Metz"
          },
          "yon": "sağ"
        },
        {
          "ad": "Guingamp",
          "ascii_yazim": "Guingamp",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S14",
            "kayit": "Yalnız Fransa en üst ligindeki A takım maçları; Besançon’da lig maçına çıkmadı.",
            "cevap": "Guingamp"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "S14"
      ],
      "benzer_havuz_grubu": "kariyer-yurtdisi",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-15",
      "konu": "Oyuncu kariyeri",
      "soru": "Burak Yılmaz’ın Türkiye dışında lig maçına çıktığı bir kulüp yaz.",
      "sinirlar": "Futbolcu olarak A takım lig maçları; Çin dahil. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 3,
      "cevaplar": [
        {
          "ad": "Lille",
          "ascii_yazim": "Lille",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S15",
            "kayit": "Futbolcu olarak A takım lig maçları; Çin dahil.",
            "cevap": "Lille"
          },
          "yon": "sağ"
        },
        {
          "ad": "Beijing Guoan",
          "ascii_yazim": "Beijing Guoan",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S15",
            "kayit": "Futbolcu olarak A takım lig maçları; Çin dahil.",
            "cevap": "Beijing Guoan"
          },
          "yon": "sol"
        },
        {
          "ad": "Fortuna Sittard",
          "ascii_yazim": "Fortuna Sittard",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S15",
            "kayit": "Futbolcu olarak A takım lig maçları; Çin dahil.",
            "cevap": "Fortuna Sittard"
          },
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "S15"
      ],
      "benzer_havuz_grubu": "kariyer-yurtdisi",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-16",
      "konu": "Oyuncu kariyeri",
      "soru": "Cenk Tosun’un Premier League’de oynadığı bir takım yaz.",
      "sinirlar": "İngiltere en üst ligi; kiralık dönem dahil. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 2,
      "cevaplar": [
        {
          "ad": "Everton",
          "ascii_yazim": "Everton",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S16",
            "kayit": "İngiltere en üst ligi; kiralık dönem dahil.",
            "cevap": "Everton"
          },
          "yon": "sağ"
        },
        {
          "ad": "Crystal Palace",
          "ascii_yazim": "Crystal Palace",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S16",
            "kayit": "İngiltere en üst ligi; kiralık dönem dahil.",
            "cevap": "Crystal Palace"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "S16"
      ],
      "benzer_havuz_grubu": "kariyer-yurtdisi",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-17",
      "konu": "Oyuncu kariyeri",
      "soru": "Alpay Özalan’ın Türkiye dışında lig maçına çıktığı bir kulüp yaz.",
      "sinirlar": "Futbolcu olarak A takım lig maçları; Almanya’da ikinci lig maçları da dahil. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 4,
      "cevaplar": [
        {
          "ad": "Aston Villa",
          "ascii_yazim": "Aston Villa",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S17",
            "kayit": "Futbolcu olarak A takım lig maçları; Almanya’da ikinci lig maçları da dahil.",
            "cevap": "Aston Villa"
          },
          "yon": "sağ"
        },
        {
          "ad": "Köln",
          "ascii_yazim": "Koln",
          "ek_yazimlar": [
            "1. FC Köln",
            "Cologne"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S17",
            "kayit": "Futbolcu olarak A takım lig maçları; Almanya’da ikinci lig maçları da dahil.",
            "cevap": "Köln"
          },
          "yon": "sağ"
        },
        {
          "ad": "Urawa Red Diamonds",
          "ascii_yazim": "Urawa Red Diamonds",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 4/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S17",
            "kayit": "Futbolcu olarak A takım lig maçları; Almanya’da ikinci lig maçları da dahil.",
            "cevap": "Urawa Red Diamonds"
          },
          "yon": "sol"
        },
        {
          "ad": "Incheon United",
          "ascii_yazim": "Incheon United",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S17",
            "kayit": "Futbolcu olarak A takım lig maçları; Almanya’da ikinci lig maçları da dahil.",
            "cevap": "Incheon United"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "S17"
      ],
      "benzer_havuz_grubu": "kariyer-yurtdisi",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-18",
      "konu": "Oyuncu kariyeri",
      "soru": "Rüştü Reçber’in Süper Lig’de oynadığı bir takım yaz.",
      "sinirlar": "Türkiye en üst ligindeki maçlar; Burdurgücü ve Barcelona dahil değil. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 3,
      "cevaplar": [
        {
          "ad": "Fenerbahçe",
          "ascii_yazim": "Fenerbahce",
          "ek_yazimlar": [
            "FB"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S18",
            "kayit": "Türkiye en üst ligindeki maçlar; Burdurgücü ve Barcelona dahil değil.",
            "cevap": "Fenerbahçe"
          },
          "yon": "sağ"
        },
        {
          "ad": "Beşiktaş",
          "ascii_yazim": "Besiktas",
          "ek_yazimlar": [
            "BJK"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S18",
            "kayit": "Türkiye en üst ligindeki maçlar; Burdurgücü ve Barcelona dahil değil.",
            "cevap": "Beşiktaş"
          },
          "yon": "sol"
        },
        {
          "ad": "Antalyaspor",
          "ascii_yazim": "Antalyaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S18",
            "kayit": "Türkiye en üst ligindeki maçlar; Burdurgücü ve Barcelona dahil değil.",
            "cevap": "Antalyaspor"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "S18"
      ],
      "benzer_havuz_grubu": "kariyer-turkiye",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-19",
      "konu": "Oyuncu kariyeri",
      "soru": "Hasan Şaş’ın profesyonel futbolcu olarak oynadığı bir kulüp yaz.",
      "sinirlar": "A takım lig maçları; teknik ekip görevleri dahil değil. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 3,
      "cevaplar": [
        {
          "ad": "Galatasaray",
          "ascii_yazim": "Galatasaray",
          "ek_yazimlar": [
            "GS"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S19",
            "kayit": "A takım lig maçları; teknik ekip görevleri dahil değil.",
            "cevap": "Galatasaray"
          },
          "yon": "sağ"
        },
        {
          "ad": "MKE Ankaragücü",
          "ascii_yazim": "MKE Ankaragucu",
          "ek_yazimlar": [
            "Ankaragücü"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S19",
            "kayit": "A takım lig maçları; teknik ekip görevleri dahil değil.",
            "cevap": "MKE Ankaragücü"
          },
          "yon": "sol"
        },
        {
          "ad": "Adana Demirspor",
          "ascii_yazim": "Adana Demirspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S19",
            "kayit": "A takım lig maçları; teknik ekip görevleri dahil değil.",
            "cevap": "Adana Demirspor"
          },
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "S19"
      ],
      "benzer_havuz_grubu": "kariyer-turkiye",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-20",
      "konu": "Oyuncu kariyeri",
      "soru": "Semih Şentürk’ün A takım lig maçına çıktığı bir kulüp yaz.",
      "sinirlar": "Profesyonel lig maçları ve kiralık dönemler dahil. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 5,
      "cevaplar": [
        {
          "ad": "Fenerbahçe",
          "ascii_yazim": "Fenerbahce",
          "ek_yazimlar": [
            "FB"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 2/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S20",
            "kayit": "Profesyonel lig maçları ve kiralık dönemler dahil.",
            "cevap": "Fenerbahçe"
          },
          "yon": "sağ"
        },
        {
          "ad": "Başakşehir",
          "ascii_yazim": "Basaksehir",
          "ek_yazimlar": [
            "İstanbul Başakşehir",
            "İstanbul Büyükşehir Belediyespor",
            "İBB"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 2/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S20",
            "kayit": "Profesyonel lig maçları ve kiralık dönemler dahil.",
            "cevap": "Başakşehir"
          },
          "yon": "sağ"
        },
        {
          "ad": "Antalyaspor",
          "ascii_yazim": "Antalyaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S20",
            "kayit": "Profesyonel lig maçları ve kiralık dönemler dahil.",
            "cevap": "Antalyaspor"
          },
          "yon": "sol"
        },
        {
          "ad": "Eskişehirspor",
          "ascii_yazim": "Eskisehirspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 4/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S20",
            "kayit": "Profesyonel lig maçları ve kiralık dönemler dahil.",
            "cevap": "Eskişehirspor"
          },
          "yon": "sağ"
        },
        {
          "ad": "İzmirspor",
          "ascii_yazim": "Izmirspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S20",
            "kayit": "Profesyonel lig maçları ve kiralık dönemler dahil.",
            "cevap": "İzmirspor"
          },
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "S20"
      ],
      "benzer_havuz_grubu": "kariyer-turkiye",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-21",
      "konu": "LIG / futbol tarihi",
      "soru": "Süper Lig’de şampiyonluk yaşamış bir takım yaz.",
      "sinirlar": "1959 başlangıcından 2025-26 sonuna kadar. 1959 öncesi ulusal turnuvalar dahil değil. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 6,
      "cevaplar": [
        {
          "ad": "Galatasaray",
          "ascii_yazim": "Galatasaray",
          "ek_yazimlar": [
            "GS"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 2/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S21",
            "kayit": "1959 başlangıcından 2025-26 sonuna kadar. 1959 öncesi ulusal turnuvalar dahil değil.",
            "cevap": "Galatasaray"
          },
          "yon": "sol"
        },
        {
          "ad": "Fenerbahçe",
          "ascii_yazim": "Fenerbahce",
          "ek_yazimlar": [
            "FB"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 2/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S21",
            "kayit": "1959 başlangıcından 2025-26 sonuna kadar. 1959 öncesi ulusal turnuvalar dahil değil.",
            "cevap": "Fenerbahçe"
          },
          "yon": "sağ"
        },
        {
          "ad": "Beşiktaş",
          "ascii_yazim": "Besiktas",
          "ek_yazimlar": [
            "BJK"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S21",
            "kayit": "1959 başlangıcından 2025-26 sonuna kadar. 1959 öncesi ulusal turnuvalar dahil değil.",
            "cevap": "Beşiktaş"
          },
          "yon": "sol"
        },
        {
          "ad": "Trabzonspor",
          "ascii_yazim": "Trabzonspor",
          "ek_yazimlar": [
            "TS"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 4/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S21",
            "kayit": "1959 başlangıcından 2025-26 sonuna kadar. 1959 öncesi ulusal turnuvalar dahil değil.",
            "cevap": "Trabzonspor"
          },
          "yon": "sol"
        },
        {
          "ad": "Bursaspor",
          "ascii_yazim": "Bursaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 4/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S21",
            "kayit": "1959 başlangıcından 2025-26 sonuna kadar. 1959 öncesi ulusal turnuvalar dahil değil.",
            "cevap": "Bursaspor"
          },
          "yon": "sağ"
        },
        {
          "ad": "Başakşehir",
          "ascii_yazim": "Basaksehir",
          "ek_yazimlar": [
            "İstanbul Başakşehir",
            "İstanbul Büyükşehir Belediyespor",
            "İBB"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S21",
            "kayit": "1959 başlangıcından 2025-26 sonuna kadar. 1959 öncesi ulusal turnuvalar dahil değil.",
            "cevap": "Başakşehir"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "S21"
      ],
      "benzer_havuz_grubu": "lig-sampiyonlari",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-22",
      "konu": "LIG / futbol tarihi",
      "soru": "Bir Süper Lig sezonunu yenilgisiz bitirmiş bir takım yaz.",
      "sinirlar": "1985-86 Galatasaray ve 1991-92 Beşiktaş; normal sezonun tamamı. Şampiyon olma şartı yok. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 2,
      "cevaplar": [
        {
          "ad": "Galatasaray",
          "ascii_yazim": "Galatasaray",
          "ek_yazimlar": [
            "GS"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S22",
            "kayit": "1985-86 Galatasaray ve 1991-92 Beşiktaş; normal sezonun tamamı. Şampiyon olma şartı yok.",
            "cevap": "Galatasaray"
          },
          "yon": "sol"
        },
        {
          "ad": "Beşiktaş",
          "ascii_yazim": "Besiktas",
          "ek_yazimlar": [
            "BJK"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S22",
            "kayit": "1985-86 Galatasaray ve 1991-92 Beşiktaş; normal sezonun tamamı. Şampiyon olma şartı yok.",
            "cevap": "Beşiktaş"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "S22"
      ],
      "benzer_havuz_grubu": "lig-rekorlari",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-23",
      "konu": "LIG / futbol tarihi",
      "soru": "Aynı sezonda hem Süper Lig’i hem Türkiye Kupası’nı kazanan bir takım yaz.",
      "sinirlar": "2025-26 sezonu sonuna kadar aynı sezondaki iki kupa. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 4,
      "cevaplar": [
        {
          "ad": "Galatasaray",
          "ascii_yazim": "Galatasaray",
          "ek_yazimlar": [
            "GS"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S23",
            "kayit": "2025-26 sezonu sonuna kadar aynı sezondaki iki kupa.",
            "cevap": "Galatasaray"
          },
          "yon": "sağ"
        },
        {
          "ad": "Fenerbahçe",
          "ascii_yazim": "Fenerbahce",
          "ek_yazimlar": [
            "FB"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S23",
            "kayit": "2025-26 sezonu sonuna kadar aynı sezondaki iki kupa.",
            "cevap": "Fenerbahçe"
          },
          "yon": "sol"
        },
        {
          "ad": "Beşiktaş",
          "ascii_yazim": "Besiktas",
          "ek_yazimlar": [
            "BJK"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 4/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S23",
            "kayit": "2025-26 sezonu sonuna kadar aynı sezondaki iki kupa.",
            "cevap": "Beşiktaş"
          },
          "yon": "sol"
        },
        {
          "ad": "Trabzonspor",
          "ascii_yazim": "Trabzonspor",
          "ek_yazimlar": [
            "TS"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S23",
            "kayit": "2025-26 sezonu sonuna kadar aynı sezondaki iki kupa.",
            "cevap": "Trabzonspor"
          },
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "S23"
      ],
      "benzer_havuz_grubu": "lig-kupa-cifte",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-24",
      "konu": "BALKAN / futbol tarihi",
      "soru": "Balkan Kupası’nı kazanan bir Türk kulübü yaz.",
      "sinirlar": "1961-1994 kulüpler turnuvası. Eskişehirspor finalisttir, kazanan değildir. Millî takımlar Balkan Kupası hariç. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "kulüp",
      "cevap_sayisi": 3,
      "cevaplar": [
        {
          "ad": "Fenerbahçe",
          "ascii_yazim": "Fenerbahce",
          "ek_yazimlar": [
            "FB"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S24",
            "kayit": "1961-1994 kulüpler turnuvası. Eskişehirspor finalisttir, kazanan değildir. Millî takımlar Balkan Kupası hariç.",
            "cevap": "Fenerbahçe"
          },
          "yon": "sol"
        },
        {
          "ad": "Samsunspor",
          "ascii_yazim": "Samsunspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S24",
            "kayit": "1961-1994 kulüpler turnuvası. Eskişehirspor finalisttir, kazanan değildir. Millî takımlar Balkan Kupası hariç.",
            "cevap": "Samsunspor"
          },
          "yon": "sağ"
        },
        {
          "ad": "Sarıyer",
          "ascii_yazim": "Sariyer",
          "ek_yazimlar": [
            "Sarıyer SK"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S24",
            "kayit": "1961-1994 kulüpler turnuvası. Eskişehirspor finalisttir, kazanan değildir. Millî takımlar Balkan Kupası hariç.",
            "cevap": "Sarıyer"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "S24"
      ],
      "benzer_havuz_grubu": "balkan-kupasi",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-25",
      "konu": "DUNYA / futbol tarihi",
      "soru": "Türkiye’nin 2002 Dünya Kupası’nda yendiği bir millî takım yaz.",
      "sinirlar": "Yalnız 2002 finalleri; uzatmada kazanılan Senegal maçı dahil. Kosta Rika beraberliği hariç. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "millî takım",
      "cevap_sayisi": 4,
      "cevaplar": [
        {
          "ad": "Japonya",
          "ascii_yazim": "Japonya",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S25",
            "kayit": "Yalnız 2002 finalleri; uzatmada kazanılan Senegal maçı dahil. Kosta Rika beraberliği hariç.",
            "cevap": "Japonya"
          },
          "yon": "sağ"
        },
        {
          "ad": "Güney Kore",
          "ascii_yazim": "Guney Kore",
          "ek_yazimlar": [
            "Kore Cumhuriyeti",
            "South Korea"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S25",
            "kayit": "Yalnız 2002 finalleri; uzatmada kazanılan Senegal maçı dahil. Kosta Rika beraberliği hariç.",
            "cevap": "Güney Kore"
          },
          "yon": "sol"
        },
        {
          "ad": "Senegal",
          "ascii_yazim": "Senegal",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 4/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S25",
            "kayit": "Yalnız 2002 finalleri; uzatmada kazanılan Senegal maçı dahil. Kosta Rika beraberliği hariç.",
            "cevap": "Senegal"
          },
          "yon": "sol"
        },
        {
          "ad": "Çin",
          "ascii_yazim": "Cin",
          "ek_yazimlar": [
            "Çin Halk Cumhuriyeti",
            "China"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S25",
            "kayit": "Yalnız 2002 finalleri; uzatmada kazanılan Senegal maçı dahil. Kosta Rika beraberliği hariç.",
            "cevap": "Çin"
          },
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "S25"
      ],
      "benzer_havuz_grubu": "dunya-kupasi-mac",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-26",
      "konu": "DUNYA / futbol tarihi",
      "soru": "Dünya Kupası finallerinde Türkiye adına gol atan bir futbolcu yaz. 2002 sonuna kadar.",
      "sinirlar": "1954 ve 2002 finalleri. Elemeler ve 2026 turnuvası dahil değil. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 11,
      "cevaplar": [
        {
          "ad": "Hakan Şükür",
          "ascii_yazim": "Hakan Sukur",
          "ek_yazimlar": [
            "Şükür"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 2/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S26",
            "kayit": "1954 ve 2002 finalleri. Elemeler ve 2026 turnuvası dahil değil.",
            "cevap": "Hakan Şükür"
          },
          "yon": "sol"
        },
        {
          "ad": "İlhan Mansız",
          "ascii_yazim": "Ilhan Mansiz",
          "ek_yazimlar": [
            "Mansız"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 2/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S26",
            "kayit": "1954 ve 2002 finalleri. Elemeler ve 2026 turnuvası dahil değil.",
            "cevap": "İlhan Mansız"
          },
          "yon": "sol"
        },
        {
          "ad": "Hasan Şaş",
          "ascii_yazim": "Hasan Sas",
          "ek_yazimlar": [
            "Şaş"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S26",
            "kayit": "1954 ve 2002 finalleri. Elemeler ve 2026 turnuvası dahil değil.",
            "cevap": "Hasan Şaş"
          },
          "yon": "sağ"
        },
        {
          "ad": "Ümit Davala",
          "ascii_yazim": "Umit Davala",
          "ek_yazimlar": [
            "Davala"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S26",
            "kayit": "1954 ve 2002 finalleri. Elemeler ve 2026 turnuvası dahil değil.",
            "cevap": "Ümit Davala"
          },
          "yon": "sol"
        },
        {
          "ad": "Emre Belözoğlu",
          "ascii_yazim": "Emre Belozoglu",
          "ek_yazimlar": [
            "Belözoğlu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S26",
            "kayit": "1954 ve 2002 finalleri. Elemeler ve 2026 turnuvası dahil değil.",
            "cevap": "Emre Belözoğlu"
          },
          "yon": "sol"
        },
        {
          "ad": "Bülent Korkmaz",
          "ascii_yazim": "Bulent Korkmaz",
          "ek_yazimlar": [
            "Korkmaz"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S26",
            "kayit": "1954 ve 2002 finalleri. Elemeler ve 2026 turnuvası dahil değil.",
            "cevap": "Bülent Korkmaz"
          },
          "yon": "sol"
        },
        {
          "ad": "Lefter Küçükandonyadis",
          "ascii_yazim": "Lefter Kucukandonyadis",
          "ek_yazimlar": [
            "Lefter",
            "Küçükandonyadis"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 4/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S26",
            "kayit": "1954 ve 2002 finalleri. Elemeler ve 2026 turnuvası dahil değil.",
            "cevap": "Lefter Küçükandonyadis"
          },
          "yon": "sol"
        },
        {
          "ad": "Suat Mamat",
          "ascii_yazim": "Suat Mamat",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 4/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S26",
            "kayit": "1954 ve 2002 finalleri. Elemeler ve 2026 turnuvası dahil değil.",
            "cevap": "Suat Mamat"
          },
          "yon": "sol"
        },
        {
          "ad": "Burhan Sargun",
          "ascii_yazim": "Burhan Sargun",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 4/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S26",
            "kayit": "1954 ve 2002 finalleri. Elemeler ve 2026 turnuvası dahil değil.",
            "cevap": "Burhan Sargun"
          },
          "yon": "sağ"
        },
        {
          "ad": "Mustafa Ertan",
          "ascii_yazim": "Mustafa Ertan",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 4/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S26",
            "kayit": "1954 ve 2002 finalleri. Elemeler ve 2026 turnuvası dahil değil.",
            "cevap": "Mustafa Ertan"
          },
          "yon": "sol"
        },
        {
          "ad": "Erol Keskin",
          "ascii_yazim": "Erol Keskin",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S26",
            "kayit": "1954 ve 2002 finalleri. Elemeler ve 2026 turnuvası dahil değil.",
            "cevap": "Erol Keskin"
          },
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "S26"
      ],
      "benzer_havuz_grubu": "dunya-kupasi-gol",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-27",
      "konu": "EURO2008 / futbol tarihi",
      "soru": "EURO 2008’de Hırvatistan’a karşı seri penaltılarda gol atan bir Türk futbolcu yaz.",
      "sinirlar": "20 Haziran 2008 çeyrek finalinin seri penaltıları; maç içi gol ayrı. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 3,
      "cevaplar": [
        {
          "ad": "Arda Turan",
          "ascii_yazim": "Arda Turan",
          "ek_yazimlar": [
            "Turan"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S27",
            "kayit": "20 Haziran 2008 çeyrek finalinin seri penaltıları; maç içi gol ayrı.",
            "cevap": "Arda Turan"
          },
          "yon": "sol"
        },
        {
          "ad": "Semih Şentürk",
          "ascii_yazim": "Semih Senturk",
          "ek_yazimlar": [
            "Şentürk"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S27",
            "kayit": "20 Haziran 2008 çeyrek finalinin seri penaltıları; maç içi gol ayrı.",
            "cevap": "Semih Şentürk"
          },
          "yon": "sağ"
        },
        {
          "ad": "Hamit Altıntop",
          "ascii_yazim": "Hamit Altintop",
          "ek_yazimlar": [
            "Altıntop"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S27",
            "kayit": "20 Haziran 2008 çeyrek finalinin seri penaltıları; maç içi gol ayrı.",
            "cevap": "Hamit Altıntop"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "S27"
      ],
      "benzer_havuz_grubu": "euro2008-penalti",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-28",
      "konu": "EURO2024 / futbol tarihi",
      "soru": "EURO 2024’te Türkiye adına gol atan bir futbolcu yaz.",
      "sinirlar": "Yalnız 2024 finalleri. Kendi kalesine goller cevap koşulunu sağlamaz. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 7,
      "cevaplar": [
        {
          "ad": "Arda Güler",
          "ascii_yazim": "Arda Guler",
          "ek_yazimlar": [
            "Güler"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 2/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S28",
            "kayit": "Yalnız 2024 finalleri. Kendi kalesine goller cevap koşulunu sağlamaz.",
            "cevap": "Arda Güler"
          },
          "yon": "sağ"
        },
        {
          "ad": "Kerem Aktürkoğlu",
          "ascii_yazim": "Kerem Akturkoglu",
          "ek_yazimlar": [
            "Muhammed Kerem Aktürkoğlu",
            "Aktürkoğlu"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 2/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S28",
            "kayit": "Yalnız 2024 finalleri. Kendi kalesine goller cevap koşulunu sağlamaz.",
            "cevap": "Kerem Aktürkoğlu"
          },
          "yon": "sağ"
        },
        {
          "ad": "Hakan Çalhanoğlu",
          "ascii_yazim": "Hakan Calhanoglu",
          "ek_yazimlar": [
            "Çalhanoğlu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S28",
            "kayit": "Yalnız 2024 finalleri. Kendi kalesine goller cevap koşulunu sağlamaz.",
            "cevap": "Hakan Çalhanoğlu"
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
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S28",
            "kayit": "Yalnız 2024 finalleri. Kendi kalesine goller cevap koşulunu sağlamaz.",
            "cevap": "Cenk Tosun"
          },
          "yon": "sağ"
        },
        {
          "ad": "Merih Demiral",
          "ascii_yazim": "Merih Demiral",
          "ek_yazimlar": [
            "Demiral"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 4/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S28",
            "kayit": "Yalnız 2024 finalleri. Kendi kalesine goller cevap koşulunu sağlamaz.",
            "cevap": "Merih Demiral"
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
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 4/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S28",
            "kayit": "Yalnız 2024 finalleri. Kendi kalesine goller cevap koşulunu sağlamaz.",
            "cevap": "Mert Müldür"
          },
          "yon": "sağ"
        },
        {
          "ad": "Samet Akaydın",
          "ascii_yazim": "Samet Akaydin",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S28",
            "kayit": "Yalnız 2024 finalleri. Kendi kalesine goller cevap koşulunu sağlamaz.",
            "cevap": "Samet Akaydın"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "S28"
      ],
      "benzer_havuz_grubu": "euro2024-gol",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-29",
      "konu": "KONFEDERASYON / futbol tarihi",
      "soru": "2003 Konfederasyonlar Kupası’nda Türkiye adına gol atan bir futbolcu yaz.",
      "sinirlar": "Okan Yılmaz 3, Tuncay Şanlı 3 ve Gökdeniz Karadeniz 2 gol. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 3,
      "cevaplar": [
        {
          "ad": "Tuncay Şanlı",
          "ascii_yazim": "Tuncay Sanli",
          "ek_yazimlar": [
            "Şanlı"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S29",
            "kayit": "Okan Yılmaz 3, Tuncay Şanlı 3 ve Gökdeniz Karadeniz 2 gol.",
            "cevap": "Tuncay Şanlı"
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
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S29",
            "kayit": "Okan Yılmaz 3, Tuncay Şanlı 3 ve Gökdeniz Karadeniz 2 gol.",
            "cevap": "Gökdeniz Karadeniz"
          },
          "yon": "sağ"
        },
        {
          "ad": "Okan Yılmaz",
          "ascii_yazim": "Okan Yilmaz",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S29",
            "kayit": "Okan Yılmaz 3, Tuncay Şanlı 3 ve Gökdeniz Karadeniz 2 gol.",
            "cevap": "Okan Yılmaz"
          },
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "S29"
      ],
      "benzer_havuz_grubu": "konfederasyon-gol",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-30",
      "konu": "GS2000 / futbol tarihi",
      "soru": "Galatasaray’ın 2000 UEFA Kupası finalinde seri penaltıyı gole çeviren bir futbolcusunu yaz.",
      "sinirlar": "17 Mayıs 2000 Arsenal finali; normal süre ve uzatma 0-0. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 4,
      "cevaplar": [
        {
          "ad": "Hakan Şükür",
          "ascii_yazim": "Hakan Sukur",
          "ek_yazimlar": [
            "Şükür"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S30",
            "kayit": "17 Mayıs 2000 Arsenal finali; normal süre ve uzatma 0-0.",
            "cevap": "Hakan Şükür"
          },
          "yon": "sağ"
        },
        {
          "ad": "Ümit Davala",
          "ascii_yazim": "Umit Davala",
          "ek_yazimlar": [
            "Davala"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S30",
            "kayit": "17 Mayıs 2000 Arsenal finali; normal süre ve uzatma 0-0.",
            "cevap": "Ümit Davala"
          },
          "yon": "sağ"
        },
        {
          "ad": "Gheorghe Popescu",
          "ascii_yazim": "Gheorghe Popescu",
          "ek_yazimlar": [
            "Popescu"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 4/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S30",
            "kayit": "17 Mayıs 2000 Arsenal finali; normal süre ve uzatma 0-0.",
            "cevap": "Gheorghe Popescu"
          },
          "yon": "sol"
        },
        {
          "ad": "Ergün Penbe",
          "ascii_yazim": "Ergun Penbe",
          "ek_yazimlar": [
            "Penbe"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S30",
            "kayit": "17 Mayıs 2000 Arsenal finali; normal süre ve uzatma 0-0.",
            "cevap": "Ergün Penbe"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "S30"
      ],
      "benzer_havuz_grubu": "gs2000-final",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-31",
      "konu": "GS2000 / futbol tarihi",
      "soru": "Galatasaray’ın 2000 Süper Kupa finalindeki ilk 11’inden bir futbolcu yaz.",
      "sinirlar": "25 Ağustos 2000 Real Madrid maçı; yalnız ilk 11, sonradan girenler hariç. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 11,
      "cevaplar": [
        {
          "ad": "Cláudio Taffarel",
          "ascii_yazim": "Claudio Taffarel",
          "ek_yazimlar": [
            "Taffarel",
            "Claudio Taffarel"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 2/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S31",
            "kayit": "25 Ağustos 2000 Real Madrid maçı; yalnız ilk 11, sonradan girenler hariç.",
            "cevap": "Cláudio Taffarel"
          },
          "yon": "sağ"
        },
        {
          "ad": "Gheorghe Hagi",
          "ascii_yazim": "Gheorghe Hagi",
          "ek_yazimlar": [
            "Hagi"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 2/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S31",
            "kayit": "25 Ağustos 2000 Real Madrid maçı; yalnız ilk 11, sonradan girenler hariç.",
            "cevap": "Gheorghe Hagi"
          },
          "yon": "sağ"
        },
        {
          "ad": "Gheorghe Popescu",
          "ascii_yazim": "Gheorghe Popescu",
          "ek_yazimlar": [
            "Popescu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S31",
            "kayit": "25 Ağustos 2000 Real Madrid maçı; yalnız ilk 11, sonradan girenler hariç.",
            "cevap": "Gheorghe Popescu"
          },
          "yon": "sol"
        },
        {
          "ad": "Bülent Korkmaz",
          "ascii_yazim": "Bulent Korkmaz",
          "ek_yazimlar": [
            "Korkmaz"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S31",
            "kayit": "25 Ağustos 2000 Real Madrid maçı; yalnız ilk 11, sonradan girenler hariç.",
            "cevap": "Bülent Korkmaz"
          },
          "yon": "sağ"
        },
        {
          "ad": "Emre Belözoğlu",
          "ascii_yazim": "Emre Belozoglu",
          "ek_yazimlar": [
            "Belözoğlu"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S31",
            "kayit": "25 Ağustos 2000 Real Madrid maçı; yalnız ilk 11, sonradan girenler hariç.",
            "cevap": "Emre Belözoğlu"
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
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S31",
            "kayit": "25 Ağustos 2000 Real Madrid maçı; yalnız ilk 11, sonradan girenler hariç.",
            "cevap": "Okan Buruk"
          },
          "yon": "sağ"
        },
        {
          "ad": "Ümit Davala",
          "ascii_yazim": "Umit Davala",
          "ek_yazimlar": [
            "Davala"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 4/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S31",
            "kayit": "25 Ağustos 2000 Real Madrid maçı; yalnız ilk 11, sonradan girenler hariç.",
            "cevap": "Ümit Davala"
          },
          "yon": "sağ"
        },
        {
          "ad": "Hakan Ünsal",
          "ascii_yazim": "Hakan Unsal",
          "ek_yazimlar": [
            "Ünsal"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 4/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S31",
            "kayit": "25 Ağustos 2000 Real Madrid maçı; yalnız ilk 11, sonradan girenler hariç.",
            "cevap": "Hakan Ünsal"
          },
          "yon": "sol"
        },
        {
          "ad": "Suat Kaya",
          "ascii_yazim": "Suat Kaya",
          "ek_yazimlar": [
            "Kaya"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 4/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S31",
            "kayit": "25 Ağustos 2000 Real Madrid maçı; yalnız ilk 11, sonradan girenler hariç.",
            "cevap": "Suat Kaya"
          },
          "yon": "sağ"
        },
        {
          "ad": "Mário Jardel",
          "ascii_yazim": "Mario Jardel",
          "ek_yazimlar": [
            "Jardel",
            "Mario Jardel"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 4/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S31",
            "kayit": "25 Ağustos 2000 Real Madrid maçı; yalnız ilk 11, sonradan girenler hariç.",
            "cevap": "Mário Jardel"
          },
          "yon": "sağ"
        },
        {
          "ad": "Capone",
          "ascii_yazim": "Capone",
          "ek_yazimlar": [
            "Carlos Alberto de Oliveira"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S31",
            "kayit": "25 Ağustos 2000 Real Madrid maçı; yalnız ilk 11, sonradan girenler hariç.",
            "cevap": "Capone"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "S31"
      ],
      "benzer_havuz_grubu": "gs2000-super",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-32",
      "konu": "GS / futbol tarihi",
      "soru": "Galatasaray’ın 1993’te Manchester United ile 3-3 kaldığı maçta rakip kaleye gol atan bir oyuncusunu yaz.",
      "sinirlar": "20 Ekim 1993 Old Trafford. Hakan Şükür’ün kendi kalesine golü hariç. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 2,
      "cevaplar": [
        {
          "ad": "Arif Erdem",
          "ascii_yazim": "Arif Erdem",
          "ek_yazimlar": [
            "Erdem"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S32",
            "kayit": "20 Ekim 1993 Old Trafford. Hakan Şükür’ün kendi kalesine golü hariç.",
            "cevap": "Arif Erdem"
          },
          "yon": "sağ"
        },
        {
          "ad": "Kubilay Türkyılmaz",
          "ascii_yazim": "Kubilay Turkyilmaz",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S32",
            "kayit": "20 Ekim 1993 Old Trafford. Hakan Şükür’ün kendi kalesine golü hariç.",
            "cevap": "Kubilay Türkyılmaz"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "S32"
      ],
      "benzer_havuz_grubu": "gs-manchester1993",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-33",
      "konu": "FB / futbol tarihi",
      "soru": "Fenerbahçe’nin Chelsea’yi 2008’de 2-1 yendiği maçta rakip kaleye gol atan bir futbolcu yaz.",
      "sinirlar": "2 Nisan 2008 Şampiyonlar Ligi çeyrek final ilk maçı; Deivid’in kendi kalesine golü ayrı. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 2,
      "cevaplar": [
        {
          "ad": "Deivid",
          "ascii_yazim": "Deivid",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S33",
            "kayit": "2 Nisan 2008 Şampiyonlar Ligi çeyrek final ilk maçı; Deivid’in kendi kalesine golü ayrı.",
            "cevap": "Deivid"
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
            "Kazım-Richards",
            "Colin Kazim Richards",
            "Kazım Richards",
            "Colin Kazım"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S33",
            "kayit": "2 Nisan 2008 Şampiyonlar Ligi çeyrek final ilk maçı; Deivid’in kendi kalesine golü ayrı.",
            "cevap": "Colin Kazım-Richards"
          },
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "S33"
      ],
      "benzer_havuz_grubu": "fb-chelsea2008",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-34",
      "konu": "BJK / futbol tarihi",
      "soru": "Beşiktaş’ın Napoli’yi deplasmanda 3-2 yendiği maçta gol atan bir oyuncusunu yaz.",
      "sinirlar": "19 Ekim 2016 Şampiyonlar Ligi. Adriano 12, Aboubakar 38 ve 86. dakika. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 2,
      "cevaplar": [
        {
          "ad": "Vincent Aboubakar",
          "ascii_yazim": "Vincent Aboubakar",
          "ek_yazimlar": [
            "Aboubakar"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S34",
            "kayit": "19 Ekim 2016 Şampiyonlar Ligi. Adriano 12, Aboubakar 38 ve 86. dakika.",
            "cevap": "Vincent Aboubakar"
          },
          "yon": "sol"
        },
        {
          "ad": "Adriano Correia",
          "ascii_yazim": "Adriano Correia",
          "ek_yazimlar": [
            "Adriano"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S34",
            "kayit": "19 Ekim 2016 Şampiyonlar Ligi. Adriano 12, Aboubakar 38 ve 86. dakika.",
            "cevap": "Adriano Correia"
          },
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "S34"
      ],
      "benzer_havuz_grubu": "bjk-napoli2016",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-35",
      "konu": "TS / futbol tarihi",
      "soru": "Trabzonspor’un 2011’de Inter’i deplasmanda yendiği maçın golünü kim attı?",
      "sinirlar": "14 Eylül 2011 Şampiyonlar Ligi, Inter 0-1 Trabzonspor. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 1,
      "cevaplar": [
        {
          "ad": "Ondřej Čelůstka",
          "ascii_yazim": "Ondrej Celustka",
          "ek_yazimlar": [
            "Čelůstka",
            "Celustka",
            "Ondrej Celustka"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Tek geçerli cevap; yayın kuralı gereği 100 puan.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S35",
            "kayit": "14 Eylül 2011 Şampiyonlar Ligi, Inter 0-1 Trabzonspor.",
            "cevap": "Ondřej Čelůstka"
          },
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "S35"
      ],
      "benzer_havuz_grubu": "ts-inter2011",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-36",
      "konu": "DUNYA / futbol tarihi",
      "soru": "2002 Dünya Kupası üçüncülük maçında Türkiye adına gol atan bir futbolcu yaz.",
      "sinirlar": "29 Haziran 2002, Güney Kore 2-3 Türkiye. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 2,
      "cevaplar": [
        {
          "ad": "Hakan Şükür",
          "ascii_yazim": "Hakan Sukur",
          "ek_yazimlar": [
            "Şükür"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S36",
            "kayit": "29 Haziran 2002, Güney Kore 2-3 Türkiye.",
            "cevap": "Hakan Şükür"
          },
          "yon": "sağ"
        },
        {
          "ad": "İlhan Mansız",
          "ascii_yazim": "Ilhan Mansiz",
          "ek_yazimlar": [
            "Mansız"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S36",
            "kayit": "29 Haziran 2002, Güney Kore 2-3 Türkiye.",
            "cevap": "İlhan Mansız"
          },
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "S36"
      ],
      "benzer_havuz_grubu": "dunya-kupasi-ucunculuk",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-37",
      "konu": "DUNYA / futbol tarihi",
      "soru": "2002 Dünya Kupası’nın All-Star takımına seçilen bir Türk futbolcu yaz.",
      "sinirlar": "Turnuvanın 16 kişilik All-Star seçimi; tahmin veya basının ayrı ilk 11 listeleri değil. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 3,
      "cevaplar": [
        {
          "ad": "Rüştü Reçber",
          "ascii_yazim": "Rustu Recber",
          "ek_yazimlar": [
            "Reçber"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S37",
            "kayit": "Turnuvanın 16 kişilik All-Star seçimi; tahmin veya basının ayrı ilk 11 listeleri değil.",
            "cevap": "Rüştü Reçber"
          },
          "yon": "sol"
        },
        {
          "ad": "Hasan Şaş",
          "ascii_yazim": "Hasan Sas",
          "ek_yazimlar": [
            "Şaş"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S37",
            "kayit": "Turnuvanın 16 kişilik All-Star seçimi; tahmin veya basının ayrı ilk 11 listeleri değil.",
            "cevap": "Hasan Şaş"
          },
          "yon": "sağ"
        },
        {
          "ad": "Alpay Özalan",
          "ascii_yazim": "Alpay Ozalan",
          "ek_yazimlar": [
            "Özalan"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S37",
            "kayit": "Turnuvanın 16 kişilik All-Star seçimi; tahmin veya basının ayrı ilk 11 listeleri değil.",
            "cevap": "Alpay Özalan"
          },
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "S37"
      ],
      "benzer_havuz_grubu": "dunya-kupasi-odul",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-38",
      "konu": "MILLI / futbol tarihi",
      "soru": "Hamit Altıntop, 2010 Puskás Ödülü’nü kazanan golü hangi millî takıma attı?",
      "sinirlar": "3 Eylül 2010, EURO 2012 elemesi. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "millî takım",
      "cevap_sayisi": 1,
      "cevaplar": [
        {
          "ad": "Kazakistan",
          "ascii_yazim": "Kazakistan",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Tek geçerli cevap; yayın kuralı gereği 100 puan.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S38",
            "kayit": "3 Eylül 2010, EURO 2012 elemesi.",
            "cevap": "Kazakistan"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "S38"
      ],
      "benzer_havuz_grubu": "milli-puskas",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-39",
      "konu": "LIG / futbol tarihi",
      "soru": "Farklı sezonlarda en az iki ayrı kulüple Süper Lig gol kralı olan bir futbolcu yaz.",
      "sinirlar": "2025-26 sonuna kadar. Tanju: Samsunspor, Galatasaray, Fenerbahçe. Burak: Trabzonspor, Galatasaray. Aynı sezon iki kulüpte oynamak yeterli değil. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 2,
      "cevaplar": [
        {
          "ad": "Burak Yılmaz",
          "ascii_yazim": "Burak Yilmaz",
          "ek_yazimlar": [
            "Yılmaz"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S39",
            "kayit": "2025-26 sonuna kadar. Tanju: Samsunspor, Galatasaray, Fenerbahçe. Burak: Trabzonspor, Galatasaray. Aynı sezon iki kulüpte oynamak yeterli değil.",
            "cevap": "Burak Yılmaz"
          },
          "yon": "sol"
        },
        {
          "ad": "Tanju Çolak",
          "ascii_yazim": "Tanju Colak",
          "ek_yazimlar": [
            "Çolak"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S39",
            "kayit": "2025-26 sonuna kadar. Tanju: Samsunspor, Galatasaray, Fenerbahçe. Burak: Trabzonspor, Galatasaray. Aynı sezon iki kulüpte oynamak yeterli değil.",
            "cevap": "Tanju Çolak"
          },
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "S39"
      ],
      "benzer_havuz_grubu": "lig-coklu-golkrali",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-40",
      "konu": "FB / futbol tarihi",
      "soru": "Fenerbahçe’nin 2004’te Manchester United’a karşı üç golünü de atan futbolcu kimdi?",
      "sinirlar": "8 Aralık 2004 Şampiyonlar Ligi, Fenerbahçe 3-0 Manchester United. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 1,
      "cevaplar": [
        {
          "ad": "Tuncay Şanlı",
          "ascii_yazim": "Tuncay Sanli",
          "ek_yazimlar": [
            "Şanlı"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Tek geçerli cevap; yayın kuralı gereği 100 puan.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S40",
            "kayit": "8 Aralık 2004 Şampiyonlar Ligi, Fenerbahçe 3-0 Manchester United.",
            "cevap": "Tuncay Şanlı"
          },
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "S40"
      ],
      "benzer_havuz_grubu": "fb-manchester2004",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-41",
      "konu": "GS2000 / futbol tarihi",
      "soru": "2000 UEFA Kupası finalinde Galatasaray’da sonradan oyuna giren bir futbolcu yaz.",
      "sinirlar": "83. dakikada Hakan Ünsal, 95. dakikada Ahmet Yıldırım ve Hasan Şaş. Kullanılmayan yedekler hariç. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 3,
      "cevaplar": [
        {
          "ad": "Hasan Şaş",
          "ascii_yazim": "Hasan Sas",
          "ek_yazimlar": [
            "Şaş"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S41",
            "kayit": "83. dakikada Hakan Ünsal, 95. dakikada Ahmet Yıldırım ve Hasan Şaş. Kullanılmayan yedekler hariç.",
            "cevap": "Hasan Şaş"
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
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S41",
            "kayit": "83. dakikada Hakan Ünsal, 95. dakikada Ahmet Yıldırım ve Hasan Şaş. Kullanılmayan yedekler hariç.",
            "cevap": "Hakan Ünsal"
          },
          "yon": "sol"
        },
        {
          "ad": "Ahmet Yıldırım",
          "ascii_yazim": "Ahmet Yildirim",
          "ek_yazimlar": [
            "Yıldırım"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S41",
            "kayit": "83. dakikada Hakan Ünsal, 95. dakikada Ahmet Yıldırım ve Hasan Şaş. Kullanılmayan yedekler hariç.",
            "cevap": "Ahmet Yıldırım"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "S41"
      ],
      "benzer_havuz_grubu": "gs2000-final",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-42",
      "konu": "DUNYA / futbol tarihi",
      "soru": "Türkiye’nin 2002 Dünya Kupası’ndaki ilk Brezilya maçında kırmızı kart gören bir oyuncusunu yaz.",
      "sinirlar": "3 Haziran 2002 grup maçı. İkinci sarıdan ihraç dahil. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 2,
      "cevaplar": [
        {
          "ad": "Hakan Ünsal",
          "ascii_yazim": "Hakan Unsal",
          "ek_yazimlar": [
            "Ünsal"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S42",
            "kayit": "3 Haziran 2002 grup maçı. İkinci sarıdan ihraç dahil.",
            "cevap": "Hakan Ünsal"
          },
          "yon": "sağ"
        },
        {
          "ad": "Alpay Özalan",
          "ascii_yazim": "Alpay Ozalan",
          "ek_yazimlar": [
            "Özalan"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S42",
            "kayit": "3 Haziran 2002 grup maçı. İkinci sarıdan ihraç dahil.",
            "cevap": "Alpay Özalan"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "S42"
      ],
      "benzer_havuz_grubu": "dunya-kupasi-kart",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-43",
      "konu": "EURO2024 / futbol tarihi",
      "soru": "EURO 2024’te Türkiye formasıyla kendi kalesine gol atan bir futbolcu yaz.",
      "sinirlar": "Samet: Portekiz, Mert: Hollanda maçı. Rakip kaleye goller ayrı tutulur. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 2,
      "cevaplar": [
        {
          "ad": "Mert Müldür",
          "ascii_yazim": "Mert Muldur",
          "ek_yazimlar": [
            "Müldür"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S43",
            "kayit": "Samet: Portekiz, Mert: Hollanda maçı. Rakip kaleye goller ayrı tutulur.",
            "cevap": "Mert Müldür"
          },
          "yon": "sağ"
        },
        {
          "ad": "Samet Akaydın",
          "ascii_yazim": "Samet Akaydin",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S43",
            "kayit": "Samet: Portekiz, Mert: Hollanda maçı. Rakip kaleye goller ayrı tutulur.",
            "cevap": "Samet Akaydın"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "S43"
      ],
      "benzer_havuz_grubu": "euro2024-kendi-kale",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-44",
      "konu": "GS2000 / futbol tarihi",
      "soru": "Galatasaray’ın 2000 UEFA Kupası finalinde kalesini koruyan futbolcu kimdi?",
      "sinirlar": "17 Mayıs 2000 Arsenal finalinde sahaya çıkan kaleci. Yedek kaleci hariç. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 1,
      "cevaplar": [
        {
          "ad": "Cláudio Taffarel",
          "ascii_yazim": "Claudio Taffarel",
          "ek_yazimlar": [
            "Taffarel",
            "Claudio Taffarel"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Tek geçerli cevap; yayın kuralı gereği 100 puan.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S44",
            "kayit": "17 Mayıs 2000 Arsenal finalinde sahaya çıkan kaleci. Yedek kaleci hariç.",
            "cevap": "Cláudio Taffarel"
          },
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "S44"
      ],
      "benzer_havuz_grubu": "gs2000-final",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-45",
      "konu": "GS2000 / futbol tarihi",
      "soru": "Galatasaray’ın 2000 UEFA Kupası finalinde kırmızı kart gören futbolcusu kimdi?",
      "sinirlar": "17 Mayıs 2000 Arsenal finali, uzatmada 94. dakika. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 1,
      "cevaplar": [
        {
          "ad": "Gheorghe Hagi",
          "ascii_yazim": "Gheorghe Hagi",
          "ek_yazimlar": [
            "Hagi"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Tek geçerli cevap; yayın kuralı gereği 100 puan.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S45",
            "kayit": "17 Mayıs 2000 Arsenal finali, uzatmada 94. dakika.",
            "cevap": "Gheorghe Hagi"
          },
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "S45"
      ],
      "benzer_havuz_grubu": "gs2000-final",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-46",
      "konu": "EURO2024 / futbol tarihi",
      "soru": "EURO 2024’te Türkiye’yi yenen bir millî takım yaz.",
      "sinirlar": "Yalnız 2024 finalleri; Portekiz 3-0, Hollanda 2-1. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "millî takım",
      "cevap_sayisi": 2,
      "cevaplar": [
        {
          "ad": "Portekiz",
          "ascii_yazim": "Portekiz",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S46",
            "kayit": "Yalnız 2024 finalleri; Portekiz 3-0, Hollanda 2-1.",
            "cevap": "Portekiz"
          },
          "yon": "sol"
        },
        {
          "ad": "Hollanda",
          "ascii_yazim": "Hollanda",
          "ek_yazimlar": [
            "Netherlands"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S46",
            "kayit": "Yalnız 2024 finalleri; Portekiz 3-0, Hollanda 2-1.",
            "cevap": "Hollanda"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "S46"
      ],
      "benzer_havuz_grubu": "euro2024-sonuc",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-47",
      "konu": "DUNYA / futbol tarihi",
      "soru": "Türkiye’nin 2002 Dünya Kupası’nda iki kez karşılaştığı bir millî takım yaz.",
      "sinirlar": "Türkiye, Brezilya ile grup maçında ve yarı finalde karşılaştı. Diğer rakiplerle birer kez oynadı. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "millî takım",
      "cevap_sayisi": 1,
      "cevaplar": [
        {
          "ad": "Brezilya",
          "ascii_yazim": "Brezilya",
          "ek_yazimlar": [
            "Brazil"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Tek geçerli cevap; yayın kuralı gereği 100 puan.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S47",
            "kayit": "Türkiye, Brezilya ile grup maçında ve yarı finalde karşılaştı. Diğer rakiplerle birer kez oynadı.",
            "cevap": "Brezilya"
          },
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "S47"
      ],
      "benzer_havuz_grubu": "dunya-kupasi-mac",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-48",
      "konu": "EURO2008 / futbol tarihi",
      "soru": "Türkiye’nin EURO 2008 yarı finalinde Almanya’ya gol atan bir oyuncusunu yaz.",
      "sinirlar": "25 Haziran 2008 Almanya 3-2 Türkiye; yalnız Türk takımının golleri. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 2,
      "cevaplar": [
        {
          "ad": "Semih Şentürk",
          "ascii_yazim": "Semih Senturk",
          "ek_yazimlar": [
            "Şentürk"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S48",
            "kayit": "25 Haziran 2008 Almanya 3-2 Türkiye; yalnız Türk takımının golleri.",
            "cevap": "Semih Şentürk"
          },
          "yon": "sol"
        },
        {
          "ad": "Uğur Boral",
          "ascii_yazim": "Ugur Boral",
          "ek_yazimlar": [
            "Boral"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S48",
            "kayit": "25 Haziran 2008 Almanya 3-2 Türkiye; yalnız Türk takımının golleri.",
            "cevap": "Uğur Boral"
          },
          "yon": "sol"
        }
      ],
      "kaynaklar": [
        "S48"
      ],
      "benzer_havuz_grubu": "euro2008-yarifinal",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-49",
      "konu": "GS2000 / futbol tarihi",
      "soru": "2000 UEFA Kupası finalinde seri penaltıyı kaçıran bir Arsenal oyuncusu yaz.",
      "sinirlar": "17 Mayıs 2000 Galatasaray-Arsenal finali. Ray Parlour penaltısını gole çevirdi. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 2,
      "cevaplar": [
        {
          "ad": "Patrick Vieira",
          "ascii_yazim": "Patrick Vieira",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 3/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S49",
            "kayit": "17 Mayıs 2000 Galatasaray-Arsenal finali. Ray Parlour penaltısını gole çevirdi.",
            "cevap": "Patrick Vieira"
          },
          "yon": "sağ"
        },
        {
          "ad": "Davor Šuker",
          "ascii_yazim": "Davor Suker",
          "ek_yazimlar": [
            "Davor Suker",
            "Suker"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Bu soru için editoryal hatırlanma tahmini: 5/5. Oyuncu yanıt oranından ölçülmedi.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S49",
            "kayit": "17 Mayıs 2000 Galatasaray-Arsenal finali. Ray Parlour penaltısını gole çevirdi.",
            "cevap": "Davor Šuker"
          },
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "S49"
      ],
      "benzer_havuz_grubu": "gs2000-final",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    },
    {
      "id": "D57-50",
      "konu": "GS2000 / futbol tarihi",
      "soru": "2000 Süper Kupa finalinde Galatasaray’a karşı Real Madrid’in golünü kim attı?",
      "sinirlar": "25 Ağustos 2000, Real Madrid 1-2 Galatasaray; Raúl penaltıdan attı. Genel son sınır 2025-26 sezonu sonudur. 2026 Dünya Kupası dahil değildir.",
      "cevap_turu": "futbolcu",
      "cevap_sayisi": 1,
      "cevaplar": [
        {
          "ad": "Raúl",
          "ascii_yazim": "Raul",
          "ek_yazimlar": [
            "Raul",
            "Raul Gonzalez"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Tek geçerli cevap; yayın kuralı gereği 100 puan.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "S50",
            "kayit": "25 Ağustos 2000, Real Madrid 1-2 Galatasaray; Raúl penaltıdan attı.",
            "cevap": "Raúl"
          },
          "yon": "sağ"
        }
      ],
      "kaynaklar": [
        "S50"
      ],
      "benzer_havuz_grubu": "gs2000-super",
      "editor_notu": "Nadirlik, düşük güvenli editör tahminidir; ölçülmüş popülerlik değildir.",
      "durum": "Yeni taslak; mevcut soru kimliklerini ve geçmiş yayınları değiştirmez.",
      "alias_kontrolu": {
        "carpisma_sayisi": 0
      }
    }
  ]
}
$pool$::jsonb;
 package_digest text := '62d76c4468f8f858333febbf0ffa76ad3468b85105db5c7f2b5b8ef8db9bd903';
 item jsonb; answer jsonb; version_id uuid; answer_id uuid; source_id uuid; present integer; issues text[];
begin
 perform pg_advisory_xact_lock(903,3);
 if exists(select 1 from doksana_content.research_imports where digest=package_digest) then return; end if;
 -- Boş kuruluma veya daha küçük test havuzlarına içerik ekleme.
 select count(*) into present from doksana_content.questions where key ~ '^D54-[0-9]{2}$';
 if present=0 then return; end if;
 if present<>50 then raise exception 'K57 için önceki 50 soruluk havuzun tamamı gerekli.'; end if;
 if exists(select 1 from doksana_content.questions where key in(select value->>'id' from jsonb_array_elements(document->'sorular'))) then
  raise exception 'K57 soru kimliği başka bir pakette kullanılmış; aktarım iptal edildi.';
 end if;
 perform doksana_content.import_research(document,package_digest);
 update doksana_content.research_imports set file_name='research/soru_havuzu_50_otomatik.json' where digest=package_digest;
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
  if cardinality(issues)>0 then raise exception 'K57 soru koşulları sağlanamadı: % / %',item->>'id',issues; end if;
 end loop;
end;
$automatic_pool$;
commit;
