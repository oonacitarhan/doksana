# Günlük beşli — 5. aşama

6 Kasım 2026. Günlük yayın ve tur akışı küçük dilimlerle uygulanıyor. Yerel örnekler sentetiktir; 35 soruluk araştırma havuzuna puan atanmaz. Sağlayıcı kurulumu veya genel yayın yapılmaz.

## Günlük yayın

`daily_publications` İstanbul takvim gününe göre tekildir. Açılış ve kapanış `Europe/Istanbul` ile türetilir; DB oturumunun saat dilimine dayanmaz. Yayın sürümü ve puanlama sürümü kayıtta sabittir. `daily_questions` 1–5 konumlarında beş farklı, yayımlanmış soru sürümüne bağlanır. Eksik beşli veya taslak soru ile yayın engellenir.

Yayınlanmış günün tarihi, sürümü, soru sırası ve içeriği normal düzenlemeyle değiştirilemez. Alt kayıt düzenlemesi ile yayın aynı üst satır kilidini kullanır; yayımla yarışan düzenleme yayın tamamlandığında reddedilir. K26 kapsamındaki gerekçeli toplu düzeltme ve sonuç revizyonu yönetim işinin parçasıdır; bu kilit sessizce aşılmaz.

Tablolar özel `doksana_game` şemasındadır ve RLS açıktır. Anonim, hesap veya backend API rolü tablolara doğrudan erişemez. Oyun yalnız izin verilmiş RPC yanıtlarını alır; gelecekteki soru metinleri veya cevap kümesi yayımlanmaz.

Yayın/test kayıtları yalnız geçici PostgreSQL ortamında oluşturulur. Bu aşamanın geri alınması kalıcı kullanıcı verisi silmeyi gerektirmez. İleride gerçek kayıt varsa tablo silmek geri alma yöntemi değildir.
