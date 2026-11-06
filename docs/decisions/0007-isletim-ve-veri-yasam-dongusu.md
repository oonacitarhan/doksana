# ADR 0007 — Düzenli işletim ve veri yaşam döngüsü

- Tarih: 6 Kasım 2026
- Durum: Kabul edildi; K35/K39/K40 ve kullanıcının 11. adım talimatı kapsamında uygulandı.

## Bağlam ve karar

Oyun isteği gelmeyen günler kapanmalı; süreli gönderim, günlük ve misafir verisi birikmemelidir. Yeni sürekli hizmet eklemeden Workers Cron, sınırlı PostgreSQL görevlerini 10 dakikada bir çağırır. Resmî süre otoritesi yine atomik DB işlemidir. Turlar 100, temizlenen ayrıntılar 1000 kayıtlık gruplarla işlenir. Gün kapanışı/saklama advisory kilidi, diğer temizlikler satır kilidi, hesap silme lease kullanır. İşletim raporu yönetici rolüne tabidir.

Ağ ve kanonik oyuncu için ayrı atomik sayaçlar kullanılır. Ham IP yerine oturum anahtarından bağımsız, günlük değişen HMAC tutulur. Genel ortamda ayar/DB yoksa istek denetimi 503 ile kapanır. Hacimsel saldırının Worker/DB maliyetini bu uygulama katmanı tek başına çözmez.

Kullanıcı antrenman ayrıntıları ile yarım turları şimdilik korumayı ve hesaba bağlanmamış misafirleri son etkinlikten 30 gün sonra silmeyi seçti. Normalize gönderim 30 gün, audit/işletim geçmişi 14 gün; hesap sonuç/özetleri hesap ömrünce kalır. Workers sağlayıcı loglarının daha kısa saklama penceresi ayrı belirtilir.

Hesap silmede sağlayıcı ve oyun DB'si tek transaction olamaz. Kullanıcının açık isteği kalıcı kuyruğa alınır, bütün oturumlar kapanır, yeni giriş engellenir. Auth hard delete doğrulandıktan sonra uygulama FK zinciri kaldırılır; kesinti/yanıt kaybında iş tekrar denenir. Tamamlanan kuyruk kimliği tutulmaz. Gerçek Auth + geçici yerel DB'de işlem kapalıdır.

Oturum anahtarı rotasyonu, bakım penceresinde eski oturum/OAuth kayıtlarını iptal edip yeniden giriş gerektirir. Sessizce eski anahtarla çözmeye devam edilmez. Günlük şifreli yedek/7 günlük dönen saklama prosedürü ve yalıtılmış restore testi vardır. Restore sonrası Auth ve güncel silme istekleriyle uzlaştırma yapılmadan trafik açılmaz.

## Sonuç ve sınırlar

Yeni bağımlılık/servis/ücretli plan yok. DB kotası ve bakım gecikmesi panelde görünür; aylık sağlayıcı faturası uygulamadan ölçülmez. Hosted cron, fatura bildirim alıcısı, gerçek yedek konumu ve Auth silme yetkisi dağıtımda kurulup sınanmalıdır. Yerel 100 oyuncu testi üretim kapasite garantisi değildir. Ayrıntılı prosedür ve kaynaklar [işletim rehberindedir](../ISLETIM_VE_GUVENLIK.md).
