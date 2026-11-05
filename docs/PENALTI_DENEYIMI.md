# Penaltı deneyimi — 6. aşama

6 Kasım 2026. Kabul edilmiş gece stadı yönü, özgün SVG/CSS varlıklarıyla uygulanıyor. Oyun işlemleri, API, soru havuzu ve puan otoritesi değişmez.

## Görsel eşleme

`src/penalty.ts` yalnız sunucudan doğrulanmış soru durumunu çizim görünümüne dönüştürür. 20/40/60/80/100 kademeleri sırasıyla Ortaya, Açığa, Köşeye, Direk dibine ve Doksana bölgeleridir. Bütün hedefler kale içinde, 100 puanlık hedefler üst köşededir. Sağ/sol sunucunun kayıtlı tarafıdır; yön rastgele seçilmez. Puanın kendisi yeniden hesaplanmaz.

Kaydedilmiş gol veya süre doldu sonucu, yanlış deneme/bağlantı geri bildiriminden önceliklidir. Yanlış deneme yalnız ait olduğu tur, aktif soru ve revizyonda gösterilir. Sonraki soru başlamadan önce son kapanan vuruş görünür; sonraki sorunun süresi yalnız oyuncu başlatınca açılır.

Sahne kodu süre başlatmaz, cevap göndermez veya puan yazmaz. Animasyonun tamamlanması sonraki işlemin koşulu olamaz. Araştırma havuzunun boş puan/nadirlik alanları doldurulmaz; yerel deneme sentetik içerikle çalışır.
