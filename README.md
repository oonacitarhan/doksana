# Doksana

Türk erkek futbolu hakkında günlük beş soruluk penaltı oyunu. Her soruda 30 saniye var; her doğru cevap gol, önceden belirlenen nadirlik kademesine göre 20–100 puan. En nadir cevaplar doksana gider. Günlük en yüksek puan 500.

**Planın 2–11. adımları uygulandı; dağıtım ve kabul kontrolleri sürüyor.** K43 ile beta/davet kapısı kaldırıldı. Ayrı `doksana` Worker, satın alınan [doksana.app](https://doksana.app/) alan adına dağıtıldı; mevcut Supabase projesinde oyun şeması kuruldu. Gerçek içerik yayını, hosted Google/cihaz kabulü ve ücretli genel yayın geçişi henüz tamamlanmadı.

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
| `npm run check` | ESLint, üç ayrı TypeScript kapsamı, hızlı testler, istemci ve Worker derlemesi |
| `npm run test:db` | Gerçek PostgreSQL, HTTP/RPC, migration ve yük testleri; Docker gerekir |
| `npm run db:https` | Buluttan HTTPS DB kontrolü; `--backup` şifreli yedek/restore, `--apply` yedek sonrası migration |
| `npm run build` | `dist/client` ve `dist/worker` üretim çıktıları |
| `npm run preview` | Önceden derlenmiş uygulamayı `http://127.0.0.1:4173/` adresinde çalıştırır |
| `npm audit` | Tüm bağımlılıklar; geliştirme araçlarının bulguları da görünür |
| `npm audit --omit=dev` | Üretim bağımlılıkları |

`src/` tarayıcıya giden arayüz, `worker/` sunucu API’sidir. Araştırma JSON’u istemciye aktarılmaz. Cloudflare Vite eklentisi yerelde gerçek Workers çalışma ortamını kullanır; `/api` ve `/api/*` yönlendirmeleri SPA HTML geri dönüşüne düşmez. [Resmî kurulum kaynağı](https://developers.cloudflare.com/workers/vite-plugin/tutorial/).

GitHub Actions yalnız PR birleştirildikten sonra `main` push'unda lockfile ile kurulum, `npm run check`, `npm run test:db`, içerik inceleme raporu ve yüksek/kritik bağımlılık bulgusu kontrolü çalıştırır. PR ve diğer dallara push test başlatmaz. Bütün kontroller başarılıysa `dagitim` işi arayüzü ve Worker’ı Cloudflare’e yükleyip canlı sağlık kontrolünü çalıştırır; başarısızsa mevcut canlı sürüm korunur. Bunun için iki Actions secret gerekir; [otomatik dağıtım kurulumu](docs/OTOMATIK_DAGITIM.md). `.npmrc` bağımlılık kurulum betiklerini kapatır; bu iskelet platforma özel optional paketlerle betiksiz kurulup doğrulandı. Yeni bağımlılıklar için bu korumayı kaldırmadan betik gereksinimi ayrıca incelenir. Gizli değerler `.env*` / `.dev.vars*` içinde kalır ve Git’e girmez; yalnız değersiz `.dev.vars.example` şablonu izlenir.

5 Kasım 2026 denetiminde üretim bağımlılıklarında bulgu yoktur. Geliştirme zincirindeki `minimatch@10.2.6`, [GHSA-g3hv-75wg-m249](https://github.com/advisories/GHSA-g3hv-75wg-m249) nedeniyle toplam 10 orta seviye kayıt üretir. Saldırı, dışarıdan sağlanan glob desenini gerektirir; mevcut lint/TypeScript desenleri depoda sabittir ve paket üretim çalışma yoluna girmez. Üst bağımlılıklar henüz düzeltilmiş ana sürümü seçmediği için zorlayıcı ana sürüm override/downgrade uygulanmadı. **Yeniden inceleme:** 12 Kasım 2026 veya ilk bağımlılık güncellemesi/genel yayın öncesi, hangisi önceyse. Bu tarih otomatik görev oluşturmaz.

## Günlük beşli denemesi

Çalışan Docker ile `npm run dev:game` komutunu kullan. `http://127.0.0.1:5173/` adresinde beş soruyu ayrı ayrı başlat, cevap yaz ve 500 üzerinden toplamı gör. Yenileme yeni süre vermez; yanlış cevap kalan sürede yeniden denenebilir. Süre ve puanı DB belirler; İstanbul 00.00’da bitmemiş sorular 0 olur. Araştırmadaki 35 soru bu denemeye yayımlanmaz.

Komut geçici test DB’si oluşturur; `Ctrl+C` yalnız bu oturumun kaynaklarını kapatır. Yeniden başlatma yeni bir sentetik ortamdır. Ayrıcalıklı anahtarlar yalnız sunucuda ve Git dışında üretilir; hesap veya bulut hizmeti gerekmez. Ağ, çerez, API ve doğrulama sınırları [günlük beşli rehberinde](docs/GUNLUK_BESLI.md).

Sahne kaydedilmiş golün kademesini ve yönünü gösterir; animasyon sonraki soruyu veya puanı bekletmez. Hareket seçimi sistem ayarına uyar veya azaltılabilir. Maç sonu haritasında aynı hedefe gelen goller birlikte numaralanır. Mobil ve erişilebilirlik doğrulama sınırları [penaltı deneyimi rehberinde](docs/PENALTI_DENEYIMI.md).

## Google ile yerel deneme

[Kurulum rehberini](docs/GOOGLE_VE_SENKRONIZASYON.md) izleyip `.dev.vars.example` şablonunu Git dışındaki `.dev.vars` dosyasına kopyala. Google Client ID/Secret Supabase panelinde; uygulama anahtarları yalnız yerel dosyada kalır. `npm run dev:game` gerçek Auth ile geçici sentetik oyun DB'sini birlikte kullanabilir. Bu komut hosted DB'ye migration/yayın yüklemez; yeniden başlatma yerel oturumları siler. Sağlayıcı ayarı olmadan misafir denemesi çalışır.

Google ile giriş başlamış sorunun süresini durdurmaz. Hesapta bugünün turu varsa misafir puanı onun yerine geçmez. Çıkış yalnız bu cihazı kapatır. [ADR 0003](docs/decisions/0003-google-ve-sunucu-oturumlari.md) oturumların sunucuda tutulma gerekçesini ve işletim işlerini açıklar.

## Arşiv antrenmanı

Google ile giriş yaptıktan sonra `/arsiv` bitmiş yayınları ve kendi sonuçlarını gösterir. Her yeni deneme ayrı turdur; yarım antrenmana devam etmek süreyi sıfırlamaz. Son ve en iyi özetler ayrı tutulur, günlük resmî puana eklenmez. `dev:game` dün/bugün/yarın sentetik yayınları kurar; arşivde yalnız dün görünür. [Arşiv rehberi](docs/ARSIV.md), API sınırını ve doğrulama kanıtını; [ADR 0004](docs/decisions/0004-arsiv-ve-antrenman-sonuclari.md) veri modelini açıklar.

## Sıralama ve paylaşım

`/hesap` sayfasında 3–24 karakterlik Türkçe harf/rakam/alt çizgili takma ad seçilir. Türkçe/ASCII ve harf büyüklüğü benzersizlikte eşdeğerdir. `/siralama` bugün veya seçilen gün için üst 50 ve oturum sahibinin sırasını sunar. Sentetik yerel yayınlarda liste açılmaz; gerçek puan gibi gösterilmez. Tamamlanan günlük ve arşiv turlarında PNG indir, metni kopyala veya cihazın desteklediği yerel paylaşımı kullan. Ayrıntılar [sıralama/paylaşım rehberinde](docs/SIRALAMA_VE_PAYLASIM.md); fiziksel iOS/Android dosya paylaşımı beta öncesi sınanmalıdır.

## İçerik yönetimi

`/hesap` üzerinden `/yonetim` sayfasına geçilir. Google hesabı tek başına yetmez; ilk yönetici DB sahibi tarafından açıkça yetkilendirilir. Yerel denemede mevcut hesap kullanıcı onayıyla yetkilendirildi; üretim rolü ayrı kurulmalıdır. Taslak düzenleme, kaynak/alias/puan denetimi, yeni revizyon, eşleşme önizlemesi, beşli takvimi ve gerekçeli işlem günlüğü [yönetim paneli rehberinde](docs/YONETIM_PANELI.md) açıklanır. Araştırmadaki 35 soru hâlâ puansız ve yayıma kapalı inceleme verisidir.

## İşletim ve güvenlik

`/yonetim` → **İşletim** bakım gecikmesini, eksik yayınları, DB boyutunu ve temizleme kuyruklarını gösterir. 10 dakikalık cron ile resmî gün kapanışı, 30/14 günlük saklama ve hareketsiz misafir temizliği; ortak ağ/oyuncu istek sınırları hazırdır. Antrenman ayrıntıları şimdilik korunur. Hesap silme yalnız uygun sağlayıcı ayarında açık onayla çalışır; gerçek Auth + geçici yerel oyun birleşiminde kapalıdır. Anahtar yenileme ve yedek/restore işlemleri [işletim rehberinde](docs/ISLETIM_VE_GUVENLIK.md), kararlar [ADR 0007](docs/decisions/0007-isletim-ve-veri-yasam-dongusu.md) içindedir. Hosted cron/yedek/fatura bildirimleri henüz kurulmuş sayılmaz.

## Dağıtım ve yük denemesi

Telefondan devam edilebilen ortam, HTTPS DB komutları ve canlı sağlık erişimi [bulut geliştirme rehberinde](docs/BULUT_GELISTIRME.md) açıklanır.

`npm run deploy:check` Git dışındaki `.dev.vars` bağlantı ayarlarını sırları göstermeden denetler. `npm run test:load` yalıtılmış geçici DB üzerinde 100 oyuncunun tam maçını ölçer; gerçek projeye yük göndermez. Sonuçlar ve henüz yapılmamış katılımcı/cihaz kontrolleri [dağıtım rehberinde](docs/DAGITIM.md).

## Kaynaklı içeriği yerelde inceleme

Çalışan Docker ile `npm run test:db` gerçek PostgreSQL testlerini çalıştırır. `npm run content:preview` geçici DB’de 35 soruyu içe aktarır ve `http://127.0.0.1:4174/` adresinde tam cevap/kaynak önizlemesini açar. Yalnız rapor dosyaları için `npm run content:review` kullanılır. Ayrıntılar [içerik şeması ve test rehberinde](docs/ICERIK_SEMASI.md).

**35 soru, 346 cevap, 204 varlık, 37 kaynak.** Puan/nadirlik alanları boş; tüm soruların yayını engelli. İnceleme onayı veya kaynak doğrulaması otomatik yapılmaz. Araştırma verisi uygulamanın tarayıcı paketine girmez.

## İnceleme belgeleri

- [Ayrıntılı tam yığın uygulama planı](docs/UYGULAMA_PLANI.md): kabul edilen ürün kararları, kabul edilen mimari, veri modeli, API, Türkçe cevap eşleme, güvenlik, maliyet, ölçekleme ve aşamalı geliştirme.
- [Yeni 50 soru ve cevap anahtarları](research/SORU_HAVUZU_50_YENI.md): K54; farklı kupalar, kulüpler, millî takım ve yurt dışı kariyerleri. [JSON paketi](research/soru_havuzu_50_yeni.json) ve ayrı D54 taslaklarını hazırlayan 25. migration; otomatik günlük yayın yok.
- [35 kaynaklı soru ve geçerli cevapların tamamı](research/SORU_HAVUZU_35.md): soru metinleri, kapsam sınırları, kanıtlar ve editör notları.
- [Soru havuzunun JSON karşılığı](research/soru_havuzu_35.json): inceleme verisi; henüz puanlanmış veya yayıma hazır içerik değil.
- [Kabul edilen mimari kararı](docs/decisions/0001-tam-yigin-onerisi.md): React/Vite, Cloudflare Workers ve Supabase seçeneğinin gerekçesi.
- [Geliştirme devri](docs/GELISTIRME_DEVRI.md): yeni chat veya sonraki çalışma için mevcut durum, okunacak belgeler ve ilk uygulama adımı.
- [Beceri rehberi](docs/BECERI_REHBERI.md): mevcut beceriler ve kurulabilecek ek adaylar.

## İlk adım: referans oyun araştırması

[Longshots](https://longshots.app/) referans araştırmasının [ayrıntılı analizi](LONGSHOTS_WEBSITE_ANALYSIS.md) oynanış, puanlama, sorular, arayüz, animasyon, hesaplar, arşiv, paylaşım ve kamuya açık teknik yapıyı kapsar. [Kanıt dizini](research/longshots_evidence_index.json) kaynakları, dosya parmak izlerini ve doğrulama sınırlarını kaydeder. İlk araştırma İngilizce hazırlanmıştır; Doksana planı ve sonraki iletişim Türkçedir.

Araştırma tarihi: **5 Kasım 2026**. Referansın tasarımı ve varlıkları Doksana’ya kopyalanmış değildir.

## Çalışma biçimi

Her tamamlanan adım doğrulanır, odaklı bir commit oluşturulur ve [GitHub deposuna](https://github.com/oonacitarhan/doksana) gönderilir. Planın değiştirilmemiş önerileri kabul edildi. Kullanıcının devam talimatıyla 11. adım uygulandı. Sıradaki dilim 12. adım: üç kişilik kapalı deneme; hosted sağlayıcı kurulumu, içerik ve fiziksel cihaz kontrolleri henüz tamamlanmadı. Güncel sınırlar geliştirme devrinde kayıtlı.
