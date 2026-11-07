# GitHub üzerinden otomatik dağıtım

K48: Kullanıcı PR’ı birleştirir; testler birleştirmeden sonra çalışır. `.github/workflows/dogrulama.yml` yalnız `main` dalına gelen push ile tetiklenir. PR açma/güncelleme ve diğer dallara push test başlatmaz. Main'de lint, tür, birim/DB/yük testleri, içerik incelemesi, derleme ve bağımlılık denetimi tamamlanır. `dagitim` işi `needs: kontrol` bağıyla yalnız hepsi başarılıysa çalışır; bir kontrol başarısızsa mevcut canlı sürüm korunur. Ajan kod gönderebilir ve PR açabilir; PR kabulü/birleştirmesi yalnız kullanıcıya aittir.

## Bir kez yapılacak kurulum

[Depo Actions secrets ayarlarında](https://github.com/oonacitarhan/doksana/settings/secrets/actions) iki repository secret tanımlanır:

- `CLOUDFLARE_API_TOKEN`: Mevcut `doksana` Worker’ının hesabında Workers Scripts Write ve custom domain dağıtımı için gerekli erişimi olan Cloudflare token’ı. Token değeri sohbet veya Git üzerinden paylaşılmaz.
- `CLOUDFLARE_ACCOUNT_ID`: Mevcut `doksana` Worker’ının Cloudflare hesap kimliği.

Bu environment’ın GitHub bağlantısı Actions secrets/variables API’sinde 403 döndürdüğünden secret kurulumu otomatik tamamlanamadı. Bağlantının bu depodaki Actions secrets yazma yetkisi güncellenebilir veya kullanıcı yukarıdaki sayfadan değerleri ekleyebilir. Secret değerleri workflow dosyasına yazılmaz. İki secret ve workflow PR’ı birleştirilmeden otomatik dağıtım etkin değildir.

## Dağıtımın kapsamı

İş, aynı commit’in kilitli bağımlılıklarıyla arayüz ve Worker’ı yeniden derler. Mevcut hedef denetimi yalnız `doksana` Worker’ını, `doksana.app` custom domain’ini ve kapalı workers.dev/önizleme ayarlarını kabul eder. Cloudflare token’ı yalnız dağıtım adımına verilir. Wrangler mevcut Worker secret’larını korur; uygulama sırları veya DB parolası GitHub’a kopyalanmaz. İlk Worker kurulumu veya anahtar değişimi bu akışın kapsamında değildir.

Dağıtım sonunda HTTPS sağlık yanıtının `status=ok`, `service=doksana` olması gerekir. Hata olursa Actions işi başarısız görünür; otomatik geri alma yapılmaz. Sağlık kontrolü DB bağlantısını veya bütün ürün akışlarını sınamaz. Dağıtılan commit Actions özetinde görünür.

`main` çalışmaları aynı workflow concurrency grubu içinde iptal edilmeden yürür; çalışan üretim dağıtımı yeni push tarafından kesilmez. GitHub bu grupta yalnız son bekleyen çalışmayı tutabilir; son main durumu yine bütün kontrollerden geçer.

Veritabanı migration’ları otomatik uygulanmaz. Şema değişikliği gereken bir PR birleştirilmeden önce uygun migration/yedek/uyumluluk sırası [bulut geliştirme rehberine](BULUT_GELISTIRME.md) göre yürütülür. Genel uygulama dağıtımı için mevcut `npm run deploy -- --apply` komutu da kullanılabilir.

## İlk çalışmayı doğrulama

Secret’lar eklendikten ve PR kullanıcı tarafından birleştirildikten sonra [Actions](https://github.com/oonacitarhan/doksana/actions) → Doğrulama → ilgili main push çalışmasında hem `kontrol` hem `dagitim` başarılı olmalıdır. Eksik secret veya Cloudflare yetkisi dağıtımı başarısız yapar. PR/dal push'u için workflow hiç başlamamalıdır. Zorunlu PR status check kuralı eklenirse bu akışla çelişmemelidir; testler yalnız main'de üretilir.
