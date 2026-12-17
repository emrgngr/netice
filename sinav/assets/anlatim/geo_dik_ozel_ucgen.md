:::bilgi Bu konuda neler öğreneceksiniz?
- Dik üçgenin öğeleri: dik kenarlar, hipotenüs, dar açılar
- Pisagor bağıntısı, karşıtı ve üçgenin dar, dik ya da geniş açılı olduğuna karar verme
- Sınavda en çok kullanılan Pisagor üçlüleri ve katları
- Öklit bağıntıları: yükseklik bağıntısı, dik kenar bağıntıları, alan bağıntısı ve 1/h² = 1/b² + 1/c²
- Hipotenüse ait kenarortay ve dik üçgenin çevrel çemberi
- Özel üçgenler: 30°-60°-90°, 45°-45°-90°, 15°-75°-90° ve 30°-30°-120°
- İkizkenar ve eşkenar üçgenin uzunluk ve alan özellikleri
- Dikme indirerek özel üçgen oluşturma ve koordinat düzleminde Pisagor kullanımı
:::

Dik üçgen, geometrinin anahtar aracıdır. TYT'de açı-üçgen soruları her yıl geometri testinin en ağır bölümünü oluşturur ve bu soruların büyük kısmında, görünür ya da gizli biçimde, bir dik üçgen vardır. Dörtgen, çember, analitik geometri ve katı cisim sorularında da uzunluk hesabının son adımı neredeyse her zaman Pisagor ya da bir özel üçgendir. KPSS, ALES ve DGS'nin sayısal bölümlerinde de geometri bu temel düzeyde sorulur. Bu anlatımda her kuralı "sınavda nasıl karşıma çıkar?" sorusuyla birlikte ele alacağız. Şekil çizemediğimiz için örnekleri köşe adları ve uzunluklarla tarif ediyoruz; okurken kâğıda kendiniz çizmeniz, konunun en iyi çalışma yöntemidir.

## 1. Dik Üçgen ve Pisagor Bağıntısı

### Temel kavramlar

Bir iç açısı 90° olan üçgene **dik üçgen** denir. Dik açıyı oluşturan iki kenara **dik kenar**, dik açının karşısındaki kenara **hipotenüs** denir. Bir üçgende büyük açının karşısında büyük kenar bulunduğundan ve 90° üçgenin en büyük açısı olduğundan, **hipotenüs her zaman en uzun kenardır**. Diğer iki açının toplamı 90°'dir; bu açılar birbirini tümler ve ikisi de dar açıdır.

Gösterim olarak çoğunlukla A açısı dik alınır: hipotenüs a = |BC|, dik kenarlar b = |AC| ve c = |AB|. Sınavda dik açı başka köşede de olabilir; her zaman önce "dik açı hangi köşede, hipotenüs hangi kenar?" sorusunu yanıtlayın.

### Pisagor bağıntısı

Dik üçgende hipotenüsün karesi, dik kenarların kareleri toplamına eşittir:

a² = b² + c²

Bu bağıntıdan bir kenar bilinmiyorsa diğer ikisi yardımıyla bulunur:

- Hipotenüs isteniyorsa kareler **toplanır**: a = √(b² + c²).
- Dik kenar isteniyorsa kareler **çıkarılır**: b = √(a² − c²).

:::ornek Örnek 1 — Dik kenar ve alan
ABC üçgeninde A açısı diktir. |AB| = 7 cm ve |BC| = 25 cm olduğuna göre ABC üçgeninin alanı kaç cm²'dir?

A) 84
B) 96
C) 168
D) 175
E) 72
---
Hipotenüs [BC]'dir. |AC|² = 25² − 7² = 625 − 49 = 576, |AC| = 24 cm. Dik üçgenin alanı dik kenarların çarpımının yarısıdır: 7·24/2 = **84** cm², yanıt **A**.

168 seçeneği ikiye bölmeyi unutan öğrenciyi yakalar. 175 ise hipotenüsü dik kenar gibi kullanıp 7·25 hesaplamaktan doğar; hipotenüs alan formülünde ancak hipotenüse ait yükseklikle birlikte kullanılabilir.
:::

### Koordinat düzleminde Pisagor

İki nokta arasındaki uzaklık formülü aslında bir Pisagor uygulamasıdır. A(x₁, y₁) ve B(x₂, y₂) noktaları arasında yatay fark Δx, düşey fark Δy ise |AB| = √(Δx² + Δy²) olur; çünkü yatay ve düşey farklar bir dik üçgenin dik kenarlarıdır.

:::ornek Örnek 2 — Yön problemi
Bir tekne limandan çıkıp önce 5 km kuzeye, sonra 8 km doğuya, en son 1 km daha kuzeye gidiyor. Tekne durduğu noktada limana kuş uçuşu kaç km uzaklıktadır?

A) 14
B) √89
C) 10
D) 9
E) 12
---
Kuzey yöndeki hareketler toplanır: 5 + 1 = 6 km. Doğu yönündeki hareket 8 km'dir. Kuzey ve doğu birbirine dik olduğundan uzaklık √(6² + 8²) = √100 = **10** km, yanıt **C**.

14 seçeneği yolların toplamıdır (alınan yol, yer değiştirme değil). √89 ise yalnız ilk iki hareketi hesaba katmaktır: √(25 + 64).
:::

:::dikkat Sık yapılan hata: kenarları toplamak
Pisagor bağıntısında kenarlar değil, **kenarların kareleri** toplanır ya da çıkarılır. "9 ve 12 dik kenarsa hipotenüs 21" ya da "hipotenüs 26, dik kenar 10 ise diğer kenar 16" gibi sonuçlar en yaygın hatadır. Bulduğunuz hipotenüs, dik kenarların toplamından her zaman küçük, büyük dik kenardan her zaman büyük olmalıdır. Bu iki denetim, yanlış işlemi saniyeler içinde yakalar.
:::

**Sınav ipucu:** Soruda dik açı işareti göremeseniz de "yükseklik", "dikme", "kuzey–doğu", "duvar–zemin" gibi sözcükler dik üçgen var demektir. İlk iş olarak hipotenüsü belirleyin ve onu en uzun kenar olarak işaretleyin.

## 2. Pisagor Üçlüleri ve Üçgenin Türü

### Sınavın sevdiği üçlüler

Kenarları tam sayı olan dik üçgenlerin kenar üçlülerine **Pisagor üçlüsü** denir. Bir üçlünün tüm katları da Pisagor üçlüsüdür. Sınavda sayılar çoğu zaman bu üçlülerden ya da katlarından seçilir; üçlüyü tanımak kare alma ve kök bulma süresini sıfıra indirir.

| Temel üçlü | Sık görülen katları |
|---|---|
| 3 - 4 - 5 | 6-8-10, 9-12-15, 12-16-20, 15-20-25 |
| 5 - 12 - 13 | 10-24-26, 15-36-39 |
| 8 - 15 - 17 | 16-30-34 |
| 7 - 24 - 25 | 14-48-50 |
| 20 - 21 - 29 | — |
| 9 - 40 - 41 | — |

Bir üçlüde ortak çarpan varsa önce sadeleştirin: 15-20-25 üçgenini 5'e bölünce 3-4-5 kalır; hesap küçük sayılarla yapılır, sonra yeniden 5 ile çarpılır.

### Pisagor bağıntısının karşıtı

Pisagor bağıntısının karşıtı da doğrudur ve üçgenin açı türünü belirlemeye yarar. a en uzun kenar olmak üzere:

- a² = b² + c² ise a'nın karşısındaki açı **diktir**.
- a² < b² + c² ise bu açı **dar**dır; en büyük açı dar olduğundan üçgen **dar açılı** üçgendir.
- a² > b² + c² ise bu açı **geniş**tir; üçgen **geniş açılı** üçgendir.

Karşılaştırma mutlaka **en uzun kenar** üzerinden yapılır; kısa bir kenarın karesi diğer ikisinin toplamından her zaman küçüktür ve bize bilgi vermez. Bu bilgi üçgen eşitsizliğiyle (|b − c| < a < b + c) birlikte kullanıldığında kenar aralığı sorularını çözer.

:::ornek Örnek 3 — Dar açılı üçgende kenar aralığı
x > 10 olmak üzere kenar uzunlukları 8 cm, 10 cm ve x cm olan bir üçgen dar açılıdır. x bir tam sayı olduğuna göre kaç farklı değer alabilir?

A) 1
B) 2
C) 3
D) 4
E) 5
---
x > 10 olduğundan en uzun kenar x'tir. Üçgenin dar açılı olması için en büyük açı dar olmalıdır: x² < 8² + 10² = 164. 12² = 144 < 164, 13² = 169 > 164 olduğundan x ≤ 12. x > 10 koşuluyla x ∈ {11, 12}, yani **2** değer, yanıt **B**.

Üçgen eşitsizliğinin verdiği üst sınır (x < 18) burada belirleyici değildir; dar açı koşulu daha sıkıdır. Yalnız üçgen eşitsizliğine bakan öğrenci 11'den 17'ye kadar 7 değer sayar.
:::

**Sınav ipucu:** Seçeneklerde "dar / dik / geniş açılı" ifadeleri varsa en uzun kenarın karesini diğer ikisinin kareleri toplamıyla karşılaştırın; açıyı hesaplamaya çalışmayın. Kenar sayıları büyükse önce ortak çarpanı atın.

## 3. Öklit Bağıntıları

### Hipotenüse ait yükseklik

A açısı dik olan ABC üçgeninde A köşesinden hipotenüse [AH] dikmesi indirilsin. Bu dikme büyük üçgeni iki küçük dik üçgene (ABH ve AHC) ayırır ve **üç üçgen birbirine benzer** olur. Benzerlikten şu bağıntılar çıkar (|BH| = p, |HC| = k, |AH| = h, |BC| = a = p + k):

| Bağıntı | Okunuşu |
|---|---|
| h² = p·k | Yükseklik, hipotenüs parçalarının geometrik ortalamasıdır |
| c² = p·a | AB kenarının karesi = kendi izdüşümü BH × hipotenüs |
| b² = k·a | AC kenarının karesi = kendi izdüşümü HC × hipotenüs |
| a·h = b·c | Alanın iki yoldan yazılması |
| 1/h² = 1/b² + 1/c² | Yükseklik ile dik kenarlar arasındaki bağıntı |

Dik kenar bağıntılarını ezberlemenin en güvenli yolu "**her dik kenar kendi izdüşümüyle eşleşir**" cümlesidir: [AB] kenarı B köşesine bağlıdır, izdüşümü de B'ye bitişik [BH] parçasıdır.

:::ornek Örnek 4 — Yükseklik bağıntısı ile dik kenarlar
ABC üçgeninde A açısı diktir ve [AH], [BC]'ye ait yüksekliktir. |BH| = 9 cm ve |HC| = 16 cm olduğuna göre |AB| + |AC| toplamı kaç cm'dir?

A) 25
B) 32
C) 35
D) 37
E) 40
---
Hipotenüs |BC| = 25 cm'dir.

- |AB|² = |BH|·|BC| = 9·25 = 225, |AB| = 15
- |AC|² = |HC|·|BC| = 16·25 = 400, |AC| = 20

Toplam 15 + 20 = **35** cm, yanıt **C**. Denetim: 15-20-25, 3-4-5 üçlüsünün 5 katıdır; ayrıca yükseklik √(9·16) = 12 ve 15·20 = 25·12 = 300 eşitliği alan bağıntısını doğrular.
:::

:::ornek Örnek 5 — İzdüşümden kenar bulma
ABC üçgeninde A açısı diktir ve [AH] hipotenüse ait yüksekliktir. |AB| = 2√5 cm ve |BH| = 2 cm olduğuna göre |AC| kaç cm'dir?

A) 4
B) 2√10
C) 6
D) 4√5
E) 8
---
|AB|² = |BH|·|BC| → 20 = 2·|BC| → |BC| = 10. Buradan |HC| = 10 − 2 = 8.

|AC|² = |HC|·|BC| = 8·10 = 80, |AC| = √80 = **4√5** cm, yanıt **D**.

Alternatif yol: ABH üçgeninde |AH|² = 20 − 4 = 16, |AH| = 4; AHC üçgeninde |AC|² = 16 + 64 = 80. İki yol aynı sonucu verir. 8 seçeneği |HC| parçasını dik kenar sanmaktan doğar.
:::

:::ornek Örnek 6 — 1/h² bağıntısı
Bir dik üçgende hipotenüse ait yükseklik 24/5 cm ve dik kenarlardan biri 6 cm'dir. Bu üçgenin hipotenüsü kaç cm'dir?

A) 8
B) 9
C) 10
D) 12
E) 48/5
---
1/h² = 1/b² + 1/c² → 25/576 = 1/36 + 1/c². 1/36 = 16/576 olduğundan 1/c² = 9/576 ve c = 8 cm. Hipotenüs √(36 + 64) = **10** cm, yanıt **C**.

8 diğer dik kenardır, istenen değildir. Kısa yol: 6 ve 24/5 sayıları 3-4-5 ailesini çağrıştırır; 6-8-10 üçgeninde hipotenüse ait yükseklik 6·8/10 = 24/5'tir.
:::

:::dikkat Sık yapılan hata: izdüşümü yanlış eşleştirmek
|AC|² = |BH|·|BC| yazmak en sık Öklit hatasıdır. Bir dik kenarın izdüşümü, o kenarın hipotenüs üzerindeki "gölgesi"dir ve dik kenarla **aynı köşeyi** paylaşır: [AC] ile [HC] C köşesinde buluşur. Bir başka yaygın hata, yüksekliği hipotenüs parçalarının aritmetik ortalaması sanmaktır: parçalar 2 ve 8 ise yükseklik 5 değil, √16 = 4'tür.
:::

**Sınav ipucu:** Öklit sorularında üç küçük uzunluktan (p, k, h) herhangi ikisi verildiyse üçüncüsü ve tüm kenarlar bulunur. Bilinmeyen parçayı x ile yazıp tek bir bağıntıdan ikinci dereceden denklem kurmak çoğu zaman en kısa yoldur; negatif kökü atmayı unutmayın.

## 4. Hipotenüse Ait Kenarortay ve Çevrel Çember

Dik üçgende hipotenüsün orta noktası D ise |AD| = |BD| = |CD| = a/2'dir. Yani **hipotenüse ait kenarortay hipotenüsün yarısına eşittir**. Bunun iki önemli sonucu vardır:

1. Hipotenüsün orta noktası üç köşeye eşit uzaklıktadır; dolayısıyla dik üçgenin **çevrel çemberinin merkezi** hipotenüsün orta noktası, **yarıçapı** hipotenüsün yarısıdır.
2. Kenarortay, üçgeni iki **ikizkenar üçgene** ayırır: ABD üçgeninde |DA| = |DB|, ADC üçgeninde |DA| = |DC|. Bu nedenle açı soruları da sorulabilir.

Karşıtı da doğrudur: Bir üçgende bir kenara ait kenarortay o kenarın yarısına eşitse, o kenarın karşısındaki açı diktir.

:::ornek Örnek 7 — Kenarortay ile açı
ABC üçgeninde A açısı diktir ve D noktası [BC]'nin orta noktasıdır. m(ABC) = 25° olduğuna göre m(ADC) kaç derecedir?

A) 25
B) 40
C) 50
D) 65
E) 130
---
Hipotenüse ait kenarortay hipotenüsün yarısı olduğundan |DA| = |DB|; ABD ikizkenar üçgeninde m(DAB) = m(DBA) = 25°. ADC açısı, ABD üçgeninin D köşesindeki dış açıdır ve iç açıların toplamına eşittir: 25° + 25° = **50°**, yanıt **C**.

130° seçeneği ADB açısıdır (180° − 50°), sorulan açının bütünleridir. 65° ise ADC üçgenindeki taban açılarından biridir.
:::

**Sınav ipucu:** "Dik üçgen" ile "orta nokta" sözcükleri aynı soruda geçiyorsa hemen hipotenüsün yarısını üç köşeye birden çizin. Çember sorularında çapı gören çevre açının 90° olması da aynı bilginin başka bir yüzüdür.

## 5. 30°-60°-90° Üçgeni

Açıları 30°, 60° ve 90° olan dik üçgen, bir eşkenar üçgenin yüksekliğiyle ikiye bölünmesinden oluşur. Eşkenar üçgenin kenarı 2k ise yarım kenar k, yükseklik k√3 olur. Bu yüzden:

| Açı | Karşısındaki kenar |
|---|---|
| 30° | k |
| 60° | k√3 |
| 90° | 2k |

En çok kullanılan iki cümle şudur: "**30°'nin karşısındaki kenar hipotenüsün yarısıdır**" ve "**60°'nin karşısındaki kenar, 30°'nin karşısındakinin √3 katıdır**." Bu kuralın karşıtı da geçerlidir: Bir dik üçgende bir dik kenar hipotenüsün yarısıysa karşısındaki açı 30°'dir.

:::ornek Örnek 8 — 30°-60°-90° ile alan
ABC üçgeninde m(A) = 90°, m(C) = 30° ve |AB| = 5 cm'dir. ABC üçgeninin alanı kaç cm²'dir?

A) 25
B) 25√3
C) 25√3/2
D) 50√3
E) 25/2
---
[AB], C'deki 30°'nin karşısındadır: k = 5. [AC], 60°'nin karşısındadır: 5√3. Hipotenüs |BC| = 10. Alan dik kenarların çarpımının yarısıdır: 5·5√3/2 = **25√3/2** cm², yanıt **C**.

25√3 seçeneği ikiye bölmeyi unutmaktır; 25 ise kenarları 5 ve 10 alıp hipotenüsü dik kenar gibi kullanmaktan doğar.
:::

### Dikme indirerek özel üçgen oluşturma

Açıları 30°, 45°, 60°, 120°, 135°, 150° olan üçgenlerde uygun köşeden dikme indirilerek özel üçgenler elde edilir. Bu, TYT'de en çok kullanılan stratejidir. Dikme, bilinen bir açının karşısında kalacak biçimde seçilir. Geniş açılı (120°, 135°, 150°) durumlarda dikme üçgenin **dışına** düşer; bu durumda bir kenar uzatılır ve bütünler açı kullanılır (120° için 60°, 135° için 45°, 150° için 30°).

:::ornek Örnek 9 — İki özel üçgenin birleşimi
ABC üçgeninde m(B) = 45°, m(C) = 30° ve A köşesinden [BC]'ye inen yüksekliğin uzunluğu 4 cm'dir. |BC| kaç cm'dir?

A) 8
B) 4 + 4√3
C) 4√3
D) 4 + 4√2
E) 8 + 4√3
---
Yükseklik [AH] olsun. ABH üçgeni 45°-45°-90° olduğundan |BH| = |AH| = 4. AHC üçgeni 30°-60°-90°'dir; C'deki 30°'nin karşısında |AH| = 4 vardır, bu k'dir. 60°'nin karşısındaki |HC| = 4√3 olur. |BC| = 4 + 4√3 cm, yanıt **B**.

Ayrıca |AB| = 4√2 ve |AC| = 8 bulunur. 8 seçeneği |AC|'yi |BC| sanmaktır; 8 + 4√3 ise |HC| yerine |AC|'yi toplamaktır.
:::

:::dikkat Sık yapılan hata: k√3 ile k√2'yi karıştırmak
30°-60°-90° üçgeninde √3, 45°-45°-90° üçgeninde √2 çarpanı kullanılır. Açılar karışık verildiğinde (bir köşede 30°, diğerinde 45°) her küçük üçgeni ayrı ayrı adlandırın ve hangi oranın hangi üçgende geçerli olduğunu yazın. Bir başka hata, 30°'nin karşısındaki kenarı 60°'nin karşısına koymaktır; "küçük açının karşısında küçük kenar" kuralı bu hatayı engeller: k < k√3 < 2k.
:::

**Sınav ipucu:** Soruda 30°, 60° ya da 120° görüyorsanız "hangi kenarın karşısında 30° kalacak biçimde dikme indirebilirim?" diye sorun. Dikmeyi bilinen bir uzunluğa bağlayın; bir kenar bilinmeden oran kurmak işe yaramaz.

## 6. 45°-45°-90° ve 15°-75°-90° Üçgenleri

### İkizkenar dik üçgen

Dar açıları 45° olan dik üçgende dik kenarlar eşittir. Dik kenar k ise hipotenüs k√2'dir. Bu üçgen, karenin köşegeniyle ikiye bölünmesinden oluşur: karenin kenarı k ise köşegeni k√2'dir.

- Hipotenüs verilip dik kenar istenirse hipotenüs √2'ye bölünür: hipotenüs 10 ise dik kenar 10/√2 = 5√2.
- Alan k²/2'dir; hipotenüs cinsinden **alan = hipotenüs²/4**.
- Hipotenüse ait yükseklik hipotenüsün yarısıdır (aynı zamanda kenarortaydır).

:::ornek Örnek 10 — Hipotenüsten alan
ABC üçgeninde B açısı dik ve |AB| = |BC|'dir. |AC| = 12 cm olduğuna göre ABC üçgeninin alanı kaç cm²'dir?

A) 24
B) 36
C) 36√2
D) 72
E) 144
---
Üçgen ikizkenar diktir; hipotenüs [AC]'dir. Alan = hipotenüs²/4 = 144/4 = **36** cm², yanıt **B**.

Diğer yol: dik kenar 12/√2 = 6√2, alan (6√2)²/2 = 72/2 = 36. 72 seçeneği dik kenarın karesini ikiye bölmeyi unutmaktır; 144 ise hipotenüsün karesidir.
:::

### 15°-75°-90° üçgeni

Dar açıları 15° ve 75° olan dik üçgende hipotenüse ait kenarortay çizilirse (uzunluğu a/2), bu kenarortay hipotenüsle 30°'lik açı yapar. Hipotenüse ait yükseklik bu 30°'nin karşısında kaldığından kenarortayın yarısıdır: **h = a/4**. Alan da a·h/2 = a²/8 olur.

:::ornek Örnek 11 — 15°-75° üçgeninde alan
Dar açılarından biri 15° olan bir dik üçgenin hipotenüsü 16 cm'dir. Bu üçgenin alanı kaç cm²'dir?

A) 16
B) 32
C) 64
D) 32√3
E) 48
---
Hipotenüse ait yükseklik h = 16/4 = 4 cm'dir. Alan = hipotenüs·h/2 = 16·4/2 = **32** cm², yanıt **B**. Formülle denetim: a²/8 = 256/8 = 32.

64 seçeneği ikiye bölmeyi unutmaktan, 32√3 ise üçgeni 30°-60°-90° sanmaktan doğar. 15° ve 75° değerleri trigonometri bilmeden bu kuralla çözülür.
:::

**Sınav ipucu:** Bir karenin köşegeni, ikizkenar dik üçgenin hipotenüsü ve 45°'lik açılı her dikme aynı oranı kullanır. "Hipotenüs² / 4" kısa yolu, ikizkenar dik üçgende alan sorularını tek işleme indirir.

## 7. İkizkenar Üçgen

### Temel özellikler

İki kenarı eşit olan üçgene **ikizkenar üçgen** denir. Eşit kenarlar yan kenar, üçüncü kenar taban, eşit kenarların arasındaki açı tepe açısıdır.

- Eşit kenarların karşısındaki açılar (taban açıları) eşittir; karşıtı da doğrudur.
- Tepe köşesinden tabana inen **yükseklik, kenarortay ve açıortay çakışır**; bu doğru parçası tabanı iki eş parçaya, tepe açısını iki eş açıya ayırır.
- Bu doğru parçası üçgeni **iki eş dik üçgene** ayırır; uzunluk hesapları bu dik üçgende Pisagor'la yapılır.
- Yan kenarlara ait yükseklikler (ve kenarortaylar, açıortaylar) birbirine eşittir.

Tepe açısı 120° olan ikizkenar üçgen (30°-30°-120°) özel bir durumdur: yan kenar 2k ise tabana ait yükseklik k, taban 2k√3 olur. Yani taban, yan kenarın √3 katıdır.

:::ornek Örnek 12 — Yan kenara ait yükseklik
ABC üçgeninde |AB| = |AC| = 17 cm ve |BC| = 16 cm'dir. B köşesinden [AC] kenarına çizilen yüksekliğin uzunluğu kaç cm'dir?

A) 15
B) 8
C) 240/17
D) 120/17
E) 16
---
Tabana ait yükseklik tabanı ortalar: yarım taban 8, yan kenar 17 olduğundan yükseklik √(289 − 64) = 15 cm (8-15-17 üçlüsü). Alan 16·15/2 = 120 cm².

Aynı alan [AC] tabanıyla yazılır: 17·h/2 = 120 → h = **240/17** cm, yanıt **C**.

15 seçeneği A'dan inen yüksekliği sorulan yükseklik sanmaktır. 120/17 ise alan formülünde 2 ile çarpmayı unutmaktan doğar. Bir üçgende alan sabittir; taban değişince yükseklik de değişir.
:::

:::dikkat Sık yapılan hata: her yüksekliği tabanı ortalar sanmak
Yükseklik ile kenarortayın çakışması yalnız **tepe köşesinden tabana** çizilen doğru parçası için geçerlidir. B köşesinden [AC]'ye inen yükseklik [AC]'yi genellikle ortalamaz. Benzer biçimde, "ikizkenar" bilgisinin hangi iki kenarın eşitliğini söylediğine dikkat edin: |AB| = |AC| ise tepe A'dır, taban [BC]'dir.
:::

**Sınav ipucu:** İkizkenar üçgende ilk hamle her zaman tepe köşesinden tabana dikme indirmektir. Bu tek çizgi; tabanı ikiye böler, Pisagor kurar ve alanı hesaplatır.

## 8. Eşkenar Üçgen

### Uzunluk ve alan

Üç kenarı eşit olan üçgene **eşkenar üçgen** denir; tüm iç açıları 60°'dir. Kenar a olmak üzere:

- Yükseklik: h = a√3/2
- Alan: A = a²√3/4 (ya da A = h²√3/3)
- Yükseklikler, kenarortaylar ve açıortaylar aynı doğru parçalarıdır ve hepsi eşittir.
- Ağırlık merkezi, iç teğet çemberin merkezi ve çevrel çemberin merkezi aynı noktadır. Bu nokta yüksekliği tepe tarafından **2 : 1** oranında böler: iç teğet çemberin yarıçapı r = h/3, çevrel çemberin yarıçapı R = 2h/3 ve R = 2r.
- Eşkenar üçgenin içindeki herhangi bir noktadan kenarlara indirilen dikmelerin uzunlukları toplamı **yüksekliğe eşittir**. Bu, nokta köşelere birleştirilip üç parçanın alanları toplanarak kanıtlanır.

:::ornek Örnek 13 — Alandan yükseklik
Alanı 36√3 cm² olan eşkenar üçgenin yüksekliği kaç cm'dir?

A) 6
B) 6√3
C) 12
D) 3√3
E) 12√3
---
a²√3/4 = 36√3 → a² = 144 → a = 12 cm. Yükseklik 12√3/2 = **6√3** cm, yanıt **B**.

12 seçeneği kenarı yükseklik sanmaktır. Kısa yol olarak A = h²√3/3 formülü de kullanılabilir: h²√3/3 = 36√3 → h² = 108 → h = 6√3.
:::

:::ornek Örnek 14 — Ağırlık merkezine uzaklık
Bir kenarı 9 cm olan ABC eşkenar üçgeninin ağırlık merkezi G'dir. |AG| kaç cm'dir?

A) 3
B) 3√3
C) 9√3/2
D) 9/2
E) 6
---
Yükseklik h = 9√3/2'dir. Ağırlık merkezi yüksekliği tepe tarafından 2 : 1 böldüğünden |AG| = (2/3)·(9√3/2) = **3√3** cm, yanıt **B**.

|AG|, çevrel çemberin yarıçapıdır. Kenara olan uzaklık ise bunun yarısıdır: 3√3/2 (iç teğet yarıçap). 9√3/2 seçeneği yüksekliğin tamamıdır. Kısa yol: eşkenar üçgende çevrel yarıçap R = a/√3 = a√3/3 = 9√3/3 = 3√3.
:::

:::ornek Örnek 15 — Öncüllü soru
Kenar uzunluğu a olan bir eşkenar üçgen için

I. Yüksekliği a√3/2'dir.
II. İç teğet çemberinin yarıçapı, çevrel çemberinin yarıçapının yarısıdır.
III. Alanı, kenarı a olan karenin alanının yarısından büyüktür.

ifadelerinden hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve II
D) I ve III
E) I, II ve III
---
I doğrudur. II doğrudur: r = h/3, R = 2h/3, yani R = 2r. III için karşılaştırma yapılır: eşkenar üçgenin alanı a²√3/4 ≈ 0,433a², karenin alanının yarısı 0,5a²'dir. 0,433 < 0,5 olduğundan III yanlıştır. Yanıt **C**.

III'ü doğru sanan öğrenci √3/4'ü 1/2'den büyük sanmıştır; √3 ≈ 1,73 olduğundan √3/4 ≈ 0,43'tür.
:::

**Sınav ipucu:** Eşkenar üçgende "yükseklik" anahtar uzunluktur: kenar, alan, iç teğet ve çevrel yarıçap hep yükseklik üzerinden birbirine bağlanır. Soruda bir iç nokta ve kenarlara uzaklıklar varsa toplamın yüksekliğe eşit olduğunu hemen kullanın.

## 9. Özet Tablo ve Akılda Kalsın

| Konu | Formül / kural |
|---|---|
| Pisagor | a² = b² + c² (a hipotenüs) |
| Üçgen türü | En uzun kenar için a² >, =, < b² + c²: geniş, dik, dar |
| Öklit (yükseklik) | h² = p·k |
| Öklit (dik kenar) | c² = p·a, b² = k·a |
| Alan bağıntısı | a·h = b·c; 1/h² = 1/b² + 1/c² |
| Hipotenüse ait kenarortay | a/2 (çevrel çember yarıçapı) |
| 30°-60°-90° | k, k√3, 2k |
| 45°-45°-90° | k, k, k√2; alan = hipotenüs²/4 |
| 15°-75°-90° | Hipotenüse ait yükseklik a/4; alan a²/8 |
| 30°-30°-120° | Yan kenar 2k ise taban 2k√3, yükseklik k |
| Eşkenar üçgen | h = a√3/2; A = a²√3/4; r = h/3; R = 2h/3 |
| Dik üçgende iç teğet | r = (b + c − a)/2 |

:::akilda Akılda kalsın
- Hipotenüs en uzun kenardır; Pisagor'da kenarların kareleri toplanır ya da çıkarılır.
- 3-4-5, 5-12-13, 8-15-17, 7-24-25 ve katlarını görünce hesap yapmadan yazın.
- Öklit'te her dik kenar kendi izdüşümüyle eşleşir; yükseklik parçaların geometrik ortalamasıdır.
- Dik üçgende hipotenüsün orta noktası üç köşeye eşit uzaklıktadır.
- 30°'nin karşısı hipotenüsün yarısı; 45°'de dik kenarlar eşit, hipotenüs k√2.
- İkizkenar ve eşkenar üçgende ilk hamle: tepeden tabana dikme indirmek.
- Açı türü sorusunda yalnız en uzun kenarın karesi karşılaştırılır.
:::

**Sınav ipucu:** Bu tabloyu sınavdan önceki son tekrarda kullanın. Her satır en az bir soru tipinin anahtarıdır; özellikle Öklit'teki izdüşüm eşleşmesini ve eşkenar üçgendeki 2 : 1 oranını yüksek sesle tekrar edin.

## 10. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Doğrudan Pisagor:** İki kenar verilir, üçüncüsü istenir; çoğu zaman bir Pisagor üçlüsü gizlidir.
2. **Bilinmeyenli Pisagor:** Kenarlar x, x + 7, x + 8 gibi verilir; ikinci dereceden denklem kurulur.
3. **Öklit bağıntıları:** Hipotenüs parçaları, yükseklik ve dik kenarlar arasında geçiş; oranla verilen parçalar.
4. **Açılardan uzunluğa:** 30°, 45°, 60°, 120°, 135° açılarında dikme indirip özel üçgen oluşturma.
5. **İkizkenar ve eşkenar üçgen:** Alan, çevre, farklı kenarlara ait yükseklikler, iç ve çevrel çember yarıçapı.
6. **Açı türü ve kenar aralığı:** Dar ya da geniş açılı üçgende tam sayı kenar sayma.
7. **Gerçek yaşam problemleri:** Merdiven, gölge, direk, yön problemleri; şekli doğru kurmak çözümün yarısıdır.
8. **Koordinat düzlemi:** Noktalar verilir, kenar uzunlukları uzaklık formülüyle bulunur, üçgenin türü sorulur.
9. **Öncüllü sorular:** "Her zaman doğru" ifadeleri için karşı örnek aranır.

### Zaman kazandıran stratejiler

- **Üçlü tarama:** Sayıları ortak çarpanla sadeleştirip bilinen üçlüleri arayın.
- **Seçenek denetimi:** Hipotenüs seçenekleri arasında dik kenarlardan küçük olan ya da toplamlarından büyük olan sayıları eleyin.
- **Tek değişken:** Oranla verilen parçaları k, 2k, 3k gibi tek bilinmeyenle yazın.
- **Koordinat yerleştirme:** Dik açılı şekillerde dik köşeyi orijine, kenarları eksenlere yerleştirmek hesabı düzenler (Örnek 2'deki gibi).
- **Birim denetimi:** Uzunluk sorusunda cm, alan sorusunda cm² çıkmalıdır; alan ile çevreyi karıştıran seçenekler her zaman vardır.

### Çalışma önerisi

- Önce Pisagor üçlülerini ve özel üçgen oranlarını düşünmeden kullanabilecek hıza ulaşın.
- Ardından Öklit sorularını, her seferinde şekli kâğıda çizerek çözün; hangi parçanın hangi kenarın izdüşümü olduğunu şekil üzerinde görmek hatayı önler.
- Bu konuyu bitirdikten sonra üçgende benzerlik ve alan konusuna geçin; Öklit bağıntılarının kaynağı olan benzerlik orada ayrıntılı işlenir. Dörtgenler ve çember konularında da her uzunluk hesabı bu konudaki araçlarla yapılır.

**Sınav ipucu:** TYT'de bir dik üçgen sorusu genellikle bir dakika içinde çözülecek biçimde tasarlanır. Uzun kök hesabına giriyorsanız büyük olasılıkla gizli bir üçlüyü ya da özel açıyı kaçırmışsınızdır; durup sayılara bir daha bakın.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın üçgenler ünitesindeki dik üçgen, Pisagor ve Öklit bağıntıları, özel üçgenler, ikizkenar ve eşkenar üçgen özellikleri ile ilgili içerikleri ve ÖSYM'nin YKS TYT Matematik (geometri) kapsamı esas alınarak, yerleşik geometri bilgisi doğrultusunda özgün olarak hazırlanmıştır. Aynı içerik KPSS Genel Yetenek, ALES ve DGS sayısal bölümlerindeki temel geometri düzeyini de karşılar. Program 2024'ten itibaren Türkiye Yüzyılı Maarif Modeli ile güncellendiğinden ünite adları ve sınıf düzeyleri farklılık gösterebilir; sınav kapsamı için güncel ÖSYM kılavuzu takip edilmelidir. Örnek soruların tamamı özgündür ve sayısal sonuçları hesapla denetlenmiştir.
:::
