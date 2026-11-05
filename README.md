# Doksana

Türk erkek futbolu hakkında günlük beş soruluk penaltı oyunu. Her soruda 30 saniye var; her doğru cevap gol, önceden belirlenen nadirlik kademesine göre 20–100 puan. En nadir cevaplar doksana gider. Günlük en yüksek puan 500.

**Plan incelendi ve kabul edildi; uygulamaya henüz başlanmayacak.** Mimari React/Vite + Hono/Workers + Supabase. Üç kişilik kapalı beta ücretsiz planlarda, genel yayın Workers Paid + Supabase Pro’ya geçildikten sonra yapılacak. Uygulama henüz geliştirilmedi; altyapı açılmadı.

## İnceleme belgeleri

- [Ayrıntılı tam yığın uygulama planı](docs/UYGULAMA_PLANI.md): kabul edilen ürün kararları, kabul edilen mimari, veri modeli, API, Türkçe cevap eşleme, güvenlik, maliyet, ölçekleme ve aşamalı geliştirme.
- [35 kaynaklı soru ve geçerli cevapların tamamı](research/SORU_HAVUZU_35.md): soru metinleri, kapsam sınırları, kanıtlar ve editör notları.
- [Soru havuzunun JSON karşılığı](research/soru_havuzu_35.json): inceleme verisi; henüz puanlanmış veya yayıma hazır içerik değil.
- [Kabul edilen mimari kararı](docs/decisions/0001-tam-yigin-onerisi.md): React/Vite, Cloudflare Workers ve Supabase seçeneğinin gerekçesi.
- [Geliştirme devri](docs/GELISTIRME_DEVRI.md): yeni chat veya sonraki çalışma için mevcut durum, okunacak belgeler ve ilk uygulama adımı.
- [Beceri rehberi](docs/BECERI_REHBERI.md): mevcut beceriler ve kurulabilecek ek adaylar.

## İlk adım: referans oyun araştırması

[Longshots](https://longshots.app/) referans araştırmasının [ayrıntılı analizi](LONGSHOTS_WEBSITE_ANALYSIS.md) oynanış, puanlama, sorular, arayüz, animasyon, hesaplar, arşiv, paylaşım ve kamuya açık teknik yapıyı kapsar. [Kanıt dizini](research/longshots_evidence_index.json) kaynakları, dosya parmak izlerini ve doğrulama sınırlarını kaydeder. İlk araştırma İngilizce hazırlanmıştır; Doksana planı ve sonraki iletişim Türkçedir.

Araştırma tarihi: **5 Kasım 2026**. Referansın tasarımı ve varlıkları Doksana’ya kopyalanmış değildir.

## Çalışma biçimi

Her tamamlanan adım doğrulanır, odaklı bir commit oluşturulur ve [GitHub deposuna](https://github.com/oonacitarhan/doksana) gönderilir. Planın değiştirilmemiş önerileri kabul edildi. Uygulama, kullanıcının ayrı başlangıç talimatı geldiğinde plandaki küçük adımlarla ilerleyecek.
