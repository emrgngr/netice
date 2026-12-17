:::bilgi Bu konuda neler öğreneceksiniz?
- Üretimin sistem yaklaşımıyla tanımı, üretim türleri ve süreç seçimi
- Kuruluş yeri seçiminin etkenleri ve yöntemleri (faktör puanlama, ağırlık merkezi, başabaş)
- Tesis yerleşimi türleri, hat dengeleme, çevrim süresi ve denge etkinliği
- Kapasite kavramları, toplu (agregat) planlama stratejileri ve ana üretim çizelgesi
- Talep tahmini: nitel yöntemler, hareketli ortalama, ağırlıklı ortalama, üssel düzeltme ve hata ölçüleri
- Stok yönetimi: stok maliyetleri, ABC analizi, EOQ, yeniden sipariş noktası, Q ve P sistemleri
- MRP, MRP II ve ERP; net ihtiyaç hesabı ve ürün ağacı patlatması
- Tam zamanında üretim ve yalın üretim araçları
- Toplam kalite yönetimi, kalite öncüleri, istatistiksel kalite kontrolü ve kabul örneklemesi
:::

Üretim yönetimi (işlemler yönetimi), KPSS A İşletme testinde hem kavram hem işlem sorusunun birlikte geldiği tek alandır. Kaynakların verdiği dağılımlar farklı olsa da bu bölümden her sınavda birkaç soru beklenir; EOQ, yeniden sipariş noktası, üssel düzeltme ve hat dengeleme hesapları ile yerleşim türleri, MRP-JIT karşılaştırması ve kalite öncüleri eşleştirmesi en sık sorulan kalıplardır. Bu anlatımda her başlığı "sınavda nasıl sorulur?" sorusuyla birlikte ele alacağız.

## 1. Üretim ve Üretim Sistemleri

### Üretimin tanımı ve sistem yaklaşımı

**Üretim**, insan ihtiyaçlarını karşılayacak mal ve hizmetlerin, girdilerin bir dönüşüm sürecinden geçirilmesiyle meydana getirilmesidir. Sistem yaklaşımıyla bakıldığında üretim dört öğeden oluşur:

- **Girdiler:** emek, sermaye, hammadde, enerji, bilgi, girişimcilik.
- **Dönüşüm süreci:** fiziksel (imalat), yer (taşımacılık), zaman (depolama), mülkiyet (ticaret), fizyolojik (sağlık), bilgi (eğitim) dönüşümleri.
- **Çıktılar:** mal ve hizmetler, ayrıca istenmeyen çıktılar (atık, kirlilik).
- **Geri bildirim ve kontrol:** çıktının standartla karşılaştırılıp sürecin düzeltilmesi.

Mal üretimi ile hizmet üretimi arasında da sınavda sorulan farklar vardır: hizmet soyuttur, stoklanamaz, üretim ve tüketim çoğu zaman eş zamanlıdır, müşteri sürece katılır ve kaliteyi ölçmek daha zordur.

### Verimlilik, etkinlik ve etkililik

- **Verimlilik (prodüktivite):** çıktı / girdi. Kısmi (emek verimliliği gibi) ya da toplam faktör verimliliği olarak ölçülür.
- **Etkililik:** hedefe ulaşma derecesi ("doğru işi yapmak").
- **Etkinlik:** kaynakları israf etmeden kullanma ("işi doğru yapmak").

### Üretim türleri

| Tür | Hacim – çeşit | Örnek |
|---|---|---|
| Proje tipi | Tek seferlik, çok büyük iş | Köprü, baraj, gemi |
| Siparişe göre (atölye) | Düşük hacim – yüksek çeşit | Kalıphane, matbaa |
| Parti (kesikli) | Orta hacim – orta çeşit | Ayakkabı, mobilya, ilaç |
| Kitle (seri) | Yüksek hacim – düşük çeşit | Otomobil, beyaz eşya |
| Sürekli (akış) | Çok yüksek hacim – tek tip | Rafineri, çimento, şeker |

Hayes-Wheelwright ürün-süreç matrisi bu ilişkiyi özetler: ürün standartlaştıkça ve hacim büyüdükçe süreç atölyeden sürekli akışa doğru kayar; esneklik azalır, birim maliyet düşer.

:::ornek Örnek 1 — Üretim türü belirleme
Bir işletme müşteri siparişine göre her biri farklı ölçülerde, az sayıda özel makine parçası üretmekte; genel amaçlı tezgâhlar ve çok becerili ustalar kullanmaktadır. Bu işletmenin üretim türü aşağıdakilerden hangisidir?

A) Sürekli üretim
B) Kitle üretimi
C) Siparişe göre atölye üretimi
D) Proje tipi üretim
E) Parti üretimi
---
Çok çeşitli, düşük hacimli, müşteri siparişine bağlı üretim ile genel amaçlı makine ve nitelikli işgücü atölye tipi üretimin göstergesidir. Sürekli ve kitle üretimi standart ürün ve yüksek hacim ister. Proje tipi üretim tek, büyük ve taşınamaz işler içindir. Parti üretiminde ürünler belirli miktarlarda tekrarlanır. Yanıt **C**.
:::

**Sınav ipucu:** Soru kökündeki "standart ürün, yüksek hacim, özel amaçlı makine" ifadeleri kitle/sürekli üretimi; "sipariş, çeşit, genel amaçlı makine, usta işçi" ifadeleri atölye üretimini işaret eder.

## 2. Kuruluş Yeri Seçimi

### Etkenler

Kuruluş yeri uzun vadeli, geri dönüşü pahalı bir karardır. Klasik yaklaşım (Alfred Weber) kuruluş yerini taşıma maliyetlerini en aza indiren nokta olarak görür. Başlıca etkenler:

- Hammaddeye yakınlık (hammadde ağırlık kaybediyorsa: şeker, çimento, kereste)
- Pazara yakınlık (ürün bozulabilir ya da taşıması pahalıysa: ekmek, beton, içecek)
- İşgücü, enerji, su ve ulaştırma olanakları
- Arazi maliyeti, vergi ve devlet teşvikleri, iklim, yasal ve çevresel koşullar

Hizmet işletmelerinde ise müşteriye yakınlık ve gelir (talep) belirleyicidir.

### Yöntemler

- **Faktör (ağırlıklı) puanlama:** Kriterlere ağırlık verilir, adaylar puanlanır, ağırlıklı toplamı en yüksek yer seçilir. Nitel etkenleri de hesaba katar.
- **Başabaş (maliyet-hacim) analizi:** Her adayın sabit ve değişken maliyeti doğrularla gösterilir; beklenen üretim hacminde toplam maliyeti en düşük olan yer seçilir.
- **Ağırlık merkezi yöntemi:** Dağıtım noktalarının koordinatlarının taşıma hacmiyle ağırlıklandırılmış ortalaması: X = Σ(xᵢ·Vᵢ)/ΣVᵢ, Y = Σ(yᵢ·Vᵢ)/ΣVᵢ.
- **Ulaştırma modeli:** Birden çok fabrika ve depo arasında toplam taşıma maliyetini en aza indiren dağıtım.

:::ornek Örnek 2 — Ağırlık merkezi
Bir dağıtım merkezi üç mağazaya hizmet verecektir. Mağazaların koordinatları ve aylık sevkiyat hacimleri: M1 (2, 4) – 100 ton, M2 (6, 2) – 200 ton, M3 (8, 8) – 100 ton. Ağırlık merkezi yöntemine göre deponun koordinatları nedir?

A) (5,5; 4)
B) (5,33; 4,67)
C) (6; 4)
D) (5,5; 5)
E) (4; 5,5)
---
X = (2·100 + 6·200 + 8·100)/400 = (200 + 1.200 + 800)/400 = 2.200/400 = 5,5. Y = (4·100 + 2·200 + 8·100)/400 = (400 + 400 + 800)/400 = 1.600/400 = 4. Depo (5,5; 4) noktasına kurulur. (5,33; 4,67) hacimleri dikkate almayan basit ortalamadır. Yanıt **A**.
:::

**Sınav ipucu:** Ağırlık merkezi sorusunda koordinatların basit ortalamasını almak en yaygın çeldiricidir; mutlaka hacimle ağırlıklandırın.

## 3. Tesis Yerleşimi ve Hat Dengeleme

### Yerleşim türleri

| Tür | Uygun olduğu durum | Güçlü / zayıf yön |
|---|---|---|
| Ürüne göre (hat, akış) | Yüksek hacim, standart ürün | Düşük birim maliyet / düşük esneklik, bir arıza tüm hattı durdurur |
| Sürece göre (işlevsel) | Düşük hacim, çok çeşit | Esneklik / ara stok, karmaşık akış |
| Sabit konumlu | Taşınamaz büyük ürün | Ürün yerinde, kaynaklar gelir |
| Hücresel (grup teknolojisi) | Benzer parça aileleri | Hat verimliliği ile atölye esnekliğini birleştirir |

Hizmetlerde de benzer mantık geçerlidir: hastanede bölümlere göre (süreç), kafeteryada sıralı tezgâhlara göre (ürün) yerleşim görülür. Perakende yerleşiminde amaç müşteriyi ürünlerle en çok karşılaştırmaktır; depo yerleşiminde ise taşıma süresini en aza indirmektir.

### Hat dengeleme

Ürüne göre yerleşimde işler istasyonlara, her istasyonun yükü çevrim süresini aşmayacak biçimde dağıtılır.

- **Çevrim süresi (C)** = günlük kullanılabilir süre / günlük talep
- **En az istasyon sayısı** = Σ iş süreleri / C (yukarı yuvarlanır)
- **Denge etkinliği** = Σ iş süreleri / (n × C); boş zaman oranı = 1 − etkinlik

:::ornek Örnek 3 — Hat dengeleme
Günde 7 saat (420 dakika) çalışan bir hatta günlük talep 140 birim, bir birimin toplam iş süresi 10 dakikadır. Hat 4 istasyonla dengelenirse en az istasyon sayısı ve denge etkinliği nedir?

A) 3 istasyon – %75
B) 4 istasyon – %83,3
C) 3 istasyon – %83,3
D) 4 istasyon – %75
E) 5 istasyon – %66,7
---
Çevrim süresi = 420/140 = 3 dakika. En az istasyon = 10/3 = 3,33 → 4 istasyon. Denge etkinliği = 10/(4 × 3) = 10/12 ≈ %83,3; boş zaman oranı yaklaşık %16,7’dir. 3 istasyon aşağı yuvarlama hatasıdır; 3 istasyonla 3 dakikalık çevrim tutturulamaz. Yanıt **B**.
:::

:::dikkat İstasyon sayısı daima yukarı yuvarlanır
En az istasyon sayısı 4,1 bile çıksa 5’e yuvarlanır; çünkü 4 istasyonun toplam kapasitesi (4 × C) iş içeriğini karşılamaz. Ayrıca çevrim süresi en uzun tekil işten kısa olamaz; en uzun iş 4 dakikaysa çevrim süresi en az 4 dakikadır ve bu, ulaşılabilecek en yüksek üretim hızını sınırlar.
:::

**Sınav ipucu:** "Esneklik" ve "çeşit" kelimeleri sürece göre yerleşimi, "hat, montaj, standart" kelimeleri ürüne göre yerleşimi, "gemi, uçak, köprü" ise sabit konumu çağrıştırmalıdır.

## 4. Kapasite ve Üretim Planlama

### Kapasite ölçüleri

- **Tasarım kapasitesi:** ideal koşullarda ulaşılabilecek en yüksek çıktı.
- **Etkin kapasite:** bakım, hazırlık, ürün karması gibi olağan kısıtlar düşüldükten sonraki kapasite.
- **Gerçek çıktı:** fiilen üretilen miktar.
- **Kapasite kullanım oranı** = gerçek çıktı / tasarım kapasitesi; **verimlilik (etkinlik)** = gerçek çıktı / etkin kapasite.

Kapasite kararlarında ölçek ekonomileri, darboğaz (sistemin çıktısını en yavaş halka belirler; Goldratt’ın kısıtlar teorisi) ve kapasite yastığı kavramları önemlidir.

:::ornek Örnek 4 — Kapasite oranları
Bir fırının tasarım kapasitesi günde 5.000 ekmek, etkin kapasitesi 4.000 ekmektir; fırın günde 3.600 ekmek üretmektedir. Buna göre kapasite kullanım oranı ile verimlilik oranı sırasıyla yüzde kaçtır?

A) 80 – 90
B) 90 – 72
C) 72 – 80
D) 72 – 90
E) 90 – 80
---
Kapasite kullanımı = 3.600/5.000 = %72; verimlilik = 3.600/4.000 = %90. %80 ise etkin kapasitenin tasarım kapasitesine oranıdır. Yanıt **D**.
:::

### Toplu (agregat) planlama

Orta vadede (3–18 ay) ürün aileleri düzeyinde üretim, işgücü ve stok düzeyini belirler.

- **Kovalama stratejisi:** Üretim her dönem talebe eşitlenir; işe alma-çıkarma veya fazla mesai kullanılır, stok tutulmaz.
- **Düz (seviye) strateji:** Üretim ve işgücü sabit; dalgalanmalar stok ve sipariş birikimiyle karşılanır.
- **Karma strateji:** Fazla mesai, fason, geçici işçi, talebi yönlendirme (fiyat indirimi, ters mevsim ürünü) birlikte kullanılır.

Toplu plan, ürün bazında ayrıştırılarak **ana üretim çizelgesine (MPS)** dönüşür; MPS de MRP’nin ana girdisidir. Planlama hiyerarşisi: stratejik kapasite planı → toplu plan → ana üretim çizelgesi → MRP → atölye çizelgelemesi.

Atölye çizelgelemesinde öncelik kuralları da sorulur: ilk gelen ilk işlem görür (FCFS), en kısa işlem süresi (SPT; ortalama akış süresini en aza indirir), en erken teslim tarihi (EDD; en büyük gecikmeyi en aza indirir) ve kritik oran. İki makineli akış tipi atölyede toplam tamamlanma süresini en aza indiren yöntem Johnson kuralıdır.

**Sınav ipucu:** "Stok tutmadan talebi izlemek" kovalama, "sabit işgücü ve stokla dengeleme" düz stratejidir; bu iki tanımı karıştıran şıklar sık görülür.

## 5. Talep Tahmini

### Nitel yöntemler

Geçmiş veri yoksa ya da yeni ürün söz konusuysa kullanılır: **Delphi** (anonim, çok turlu uzman görüşü; RAND Corporation), yönetici görüşleri jürisi, satış gücü birleşimi, tüketici (pazar) araştırması.

### Nicel yöntemler

Zaman serisi bileşenleri trend, mevsimsellik, konjonktürel dalgalanma ve rastgele değişimdir.

- **Basit hareketli ortalama:** son n dönemin ortalaması. n büyüdükçe tahmin daha düzgün ama değişime daha geç tepki verir.
- **Ağırlıklı hareketli ortalama:** son dönemlere daha büyük ağırlık; ağırlıklar toplamı 1.
- **Üssel düzeltme:** Fₜ₊₁ = Fₜ + α(Aₜ − Fₜ) = αAₜ + (1 − α)Fₜ. 0 ≤ α ≤ 1.
- **Trend analizi ve regresyon:** Y = a + bX; nedensel yöntemlerde talep, fiyat ve gelir gibi açıklayıcı değişkenlerle ilişkilendirilir.

:::ornek Örnek 5 — Üssel düzeltme
Bir ürün için Ocak tahmini 1.000 birim, gerçekleşen talep 900 birimdir. α = 0,3 ise Şubat tahmini kaç birimdir?

A) 900
B) 930
C) 970
D) 1.000
E) 1.030
---
Fₜ₊₁ = 1.000 + 0,3 × (900 − 1.000) = 1.000 − 30 = 970. Talep tahminin altında gerçekleştiği için yeni tahmin aşağı düzeltilir, ama hatanın yalnızca %30’u kadar. 930, hata katsayısını (1 − α) = 0,7 alan çözümdür. Yanıt **C**.
:::

:::ornek Örnek 6 — Hareketli ortalama karşılaştırması
Son dört haftanın satışları en eskiden en yeniye 60, 70, 80, 90 birimdir. Üç haftalık basit hareketli ortalama (BHO) ile en yeni haftaya 0,5, öncekine 0,3, en eskiye 0,2 ağırlık veren ağırlıklı hareketli ortalama (AHO) tahminleri hangisinde doğru verilmiştir?

A) BHO 80, AHO 83
B) BHO 75, AHO 80
C) BHO 80, AHO 80
D) BHO 85, AHO 83
E) BHO 75, AHO 83
---
BHO = (70 + 80 + 90)/3 = 80. AHO = 0,5 × 90 + 0,3 × 80 + 0,2 × 70 = 45 + 24 + 14 = 83. Artan trendde ağırlıklı ortalama son gözleme daha yakındır ama iki yöntem de gerçekleşmenin gerisinde kalır. 75 dört haftanın ortalamasıdır. Yanıt **A**.
:::

### Hata ölçüleri

- **MAD** (ortalama mutlak sapma) = Σ∣hata∣ / n
- **MSE** (hata kareleri ortalaması): büyük hataları daha çok cezalandırır.
- **MAPE** (ortalama mutlak yüzde hata): ölçekten bağımsızdır.
- **İzleme sinyali** = kümülatif hata / MAD; genellikle ±4 aralığı dışına çıkması tahmin modelinde sistematik sapma olduğunu gösterir.

:::dikkat α’nın yorumu ters çevrilmesin
α büyüdükçe tahmin son gerçekleşmeye daha **duyarlı** olur, yani rastgele dalgalanmaları daha çok yansıtır; α küçüldükçe tahmin daha **düzgün** (durağan) olur. Hareketli ortalamada ise n büyüdükçe düzgünlük artar. "α büyürse tahmin dalgalanmalardan daha az etkilenir" ifadesi yanlıştır.
:::

**Sınav ipucu:** Üssel düzeltme sorusunda önce hatayı (gerçekleşen − tahmin) bulun, α ile çarpıp eski tahmine ekleyin; işaretin yönü cevabı hemen eler.

## 6. Stok Yönetimi

### Stok türleri ve maliyetleri

Stoklar hammadde, yarı mamul (süreç içi), mamul ve bakım-onarım malzemesi olarak tutulur. Tutulma nedenleri: talep dalgalanmasına karşı koruma (emniyet stoku), mevsimsel hazırlık (öngörülü stok), parti büyüklüğünden doğan çevrim stoku, taşımadaki mal (boru hattı stoku) ve fiyat artışına karşı spekülatif stok.

Maliyetler: **sipariş (hazırlık) maliyeti** – siparişe bağlı sabit tutar; **elde tutma maliyeti** – depolama, sigorta, sermayenin fırsat maliyeti, bozulma-eskime; **stoksuz kalma maliyeti** – kaybedilen satış ve itibar.

### ABC analizi

Pareto ilkesine dayanır: A grubu (kalemlerin yaklaşık %10–20’si, değerin %70–80’i) sıkı denetim; B grubu orta; C grubu (kalemlerin büyük çoğunluğu, değerin küçük bir kısmı) basit denetim. Sınıflama yıllık kullanım değerine (yıllık miktar × birim değer) göre yapılır.

### Ekonomik sipariş miktarı (EOQ)

F. W. Harris’in 1913’te geliştirdiği, Wilson’ın yaygınlaştırdığı model şu varsayımlara dayanır: talep bilinir ve sabittir, tedarik süresi sabittir, sipariş tek seferde gelir, miktar indirimi yoktur, stoksuz kalmaya izin verilmez.

- Yıllık sipariş maliyeti = (D/Q) × S
- Yıllık elde tutma maliyeti = (Q/2) × H
- **EOQ = √(2DS/H)**; bu noktada iki maliyet birbirine eşittir.
- Yıllık sipariş sayısı = D/EOQ; siparişler arası süre = çalışma günü / sipariş sayısı.

:::ornek Örnek 7 — EOQ ve sipariş aralığı
Yıllık talebi 7.200 birim olan bir ürünün sipariş maliyeti 100 TL, birim yıllık elde tutma maliyeti 16 TL’dir. Yılda 360 gün çalışan işletme EOQ ile sipariş verirse siparişler arası süre kaç gün olur?

A) 10
B) 12
C) 15
D) 20
E) 24
---
EOQ = √(2 × 7.200 × 100/16) = √90.000 = 300 birim. Yıllık sipariş sayısı = 7.200/300 = 24. Siparişler arası süre = 360/24 = 15 gün. 24 sipariş sayısıdır; süreyle karıştırılmamalıdır. Yanıt **C**.
:::

:::ornek Örnek 8 — EOQ’nun duyarlılığı (öncüllü)
EOQ modelinde
I. Sipariş maliyeti artarsa EOQ artar.
II. Elde tutma maliyeti artarsa EOQ artar.
III. Yıllık talep 4 katına çıkarsa EOQ 2 katına çıkar.
ifadelerinden hangileri doğrudur?

A) Yalnız I
B) Yalnız III
C) I ve II
D) I ve III
E) I, II ve III
---
S payda olduğu için S artınca EOQ artar (I doğru). H paydada olduğu için H artınca EOQ azalır; elde tutmak pahalıysa daha küçük ve sık sipariş verilir (II yanlış). D karekök içinde olduğundan 4 katı talep √4 = 2 katı EOQ verir (III doğru). Yanıt **D**.
:::

### Yeniden sipariş noktası ve stok sistemleri

- **ROP = d × L + emniyet stoku** (d: günlük talep, L: tedarik süresi).
- **Sürekli gözden geçirme (Q) sistemi:** stok sürekli izlenir, ROP’ye inince sabit miktar (EOQ) sipariş edilir; aralık değişkendir. İki kutu sistemi basit bir Q sistemidir.
- **Periyodik gözden geçirme (P) sistemi:** sabit aralıklarla sayım; hedef düzeye tamamlayacak değişken miktar sipariş edilir. Q sistemine göre daha fazla emniyet stoku gerektirir.

:::ornek Örnek 9 — Yeniden sipariş noktası
Bir eczane deposunda bir ilacın günlük talebi 25 kutu, tedarik süresi 8 gündür. Depo 60 kutu emniyet stoku tutmaktadır. Stok kaç kutuya düştüğünde sipariş verilmelidir?

A) 200
B) 225
C) 240
D) 260
E) 285
---
ROP = 25 × 8 + 60 = 200 + 60 = 260 kutu. Sipariş verildikten sonra 8 günde 200 kutu tüketilir; yeni parti geldiğinde elde 60 kutu emniyet stoku kalır. 200 emniyet stoku unutulduğunda bulunur. Yanıt **D**.
:::

**Sınav ipucu:** EOQ sorularında son adımda yıllık sipariş maliyeti ile elde tutma maliyetinin eşit çıktığını kontrol edin; eşit değilse hesapta hata vardır.

## 7. MRP, MRP II ve ERP

Joseph Orlicky’nin sistemleştirdiği **malzeme ihtiyaç planlaması (MRP)**, bağımlı talepli kalemleri planlar. Bağımsız talep (nihai ürün, yedek parça) tahminle belirlenirken bağımlı talep nihai ürünün planından hesaplanır.

**Girdiler:** ana üretim çizelgesi (ne, ne zaman, ne kadar), ürün ağacı/malzeme listesi (BOM; düzeyler ve miktarlar), stok kayıtları (eldeki stok, planlanmış girişler, tedarik süreleri, parti büyüklüğü).

**İşleyiş:**
1. Brüt ihtiyaç ürün ağacı patlatılarak bulunur.
2. Net ihtiyaç = brüt ihtiyaç − eldeki stok − planlanmış girişler (+ emniyet stoku).
3. Net ihtiyaç tedarik süresi kadar geriye kaydırılarak (zaman ötelemesi) **planlanmış sipariş serbest bırakma** zamanı bulunur.

**Çıktılar:** planlanmış siparişler, istisna raporları, yeniden planlama bildirimleri.

:::ornek Örnek 10 — Ürün ağacı ve net ihtiyaç
Bir masa (M) 1 tabla (T) ve 4 ayaktan (A) oluşur; her ayak 2 vida (V) ile bağlanır. 50 masa üretilecektir. Eldeki stok 20 ayak ve 100 vida olduğuna göre net vida ihtiyacı kaç adettir?

A) 200
B) 260
C) 300
D) 360
E) 400
---
Ayak brüt ihtiyacı = 50 × 4 = 200; net ayak = 200 − 20 = 180. Vida, üretilecek ayaklara takılacağı için brüt vida = 180 × 2 = 360; net vida = 360 − 100 = 260. Ayak stoğunu dikkate almadan 400 − 100 = 300 bulunur; bu, üst düzeyin net ihtiyacından türetme kuralının ihlalidir. Yanıt **B**.
:::

**MRP II** (imalat kaynak planlaması, Oliver Wight) MRP’ye kapasite ihtiyaç planlaması, işgücü, satın alma ve finansal planlamayı ekler. **ERP** (kurumsal kaynak planlaması) üretim, muhasebe, finans, insan kaynakları, satış ve tedarik zincirini tek veri tabanında bütünleştirir.

**Sınav ipucu:** Alt düzey bir kalemin brüt ihtiyacı daima üst düzeyin net (planlanmış sipariş) miktarından türetilir; ara düzey stoklarını atlamayın.

## 8. Tam Zamanında Üretim ve Yalın Üretim

**Tam zamanında üretim (JIT)**, Toyota’da Taiichi Ohno ve Shigeo Shingo’nun katkılarıyla gelişmiştir; Batı’da yalın üretim (Womack ve Jones, "Dünyayı Değiştiren Makine") adıyla yaygınlaşmıştır. Temel düşünce: değer katmayan her etkinlik israftır (muda).

**Yedi israf:** aşırı üretim, bekleme, taşıma, gereksiz işlem, fazla stok, gereksiz hareket, hatalı ürün. (Bazı kaynaklar kullanılmayan çalışan yeteneğini sekizinci israf olarak ekler.)

**Araçlar ve kavramlar:**
- **Çekme sistemi ve kanban:** sonraki süreç ihtiyacını kartla bildirir; üretim talep gelince başlar.
- **Küçük parti ve SMED:** hazırlık süresi kısaldıkça küçük parti ekonomik olur.
- **Poka-yoke:** hatayı fiziksel olarak önleyen düzenek.
- **Jidoka (otonomasyon):** anormallikte hattı durdurma; andon ışıkları.
- **Heijunka:** üretim yükünü dengeleme. **Kaizen:** sürekli küçük iyileştirme. **5S:** ayıkla, düzenle, temizle, standartlaştır, sürdür.
- **Toplam üretken bakım (TPM)** ve az sayıda güvenilir tedarikçiyle uzun dönemli ortaklık.

| Ölçüt | MRP | JIT |
|---|---|---|
| Mantık | İtme (plana göre) | Çekme (talebe göre) |
| Stok | Tampon olarak kabul | İsraf olarak görülür |
| Araç | Bilgisayarlı planlama | Kanban, görsel kontrol |
| Tedarikçi | Çok sayıda, fiyat odaklı | Az sayıda, ortaklık |

:::ornek Örnek 11 — Yalın üretim aracı
Bir montaj hattında yanlış yönde takılan parçanın yuvaya fiziksel olarak oturmamasını sağlayan düzenek, yalın üretimin hangi aracına örnektir?

A) Kanban
B) Heijunka
C) Poka-yoke
D) SMED
E) Andon
---
Hatanın yapılmasını fiziksel olarak imkânsız kılan ya da anında fark ettiren düzenekler poka-yoke’dir (hata önleme; Shingo). Kanban üretim yetkisi kartı, heijunka yük dengeleme, SMED hızlı kalıp değişimi, andon ise sorunu görsel ya da sesli olarak bildiren sinyal sistemidir. Yanıt **C**.
:::

:::dikkat JIT stoksuzluk değil, israfsızlıktır
JIT’in hedefi "sıfır stok" olarak özetlense de asıl amaç stokun gizlediği sorunları (makine arızası, hazırlık süresi, kalite hatası) görünür kılıp çözmektir. Ohno’nun su-kaya benzetmesinde stok su seviyesi, sorunlar kayalardır: su azaldıkça kayalar ortaya çıkar. Ayrıca JIT itme değil çekme sistemidir; "MRP çekme sistemidir" ifadesi yanlıştır.
:::

**Sınav ipucu:** Japonca terimler eşleştirme sorularının gözdesidir: kanban – kart, poka-yoke – hata önleme, jidoka – otonom kontrol, kaizen – sürekli iyileştirme, muda – israf, heijunka – dengeleme.

## 9. Toplam Kalite Yönetimi ve İstatistiksel Kalite Kontrolü

### Kalite tanımları ve boyutları

Juran kaliteyi "kullanıma uygunluk", Crosby "şartlara uygunluk" olarak tanımlar. David Garvin’in sekiz kalite boyutu: performans, özellikler, güvenilirlik, uygunluk, dayanıklılık, hizmet görülebilirlik, estetik ve algılanan kalite.

Kalite maliyetleri: **önleme** (eğitim, tasarım), **değerlendirme** (muayene, test), **iç hata** (hurda, yeniden işleme) ve **dış hata** (garanti, iade, itibar kaybı). TKY, önlemeye harcamanın toplam kalite maliyetini düşürdüğünü savunur.

### Kalite öncüleri

| Düşünür | Anahtar katkı |
|---|---|
| W. Shewhart | Kontrol grafikleri, PUKÖ’nün ilk biçimi |
| W. E. Deming | 14 ilke, PUKÖ döngüsü, sistem kaynaklı sorunlar |
| J. M. Juran | Kalite üçlemesi (planlama-kontrol-iyileştirme), kullanıma uygunluk, Pareto’nun kaliteye uyarlanması |
| P. B. Crosby | Sıfır hata, "kalite bedavadır" |
| A. V. Feigenbaum | Toplam kalite kontrol |
| K. Ishikawa | Balık kılçığı diyagramı, kalite çemberleri |
| G. Taguchi | Kalite kayıp fonksiyonu, sağlam tasarım |

TKY ilkeleri: müşteri odaklılık (iç ve dış müşteri), üst yönetim liderliği, tüm çalışanların katılımı, süreç yaklaşımı, sürekli iyileştirme, verilere dayalı karar, tedarikçilerle işbirliği. İlgili modeller: ISO 9001 kalite yönetim sistemi standardı ve EFQM mükemmellik modeli. Altı Sigma, milyon fırsatta yaklaşık 3,4 hata hedefiyle DMAIC döngüsünü kullanır.

**Yedi temel kalite aracı:** kontrol listesi, histogram, Pareto diyagramı, neden-sonuç diyagramı, serpilme diyagramı, kontrol grafiği, akış şeması (bazı kaynaklarda tabakalaşma).

### Kontrol grafikleri

Shewhart’a göre değişkenlik **genel (rastlantısal) nedenler** ve **özel (belirlenebilir) nedenler** kaynaklıdır. Kontrol grafiği özel nedenleri ayırt eder; noktalar sınırlar içinde ve rastgele dağılıyorsa süreç istatistiksel kontrol altındadır.

| Grafik | Veri | Sınırlar |
|---|---|---|
| x̄ | Ölçülebilir değişken, ortalama | x̿ ± A₂·R̄ |
| R | Ölçülebilir değişken, yayılım | D₃·R̄ ve D₄·R̄ |
| p | Hatalı oranı (nitelik) | p̄ ± 3√(p̄(1 − p̄)/n) |
| c | Birimdeki hata sayısı (nitelik) | c̄ ± 3√c̄ |

**Süreç yeterliliği:** Cp = (ÜSL − ASL)/6σ. Cp < 1 yetersiz, Cp ≥ 1,33 genellikle yeterli kabul edilir; Cpk sürecin ortalanmasını da hesaba katar.

:::ornek Örnek 12 — c grafiği
Bir boya hattında her araç kaportasında görülen kusur sayısı izlenmektedir. 20 aracın incelenmesinde toplam 80 kusur bulunmuştur. 3 sigma c grafiğinin üst kontrol sınırı kaçtır?

A) 4
B) 6
C) 8
D) 10
E) 12
---
c̄ = 80/20 = 4. c grafiği Poisson dağılımına dayandığı için standart sapma √c̄ = 2’dir. Üst sınır = 4 + 3 × 2 = 10; alt sınır 4 − 6 negatif çıktığından 0 alınır. Kaporta başına kusur sayısı izlendiği için p değil c grafiği uygundur. Yanıt **D**.
:::

### Kabul örneklemesi

Partinin tamamı yerine örneklem incelenerek kabul-ret kararı verilir. **Üretici riski (α, I. tip hata):** iyi partinin reddi. **Tüketici riski (β, II. tip hata):** kötü partinin kabulü. Operasyon karakteristik (OC) eğrisi, farklı kusur oranlarında partinin kabul olasılığını gösterir; AQL kabul edilebilir kalite düzeyi, LTPD parti toleransı kusur yüzdesidir.

:::ornek Örnek 13 — Kalite öncüleri eşleştirme
Aşağıdaki eşleştirmelerden hangisi yanlıştır?

A) Deming – 14 ilke
B) Ishikawa – Kalite çemberleri
C) Crosby – Kalite kayıp fonksiyonu
D) Juran – Kalite üçlemesi
E) Feigenbaum – Toplam kalite kontrol
---
Kalite kayıp fonksiyonu Taguchi’ye aittir: ürün hedef değerden saptıkça, şartname sınırları içinde kalsa bile topluma kayıp artar. Crosby sıfır hata ve "kalite bedavadır" düşüncesiyle bilinir. Diğer eşleştirmeler doğrudur. Yanıt **C**.
:::

:::dikkat Kontrol sınırı ≠ şartname sınırı
Kontrol sınırları sürecin kendi doğal değişkenliğinden (±3σ) hesaplanır; şartname (tolerans) sınırları ise müşteri ya da tasarım tarafından belirlenir. Süreç kontrol altında olup yine de şartnameyi karşılamayabilir; bunu Cp ve Cpk ölçer. Ayrıca p grafiği "hatalı ürün", c grafiği "hata sayısı" içindir.
:::

**Sınav ipucu:** "Ölçülebilir" (mm, kg, ml) kelimesi x̄-R grafiğini; "hatalı/hatasız" p grafiğini; "birimdeki kusur sayısı" c grafiğini işaret eder. Riskleri hatırlamak için: iyi mal geri dönerse üretici üzülür (α).

## 10. Özet Tablo

| Kavram | Formül / anahtar bilgi |
|---|---|
| Kapasite kullanımı | Gerçek / tasarım kapasitesi |
| Verimlilik (etkinlik) | Gerçek / etkin kapasite |
| Çevrim süresi | Kullanılabilir süre / talep |
| En az istasyon | Σt / C (yukarı yuvarla) |
| Denge etkinliği | Σt / (n × C) |
| Üssel düzeltme | Fₜ₊₁ = Fₜ + α(Aₜ − Fₜ) |
| İzleme sinyali | Kümülatif hata / MAD |
| EOQ | √(2DS/H) |
| ROP | d × L + emniyet stoku |
| Net ihtiyaç | Brüt − eldeki − planlanmış giriş (+ emniyet) |
| p grafiği | p̄ ± 3√(p̄(1 − p̄)/n) |
| c grafiği | c̄ ± 3√c̄ |
| Cp | (ÜSL − ASL)/6σ |

:::akilda Akılda kalsın
- Hacim arttıkça ve ürün standartlaştıkça: atölye → parti → kitle → sürekli üretim.
- EOQ’da sipariş maliyeti = elde tutma maliyeti; talep 4 kat → EOQ 2 kat.
- MRP bağımlı talep ve itme; JIT çekme ve kanban.
- Deming PUKÖ, Juran üçleme, Crosby sıfır hata, Ishikawa balık kılçığı, Taguchi kayıp fonksiyonu.
- α (I. tip) üretici riski, β (II. tip) tüketici riski.
- Kontrol grafiği sürecin sesi, şartname müşterinin sesidir.
:::

**Sınav ipucu:** Formül tablosundaki her satırdan en az bir soru çözülmüş olmalı; işlem sorularında şıklar çoğu zaman yaygın formül hatalarından türetilir.

## 11. Sınava hazırlık: soru tipleri ve stratejiler

- **İşlem soruları:** EOQ, toplam stok maliyeti, ROP, üssel düzeltme, hareketli ortalama, hat dengeleme, kapasite oranları, p/c/x̄ sınırları, Cp. Strateji: formülü yazın, birimleri (gün-yıl) eşitleyin, sonucu sağlama yapın.
- **Kavram tanımı:** üretim türü, yerleşim türü, Delphi, ABC, kanban. Strateji: anahtar kelimeyi (çeşit, hacim, anonim, bağımlı talep) yakalayın.
- **Karşılaştırma:** MRP–JIT, Q–P sistemi, kovalama–düz strateji, x̄–p–c grafikleri. Strateji: iki sütunlu tabloyu zihninizde kurun.
- **Düşünür eşleştirme:** kalite öncüleri, Harris (EOQ), Orlicky (MRP), Ohno ve Shingo (JIT, SMED, poka-yoke), Weber (kuruluş yeri), Goldratt (kısıtlar teorisi). Strateji: her isme tek anahtar kavram atayın.
- **Öncüllü sorular:** EOQ duyarlılığı, TKY ilkeleri, yerleşim özellikleri. Strateji: her öncülü bağımsız değerlendirin; "yalnız kalite bölümü", "itme sistemi JIT" gibi kesin yanlışları önce eleyin.
- **Olumsuz kök ("hangisi değildir/yanlıştır"):** yedi israf, MRP girdileri, yalın araçlar. Strateji: listeyi ezbere bilin; listede olmayan tek öğeyi arayın.

**Sınav ipucu:** Üretim yönetimi sorularında işlem kısa, tuzak uzundur: yuvarlama yönü, emniyet stoku, α ile (1 − α) karışıklığı ve ağırlıklandırma en sık kullanılan çeldiricilerdir.

:::dayanak Kaynak ve dayanak
- ÖSYM KPSS A Grubu İşletme testi kapsamı (üretim yönetimi); osym.gov.tr bu ortamdan erişilemedi, kapsam ve ağırlıklar hazırlık kaynaklarından ikincil olarak doğrulandı (kaynaklar arasında soru dağılımı farklılık gösterir).
- F. W. Harris, "How Many Parts to Make at Once" (1913): ekonomik sipariş miktarı modeli.
- J. Orlicky, Material Requirements Planning (1975); O. Wight: MRP II.
- T. Ohno, Toyota Production System (1978/1988); S. Shingo: SMED ve poka-yoke; J. Womack, D. Jones ve D. Roos, The Machine That Changed the World (1990).
- W. A. Shewhart (kontrol grafikleri, 1931); W. E. Deming, Out of the Crisis (1982); J. M. Juran, Quality Control Handbook; P. B. Crosby, Quality Is Free (1979); A. V. Feigenbaum, Total Quality Control; K. Ishikawa; G. Taguchi; D. A. Garvin (sekiz kalite boyutu).
- Lisans düzeyi üretim/işlemler yönetimi ders kitaplarındaki standart kuram. Sayısal örneklerin tümü özgündür ve betikle doğrulanmıştır.
:::
