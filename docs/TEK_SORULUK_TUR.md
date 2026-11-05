# Tek soruluk tur — 4. aşama

6 Kasım 2026. Bu aşama tek soruluk, açıkça sentetik bir yerel denemedir. Resmî günlük beşli ve sıralama 5. aşama ve sonrasında geliştirilecektir. Araştırma havuzuna puan atanmaz.

## DB otoritesi

`202611050004_single_question_game.sql` misafir, deneme turu, tur sorusu ve normalize gönderim kayıtlarını ekler. `doksana_game` özel şemadır; RLS açıktır. PUBLIC/anon/authenticated rolleri RPC çağırmaz. Yalnız backend'in `service_role` rolü izin verilen RPC'leri çağırabilir; bu rolün özel tabloları doğrudan okumasına izin verilmez.

Misafir çerezinin SHA-256 özeti sahiplik anahtarıdır. Ham token DB'ye yazılmaz. Tur açma, aynı misafir ve deneme sürümünde mevcut turu döndürür; başlatma aynı 30 saniyeyi yeniden kullanır. Son zaman, başlangıç +30 saniye ile İstanbul gün kapanışının küçük olanıdır. Başlamamış soru da kapanıştan sonra 0 olur.

Cevap RPC'si sahiplik denetimi ve satır kilidinden **sonra** `clock_timestamp()` alır. Son zamana eşit veya sonraki cevap gol olamaz. Yanlış/belirsiz cevap son zamanı değiştirmez. Belirsiz kısa ad tam ad ister. İlk doğru cevap gol ve sürümdeki sabit puanı kaydeder; nihai sonuç yeniden değiştirilemez.

İstek kimliği tur içinde tekildir. Aynı kimlik ve normalize cevap tekrarlandığında yeni etki oluşmaz. Aynı kimlikle başka cevap 409'dur. Yinelenen yanıt önceki gönderimin sonucunu ve turun **güncel** görünümünü taşır; böylece eski bir yanlış yanıt yeni golü geriye çeviremez. İstemciden puan veya başlangıç saati alınmaz.

Normalize gönderimlerde 30 günlük son saklama zamanı ve `doksana_purge_submissions()` silme işlevi vardır. Zamanlanmış işletim görevi 11. aşamada bağlanacaktır; genel yayından önce gereklidir. Ham istek gövdeleri uygulama loglarına yazılmaz. Bu aşamada gerçek hesap veya resmî puan kaydı yoktur.

## Doğrulama sınırı

Gerçek PostgreSQL testleri yenileme/başlatma tekrarını, yanlış → doğru akışını, belirsiz alias'ı, istek tekrarı/çakışmasını, sahiplik ve rol sınırlarını, kesin son zamanı, İstanbul kapanışını ve iki bağlantıda eşzamanlı cevap/kilit beklemesini sınar. Bekleyen isteğin transaction başlangıcı ek süre vermez.

Sentetik kadro yalnız `tests/fixtures/prototype.sql` içindedir ve migration'lar tarafından otomatik yüklenmez. Nadirlik/puan değerleri ölçüm veya üretim içeriği olarak sunulmaz. Yerel test DB'si geçicidir; uygulama yenilemesi kayıtları korur, test ortamını kapatıp yeniden açmak yeni test DB'si oluşturur.
