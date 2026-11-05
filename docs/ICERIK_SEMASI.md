# İçerik şeması ve yerel doğrulama

3. adım, içerik kayıtlarını ve yayın koşullarını hazırlar. Oyuncu, tur, gönderim, Google oturumu ve günlük beşli sonraki adımlardadır.

## Sınırlar

- SQL dosyaları `supabase/migrations/` içinde sıralı ve transaction kapsamındadır. Mevcut migration yayımlandıktan sonra değiştirilmez; yeni değişiklik yeni dosyadır. [Supabase migration yaklaşımı](https://supabase.com/docs/guides/local-development/database-migrations).
- `doksana_content` özel şemadır; Data API’nin `public` şemasına cevap anahtarı eklenmez. PUBLIC şema/tablo/fonksiyon erişimi kaldırılmıştır. Tüm içerik tablolarında RLS açıktır; oyuncu politikası yoktur. İçe aktarım yalnız migration sahibi yetkisiyle yapılır. Supabase rollerine ek erişim verilmedi.
- `entities` varlık kimliği, `questions` kalıcı soru kimliği, `question_versions` kesin metin/kapsam revizyonudur. Vatandaşlık veya millî temsil isimden türetilmez. Kaynaklar, cevapların görünen adları ve yazımlar sürüme bağlıdır.
- `answers` kademeyi saklar; puan `kademe × 20` olarak DB’de türetilir. Boş kademe boş puandır. Sağ/sol yön, nadirlik gerekçesi/güveni ve ölçülmüş popülerlik ayrı alanlardır; ölçüm yoksa popülerlik boş kalır.
- `evidence` soru sürümünün kaynak kopyasıdır. `answer_evidence` editörün belirlediği cevap–kanıt ilişkisidir; soru düzeyindeki kaynağın her cevabı kanıtladığı varsayılmaz.

## Yayın koşulları

`publication_issues(uuid)` eksikleri Türkçe listeler. Yayın için kapsam, tam cevap kümesi, kaynak ve alias inceleme bayrakları açık olmalı; her cevap kademe, gerekçe, güven ve sabit yön taşımalı; en az bir cevap 100 puan almalı. Her cevaba kanıt bağlanmalı ve kanonik yazım onaylanmalı. Ek yazımlar onaylanmalı veya çıkarılmalıdır. Aynı soru içinde farklı cevaplara giden normalize yazımlar yayın engelidir. Beş kademenin tamamını doldurmak gerekmez.

Doğrudan `status = 'published'` yazımı da aynı trigger kontrolünden geçer. Yayımlanmış sürümün metni, kapsamı, cevabı, alias’ı veya kanıtı değiştirilemez; yeni revizyon oluşturulur. Çocuk kayıtları, yayın işlemiyle aynı ebeveyn satırını kilitler. İçerik düzeltmesinin geçmiş sonuçlara uygulanması bu aşamada yoktur; K26/K29 kapsamındaki sonuç revizyonu ileride ayrıca geliştirilecektir.

Normalleştirmenin tek otoritesi `doksana_content.normalize_answer(text)` fonksiyonudur: NFKD, birleşik işaretleri ayıklama, Türkçe/ASCII harf eşleme, apostrof/nokta sadeleştirme ve boşluk/tire düzenleme. Yabancı isimler için onaylı alias gerekir; benzer yazıma otomatik gol yoktur. TypeScript içinde ikinci bir normalleştirici bulunmaz. [PostgreSQL kısıtlarının sınırları](https://www.postgresql.org/docs/16/ddl-constraints.html).

## Gerçek PostgreSQL testleri

Node.js 24, npm 11.19.0 ve çalışan Docker gerekir:

```sh
npm ci
npm run test:db
```

Test yardımcısı digest ile sabit PostgreSQL 16 imajında, ağsız ve port yayımlamayan geçici bir container oluşturur. Veriler `tmpfs` içindedir; mevcut DB’ye veya bulut hesabına bağlanmaz. `trust` yalnız bu yalıtılmış test container’ının yerel socket erişimi içindir. Test bitince yalnız oluşturduğu container durdurulur. İlk çalışmada imaj indirilmesi gerekebilir. Bu, gerçek PostgreSQL testidir; tüm Supabase Auth/Data API yığınının doğrulandığı anlamına gelmez.

Başarısız test işlemleri bağlantı kapanınca rollback olur. Kapsanan davranışlar: Türkçe/ASCII/Unicode eşleme, kademe sınırı, üretilen puan, eksik içerikle yayın engeli, 100 puan zorunluluğu, alias çakışması, yayımlanmış kayıt kilidi ve anonim erişim/RLS.
