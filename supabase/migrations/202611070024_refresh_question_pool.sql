begin;
-- K50: 50 sorunun son sürümünden yeni taslaklar oluşturulur. Eski yayın, takvim,
-- cevap/puan, elle girilmiş alias/kısa ad ve hedef yönü korunur; otomatik yayın yok.
-- Kaynak: research/soru_havuzu_50.json (SHA-256: b381aab835853662d2c19f3ba766f9ccba6f89005107444c97e4304f44b75518)
do $refresh$
declare
  document jsonb := $pool${
  "questions": [
    {
      "id": "D50-01",
      "prompt": "Süper Lig’de oynamış bir takım yaz.",
      "scope": "1959 başlangıcından 2025–26 sonuna kadar erkekler ulusal en üst lig. Eski Millî Lig/1. Lig adları dahildir; bugünkü ikinci kademe 1. Lig dahil değildir. Sponsor adları ayrı cevap sayılmaz. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.",
      "kind": "kulüp",
      "sources": [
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
      "added_answers": [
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
        },
        {
          "ad": "Bodrum FK",
          "ascii_yazim": "Bodrum FK",
          "ek_yazimlar": [
            "Bodrumspor",
            "Bodrum"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu koşuldaki yeri daha az hatırlanması beklenen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "L2025",
            "sezon": "2024–25",
            "kaynak_adi": "Bodrum FK",
            "sira": 16,
            "mac": 36,
            "gol": 26,
            "puan": 37
          },
          "yon": "sol"
        }
      ]
    },
    {
      "id": "D50-02",
      "prompt": "Süper Lig’in ilk sezonunda (1959) oynayan bir takım yaz.",
      "scope": "1959 baharındaki Kırmızı ve Beyaz Grup; toplam 16 kulüp. 1959–60 sezonu ayrı tutulur.",
      "kind": "kulüp",
      "sources": [
        "LIG_TARIHI"
      ],
      "added_answers": []
    },
    {
      "id": "D50-03",
      "prompt": "1959–60 ile 1968–69 arasında Süper Lig’de oynayan bir takım yaz.",
      "scope": "1959–60 ile 1968–69, iki sınır dahil. Sezon içinde çekilmiş/ihraç edilmiş katılımcılar dahildir. Bir kulüp bir kez sayılır.",
      "kind": "kulüp",
      "sources": [
        "LIG_TARIHI"
      ],
      "added_answers": []
    },
    {
      "id": "D50-04",
      "prompt": "1969–70 ile 1978–79 arasında Süper Lig’de oynayan bir takım yaz.",
      "scope": "1969–70 ile 1978–79, iki sınır dahil. Sezon içinde çekilmiş/ihraç edilmiş katılımcılar dahildir. Bir kulüp bir kez sayılır.",
      "kind": "kulüp",
      "sources": [
        "LIG_TARIHI"
      ],
      "added_answers": []
    },
    {
      "id": "D50-05",
      "prompt": "1979–80 ile 1988–89 arasında Süper Lig’de oynayan bir takım yaz.",
      "scope": "1979–80 ile 1988–89, iki sınır dahil. Sezon içinde çekilmiş/ihraç edilmiş katılımcılar dahildir. Bir kulüp bir kez sayılır.",
      "kind": "kulüp",
      "sources": [
        "LIG_TARIHI"
      ],
      "added_answers": []
    },
    {
      "id": "D50-06",
      "prompt": "1989–90 ile 1998–99 arasında Süper Lig’de oynayan bir takım yaz.",
      "scope": "1989–90 ile 1998–99, iki sınır dahil. Sezon içinde çekilmiş/ihraç edilmiş katılımcılar dahildir. Bir kulüp bir kez sayılır.",
      "kind": "kulüp",
      "sources": [
        "LIG_TARIHI",
        "L1998",
        "L1999"
      ],
      "added_answers": []
    },
    {
      "id": "D50-07",
      "prompt": "1999–2000 ile 2008–09 arasında Süper Lig’de oynayan bir takım yaz.",
      "scope": "1999–2000 ile 2008–09, iki sınır dahil. Sezon içinde çekilmiş/ihraç edilmiş katılımcılar dahildir. Bir kulüp bir kez sayılır.",
      "kind": "kulüp",
      "sources": [
        "L2000",
        "L2001",
        "L2002",
        "L2003",
        "L2004",
        "L2005",
        "L2006",
        "L2007",
        "L2008",
        "L2009"
      ],
      "added_answers": []
    },
    {
      "id": "D50-08",
      "prompt": "2009–10 ile 2018–19 arasında Süper Lig’de oynayan bir takım yaz.",
      "scope": "2009–10 ile 2018–19, iki sınır dahil. Sezon içinde çekilmiş/ihraç edilmiş katılımcılar dahildir. Bir kulüp bir kez sayılır.",
      "kind": "kulüp",
      "sources": [
        "L2010",
        "L2011",
        "L2012",
        "L2013",
        "L2014",
        "L2015",
        "L2016",
        "L2017",
        "L2018",
        "L2019"
      ],
      "added_answers": []
    },
    {
      "id": "D50-09",
      "prompt": "2019–20 ile 2025–26 arasında Süper Lig’de oynayan bir takım yaz.",
      "scope": "2019–20 ile 2025–26, iki sınır dahil. Sezon içinde çekilmiş/ihraç edilmiş katılımcılar dahildir. Bir kulüp bir kez sayılır. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.",
      "kind": "kulüp",
      "sources": [
        "L2020",
        "L2021",
        "L2022",
        "L2023",
        "L2024",
        "L2025",
        "L2026"
      ],
      "added_answers": [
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
        },
        {
          "ad": "Bodrum FK",
          "ascii_yazim": "Bodrum FK",
          "ek_yazimlar": [
            "Bodrumspor",
            "Bodrum"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu koşuldaki yeri daha az hatırlanması beklenen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "L2025",
            "sezon": "2024–25",
            "kaynak_adi": "Bodrum FK",
            "sira": 16,
            "mac": 36,
            "gol": 26,
            "puan": 37
          },
          "yon": "sol"
        },
        {
          "ad": "Kocaelispor",
          "ascii_yazim": "Kocaelispor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli lig takipçisinin tanıyacağı; ilk büyük kulüplerden sonra gelmesi beklenen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "L2026",
            "sezon": "2025–26",
            "kaynak_adi": "Kocaelispor (İzmit)",
            "sira": 10,
            "mac": 34,
            "gol": 26,
            "puan": 37
          },
          "yon": "sol"
        }
      ]
    },
    {
      "id": "D50-10",
      "prompt": "Süper Lig’de en az 10 sezon oynayan bir takım yaz.",
      "scope": "1959 tek sezon sayılır; grup/şampiyonluk aşamaları ek sezon oluşturmaz. 2009–10 Ankaraspor ve 2022–23 deprem nedeniyle çekilen kulüpler sezon katılımcısı sayılır. Kulüp ad değişimleri tekilleştirilir. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.",
      "kind": "kulüp",
      "sources": [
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
      "added_answers": [
        {
          "ad": "Alanyaspor",
          "ascii_yazim": "Alanyaspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli lig takipçisinin tanıyacağı; ilk büyük kulüplerden sonra gelmesi beklenen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "L2017",
            "sezon": "2016–17",
            "kaynak_adi": "Alanyaspor",
            "sira": 12,
            "mac": 34,
            "gol": 54,
            "puan": 40,
            "toplam_sezon": 10,
            "sezon_bitis_yillari": [
              2017,
              2018,
              2019,
              2020,
              2021,
              2022,
              2023,
              2024,
              2025,
              2026
            ]
          },
          "yon": "sağ"
        }
      ]
    },
    {
      "id": "D50-11",
      "prompt": "Süper Lig’de en az 20 sezon oynayan bir takım yaz.",
      "scope": "1959 tek sezon sayılır; grup/şampiyonluk aşamaları ek sezon oluşturmaz. 2009–10 Ankaraspor ve 2022–23 deprem nedeniyle çekilen kulüpler sezon katılımcısı sayılır. Kulüp ad değişimleri tekilleştirilir. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.",
      "kind": "kulüp",
      "sources": [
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
      "added_answers": []
    },
    {
      "id": "D50-12",
      "prompt": "Süper Lig’i ilk 3’te bitiren bir takım yaz.",
      "scope": "Sezon sonu sırası esas. 1959 iki gruplu ilk sezon dahil değil. 1962–63 şampiyonluk grubu nihai sıralaması esas; ilk grup sıralaması değil. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.",
      "kind": "kulüp",
      "sources": [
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
      "added_answers": []
    },
    {
      "id": "D50-13",
      "prompt": "Süper Lig’i ilk 4’te bitiren bir takım yaz.",
      "scope": "Sezon sonu sırası esas. 1959 iki gruplu ilk sezon dahil değil. 1962–63 şampiyonluk grubu nihai sıralaması esas; ilk grup sıralaması değil. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.",
      "kind": "kulüp",
      "sources": [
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
      "added_answers": []
    },
    {
      "id": "D50-14",
      "prompt": "1979–80 ile 1998–99 arasında Süper Lig’i ilk 5’te bitiren bir takım yaz.",
      "scope": "1979–80 ile 1998–99, iki sınır dahil; nihai lig tablosu.",
      "kind": "kulüp",
      "sources": [
        "LIG_TARIHI",
        "L1998",
        "L1999"
      ],
      "added_answers": []
    },
    {
      "id": "D50-15",
      "prompt": "1999–2000 ile 2025–26 arasında Süper Lig’i ilk 5’te bitiren bir takım yaz.",
      "scope": "1999–2000 ile 2025–26, iki sınır dahil; nihai lig tablosu. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.",
      "kind": "kulüp",
      "sources": [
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
      "added_answers": [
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
            "kaynak": "L2025",
            "sezon": "2024–25",
            "kaynak_adi": "Samsunspor",
            "sira": 3,
            "mac": 36,
            "gol": 55,
            "puan": 64
          },
          "yon": "sol"
        }
      ]
    },
    {
      "id": "D50-16",
      "prompt": "1959–60 ile 1998–99 arasında Süper Lig’den düşen bir takım yaz.",
      "scope": "1959–60 ile 1998–99, iki sınır dahil; RSSSF tablosunda Relegated olarak işaretlenen sezonlar. 1959–60 yükselme ligine giden ama üst ligde kalan takım düşmüş sayılmaz. 2019–20 düşmenin kaldırılması ve 2022–23 deprem çekilmeleri düşme sayılmaz.",
      "kind": "kulüp",
      "sources": [
        "LIG_TARIHI",
        "L1998",
        "L1999"
      ],
      "added_answers": []
    },
    {
      "id": "D50-17",
      "prompt": "1959–60 ile 1998–99 arasında Süper Lig’e yükselen bir takım yaz.",
      "scope": "1959–60 ile 1998–99, iki sınır dahil. Bir önceki sezon üst ligde bulunmayıp bu sezon katılanlar: ilk katılım veya geri dönüş; alt lig şampiyonluğu kazanmış olma şartı yok. Yükselme: bir önceki sezon Süper Lig’de olmayan takımın lige katılması; ilk katılım ve geri dönüş dahil.",
      "kind": "kulüp",
      "sources": [
        "LIG_TARIHI",
        "L1998",
        "L1999"
      ],
      "added_answers": []
    },
    {
      "id": "D50-18",
      "prompt": "1999–2000 ile 2025–26 arasında Süper Lig’den düşen bir takım yaz.",
      "scope": "1999–2000 ile 2025–26, iki sınır dahil; RSSSF tablosunda Relegated olarak işaretlenen sezonlar. 1959–60 yükselme ligine giden ama üst ligde kalan takım düşmüş sayılmaz. 2019–20 düşmenin kaldırılması ve 2022–23 deprem çekilmeleri düşme sayılmaz. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.",
      "kind": "kulüp",
      "sources": [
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
      "added_answers": [
        {
          "ad": "Bodrum FK",
          "ascii_yazim": "Bodrum FK",
          "ek_yazimlar": [
            "Bodrumspor",
            "Bodrum"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu koşuldaki yeri daha az hatırlanması beklenen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "L2025",
            "sezon": "2024–25",
            "kaynak_adi": "Bodrum FK",
            "sira": 16,
            "mac": 36,
            "gol": 26,
            "puan": 37
          },
          "yon": "sol"
        },
        {
          "ad": "Hatayspor",
          "ascii_yazim": "Hatayspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli lig takipçisinin tanıyacağı; ilk büyük kulüplerden sonra gelmesi beklenen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "L2025",
            "sezon": "2024–25",
            "kaynak_adi": "Hatayspor",
            "sira": 18,
            "mac": 36,
            "gol": 47,
            "puan": 26
          },
          "yon": "sağ"
        },
        {
          "ad": "Adana Demirspor",
          "ascii_yazim": "Adana Demirspor",
          "ek_yazimlar": [],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Yakın dönem Süper Lig görünürlüğü veya belirgin başarısı nedeniyle kolay hatırlanması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "L2025",
            "sezon": "2024–25",
            "kaynak_adi": "Adana Demirspor",
            "sira": 19,
            "mac": 36,
            "gol": 34,
            "puan": 2
          },
          "yon": "sol"
        }
      ]
    },
    {
      "id": "D50-19",
      "prompt": "1999–2000 ile 2025–26 arasında Süper Lig’e yükselen bir takım yaz.",
      "scope": "1999–2000 ile 2025–26, iki sınır dahil. Bir önceki sezon üst ligde bulunmayıp bu sezon katılanlar: ilk katılım veya geri dönüş; alt lig şampiyonluğu kazanmış olma şartı yok. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir. Yükselme: bir önceki sezon Süper Lig’de olmayan takımın lige katılması; ilk katılım ve geri dönüş dahil.",
      "kind": "kulüp",
      "sources": [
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
      "added_answers": [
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
        },
        {
          "ad": "Bodrum FK",
          "ascii_yazim": "Bodrum FK",
          "ek_yazimlar": [
            "Bodrumspor",
            "Bodrum"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu koşuldaki yeri daha az hatırlanması beklenen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "L2025",
            "sezon": "2024–25",
            "kaynak_adi": "Bodrum FK",
            "sira": 16,
            "mac": 36,
            "gol": 26,
            "puan": 37
          },
          "yon": "sol"
        }
      ]
    },
    {
      "id": "D50-20",
      "prompt": "Süper Lig’de oynayıp hiç şampiyon olamayan bir takım yaz.",
      "scope": "1959–2025/26 Süper Lig unvanı; 1959 öncesi turnuvalardaki unvanlar bu sorunun ölçütü değildir. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.",
      "kind": "kulüp",
      "sources": [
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
      "added_answers": [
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
        },
        {
          "ad": "Bodrum FK",
          "ascii_yazim": "Bodrum FK",
          "ek_yazimlar": [
            "Bodrumspor",
            "Bodrum"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu koşuldaki yeri daha az hatırlanması beklenen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "L2025",
            "sezon": "2024–25",
            "kaynak_adi": "Bodrum FK",
            "sira": 16,
            "mac": 36,
            "gol": 26,
            "puan": 37
          },
          "yon": "sol"
        }
      ]
    },
    {
      "id": "D50-21",
      "prompt": "1963–64’ten bu yana bir Süper Lig sezonunda en az 50 gol atan bir takım yaz.",
      "scope": "Tek sezon lig tablosundaki toplam gol; hükmen sonuçlar tablodaki gibi dahildir. Kupa/Avrupa golleri eklenmez. Çok aşamalı 1962–63 dışarıda. 2011–12 için 34 haftalık normal sezon tablosu esas. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.",
      "kind": "kulüp",
      "sources": [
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
      "added_answers": [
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
      ]
    },
    {
      "id": "D50-22",
      "prompt": "1963–64’ten bu yana bir Süper Lig sezonunda en az 60 gol atan bir takım yaz.",
      "scope": "Tek sezon lig tablosundaki toplam gol; hükmen sonuçlar tablodaki gibi dahildir. Kupa/Avrupa golleri eklenmez. Çok aşamalı 1962–63 dışarıda. 2011–12 için 34 haftalık normal sezon tablosu esas. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.",
      "kind": "kulüp",
      "sources": [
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
      "added_answers": []
    },
    {
      "id": "D50-23",
      "prompt": "Üç puanlı dönemde bir Süper Lig sezonunda en az 50 puan alan bir takım yaz.",
      "scope": "Üç puanlı dönem; ceza sonrası resmî tablo puanı. 2011–12 34 haftalık normal sezon; play-off puanları dahil değil. Eski RSSSF tablolarında P/3P çift sütununda 3P esas. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.",
      "kind": "kulüp",
      "sources": [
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
      "added_answers": [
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
      ]
    },
    {
      "id": "D50-24",
      "prompt": "Üç puanlı dönemde bir Süper Lig sezonunda en az 60 puan alan bir takım yaz.",
      "scope": "Üç puanlı dönem; ceza sonrası resmî tablo puanı. 2011–12 34 haftalık normal sezon; play-off puanları dahil değil. Eski RSSSF tablolarında P/3P çift sütununda 3P esas. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.",
      "kind": "kulüp",
      "sources": [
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
      "added_answers": []
    },
    {
      "id": "D50-25",
      "prompt": "Hem 1989–90 ile 1998–99 hem de 2009–10 ile 2018–19 arasında Süper Lig’de oynayan bir takım yaz.",
      "scope": "Her iki kapalı aralıkta en az bir sezon; aradaki yıllarda kesintisiz katılım şartı yok.",
      "kind": "kulüp",
      "sources": [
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
        "L2024"
      ],
      "added_answers": []
    },
    {
      "id": "D50-26",
      "prompt": "Süper Lig’e ilk kez 1989–90 veya sonrasında katılan bir takım yaz.",
      "scope": "1959–1988/89 üst lig tablolarında bulunmayan, 1989/90–2025/26 tablolarında bulunan kulüpler. Eski/yeni Erzurum ve Hacettepe kulüpleri ayrı. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.",
      "kind": "kulüp",
      "sources": [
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
      "added_answers": [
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
        },
        {
          "ad": "Bodrum FK",
          "ascii_yazim": "Bodrum FK",
          "ek_yazimlar": [
            "Bodrumspor",
            "Bodrum"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu koşuldaki yeri daha az hatırlanması beklenen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "L2025",
            "sezon": "2024–25",
            "kaynak_adi": "Bodrum FK",
            "sira": 16,
            "mac": 36,
            "gol": 26,
            "puan": 37
          },
          "yon": "sol"
        }
      ]
    },
    {
      "id": "D50-27",
      "prompt": "Süper Lig’de oynayan bir İstanbul takımı yaz.",
      "scope": "Kulübün İstanbul temsilcisi olduğu katılımlar; sponsorlar ve ilçe adları ayrıca takım sayılmaz. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.",
      "kind": "kulüp",
      "sources": [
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
      "added_answers": [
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
      ]
    },
    {
      "id": "D50-28",
      "prompt": "Süper Lig’de oynayan, İstanbul dışından bir takım yaz.",
      "scope": "Kulübün tarihsel lig tablosunda temsil ettiği şehir esas; İstanbul kulüplerinin geçici tarafsız saha maçları dahil değil. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.",
      "kind": "kulüp",
      "sources": [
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
      "added_answers": [
        {
          "ad": "Bodrum FK",
          "ascii_yazim": "Bodrum FK",
          "ek_yazimlar": [
            "Bodrumspor",
            "Bodrum"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu koşuldaki yeri daha az hatırlanması beklenen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "L2025",
            "sezon": "2024–25",
            "kaynak_adi": "Bodrum FK",
            "sira": 16,
            "mac": 36,
            "gol": 26,
            "puan": 37
          },
          "yon": "sol"
        }
      ]
    },
    {
      "id": "D50-29",
      "prompt": "1999–2000 sezonunda Süper Lig’de oynayan bir takım yaz.",
      "scope": "Sezonun tüm üst lig katılımcıları. 2009–10 Ankaraspor: sezon içi ihraç ve iptal edilen maçlara rağmen katılımcı kulüp dahil.",
      "kind": "kulüp",
      "sources": [
        "L2000"
      ],
      "added_answers": []
    },
    {
      "id": "D50-30",
      "prompt": "2009–10 sezonunda Süper Lig’de oynayan bir takım yaz.",
      "scope": "Sezonun tüm üst lig katılımcıları. 2009–10 Ankaraspor: sezon içi ihraç ve iptal edilen maçlara rağmen katılımcı kulüp dahil.",
      "kind": "kulüp",
      "sources": [
        "L2010"
      ],
      "added_answers": []
    },
    {
      "id": "D50-31",
      "prompt": "2023–24 sezonunda Süper Lig’de oynayan bir takım yaz.",
      "scope": "Sezonun tüm üst lig katılımcıları. 2009–10 Ankaraspor: sezon içi ihraç ve iptal edilen maçlara rağmen katılımcı kulüp dahil.",
      "kind": "kulüp",
      "sources": [
        "L2024"
      ],
      "added_answers": []
    },
    {
      "id": "D50-32",
      "prompt": "2020–21 sezonunda Süper Lig’de oynayan bir takım yaz.",
      "scope": "2020–21 sezonunun 21 üst lig katılımcısı; 2019–20 düşmenin kaldırılmasının ardından oynanan sezon.",
      "kind": "kulüp",
      "sources": [
        "L2021"
      ],
      "added_answers": []
    },
    {
      "id": "D50-33",
      "prompt": "Galatasaray’ın Şampiyonlar Ligi’nde karşılaştığı bir takım yaz.",
      "scope": "Şampiyon Kulüpler Kupası eski adı dahil; eleme, grup/lig ve eleme aşaması maçları. 1955–56–2025–26; UEFA Kupası, Kupa Galipleri Kupası ve Süper Kupa hariç.",
      "kind": "kulüp",
      "sources": [
        "GS_AVRUPA"
      ],
      "added_answers": [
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
      ]
    },
    {
      "id": "D50-34",
      "prompt": "Galatasaray’ın UEFA Kupası veya Avrupa Ligi’nde karşılaştığı bir takım yaz.",
      "scope": "1975–76–2025–26 UEFA Kupası/Avrupa Ligi; elemeler dahil. Şampiyonlar Ligi, Kupa Galipleri Kupası ve Süper Kupa hariç.",
      "kind": "kulüp",
      "sources": [
        "GS_AVRUPA"
      ],
      "added_answers": [
        {
          "ad": "OFK Belgrad",
          "ascii_yazim": "OFK Belgrad",
          "ek_yazimlar": [
            "OFK Beograd"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Eski/kısa katılımı veya bu bağlamdaki az hatırlanan yeri nedeniyle en zor grupta.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2010,
            "kupa": "UEFA",
            "kaynak_rakip": "OFK Belgrad"
          },
          "yon": "sol"
        },
        {
          "ad": "Karpaty Lviv",
          "ascii_yazim": "Karpaty Lviv",
          "ek_yazimlar": [
            "Karpaty"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Eski/kısa katılımı veya bu bağlamdaki az hatırlanan yeri nedeniyle en zor grupta.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2010,
            "kupa": "UEFA",
            "kaynak_rakip": "Karpaty Lviv"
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
          "nadirlik_gerekcesi": "Yakın dönem futbol takipçisinin kolay hatırlaması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2015,
            "kupa": "UEFA",
            "kaynak_rakip": "Lazio"
          },
          "yon": "sağ"
        },
        {
          "ad": "Östersunds",
          "ascii_yazim": "Ostersunds",
          "ek_yazimlar": [
            "Ostersunds",
            "Östersunds FK"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu koşuldaki yeri daha az hatırlanması beklenen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2017,
            "kupa": "UEFA",
            "kaynak_rakip": "Östersunds"
          },
          "yon": "sağ"
        },
        {
          "ad": "Neftçi Bakü",
          "ascii_yazim": "Neftci Baku",
          "ek_yazimlar": [
            "Neftci Baku",
            "Neftçi"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu koşuldaki yeri daha az hatırlanması beklenen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2020,
            "kupa": "UEFA",
            "kaynak_rakip": "Neftçi Bakü"
          },
          "yon": "sağ"
        },
        {
          "ad": "Hajduk Split",
          "ascii_yazim": "Hajduk Split",
          "ek_yazimlar": [
            "Hajduk"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlaması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2020,
            "kupa": "UEFA",
            "kaynak_rakip": "Hajduk Split"
          },
          "yon": "sol"
        },
        {
          "ad": "Rangers",
          "ascii_yazim": "Rangers",
          "ek_yazimlar": [
            "Glasgow Rangers"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Yakın dönem futbol takipçisinin kolay hatırlaması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2020,
            "kupa": "UEFA",
            "kaynak_rakip": "Rangers"
          },
          "yon": "sol"
        },
        {
          "ad": "St. Johnstone",
          "ascii_yazim": "St. Johnstone",
          "ek_yazimlar": [
            "Saint Johnstone"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Eski/kısa katılımı veya bu bağlamdaki az hatırlanan yeri nedeniyle en zor grupta.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2021,
            "kupa": "UEFA",
            "kaynak_rakip": "St. Johnstone"
          },
          "yon": "sağ"
        },
        {
          "ad": "Randers",
          "ascii_yazim": "Randers",
          "ek_yazimlar": [
            "Randers FC"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Eski/kısa katılımı veya bu bağlamdaki az hatırlanan yeri nedeniyle en zor grupta.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2021,
            "kupa": "UEFA",
            "kaynak_rakip": "Randers"
          },
          "yon": "sağ"
        },
        {
          "ad": "Marsilya",
          "ascii_yazim": "Marsilya",
          "ek_yazimlar": [
            "Marseille",
            "Olympique Marseille"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Yakın dönem futbol takipçisinin kolay hatırlaması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2021,
            "kupa": "UEFA",
            "kaynak_rakip": "Marsilya"
          },
          "yon": "sağ"
        },
        {
          "ad": "Lokomotiv Moskova",
          "ascii_yazim": "Lokomotiv Moskova",
          "ek_yazimlar": [
            "Lokomotiv Moscow",
            "Lokomotif Moskova"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlaması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2021,
            "kupa": "UEFA",
            "kaynak_rakip": "Lokomotiv Moskova"
          },
          "yon": "sağ"
        },
        {
          "ad": "Barcelona",
          "ascii_yazim": "Barcelona",
          "ek_yazimlar": [
            "FC Barcelona",
            "Barça"
          ],
          "nadirlik_kademesi": 1,
          "puan": 20,
          "nadirlik_gerekcesi": "Yakın dönemde çok görünür; bu soruda ilk akla gelmesi bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2021,
            "kupa": "UEFA",
            "kaynak_rakip": "Barcelona"
          },
          "yon": "sağ"
        },
        {
          "ad": "PAOK",
          "ascii_yazim": "PAOK",
          "ek_yazimlar": [
            "PAOK Thessaloniki"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlaması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2024,
            "kupa": "UEFA",
            "kaynak_rakip": "PAOK"
          },
          "yon": "sağ"
        },
        {
          "ad": "RFS",
          "ascii_yazim": "RFS",
          "ek_yazimlar": [
            "FK RFS",
            "Rigas Futbola Skola"
          ],
          "nadirlik_kademesi": 5,
          "puan": 100,
          "nadirlik_gerekcesi": "Eski/kısa katılımı veya bu bağlamdaki az hatırlanan yeri nedeniyle en zor grupta.",
          "nadirlik_guveni": "düşük",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2024,
            "kupa": "UEFA",
            "kaynak_rakip": "RFS"
          },
          "yon": "sol"
        },
        {
          "ad": "Elfsborg",
          "ascii_yazim": "Elfsborg",
          "ek_yazimlar": [
            "IF Elfsborg"
          ],
          "nadirlik_kademesi": 4,
          "puan": 80,
          "nadirlik_gerekcesi": "Bu koşuldaki yeri daha az hatırlanması beklenen cevap.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2024,
            "kupa": "UEFA",
            "kaynak_rakip": "Elfsborg"
          },
          "yon": "sağ"
        },
        {
          "ad": "Tottenham",
          "ascii_yazim": "Tottenham",
          "ek_yazimlar": [
            "Tottenham Hotspur",
            "Spurs"
          ],
          "nadirlik_kademesi": 2,
          "puan": 40,
          "nadirlik_gerekcesi": "Yakın dönem futbol takipçisinin kolay hatırlaması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2024,
            "kupa": "UEFA",
            "kaynak_rakip": "Tottenham"
          },
          "yon": "sağ"
        },
        {
          "ad": "AZ Alkmaar",
          "ascii_yazim": "AZ Alkmaar",
          "ek_yazimlar": [
            "AZ"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlaması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2024,
            "kupa": "UEFA",
            "kaynak_rakip": "AZ Alkmaar"
          },
          "yon": "sol"
        },
        {
          "ad": "Malmö",
          "ascii_yazim": "Malmo",
          "ek_yazimlar": [
            "Malmo",
            "Malmö FF"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlaması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2024,
            "kupa": "UEFA",
            "kaynak_rakip": "Malmö"
          },
          "yon": "sağ"
        },
        {
          "ad": "Dinamo Kiev",
          "ascii_yazim": "Dinamo Kiev",
          "ek_yazimlar": [
            "Dynamo Kyiv",
            "Dynamo Kiev",
            "Dinamo Kyiv"
          ],
          "nadirlik_kademesi": 3,
          "puan": 60,
          "nadirlik_gerekcesi": "Düzenli futbol takipçisinin hatırlaması bekleniyor.",
          "nadirlik_guveni": "orta",
          "olculmus_populerlik": null,
          "kanit": {
            "kaynak": "GS_AVRUPA",
            "sezon_baslangic": 2024,
            "kupa": "UEFA",
            "kaynak_rakip": "Dinamo Kiev"
          },
          "yon": "sol"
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
            "sezon_baslangic": 2024,
            "kupa": "UEFA",
            "kaynak_rakip": "Ajax"
          },
          "yon": "sağ"
        }
      ]
    },
    {
      "id": "D50-35",
      "prompt": "2000–01 ile 2009–10 arasında Galatasaray’ın Avrupa’da karşılaştığı bir takım yaz.",
      "scope": "İki sezon sınırı dahil; Şampiyonlar Ligi ve UEFA Kupası/Avrupa Ligi elemeleri dahil. Ağustos 2000 UEFA Süper Kupa Real Madrid karşılaşması bu kümede ayrıca dahildir; maç kanıtı kulüp sayfasında 1999–2000 başlığı altında yer alır.",
      "kind": "kulüp",
      "sources": [
        "GS_AVRUPA"
      ],
      "added_answers": []
    },
    {
      "id": "D50-36",
      "prompt": "Avrupa Şampiyonası finallerinde Türkiye adına gol atan bir futbolcu yaz.",
      "scope": "Yalnız final turnuvaları; elemeler, seri penaltılar ve kendi kalesine goller hariç. Kesim EURO 2024 final turnuvası sonu.",
      "kind": "futbolcu",
      "sources": [
        "UEFA_EURO"
      ],
      "added_answers": []
    },
    {
      "id": "D50-37",
      "prompt": "Türkiye’nin EURO 2008 kadrosundan bir futbolcu yaz.",
      "scope": "Turnuva öncesindeki son 23 kişilik kadro; geniş aday kadro değil. Maçta süre alma şartı yok.",
      "kind": "futbolcu",
      "sources": [
        "TFF_08_SQUAD"
      ],
      "added_answers": []
    },
    {
      "id": "D50-38",
      "prompt": "Türkiye’nin EURO 2016 kadrosundan bir futbolcu yaz.",
      "scope": "Son turnuva listesi; geniş aday kadro değil. Maçta süre alma şartı yok.",
      "kind": "futbolcu",
      "sources": [
        "TFF_16_SQUAD"
      ],
      "added_answers": []
    },
    {
      "id": "D50-39",
      "prompt": "Türkiye’nin EURO 2020 kadrosundan bir futbolcu yaz.",
      "scope": "2021’de oynanan EURO 2020. Nihai 26 kişilik liste; süre alma şartı yok.",
      "kind": "futbolcu",
      "sources": [
        "TFF_20_SQUAD"
      ],
      "added_answers": []
    },
    {
      "id": "D50-40",
      "prompt": "Türkiye’nin EURO 2024 kadrosundan bir futbolcu yaz.",
      "scope": "Nihai turnuva listesi; ön aday listesi değil. Süre alma şartı yok.",
      "kind": "futbolcu",
      "sources": [
        "TFF_24_SQUAD",
        "TFF_CZE24"
      ],
      "added_answers": []
    },
    {
      "id": "D50-41",
      "prompt": "Türkiye’nin 2002 Dünya Kupası kadrosundan bir futbolcu yaz.",
      "scope": "Yalnız 2002 final turnuvasının forma numaralı nihai listesi; teknik ekip, eleme/aday kadro ve ek sezon kayıtları hariç.",
      "kind": "futbolcu",
      "sources": [
        "DFB_02"
      ],
      "added_answers": []
    },
    {
      "id": "D50-42",
      "prompt": "Türkiye’nin EURO 1996 kadrosundan bir futbolcu yaz.",
      "scope": "Nihai 22 kişilik turnuva kadrosu. Aday kadro veya maçta süre alma şartı yok.",
      "kind": "futbolcu",
      "sources": [
        "EURO1996"
      ],
      "added_answers": []
    },
    {
      "id": "D50-43",
      "prompt": "Türkiye’nin EURO 2000 kadrosundan bir futbolcu yaz.",
      "scope": "Nihai 22 kişilik turnuva kadrosu. Aday kadro veya maçta süre alma şartı yok.",
      "kind": "futbolcu",
      "sources": [
        "EURO2000"
      ],
      "added_answers": []
    },
    {
      "id": "D50-44",
      "prompt": "Galatasaray’ın Eylül 2013’teki Şampiyonlar Ligi kadrosundan bir futbolcu yaz.",
      "scope": "Kulübün o tarihte bildirdiği 25 kişi; 2013–14 kış güncellemesi veya sezon boyunca süre alanlar listesi değil.",
      "kind": "futbolcu",
      "sources": [
        "GS2013"
      ],
      "added_answers": []
    },
    {
      "id": "D50-45",
      "prompt": "Süper Lig’de gol kralı olan bir futbolcu yaz.",
      "scope": "1959–2025/26, tüm dönem; ortak gol kralları dahil. Erkekler ulusal üst lig; kupa/Avrupa golleri ve 1959 öncesi turnuvalar dışarıda. Aynı kişi tek cevap. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.",
      "kind": "futbolcu",
      "sources": [
        "TFF_LIG",
        "KRALLAR"
      ],
      "added_answers": [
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
      ]
    },
    {
      "id": "D50-46",
      "prompt": "1959 ile 1999–2000 arasında Süper Lig’de gol kralı olan bir futbolcu yaz.",
      "scope": "1959–1999/2000 dahil. Erkekler ulusal üst lig; kupa/Avrupa golleri ve 1959 öncesi turnuvalar dışarıda. Aynı kişi tek cevap.",
      "kind": "futbolcu",
      "sources": [
        "TFF_LIG",
        "KRALLAR"
      ],
      "added_answers": []
    },
    {
      "id": "D50-47",
      "prompt": "2000–01 ile 2025–26 arasında Süper Lig’de gol kralı olan bir futbolcu yaz.",
      "scope": "2000/01–2025/26 dahil. Eski havuzdaki 10 yıllık Q02/Q03 genişletildi; 10 ve 9 cevaplı eski sorular ayrı taşınmadı. Erkekler ulusal üst lig; kupa/Avrupa golleri ve 1959 öncesi turnuvalar dışarıda. Aynı kişi tek cevap. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.",
      "kind": "futbolcu",
      "sources": [
        "TFF_LIG",
        "KRALLAR"
      ],
      "added_answers": [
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
      ]
    },
    {
      "id": "D50-48",
      "prompt": "1980–81 ile 2025–26 arasında Süper Lig’de gol kralı olan bir futbolcu yaz.",
      "scope": "1980/81–2025/26 dahil. Erkekler ulusal üst lig; kupa/Avrupa golleri ve 1959 öncesi turnuvalar dışarıda. Aynı kişi tek cevap. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.",
      "kind": "futbolcu",
      "sources": [
        "TFF_LIG",
        "KRALLAR"
      ],
      "added_answers": [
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
      ]
    },
    {
      "id": "D50-49",
      "prompt": "En az 20 golle Süper Lig gol kralı olan bir futbolcu yaz.",
      "scope": "Yalnız gol kralı olduğu sezonun toplamı en az 20. Gol kralı olmadan 20 atanlar dahil değil. 1959–2025/26. Erkekler ulusal üst lig; kupa/Avrupa golleri ve 1959 öncesi turnuvalar dışarıda. Aynı kişi tek cevap. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.",
      "kind": "futbolcu",
      "sources": [
        "TFF_LIG",
        "KRALLAR"
      ],
      "added_answers": [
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
      ]
    },
    {
      "id": "D50-50",
      "prompt": "En az 25 golle Süper Lig gol kralı olan bir futbolcu yaz.",
      "scope": "Yalnız gol kralı olduğu sezonun toplamı en az 25. Gol kralı olmadan 25 atanlar dahil değil. 1959–2025/26. Erkekler ulusal üst lig; kupa/Avrupa golleri ve 1959 öncesi turnuvalar dışarıda. Aynı kişi tek cevap. Genel son sınır 2025–26 sezonu sonudur; 2026–27 dahil değildir.",
      "kind": "futbolcu",
      "sources": [
        "TFF_LIG",
        "KRALLAR"
      ],
      "added_answers": [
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
        }
      ]
    }
  ],
  "sources": {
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
    "GS_AVRUPA": {
      "ad": "Galatasaray — Avrupa Kupalarında Galatasaray",
      "url": "https://www.galatasaray.org/s/avrupa-kupalarinda-galatasaray/26",
      "tur": "Birincil: kulüp",
      "kontrol_tarihi": "2026-11-07",
      "inceleme_notu": "Soru dönemi ve kupası ayrı filtrelenir. 2025–26 dahil, 2026–27 dışarıda. Kaynaktaki tarih/tur yazım hataları sonuç istatistiği olarak kullanılmaz. Şampiyon Kulüpler Kupası/Şampiyonlar Ligi, UEFA Kupası/Avrupa Ligi ve Süper Kupa ayrı tutulur."
    },
    "UEFA_EURO": {
      "ad": "UEFA — Türkiye Avrupa Şampiyonası kayıtları",
      "url": "https://www.uefa.com/news/0253-0d8226a55a87-32099f64e213-1000--uefa-european-championship-records-turkey/",
      "tur": "Birincil: federasyon / organizatör / kulüp",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "EURO katılımları ve golcüler listesi 2024 finalleri sonuna kadar filtrelendi. Başka istatistikler bu sorular için kullanılmadı."
    },
    "TFF_08_SQUAD": {
      "ad": "TFF — EURO 2008 nihai kadro",
      "url": "https://www.tff.org/default.aspx?ftxtID=4190&pageID=715",
      "tur": "Birincil: federasyon / organizatör / kulüp",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "23 kişilik son kadro; daha önceki geniş aday liste kullanılmadı."
    },
    "TFF_16_SQUAD": {
      "ad": "TFF — EURO 2016 nihai kadro",
      "url": "https://www.tff.org/default.aspx?ftxtID=25232&pageID=202",
      "tur": "Birincil: federasyon / organizatör / kulüp",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "23 kişilik nihai turnuva listesi."
    },
    "TFF_20_SQUAD": {
      "ad": "TFF — EURO 2020 nihai kadro",
      "url": "https://www.tff.org/Default.aspx?ftxtId=35271&pageId=200",
      "tur": "Birincil: federasyon / organizatör / kulüp",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "2021 yılında oynanan EURO 2020 için 26 kişilik nihai liste."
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
    "DFB_02": {
      "ad": "DFB — Türkiye, 2002 Dünya Kupası kadrosu ve maçları",
      "url": "https://datencenter.dfb.de/en/competitions/fifa-world-cup/seasons/2002-in-japan-south-korea/teams/tuerkiye?datacenter_name=data-center",
      "tur": "Birincil: federasyon / organizatör / kulüp",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Kadro için yalnız 1–23 forma numaralı satırlar alındı. Numarasız ek sezon kayıtları ve teknik ekip dışlandı. Rakipler için turnuva maç programı kullanıldı."
    },
    "EURO1996": {
      "ad": "11v11 — Türkiye EURO1996 nihai kadrosu",
      "url": "https://www.11v11.com/competitions/uefa-european-championship/1996/squads/turkey/",
      "tur": "İkincil: futbol kayıt arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Forma numaralı 22 kişi. İsim yazımları Türkçe kanonik biçime getirildi; EURO 2000 Mustafa İzzet = Muzzy Izzet, Osman Ozkolylu = Osman Özköylü."
    },
    "EURO2000": {
      "ad": "11v11 — Türkiye EURO2000 nihai kadrosu",
      "url": "https://www.11v11.com/competitions/uefa-european-championship/2000/squads/turkey/",
      "tur": "İkincil: futbol kayıt arşivi",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "Forma numaralı 22 kişi. İsim yazımları Türkçe kanonik biçime getirildi; EURO 2000 Mustafa İzzet = Muzzy Izzet, Osman Ozkolylu = Osman Özköylü."
    },
    "GS2013": {
      "ad": "Galatasaray — 3 Eylül 2013 UEFA listesi",
      "url": "https://www.galatasaray.org/haber/futbol/sampiyonlar-ligi/uefa-sampiyonlar-ligi-kadrosu-belli-oldu/6765",
      "tur": "Birincil: kulüp",
      "kontrol_tarihi": "2026-11-06",
      "inceleme_notu": "3 Eylül 2013 tarihli 25 kişilik bildirim; kış transferi sonrası liste değil. Haberdeki Emmmanuel yazımı Emmanuel; Aurelion yazımı Aurélien olarak düzeltildi."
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
    }
  }
}$pool$::jsonb;
  package_digest text := 'b381aab835853662d2c19f3ba766f9ccba6f89005107444c97e4304f44b75518';
  item jsonb; answer jsonb; evidence jsonb; source_code text; alias_value text;
  source_id uuid; version_id uuid; entity_key uuid; answer_key uuid; evidence_key uuid;
  present integer; issues text[];
begin
  perform pg_advisory_xact_lock(903,3);
  if exists(select 1 from doksana_content.research_imports r where r.digest=package_digest) then return; end if;
  select count(*) into present from doksana_content.questions q
    where q.key in(select v->>'id' from jsonb_array_elements(document->'questions') v);
  -- Boş/yeni kurulumda 50 soruluk havuz henüz aktarılmamış olabilir.
  if present=0 then return; end if;
  if present<>50 then raise exception 'K50 için 50 soruluk havuzun tamamı gerekli.'; end if;
  insert into doksana_content.research_imports(digest,file_name,researched_on)
    values(package_digest,'research/soru_havuzu_50.json','2026-11-07');
  for item in select value from jsonb_array_elements(document->'questions') loop
    perform 1 from doksana_content.questions where key=item->>'id' for update;
    select id into source_id from doksana_content.question_versions
      where question_key=item->>'id' order by revision desc limit 1 for update;
    if source_id is null then raise exception 'K50 kaynak soru sürümü eksik: %',item->>'id'; end if;
    version_id:=doksana_admin.clone_version(source_id);
    update doksana_content.question_versions set prompt=item->>'prompt',scope_note=item->>'scope',
      import_digest=package_digest,editor_revision=editor_revision+1 where id=version_id;
    for source_code in select value from jsonb_array_elements_text(item->'sources') loop
      evidence:=document->'sources'->source_code;
      insert into doksana_content.evidence(question_version_id,source_key,title,url,source_kind,checked_on,review_note)
        values(version_id,source_code,evidence->>'ad',evidence->>'url',evidence->>'tur',
          (evidence->>'kontrol_tarihi')::date,evidence->>'inceleme_notu')
        on conflict(question_version_id,source_key) do update set title=excluded.title,url=excluded.url,
          source_kind=excluded.source_kind,checked_on=excluded.checked_on,review_note=excluded.review_note;
    end loop;
    for answer in select value from jsonb_array_elements(item->'added_answers') loop
      insert into doksana_content.entities(kind,canonical_name) values(item->>'kind',answer->>'ad')
        on conflict(kind,canonical_name) do nothing;
      select e.id into entity_key from doksana_content.entities e where e.kind=item->>'kind' and e.canonical_name=answer->>'ad';
      -- Yönetimde daha önce eklenmiş aynı cevabın puanı/yönü üzerine yazılmaz.
      select a.id into answer_key from doksana_content.answers a where a.question_version_id=version_id and a.entity_id=entity_key;
      if answer_key is not null then continue; end if;
      insert into doksana_content.answers(question_version_id,entity_id,display_name,rarity_tier,rarity_rationale,rarity_confidence,goal_side)
        values(version_id,entity_key,answer->>'ad',(answer->>'nadirlik_kademesi')::smallint,answer->>'nadirlik_gerekcesi',
          case answer->>'nadirlik_guveni' when 'düşük' then 'low' when 'orta' then 'medium' else 'high' end,
          case answer->>'yon' when 'sol' then 'left' else 'right' end) returning id into answer_key;
      insert into doksana_content.answer_spellings(question_version_id,answer_id,spelling,kind)
        values(version_id,answer_key,answer->>'ad','canonical');
      insert into doksana_content.answer_spellings(question_version_id,answer_id,spelling,kind)
        values(version_id,answer_key,answer->>'ascii_yazim','ascii') on conflict(answer_id,spelling) do nothing;
      for alias_value in select value from jsonb_array_elements_text(answer->'ek_yazimlar') loop
        insert into doksana_content.answer_spellings(question_version_id,answer_id,spelling,kind)
          values(version_id,answer_key,alias_value,'alias') on conflict(answer_id,spelling) do nothing;
      end loop;
      select e.id into evidence_key from doksana_content.evidence e
        where e.question_version_id=version_id and e.source_key=answer#>>'{kanit,kaynak}';
      if evidence_key is null then raise exception 'K50 yeni cevap kaynağı eksik: %',answer->>'ad'; end if;
      insert into doksana_content.answer_evidence(question_version_id,answer_id,evidence_id) values(version_id,answer_key,evidence_key);
    end loop;
    perform doksana_admin.prepare_question(version_id);
    issues:=doksana_content.publication_issues(version_id);
    if cardinality(issues)>0 then raise exception 'K50 yayın koşulları sağlanamadı: % / %',item->>'id',issues; end if;
  end loop;
end;
$refresh$;
commit;
