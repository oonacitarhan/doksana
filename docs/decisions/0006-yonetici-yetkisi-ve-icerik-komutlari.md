# ADR 0006 — Yönetici yetkisi ve sürümlü içerik komutları

**Durum:** Kabul edilmiş yönetim paneli ve yayın kilidi kararlarının uygulaması. Yerel ilk yönetici için kullanıcı açık onayı alındı.

**Tarih:** 6 Kasım 2026.

## Bağlam

Editör kaynak, cevap, alias ve puanı düzenleyip beşli yayın hazırlamalı. Oyuncunun Google hesabı olması içerik anahtarını görme veya yayınlama yetkisi vermemeli. Mevcut PostgreSQL yayın kapıları ve sürüm kilitleri korunmalı; tekrar istekleri yeni revizyon üretmemeli, iki editör birbirini ezmemeli.

## Karar

Özel `doksana_admin.members` uygulama hesabını yetkilendirir. İlk rol yalnız DB sahibinin doğrulanmış Google UUID'sine ilişkin, gerekçeli SQL komutuyla kurulur; uygulamanın servis rolüne rol verme yetkisi açılmaz. Backend mevcut opak Google oturumundan sahip özetini çözer; bütün yönetim RPC'leri bu sahibin rolünü DB'de yeniden denetler. Tarayıcıdan aktör/Google kimliği kabul edilmez. Kullanıcı mevcut hesabını yalnız geçici yerel ortam için seçti; üretim yöneticisi varsayılmaz.

İçerik sürümü bir taslak bütünüdür. Soru/kapsam, cevaplar, kaynaklar ve yazımlar tek transaction'da kaydedilir. Beklenen düzenleme revizyonu eski sekmeyi reddeder. Yayımlanmış sürüm değişmez; klon yeni alt kimlikler ve yeniden incelenecek onaylarla başlar. Mevcut `publication_issues` ve trigger'lar yayın yetkisinin altında da çalışır; ikinci bir TypeScript normalleştirmesi yazılmaz. Ölçülmüş popülerlik panel girdisi değildir.

Komutlar actor + request UUID makbuzuyla tek etkilidir. Gerekçe, eski/yeni değer ve aktör audit edilir. Makbuz ham gövde yerine digest ve küçük sonucu tutar; yeniden denemeyi içerik geçmişinden bağımsız korur. Audit ayrıntısı 14 günlük operasyon günlüğü kapsamındadır; makbuz hesapla birlikte silinir.

Takvim taslağı beş farklı soruyu bağlar; planlama doğrulanmış sürümleri ve günü kilitler. Planlandı/yayında/arşiv görünümü İstanbul açılış/kapanışından türetilir. Geçmiş güne yeni yayın, aynı güne ikinci kayıt veya prototype içeriği gerçek yayına katma reddedilir. Liste, takvim ve audit 20 kayıtla sayfalanır; yönetim gövdesi 128 KiB ile sınırlıdır.

## Sonuçlar ve bedeller

- Tek yönetici rolü mevcut panel kapsamını karşılar; editör/yayıncı gibi ayrı roller eklenmedi. Rol verme uygulamadan yapılamaz; DB sahibi işlemi ve audit kaydı gerekir.
- Tam taslak kaydı alt nesne başına istek karmaşıklığını azaltır. Koleksiyon/uzunluk sınırları ve tek revizyon kilidi önemlidir; büyük içerik kotaları beta ölçümünden sonra değerlendirilmelidir.
- Yönetim JS/CSS'i ayrı yüklenir; kaynaklar otomatik ziyaret edilmez. Statik pakette cevap anahtarı veya servis sırrı bulunmaz. Yeni bağımlılık, servis veya sürekli ücret yoktur.
- K26/K29 geçmiş sonuç düzeltmesi ayrı bir yayın öncesi zorunluluktur; normal klon/sürüm işlemi geçmiş puanı değiştirmez. İşletim/saklama/hesap silme 11. aşamada, fiziksel cihaz ve gerçek yük denemesi betada tamamlanmalıdır.
- Kalıcı veri varsa şema drop edilerek geri alınmaz; yetki iptali ve kayıtları koruyan ileri migration gerekir.

## İlgili kayıt

[Yönetim paneli rehberi](../YONETIM_PANELI.md), [içerik şeması](../ICERIK_SEMASI.md), [uygulama planı](../UYGULAMA_PLANI.md), [ADR 0003](0003-google-ve-sunucu-oturumlari.md).
