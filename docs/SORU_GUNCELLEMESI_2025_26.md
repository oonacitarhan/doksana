# Soru havuzu: sade dil ve 2025–26 sonu

7 Kasım 2026 · K50 · 50 soru, 1608 cevap kaydı (önceki sürüm 1541).

Genel sorularda tarih sınırı 2025–26 sezonu sonudur; 2026–27 dahil değildir. “1959 ile 2023–24 arasında Süper Lig gol kralı olmuş…” yerine “Süper Lig’de gol kralı olan bir futbolcu yaz.” kullanılır. Başlangıçta ortak bilgi sınırı tek satırla gösterilir. Belirli geçmiş sezonlar, on yıllık dönemler, EURO ve Dünya Kupası kadroları aynı dönemi sormaya devam eder. Üç puanlı dönem, 1963–64 sonrası normal lig tablosu veya Eylül 2013 kadrosu gibi cevabı değiştiren sınırlar korunur.

[Markdown](../research/SORU_HAVUZU_50.md) ve [JSON](../research/soru_havuzu_50.json) aynı 50 soru/cevabı taşır. 35 soruluk ilk araştırma tarihsel kayıttır. Yeni cevapların nadirliği editoryal tahmindir; mevcut cevapların puanları ve yönleri değiştirilmez.

## Cevapları değişen sorular

| Soru | Önce → sonra | Yeni cevaplar |
| --- | --- | --- |
| D50-01 | 75 → 77 | Eyüpspor, Bodrum FK |
| D50-09 | 28 → 31 | Eyüpspor, Bodrum FK, Kocaelispor |
| D50-10 | 41 → 42 | Alanyaspor (10 sezon) |
| D50-15 | 21 → 22 | Samsunspor |
| D50-18 | 44 → 47 | Bodrum FK, Hatayspor, Adana Demirspor |
| D50-19 | 46 → 48 | Eyüpspor, Bodrum FK |
| D50-20 | 69 → 71 | Eyüpspor, Bodrum FK |
| D50-21 | 37 → 38 | Eyüpspor |
| D50-23 | 33 → 34 | Eyüpspor |
| D50-26 | 27 → 29 | Eyüpspor, Bodrum FK |
| D50-27 | 17 → 18 | Eyüpspor |
| D50-28 | 58 → 59 | Bodrum FK |
| D50-33 | 55 → 69 | 14 yeni Şampiyonlar Ligi rakibi; elemeler ve eski Şampiyon Kulüpler Kupası dahil |
| D50-34 | 36 → 56 | 20 yeni UEFA Kupası/Avrupa Ligi rakibi |
| D50-45, D50-47, D50-48, D50-49 | Her biri +3 | Victor Osimhen; ortak gol kralları Paul Onuachu ve Eldor Shomurodov |
| D50-50 | 17 → 18 | 26 golle Victor Osimhen; 22 gollü 2025–26 kralları bu 25 gol eşiğine eklenmez |

Sezon sayılarının kanıt listelerine 2024–25/2025–26 katılımları eklendi. Kaynaklar: [RSSSF 2024–25](https://www.rsssf.org/tablest/tur2025.html), [RSSSF 2025–26](https://www.rsssf.org/tablest/tur2026.html), [TFF gol kralları](https://www.tff.org/default.aspx?pageID=545), [Galatasaray resmi Avrupa arşivi](https://www.galatasaray.org/s/avrupa-kupalarinda-galatasaray/26). Avrupa arşivindeki 2026–27 maçları alınmadı. Eski soruların değişmeyen yanıt kümeleri önceki kaynak kayıtlarına dayanır; bütün tarihsel arşiv baştan araştırılmış sayılmaz.

## Yönetimde ve canlıda geçiş

[24. migration](../supabase/migrations/202611070024_refresh_question_pool.sql) son sürümü klonlar; 50 güncel taslağı yönetimin varsayılan listesine getirir. Eski yayımlanmış soruların metni/cevapları, günlük takvim bağları ve oyun sonuçları değişmez. Taslaklardaki elle eklenen cevap/alias, puan/yön ve K47 kısa adları korunur. Yeni cevap daha önce yönetimde eklenmişse mevcut puanı üzerine yazılmaz. Günlük beşliyi kullanıcı seçer; eski bir takvim kaydı otomatik yeni sürüme taşınmaz.

Tamamen boş havuzda migration veri yazmaz; kısmi 50 soruluk havuzda hata verip işlemi geri alır. SHA-256 import kaydı tekrar uygulamada ikinci sürüm oluşturmaz. İçerik payload'ı istemci paketine eklenmez, kamu RPC veya yeni yetki açılmaz.

K48 gereği PR öncesi test paketi/migration çalıştırılmaz. Main sonrası DB regresyonu eski yayın/takvim ve editör tercihlerini koruma, 1608 cevaplı yeni sürüm, alias, eksik havuzda rollback ve tekrarsızlığı doğrular. Statik TypeScript/ESLint ve JSON–Markdown–SQL/digest/puan/kaynak kontrolleri yapılmıştır.

Bu kayıt hazırlandığında canlı aktarım yapılmadı. Kullanıcı PR'ı birleştirip main doğrulamaları geçtikten sonra `node --use-env-proxy scripts/hosted-database-https.ts --apply` mevcut güvenli akışla şifreli yedek alıp PG17 geri yükleme provasından sonra uygulanır. Arayüz/Worker otomatik dağıtımı DB migration'ını çalıştırmaz. Başarılı aktarımdan sonra 50 yeni taslak ve eski yayınların aynı kimliklerle kaldığı ayrıca okunarak doğrulanır.
