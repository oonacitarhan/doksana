# Doksana — geliştirmeye devir

**Tarih:** 6 Kasım 2026. **Durum:** Planın 2–11. adımları uygulandı; 12. adımda K43 ile beta kaldırıldı; doksana.app dağıtımı ve kabul kontrolleri sürüyor.

## Mevcut durum

- 15 Kasım 2026, K58: D57'nin dar cevaplı 50 sorusuna ilişkin kullanıcı düzeltmesi işlendi. Yeni D58 paketi 50 soru/1.895 cevap; soru başına 18-88, ortalama 37,9. Otomatik seçimde asgari 15 cevap ve beş farklı grup kontrolü eklendi. D57 silinmez; tarihçe korunarak yeni seçimden dışlanır. Migration 29 seçimi günceller; migration 30 geniş paketi ekler. Yalnız yedek snapshot'ının API ve yerel geri okuma bütçesi 32 MiB olur; genel sorgular 8 MiB kalır. Tek snapshot, şifreleme, diskteki gerçek artefakt ve ayrı PG17 restore kontrolü sürer. Canlıya yazılmadı; K48 gereği PR öncesinde test paketleri çalıştırılmaz. Kaynak/yanıt sayısı ve sözdizimi statik denetlenir. Kayıtlı beşliler bu aktarımda değiştirilmez; başlamamış günlerin seçimi mevcut panelden ayrıca değiştirilebilir.
- 15 Kasım 2026, K56/K57: Günlük beşli seçimi otomatiğe alındı. Mevcut 10 dakikalık Worker görevi, İstanbul gününden +7 güne kadar en yakın boş günü tek transaction'da dolduran özel RPC'yi çağırır. Kullanıcının taslakları, yayınları ve başlamış turları korunur. Çeşitli gruplardan, en uzun süredir kullanılmayan soruların son hazır sürümleri seçilir. Migration 27 akışı, migration 28 ise ayrı D57 kimlikli 50 soru/157 cevabı ekler. Kaynaklar ve editoryal puanlar [pakette](../research/SORU_HAVUZU_50_OTOMATIK.md). Canlıya geçiş, kullanıcı PR'ı birleştirip main doğrulaması geçtikten sonra belgelenen şifreli yedek/PG17 geri yükleme yöntemiyle yapılır. K48 gereği PR öncesi test paketi çalıştırılmaz.
- 9 Kasım 2026, K55: Bugünkü beşlinin canlı salt okunur kontrolünde 4 tur açılmış, 0 ilk soru başlamış ve 0 sonuç vardı. Migration 26 ve **Beşliyi değiştir** akışı hazırlandı: bugün/gelecek gün için hiçbir ilk soru başlamamışsa beşli ve hazır tur soruları atomik değiştirilir. Yayın/tur kilitleri, revizyon, idempotent makbuz ve eski/yeni seçimli audit kullanılır. Başlangıç işareti, oyuncu/tur silinse de kilidi korur. Sekiz DB regresyonu, bir HTTP akışı ve iki sözleşme kontrolü eklendi. TypeScript, hedefli ESLint ve SQL/PLpgSQL ayrıştırıcı kontrolleri geçti; migration ve test paketleri K48 gereği PR öncesinde çalıştırılmadı. Canlı uygulama/DB değiştirilmedi. Kullanıcı PR'ı birleştirip main doğrulaması geçtikten sonra migration 26, şifreli yedek ve PG17 geri yükleme provasıyla ayrıca uygulanmalı. Günlük soru seçimi kullanıcıda kalır.

- 7 Kasım 2026: K47 ile anlamlı kısa ad ve kontrollü yazım toleransı eklendi. Tam ad öncelikli; aynı eşleşme düzeyinde en yüksek puan seçilir. Genel futbol kelimeleri, üç harflik hatalı isimler, değişen yıllar/sayısal bölümler korunur. Yönetimde cevap başına otomatik/elle kısa ad ve seçilen adayın nedenini gösteren ortak önizleme var. 72 hızlı test, 148 testlik tam DB/HTTP/yük paketi ve son eşik/kararlı seçim eklemeleriyle 10 özel DB testi geçti. Üretim varlıklarıyla Chromium'da elle ad kaydı, önizleme, genel kelime reddi, `Arda Gluer` → 100 puan, süre/yenileme ve 390 px mobil kontrolü geçti. Şifreli yedek ve ayrı PG17 geri yükleme doğrulamasından sonra migration 23 canlıya uygulandı; DB/depo 23/23. Eski/yeni yönetim sözleşmeleri, özel fonksiyon yetkileri ve canlı tam eşleşme doğrulandı. Yeni oyun kuralı sonraki gönderimlerde etkin; yönetim kontrollerinin dağıtımı için PR #24 kullanıcı birleştirmesini bekliyor. [Kurallar ve geçiş](ESNEK_ESLESTIRME.md).

- 7 Kasım 2026: K46 ile `/yonetim` varsayılan **Genel bakış** sekmesi eklendi. Kayıtlı/misafir kimlikler, günlük yeni kayıtlar ve oyuncular, başlatılan/tamamlanan oyunlar, puan dağılımı ve beş sorunun başarı/ortalama puanları tarih seçimiyle görünür. Yeni analitik takip/veri arşivi yok; K40 korunur. Metrikler silinmemiş gerçek oyun kayıtlarına dayanır; boş sonuç ile 0 puan ayrılır. Migration `202611070022_admin_dashboard.sql` frontend'den önce uygulanmalıdır. Ölçüm tanımları ve yayın sırası [gösterge paneli rehberinde](GOSTERGE_PANELI.md). Kullanıcının açık onayıyla canlı migration 22 uygulandı; DB/depo 22/22 ve checksum eşleşmesi doğrulandı. Önce alınan şifreli yedek ayrı PG17 üzerinde geri yüklendi. Canlı rapor yanıtı ve anonim/Auth rollerine kapalı erişim doğrulandı. Frontend yayını için PR #23 kullanıcı birleştirmesini bekliyor.

- 7 Kasım 2026: misafir kimliği 30 günlük kalıcı Secure/HttpOnly/Strict çereze taşındı. Günlük tur açılışında mevcut kimlik korunarak süre yenilenir; eski oturum çerezleri de yükseltilir. Aynı gün tamamlanmış tur yeniden açılamaz; devam eden soruya ek süre verilmez. 68 hızlı test, 22 ilgili PostgreSQL/HTTP testi ve gerçek Chromium'da yenileme/tarayıcı yeniden açılışı geçti. K40'ın 30 günlük veri temizliği değişmedi; DB migration'ı yok. Bu kayıt yerel doğrulamadır, canlı dağıtım kanıtı değildir.

- 7 Kasım 2026: bulut ortamından geliştirme/yayın hazırlığı için `db:https` eklendi; gerçek şifreli uygulama yedeği ayrı PG17'de geri yüklendi. Cloudflare hesap/Worker erişimi düzeltildi ve yalnız sağlık GET yolunda BIC istisnasıyla 200 doğrulandı. Mevcut 21 migration eşleşiyor; canlı uygulama migration'ı/deploy yapılmadı. Komutlar ve sınırlar [bulut geliştirme rehberinde](BULUT_GELISTIRME.md).

- Depo: [oonacitarhan/doksana](https://github.com/oonacitarhan/doksana), ana dal `main`.
- Referans Longshots araştırması, 19 bölümlük uygulama planı, 35 soruluk kaynaklı havuz ve beceri araştırması tamamlandı.
- Kullanıcı planda Workers + Supabase mimarisini ve üç kişilik ücretsiz kapalı betayı seçti. Değiştirmediği bütün önerilerle devam edilmesini açıkça istedi.
- React/TypeScript/Vite arayüzü, Hono Worker, Türkçe başlangıç ekranı, sağlık API’si ve GitHub Actions doğrulaması oluşturuldu. 3. adımda içerik migration’ları, gerçek PostgreSQL testleri ve 35 soruluk inceleme içe aktarımı/önizleme tamamlandı. 4. adımda tek soruluk tur; 5. adımda İstanbul gününe bağlı sabit beşli yayın, tek resmî tur ve 500 toplam tamamlandı. 6. adımda özgün SVG/CSS penaltı sahnesi, beş görsel hedef, sonuç haritası, mobil form ve azaltılmış hareket eklendi. 7. adımda kullanıcı Supabase projesi ve Google istemcisi hazırladı; gerçek Auth yerel sentetik oyunla doğrulandı. 7. adımda hosted oyun migration/dağıtımı yapılmamıştı; 12. adımda kapalı beta kuruldu. Ajan ücretli plan etkinleştirmedi. Ek beceriler kurulmadı.
- Kullanıcı 5 Kasım 2026’da açıkça planın 2. adımından uygulamaya başlama talimatı verdi; önceki bekleme talimatı kalktı. İskelet PR #1 kullanıcı tarafından merge edildi (`a48a500`); 3. adım PR #2 de kullanıcı tarafından merge edildi (`658eaca`); 4. adım PR #3 kullanıcı tarafından merge edildi (`aa83fac`); 5. adım PR #4 kullanıcı tarafından merge edildi (`84fc143`); 6. adım PR #5 kullanıcı tarafından merge edildi (`c7be30a`); 7. adım [PR #6](https://github.com/oonacitarhan/doksana/pull/6) kullanıcı tarafından merge edildi (`e3499e5`); 8. adım [PR #7](https://github.com/oonacitarhan/doksana/pull/7) kullanıcı tarafından merge edildi (`961e654`); 9. adım [PR #8](https://github.com/oonacitarhan/doksana/pull/8) kullanıcı tarafından merge edildi (`179cefd`); 10. adım [PR #9](https://github.com/oonacitarhan/doksana/pull/9) kullanıcı tarafından merge edildi (`0000f9b`); 11. adım [PR #10](https://github.com/oonacitarhan/doksana/pull/10) kullanıcı tarafından merge edildi (`e4c6eea`); 12. adım dağıtım kodu K43 uyarınca PR #11 ile merge edildi (`025920b`); kabul işleri sürüyor.

## Okuma sırası

1. [AGENTS.md](../AGENTS.md): çalışma kuralları ve kabul edilen davranışların özeti.
2. [Uygulama planı](UYGULAMA_PLANI.md): özellikle 1, 7–11, 13, 16 ve 18. bölümler.
3. [ADR 0001](decisions/0001-tam-yigin-onerisi.md): kabul edilen teknoloji ve beta/genel yayın ayrımı.
4. [Beceri rehberi](BECERI_REHBERI.md): mevcut beceriler ve koşullu ek adaylar.
5. [35 soruluk havuz](../research/SORU_HAVUZU_35.md) ve [JSON](../research/soru_havuzu_35.json): içerik işi gerektiğinde.

90 KB üzerindeki [Longshots analizini](../LONGSHOTS_WEBSITE_ANALYSIS.md) her başlangıçta bütünüyle tekrar okumak gerekmez. Belirli bir referans davranışına ihtiyaç varsa ilgili bölüm ve [kanıt dizini](../research/longshots_evidence_index.json) kullanılabilir. Doksana’nın kabul edilmiş kuralları referans oyunun kurallarına üstün gelir.

## Kabul edilen başlangıç yaklaşımı

- React + TypeScript + Vite; Hono API ve Cloudflare Workers; Supabase PostgreSQL + Google Auth; GitHub Actions.
- İlk aşamadaki üç kişilik kapalı beta kararı K43 ile kaldırıldı. Mevcut **Workers Free + Supabase Free** kaynakları ücretli plana otomatik geçirilmez. Genel yayından önce **Workers Paid + Supabase Pro**. Genel yayın başlangıç hedefi 100 günlük aktif oyuncu, alan adı hariç 1.000–2.000 TL/ay bütçe.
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

## Tamamlanan 7. adım: Google ve senkronizasyon

- Google PKCE, sabit callback/iki dönüş yolu, tek kullanımlı state/tarayıcı ispatı; Auth `/user` ile Google UUID doğrulaması. Tarayıcı token yerine Secure/HttpOnly opak oturum çerezi taşır; Supabase tokenları DB'de AES-256-GCM şifrelidir. E-posta veya Google servis tokenı uygulama tablolarına kopyalanmaz.
- Hesap oyuncusunun sahip özeti backend'de kalır. Misafir bağlama atomiktir; tur/soru/gönderim/son zaman korunur. Aynı günün hesap turu varsa daha yüksek misafir sonucu dahil hesap kaydı değiştirilmez/birleşmez. İki cihazın eşzamanlı ilk girişinde tek hesap turu kalır.
- DB'de süreli cihaz oturumu, yenileme lease/sürümü, giriş hız sınırı ve sınırlı temizlik var. Hesap oturumu bozulduğunda yeni misafire sessiz geçiş yoktur. Çıkış yalnız cihazı iptal eder. Hesap sayfasında girişin süreyi durdurmadığı ve hesap turunun üstünlüğü anlatılır.
- Doğrulama: 65 gerçek PostgreSQL/PostgREST/HTTP/migration testi, 29 hızlı test, lint/tür/build. Google dışı kimlik mutasyonu testi başarısız kıldı ve geri yüklendi; eksik lease/sürüm reddi, replay/CSRF, dış dönüş, eşzamanlı yenileme, sağlayıcı kesintisi ve cihaz çıkışı sınandı.
- Kullanıcı ilk gerçek Google izin ekranını tamamladı. Gerçek Supabase Auth callback, oturum yenilemesi, çıkış/yeniden giriş tarayıcıda geçti; başlamış sorunun 30 saniyelik DB penceresi uzamadı. Dar hesap görünümünde yatay taşma yoktu. İki bağımsız cihaz senaryosu kontrollü HTTP sağlayıcısıyla test edildi; iki fiziksel cihazdaki gerçek giriş ve üretim hostu hâlâ beta öncesi doğrulanmalı.
- `.dev.vars` kullanıcı tarafından yerelde dolduruldu; içerik/anahtarları Git'e veya chate taşıma. Yeni chat dosyanın varlığını/biçimini değerleri göstermeden kontrol etmeli. `dev:game` yalnız Auth ayarlarını alır, DB'sini kendisi oluşturur; hosted oyun şeması uygulanmadı. [Rehber](GOOGLE_VE_SENKRONIZASYON.md), [ADR 0003](decisions/0003-google-ve-sunucu-oturumlari.md).
- Düzenli Auth temizliği, logların 14 günlük ayarı, anahtar değişimi/hesap silme yaşam döngüsü ve hosted migration/dağıtım 11–13. aşamalarda tamamlanmalıdır. Geri alma kod commit'lerini geri almakla mümkündür; gerçek Auth kullanıcısını veya gelecekte kalıcı DB'yi otomatik silme.

## Tamamlanan 8. adım: Arşiv

- Hesapla erişilen, İstanbul'da günü bitmiş yayımların 20 günlük sayfalı listesi; resmî sonuç, son/en iyi antrenman ve son yarım tura dönüş. Bugün/gelecek gün kapalıdır; misafir günlük oyunu açıktır.
- Her yeni UUID ayrı `practice` turu; tekrar aynı turu döndürür. Ortak motor 30 saniyelik soru, eşleme ve puanı korur. Resmî gece yarısı kapanışı değişmedi; antrenmanın kendi soru son zamanı vardır. Resmî ve antrenman sonuç tabloları ayrı; son/en iyi özetler ayrıntılı turdan bağımsızdır.
- `/arsiv` ve `/arsiv/tur/:id` menü/hesap bağlantılarıyla çalışır. Yeni tur yanıtı kaybında aynı isteği yeniden deneme; yarım tura dönüş ve günlük maça dönüş var. Yalnız izin verilen API alanları gösterilir, cevap anahtarı/oyuncu özeti istemciye gitmez.
- Doğrulama: 75 DB/HTTP testi ve 34 hızlı test; lint/tür/build. Biten gün kapısı, misafir/başka hesap reddi, sayfalama, aynı açma isteği/yanıt kaybı, iki cihazda son zaman ve sonuç ayrımı sınandı. Bugünü açan sınır mutasyonu testte yakalandı ve geri yüklendi.
- Gerçek Google oturumuyla tarayıcıda 500 ve ardından 420 puanlık sentetik antrenman; son 420/en iyi 500. Günlük maçın 0 puanı ve bekleyen ikinci sorusu korundu. Yenileme ve listeden yarım tura dönüş yeni süre vermedi; süre bitince sonraki soru bekledi. 360 pikselde yatay taşma ve konsol hatası görülmedi. İki fiziksel cihaz hâlâ beta öncesi kontrol edilecek.
- Yerel mevcut test DB'sine `202611060009` uygulandı; Google oturumu korunup PostgREST şeması yenilendi. Hosted DB veya araştırma soruları değiştirilmedi; yeni hizmet/bağımlılık/ücretli plan yok. Ayrıntılı antrenmanların sıkıştırılması, yarım tur yaşam döngüsü ve düzenli silme 11. aşamada genel yayından önce tamamlanmalıdır. [Rehber](ARSIV.md), [ADR 0004](decisions/0004-arsiv-ve-antrenman-sonuclari.md).

## Tamamlanan 9. adım: Sıralama ve paylaşım

- K37/K38 kullanıcı tarafından seçildi: 3–24 karakter Türkçe/ASCII harf, rakam, alt çizgi; benzersizlikte Türkçe/ASCII ve harf büyüklüğü eşdeğer. Ad değiştirilebilir; e-posta varsayılan ad yapılmaz. Sıralama 1,1,3; en fazla 50 kişi ve dışarıdaki oyuncunun ayrı kendi sırası.
- Profil RLS ve benzersiz üretilmiş anahtarla korunur. Kamu yanıtı yalnız takma ad, sıra ve puan içerir; kendi sıra ayrı oturum denetimli yoldadır. Antrenman, misafir, adsız hesap ve demo sonuçları dışlanır. Tekil resmî sonuçtan doğrudan okuma ikinci puan güncellemesini önler.
- Biten günün yarım hesap turları en fazla 100'lük gruplarla mevcut motorda kesinleşir; eksik varsa kısmi sıra gösterilmez. Düzenli kapanış ve rate limit 11. aşamada bağlanmalıdır. 100 günlük oyuncu hedefiyle yük/gecikme ölçülmeden kapasite garantisi verilmez.
- Tamamlanan turlarda istemcide 1080×1920 PNG, dosya/metin paylaşımı, indirme ve kopyalama yedekleri var. Cevap, e-posta ve hesap/tur kimliği paylaşım modeline girmez; demo/antrenman etiketleri korunur. Yeni bağımlılık, hizmet veya sürekli maliyet yok.
- Doğrulama: 87 DB/HTTP/migration ve 40 hızlı test; lint/tür/build. Ad çakışma yarışı, yetki/CSRF, üst 50 dışındaki sıra, 101 turun iki grupta kapanışı ve paylaşım mahremiyeti sınandı. `dense_rank()` mutasyonu 1,1,3 testinde yakalandı; geri yükleme sonrası 9 sıralama DB testi yeniden geçti. Beş eksenli kod/diff ve gizli bilgi incelemesi yapıldı.
- Önceki geçici ortam kapanmıştı; yeni sentetik ortam ve mevcut izinlerle gerçek Google girişi çalıştı. Yerel `Deneme_9` profili kaydedildi; 500 puanlık maç, PNG indirme/görsel inceleme ve metin kopyalama doğrulandı. Demo kamu listesine girmedi. 360×800 görünümünde taşma/konsol hatası görülmedi. Fiziksel iPhone/Android native paylaşımı beta öncesi sınanmalı.
- Hosted DB/üretim dağıtımı ve araştırma havuzu değiştirilmedi. [Rehber](SIRALAMA_VE_PAYLASIM.md), [ADR 0005](decisions/0005-kamu-siralamasi-ve-istemci-paylasimi.md).

## Tamamlanan 10. adım: Yönetim paneli

- `/hesap` → `/yonetim`: DB yönetici rolüyle korunan, ayrı yüklenen editör. Google hesabı olmak tek başına yetmez; her RPC rolü yeniden denetler. Kullanıcı mevcut Google hesabının yalnız geçici yerel oyun DB'sinde yönetici olmasını açıkça onayladı; yerel `Deneme_9` hesabına rol verildi. Üretim yöneticisi seçilmedi/kurulmadı; gerçek UUID/anahtarları Git'e veya chate taşıma.
- Soru oluşturma, tarih/kapsam ve editör notu; cevap/varlık, kaynak ve cevap–kanıt bağı; alias/kanonik/ASCII yazım, kademe/gerekçe/güven/sağ-sol alanları. Alan değişince UI inceleme onaylarını temizler; DB yayın kapısı eksik veya çakışmalı içeriği reddeder. Eşleme önizlemesi oyunla aynı DB normalleştirme/kabul/belirsiz kurallarını kullanır.
- Klon yeni taslak/sürüm ve alt kimlikler üretir; eski yayımlanmış sürüm/puan değişmez. Beklenen düzenleme numarası iki editörün birbirini ezmesini engeller. İstek UUID'si ve gövde özeti makbuzu yanıt kaybı/tekrarda tek etki sağlar; belirsiz yanıtta form kilitlenir ve aynı komut yeniden denenir.
- Beş farklı sorunun takvim taslağı ayrı kaydedilir; yalnız doğrulanmış sürümlerle planlanır/kilitlenir. Gün açılışı DB saatine bağlıdır; taslak/planlandı/yayında/arşiv durumları ayrıdır. Geçmiş gün, aynı güne ikinci kayıt ve prototype içeriği gerçek yayına katma engellenir. Listeler 20 kayıt; yönetim gövdesi 128 KiB, diğer API'ler 2 KiB sınırındadır.
- Gerekçe/aktör/eski-yeni değer audit edilir; rol verme yalnız DB sahibindedir ve o da audit edilir. Silinmiş hesap işlemi DB yöneticisine yanlış atfedilmez. Operasyon günlüğünün 14 günlük temizliği 11. aşamada bağlanmalı. Küçük makbuzlar ham gövde tutmaz; hesap ömrünce tekrar isteğini korur ve hesapla silinir.
- Doğrulama: 101 DB/HTTP/migration ve 42 hızlı test; lint/tür/build. Yönetici olmayanın reddi, doğrudan rol yükseltme engeli, rol iptali/CSRF, yayın kilidi, yeni cevap/kaynak, klon, 20 kayıt sayfalama, yanıt kaybı ve iki yönetici yazma yarışı geçti. Rol kontrolünü kaldıran mutasyon yakalandı ve geri yüklendi; 11 yönetim DB testi geçti. Silinen aktör audit hatası önce başarısız testle gösterilip düzeltildi.
- Gerçek Google oturumunda sentetik soru klonu, kaynak/kademe/alias düzenlemesi ve kayıt, `A. Turan` için DB'de 60 puanlı kabul, sürüm kilidi ve 8 Kasım sentetik beşli planlaması doğrulandı. Eski günlük beşli ve 500 puanlık sonuç korundu. Eksik yeni soruda yayın kapalıydı. Rol iptalinde UI kapandı ve onaylı rol geri kuruldu. 360 CSS pikselde taşma yoktu.
- Yerel mevcut DB'ye 11/12 migration'ları ve 35 soruluk inceleme girdisi uygulandı; 35 sorunun tamamı puansız/yayıma kapalı kaldı. Araştırma JSON/Markdown dosyaları değiştirilmedi. Hosted DB/dağıtım, yeni bağımlılık/servis veya ücretli plan yok. [Rehber](YONETIM_PANELI.md), [ADR 0006](decisions/0006-yonetici-yetkisi-ve-icerik-komutlari.md).

## Sıradaki uygulama işi

Planın **0–11. adımları uygulandı**. **12. adım: Dağıtım ve kabul denemesi** sürüyor. K43 ile kullanıcı beta/davet kapısı istemedi; ayrı `doksana` Worker'ı ve `https://doksana.app` hedefini seçti, alan adını Cloudflare üzerinden satın aldığını bildirdi. Önceki `doksana-beta` Worker'ı kaldırıldı; diğer uygulama/ortak workers.dev alt alanı değiştirilmedi. K41 artık geçersiz; K42'deki mevcut Supabase projesi korunur.

`a62b292` kaynağı `doksana.app` custom domain üzerinde ayrı `doksana` Worker olarak dağıtıldı; HTTPS HTML/JS/API ve yetkisiz yönetim reddi doğrulandı. Kullanıcı Supabase dönüş ayarını ekledi; Google giriş başlangıcı doğru callback/PKCE ile sağlayıcıya ulaştı. Yerel DNS yayılımı henüz tarayıcı açılışına izin vermiyor. [PR #11](https://github.com/oonacitarhan/doksana/pull/11) kullanıcı tarafından merge edildi (`025920b`). Hosted PostgreSQL 17 / eu-west-1 havuzuna 1–20 migration uygulandı; kurulum öncesi şifreli yedek ayrı PG17'de açıldı. Kullanıcı isteğiyle 50 soruluk paket hosted DB’ye 50 taslak/1541 cevap olarak aktarıldı; editoryal puan, yön ve kaynak bağları korundu. Gerçek normalleştiricide alias çakışması 0, tekrar aktarım ikinci kayıt üretmiyor. K45 ile inceleme onayı/kaynak alanları ve yeni revizyon iş akışı kaldırıldı; mevcut 50 soru hazır kabul edilir. Günlük yayın seçimi kullanıcıdadır. Takvim tüm sayfaları yükler; planlama seçilen içerikleri otomatik sabitler. Aktarım ve panel kabulü [içerik rehberinde](ICERIK_SEMASI.md). Canlı cron 22.30 İstanbul kaydında bütün bakım görevleri ve boş hesap silme kuyruğuyla başarılı çalıştı. Tam Google hesap dönüşü, ilk gerçek beşli ve fiziksel cihazlar bekliyor. `deploy:check`, güvenli `deploy`/`db:hosted` komutları ve `test:load` 100 tam maç denemesi hazır. Ücretli plan açılmadı; maliyet/gerçek genel yayın kabulü otomatik tamamlanmış sayılmaz. 57 hızlı ve 126 DB/HTTP/migration testi, içerik önizlemesi, lint/tür/build ve yüksek/kritik audit kontrolü [CI’da geçti](https://github.com/oonacitarhan/doksana/actions/runs/42279055113). Ayrıntılar [dağıtım rehberinde](DAGITIM.md).

## Uygulanan 11. adım: İşletim ve güvenlik

- K39/K40 kullanıcı tarafından seçildi: antrenman ayrıntıları ve yarım turlar şimdilik korunur; normalize gönderimlerin 30 günü değişmez. Hesaba bağlanmamış misafir tur/sonuçları son etkinlikten 30 gün sonra silinir. Hesap resmî sonuçları/son-en iyi özetleri hesap ömrünce kalır.
- 10 dakikalık Worker cron: sınırlı resmî gün kapanışı, 30 günlük gönderim, 14 günlük audit/işletim, Auth, rate ve misafir temizliği. Resmî süre yine atomik DB saatine bağlıdır. Kamu RPC/raw tablolar kapalıdır. Sınırlı sayı dışında kalan işler sonraki çalışmaya kalır; panelde görünür.
- Ağ/Google ve kanonik oyuncu için ayrı atomik sayaçlar; günlük HMAC ve bağımsız `RATE_LIMIT_SECRET`. Güvenilir başlık/ayar/DB yoksa genel ortamda 503; kotada 429 + Retry-After. 100 ayrı oyuncu ortak ağda tur açtı; ayrıca 100 ayrı sentetik Google girişi sınandı. Eski OAuth ağ eşiği 20/10 dakika ortak ağı gereksiz sınırladığı için 150/10 dakikaya çıktı; ağın 300/15 dakika giriş+callback sınırı sürer. Yerel sonuç üretim kapasite garantisi değildir.
- `/yonetim` İşletim sekmesi DB boyutu, 14 günlük yayın boşluğu, bakımın eksik/25 dakikadan eski olması ve bekleyen işleri gösterir. Aylık sağlayıcı kullanımı/faturası ölçülmez; fatura bildirimi alıcısı ve sağlayıcı ayarları dağıtımda doğrulanacak. API/statik CSP ve HTTPS HSTS; sorgu dizgeleri gizli, invocation/trace logları kapalı. Sağlayıcı Workers Logs en fazla 7 gün; DB işletim/audit 14 gündür.
- Hesap silmede kullanıcının açık onayı, bütün cihazların iptali, yeniden giriş engeli ve dayanıklı kuyruk; Auth hard delete sonrası oyun FK zinciri, ilgili audit/OAuth ve iş UUID'si kaldırılır. Kesintide veri kalır ve yeniden denenir. Gerçek Auth + geçici yerel oyun birleşiminde silme kapalıdır; gerçek kullanıcı hesabı silinmedi. Yeni Auth admin sırrı yerelde kurulmadı.
- Anahtar rotasyon prosedürü eski oturum/OAuth iptali ve yeni girişle aynı turu koruma testini içerir; gerçek oturum anahtarı değiştirilmedi. `pg_dump` şifrelenip ayrı boş DB'ye geri yüklendi; 500 puan ve yetkiler doğrulandı. Geri açmadan önce güncel Auth/silme kayıtlarıyla uzlaştırma zorunludur. Gerçek yedek takvimi/konumu henüz kurulmadı.
- Doğrulama: 50 hızlı test, gerçek DB/HTTP/migration testleri, lint/tür/build ve yüksek/kritik audit kontrolü; 35 inceleme sorusu hâlâ yayıma kapalı. Hesap dışlama mutasyonu testte yakalandı ve geri yüklendi. Gerçek yerel yönetici oturumuyla işletim raporu ve kapalı hesap silme durumu görüldü; dar görünümde yatay taşma yoktu. Üretim statik/API başlıkları ve CSP konsolu ayrıca kontrol edildi.
- Yerel mevcut oyun DB'sine 13–19 migration'ları uygulandı; hesap/oturum/yönetici ve 500 puan korunur. Araştırma havuzu değiştirilmedi; hosted oyun migration/dağıtımı, yeni servis/bağımlılık veya ücretli plan açılmadı. Yerel bağımsız rate anahtarı Git dışındaki `.dev.vars` ve özel dev ayarında kalır. [İşletim rehberi](ISLETIM_VE_GUVENLIK.md), [ADR 0007](decisions/0007-isletim-ve-veri-yasam-dongusu.md).

## Sıradaki işin yayın sınırları

**Ek yayın engeli:** K26/K29 toplu içerik hatası düzeltmesi henüz uygulanmadı. Kontrol raporu, süre içindeki ilk geçerli tarihsel gönderim, eski/yeni sonuç/gerekçe, idempotent düzeltme sürümü ve sıralamanın tutarlı geçişi genel yayından önce ayrı zorunlu dilimde tamamlanmalı. 30 gün sonrası yeniden değerlendirme sınırı açıklanmalı; normal panel klonu bu işin yerine geçmez.

Kullanıcı mevcut PR'ı merge edip devam talimatı verdiğinde başla. Önce Git durumunu ve güncel talimatları kontrol et; `.dev.vars` içeriğini göstermeden varlığını doğrula, kullanıcı değişikliklerini koru. Üretim hostu, hosted oyun şeması, üretim yönetici yetkisi ve fiziksel cihaz kontrolleri henüz tamamlanmış sayılmaz.

Üretim havuzuna rastgele puan atama. Test/prototipte sentetik olarak açıkça işaretlenmiş sorular kullanılabilir; gerçek soruların editör değerlendirmesi ve kaynak eşlemesi ayrı tamamlanır. Resmî süre/puan ve sahiplik otoritesi sunucudur; Türkçe eşleme için mevcut DB fonksiyonu kullanılır.

Her tamamlanan mantıksal adımda uygun doğrulama, odaklı commit ve push yapılır. Paket komutları [README](../README.md) ve `package.json` içinde. Güncel resmî belgeler ve gerçekten kullanılabilir beceriler kullanılır; henüz olmayan servis veya performans sonucu varsayılmaz.

## Daha sonra doğrulanacak ayrıntılar

Kullanıcı Supabase projesi ve Google istemcisini hazırladı; gerçek Auth yerelde sınandı. Cloudflare hesap/dağıtım yetkisi, yönetici hesapları, alan adı, veri sorumlusu/iletişim bilgileri ve üretim sağlayıcı ayarları dağıtım adımında doğrulanmalıdır. DB’nin Avrupa bölgesi, ağ gecikmesi, paket sürümleri, rate limit eşikleri ve gerçek fatura dağıtım/prototip adımında doğrulanır. Ölçülmüş performans veya kesin kart tahsilatı iddiası yoktur.

Soru havuzu hâlâ inceleme verisidir: 35 soru, 346 geçerli cevap kaydı, 37 kaynak; puan/nadirlik alanları editör ataması yapılmadığından boştur. Planın kabulü cevaplara puan atanmış veya soru sürümleri yayımlanmış olduğu anlamına gelmez.

## Yeni chat’te kullanılabilecek devam mesajı

> Doksana uygulamasına devam edelim. Önce AGENTS.md, docs/GELISTIRME_DEVRI.md, docs/UYGULAMA_PLANI.md ve kabul edilmiş ADR 0001’i oku. Planın 11. adımı uygulandı; 12. adımda K43 uyarınca beta kullanma, ayrı doksana Worker ve doksana.app alan adıyla devam et. Alan adı satın alındı; gerçek içerik/Google/cihaz kabulü henüz tamamlanmadı. Ücretli planı etkin varsayma. Her tamamlanan adımı doğrula, commit et ve GitHub’a gönder. Türkçe iletişim kur.

## 7 Kasım 2026: Oyun arayüzünü sadeleştirme

- Hareket seçicisi ve ona bağlı durum/CSS kaldırıldı; işletim sisteminin azaltılmış hareket tercihi uygulanmaya devam eder.
- İstanbul günü/saati ibareleri, hazır olunca başlatma hatırlatmaları, günlük tek tur açıklaması ve tur sonunda yenileme açıklaması kaldırıldı. Tarihler, soru başlatma düğmesi ve 30 saniye bilgisi korunur.
- Beş penaltının haritasındaki soru numaraları ve etiket kutuları kaldırıldı; yalnız gol noktaları görünür.
- Doğrulama: `npm run check` geçti (24 dosyada 67 test, lint, tür ve üretim derlemesi). Playwright/Chromium ile sentetik API yanıtları kullanılarak 1280 ve 390 px başlangıç/sonuç ekranları doğrulandı: istenen metinler ve seçici yok, haritada numarasız beş gol noktası var, yatay taşma veya tarayıcı hatası yok. Sunucu oyun kuralları değişmedi.

## 7 Kasım 2026: Main sonrası otomatik Cloudflare dağıtımı

- Kullanıcının isteğiyle mevcut Doğrulama workflow’una `kontrol` başarısına bağlı `dagitim` işi eklendi; yalnız main push’unda çalışır. PR’lar dağıtılmaz ve ajan PR birleştirmez.
- Hedef denetiminden geçen frontend/Worker mevcut Cloudflare sırlarıyla dağıtılır; sonrasında HTTPS sağlık kontrolü ve commit özeti üretilir. Üretim çalışması yeni push nedeniyle iptal edilmez. DB migration/yedek akışı ayrıdır.
- `npm run check` (24 dosya/67 test, lint/tür/build), YAML ve shell sözdizimi/koşul denetimleri, workflow içindeki gerçek hedef doğrulaması ve Wrangler dry-run geçti.
- GitHub entegrasyonu Actions secret listeleme ve public-key API’lerinde 403 verdi. İki secret’ın kurulması ve main sonrası ilk gerçek dağıtım bekliyor. Canlıya dağıtım yapılmadı. [Kurulum rehberi](OTOMATIK_DAGITIM.md).

## 7 Kasım 2026: K48 — testler yalnız birleştirmeden sonra

- Kullanıcı uzun GitHub kontrolleri nedeniyle PR öncesi test istemedi. Workflow yalnız `push.branches: [main]` ile tetiklenir; PR olayları ve diğer dallara push kontrol başlatmaz. PR öncesi test paketleri çalıştırılmaz; kod incelemesi/statik kontrol yapılabilir.
- Lint, türler, birim/DB/yük testleri, içerik incelemesi, üretim derlemesi ve yüksek/kritik bağımlılık kontrolü korunur. `dagitim`, `needs: kontrol` ve main koşuluyla yalnız başarıdan sonra çalışır. Main çalışmaları/üretim dağıtımı iptal edilmez.
- Test paketi çalıştırılmadı. YAML statik olarak okundu; yalnız main tetikleyicisi, bütün kontrol komutları ve dağıtım bağı doğrulandı. Main dalı `protected:false`; zorunlu PR status check listesi boş, etkin ruleset yok. Klasik koruma ayrıntısı API'si 403 verse de dal metadata'sı korumanın kapalı olduğunu doğruladı. [Akış](OTOMATIK_DAGITIM.md).

## 7 Kasım 2026: K49 — mobil giriş ve nadirlik

- PR #26 sonrası main kontrolünde sahne testi başarısız oldu: SVG `title` içindeki parçalı React çocukları statik çıktıda boş başlık ürettiği için bölge/yön açıklaması yoktu. Başlık tek metin ifadesine çevrildi; mevcut bölge/puan beklentisi korunur. Önceki dağıtım bu başarısızlık nedeniyle çalışmadı. Düzeltmede statik kontrol yapılır; K48 gereği PR öncesi test paketi çalıştırılmaz.
- Aynı PR'daki kullanıcı düzeltmesi: hazır soru ekranındaki teşvik/hazırlık metinleri kaldırıldı; boş soru satırı da kaldırılarak alan sahneye bırakıldı. Başlat düğmesi ve süre açıklaması formda korunur. TypeScript, hedefli ESLint ve diff kontrolü geçti; test paketi çalıştırılmadı.
- Oyuncu ekranından kapsam açıklaması kaldırıldı; yönetim/API alanı korunur. Tek input tur boyunca bağlı kalır; gönderimde/soru geçişinde kaldırılmaz veya salt okunur yapılmaz. Odağı ağdan önce kullanıcı hareketinde almak ve `visualViewport` tabanlı mobil odak görünümü soru/sahne/cevap/gönderimi aynı ekranda tutar. Küçült süreyi durdurmaz.
- İlk girişte beş nadirlik kademesi ve 20–100 puan ilişkisi anlatılır. Golde büyük puan, nadirlik etiketi/göstergesi, kanonik ad, kısa kutlama ve konfeti vardır; sistemin azaltılmış hareket tercihi korunur. Sunucu puanı, süre ve eşleştirme değişmez; migration veya yeni bağımlılık yoktur.
- K48 gereği test paketi çalıştırılmadı. TypeScript ve hedefli ESLint geçti. Sentetik Chromium görsel incelemesinde 390×430/375×320 alanlarda temel öğeler sığdı; iki gol sonrası aynı input ve odak korundu, kapsam/yatay taşma/konsol hatası görülmedi. Fiziksel telefon klavyesi henüz doğrulanmadı. Güncellenen sahne testi main sonrası çalışacak. [Ayrıntılar](PENALTI_DENEYIMI.md).

## 7 Kasım 2026: K50 — sade sorular, 2025–26 sınırı

- PR #28 sonrası main çalışmasında yeni regresyonun kurulum verisi `editor_notu` içermediği için içe aktarım NOT NULL koşulunda durdu (149 DB testi geçti, 1 başarısız). Testin önceki sürüm fixture'ına boş editör notu eklendi; üretim migration'ı değiştirilmedi. Başarısız çalışma nedeniyle canlı içerik aktarımı/dağıtım yapılmadı; K48 gereği bu düzeltme PR öncesi test paketiyle çalıştırılmadı.
- Aktif 50 soru sadeleştirildi; genel sorular 2025–26 sonuna genişletildi, özel sezon/dönem/turnuvalar korundu. Genel tarih aralığı soru metninden çıkarıldı; girişte ortak bilgi sınırı tek satırla açıklanır. JSON/Markdown birlikte güncellendi; 35 soruluk eski araştırma değiştirilmedi.
- RSSSF'nin son iki sezon tabloları, TFF gol kralları ve Galatasaray'ın resmi Avrupa arşivi incelendi. 67 cevap kaydı eklendi: toplam 1608. Eski cevap puan/yön/alias'ları korunur; yeni puanlar editoryaldir, ölçüm değildir.
- 24. migration mevcut son sürümlerden 50 yeni taslak üretir; eski yayın/takvim/sonuçlara dokunmaz. Mevcut editör değişiklikleri ve kısa adları klonlanır. Hiç havuz yoksa kurulum boş geçer, kısmi havuzda işlem durur. Dosya özeti ikinci çalıştırmada yeni sürüm üretmez. Canlı aktarım henüz yapılmadı; kullanıcı PR'ı birleştirip main doğrulaması geçtikten sonra şifreli yedek/PG17 geri yükleme provasıyla ayrıca uygulanmalı.
- K48 gereği test paketi veya SQL migration çalıştırılmadı. TypeScript (uygulama/araçlar), hedefli ESLint, diff ve statik içerik eşitliği kontrolü geçti: 50 soru/1608 cevap/67 ekleme; kaynaklar/puan/yön/digest/Markdown/migration tutarlı, tam alias çakışması yok. Yeni DB regresyonu geçmiş yayın/takvim, özel editör tercihleri, yeni cevaplar, eksik havuzda rollback ve tekrarsızlığı main sonrası doğrulayacak. [Ayrıntılar](SORU_GUNCELLEMESI_2025_26.md).

## 7 Kasım 2026: K51 — retro pixel art penaltı

- Ek servis/bağımlılık kullanmadan özgün piksel stadyum, file, saha, projektör, kaleci ve top çizildi. Kalecide üç kare, top/atlayışta kareli hareket, golde piksel panel/kare konfeti ve nadirlik rengi kullanılır. Sonuç haritası aynı stadyuma geçti. Hedef/puan/süre/input/API/DB değişmez.
- TypeScript, hedefli ESLint ve diff kontrolü geçti. K48 gereği test paketi çalıştırılmadı. Sentetik Chromium görsel incelemesinde masaüstü hazır/gol/yanlış, azaltılmış hareket ve 390×430/375×320 mobil oyun akışı incelendi. Başlık dolu, kaleci hareketi azaltılmış modda `none`; iki gol boyunca aynı input/odak korunur, taşma/konsol hatası yok. Fiziksel telefon klavyesi ayrıca doğrulanmalı. [Sahne ayrıntıları](PENALTI_DENEYIMI.md).

## 7 Kasım 2026: K52 — piksel düzeltmeleri, harita ve giriş alanı

- Dar D düzeltildi; harfler eşit 5×7. Kaleci ortak 48×36 zemine bağlı beş kareyle yeniden çizildi; baş/gövde yönü ve iki elin uzanışı tutarlı, iniş pozu var, gölge yerde kalır. Top ve izi aynı 12 kare konumunu kullanır. Hedef/puan/input odağı korunur.
- Haritada her gol için ayrı nokta vardır; tekrarlar ve yakın hedefler kale içinde aralıklı yerleşir. Esas hedef değişmez; gol olmayan soruya nokta eklenmez. İki taraf/tüm kademeler ve beş üst üste gol için regresyonlar yazıldı; K48 nedeniyle henüz çalıştırılmadı.
- iPhone Chrome önerileri için cevap alanı `search` ve açık oyun alanı adıyla, form/alan `autocomplete=off` olarak düzenlendi. Yerel gri araç çubuğunun gizlendiği iddia edilmez; fiziksel cihaz doğrulaması bekler. CSS ile yerel çubuğa müdahale edilmedi.
- TypeScript, hedefli ESLint ve diff kontrolü geçti. Sentetik Chromium'da iki yönde beş kaleci karesi ve gerçek CSS hareketinin altı anı incelendi. Sol/sağ aynı köşede beş gol ve yakın merkez örneklerinde 5/5/5 nokta; iki süresi dolan örnekte 3 nokta görüldü. 375 px haritada noktalar ayrı, 390×430/375×320 oyunda alan/Enter/Gönder ve iki gol boyunca aynı input odağı korundu. Azaltılmış harekette yalnız iniş karesi görünür ve animasyonlar `none`; konsol hatası/taşma yok. Bunlar gerçek iPhone Chrome klavye denemesi değildir. [Ayrıntılar](PENALTI_DENEYIMI.md).

## 7 Kasım 2026: K53 — geniş oyun alanı ve otomatik soru geçişi

- K25'in elle soru geçişi kaldırıldı: ilk Başlat sonrasında yeni gol 2,6 sn, expired 1,2 sn gösterilir; sonraki soru aynı sunucu başlatma API'siyle otomatik açılır. Son soru da sunum bitene kadar input/klavye odağını korur; sonuç kartı ve scroll sonra gelir. Yinelenen sonuç beklemeyi yenilemez; arka planda yeni soru açılmaz. Küçült yaklaşan soruyu bekletir; başlamış sürenin otoritesi sunucudur. İlk/yenilenen sayfada başlangıç kullanıcı dokunuşuyla kalır.
- Görünür Top sende, cevap altındaki boş geri bildirim alanı ve sahne yan şeritleri kaldırıldı. Mobil sahne tam genişlikte; dar kamerada top da görünür. Hesap bağlantısı üst sağda tek kez yüklenir; slogan logo altında GÜNLÜK FUTBOL BİLMECESİ. İstenen hesap açıklaması çıkarıldı; üst/menü/hero boşlukları sıkılaştırıldı.
- TypeScript, hedefli ESLint ve diff kontrolü geçti; K48 gereği test paketi çalıştırılmadı. Sentetik Chromium'da beş soruya yalnız ilk Başlat ile gidildi; sonraki başlangıçlar gol kaydından en az 2,6 sn sonra. Arka planda başlangıç sayısı sabit kaldı. Son gol sırasında sonuç kartı 0, aynı input bağlı ve odaktaydı; ardından sonuç açıldı. 320 px anasayfa, 375×320 ve 390×430 oyun görünümü incelendi; taşma/çalışma zamanı hatası görülmedi. Gerçek iPhone klavyesi ayrıca doğrulanmalı. Yeni geçiş regresyonları main sonrası çalışacak. [Ayrıntılar](PENALTI_DENEYIMI.md).
