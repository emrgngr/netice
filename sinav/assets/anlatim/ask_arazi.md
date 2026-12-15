:::bilgi Bu konuda neler öğreneceksiniz?
- Harita, plan ve kroki kavramları; harita türleri ve harita işaretleri (lejant)
- Ölçek türleri (kesir ve çizik ölçek), büyük–küçük ölçek ayrımı
- Ölçekle uzunluk, gerçek uzaklık, ölçek bulma ve alan hesapları (adım adım)
- İzohipsler, eş yükselti aralığı, yer şekillerinin haritadan okunması ve eğim hesabı
- Coğrafi, manyetik ve grid kuzey; manyetik sapma ve grid-manyetik açısı
- Azimut, geri azimut, derece–milyem dönüşümü ve milyem formülü
- Coğrafi koordinatlar, UTM ve grid koordinatı okuma (4, 6 ve 8 haneli referanslar)
- Pusulasız yön bulma yöntemleri ve arazide mesafe tahmini
:::

## 1. Giriş: Harita Okumak Neden Temel Bir Askerî Beceridir?

Arazide görev yapan her asker; nerede olduğunu, gideceği yerin hangi yönde ve ne kadar uzakta olduğunu, yolda karşılaşacağı yer şekillerini ve engelleri bilmek zorundadır. Uydu konum cihazları bugün yaygın olsa da pil bitebilir, sinyal kesilebilir ya da cihaz arızalanabilir. Bu nedenle **harita, pusula ve arazi okuma becerisi** askerî eğitimin değişmeyen temel unsurlarından biridir.

Bu konu sınavlarda iki biçimde karşınıza çıkar: **Kavram soruları** (izohips nedir, manyetik sapma nedir?) ve **hesaplama soruları** (ölçek, eğim, azimut, milyem). Hesaplama sorularının tamamı birkaç basit formüle dayanır; önemli olan **birim dönüşümlerini** doğru yapmaktır. Bu anlatımda her hesap türünü adım adım çözeceğiz.

## 2. Temel Kavramlar: Harita, Plan, Kroki

- **Harita:** Yeryüzünün tamamının veya bir bölümünün, belirli bir **ölçek** ve **işaretler** kullanılarak düzlem üzerine küçültülmüş çizimidir. Haritalarda yeryüzü kuşbakışı (yukarıdan) gösterilir.
- **Plan:** Şehir, mahalle, bina gibi küçük alanların çok büyük ölçekle ve ayrıntılı olarak çizilmiş hâlidir.
- **Kroki:** **Ölçek kullanılmadan**, göz kararıyla, kabaca çizilen yer çizimidir. Bir yeri hızlıca tarif etmek için kullanılır. Askerî uygulamada mevzi krokisi, keşif krokisi gibi türleri vardır.
- **Topoğrafik harita:** Yer şekillerini (yükselti, eğim, akarsu, yol, yerleşim, bitki örtüsü) ayrıntılı gösteren, büyük ölçekli haritadır. Askerî faaliyetlerde en çok kullanılan harita türüdür. Türkiye'de topoğrafik haritalar Millî Savunma Bakanlığına bağlı **Harita Genel Müdürlüğü** tarafından üretilir.

### Harita işaretleri ve renkler

Haritadaki semboller ve renkler, haritanın kenarındaki **lejant** (işaretler açıklaması) bölümünde açıklanır. Topoğrafik haritalarda yaygın renk kullanımı şöyledir:

| Renk | Gösterdiği unsur |
|---|---|
| Kahverengi | İzohipsler ve yer şekilleri |
| Mavi | Akarsu, göl, deniz, kaynak gibi su unsurları |
| Yeşil | Orman, bahçe gibi bitki örtüsü |
| Siyah | Yerleşim yerleri, binalar, köprüler, yazılar gibi insan yapıları |
| Kırmızı | Bazı haritalarda ana yollar ve önemli yapılar |

Haritanın kenar bilgilerinde ayrıca ölçek, eş yükselti aralığı, kuzey türleri ve sapma diyagramı, paftanın adı ve numarası, komşu paftalar ve basım bilgileri yer alır. Bir haritayı kullanmaya başlamadan önce **kenar bilgilerini okumak** ilk adımdır.

## 3. Ölçek

### Tanım ve ölçek türleri

**Ölçek**, haritadaki uzunluğun gerçek uzunluğa oranıdır. İki biçimde gösterilir:

- **Kesir ölçek:** 1/25.000 veya 1:25.000 biçiminde yazılır. Bu ifade, **haritadaki 1 birimin gerçekte 25.000 birim** olduğunu gösterir. Birim ne olursa olsun oran aynıdır: Haritadaki 1 cm gerçekte 25.000 cm'dir.
- **Çizik (grafik) ölçek:** Harita üzerine çizilmiş, bölümleri gerçek uzunlukları gösteren bir cetveldir. En önemli üstünlüğü, **harita büyütülüp küçültüldüğünde (örneğin fotokopi veya ekran görüntüsünde) çizgiyle birlikte orantılı olarak değiştiği için doğru kalmasıdır.** Kesir ölçek ise harita büyütülüp küçültüldüğünde geçerliliğini yitirir.

### Temel formüller

Ölçek hesaplarının tamamı tek bir ilişkiye dayanır:

**Gerçek uzunluk = Harita uzunluğu × Ölçek paydası**

Buradan iki formül daha türetilir:

- **Harita uzunluğu = Gerçek uzunluk ÷ Ölçek paydası**
- **Ölçek paydası = Gerçek uzunluk ÷ Harita uzunluğu**

Hesaplarda **birimler aynı olmalıdır.** Bunun için şu dönüşümleri bilin:

- 1 m = 100 cm
- 1 km = 1.000 m = 100.000 cm

Pratik bir kısa yol: Ölçek paydasının sonundaki **iki sıfırı atarsanız**, haritadaki 1 cm'nin kaç **metre** olduğunu bulursunuz; **beş sıfırı atarsanız** kaç **kilometre** olduğunu bulursunuz.

| Ölçek | Haritada 1 cm gerçekte |
|---|---|
| 1/10.000 | 100 m |
| 1/25.000 | 250 m |
| 1/50.000 | 500 m |
| 1/100.000 | 1 km |
| 1/200.000 | 2 km |
| 1/1.000.000 | 10 km |

:::ornek Örnek 1 — Gerçek uzunluk (adım adım)
1/25.000 ölçekli bir haritada iki köy arasındaki yol 4 cm olarak ölçülmüştür. Bu yolun gerçek uzunluğu kaç kilometredir?

A) 0,25 km
B) 0,5 km
C) 1 km
D) 2,5 km
E) 10 km
---
1. adım — Formülü yazın: Gerçek uzunluk = Harita uzunluğu × Ölçek paydası.
2. adım — Değerleri yerleştirin: 4 cm × 25.000 = 100.000 cm.
3. adım — Birimi dönüştürün: 100.000 cm = 1.000 m = 1 km.

Kısa yol: 1/25.000'de 1 cm = 250 m olduğundan 4 × 250 m = 1.000 m = 1 km.
A ve B, birim dönüşümünde hata yapanların; D ve E ise çarpma yerine farklı işlem yapanların ulaşacağı sonuçlardır. **Doğru cevap: C.**
:::

:::ornek Örnek 2 — Harita uzunluğu (adım adım)
Gerçekte 8 km olan bir uzaklık, 1/200.000 ölçekli bir haritada kaç cm ile gösterilir?

A) 0,4 cm
B) 2 cm
C) 4 cm
D) 16 cm
E) 40 cm
---
1. adım — Gerçek uzunluğu cm'ye çevirin: 8 km = 8 × 100.000 cm = 800.000 cm.
2. adım — Harita uzunluğu = Gerçek uzunluk ÷ Ölçek paydası = 800.000 ÷ 200.000 = 4 cm.

Kontrol: 1/200.000'de 1 cm = 2 km olduğundan 8 km ÷ 2 km = 4 cm. **Doğru cevap: C.**
:::

:::ornek Örnek 3 — Ölçek bulma (adım adım)
Bir haritada 5 cm olarak ölçülen uzunluk gerçekte 2,5 km'ye karşılık gelmektedir. Haritanın ölçeği nedir?

A) 1/5.000
B) 1/25.000
C) 1/50.000
D) 1/250.000
E) 1/500.000
---
1. adım — Gerçek uzunluğu cm'ye çevirin: 2,5 km = 2,5 × 100.000 = 250.000 cm.
2. adım — Ölçek paydası = Gerçek uzunluk ÷ Harita uzunluğu = 250.000 ÷ 5 = 50.000.
3. adım — Ölçek = 1/50.000.

Yaygın hata: 250.000'i 5'e bölmeyi unutup 1/250.000 (D) yazmak. **Doğru cevap: C.**
:::

### Büyük ölçek – küçük ölçek

Ölçek bir kesirdir; **paydası küçük olan kesir büyüktür.** Bu nedenle 1/10.000, 1/100.000'den **büyük ölçektir.** Büyük ölçekli haritalar:

- **Daha fazla ayrıntı** gösterir,
- Aynı kâğıt boyutunda **daha dar bir alanı** kapsar,
- Haritadaki uzunluklar gerçeğe **daha az küçültülmüş** olarak gösterilir; bozulma (hata payı) azdır.

Küçük ölçekli haritalar ise geniş alanları (ülke, kıta, dünya) az ayrıntıyla gösterir. Ders kitaplarında yaygın bir sınıflandırmaya göre 1/20.000'den büyük ölçekler plan, yaklaşık 1/200.000'e kadar olanlar topoğrafik (büyük ölçekli), 1/200.000 ile 1/500.000 arası orta ölçekli, 1/500.000'den küçükler ise küçük ölçekli haritalardır. Askerî kullanımda en yaygın ölçeklerden biri **1/25.000**'dir.

### Ölçek ve alan ilişkisi

Ölçek bir **uzunluk** oranıdır; alan ise iki uzunluğun çarpımıdır. Bu nedenle ölçek **k kat** büyütülürse haritadaki uzunluklar k kat, **alanlar k² kat** büyür.

:::ornek Örnek 4 — Alan (adım adım)
1/100.000 ölçekli bir haritada 3 cm² ile gösterilen bir alan, 1/50.000 ölçekli bir haritada kaç cm² ile gösterilir?

A) 1,5 cm²
B) 6 cm²
C) 9 cm²
D) 12 cm²
E) 30 cm²
---
1. adım — Ölçeğin kaç kat büyüdüğünü bulun: 100.000 ÷ 50.000 = 2. Yeni ölçek 2 kat büyüktür.
2. adım — Uzunluklar 2 kat büyür, alanlar 2² = 4 kat büyür.
3. adım — Yeni harita alanı = 3 cm² × 4 = 12 cm².

Ek kontrol (gerçek alan üzerinden): 1/100.000'de 1 cm = 1 km, dolayısıyla 1 cm² = 1 km²; 3 cm² = 3 km². 1/50.000'de 1 cm = 0,5 km, dolayısıyla 1 cm² = 0,25 km²; 3 km² ÷ 0,25 km² = 12 cm².
B (6 cm²), alanın karesini almayı unutanların cevabıdır. **Doğru cevap: D.**
:::

:::dikkat Sık yapılan hata: Birim ve kare unutmak
Ölçek sorularındaki hataların neredeyse tamamı iki yerden gelir: **1 km = 100.000 cm** dönüşümünde bir sıfır eksik veya fazla yazmak ve **alan hesabında oranın karesini almayı unutmak.** Alan sorusunda "uzunluk 2 kat → alan 4 kat", "uzunluk 3 kat → alan 9 kat" kuralını mutlaka uygulayın. Ayrıca büyük ölçek = **küçük payda** kuralını tersine çevirmeyin.
:::

## 4. Yükselti ve İzohipsler

### İzohips nedir?

**İzohips** (eş yükselti eğrisi), deniz seviyesinden **aynı yükseklikteki noktaları birleştiren kapalı eğridir.** Bir tepeyi deniz seviyesinden başlayarak belirli aralıklarla yatay düzlemlerle kestiğinizi ve bu kesitlerin çizgilerini yukarıdan baktığınızda haritaya aktardığınızı düşünün; elde ettiğiniz eğriler izohipslerdir.

### İzohipslerin özellikleri

1. Her izohips **kapalı bir eğridir**; harita sınırları içinde kapanmasa bile harita dışında kapanır.
2. İzohipsler **normalde birbirini kesmez.** Yalnızca dik uçurum veya çıkıntılı yamaç gibi istisnai durumlarda üst üste gelebilir.
3. İzohipslerin **sıklaştığı** yerde eğim **fazla**, **seyrekleştiği** yerde eğim **azdır.**
4. Ardışık iki izohips arasındaki yükselti farkına **eş yükselti aralığı** denir; bir haritada bu aralık genellikle sabittir.
5. Deniz kıyısından geçen izohips **0 m** izohipsidir.

### Eş yükselti aralığını bulma

İki bilinen izohips arasında **n tane** izohips daha varsa, aradaki yükselti farkı **n + 1** eşit aralığa bölünür.

:::ornek Örnek 5 — Eş yükselti aralığı (adım adım)
Bir haritada 100 m ve 200 m izohipsleri arasında eşit aralıklı 4 izohips daha bulunmaktadır. Eş yükselti aralığı kaç metredir?

A) 10 m
B) 20 m
C) 25 m
D) 40 m
E) 50 m
---
1. adım — Toplam yükselti farkı: 200 − 100 = 100 m.
2. adım — Aralık sayısı: Arada 4 izohips varsa toplam 4 + 1 = 5 aralık oluşur (100 → a → b → c → d → 200).
3. adım — Eş yükselti aralığı: 100 ÷ 5 = 20 m. Ara izohipsler 120, 140, 160 ve 180 m'dir.

C (25 m), farkı aradaki izohips sayısına (4) bölen adayların düştüğü tuzaktır. **Doğru cevap: B.**
:::

### Yer şekillerinin izohipslerle gösterilmesi

| Yer şekli | İzohips görünümü |
|---|---|
| Tepe | İç içe kapalı eğriler; yükselti **içe doğru artar** |
| Çanak (çukur) | İç içe kapalı eğriler; yükselti **içe doğru azalır** (genellikle içe dönük kısa çizgilerle gösterilir) |
| Vadi | İzohipsler **V** şeklini alır; V'nin sivri ucu **yükseltinin arttığı yöne**, yani akarsuyun kaynağına bakar |
| Sırt | İzohipsler U veya V şeklindedir; uç **alçak yöne** bakar |
| Boyun (geçit) | İki tepe arasındaki alçak kesim; iki kapalı eğri grubunun arasında "eyer" görünümü |
| Dik yamaç / uçurum | İzohipsler çok sık, uçurumda birbirine değecek kadar yakın |
| Plato | Yüksekte, üst kısmı geniş ve düzlük; üst kesimde izohipsler seyrek, kenarlarda sık |

**Vadi ve sırtı ayırt etmenin yolu:** Vadide V'nin ucu **yukarıya** (yüksek izohipse doğru), sırtta ise **aşağıya** (alçak izohipse doğru) bakar. Akarsular her zaman vadi tabanından akar; dolayısıyla akarsuyun akış yönü, V'lerin açık tarafına doğrudur.

### Eğim hesabı

**Eğim**, yükselti farkının yatay uzaklığa oranıdır ve genellikle yüzde olarak ifade edilir:

**Eğim (%) = (Yükselti farkı ÷ Yatay uzaklık) × 100**

Yükselti farkı ve yatay uzaklık **aynı birimde** (genellikle metre) olmalıdır. Yatay uzaklık haritadan ölçek yardımıyla bulunur.

:::ornek Örnek 6 — Eğim (adım adım)
1/25.000 ölçekli bir haritada aralarında 4 cm bulunan A ve B noktalarının yükseltileri sırasıyla 600 m ve 400 m'dir. A ile B arasındaki ortalama eğim yüzde kaçtır?

A) %2
B) %5
C) %10
D) %20
E) %50
---
1. adım — Yatay uzaklığı bulun: 4 cm × 25.000 = 100.000 cm = 1.000 m.
2. adım — Yükselti farkını bulun: 600 − 400 = 200 m.
3. adım — Eğim = (200 ÷ 1.000) × 100 = %20.

B (%5), yatay uzaklığı 4 km sanan adayların; E (%50) ise yükselti farkı yerine A'nın yükseltisini kullanıp hatalı bölen adayların ulaşabileceği bir sonuçtur. **Doğru cevap: D.**
:::

Bir başka basit örnek: Yükseltileri 450 m ve 350 m olan ve aralarında 2 km yatay uzaklık bulunan iki nokta için yükselti farkı 100 m, yatay uzaklık 2.000 m'dir; eğim = 100 ÷ 2.000 × 100 = **%5**'tir.

### Profil ve görüş

Harita üzerinde iki nokta arasındaki yer şeklinin yandan görünüşüne **profil (kesit)** denir. Profil, izohipslerin çizgiyle kesiştiği noktaların yükseltileri bir grafik üzerine aktarılarak çizilir. Profil sayesinde iki nokta arasında bir engel (tepe, sırt) olup olmadığı, yani bir noktadan diğerinin **görülüp görülemeyeceği** belirlenebilir. Dışbükey bir yamaçta tepedeki gözcü, yamacın eteğini göremeyebilir; içbükey yamaçta ise tepeden etek görülür.

## 5. Kuzey Türleri ve Sapma

Haritada ve arazide üç farklı kuzey kavramı kullanılır:

| Kuzey türü | Gösterdiği yön |
|---|---|
| Coğrafi (gerçek) kuzey | Meridyenlerin birleştiği Kuzey Kutbu |
| Manyetik kuzey | Pusula iğnesinin gösterdiği yön (manyetik kutup) |
| Grid (harita) kuzeyi | Haritadaki dikey grid (karelaj) çizgilerinin yönü |

- **Manyetik sapma (deklinasyon):** Coğrafi kuzey ile manyetik kuzey arasındaki açıdır. Manyetik kutup yavaş yavaş yer değiştirdiği için sapma **yıldan yıla değişir**; bu yüzden haritalarda sapma açısının yanında **yıllık değişim miktarı** da verilir.
- **Grid-manyetik (G-M) açısı:** Grid kuzeyi ile manyetik kuzey arasındaki açıdır. Pusulayla ölçülen manyetik azimutu haritaya (grid azimutuna) aktarmak için bu açı kullanılır.
- **Grid yakınsaklığı:** Coğrafi kuzey ile grid kuzeyi arasındaki açıdır.

### Manyetik azimutu grid azimutuna çevirme

Haritanın kenarındaki sapma diyagramı, manyetik kuzeyin grid kuzeyinin **doğusunda** mı **batısında** mı olduğunu gösterir. Çevirme kuralı şöyledir:

- Manyetik kuzey grid kuzeyinin **doğusundaysa**: Grid azimut = Manyetik azimut **+** G-M açısı
- Manyetik kuzey grid kuzeyinin **batısındaysa**: Grid azimut = Manyetik azimut **−** G-M açısı

Ters yönde (haritadan araziye, yani grid azimutundan manyetik azimuta) çevirirken işaretler tersine döner. Bu kuralların ezberlenmesi yerine her soruda **kısa bir şekil çizmek** en güvenli yoldur.

:::ornek Örnek 7 — Azimut dönüşümü (adım adım)
Bir haritanın sapma diyagramında manyetik kuzeyin grid kuzeyinin 4° doğusunda olduğu belirtilmektedir. Bir asker pusulayla bir hedefin manyetik azimutunu 75° olarak ölçmüştür. Bu hedefin grid azimutu kaç derecedir?

A) 71°
B) 75°
C) 79°
D) 255°
E) 259°
---
1. adım — Şekli düşünün: Manyetik kuzey, grid kuzeyinden 4° saat yönünde (doğuda) başlar.
2. adım — Manyetik kuzeyden saat yönünde 75° ölçülen doğrultu, grid kuzeyinden 75° + 4° uzaklıktadır.
3. adım — Grid azimut = 75° + 4° = 79°.

A, işareti ters uygulayanların; D ve E ise geri azimutla karıştıranların cevabıdır. **Doğru cevap: C.**
:::

## 6. Azimut, Geri Azimut ve Milyem

### Azimut

**Azimut**, bir doğrultunun **kuzeyden başlayarak saat yönünde** ölçülen yatay açısıdır ve 0° ile 360° arasında değer alır. Doğu 90°, güney 180°, batı 270°'dir. Hangi kuzeyden ölçüldüğüne göre coğrafi, manyetik veya grid azimutundan söz edilir.

### Geri azimut

Geri azimut, bir doğrultunun **tam tersi** yönüdür; yani gelinen yola geri dönüş yönüdür.

- Azimut **180°'den küçükse** 180° **eklenir.**
- Azimut **180°'den büyükse** 180° **çıkarılır.**

Örnekler: Azimut 70° → geri azimut 70 + 180 = **250°**. Azimut 300° → geri azimut 300 − 180 = **120°**. Azimut tam 180° ise geri azimut 0° (360°) olur.

### Milyem

Askerî uygulamada açılar çoğunlukla **milyem** ile ölçülür. Milyem sisteminde **tam daire 6400 milyemdir.** Buna göre:

| Derece | Milyem |
|---|---|
| 360° | 6400 |
| 180° | 3200 |
| 90° | 1600 |
| 45° | 800 |
| 1° | yaklaşık 17,8 |

Dönüşüm formülleri:

- **Milyem = Derece × 6400 ÷ 360**
- **Derece = Milyem × 360 ÷ 6400**

Geri azimut milyemde 3200 eklenerek veya çıkarılarak bulunur.

### Milyem formülü (bin kuralı)

Milyemin askerî kullanımdaki büyük kolaylığı şudur: **1 milyem, 1.000 metre uzaklıkta yaklaşık 1 metrelik genişliğe karşılık gelir.** Buradan şu formül çıkar:

**Genişlik (m) = Uzaklık (km) × Açı (milyem)**

Bu formül, uzaklığı bilinen bir cismin genişliğini ya da genişliği bilinen bir cismin uzaklığını tahmin etmekte kullanılır.

:::ornek Örnek 8 — Milyem ve geri azimut (adım adım)
a) 135°'lik bir açı kaç milyemdir?
b) Azimutu 300° olan doğrultunun geri azimutu kaç milyemdir?

A) a: 2400 milyem — b: 2133 milyem (yaklaşık)
B) a: 1600 milyem — b: 3200 milyem
C) a: 2400 milyem — b: 5333 milyem (yaklaşık)
D) a: 2700 milyem — b: 2133 milyem (yaklaşık)
E) a: 1350 milyem — b: 1200 milyem
---
a) 1. adım — Formül: Milyem = Derece × 6400 ÷ 360.
2. adım — 135 × 6400 ÷ 360 = 864.000 ÷ 360 = 2400 milyem. (Kısa yol: 135° = 90° + 45° = 1600 + 800 = 2400 milyem.)

b) 1. adım — 300° > 180° olduğundan geri azimut = 300° − 180° = 120°.
2. adım — 120 × 6400 ÷ 360 = 768.000 ÷ 360 ≈ 2133 milyem.

C'deki 5333 milyem, geri azimutu bulmadan 300°'yi doğrudan milyeme çevirenlerin sonucudur. **Doğru cevap: A.**
:::

:::ornek Örnek 9 — Milyem formülü
Bir gözcü, 2 km uzaklıktaki bir köprünün iki ucu arasındaki açıyı dürbünüyle 15 milyem olarak ölçmüştür. Köprünün yaklaşık uzunluğu kaç metredir?

A) 7,5 m
B) 15 m
C) 30 m
D) 150 m
E) 300 m
---
1. adım — Formül: Genişlik (m) = Uzaklık (km) × Açı (milyem).
2. adım — Genişlik = 2 × 15 = 30 m.

E (300 m), uzaklığı km yerine yüz metre cinsinden (2 km = 20 yüz metre) yerleştiren adayların hatasıdır: 20 × 15 = 300. A (7,5 m) açıyı uzaklıkla çarpmak yerine uzaklığa bölmenin (15 ÷ 2), B (15 m) uzaklığı hiç hesaba katmamanın, D (150 m) ise açıyı uzaklık yerine 10 ile çarpmanın (15 × 10) sonucudur; bu üç değerin birim hatasıyla ilgisi yoktur. **Doğru cevap: C.**
:::

## 7. Koordinat Sistemleri

### Coğrafi koordinatlar

Coğrafi koordinat sistemi **enlem** ve **boylamdan** oluşur. Enlem Ekvator'un kuzeyinde veya güneyinde 0°–90°; boylam başlangıç meridyeninin doğusunda veya batısında 0°–180° arasında değer alır. Türkiye yaklaşık **36°–42° kuzey enlemleri** ile **26°–45° doğu boylamları** arasında yer alır.

### UTM ve askerî grid sistemi

**UTM (Evrensel Transvers Merkator)** sisteminde dünya, her biri **6° genişliğinde 60 dilime** ayrılır. Her dilim kendi içinde düzlem bir koordinat sistemine dönüştürülür ve koordinatlar **metre** cinsinden ifade edilir. Askerî grid referans sistemi bu esasa dayanır. Topoğrafik haritaların üzerindeki kareler (grid çizgileri), genellikle 1 km aralıklıdır.

### Grid koordinatı okuma

Grid koordinatı okunurken temel kural: **Önce sağa (doğu), sonra yukarı (kuzey).** Askerî eğitimde bu kural "önce koridordan gir, sonra merdivenden çık" benzetmesiyle de öğretilir.

| Hane sayısı | Hassasiyet |
|---|---|
| 4 haneli | 1 km (nokta bir kare içinde) |
| 6 haneli | 100 m |
| 8 haneli | 10 m |
| 10 haneli | 1 m |

Hane sayısı her zaman **çifttir**; ilk yarısı doğu (sağa), ikinci yarısı kuzey (yukarı) değeridir.

:::ornek Örnek 10 — Grid koordinatı (adım adım)
Bir nokta, sol kenarındaki düşey grid çizgisi "37", alt kenarındaki yatay grid çizgisi "48" olan 1 km'lik bir karenin içindedir. Nokta, karenin sol kenarından sağa doğru karenin 6/10'u kadar, alt kenarından yukarı doğru 3/10'u kadar uzaklıktadır. Noktanın 6 haneli grid koordinatı hangisidir?

A) 483 376
B) 376 483
C) 373 486
D) 3748
E) 4837
---
1. adım — Önce sağa: Düşey çizgi 37, karenin 6/10'u kadar sağda → doğu değeri **376**.
2. adım — Sonra yukarı: Yatay çizgi 48, karenin 3/10'u kadar yukarıda → kuzey değeri **483**.
3. adım — Birleştirin: **376483**. 6 haneli olduğu için hassasiyet 100 m'dir.

A, sırayı tersine çevirenlerin; C, ondalık değerleri karıştıranların cevabıdır. D seçeneği (3748) yalnızca karenin 4 haneli referansıdır ve 1 km hassasiyet verir; soru 6 haneli koordinat istemektedir. **Doğru cevap: B.**
:::

## 8. Pusulasız Yön Bulma ve Arazide Mesafe

### Güneş'ten yararlanma

- **Kuzey Yarım Küre**'de (Türkiye dâhil) öğle vakti Güneş **güney** yönündedir; bu nedenle cisimlerin gölgesi **kuzeyi** gösterir.
- **Gölge çubuğu yöntemi:** Düz bir zemine dikilen çubuğun gölge ucu işaretlenir; 15–20 dakika sonra yeni gölge ucu işaretlenir. İlk işaret **batıyı**, ikinci işaret **doğuyu** gösterir; bu iki noktayı birleştiren çizgi yaklaşık doğu–batı doğrultusudur.
- **Saat yöntemi:** Analog saatin **akrebi Güneş'e** çevrilir; akrep ile saatteki **12** rakamı arasındaki açının ortası (açıortay) **güneyi** gösterir. Resmî saat Güneş saatinden ileri ise (yaz saati gibi) 12 yerine **1** rakamı esas alınır; Türkiye 2016'dan beri tüm yıl ileri saat uyguladığından bu düzeltme önem taşır.

### Yıldızlardan yararlanma

**Kutup Yıldızı**, Kuzey Yarım Küre'de neredeyse tam kuzeyde görünür. Kutup Yıldızı'nı bulmak için **Büyük Ayı** takımyıldızından yararlanılır: Kepçenin ucundaki iki yıldızı birleştiren doğru, kepçe ağzı yönünde yaklaşık beş katı kadar uzatıldığında Kutup Yıldızı'na ulaşılır.

### Pusula kullanımında dikkat

Pusula, Dünya'nın manyetik alanına göre çalıştığı için **metal eşyalardan, araçlardan, silahlardan ve elektrik hatlarından uzak** tutulmalıdır. Aksi hâlde iğne saparak yanlış yön gösterir. Ölçüm, pusula yatay tutularak yapılmalıdır.

:::dikkat Sık yapılan hata: Güvenilmez "doğal işaretler"
Ağaç gövdelerindeki yosunun kuzeyi gösterdiği, karınca yuvalarının belirli bir yöne açıldığı gibi işaretler yerel koşullara (gölge, nem, rüzgâr) çok bağlıdır ve **tek başına güvenilir değildir.** Sınavda "en güvenilir pusulasız yöntem" sorulduğunda **Kutup Yıldızı** (gece) ve **Güneş/gölge** yöntemleri (gündüz) öne çıkar. Ayrıca saat yönteminde açıortayın **güneyi** (kuzeyi değil) gösterdiğini unutmayın.
:::

### Arazide mesafe tahmini

- **Adım sayma:** Kişi önceden **100 metrede kaç adım attığını** ölçer. Arazide attığı adımları sayarak yürüdüğü mesafeyi hesaplar. Eğimli, engebeli, çamurlu arazide ve yük taşırken adım boyu kısalır; bu düzeltme hesaba katılmalıdır.
- **Göz tahmini:** Bilinen bir uzunluğu (ör. 100 m'lik bir saha) temel alarak uzaklığı kestirme yöntemidir. Parlak ışıkta, düz ve açık arazide ya da su üzerinde cisimler olduğundan **yakın**, sisli havada ve loş ışıkta olduğundan **uzak** görünür.

:::ornek Örnek 11 — Adım sayma (adım adım)
100 metrede 125 adım attığı bilinen bir asker, düz arazide 500 adım yürümüştür. Yaklaşık kaç metre ilerlemiştir?

A) 250 m
B) 400 m
C) 500 m
D) 625 m
E) 800 m
---
1. adım — 500 adımda kaç tane "125 adım" vardır? 500 ÷ 125 = 4.
2. adım — Her 125 adım 100 m olduğundan 4 × 100 m = 400 m.

Alternatif yol: Bir adım = 100 ÷ 125 = 0,8 m; 500 × 0,8 = 400 m. D (625 m), oranı ters kuranların cevabıdır. **Doğru cevap: B.**
:::

## 9. Özet Tablo: Formüller ve Kurallar

| Konu | Formül / kural |
|---|---|
| Gerçek uzunluk | Harita uzunluğu × ölçek paydası |
| Harita uzunluğu | Gerçek uzunluk ÷ ölçek paydası |
| Ölçek paydası | Gerçek uzunluk ÷ harita uzunluğu |
| Birimler | 1 km = 1.000 m = 100.000 cm |
| Alan | Ölçek k kat büyürse alan k² kat büyür |
| Büyük ölçek | Paydası küçük; ayrıntı fazla, alan dar |
| Eş yükselti aralığı | Fark ÷ (aradaki eğri sayısı + 1) |
| Eğim | (Yükselti farkı ÷ yatay uzaklık) × 100 |
| İzohips sıklığı | Sık = dik; seyrek = az eğimli |
| Vadi / sırt | Vadide V ucu yukarı (kaynağa); sırtta aşağı |
| Geri azimut | <180° ise +180°; >180° ise −180° |
| Milyem | 360° = 6400 milyem; 90° = 1600 milyem |
| Milyem formülü | Genişlik (m) = Uzaklık (km) × milyem |
| Manyetik → grid | Sapma doğuda ise ekle, batıda ise çıkar |
| Grid okuma | Önce sağa, sonra yukarı; 4 hane 1 km, 6 hane 100 m, 8 hane 10 m |
| UTM | 6°'lik 60 dilim |
| Yön | Öğle gölgesi kuzey; saat yönteminde açıortay güney; Kutup Yıldızı kuzey |

:::akilda Akılda kalsın
- **"İki sıfır at, metre bul; beş sıfır at, kilometre bul."** 1/50.000 → 1 cm = 500 m = 0,5 km.
- **"Küçük payda, büyük ölçek, bol ayrıntı."**
- **"Vadide V yukarı bakar"**: Akarsu V'nin açık tarafına doğru akar.
- **"Sağa git, yukarı çık"**: Grid koordinatı okuma sırası.
- **"Bin metrede bir milyem bir metre."**
- **"Altmış dilim, altı derece"**: UTM.
:::

## 10. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Ölçek hesapları:** Gerçek uzunluk, harita uzunluğu, ölçek bulma, alan. Her soruda önce birimleri eşitleyin, sonra formülü uygulayın.
2. **Ölçek karşılaştırma:** "Hangisi en büyük ölçektir / en fazla ayrıntıyı gösterir?" Paydası en küçük olanı seçin.
3. **İzohips yorumlama:** Eğim, vadi–sırt ayrımı, tepe–çanak, eş yükselti aralığı. Şekilli sorularda önce yükseltinin hangi yöne arttığını belirleyin.
4. **Eğim hesabı:** Yatay uzaklığı ölçekle bulun, yükselti farkını hesaplayın, yüzdeye çevirin.
5. **Kuzey ve azimut soruları:** Kuzey türleri, sapma, geri azimut, milyem dönüşümü.
6. **Koordinat soruları:** UTM dilim sayısı, grid okuma sırası, hane–hassasiyet ilişkisi.
7. **Pusulasız yön bulma:** Gölge, saat, Kutup Yıldızı, Büyük Ayı.

### Stratejiler

- Hesap sorularında seçeneklere bakmadan önce **kendi sonucunuzu bulun.** Çeldiriciler genellikle tipik hatalarla (bir sıfır eksik, kare alınmamış, işaret ters) elde edilen sayılardır.
- Sonucunuzu **mantık kontrolünden** geçirin: 1/25.000'lik bir haritada 4 cm, 1 km civarında bir uzaklıktır; 10 km çıkıyorsa bir hata vardır. Yürüyüşle aşılabilecek bir yamaçta %200 eğim çıkıyorsa yeniden hesaplayın.
- Kuzey ve azimut sorularında **kâğıda küçük bir yön şeması** çizin; ezber kurallardan daha güvenilirdir.
- Uygulama yapın: Bir topoğrafik harita örneği üzerinde iki nokta arasındaki uzaklığı ölçün, eğimi hesaplayın, grid koordinatını okuyun. Bu konu en iyi el alışkanlığıyla öğrenilir.

:::dayanak Kaynak ve dayanak
Bu anlatım; MEB Ortaöğretim Coğrafya dersi öğretim programının harita bilgisi kazanımları, Harita Genel Müdürlüğünün kamuya açık topoğrafik harita bilgileri ve genel kabul görmüş harita ve arazi bilgisi esasları (ölçek, izohips, UTM, azimut, milyem) çerçevesinde özgün olarak hazırlanmıştır. Manyetik sapma değeri yere ve zamana göre değiştiğinden uygulamada her zaman kullanılan haritanın kenar bilgilerindeki güncel değer esas alınmalıdır. Harita renk ve işaretleri harita serisine göre küçük farklılıklar gösterebilir.
:::
