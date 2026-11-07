# Penaltı deneyimi — 6. aşama

## 7 Kasım 2026 güncellemesi — K53, otomatik geçiş ve geniş sahne

K53, K25'in her soruyu elle başlatma davranışının yerine geçer. İlk soru veya sayfayı yeniden açtıktan sonraki devam kullanıcı dokunuşuyla başlar; yeni gol 2,6 sn (en uzun 2,1 sn kutlama + 0,5 sn), süre doldu sonucu 1,2 sn gösterildikten sonra sonraki hazır soru otomatik başlatılır. Açılmış sorunun 30 saniyesi sunucu başlangıcına bağlıdır; kutlama sırasında sonraki sorunun süresi açılmaz. Yanlış deneme aktif soruyu değiştirmez. Eşzamanlı başlatma engellenir; ağ hatasında Başlat düğmesiyle yeniden denenebilir.

Son soruda da aynı sunum uygulanır: sunucu sonucu hemen saklanır, fakat sonuç kartı/paylaşım/harita, input kaldırma ve sonuç konumuna kaydırma sunum bitene kadar bekler. Aynı kapalı sorunun tekrar okunması beklemeyi yeniden başlatmaz. Arka planda yeni soru başlamaz; geri dönüşte en az 800 ms okunabilir sonuç aralığı vardır. Küçült yeni soruya otomatik geçişi bekletir; zaten açık sorunun sunucu saati sürer. Eski tamamlanmış tur yüklemek yeni geçiş/scroll üretmez. `roundTransition.ts` yalnız sunum süresini seçer; puan/süre otoritesi değildir.

Görünür “Top sende”/hazır/bekleyen sahne başlıkları yer kaplamaz; erişilebilir başlık korunur. Boş geri bildirim satırı kaldırıldı; varsa ileti oyunun üstünde görünür. Mobil saha kenardan kenara uzanır; SVG `slice` ile yan şerit bırakmadan alanı doldurur. Top başlangıcı dar ekranda görünmesi için 272 çizim birimine alındı; hedefler değişmez. Klavye görünürken alt safe-area boşluğu eklenmez; native iOS araç çubuğu gizlenmiş sayılmaz.

Anasayfada slogan logo altında “GÜNLÜK FUTBOL BİLMECESİ”, tek hesap bağlantısı sağ üsttedir. İstenen cihazlar arası devam açıklaması kaldırıldı; hesap sayfasındaki güvenlik/tur birleştirme bilgileri korunur. Üst alan, menü ve tanıtım dikey aralıkları kısaldı.

K48 gereği test paketi çalıştırılmadı. Statik tür/lint ve sentetik Chromium görsel incelemesi yapıldı. Beş soruluk turda yalnız ilk Başlat kullanıldı; sonraki başlatmalar gol yanıtından en az 2,6 sn sonra geldi. Arka planda başlatma sayısı artmadı. Son golde sonuç kartı yoktu ve aynı input odaktaydı; sunumdan sonra sonuç açıldı. 320 px anasayfa ve 375×320/390×430 oyun alanı incelendi; dar ekranda saha tam genişlikte, input altı 8 px panel payı, boş geri bildirim gizliydi. Bunlar gerçek iOS klavye doğrulaması değildir. Yeni kapanış, son soru, yanlış/expired ve eski sonuçları yükleme regresyonları yazıldı; main sonrası çalışacak.


## 7 Kasım 2026 düzeltmesi — K52

Tabela artık her harfi eşit 5×7 hücreden ve tek hücrelik harf aralığından birleştirir; eski dar D (4 sütun) düzeltildi. Kaleci çizimleri `keeperPixels.ts` içinde aynı 48×36 hücre ve zemin referansını kullanır. Baş/gövde/uzuvlar birlikte yönlenir; bekleme, çömelme, itiş, iki elle uzanma ve yana iniş kareleri 720 ms içinde gösterilir. Gölge yerde kalır. Sol atlayış aynı karelerin aynasıdır. Azaltılmış harekette yalnız iniş karesi ve topun son konumu görünür. Top hareketi ve izi aynı 12 noktayı kullanır; eski hareketin üst direğin üzerine taşıp izden ayrılması giderildi.

Harita `goalGroups` verisini tek işarete indirgemez: `shotMapMarkers` her gol için ayrı işaret oluşturur. Önce farklı hedefler yerleştirilir; tekrarlar yakında, en az 24 SVG birimi aralıkla ve kale içinde çizilir. Sonuç beş golse aynı hedefte bile beş nokta vardır; sıfır puanlı/süresi dolan soruya sahte gol eklenmez. Sunucu hedefi korunur; yalnız çizim konumu kaydırılır. Görünür soru numarası eklenmedi; işaret başlığında soru/bölge/yön bulunur. Nokta yerleşimi soru dizisinin sırasından bağımsızdır.

Kullanıcının iPhone Chrome ekranındaki gri bölüm yerel otomatik doldurma/klavye araç çubuğudur; tarayıcı ilk yanıtta yanlışlıkla Safari diye adlandırılmıştı. Önerileri azaltmak için cevap alanı `type="search"`, `name="game-answer"`, `inputMode="text"`, `enterKeyHint="send"`, `autocomplete="off"`, `aria-autocomplete="none"` kullanır; formda da autocomplete kapalıdır. Alan hâlâ aynı DOM düğümüdür. Yerel çubuğu CSS ile gizleme veya klavyeyi bozabilecek readonly/fokus hileleri yoktur. Gerçek iPhone Chrome'da çubuğa etkisi henüz doğrulanmadı; kaldırıldığı iddia edilmez.

K48 gereği test paketi çalıştırılmadı. TypeScript/ESLint statik incelemesi ve sentetik Chromium görsel incelemesi yapılır. Harita regresyonları aynı hedefte beş gol, yakın merkezler, iki taraf/tüm kademeler, sıra bağımsızlığı ve gol olmayan soruların dışlanması için güncellendi; main sonrası çalışırlar.

## 7 Kasım 2026 güncellemesi — K51, pixel art

Kullanıcının kabul ettiği retro futbol yönü uygulandı. Koyu gece stadyumu, sarı vurgu ve beş nadirlik rengi korunur. `PixelPitch.tsx` sahneyi 160×85 hücrelik ızgarada çizer: basamaklı saha çizgileri, tribün, projektörler, kare file ve piksel DOKSANA tabelası. Sonuç haritası aynı arka planı kullanır; hedefler sunucudan gelen eski 640×340 koordinat sisteminde kalır.

Kalecinin bekleme, hazırlanma ve yatay atlayış kareleri ile top özgün hücre çizimleridir. Aynı renkli komşu hücreler SVG yollarında birleştirilir ve modül yüklenirken hazırlanır; görseller yeniden render'da üretilmez. `crispEdges`, piksel ızgarası ve `steps()` animasyonları keskin, kareli görünüm verir. Kaleci golün karşı tarafına atlar; doğru cevabı kurtarma davranışı eklenmez. Top izi basamaklıdır; hedef köşe çerçevesi, gol yazısı/puan paneli ve kare konfeti retro stile uyar.

Animasyon 600 ms top/550 ms kaleci akışını ve sunucu sonucu anahtarını korur. Ses, harici font/görsel, görsel üretim servisi, canvas döngüsü, yeni bağımlılık veya DB değişikliği yoktur. Erişilebilir SVG başlığı tek metin ifadesidir. `prefers-reduced-motion` hareketleri/kutlama katmanını kapatır; kaleci/top son konumu ve metinsel puan/nadirlik görünür kalır. Mobil input ve görünür alan kodu değiştirilmedi.

K48 gereği PR öncesi test paketi çalıştırılmadı. TypeScript ve hedefli ESLint statik kontrolü geçti. Chromium'da sentetik sahnelerin hazır/gol/yanlış ve azaltılmış hareket görünümleri incelendi; tek gol sahnesinde 83 SVG öğesi ve dolu erişilebilir başlık görüldü, azaltılmış harekette kaleci animasyonu `none` oldu. Sentetik oyun akışının 390×430 ve 375×320 görünür alanlarında soru/sahne/form birlikte sığdı; iki gol boyunca aynı input ve odak korundu, yatay taşma/konsol hatası görülmedi. Fiziksel telefon klavyesi kontrolü değildir.

## 7 Kasım 2026 güncellemesi — K49

Bu bölüm aşağıdaki ilk uygulama kaydının değişen davranışlarının yerine geçer. Soru kapsamı oyuncu DOM'undan kaldırılır; içerik, yönetim ve API alanı korunur.

Tur boyunca tek cevap alanı kullanılır; gol, süre bitişi ve sonraki hazır soru alanı sökmez. Başlatma/gönderim odağı kullanıcı dokunuşunda ağ isteğinden önce verilir; beklerken alan `readOnly` yapılmaz. Kullanıcı beklerken taslağı değiştirebilir; yanıtı bilinmeyen isteğin tekrarı yine aynı dondurulmuş cevabı/UUID'yi gönderir. Eski yanlış yanıt yeni taslağı yanlış olarak işaretlemez. IME/Enter koruması sürer. Sonraki soru yine oyuncu başlatınca açılır.

Mobil odak görünümü `visualViewport` yüksekliği/üst konumuna bağlanır; yeniden boyutlanmada formu kaydırmak yerine soru, sahne, sayaç ve sabit genişlikte gönderim düğmesi kalan alana sığdırılır. Uzun soru kendi alanında kaydırılabilir. Küçült düğmesi sayfaya döner; başlamış soru durmaz. Sonuç ekranında alan kaldırılır. İşletim sistemi veya kullanıcının kapattığı klavyeyi web uygulaması zorla açık tutamaz; gerçek cihazda ayrıca kontrol gerekir.

İlk girişte görünür beş kademe ve 20–100 puan açıklaması bulunur. Golde büyük puan, kanonik cevap, nadirlik adı ve beş segmentli gösterge kalıcıdır; kısa kutlama yazısı, konfeti ve parıltı eklenir. Puan/kademe doğrulanmış sunucu sonucundan gelir; canlı kullanım yüzdesi uydurulmaz. `prefers-reduced-motion` bütün kutlama hareketlerini kapatır; metinsel sonuç korunur. Ses ve sayfa içi hareket seçicisi yoktur. Sonuç haritasında numaralar yoktur; soru listesi korunur.

K48 uyarınca PR öncesi test paketi çalıştırılmadı. TypeScript ve değişen dosyalarda ESLint statik kontrolü geçti. Sentetik API ile Chromium görsel incelemesinde 390×430 ve 375×320 görünür alanlarda soru/sahne/cevap/gönderim birlikte görüntülendi; iki gol boyunca aynı input düğümü ve odağı korundu, kapsam metni ve yatay taşma görülmedi. Bu fiziksel iOS/Android klavye kontrolü değildir. Gol puanı/nadirlik/segment gösterimi için sahne testi güncellendi; testler main'e birleştirmeden sonra çalışacak. DB/API/puanlama değişikliği yoktur.

## İlk uygulama kaydı

6 Kasım 2026. Kabul edilmiş gece stadı yönü, özgün SVG/CSS varlıklarıyla tamamlandı. Oyun işlemleri, API, soru havuzu ve puan otoritesi değişmez.

## Görsel eşleme

`src/penalty.ts` yalnız sunucudan doğrulanmış soru durumunu çizim görünümüne dönüştürür. 20/40/60/80/100 kademeleri sırasıyla Ortaya, Açığa, Köşeye, Direk dibine ve Doksana bölgeleridir. Bütün hedefler kale içinde, 100 puanlık hedefler üst köşededir. Sağ/sol sunucunun kayıtlı tarafıdır; yön rastgele seçilmez. Puanın kendisi yeniden hesaplanmaz.

Kaydedilmiş gol veya süre doldu sonucu, yanlış deneme/bağlantı geri bildiriminden önceliklidir. Yanlış deneme yalnız ait olduğu tur, aktif soru ve revizyonda gösterilir. Sonraki soru başlamadan önce son kapanan vuruş görünür; sonraki sorunun süresi yalnız oyuncu başlatınca açılır.

Sahne kodu süre başlatmaz, cevap göndermez veya puan yazmaz. Animasyonun tamamlanması sonraki işlemin koşulu olamaz. Araştırma havuzunun boş puan/nadirlik alanları doldurulmaz; yerel deneme sentetik içerikle çalışır.

## Sahne ve sonuç haritası

`PenaltyScene.tsx` gece stadını, kale/ağı, kaleci siluetini ve topu özgün SVG ile çizer. CSS, kaydedilmiş golü 600 ms top hareketi ve 550 ms kaleci hareketiyle gösterir. Kaleci karşı tarafa açılır; doğru cevabı kurtarmaz. Yanlış deneme kale dışına gider, belirsiz ad tam ad ister, ağda sonucu bilinmeyen gönderime gol çizilmez. Süre doldu görünümü yalnız sunucunun kapattığı sorudan gelir.

Soru kapanınca kanonik cevap, kademe adı, kayıtlı yön ve puan metinle de gösterilir. Sonraki sorunun düğmesi hemen kullanılabilir; animasyon sonu olayı oyun akışına bağlanmaz. Yeni soruyu başlatmak önceki hareketi kesebilir ve süre/puanı etkilemez. Yenilemede hedef aynı kalır; aynı soru/revizyonun tekrarlanan yanıtı sayfa içinde ikinci animasyon anahtarı yaratmaz.

Maç sonu haritası yalnız gol kayıtlarını konumlandırır; numaralar soru sırasıdır. Aynı noktaya gelen vuruşlar tek noktada bütün numaralarıyla gösterilir. Süre dolmuş soruya sahte gol noktası eklenmez; soru bazında metinsel sonuç listesi korunur. Eski tanıtım SVG'sinin yerini bu oyuna bağlı sahne aldı.

## Hareket ve mobil giriş

“Sistem ayarı” varsayılandır; `prefers-reduced-motion: reduce` top/kaleci animasyonlarını kapatır. Sayfa içindeki “Azaltılmış” seçimi de animasyonları kapatıp kayıtlı son konumu doğrudan gösterir. Sistem azaltılmış hareket isterken manuel seçim bunu açamaz. Seçim hesap tercihi olarak kaydedilmez.

Sonuçlar renk dışında isim, bölge, yön ve puanla anlaşılır. Sahne SVG'sinin erişilebilir açıklaması ve metinsel canlı sonuç bölgesi vardır. Hareketi azaltmak sonucu veya hedefi değiştirmez. Bu aşama ses üretmez.

Mobil form sayaç, cevap alanı ve gönderim düğmesini aynı bölgede tutar. Alan 16 px metin ve en az 48 px yüksekliğe sahiptir; otomatik düzeltme/yazım önerisi kapalı, Enter eylemi gönderimdir. IME kompozisyonu sırasında Enter gönderilmez; soru değişiminde kompozisyon durumu sıfırlanır. Vur düğmesine dokunurken açık cevap odağı korunur. Görünür alan boyutu değişirse odaktaki form tekrar görünür konuma alınır.

## Doğrulama ve sınırları

21 hızlı testin sekizi penaltı modeli/sahnesine aittir. Beş kademe ve iki yön, kale içinde hedef, 100 puanın üst köşesi, kaydedilmiş golün eski yanlış/ağ durumuna önceliği, tur/soru/revizyon eşleşmesi ve çakışan harita numaraları test edildi. Revizyon koşulu geçici olarak kaldırıldığında eski yanlış testi başarısız oldu; özgün kod geri yüklendi. Lint/TypeScript ve istemci/Worker derlemesi geçti. Mevcut 48 DB/HTTP/migration testi CI'da korunur; bu aşamada SQL veya API sözleşmesi değişmedi.

Gerçek tarayıcıda yanlış → belirsiz → Enter ile 20 puanlık gol, sağa 40 puanlık gol, sola 100 puanlık üst köşe, süre sonunda 0 ve 260 puanlık maç sonu haritası doğrulandı. Aynı hedefte 3. ve 5. sorular birlikte göründü. Manuel azaltılmış harekette hesaplanan animasyon adı `none`, hedef aynıydı. 360×800 ve 360×480 görünümünde yatay taşma yoktu; daralan görünümde sayaç, cevap ve gönderim ekrandaydı. Konsol hatası görülmedi.

Bu dar ekran kontrolü gerçek iOS/Android sanal klavye veya fiziksel IME cihaz testi değildir; kapalı beta öncesi gerçek telefon kontrolü gerekir. Ağda yanıt kaybının kayıt bütünlüğü mevcut HTTP/RPC testleriyle, görsel belirsizlik ise model/sahne testleriyle doğrulandı. Üretim yükü, Google Auth veya gerçek içerik yayını bu aşamanın sonucu değildir.
