# Doksana — geliştirmeye devir

**Tarih:** 5 Kasım 2026. **Durum:** Plan kabul edildi; kullanıcı uygulamaya henüz başlanmamasını istedi.

## Mevcut durum

- Depo: [oonacitarhan/doksana](https://github.com/oonacitarhan/doksana), ana dal `main`.
- Referans Longshots araştırması, 19 bölümlük uygulama planı, 35 soruluk kaynaklı havuz ve beceri araştırması tamamlandı.
- Kullanıcı planda Workers + Supabase mimarisini ve üç kişilik ücretsiz kapalı betayı seçti. Değiştirmediği bütün önerilerle devam edilmesini açıkça istedi.
- Uygulama kodu, paket iskeleti, migration veya CI henüz oluşturulmadı. Sağlayıcı hesabı/projesi açılmadı; ücretli plan etkinleştirilmedi. Ek beceriler kurulmadı.
- Şu andaki iş belgeleri tutarlı hale getirmek ve GitHub’a göndermek. Bu devir belgesi tek başına uygulamaya başlama talimatı değildir.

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

## Başlama talimatı geldiğinde ilk iş

Planın **0 ve 1. adımları tamamlandı**. Sıradaki uygulama işi **2. adım: iskelet ve yerel çalışma**. Önce Git durumunu ve güncel talimatları kontrol et; mevcut kullanıcı değişikliklerini koru. Kısa ömürlü bir dal gerekiyorsa `codex/` önekini kullan.

İlk dilim: seçilen TypeScript/React/Vite/Hono yapısının yerel çalışması, Türkçe başlangıç ekranı, sağlık uç noktası ve uygun temel CI doğrulaması. Tek soruluk oyun mantığı planın sonraki adımıdır. Bütün oyunu tek büyük değişiklikte oluşturma. İlgili güncel resmî kurulum belgeleri ve gerçekten kullanılabilir beceriler okunmalı; paket sürümü ve komut uydurulmamalı.

Her tamamlanan mantıksal adımda uygun test/derleme veya belge kontrolü, commit ve push yapılır. Yeni chat, Git deposundaki dosyaları okuyarak kabul edilmiş bağlamı yeniden kurmalıdır; eski chat’in bütün konuşmasının otomatik aktarılacağını varsaymamalıdır.

## Daha sonra doğrulanacak ayrıntılar

Google/Cloudflare/Supabase hesap sahipliği, yönetici hesapları, alan adı ve veri sorumlusu/iletişim bilgileri dağıtım adımında gerekir. Bunlar şu anda mevcut sayılmaz. DB’nin Avrupa bölgesi, ağ gecikmesi, paket sürümleri, rate limit eşikleri ve gerçek fatura dağıtım/prototip adımında doğrulanır. Ölçülmüş performans veya kesin kart tahsilatı iddiası yoktur.

Soru havuzu hâlâ inceleme verisidir: 35 soru, 346 geçerli cevap kaydı, 37 kaynak; puan/nadirlik alanları editör ataması yapılmadığından boştur. Planın kabulü cevaplara puan atanmış veya soru sürümleri yayımlanmış olduğu anlamına gelmez.

## İleride yeni chat’te kullanılabilecek başlangıç mesajı

Bu mesaj ancak kullanıcı uygulamaya başlamaya karar verdiğinde kullanılmak içindir:

> Doksana uygulamasına başlayalım. Önce AGENTS.md, docs/GELISTIRME_DEVRI.md, docs/UYGULAMA_PLANI.md ve kabul edilmiş ADR 0001’i oku. Planın 2. adımından küçük, doğrulanabilir dilimlerle ilerle. Üç kişilik kapalı beta ücretsiz planlarda başlayacak; genel yayından önce ücretli planlara geçilecek. Her tamamlanan adımı doğrula, commit et ve GitHub’a gönder. Türkçe iletişim kur.
