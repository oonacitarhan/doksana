# Doksana — geliştirmeye devir

**Tarih:** 5 Kasım 2026. **Durum:** Kullanıcının yeni talimatıyla uygulamaya başlandı; 2. ve 3. adımlar tamamlandı.

## Mevcut durum

- Depo: [oonacitarhan/doksana](https://github.com/oonacitarhan/doksana), ana dal `main`.
- Referans Longshots araştırması, 19 bölümlük uygulama planı, 35 soruluk kaynaklı havuz ve beceri araştırması tamamlandı.
- Kullanıcı planda Workers + Supabase mimarisini ve üç kişilik ücretsiz kapalı betayı seçti. Değiştirmediği bütün önerilerle devam edilmesini açıkça istedi.
- React/TypeScript/Vite arayüzü, Hono Worker, Türkçe başlangıç ekranı, sağlık API’si ve GitHub Actions doğrulaması oluşturuldu. 3. adımda içerik migration’ları, gerçek PostgreSQL testleri ve 35 soruluk inceleme içe aktarımı/önizleme tamamlandı. 4. adımda tek soruluk atomik DB işlemleri eklendi; HTTP/yerel uçtan uca bağlantı ve arayüz sürüyor. Sağlayıcı hesabı/projesi açılmadı; ücretli plan etkinleştirilmedi. Ek beceriler kurulmadı.
- Kullanıcı 5 Kasım 2026’da açıkça planın 2. adımından uygulamaya başlama talimatı verdi; önceki bekleme talimatı kalktı. İskelet PR #1 kullanıcı tarafından merge edildi (`a48a500`); 3. adım PR #2 de kullanıcı tarafından merge edildi (`658eaca`); 4. adımın çalışma dalı `codex/tek-soruluk-tur`.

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

## Sıradaki uygulama işi

Planın **0–3. adımları tamamlandı**. **4. adım: tek soruluk uçtan uca tur** sürüyor. DB dilimi ve gerçek PostgreSQL davranış testleri eklendi; HTTP/RPC bağlantısı ve basit sonuç ekranı tamamlanacak. Önce Git durumunu ve güncel talimatları kontrol et; mevcut kullanıcı değişikliklerini koru. Misafir kimliği, sunucu zamanlayıcı, atomik cevap RPC’si ve basit sonuç akışını ekle. Günlük beşli 5. adımdır.

4. adım için üretim havuzuna rastgele puan atama. Test/prototipte sentetik olarak açıkça işaretlenmiş soru kullanılabilir; gerçek soruların editör değerlendirmesi ve kaynak eşlemesi ayrı tamamlanır. Resmî süre/puan ve sahiplik otoritesi sunucudur; Türkçe eşleme için mevcut DB fonksiyonu kullanılır.

Her tamamlanan mantıksal adımda uygun doğrulama, odaklı commit ve push yapılır. Paket komutları [README](../README.md) ve `package.json` içinde. Güncel resmî belgeler ve gerçekten kullanılabilir beceriler kullanılır; henüz olmayan servis veya performans sonucu varsayılmaz.

## Daha sonra doğrulanacak ayrıntılar

Google/Cloudflare/Supabase hesap sahipliği, yönetici hesapları, alan adı ve veri sorumlusu/iletişim bilgileri dağıtım adımında gerekir. Bunlar şu anda mevcut sayılmaz. DB’nin Avrupa bölgesi, ağ gecikmesi, paket sürümleri, rate limit eşikleri ve gerçek fatura dağıtım/prototip adımında doğrulanır. Ölçülmüş performans veya kesin kart tahsilatı iddiası yoktur.

Soru havuzu hâlâ inceleme verisidir: 35 soru, 346 geçerli cevap kaydı, 37 kaynak; puan/nadirlik alanları editör ataması yapılmadığından boştur. Planın kabulü cevaplara puan atanmış veya soru sürümleri yayımlanmış olduğu anlamına gelmez.

## Yeni chat’te kullanılabilecek devam mesajı

> Doksana uygulamasına devam edelim. Önce AGENTS.md, docs/GELISTIRME_DEVRI.md, docs/UYGULAMA_PLANI.md ve kabul edilmiş ADR 0001’i oku. Planın 3. adımı tamamlandı; 4. adım olan tek soruluk uçtan uca turdan küçük, doğrulanabilir dilimlerle ilerle. Üç kişilik kapalı beta ücretsiz planlarda başlayacak; genel yayından önce ücretli planlara geçilecek. Her tamamlanan adımı doğrula, commit et ve GitHub’a gönder. Türkçe iletişim kur.
