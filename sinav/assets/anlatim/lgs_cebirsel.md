:::bilgi Bu konuda neler öğreneceksiniz?
- Cebirsel ifade, terim, katsayı, sabit terim ve benzer terim kavramları
- Cebirsel ifadelerle toplama ve çıkarma; parantez önündeki eksi işaretinin etkisi
- Bir cebirsel ifadeyi bir doğal sayı, bir tam sayı ya da bir terimle çarpma (dağılma özelliği)
- İki cebirsel ifadenin çarpımı ve bu çarpımın alan modeliyle (cebir karolarıyla) gösterilmesi
- Özdeşlik ile denklem arasındaki fark
- Üç temel özdeşlik: iki terimin toplamının karesi, iki terimin farkının karesi, iki kare farkı
- Özdeşliklerin modellerle açıklanması ve sayısal hesaplamalarda kullanılması
- Çarpanlara ayırma: ortak çarpan parantezine alma ve özdeşliklerden yararlanma
- LGS tarzı bağlamlı sorular: bahçe, pano, çerçeve, havuz, karo döşeme problemleri
:::

## 1. Temel Kavramlar: Cebirsel İfade, Terim ve Katsayı

Matematikte bilinmeyen ya da değişebilen nicelikleri harflerle gösteririz. Örneğin bir kalemin fiyatını bilmiyorsak ona x deriz; 3 kalemin fiyatı 3x, bir kalemden 4 TL pahalı olan defterin fiyatı x + 4 olur. Harf ve sayıların toplama, çıkarma, çarpma, bölme ve üs alma gibi işlemlerle birleştirilmesiyle oluşan bu tür yazılara **cebirsel ifade** denir.

### Terim, katsayı ve sabit terim

Bir cebirsel ifadede + ve − işaretleriyle birbirinden ayrılan parçaların her birine **terim** denir. Terimdeki sayı çarpanına **katsayı**, harf içermeyen terime **sabit terim** denir. Katsayı, terimin önündeki işaretle birlikte okunur.

| İfade | Terimler | Katsayılar ve sabit terim |
|---|---|---|
| 5x² − 3x + 8 | 5x², −3x, 8 | 5, −3; sabit terim 8 |
| −a + 7b | −a, 7b | −1, 7; sabit terim yok (0) |
| 4xy − 9 | 4xy, −9 | 4; sabit terim −9 |

Harfin önünde sayı yazılmıyorsa katsayı 1'dir: a = 1 · a. Önünde yalnızca eksi varsa katsayı −1'dir: −a = −1 · a. Bir ifadedeki terim sayısına göre ifadeler tek terimli (7x), iki terimli (x + 5) ya da üç terimli (x² − 2x + 1) diye adlandırılır.

### Değişken ve cebirsel ifadenin değeri

Cebirsel ifadedeki harfe **değişken** denir; çünkü yerine farklı sayılar yazılabilir. Değişken yerine bir sayı yazıp işlemleri yapmaya **ifadenin değerini bulma** denir. İşlem önceliği burada da geçerlidir: önce parantez, sonra üs, sonra çarpma-bölme, en son toplama-çıkarma.

Örneğin x = −2 için 3x² − x ifadesinin değeri: 3 · (−2)² − (−2) = 3 · 4 + 2 = 14'tür. Burada dikkat edilecek nokta, 3x²'de üssün yalnızca x'e ait olmasıdır; 3x² ile (3x)² aynı şey değildir.

:::ornek Örnek 1 — Değer bulma
a = −1 ve b = 2 için

2a² − ab + b

ifadesinin değeri kaçtır?

A) 0
B) 2
C) 4
D) 6
E) 8
---
**1. adım:** a² = (−1)² = 1, dolayısıyla 2a² = 2.

**2. adım:** ab = (−1) · 2 = −2, dolayısıyla −ab = −(−2) = +2.

**3. adım:** b = 2.

Toplam: 2 + 2 + 2 = 6. **Doğru cevap: D.**

En sık hata, −ab teriminde iki eksinin çarpımını unutup 2 − 2 + 2 = 2 bulmaktır (B seçeneği). Negatif sayıları yerine yazarken her zaman parantez kullanın.
:::

**Sınav ipucu:** LGS'de "katsayı" sorulduğunda işareti de katsayıya dahil edin. "Katsayılar toplamı" istenirse bütün değişkenlere 1 yazmak yeterlidir: 4a² − 7a + 9 için 4 − 7 + 9 = 6.

## 2. Cebirsel İfadelerle Toplama ve Çıkarma

### Benzer terimler

Harfleri ve bu harflerin üsleri aynı olan terimlere **benzer terim** denir. Katsayıların farklı olması ya da harflerin yazılış sırası benzerliği bozmaz.

- 3x² ve −8x² benzerdir.
- 5ab ve 2ba benzerdir (ab = ba).
- 4x ile 4x² benzer **değildir** (üsler farklı).
- 2x²y ile 2xy² benzer **değildir** (x ve y'nin üsleri yer değiştirmiş).

Toplama ve çıkarma **yalnızca benzer terimler arasında** yapılır. Bunu yaparken katsayılar toplanır ya da çıkarılır, harf kısmı aynen yazılır:

7x + 2x = 9x; 6a² − a² = 5a²; 3x + 2y ifadesi ise daha fazla sadeleştirilemez.

Bunu günlük hayattan düşünmek kolaydır: 3 elma ile 2 elma 5 elma eder ama 3 elma ile 2 armut "5 elmarmut" etmez. x'li terimler ile x²'li terimler de farklı "türler" gibidir.

### Parantez önündeki işaretler

Parantezin önünde + varsa parantez işaretler değişmeden kaldırılır. Parantezin önünde − varsa, parantez kaldırılırken içerideki **bütün terimlerin** işareti değişir:

(4x − 3) − (2x − 5) = 4x − 3 − 2x + 5 = 2x + 2.

Burada −5'in +5'e dönüştüğüne dikkat edin. Bu dönüşümü yalnızca ilk terime uygulayıp ikincisini unutmak en yaygın hatalardan biridir.

:::ornek Örnek 2 — Bağlamlı toplama
Bir okulun kermesinde bir dilim kekin fiyatı x TL, bir bardak limonatanın fiyatı ise kekten 5 TL azdır. Birinci gün 12 dilim kek ve 8 bardak limonata, ikinci gün 9 dilim kek ve 10 bardak limonata satılmıştır.

İki günde elde edilen toplam geliri gösteren ifade aşağıdakilerden hangisidir?

A) 39x − 90
B) 39x − 40
C) 39x + 90
D) 21x − 90
E) 39x − 50
---
Limonatanın fiyatı x − 5 TL'dir.

**Birinci gün:** 12x + 8(x − 5) = 12x + 8x − 40 = 20x − 40.

**İkinci gün:** 9x + 10(x − 5) = 9x + 10x − 50 = 19x − 50.

**Toplam:** (20x − 40) + (19x − 50) = 39x − 90. **Doğru cevap: A.**

B ve E seçenekleri yalnızca bir günün sabit teriminin alınmasıyla, D seçeneği ise yalnızca keklerin x'li kısımlarının toplanmasıyla oluşur.
:::

:::ornek Örnek 3 — Çevre ifadesi
Kenar uzunlukları (2x + 1) cm, (x + 4) cm ve (3x − 2) cm olan bir üçgenin çevresi 33 cm'dir.

Buna göre en uzun kenar kaç cm'dir?

A) 9
B) 10
C) 11
D) 12
E) 13
---
**Çevre:** (2x + 1) + (x + 4) + (3x − 2) = 6x + 3.

6x + 3 = 33 → 6x = 30 → x = 5.

**Kenarlar:** 2 · 5 + 1 = 11, 5 + 4 = 9, 3 · 5 − 2 = 13.

En uzun kenar 13 cm'dir. **Doğru cevap: E.** Kontrol: 11 + 9 + 13 = 33. C seçeneğindeki 11, en uzun kenarın 2x + 1 sanılmasıdır; x bulunduktan sonra bütün kenarlar hesaplanıp karşılaştırılmalıdır.
:::

:::dikkat Sık yapılan hata: Benzer olmayan terimleri birleştirmek
3x + 4 ifadesi 7x değildir; 2x² + 3x ifadesi 5x³ ya da 5x² değildir. Toplama-çıkarmada üsler değişmez, yalnızca katsayılar toplanır. Üslerin toplanması çarpmaya özgüdür: x² · x = x³ ama x² + x ≠ x³.
:::

**Sınav ipucu:** Bağlamlı sorularda önce her niceliği cebirsel ifadeyle yazın (fiyat, kenar, adet), sonra işlemi kurun. Seçeneklerde sabit terimleri farklı olan ifadeler varsa x = 0 ya da x = 1 yazarak hızlı kontrol yapın.

## 3. Cebirsel İfadeleri Bir Sayı ya da Terimle Çarpma

### Dağılma özelliği

Bir sayı ya da terim, parantez içindeki toplama veya çıkarma işleminin **her terimiyle** çarpılır:

k(a + b) = ka + kb ve k(a − b) = ka − kb.

- 4(2x + 3) = 8x + 12
- −2(5 − 3x) = −10 + 6x = 6x − 10
- 3x(x − 4) = 3x² − 12x
- −a(2a + b) = −2a² − ab

Terimle çarpmada katsayılar çarpılır, aynı harflerin üsleri toplanır: 2x² · 5x = 10x³; 3a · (−2ab) = −6a²b.

### Alan modeliyle gösterim

Bir dikdörtgenin alanı uzun kenarı ile kısa kenarının çarpımıdır. Kenarları 3 ve (x + 2) olan dikdörtgeni, kenarları 3 ve x olan bir dikdörtgen ile kenarları 3 ve 2 olan bir dikdörtgene ayırabiliriz. Alanlar toplamı 3x + 6'dır; böylece 3(x + 2) = 3x + 6 eşitliği bir model üzerinde görülür.

:::ornek Örnek 4 — Alan modeli ve çarpma
Kenar uzunlukları 2a cm ve (3a + 5) cm olan dikdörtgen biçimindeki bir halı, kısa kenara paralel bir çizgiyle iki dikdörtgen parçaya ayrılıyor. Parçalardan birinin uzun kenarı 3a cm, diğerinin uzun kenarı 5 cm'dir.

Buna göre küçük parçanın alanı ile halının tamamının alanı sırasıyla aşağıdakilerden hangisinde doğru verilmiştir?

A) 10 ve 6a² + 5
B) 10a ve 6a² + 10a
C) 10a ve 6a² + 5
D) 5a ve 6a² + 10a
E) 10 ve 6a² + 10a
---
Halının kenarları 2a ve 3a + 5'tir. Kısa kenara paralel çizgi uzun kenarı 3a ve 5 diye ikiye böler; iki parçanın da genişliği 2a'dır.

**Küçük parça:** 2a · 5 = 10a cm².

**Büyük parça:** 2a · 3a = 6a² cm².

**Halının tamamı:** 2a(3a + 5) = 6a² + 10a cm². **Doğru cevap: B.**

C seçeneğinde 2a yalnızca ilk terimle çarpılmıştır; bu hata dağılma özelliğinin eksik uygulanmasıdır.
:::

**Sınav ipucu:** Parantez önündeki çarpan negatifse parantezi açtıktan sonra her terimin işaretini tek tek kontrol edin. "Halı, bahçe, kitaplık rafı" gibi şekilli sorularda şeklin parçalarının alanlarını ayrı ayrı yazıp toplamak, dağılma özelliğini görsel olarak doğrulamaktır.

## 4. İki Cebirsel İfadenin Çarpımı

İki terimli bir ifade ile iki terimli bir ifadenin çarpımında, birinci ifadenin **her terimi** ikinci ifadenin **her terimiyle** çarpılır. Böylece dört çarpım ortaya çıkar; sonra benzer terimler toplanır:

(a + b)(c + d) = ac + ad + bc + bd.

- (x + 3)(x + 5) = x² + 5x + 3x + 15 = x² + 8x + 15
- (x − 4)(x + 2) = x² + 2x − 4x − 8 = x² − 2x − 8
- (2x + 1)(3x − 2) = 6x² − 4x + 3x − 2 = 6x² − x − 2

### Alan modeli ve cebir karoları

(x + 3)(x + 2) çarpımını, kenarları x + 3 ve x + 2 olan bir dikdörtgen olarak düşünelim. Bu dikdörtgeni dört bölgeye ayırırsak:

| | x | 2 |
|---|---|---|
| **x** | x² | 2x |
| **3** | 3x | 6 |

Bölgelerin alanları toplamı x² + 2x + 3x + 6 = x² + 5x + 6'dır. Cebir karolarında x² karosu kenarı x olan kare, x karosu kenarları x ve 1 olan dikdörtgen, birim karo kenarı 1 olan karedir. Bu modelde 1 tane x² karosu, 5 tane x karosu ve 6 tane birim karo kullanılır.

Tablo yöntemi, özellikle katsayılar ve işaretler karıştığında düzenli çalışmayı sağlar. Her hücre, satır başlığı ile sütun başlığının çarpımıdır.

:::ornek Örnek 5 — Alan modelinden çarpanlar (şekil metinle verilmiştir)
Bir dikdörtgen, iki doğru parçasıyla dört dikdörtgen bölgeye ayrılmıştır. Sol üst bölge kenarı 2x olan bir karedir. Sağ üst bölgenin alanı 6x, sol alt bölgenin alanı 2x birimkaredir.

Buna göre büyük dikdörtgenin alanını veren ifade aşağıdakilerden hangisidir?

A) 4x² + 8x + 3
B) 4x² + 8x + 6
C) 2x² + 8x + 3
D) 4x² + 6x + 3
E) 4x² + 4x + 3
---
**Sol üst kare:** kenarı 2x, alanı 4x².

**Sağ üst bölge:** üst satırın yüksekliği 2x'tir; alanı 6x olduğuna göre genişliği 6x : 2x = 3 olur.

**Sol alt bölge:** sol sütunun genişliği 2x'tir; alanı 2x olduğuna göre yüksekliği 2x : 2x = 1 olur.

**Sağ alt bölge:** 3 · 1 = 3.

Büyük dikdörtgenin kenarları 2x + 3 ve 2x + 1'dir; alanı (2x + 3)(2x + 1) = 4x² + 2x + 6x + 3 = 4x² + 8x + 3. **Doğru cevap: A.**

B seçeneğindeki 6, sağ alt bölgenin 3 · 2 sanılmasıdır; her bölgenin kenarı, komşusuyla paylaştığı kenardan bulunmalıdır.
:::

:::ornek Örnek 6 — Alan farkı
Kenarları (x + 6) m ve (x + 2) m olan dikdörtgen biçimindeki bir bahçenin içinde, kenarları x m ve (x + 1) m olan dikdörtgen biçiminde bir sebze bölümü vardır.

Bahçenin sebze bölümü dışında kalan alanı kaç metrekaredir?

A) 7x + 12
B) 8x + 12
C) 7x + 11
D) 9x + 12
E) 8x + 11
---
**Bahçenin alanı:** (x + 6)(x + 2) = x² + 2x + 6x + 12 = x² + 8x + 12.

**Sebze bölümünün alanı:** x(x + 1) = x² + x.

**Kalan:** (x² + 8x + 12) − (x² + x) = 7x + 12. **Doğru cevap: A.**

B seçeneği sebze bölümünün alanının x² sanılmasıdır; x(x + 1) çarpımında x · 1 = x terimi de çıkarılmalıdır. Kontrol için x = 1: bahçe 7 · 3 = 21, sebze 1 · 2 = 2, kalan 19 = 7 + 12 ✓
:::

**Sınav ipucu:** Çarpım sonucunu kontrol etmenin en hızlı yolu, x = 1 yazıp iki tarafı karşılaştırmaktır. (x − 4)(x + 2) için x = 1: (−3)(3) = −9; x² − 2x − 8 için 1 − 2 − 8 = −9 ✓

## 5. Özdeşlik ve Denklem

Değişkenin alabileceği **bütün değerler için** doğru olan eşitliklere **özdeşlik** denir. Yalnızca **bazı değerler için** doğru olan eşitliklere ise **denklem** denir.

| Eşitlik | Türü | Neden? |
|---|---|---|
| 3(x + 2) = 3x + 6 | Özdeşlik | Dağılma özelliği, her x için doğru |
| 3x + 2 = 11 | Denklem | Yalnızca x = 3 için doğru |
| x + x = 2x | Özdeşlik | Her x için doğru |
| (x + 1)² = x² + 1 | Ne özdeşlik ne genel doğru | x = 1 için 4 ≠ 2 |

Bir eşitliğin özdeşlik olmadığını göstermek için **tek bir karşı örnek** yeterlidir. Ancak birkaç değerde doğru çıkması onu özdeşlik yapmaz; özdeşlik olduğunu göstermek için cebirsel olarak (açarak ya da modelle) her değer için doğru olduğunu göstermek gerekir.

:::ornek Örnek 7 — Öncüllü özdeşlik sorusu
I. 2x + 3x = 5x
II. x · x = 2x
III. (x − 3)(x + 3) = x² − 9
IV. 4x − 1 = 3

Yukarıdaki eşitliklerden hangileri özdeşliktir?

A) I ve II
B) I ve III
C) II ve IV
D) I, III ve IV
E) I, II ve III
---
**I:** Benzer terimlerin toplamı, her x için doğru → özdeşlik.

**II:** x · x = x²'dir. x = 3 için 9 ≠ 6 → özdeşlik değil. (Yalnızca x = 0 ve x = 2'de doğru.)

**III:** İki kare farkı, her x için doğru → özdeşlik.

**IV:** Yalnızca x = 1 için doğru → denklem.

**Doğru cevap: B.** D seçeneği, IV'teki eşitliğin bir değerde doğru olmasının özdeşlik için yeterli sanılmasıdır.
:::

**Sınav ipucu:** "Hangisi özdeşliktir?" sorularında her seçenek için x = 1 ve x = 2 gibi iki farklı değer deneyin; tutmayan eşitliği hemen eleyin. Kalanı açarak doğrulayın.

## 6. Temel Özdeşlikler ve Modelleri

8. sınıf programındaki üç temel özdeşlik şunlardır:

| Özdeşlik | Açılım | Sözle |
|---|---|---|
| İki terimin toplamının karesi | (a + b)² = a² + 2ab + b² | Birincinin karesi, iki katı çarpım, ikincinin karesi |
| İki terimin farkının karesi | (a − b)² = a² − 2ab + b² | Ortadaki terim eksi |
| İki kare farkı | a² − b² = (a − b)(a + b) | Fark çarpı toplam |

### İki terimin toplamının karesi ve modeli

Kenarı a + b olan bir kare düşünün. Bu kare dört parçaya ayrılır: kenarı a olan bir kare (alanı a²), kenarı b olan bir kare (alanı b²) ve kenarları a ile b olan **iki** dikdörtgen (her birinin alanı ab). Toplam alan a² + ab + ab + b² = a² + 2ab + b²'dir. Model, ortadaki 2ab teriminin neden var olduğunu açıkça gösterir: büyük karenin içinde iki tane dikdörtgen vardır.

- (x + 4)² = x² + 8x + 16
- (3a + 1)² = 9a² + 6a + 1
- (x + y)² = x² + 2xy + y²

### İki terimin farkının karesi

(a − b)² = a² − 2ab + b². Modelde kenarı a olan kareden, kenarı b genişliğinde iki şerit çıkarılır; iki şeridin kesiştiği kenarı b olan kare iki kez çıkarıldığı için bir kez geri eklenir.

- (x − 6)² = x² − 12x + 36
- (2x − 5)² = 4x² − 20x + 25

Önemli bir sonuç: (a − b)² = (b − a)²'dir. Çünkü b − a = −(a − b) ve bir sayının karesi ile tersinin karesi eşittir.

### İki kare farkı ve modeli

Kenarı a olan kareden, bir köşesinden kenarı b olan kare kesilip çıkarılsın. Kalan parçanın alanı a² − b²'dir. Bu parça bir çizgiyle iki dikdörtgene bölünüp biri döndürülerek diğerinin yanına konursa kenarları (a − b) ve (a + b) olan bir dikdörtgen oluşur. Böylece a² − b² = (a − b)(a + b) özdeşliği modelle görülür.

- x² − 16 = (x − 4)(x + 4)
- 9 − y² = (3 − y)(3 + y)
- 25a² − 1 = (5a − 1)(5a + 1)

:::dikkat Sık yapılan hata: (a + b)² = a² + b² sanmak
Bu, cebirdeki belki de en yaygın hatadır. a = 3, b = 4 için (3 + 4)² = 49 iken 3² + 4² = 25'tir. Aradaki fark 2ab = 24'tür. Aynı şekilde (a − b)² ≠ a² − b²: (5 − 3)² = 4 iken 25 − 9 = 16'dır. Ayrıca a² + b² iki kare farkı gibi çarpanlara ayrılamaz.
:::

:::ornek Örnek 8 — Model okuma
Bir duvar, kenar uzunluğu (x + 3) dm olan kare biçimindedir. Duvar dört bölgeye ayrılarak boyanacaktır: kenarı x dm olan kare bölge maviye, kenarı 3 dm olan kare bölge sarıya, geri kalan iki dikdörtgen bölge yeşile boyanacaktır.

Yeşile boyanacak toplam alan kaç dm²'dir?

A) 3x
B) 6x
C) 6x + 9
D) 9x
E) 3x + 9
---
Kenarı (x + 3) olan kare, (x + 3)² = x² + 6x + 9 alanlıdır. Mavi bölge x², sarı bölge 9 dm²'dir. Kalan iki dikdörtgenin her biri x · 3 = 3x dm²'dir; toplamı 6x dm².

**Doğru cevap: B.** A seçeneği yalnızca bir dikdörtgenin alanıdır; modelde **iki** dikdörtgen bulunur ve özdeşlikteki 2ab terimi tam olarak bunları temsil eder.
:::

:::ornek Örnek 9 — Sayısal hesaplamada özdeşlik
Aşağıdaki işlemlerden hangisinin sonucu **yanlış** verilmiştir?

A) 99² = 9 801
B) 52 · 48 = 2 496
C) 201² = 40 401
D) 75² − 25² = 5 000
E) 38² = 1 434
---
**A:** (100 − 1)² = 10 000 − 200 + 1 = 9 801 ✓

**B:** (50 + 2)(50 − 2) = 2 500 − 4 = 2 496 ✓

**C:** (200 + 1)² = 40 000 + 400 + 1 = 40 401 ✓

**D:** (75 − 25)(75 + 25) = 50 · 100 = 5 000 ✓

**E:** (40 − 2)² = 1 600 − 160 + 4 = 1 444. Verilen 1 434 yanlıştır. **Doğru cevap: E.**

Özdeşlikler, uzun çarpma yapmadan zihinden hesap yapmayı sağlar. "Yanlış verilmiştir" gibi olumsuz köklerde her seçeneği kontrol etmek gerekir.
:::

:::ornek Örnek 10 — Değer bulma
x − y = 4 ve x · y = 5 olduğuna göre x² + y² toplamı kaçtır?

A) 6
B) 16
C) 21
D) 26
E) 36
---
(x − y)² = x² − 2xy + y² olduğundan x² + y² = (x − y)² + 2xy'dir.

x² + y² = 4² + 2 · 5 = 16 + 10 = 26. **Doğru cevap: D.**

Kontrol: x = 5, y = 1 için 25 + 1 = 26 ✓. C seçeneği 2xy yerine xy eklenmesiyle, A seçeneği 2xy'nin eklenecekken çıkarılmasıyla elde edilir.
:::

**Sınav ipucu:** LGS'de özdeşlikler genellikle bir şeklin üzerinde, "kalan alan", "boyanacak bölge", "yeni çerçevenin alanı" gibi bağlamlarla sorulur. Şekli kendi kâğıdınıza çizip her parçanın alanını yazmak çözümü güvenli hâle getirir.

## 7. Çarpanlara Ayırma

Bir toplamı çarpım biçiminde yazmaya **çarpanlara ayırma** denir. Bu işlem, çarpma işleminin tersidir:

- Çarpma (açılım): 3x(x − 2) → 3x² − 6x
- Çarpanlara ayırma: 3x² − 6x → 3x(x − 2)

8. sınıf düzeyinde iki yöntem kullanılır: **ortak çarpan parantezine alma** ve **özdeşliklerden yararlanma**.

### Ortak çarpan parantezine alma

Bütün terimlerde ortak olan çarpan, dağılma özelliğinin tersi kullanılarak parantez dışına alınır: ab + ac = a(b + c). Ortak çarpan seçilirken:

1. Katsayıların en büyük ortak böleni (EBOB) alınır.
2. Her terimde bulunan harflerin en küçük üssü alınır.

Örnekler:

- 10x + 15 = 5(2x + 3)
- 6a² − 9a = 3a(2a − 3)
- 4x²y + 8xy² = 4xy(x + 2y)
- x(a + 2) + 3(a + 2) = (a + 2)(x + 3)

Son örnekte ortak çarpan bir sayı ya da harf değil, bütün bir parantezdir.

### Özdeşliklerle çarpanlara ayırma

Özdeşlikler sağdan sola okunur:

- a² + 2ab + b² = (a + b)²
- a² − 2ab + b² = (a − b)²
- a² − b² = (a − b)(a + b)

Bir üç terimlinin tam kare olup olmadığını anlamak için: baştaki ve sondaki terimlerin karekökü alınır, bunların çarpımının iki katı ortadaki terime eşit mi diye bakılır. Örneğin 4x² + 12x + 9: √(4x²) = 2x, √9 = 3, 2 · 2x · 3 = 12x ✓ → (2x + 3)².

### Önce ortak çarpan, sonra özdeşlik

Bazı ifadelerde önce ortak çarpan alınır, sonra parantez içine özdeşlik uygulanır:

- 5x² − 20 = 5(x² − 4) = 5(x − 2)(x + 2)
- 2x² + 12x + 18 = 2(x² + 6x + 9) = 2(x + 3)²
- x³ − x = x(x² − 1) = x(x − 1)(x + 1)

:::ornek Örnek 11 — Çarpanlara ayırma ve bölen
3x² − 48 ifadesi aşağıdakilerden hangisine tam bölünmez?

A) 3
B) x − 4
C) x + 4
D) x − 16
E) x² − 16
---
3x² − 48 = 3(x² − 16) = 3(x − 4)(x + 4).

İfadenin çarpanları 3, x − 4, x + 4 ve bunların çarpımları (örneğin x² − 16)'dır. x − 16 bir çarpan değildir. **Doğru cevap: D.**

D seçeneği, 16'nın karekökü alınmadan iki kare farkı uygulanmasından doğan hatayı yakalar.
:::

:::ornek Örnek 12 — Tam kare tamamlama ve bağlam
Bir öğrenci kartonun alanını x² + 14x + k cm² olarak hesaplıyor ve kartonun kare biçiminde olduğunu söylüyor.

Karton gerçekten kare ise kartonun bir kenarının uzunluğu ve k değeri sırasıyla aşağıdakilerden hangisidir?

A) x + 7 ve 49
B) x + 14 ve 196
C) x + 7 ve 14
D) x + 49 ve 7
E) x − 7 ve 49
---
Alan bir karenin alanıysa ifade tam karedir: x² + 2 · x · 7 + 7² = (x + 7)². Buradan kenar x + 7 cm ve k = 49 bulunur. **Doğru cevap: A.**

B seçeneği orta katsayının yarısı yerine kendisinin kullanılmasıdır; (x + 14)² = x² + 28x + 196 olduğundan orta terim uymaz. E seçeneğinde işaret yanlıştır; orta terim pozitifse parantezde + bulunur.
:::

:::ornek Örnek 13 — Çarpanlara ayırarak hesaplama
68² − 32² işleminin sonucu, aşağıdaki çarpımlardan hangisine eşittir?

A) 36 · 36
B) 36 · 100
C) 100 · 100
D) 2 · 36
E) 68 · 32
---
İki kare farkı: 68² − 32² = (68 − 32)(68 + 32) = 36 · 100 = 3 600. **Doğru cevap: B.**

A seçeneği (68 − 32)²'dir, yani 36² = 1 296; bu iki kare farkı değil, farkın karesidir. Bu iki kavramın karıştırılması LGS'de sık yoklanır.
:::

:::dikkat Sık yapılan hata: Ortak çarpanı eksik almak
8x² − 12x ifadesini 4(2x² − 3x) biçiminde yazmak yanlış değildir ama **tamamen** çarpanlara ayırma değildir; parantez içinde hâlâ ortak x vardır. Tam ayırma 4x(2x − 3)'tür. Ayrıca ortak çarpanı aldıktan sonra her terimin bölündüğünü kontrol edin: 6x² + 3x = 3x(2x + 1); buradaki "+1"i unutup 3x(2x) yazmak yaygın bir hatadır.
:::

**Sınav ipucu:** Çarpanlara ayırma sorularında bulduğunuz cevabı zihninizden açarak kontrol edin. "Hangisi bu ifadenin çarpanı değildir?" türündeki sorularda önce ifadeyi tamamen ayırın, sonra seçenekleri tek tek karşılaştırın.

## 8. LGS Tarzı Bağlamlı Problemler

LGS'deki matematik soruları uzun bir kökle, günlük yaşamdan bir durumla ve çoğunlukla bir şekil ya da tabloyla gelir. Cebirsel ifadeler ve özdeşlikler konusunda en sık görülen bağlamlar şunlardır:

- **Bahçe, havuz, oda planı:** Kenarlar cebirsel ifade; çevredeki yol, kalan alan, ekilen bölge istenir.
- **Çerçeve ve pano:** Fotoğraf ile çerçeve arasındaki alan farkı.
- **Karo döşeme ve cebir karoları:** Kaç tane x² karo, x karo ve birim karo kullanıldığı; karolarla oluşan dikdörtgenin kenarları ya da çevresi.
- **Kâğıt kesme ve katlama:** Kareden kare kesme (iki kare farkı), şeritler çıkarma.
- **Alışveriş:** Fiyatların cebirsel ifadeyle verilmesi.

:::ornek Örnek 14 — Uzun köklü LGS tarzı soru
Bir mimar, kare biçimindeki bir avlunun ortasına kare biçiminde bir süs havuzu yerleştiriyor. Avlunun bir kenarı (3x + 4) metre, havuzun bir kenarı (x + 4) metredir. Havuzun dışında kalan alana çim döşenecektir. Çimin metrekaresi 10 TL'dir.

Mimar x = 2 olarak belirlediğine göre çim için kaç TL ödenir?

A) 640
B) 960
C) 1 000
D) 1 200
E) 1 360
---
**Cebirsel çözüm:** Çim alanı (3x + 4)² − (x + 4)². İki kare farkı uygulanırsa:

[(3x + 4) − (x + 4)] · [(3x + 4) + (x + 4)] = 2x · (4x + 8) = 8x² + 16x.

x = 2 için 8 · 4 + 16 · 2 = 32 + 32 = 64 m². Maliyet 64 · 10 = 640 TL. **Doğru cevap: A.**

**Kontrol:** x = 2 için avlu 10 m, havuz 6 m; 100 − 36 = 64 m² ✓

E seçeneği, havuzun alanının çıkarılacağına avlunun alanına eklenmesiyle (100 + 36 = 136 m²) oluşur; çim yalnızca havuzun dışında kalan bölgeye döşenir.
:::

**Sınav ipucu:** Uzun köklü sorularda, soruda verilen her uzunluğun altını çizin ve en son "ne isteniyor?" sorusunu yeniden okuyun. x'in değeri verilmişse önce cebirsel sadeleştirme yapıp sonra değer yazmak, işlem yükünü azaltır.

## 9. Özet Tablo

| Konu | Kural | Örnek |
|---|---|---|
| Benzer terim | Harf ve üsler aynı | 3x²y ile −x²y |
| Toplama-çıkarma | Yalnız benzer terimler | 5a − 2a + b = 3a + b |
| Dağılma | k(a + b) = ka + kb | −2(x − 3) = −2x + 6 |
| İki ifadenin çarpımı | Her terim her terimle | (x + 2)(x − 5) = x² − 3x − 10 |
| Toplamın karesi | a² + 2ab + b² | (x + 5)² = x² + 10x + 25 |
| Farkın karesi | a² − 2ab + b² | (x − 1)² = x² − 2x + 1 |
| İki kare farkı | (a − b)(a + b) | x² − 36 = (x − 6)(x + 6) |
| Ortak çarpan | EBOB ve en küçük üs | 12x² + 8x = 4x(3x + 2) |
| Değer bulma | a² + b² = (a + b)² − 2ab | a + b = 5, ab = 6 → 13 |

:::akilda Akılda kalsın
- Toplama-çıkarmada üsler değişmez; çarpmada aynı harflerin üsleri toplanır.
- Parantez önündeki eksi, içerideki bütün terimlerin işaretini değiştirir.
- (a + b)² ≠ a² + b²: ortadaki 2ab terimi alan modelindeki iki dikdörtgendir.
- (a − b)² = (b − a)²; a² − b² ise "fark çarpı toplam"dır.
- Kareden kare kesilirse kalan alan iki kare farkıdır.
- Çarpanlara ayırmada sıra: önce ortak çarpan, sonra özdeşlik.
- Bir eşitliğin özdeşlik olmadığını göstermek için tek karşı örnek yeter.
:::

**Sınav ipucu:** Tablodaki üç özdeşliği sınavdan önce bir kez model çizerek tekrar edin.

## 10. Sınava Hazırlık: Soru Tipleri ve Stratejiler

LGS'de bu konudan gelen sorular çoğunlukla aşağıdaki kalıplardadır:

1. **Alan modeli okuma:** Bir dikdörtgen ya da kare parçalara ayrılmış, parçaların alanları cebirsel ifadeyle verilmiştir; kenarlar ya da toplam alan istenir. Strateji: her parçanın kenarını komşusundan bulun, tabloya yerleştirin.
2. **Kalan alan / yol / çerçeve:** Büyük şeklin alanından küçük şeklin alanı çıkarılır. Strateji: iki kare farkı varsa doğrudan (a − b)(a + b) kullanın; işlem kısalır.
3. **Cebir karoları:** Belirli sayıda x², x ve birim karo verilir; oluşan dikdörtgen ya da karenin kenarı, çevresi istenir. Strateji: karoların toplam alanını ifade olarak yazın, tam kare ya da ortak çarpan arayın.
4. **Özdeşlik mi, denklem mi?:** Öncüllü sorular. Strateji: iki farklı değer deneyerek yanlışları eleyin.
5. **Sayısal hesaplama:** 98², 103 · 97, 2026² − 2025² gibi. Strateji: sayıyı 10'un katına yakın bir sayıyla yazın.
6. **Değer bulma:** a + b ve ab ya da a − b verilip a² + b², a² − b² istenir. Strateji: ilgili özdeşliği yazıp yerine koyun; a ve b'yi ayrı ayrı bulmanız gerekmez.
7. **Hata bulma:** Bir öğrencinin çözümündeki hatalı adım sorulur. Strateji: her adımı x = 1 gibi bir değerle kontrol edin.

### Zaman kazandıran yöntemler

- **Değer verme:** Seçeneklerde cebirsel ifadeler varsa x = 1 ya da x = 2 yazıp soru ifadesiyle karşılaştırın. 0 ve 1 bazen birden fazla seçeneği doğrulayabilir; o zaman ikinci bir değer deneyin.
- **Birimi unutmayın:** Alan istenirken çevre, çevre istenirken alan veren seçenekler bilinçli olarak konur.
- **Ara sonuç tuzağı:** a − b'yi bulduktan sonra soru a · b'yi istiyor olabilir. Son adımda kökü tekrar okuyun.

### Bursluluk sınavı (İOKBS) için not

8. sınıf İOKBS'de matematik soruları LGS'ye göre daha kısa köklüdür ve işlem ağırlığı biraz daha fazladır. Aynı kazanımlar sorulduğu için bu bölümdeki stratejiler orada da geçerlidir; özellikle açılım, çarpanlara ayırma ve sayısal hesaplama soruları hızlı çözülmelidir.

### Çalışma önerisi

Üç özdeşliği hem açılım hem çarpanlara ayırma yönünde yazarak ezberleyin, ardından her birini bir kare ya da dikdörtgen çizerek modelleyin. 1'den 20'ye kadar sayıların karelerini hazır bilmek hem bu konuda hem kareköklü ifadeler ve Pisagor bağıntısında büyük hız kazandırır.

:::dikkat Sık yapılan hata: Çıkarma işleminde ikinci ifadenin bütününü çıkarmamak
(x + 3)² − (x − 3)² gibi ifadelerde ikinci kare açıldıktan sonra mutlaka paranteze alınmalıdır: x² + 6x + 9 − (x² − 6x + 9). Parantez yazılmazsa −6x'in +6x'e, +9'un −9'a dönüşmesi unutulur ve sonuç yanlış çıkar. Doğru sonuç 12x'tir.
:::

**Sınav ipucu:** Bu konudan gelen sorularda önce ifadeyi kurun, sonra sadeleştirin, en son değer yazın.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Matematik Dersi Öğretim Programı'nın (İlkokul ve Ortaokul 1–8. Sınıflar) 8. sınıf Cebir öğrenme alanındaki "Cebirsel İfadeler ve Özdeşlikler" kazanımları (basit cebirsel ifadeleri farklı biçimlerde yazma, cebirsel ifadelerin çarpımı, özdeşlikleri modellerle açıklama, cebirsel ifadeleri çarpanlara ayırma) ile MEB'in LGS ve İOKBS (Bursluluk) 8. sınıf matematik kapsamı esas alınarak özgün olarak hazırlanmıştır. 2026–2027 öğretim yılında 8. sınıfta hâlihazırda uygulanan program devam etmektedir; Türkiye Yüzyılı Maarif Modeli'ne geçişle kapsam güncellenebileceğinden MEB'in güncel duyuruları takip edilmelidir. Örnek soruların tamamı özgündür ve her sonuç açılım ya da değer verme yöntemiyle kontrol edilmiştir.
:::
