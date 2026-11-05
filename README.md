# Doksana

Türk erkek futbolu hakkında günlük beş soruluk penaltı oyunu. Her soruda 30 saniye var; her doğru cevap gol, önceden belirlenen nadirlik kademesine göre 20–100 puan. En nadir cevaplar doksana gider. Günlük en yüksek puan 500.

**Planın 6. adımı tamamlandı: penaltı deneyimi hazır.** Sunucu sonucunu izleyen SVG/CSS sahnesi, beş gol bölgesi, maç sonu haritası, mobil cevap alanı ve azaltılmış hareket seçimi eklendi. İstanbul gününe bağlı sabit beş soru, misafir başına tek resmî tur, soru başına sunucu denetimli 30 saniye ve 500 puanlık toplam gerçek PostgreSQL/PostgREST bağlantısıyla çalışır. Yerel içerik sentetiktir ve kamu sıralamasına yazılmaz; gerçek içerik yayını henüz yapılmadı. Üç kişilik kapalı beta ücretsiz planlarda, genel yayın Workers Paid + Supabase Pro’ya geçildikten sonra yapılacak. Sağlayıcı altyapısı henüz açılmadı; Google girişi sonraki adımda geliştirilecek.

## Yerel çalışma

Node.js 24 (`.nvmrc`) ve npm 11.19.0 kullanılır. Kurulumdan sonra arayüz ve yerel Workers çalışma ortamı tek komutla başlar; hesap, anahtar veya ortam dosyası gerekmez.

```sh
npm ci
npm run dev
```

Arayüz: `http://127.0.0.1:5173/`. Sağlık: `GET /api/health` → `200`, `{"status":"ok","service":"doksana"}` ve `Cache-Control: no-store`. Bu uç nokta yalnız uygulamanın ayakta olduğunu bildirir; DB veya Auth hazırlığını doğrulamaz. Bilinmeyen API yolları Türkçe JSON ile `404` döner.

| Komut | İşlev |
| --- | --- |
| `npm run dev:game` | Docker ile geçici PostgreSQL/PostgREST ve oynanabilir sentetik beşli |
| `npm run dev` | Arayüz ve API, aynı yerel adreste; kaynak değişiklikleri canlı yenilenir |
| `npm run check` | ESLint, üç ayrı TypeScript kapsamı, 21 hızlı test, istemci ve Worker derlemesi |
| `npm run test:db` | 48 gerçek PostgreSQL, HTTP/RPC ve migration testi; Docker gerekir |
| `npm run build` | `dist/client` ve `dist/worker` üretim çıktıları |
| `npm run preview` | Önceden derlenmiş uygulamayı `http://127.0.0.1:4173/` adresinde çalıştırır |
| `npm audit` | Tüm bağımlılıklar; geliştirme araçlarının bulguları da görünür |
| `npm audit --omit=dev` | Üretim bağımlılıkları |

`src/` tarayıcıya giden arayüz, `worker/` sunucu API’sidir. Araştırma JSON’u istemciye aktarılmaz. Cloudflare Vite eklentisi yerelde gerçek Workers çalışma ortamını kullanır; `/api` ve `/api/*` yönlendirmeleri SPA HTML geri dönüşüne düşmez. [Resmî kurulum kaynağı](https://developers.cloudflare.com/workers/vite-plugin/tutorial/).

GitHub Actions push ve pull request üzerinde lockfile ile kurulum, `npm run check`, `npm run test:db`, içerik inceleme raporu ve yüksek/kritik bağımlılık bulgusu kontrolü çalıştırır. Dağıtım yapmaz. `.npmrc` bağımlılık kurulum betiklerini kapatır; bu iskelet platforma özel optional paketlerle betiksiz kurulup doğrulandı. Yeni bağımlılıklar için bu korumayı kaldırmadan betik gereksinimi ayrıca incelenir. Gizli değerler `.env*` / `.dev.vars*` içinde kalır ve Git’e girmez.

5 Kasım 2026 denetiminde üretim bağımlılıklarında bulgu yoktur. Geliştirme zincirindeki `minimatch@10.2.6`, [GHSA-g3hv-75wg-m249](https://github.com/advisories/GHSA-g3hv-75wg-m249) nedeniyle toplam 10 orta seviye kayıt üretir. Saldırı, dışarıdan sağlanan glob desenini gerektirir; mevcut lint/TypeScript desenleri depoda sabittir ve paket üretim çalışma yoluna girmez. Üst bağımlılıklar henüz düzeltilmiş ana sürümü seçmediği için zorlayıcı ana sürüm override/downgrade uygulanmadı. **Yeniden inceleme:** 12 Kasım 2026 veya ilk bağımlılık güncellemesi/genel yayın öncesi, hangisi önceyse. Bu tarih otomatik görev oluşturmaz.

## Günlük beşli denemesi

Çalışan Docker ile `npm run dev:game` komutunu kullan. `http://127.0.0.1:5173/` adresinde beş soruyu ayrı ayrı başlat, cevap yaz ve 500 üzerinden toplamı gör. Yenileme yeni süre vermez; yanlış cevap kalan sürede yeniden denenebilir. Süre ve puanı DB belirler; İstanbul 00.00’da bitmemiş sorular 0 olur. Araştırmadaki 35 soru bu denemeye yayımlanmaz.

Komut geçici test DB’si oluşturur; `Ctrl+C` yalnız bu oturumun kaynaklarını kapatır. Yeniden başlatma yeni bir sentetik ortamdır. Ayrıcalıklı anahtarlar yalnız sunucuda ve Git dışında üretilir; hesap veya bulut hizmeti gerekmez. Ağ, çerez, API ve doğrulama sınırları [günlük beşli rehberinde](docs/GUNLUK_BESLI.md).

Sahne kaydedilmiş golün kademesini ve yönünü gösterir; animasyon sonraki soruyu veya puanı bekletmez. Hareket seçimi sistem ayarına uyar veya azaltılabilir. Maç sonu haritasında aynı hedefe gelen goller birlikte numaralanır. Mobil ve erişilebilirlik doğrulama sınırları [penaltı deneyimi rehberinde](docs/PENALTI_DENEYIMI.md).

## Kaynaklı içeriği yerelde inceleme

Çalışan Docker ile `npm run test:db` gerçek PostgreSQL testlerini çalıştırır. `npm run content:preview` geçici DB’de 35 soruyu içe aktarır ve `http://127.0.0.1:4174/` adresinde tam cevap/kaynak önizlemesini açar. Yalnız rapor dosyaları için `npm run content:review` kullanılır. Ayrıntılar [içerik şeması ve test rehberinde](docs/ICERIK_SEMASI.md).

**35 soru, 346 cevap, 204 varlık, 37 kaynak.** Puan/nadirlik alanları boş; tüm soruların yayını engelli. İnceleme onayı veya kaynak doğrulaması otomatik yapılmaz. Araştırma verisi uygulamanın tarayıcı paketine girmez.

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

Her tamamlanan adım doğrulanır, odaklı bir commit oluşturulur ve [GitHub deposuna](https://github.com/oonacitarhan/doksana) gönderilir. Planın değiştirilmemiş önerileri kabul edildi. Kullanıcının devam talimatıyla 6. adım tamamlandı. Sıradaki dilim 7. adım: Google ve senkronizasyon; güncel sınırlar geliştirme devrinde kayıtlı.
