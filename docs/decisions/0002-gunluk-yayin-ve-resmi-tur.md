# ADR 0002 — Günlük yayın ve tek resmî tur

**Durum:** Kabul edilmiş K18, K24, K25 ve K34 kurallarının uygulama kararı.

**Tarih:** 6 Kasım 2026.

## Bağlam

Tek soruluk prototipin ardından bütün oyuncular aynı İstanbul gününde aynı beş soru sürümünü oynamalı. Soruları ayrı ayrı başlatma, iki sekmede devam, gece yarısı kapanışı ve yinelenen cevaplar ikinci süre veya puan etkisi yaratmamalı. İçerik henüz üretim editörü onayından geçmedi; yerel sentetik veriyi gerçek yayından ayırmak gerekiyor.

## Karar

İstanbul tarihi tekil `daily_publications` kaydında, 1–5 sıralı beş farklı soru sürümü `daily_questions` içinde tutulur. Yayın kapısı tam ve yayımlanmış beşli ister. Yayımlanmış kayıt ve alt sorular normal düzenlemeye kapalıdır; yayın ve düzenleme üst satır kilidinde sıraya girer.

Mevcut oyun şeması çok soruya genişletilir. `(guest_id, publication_id)` üzerinde yalnız `official` turlara uygulanan benzersiz indeks vardır; `(round_id, position)` soruyu tanımlar ve her turda tek aktif soru olabilir. Bütün RPC'ler tur → sorular sırasıyla kilitlenir; süre için kilitlerden sonraki DB saati kullanılır. İlk doğru cevap ve soru puanı aynı işlemde yazılır.

Toplam, beş nihai soru üzerinden türetilir ve `official_results` içinde tek kez saklanır. Tekrar çağrı toplamın üzerine puan eklemez. İstek kimliği yalnız tur içinde tekildir; aynı kimliğin başka soruya kayması reddedilir. Yeni günün turu açılırken eski yarım turlar da sonuçlandırılır.

## Gerekçe

Benzersizlik ve sıralı kilitleme, iki sekmenin ayrı süre veya tur yaratmasını DB'de önler. Yayımlanmış soru sürümüne bağlanmak gün içi puan değişimini engeller. Beş satırdan türetilen sonuç ekleme sayacının çift sayma riskini kaldırır; ayrı Redis, WebSocket veya sürekli DB yazımı gerektirmez.

## Sonuçlar ve bedeller

- Gün kapanışı zaman kontrolünde kesindir; kapalı kayıt ilk ilgili RPC'de kesinleştirilir. Her oyuncuya 00.00'da çalışan bir yazma işi eklenmedi.
- Bu kararın alındığı 5. aşamada sahiplik misafir oturumuydu. Google hesabı/misafir bağlama 7. aşamada [ADR 0003](0003-google-ve-sunucu-oturumlari.md) ile eklendi; aynı günlük tur kuralı ortak sahip kaydında korunur. Arşiv 8. aşamadadır.
- `is_demo` sentetik yerel yayınları işaretler. Üretim soruları ve editör atamaları migration'a gömülmez.
- Eski prototip kayıtları korunur; günlük resmî sonuçlara dönüştürülmez. Tek soruluk HTTP sözleşmesi yerel geliştirmede değiştirilmiştir.
- K26 düzeltmesi bu kilitleri sessizce gevşetemez; gerekçe ve eski sonucu koruyan yetkili revizyon akışı ayrıca geliştirilmelidir.

## İncelenen alternatifler

Her istekte istemciden gün/soru sürümü almak sunucu otoritesini zayıflatır. Puanı artan sayaç olarak yazmak tekrar istekte çift saymayı kolaylaştırır. Günlük modeli ayrı, ikinci bir oyun motorunda kurmak prototip eşleştirme ve zaman kurallarını çoğaltır; mevcut şema genişletildi.

## İlgili kayıt

[Uygulama planının 8–9. bölümleri](../UYGULAMA_PLANI.md) kabul edilen veri ve işlem kurallarını; [günlük beşli rehberi](../GUNLUK_BESLI.md) HTTP sözleşmesini, yerel çalışmayı ve doğrulama sınırlarını açıklar.
