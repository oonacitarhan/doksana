# Picomatch güvenlik geri taşıması

18 Kasım 2026. `picomatch` 4.0.7 ve öncesindeki
[GHSA-fc5q-39xc-vjpf](https://github.com/advisories/GHSA-fc5q-39xc-vjpf)
açığı, `+(*a)` gibi tek dallı tekrar desenlerinde iç içe sınırsız regex
tekrarı üretir. Kötü niyetli başarısız eşleşme Node.js sürecini kilitleyebilir.
Vite, Vitest, tinyglobby ve fdir bu paketi kullanır. Uygulama içeriği veya
oyuncu girdisi için yeni bir glob eşleştirme yolu eklenmemiştir.

Kontrol tarihinde npm'de düzeltilmiş resmî sürüm bulunmadığı için
`vendor/picomatch` altında MIT lisanslı 4.0.7 kaynağına dar bir geri taşıma
uygulanır. Bu, resmî sürüm iddiası taşımayan **yerel `@doksana/picomatch`
fork'udur**. Paket adı bunu ayırır; upstream sürüm numarası 4.0.7 olarak kalır.
Ana ve geçişli `picomatch` istekleri npm `overrides` ile bu kaynağa bağlanır.

## Kaynak ve değişiklik

- Başlangıç: npm `picomatch@4.0.7`, lockfile'daki önceki bütünlük değeri
  `sha512-qcJu88Q2IWqJsDD529JKMdwGm/dvInW4HvQnRwiH9JtihJvzGOscDtHE3x1pBKeUOTysQ8kVmLnJ2kJu7yhcGA==`.
- Kod yaması: upstream [PR #254](https://github.com/micromatch/picomatch/pull/254),
  `c63a5bf4e61dbdb81bc41e97dc2616c30acce337` commit'indeki `lib/parse.js` değişikliği.
  Bu PR henüz upstream tarafından birleştirilmiş veya yayımlanmış değildir.
  Buna aşağıdaki yerel iç içe grup sınırı eklenir; paket PR'ın tamamının kopyası değildir.
- Tek dalda sabit metin/soru işareti/karakter sınıfı ve normal yıldızdan oluşan
  gövdenin dış `+` tekrarı tek eşleşmeye, dış `*` tekrarı isteğe bağlı eşleşmeye
  indirilir. Yıldız önceki tekrarların metnini kapsayabildiği için eşleşme
  dili korunur; iç içe sınırsız tekrar kaldırılır.
- Yerel ek koruma, `+(@(*a))` gibi yıldızı başka grubun içinde saklayan tekrarları
  düzleştirmeye çalışmaz: iç içe grup veya globstar içeren tekrarı upstream'in
  riskli desen yolu gibi literal metin olarak ele alır. Bu sınırlı uyumluluk
  değişikliği mevcut araç desenlerini etkilememelidir; main test/derlemesiyle denetlenir.
  Düz alternatifler mevcut upstream korumalarını kullanır.
  Upstream'deki açık `maxExtglobRecursion: false` güvenlikten vazgeçme
  seçeneği değiştirilmez; uygulama bu seçeneği kullanmaz.
- `capture: true` için dış yakalama tam eşleşme olarak kalır; yıldızın iç
  yakalaması son tekrar yerine düzleştirilmiş gövdeyi kapsar. Mevcut araç
  zinciri bu yakalamalara dayanmaz; davranış testte açıkça sabitlenir.
- `package.json` fork adı/açıklaması, kaynak kaydı ve `private: true` içerir;
  upstream geliştirme script/bağımlılıkları kaldırılmıştır. Diğer kaynaklar,
  README ve MIT lisansı korunur.

## Zorunlu doğrulama

`npm audit --audit-level=high` aynen korunur; advisory için istisna veya önem
eşiği düşürme yoktur. **npm audit özel fork'un kodunu değerlendirmez.** Bu
nedenle tek başına sıfır high sonucu yerel yamanın güvenlik kanıtı sayılmaz.
`npm run check` başlamadan `npm run security:check` zorunludur:

1. Yerel paketin tüm dosyaları SHA-256 manifestiyle eşleşir; fazladan dosya ve
   sembolik bağlantı reddedilir. Manifest güncellemesi kod incelemesi gerektirir.
2. Lockfile'da registry/nested picomatch bulunamaz; tüm doğrudan ve geçişli
   tüketicilerin gerçekten aynı yamalı dosyaya çözülmesi denetlenir.
3. Saldırı örnekleri ayrı Node sürecinde beş saniye sınırıyla çalışır; başarısız
   eşleşme ve regex'te kaldırılan dış tekrar doğrulanır. Kilitlenme hata verir.
4. Unit testler sıradan dosya globlarını, kaçışları, alternatifleri, capture
   davranışını ve değiştirilmiş/eksik hash denetimini kapsar. Main'de tüm
   uygulama, DB/HTTP/yük testleri ve derleme de geçmeden dağıtım açılmaz.

Minimatch için yayımlanmış resmî düzeltmeler de ESLint 10.15.0 ve
TypeScript-ESLint 8.73.0 üzerinden alınır; lockfile minimatch 11 kullanır.

K48 gereği bu testler PR öncesinde çalıştırılmaz; kullanıcı birleştirdikten
sonra main üzerinde çalışır. Yerel hazırlıkta yalnız kurulum, statik/sözdizimi
incelemesi ve bağımlılık denetimi yapılır. Hazırlık denetiminde registry
bağımlılıklarında sıfır bulgu vardır; yerel fork yukarıdaki ayrı denetime tabidir.

## Resmî sürüme dönüş

Upstream güvenlik düzeltmesini yayımladığında advisory aralığı ve kaynak
değişikliği incelenir. Sabitlenmiş resmî sürüme geçilip override, yerel fork,
manifest ve fork'a özel kontroller aynı PR'da kaldırılır. Saldırı regresyonu
korunur. Main tam doğrulaması geçmeden canlı dağıtım yapılmaz.
