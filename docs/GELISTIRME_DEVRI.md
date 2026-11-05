# Doksana — geliştirmeye devir

**Tarih:** 6 Kasım 2026. **Durum:** Planın 2–6. adımları tamamlandı; 7. adım olan Google ve senkronizasyon uygulanıyor.

## Mevcut durum

- Depo: [oonacitarhan/doksana](https://github.com/oonacitarhan/doksana), ana dal `main`.
- Referans Longshots araştırması, 19 bölümlük uygulama planı, 35 soruluk kaynaklı havuz ve beceri araştırması tamamlandı.
- Kullanıcı planda Workers + Supabase mimarisini ve üç kişilik ücretsiz kapalı betayı seçti. Değiştirmediği bütün önerilerle devam edilmesini açıkça istedi.
- React/TypeScript/Vite arayüzü, Hono Worker, Türkçe başlangıç ekranı, sağlık API’si ve GitHub Actions doğrulaması oluşturuldu. 3. adımda içerik migration’ları, gerçek PostgreSQL testleri ve 35 soruluk inceleme içe aktarımı/önizleme tamamlandı. 4. adımda tek soruluk tur; 5. adımda İstanbul gününe bağlı sabit beşli yayın, tek resmî tur ve 500 toplam tamamlandı. 6. adımda özgün SVG/CSS penaltı sahnesi, beş görsel hedef, sonuç haritası, mobil form ve azaltılmış hareket eklendi. Sağlayıcı hesabı/projesi açılmadı; ücretli plan etkinleştirilmedi. Ek beceriler kurulmadı.
- Kullanıcı 5 Kasım 2026’da açıkça planın 2. adımından uygulamaya başlama talimatı verdi; önceki bekleme talimatı kalktı. İskelet PR #1 kullanıcı tarafından merge edildi (`a48a500`); 3. adım PR #2 de kullanıcı tarafından merge edildi (`658eaca`); 4. adım PR #3 kullanıcı tarafından merge edildi (`aa83fac`); 5. adım PR #4 kullanıcı tarafından merge edildi (`84fc143`); 6. adım PR #5 kullanıcı tarafından merge edildi (`c7be30a`); 7. adımın çalışma dalı `codex/google-senkronizasyon`.

## Okuma sırası

1. [AGENTS.md](../AGENTS.md): çalışma kuralları ve kabul edilen davranışların özeti.
2. [Uygulama planı](UYGULAMA_PLANI.md): özellikle 1, 7–11, 13, 16 ve 18. bölümler.
3. [ADR 0001](decisions/0001-tam-yigin-onerisi.md): kabul edilen teknoloji ve beta/genel yayın ayrımı.
4. [Beceri rehberi](BECERI_REHBERI.md): mevcut beceriler ve koşullu ek adaylar.
5. [35 soruluk havuz](../research/SORU_HAVUZU_35.md) ve [JSON](../research/soru_havuzu_35.json): içerik işi gerektiğinde.

90 KB üzerindeki [Longshots analizini](../LONGSHOTS_WEBSITE_ANALYSIS.md) her başlangıçta bütünüyle tekrar okumak gerekmez. Belirli bir referans davranışına ihtiyaç varsa ilgili bölüm ve [kanıt dizini](../research/longshots_evidence_index.json) kullanılabilir. Doksana’nın kabul edilmiş kuralları referans oyunun kurallarına üstün gelir.

## Kabul edilen başlangıç yaklaşımı

- React + TypeScript + Vite; Hono API ve Cloudflare Workers; Supabase PostgreSQL + Google Auth; GitHub Actions.
- İlk aşama **3 kişilik kapalı beta: Workers Free + Supabase Free**. Genel yayından önce **Workers Paid + Supabase Pro**. Genel yayın başlangıç hedefi 100 günlük aktif oyuncu, alan adı hariç 1.000–2.000 TL/ay bütçe.
- Günlük 5 soru, soru başına 30 saniye, yanlışta kalan sürede tekrar. Doğru cevap kesin gol; önceden atanmış 20/40/60/80/100 puan. Oyuncu sonraki soruyu başlatır; İstanbul 00.00’da tur kapanır, bitmeyen sorular 0.
- Her yayımlanmış soruda en az bir 100 puanlık cevap; bütün kademeleri doldurmak zorunlu değil. Sağ/sol yön cevap sürümünde sabit.
- Günlük tek resmî tur; arşiv sınırsız antrenman. Google hesabı/takma ad ile sıralama; eşit puana eşit sıra. Mevcut hesap turu misafir turuna üstün gelir.
- İçerik hatasında kayıtlı gönderimler herkes için yeniden değerlendirilir; süre içindeki ilk geçerli tarihsel cevap sayılır. Normalize gönderimler 30 gün, operasyon logları 14 gün saklanır; resmî sonuçlar ve en iyi/son özetler hesap ömrünce korunur.
- Ek ağ toleransı yok; atomik DB işlemindeki güncel sunucu saati son zamandan küçük olmalı. Teknik işlem sırası planın 9. bölümündedir.
- Türkçe UI ve iletişim, Türkçe/ASCII cevap eşleşmesi. Gece stadı, değiştirilebilir SVG/CSS penaltı sahnesi.

## Tamamlanan 2. adım: iskelet ve yerel çalışma

- Tek komut: `npm run dev`; arayüz ve API aynı adreste (`127.0.0.1:5173`). Önce Node.js 24 ve npm 11.19.0 ile `npm ci`; hesap veya gizli değer gerekmez.
- `src/` arayüz, `worker/` API. Cloudflare Vite eklentisi yerelde Workers çalışma ortamını kullanır. `/api` ve `/api/*` API’ye ayrılır; diğer yollar statik/SPA sunumundadır.
- `GET /api/health` uygulama sağlığını bildirir; DB/Auth kontrolü değildir. Türkçe başlangıç ekranı günlük oyunun henüz açılmadığını açıklar; puan veya süre üretmez.
- CI: lockfile ile betiksiz kurulum → lint → TypeScript → iki API testi → istemci/Worker build → yüksek/kritik bağımlılık kontrolü. Dağıtım yok.
- Doğrulama: testlerin önce başarısız olduğu görüldü, uygulama sonrası ikisi geçti. Temiz `npm ci` sonrasında `npm run check` geçti. Yerel HTTP’de sağlık ve API/SPA ayrımı; gerçek tarayıcıda geliştirme/üretim başlangıç ekranı ve dar mobil görünüm kontrol edildi.
- Üretim bağımlılıklarının audit sonucu temiz. Geliştirme araçlarındaki tek `minimatch` açığına bağlı 10 orta seviye bulgunun erişilebilirlik değerlendirmesi ve 12 Kasım 2026 yeniden inceleme tarihi [README](../README.md) içinde.
- Geri alma: iskelet commit’i geri alınabilir; bulut kaynağı, migration veya kullanıcı verisi oluşturulmadı.

## Tamamlanan 3. adım: şema ve kaynaklı içerik

- `supabase/migrations/`: özel içerik şeması; varlıklar, sürümlü soru/cevaplar, kaynaklar ve yazımlar. Puan kademeden türetilir; yayın kontrolü ve yayımlanmış sürüm kilidi DB’dedir. Anonim okuma/çalıştırma kapalı ve RLS açıktır.
- Normalleştirme yalnız DB fonksiyonundadır. Belirsiz kısa alias tek cevaba onaylanamaz; oyun RPC’sinin tam ad isteyebilmesi için saklanır.
- `npm run content:preview`: geçici PostgreSQL’den 35 soru, 346 cevap, 204 varlık, 37 kaynak; `127.0.0.1:4174`. `npm run content:review` aynı raporları `.local/` altında üretir. Kalıcı DB veya bulut kaynağı oluşturulmaz.
- Bütün puan/nadirlikler boş, bütün inceleme bayrakları kapalı; cevap–kanıt seçimi editörü bekler. Teknik çakışma taraması boş sonuç verdi; yayın kapısı 35 sorunun tamamını engelliyor. Araştırma içeriği değiştirilmedi veya yeniden doğrulanmış sayılmadı.
- Doğrulama: 19 gerçek PostgreSQL testi ve 3 Vitest testi; lint/tür/build. İki bağlantıyla yayın–düzenleme yarışları, RLS, tekrar içe aktarım, hatada rollback ve yeni revizyon test edildi. Yerel önizlemede 35 bölüm/346 cevap ve kaynak açılması tarayıcıda kontrol edildi. [Şema rehberi](ICERIK_SEMASI.md) sınırları açıklar.
- Geri alma: yalnız geçici test verisi oluştuğu için kod commit’leri geri alınabilir; kalıcı DB’ye uygulanmış migration yok. İleride veri varsa şema drop etmek geri alma yöntemi değildir.

## Tamamlanan 4. adım: tek soruluk uçtan uca tur

- 4. adımda `npm run dev:game`: oturuma özel geçici PostgreSQL + PostgREST + Vite/Worker. Sentetik DEMO-01 kadrosu; hiçbir araştırma sorusuna puan atanmadı. Yenileme süreyi/sonucu korur; ortam yeniden başlatılırsa yeni test DB’si oluşur.
- Misafir için HttpOnly/SameSite=Strict çerez; DB’de yalnız SHA-256 özeti. Üretim varsayılanı Secure/`__Host-`; HTTP istisnası açık yerel bayrak ve loopback ile sınırlı. Sahiplik RPC’de denetlenir, ayrıcalıklı anahtar tarayıcıya gitmez.
- DB satır kilidinden sonra güncel saat alınır. Yanlış cevap tekrar denenir; belirsiz alias tam ad ister. İlk doğru kesin gol, süre sonu 0; gün kapanışı pencereyi kısaltır. Aynı istek tekrarı ve eşzamanlı doğru cevap ikinci etki üretmez.
- Doğrulama: 31 gerçek DB/HTTP testi ve 9 hızlı test; lint/tür/build. DB’nin golü yazmasından sonra yanıtın kaybolması, tekrar isteği, iki bağlantıda kilit beklemesi ve kesin son zaman sınandı. `>=` karşılaştırması geçici olarak `>` yapıldığında sınır testi beklenen biçimde başarısız oldu; özgün kod geri yüklendi.
- Gerçek tarayıcıda yanlış → belirsiz ad → ASCII doğru cevap, sayfa yenileme, 100 puan ve süre dolunca 0 puan; 360 px görünüm ve konsol hataları kontrol edildi. Sunucu sonucuna göre güncellenen sayaç ve belirsiz ağ yanıtında aynı isteği yeniden deneme arayüzü var.
- Gönderimlerin 30 günlük silme fonksiyonu hazır; zamanlanmış görev 11. aşamada bağlanmalı. Supabase yönetilen ağ geçidi/Auth ve üretim dağıtımı doğrulanmadı. Bulut kaynağı, gerçek hesap veya resmî sonuç yok. [Ayrıntılı rehber](TEK_SORULUK_TUR.md).
- Geri alma: yalnız geçici yerel test verisi var; kod commit’leri geri alınabilir. Kalıcı DB’ye migration uygulanmadı.

## Tamamlanan 5. adım: günlük beşli

- Yayın bir İstanbul gününe ve beş farklı yayımlanmış soru sürümüne bağlıdır. Tam beşli yayın kapısı, yayımdan sonra gün/sıra/sürüm kilidi ve yayın–düzenleme yarışının iki yönlü testleri var.
- Misafir/günlük yayın başına tek resmî tur; tek aktif soru. Her soru oyuncunun isteğiyle başlar. Yenileme ve iki sekme yeni süre vermez; eski sorunun cevabı yeni soruya uygulanmaz. Doğru/yanlış/alias kuralları ve sunucu saati otoritesi korunur.
- İstanbul 00.00’da kalan soruların hakkı biter; ilk ilgili RPC bunları 0 ile kayda geçirir. Yeni günün turu açılırken eski yarım tur da kesinleşir. Beş sonuçtan türetilen `official_results` özeti tek kez oluşur; toplam 0–500.
- `npm run dev:game` artık beş sentetik soru ve dün/bugün/yarın yayınlarıyla çalışır. `is_demo=true` yerel sonuçlar kamu sıralamasına yazılmaz. Araştırmadaki 35 soru/nadirlik alanı değişmedi. Ortam kapanınca test DB’si silinir; yeniden başlatma yeni denemedir.
- Güncel yollar: `/api/gun/bugun`, `/api/turlar`, konumlu soru başlat/bitir ve sahiplik denetimli sonuç. Başlamamış soruların metni/cevabı kapalı; tarayıcıya yalnız izin verilen alanlar gider. Tek soruluk yolların yerini bu sözleşme aldı.
- Doğrulama: 48 gerçek PostgreSQL/HTTP/migration testi ve 13 hızlı test; lint/tür/build. Yayın, iki sekme, 500 puanlık tek sonuç, yanıt kaybı/tekrar, kilit sonrası saat, gece yarısı/yeni gün ve 30 günlük silme sınandı. `>=` → `>` mutasyonu sınır testini başarısız kıldı ve geri yüklendi. Önceki şemada kaydedilmiş prototip golünün migration sonrası korunması ayrıca sınandı.
- Gerçek tarayıcıda beş gol/500 puan, yenilemede aynı sonuç, ikinci sekmede aynı soru/süre ve eski sekme cevabının sonraki soruya geçmemesi; 360 px ekranda sürenin 0 ile bitip yeni soruyu bekletmesi doğrulandı. Konsol hatası ve yatay taşma görülmedi.
- Şimdiki kimlik misafir oturumudur; çerez silerek yeni misafir açmayı engelleme veya Google senkronizasyonu iddiası yok. Yönetilen Supabase/Auth, üretim yükü ve gerçek yayın henüz doğrulanmadı. Saklama/silme zamanlaması 11. aşamada genel yayından önce bağlanmalı. [Rehber](GUNLUK_BESLI.md), [ADR 0002](decisions/0002-gunluk-yayin-ve-resmi-tur.md).

## Tamamlanan 6. adım: penaltı deneyimi

- `src/penalty.ts` sunucunun soru sonucu/kademe/yönünü çizime dönüştürür. Beş hedef kale içinde; 100 puan üst köşede, sağ/sol cevap sürümüne bağlıdır. Görsel model puan hesaplamaz, süre başlatmaz ve istek göndermez.
- Özgün SVG/CSS gece stadı, ağ, kaleci, top ve vuruş izi; doğru/yanlış/belirsiz/bekleyen/süre doldu durumları. Her doğru gol; kaleci karşıya açılır. Sonraki soru düğmesi animasyon sonunu beklemez.
- Kanonik cevap, kademe, yön ve puan metinle/erişilebilir canlı sonuçla sunulur. Maç sonu haritası yalnız golleri işaretler; aynı noktadaki vuruşların numaraları korunur.
- Sistem azaltılmış hareket tercihi ve sayfa içi azaltılmış seçim animasyonları kapatıp kayıtlı son konumu gösterir. Bu aşama ses üretmez; hareket seçimi hesap tercihi olarak saklanmaz.
- Mobil cevap formunda sayaç ve gönderim aynı bölgede; Enter gönderimi, otomatik düzeltmenin kapatılması, odak koruma ve IME kompozisyon koruması var. Görünür alan daralınca odaktaki form tekrar görünür olur.
- Doğrulama: 21 hızlı test (8 penaltı modeli/sahne testi), lint/tür/build. Eski revizyon koşulu geçici kaldırıldığında test başarısız oldu ve kod geri yüklendi. API/SQL değişmedi; mevcut 48 DB/HTTP/migration testi CI'da korunur.
- Gerçek tarayıcıda yanlış/belirsiz/Enter, 20/40/100 puanlık goller, sabit sol/sağ hedef, süre sonunda 0 ve 260 puanlık maç sonu haritası görüldü. Manuel azaltılmış harekette animasyon `none`, hedef aynıydı. 360×800 ve 360×480 görünümünde yatay taşma yok; sayaç/alan/düğme görünür, konsol temizdi. Gerçek iOS/Android klavye ve fiziksel IME cihaz testi henüz yapılmadı; beta öncesi gereklidir. [Rehber](PENALTI_DENEYIMI.md).

## Sıradaki uygulama işi

Planın **0–6. adımları tamamlandı**. **7. adım: Google ve senkronizasyon** uygulanıyor: OAuth, sunucu çerezleri, misafir turunu hesaba bağlama ve hesap sayfası. İki cihazda aynı soru/son zaman korunmalı, başka oyuncunun turuna erişilememeli. Hesapta aynı günün resmî turu varsa misafir sonucu değiştiremez/birleşemez. Önce Git durumunu ve güncel talimatları kontrol et; mevcut kullanıcı değişikliklerini koru. Sağlayıcı hesabı, OAuth istemcisi veya gizli değerler mevcut sayılmaz; bağlantı gerektirmeyen yetkili işi sürdür.

Üretim havuzuna rastgele puan atama. Test/prototipte sentetik olarak açıkça işaretlenmiş sorular kullanılabilir; gerçek soruların editör değerlendirmesi ve kaynak eşlemesi ayrı tamamlanır. Resmî süre/puan ve sahiplik otoritesi sunucudur; Türkçe eşleme için mevcut DB fonksiyonu kullanılır.

Her tamamlanan mantıksal adımda uygun doğrulama, odaklı commit ve push yapılır. Paket komutları [README](../README.md) ve `package.json` içinde. Güncel resmî belgeler ve gerçekten kullanılabilir beceriler kullanılır; henüz olmayan servis veya performans sonucu varsayılmaz.

## Daha sonra doğrulanacak ayrıntılar

Google/Cloudflare/Supabase hesap sahipliği, yönetici hesapları, alan adı ve veri sorumlusu/iletişim bilgileri dağıtım adımında gerekir. Bunlar şu anda mevcut sayılmaz. DB’nin Avrupa bölgesi, ağ gecikmesi, paket sürümleri, rate limit eşikleri ve gerçek fatura dağıtım/prototip adımında doğrulanır. Ölçülmüş performans veya kesin kart tahsilatı iddiası yoktur.

Soru havuzu hâlâ inceleme verisidir: 35 soru, 346 geçerli cevap kaydı, 37 kaynak; puan/nadirlik alanları editör ataması yapılmadığından boştur. Planın kabulü cevaplara puan atanmış veya soru sürümleri yayımlanmış olduğu anlamına gelmez.

## Yeni chat’te kullanılabilecek devam mesajı

> Doksana uygulamasına devam edelim. Önce AGENTS.md, docs/GELISTIRME_DEVRI.md, docs/UYGULAMA_PLANI.md ve kabul edilmiş ADR 0001’i oku. Planın 6. adımı tamamlandı; 7. adım olan Google ve senkronizasyondan küçük, doğrulanabilir dilimlerle ilerle. Üç kişilik kapalı beta ücretsiz planlarda başlayacak; genel yayından önce ücretli planlara geçilecek. Her tamamlanan adımı doğrula, commit et ve GitHub’a gönder. Türkçe iletişim kur.
