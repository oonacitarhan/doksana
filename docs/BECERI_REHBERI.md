# Doksana beceri rehberi

**Kontrol:** 5 Kasım 2026. **Aşama:** Plan kabul edildi; 2. adımdan uygulamaya başlandı.

Mevcut yerel beceriler ve OpenAI’nin resmî kurulabilir beceri kataloğu araştırıldı. Katalog listeleme betiği yalnız kendi kurulum dizinine göre “installed” işareti üretir; başka dizinlerden veya eklentilerden sunulan mevcut beceriler de olabilir. Aşağıdaki mevcut durum, bu oturumda gerçekten erişilebilen becerilere dayanır. Yeni beceri kurulmadı.

## Mevcut becerilerle karşılanan işler

| Beceri | Doksana’da somut kullanım | Ne zaman |
| --- | --- | --- |
| `documentation-and-adrs` | Kabul edilmiş karar ile öneriyi ayırmak; plan, ADR ve çalışma kurallarını tutarlı tutmak | Şimdi ve önemli karar değişikliklerinde |
| `git-workflow-and-versioning` | Her tamamlanan adımı doğrulamak, odaklı commit ve push yapmak | Her Git adımında |
| `incremental-implementation` | Tek soruluk akıştan günlük beşliye küçük, doğrulanabilir dilimlerle ilerlemek | Uygulama geliştirmesi başlayınca |
| `test-driven-development` | Türkçe eşleme, 30 saniye sınırı, çift gönderim ve puan düzeltmesi gibi davranışları kanıtlamak | Mantık ve hata düzeltmelerinde; salt belge değişikliğinde gerekmez |
| `postgresql-table-design` | Tek resmî tur benzersizliği, sürümlü sorular, gönderim kayıtları ve gerekli indeksler | Kabul edilmiş PostgreSQL mimarisinde şema/migration işlerinde |
| `security-and-hardening` | Google oturumu, misafirden hesaba geçiş, sahiplik, RLS/RPC yetkileri ve özel veri sınırları | Kimlik, kullanıcı girdisi ve veri erişiminde |
| `code-review-and-quality` | Doğruluk, okunabilirlik, mimari, güvenlik ve performans üzerinden kod incelemesi | Kod birleşmeden önce |
| `docker-patterns` | Yerel veritabanı/test ortamının container düzeni ve yalıtımı | Docker/Compose dosyaları gerçekten hazırlanırsa |
| `imagegen` | Gerektiğinde özgün raster illüstrasyon veya doku | Seçilen sanat yönü bitmap gerektirirse; mevcut SVG/CSS sahne önerisi için zorunlu değil |

Bu liste teknoloji seçiminin dayanağı değildir. Workers + Supabase mimarisi ayrıca kullanıcı tarafından plan incelemesinde kabul edildi. Yerel beceri dosyaları geliştirici ortamına aittir; depoya kopyalanmadı.

## Resmî katalogdan seçilen ek adaylar

Katalog: [OpenAI Skills — curated](https://github.com/openai/skills/tree/main/skills/.curated). Aşağıdaki dört adayın `SKILL.md` içeriği ayrıca okundu. Bunlar bu oturumun kullanılabilir beceri listesinde bulunmuyor ve kurulmuş sayılmıyor.

| Aday | Katkı ve öncelik | Gereksinim / sınır |
| --- | --- | --- |
| [`cloudflare-deploy`](https://github.com/openai/skills/blob/main/skills/.curated/cloudflare-deploy/SKILL.md) | **İlk ek aday.** Workers dağıtımı, Wrangler, statik varlıklar ve ilgili platform başvurularını bir araya getirir. | Kabul edilmiş Cloudflare mimarisinde dağıtım işi başladığında. Gerçek hesap yetkisi ayrıca doğrulanır; beceri kurulumu hesap erişimi sağlamaz. |
| [`playwright`](https://github.com/openai/skills/blob/main/skills/.curated/playwright/SKILL.md) | **Arayüz aşamasında yararlı.** Gerçek tarayıcıda mobil görünüm, cevap girişi, yenileme ve paylaşım akışını incelemek için CLI iş akışı. | `npx` ve tarayıcı çalışma ortamı gerekir. Bu beceri tarayıcı otomasyonuna odaklıdır; uygulamanın sürümlü Playwright Test/CI test takımının yerine geçmez. Mevcut tarayıcı araçları yeterliyse ek kurulum şart değil. |
| [`gh-fix-ci`](https://github.com/openai/skills/blob/main/skills/.curated/gh-fix-ci/SKILL.md) | **İhtiyaç çıkınca.** Başarısız GitHub Actions PR kontrollerinin loglarını bulup hata nedenini çıkarmayı kolaylaştırır. | GitHub CLI erişimi ve gerçek bir başarısız kontrol gerekir. Beceri kendi plan/onay akışını tarif eder; kullanıcı tarafından zaten verilmiş yetkiyle birlikte değerlendirilir. Bugün CI veya hata olduğu varsayılmıyor. |
| [`security-threat-model`](https://github.com/openai/skills/blob/main/skills/.curated/security-threat-model/SKILL.md) | **Ayrı güvenlik incelemesi için koşullu.** Uygulama oluştuktan sonra tur sahipliği, cevap sızıntısı ve puan değiştirme yollarını koda dayalı incelemeye yardımcı olabilir. | Beceri açık tehdit modelleme talebinde tetiklenir. Genel plan incelemesinde otomatik uygulanmaz; henüz olmayan uygulama için yapılmış güvenlik incelemesi iddiası üretmez. |

## Önerilen sıra

1. Yerel iskelette mevcut dokümantasyon, Git, küçük adım, test ve inceleme becerileri kullanılır.
2. Uygulamaya geçildiğinde mevcut küçük adım, test, DB ve güvenlik becerileri kullanılsın.
3. Kabul edilmiş Cloudflare mimarisi için dağıtım öncesinde `cloudflare-deploy` eklenmesi değerlendirilsin.
4. İlk oynanabilir arayüzde `playwright` gereksinimi mevcut tarayıcı araçlarıyla birlikte değerlendirilsin.
5. CI veya tehdit modelleme ihtiyacı ortaya çıkarsa ilgili koşullu beceri kullanılsın.

Şimdilik aynı işi tekrarlayan genel güvenlik becerileri, ayrı Figma iş akışı veya yeni bir izleme hizmeti eklemek gerekmiyor. React/Hono/Supabase uygulama ayrıntıları için kurulum sayısını artırmak yerine ilgili resmî belgeler ve mevcut beceriler kullanılabilir. Bu araştırma bir sağlayıcı hesabı açmadı, dağıtım yapmadı ve altyapı maliyeti oluşturmadı.

[Çalışma kuralları](../AGENTS.md) · [Uygulama planı](UYGULAMA_PLANI.md)
