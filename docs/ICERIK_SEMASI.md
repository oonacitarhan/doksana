# İçerik şeması ve yerel doğrulama

Yeni editoryal paket K54 ile [50 soru / 1420 cevap](../research/SORU_HAVUZU_50_YENI.md) içerir. [25. migration](../supabase/migrations/202611090025_varied_question_pool.sql), K50 havuzu bulunan kurulumlara ayrı D54 taslakları ekler; eski soru/yayın ve günlük takvim değişmez. Canlı aktarım bu belge değişikliğiyle yapılmış sayılmaz.

Önceki K50 havuzu [50 soru / 1608 cevap](../research/SORU_HAVUZU_50.md) olarak korunur. Aşağıdaki 35/346 ve 50/1541 sayıları daha eski aktarım kayıtlarıdır. [24. migration ve içerik değişiklikleri](SORU_GUNCELLEMESI_2025_26.md) önceki sürümleri koruyarak yeni taslaklar hazırlar; otomatik yayın yapmaz.

3. adım, içerik kayıtlarını ve yayın koşullarını hazırlar. Oyuncu, tur, gönderim, Google oturumu ve günlük beşli sonraki adımlardadır.

## Sınırlar

- SQL dosyaları `supabase/migrations/` içinde sıralı ve transaction kapsamındadır. Mevcut migration yayımlandıktan sonra değiştirilmez; yeni değişiklik yeni dosyadır. [Supabase migration yaklaşımı](https://supabase.com/docs/guides/local-development/database-migrations).
- `doksana_content` özel şemadır; Data API’nin `public` şemasına cevap anahtarı eklenmez. PUBLIC şema/tablo/fonksiyon erişimi kaldırılmıştır. Tüm içerik tablolarında RLS açıktır; oyuncu politikası yoktur. İçe aktarım yalnız migration sahibi yetkisiyle yapılır. Supabase rollerine ek erişim verilmedi.
- `entities` varlık kimliği, `questions` kalıcı soru kimliği, `question_versions` kesin metin/kapsam revizyonudur. Vatandaşlık veya millî temsil isimden türetilmez. Kaynaklar, cevapların görünen adları ve yazımlar sürüme bağlıdır.
- `answers` kademeyi saklar; puan `kademe × 20` olarak DB’de türetilir. Boş kademe boş puandır. Sağ/sol yön, nadirlik gerekçesi/güveni ve ölçülmüş popülerlik ayrı alanlardır; ölçüm yoksa popülerlik boş kalır.
- `evidence` soru sürümünün kaynak kopyasıdır. `answer_evidence` editörün belirlediği cevap–kanıt ilişkisidir; soru düzeyindeki kaynağın her cevabı kanıtladığı varsayılmaz.

## Yayın koşulları

`publication_issues(uuid)` eksikleri Türkçe listeler. K45 ile kaynak/inceleme onayı ayrı yayın şartı değildir; teknik kademe, gerekçe, güven, sabit yön, kanonik yazım ve en az bir 100 puanlık cevap koşulu korunur. Çakışan alias'lar `ambiguous` metadata'sıyla saklanır ve `approved` olamaz. K47 ile oyun/önizleme bu adaylar arasında en yüksek puanı seçer; tam doğru isim önceliklidir. Kısa adlar ve yazım toleransı [ortak eşleştirme kuralıyla](ESNEK_ESLESTIRME.md) değerlendirilir. Beş kademenin tamamını doldurmak gerekmez.

Doğrudan `status = 'published'` yazımı da aynı trigger kontrolünden geçer. Yayımlanmış sürümün metni, kapsamı, cevabı, alias’ı veya kanıtı değiştirilemez; yeni revizyon oluşturulur. Çocuk kayıtları, yayın işlemiyle aynı ebeveyn satırını kilitler. İçerik düzeltmesinin geçmiş sonuçlara uygulanması bu aşamada yoktur; K26/K29 kapsamındaki sonuç revizyonu genel yayından önce ayrı zorunlu dilimde geliştirilecektir. [10. aşama paneli](YONETIM_PANELI.md) taslak düzenleme, yeni revizyon ve yayın kilidini uygular; geçmiş puanı sıradan düzenlemeyle değiştirmez.

Normalleştirmenin tek otoritesi `doksana_content.normalize_answer(text)` fonksiyonudur: NFKD, birleşik işaretleri ayıklama, Türkçe/ASCII harf eşleme, apostrof/nokta sadeleştirme ve boşluk/tire düzenleme. Yabancı isimler için onaylı alias gerekir; benzer yazıma otomatik gol yoktur. TypeScript içinde ikinci bir normalleştirici bulunmaz. [PostgreSQL kısıtlarının sınırları](https://www.postgresql.org/docs/16/ddl-constraints.html).

## Gerçek PostgreSQL testleri

Node.js 24, npm 11.19.0 ve çalışan Docker gerekir:

```sh
npm ci
npm run test:db
```

Test yardımcısı digest ile sabit PostgreSQL 16 imajında, ağsız ve port yayımlamayan geçici bir container oluşturur. Veriler `tmpfs` içindedir; mevcut DB’ye veya bulut hesabına bağlanmaz. `trust` yalnız bu yalıtılmış test container’ının container içindeki loopback erişimi içindir. Test bitince yalnız oluşturduğu container durdurulur. İlk çalışmada imaj indirilmesi gerekebilir. Bu, gerçek PostgreSQL testidir; tüm Supabase Auth/Data API yığınının doğrulandığı anlamına gelmez.

Başarısız test işlemleri bağlantı kapanınca rollback olur. Kapsanan davranışlar: Türkçe/ASCII/Unicode eşleme, kademe sınırı, üretilen puan, eksik içerikle yayın engeli, 100 puan zorunluluğu, alias çakışması, yayımlanmış kayıt kilidi ve anonim erişim/RLS.

## İnceleme içe aktarımı ve önizleme

```sh
npm run content:review
npm run content:preview
```

İki komut da yeni, geçici bir PostgreSQL ortamı açar; migration’ları uygular ve mevcut JSON’u yalnız inceleme taslağı olarak içe aktarır. Gerçek bir proje veya kalıcı DB’ye bağlanmaz. İlk komut `.local/icerik-inceleme.json` ve `.local/icerik-onizleme.html` üretip çıkar; ikinci komut ayrıca `http://127.0.0.1:4174/` adresinde yerel önizlemeyi sunar. `Ctrl+C` sunucuyu kapatır. DB rapor üretildikten sonra durdurulmuştur; bu ekran bir yönetim veya yayın API’si değildir. `.local/` Git’e ve tarayıcı uygulama paketine girmez.

İçe aktarımda JSON ve digest, SQL’e metin eklemek yerine `COPY CSV` verisiyle taşınır. `import_research(jsonb, text)` bütün paketi tek işlemde yazar; SHA-256 özeti aynı paket için ikinci kayıt oluşmasını engeller. Değişmiş paket soru sürümlerine yeni revizyon ekler, eski metni değiştirmez. Kimlikler yalnız aynı türdeki tam kanonik ada göre paylaşılır; vatandaşlık, millî temsil veya fuzzy kimlik eşlemesi çıkarılmaz. Konu/grup değişikliği editör incelemesi gerektirir ve sessizce eski kaydın üzerine yazılmaz.

Mevcut sonuç: **35 soru, 346 cevap kaydı, 204 varlık ve 37 farklı kaynak**. Puanlı veya yayımlanmış cevap/soru yoktur. DB normalleştirmesine göre soru içi alias çakışması bulunmadı; bu sonuç alias’ları editör onaylı yapmaz. Tüm kapsam/cevap/kaynak inceleme bayrakları kapalı, cevap–kanıt ilişkileri henüz seçilmemiştir. Havuzun tamamında yayın engeli vardır. Araştırma tarihi, sorunun zaman kesimi olarak otomatik kullanılmaz; özgün soru ve kapsam metni korunur.

Önizleme her sorunun tam metnini, kapsamını, editör notunu, bütün cevap/yazımları, DB anahtarlarını, eksik yayın koşullarını ve kayıtlı kaynakları gösterir. HTML çıktısı metinleri escape eder, script çalıştırmaz ve yalnız loopback adresine bağlanır. Kaynaklar bu teknik içe aktarım sırasında yeniden araştırılmış sayılmaz.

Ek testler aynı dosyanın tekrarını, hatalı kaynakta tam rollback’i, eski/yeni revizyonları, SQL/HTML işaretlerinin veri olarak kalmasını ve iki eşzamanlı DB bağlantısında yayın–düzenleme kilidini doğrular. Test izolasyonu varsayılan PostgreSQL `READ COMMITTED` düzeyindedir. Bulutta kullanılacak PostgreSQL sürümü, Supabase Data API/Auth ve gerçek yetkili RPC akışı ilgili kurulum adımında ayrıca doğrulanacaktır.

## 50 soruluk havuzun hosted aktarımı — 6 Kasım 2026

Kullanıcı `research/soru_havuzu_50.json` paketini canlı yönetimde görmek ve sonraki iki günün sorularını kendisi seçmek istedi. Paket tek transaction içinde denendi/geri alındı, ardından 50 taslak sürüm ve 1541 cevap olarak aktarıldı. Mevcut içe aktarım fonksiyonu kullanıldı; dosya kökeni aynı import kaydında 50 soruluk dosyaya düzeltildi. Dosyanın SHA-256 özeti tekrar çağrısında ikinci aktarımı engelledi.

Editoryal kademeler ve gerekçeler korundu; düşük/orta güven low/medium, sol/sağ yön left/right olarak eşlendi. Cevapların dosyada belirtilen kanıt kaynaklarıyla 1541 bağı kuruldu. Gerçek DB normalleştiricisinde soru içi alias çakışma grubu 0. Kapsam/cevap/kaynak/alias inceleme onayları kapalı kaldı; hiçbir sürüm yayımlanmadı ve günlük takvim seçilmedi. Kaynakların içerik doğruluğunun yeniden araştırıldığı iddia edilmez.

Gerçek yönetici oturumunda liste, örnek soru ayrıntısı/puanları/kaynakları ve takvim seçimleri doğrulandı. Liste 20'şer sayfalanır. Takvim seçeneklerine yüklenen sayfalar ve açılan sorular eklenir. İnceleme/kilit işlemleri tamamlandıktan sonra kullanıcı beşli taslağını ve planlamasını yapar; resmî yayın için sentetik deneme kutusu kapalı olmalıdır.
