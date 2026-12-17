:::bilgi Bu konuda neler öğreneceksiniz?
- Üslü sayının tanımını; 0, 1 ve negatif tabanların özel durumlarını
- −aⁿ ile (−a)ⁿ farkını ve kuvvetlerin işarete etkisini
- Negatif üs, kesirli ve ondalık tabanlarla işlem yapmayı
- Çarpma, bölme ve kuvvetin kuvveti kurallarını; tabanları ortaklaştırmayı
- Üslü ifadelerde toplama-çıkarma ve ortak paranteze alma tekniğini
- Üslü denklemleri, aⁿ = 1 durumlarını ve değişken değiştirmeyi
- Üslü sayıları sıralamayı, kuvvetlerin birler basamağını bulmayı
- Bilimsel gösterimi ve üslü büyüme modellerini (katlanma, ikiye bölünme)
:::

Üslü sayılar, TYT Temel Matematik testinde son yıllarda neredeyse her yıl bir soruyla yer alır; köklü sayılar, logaritma, polinomlar ve bilimsel gösterim içeren fen soruları da bu kurallara dayanır. KPSS, ALES ve DGS'de de "hangisi en büyüktür" ve "ifadenin eşiti" kalıplarıyla sık görülür. Konunun formülleri azdır; başarıyı belirleyen, hangi kuralın ne zaman uygulanamayacağını bilmektir. Örneğin çarpmada üsler toplanır ama toplamada toplanmaz; bu ayrımı kaçıran öğrenci kolay bir soruyu kaybeder. Bu anlatımda her kuralı gerekçesi ve tipik yanılgısıyla birlikte inceleyeceğiz.

## 1. Üslü Sayının Tanımı ve Temel Kurallar

### Tanım

a bir gerçek sayı ve n bir sayma sayısı olmak üzere n tane a'nın çarpımı aⁿ biçiminde gösterilir:

aⁿ = a · a · … · a (n tane)

Bu gösterimde a **taban**, n **üs** (kuvvet) adını alır. 2⁵ = 2 · 2 · 2 · 2 · 2 = 32 örneğinde taban 2, üs 5'tir.

### Özel durumlar

- a ≠ 0 için a⁰ = 1'dir. Bu kural aᵐ / aᵐ = aᵐ⁻ᵐ = a⁰ = 1 eşitliğinden gelir. 0⁰ ifadesi tanımsız kabul edilir.
- a¹ = a'dır.
- 1'in her kuvveti 1'dir: 1¹⁰⁰ = 1, 1⁻⁵ = 1.
- 0'ın pozitif kuvvetleri 0'dır: 0⁷ = 0. 0'ın negatif kuvveti tanımsızdır (0⁻² = 1/0²).

### Negatif taban ve işaret

Negatif bir sayının **çift** kuvveti pozitif, **tek** kuvveti negatiftir: (−2)⁴ = 16, (−2)³ = −8. Özellikle (−1)ⁿ, n çiftse 1, tekse −1'dir.

Parantez, işaretin üsse dahil olup olmadığını belirler:

| İfade | Anlamı | Değer |
|---|---|---|
| (−3)² | (−3) · (−3) | 9 |
| −3² | −(3 · 3) | −9 |
| (−2)³ | (−2) · (−2) · (−2) | −8 |
| −2³ | −(2 · 2 · 2) | −8 |

Tek kuvvetlerde iki yazım aynı sonucu verir, çift kuvvetlerde farklı sonuç verir. Sınav, bu farkı çift kuvvetlerle sınar.

:::ornek Örnek 1 — İşaret ve işlem önceliği
(−1)⁵ · (−2)² − (−3)³ / 3² işleminin sonucu kaçtır?

A) −7
B) −1
C) 1
D) 7
E) −4
---
Terimler tek tek hesaplanır: (−1)⁵ = −1, (−2)² = 4, (−3)³ = −27, 3² = 9. İşlem önceliğine göre önce çarpma ve bölme yapılır: (−1) · 4 = −4 ve (−27)/9 = −3. Sonuç −4 − (−3) = −4 + 3 = −1'dir. Doğru cevap **B**.

−7 seçeneği (−27)/9 bölümünü çıkarırken işareti değiştirmeyen öğrenciyi yakalar: −4 − 3 = −7 yazmak, "eksi eksi artı" kuralını unutmaktır.
:::

:::ornek Örnek 2 — Öncüllü işaret sorusu
a < 0 olduğuna göre

I. a⁴ > 0
II. −a³ > 0
III. (−a)⁵ < 0

ifadelerinden hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve II
D) II ve III
E) I, II ve III
---
I: Negatif sayının çift kuvveti pozitiftir; doğru.

II: a³ negatiftir; önündeki eksi işareti onu pozitif yapar; doğru.

III: a < 0 ise −a pozitiftir ve pozitif sayının her kuvveti pozitiftir; (−a)⁵ > 0 olduğundan III yanlıştır.

Doğru cevap **C**. Değer vererek denetim: a = −1 için a⁴ = 1, −a³ = 1, (−a)⁵ = 1.
:::

**Sınav ipucu:** Bir üslü ifadede işaret sorulduğunda önce parantezin neyi kapsadığına, sonra üssün tek mi çift mi olduğuna bakın. Tereddütte a = −1 ya da a = −2 yazarak sonucu denetleyin.

## 2. Negatif Üs, Kesirli ve Ondalık Tabanlar

### Negatif üs

a ≠ 0 için a⁻ⁿ = 1/aⁿ'dir. Negatif üs, tabanın çarpmaya göre tersini alır; sonucun işaretini değiştirmez:

- 2⁻³ = 1/2³ = 1/8 (pozitif)
- (2/5)⁻² = (5/2)² = 25/4
- (−3)⁻² = 1/(−3)² = 1/9
- (−1/2)⁻³ = (−2)³ = −8 (işaret tabandan gelir, üsten değil)

### Kesirli ve ondalık tabanlar

Ondalık sayıları kesre, kesirleri de ortak bir tabanın kuvvetine çevirmek işlemleri sadeleştirir:

| Taban | Kesir | Kuvvet olarak |
|---|---|---|
| 0,5 | 1/2 | 2⁻¹ |
| 0,25 | 1/4 | 2⁻² |
| 0,125 | 1/8 | 2⁻³ |
| 0,2 | 1/5 | 5⁻¹ |
| 0,04 | 1/25 | 5⁻² |
| 0,001 | 1/1.000 | 10⁻³ |

:::ornek Örnek 3 — Negatif üslü terimler
(0,2)⁻³ + (1/4)⁻¹ − (−1/2)⁻² işleminin sonucu kaçtır?

A) 117
B) 121
C) 125
D) 129
E) 133
---
0,2 = 1/5 olduğundan (0,2)⁻³ = 5³ = 125. (1/4)⁻¹ = 4. (−1/2)⁻² = (−2)² = 4. İşlem 125 + 4 − 4 = 125'tir. Doğru cevap **C**.

(−1/2)⁻²'yi −4 sanan öğrenci 125 + 4 + 4 = 133 bulur. Negatif üs işareti değiştirmez; işaret, tabanın kendisinden ve üssün tek-çift durumundan belirlenir.
:::

:::dikkat Sık yapılan hata: negatif üssü negatif sayı sanmak
2⁻³ ifadesini −8 ya da −6 diye hesaplamak çok yaygın bir hatadır. Negatif üs "ters çevir" demektir: 2⁻³ = 1/8. Bir başka yanılgı da a⁻¹ + b⁻¹ toplamını (a + b)⁻¹ sanmaktır: 2⁻¹ + 3⁻¹ = 1/2 + 1/3 = 5/6 iken (2 + 3)⁻¹ = 1/5'tir. Negatif üslü terimler toplanırken her biri ayrı ayrı kesre çevrilmelidir.
:::

**Sınav ipucu:** Ondalık ya da kesirli taban gördüğünüzde onu hemen 2, 3, 5 veya 10'un negatif kuvveti olarak yazın. Bu çeviri, soruların çoğunu tek tabanlı bir üs hesabına indirir.

## 3. Çarpma, Bölme ve Kuvvetin Kuvveti

### Kurallar

a, b sıfırdan farklı ve m, n tam sayılar olmak üzere:

- aᵐ · aⁿ = aᵐ⁺ⁿ (aynı tabanda çarpma: üsler toplanır)
- aᵐ / aⁿ = aᵐ⁻ⁿ (aynı tabanda bölme: üsler çıkarılır)
- (aᵐ)ⁿ = aᵐ·ⁿ (kuvvetin kuvveti: üsler çarpılır)
- aⁿ · bⁿ = (a · b)ⁿ (aynı üste çarpma: tabanlar çarpılır)
- aⁿ / bⁿ = (a/b)ⁿ

### Kuvvet kulesi

(aᵐ)ⁿ ile a^(mⁿ) farklıdır. (2³)² = 2⁶ = 64 iken 2^(3²) = 2⁹ = 512'dir. Parantezsiz yazılan kuvvet kulesi yukarıdan aşağıya hesaplanır.

### Tabanları ortaklaştırma

Farklı tabanlı çarpım ve bölümlerde tabanlar ortak bir asal sayının kuvveti olarak yazılır: 4 = 2², 8 = 2³, 16 = 2⁴, 9 = 3², 27 = 3³, 25 = 5², 125 = 5³. Tabanlar ortaklaşmıyorsa (6 = 2 · 3 gibi) her asal ayrı ayrı izlenir.

:::ornek Örnek 4 — Ortak tabana çevirme
27⁴ · 9⁻³ / 3⁵ = 3ᵏ olduğuna göre k kaçtır?

A) −1
B) 0
C) 1
D) 2
E) 3
---
27⁴ = (3³)⁴ = 3¹², 9⁻³ = (3²)⁻³ = 3⁻⁶. İfade 3¹² · 3⁻⁶ / 3⁵ = 3¹²⁻⁶⁻⁵ = 3¹ olur. k = 1'dir. Doğru cevap **C**.

E seçeneğindeki 3, ifadenin değeridir (3¹ = 3); soru üssü sorduğu için cevap 1'dir. Sorunun neyi istediğini son adımda yeniden okumak bu tuzağı önler.
:::

:::ornek Örnek 5 — Ortak kuvvetle yerine koyma
8ˣ = 5 olduğuna göre 4^(3x/2) + 2^(3x + 1) ifadesinin değeri kaçtır?

A) 10
B) 13
C) 20
D) 15
E) 25
---
8ˣ = 2³ˣ = 5'tir; ifadeleri 2³ˣ cinsinden yazmak yeterlidir. 4^(3x/2) = (2²)^(3x/2) = 2³ˣ = 5. 2^(3x + 1) = 2³ˣ · 2 = 10. Toplam 5 + 10 = 15'tir. Doğru cevap **D**.

x'i ayrıca bulmaya çalışmak (logaritma gerektirir) gereksizdir. Üslü ifadelerde "ortak kuvvet" (burada 2³ˣ) bulunur ve her şey onun cinsinden yazılır.
:::

**Sınav ipucu:** Çarpım ve bölüm içeren üslü sorularda ilk iş tabanları asal sayıların kuvvetine çevirmektir. İstenen bir ifadenin değeri soruluyorsa bilinmeyeni çözmek yerine verilen eşitliği "ortak kuvvet" olarak kullanın.

## 4. Toplama, Çıkarma ve Ortak Paranteze Alma

### Toplamada üsler toplanmaz

Üslü sayılarda toplama ve çıkarma için özel bir üs kuralı yoktur. 2³ + 2⁴ ≠ 2⁷'dir; 8 + 16 = 24 olur. Toplamayı sadeleştirmenin iki yolu vardır:

- **Eş terimler:** aⁿ + aⁿ + … + aⁿ (k tane) = k · aⁿ. Örneğin 3⁵ + 3⁵ + 3⁵ = 3 · 3⁵ = 3⁶ ve 2⁷ + 2⁷ = 2⁸.
- **Ortak paranteze alma:** Aynı tabanın farklı kuvvetlerinde en küçük kuvvet dışarı alınır: 5¹² − 5¹⁰ = 5¹⁰(5² − 1) = 24 · 5¹⁰.

### Kesirli ifadelerde sadeleştirme

Pay ve payda ayrı ayrı ortak paranteze alınır; sadeleştirme yalnızca çarpanlar arasında yapılır. (3¹⁵ + 3¹³)/(3¹⁴ − 3¹²) gibi bir ifadede üsleri doğrudan çıkarmak yanlıştır.

:::ornek Örnek 6 — Ortak parantez ile denklem
5ⁿ⁺² − 5ⁿ⁺¹ − 5ⁿ = 95 olduğuna göre n kaçtır?

A) 0
B) 1
C) 2
D) 3
E) 4
---
En küçük kuvvet 5ⁿ dışarı alınır: 5ⁿ · (5² − 5 − 1) = 5ⁿ · 19 = 95. Buradan 5ⁿ = 5 ve n = 1 bulunur. Doğru cevap **B**.

Denetim: 125 − 25 − 5 = 95. Katsayıyı 25 − 5 − 1 yerine 25 − 5 + 1 alan öğrenci 21 · 5ⁿ = 95 gibi çözümsüz bir denkleme ulaşır.
:::

:::ornek Örnek 7 — Eş terimli kesir
(2¹⁰ + 2¹⁰ + 2¹⁰ + 2¹⁰) / (4⁵ + 4⁵) işleminin sonucu kaçtır?

A) 1/2
B) 1
C) 4
D) 2
E) 8
---
Pay: 4 · 2¹⁰ = 2² · 2¹⁰ = 2¹². Payda: 2 · 4⁵ = 2 · 2¹⁰ = 2¹¹. Oran 2¹²/2¹¹ = 2'dir. Doğru cevap **D**.

Payı 2⁴⁰ gibi üsleri toplayarak yazmak ya da 4⁵'i 2⁵ sanmak bu sorudaki iki tipik hatadır.
:::

:::dikkat Sık yapılan hata: toplamada üsleri toplamak
"3¹⁰ + 3¹⁰ + 3¹⁰ = 3³⁰" ya da "2⁵ + 2⁵ = 4¹⁰" yazmak, çarpma kuralını toplamaya taşımaktır. Doğrusu 3 · 3¹⁰ = 3¹¹ ve 2 · 2⁵ = 2⁶'dır. Benzer şekilde aᵐ − aⁿ farkı a^(m − n) değildir: 3⁴⁰ − 3³⁹ = 3³⁹(3 − 1) = 2 · 3³⁹ olur, 3¹ olmaz.
:::

**Sınav ipucu:** Toplama ya da çıkarma içeren her üslü ifadede refleksiniz "en küçük kuvveti dışarı al" olsun. Parantez içinde kalan küçük sayı (13, 19, 24 gibi) çoğu zaman cevabın anahtarıdır.

## 5. Üslü Denklemler

### Tabanları eşitleme

aˣ = aʸ ve a ≠ 0, 1, −1 ise x = y'dir. Bu nedenle üslü denklemlerde önce iki taraf aynı tabanın kuvveti olarak yazılır, sonra üsler eşitlenir. Üs bir ifade ise dağılma özelliği unutulmamalıdır: 9ˣ⁻¹ = 3²⁽ˣ⁻¹⁾ = 3²ˣ⁻².

Üsler eşit ve tabanlar farklıysa (aˣ = bˣ, a ≠ b, ikisi de pozitif) x = 0 olmalıdır; çünkü yalnız sıfırıncı kuvvette farklı tabanlar eşit sonuç verir.

### aⁿ = 1 eşitliğinin üç durumu

1. Üs sıfır, taban sıfırdan farklı: n = 0, a ≠ 0.
2. Taban 1: a = 1 (üs ne olursa olsun).
3. Taban −1 ve üs çift: a = −1, n çift.

### Değişken değiştirme

aˣ ve a²ˣ birlikte bulunan denklemlerde aˣ = t dönüşümü yapılır; denklem t cinsinden ikinci dereceden bir denkleme döner. t > 0 olmalıdır, çünkü pozitif tabanın her kuvveti pozitiftir.

:::ornek Örnek 8 — Üste ikinci dereceden ifade
2^(x² − 3x) = 1/4 denklemini sağlayan x değerlerinin çarpımı kaçtır?

A) −2
B) 1
C) 3
D) −3
E) 2
---
1/4 = 2⁻² olduğundan x² − 3x = −2, yani x² − 3x + 2 = 0 olur. Çarpanlara ayrılırsa (x − 1)(x − 2) = 0 ve kökler 1 ile 2'dir. Çarpımları 2'dir. Doğru cevap **E**.

−2 seçeneği 1/4'ü 2² ile karıştıran ya da kökler çarpımında işaret hatası yapan öğrenciyi yakalar.
:::

:::ornek Örnek 9 — aⁿ = 1 durumları
(2x − 5)^(x² − 4) = 1 eşitliğini sağlayan kaç farklı x tam sayısı vardır?

A) 2
B) 3
C) 4
D) 5
E) 1
---
Üç durum ayrı ayrı incelenir.

- Üs sıfır: x² − 4 = 0, x = 2 ya da x = −2. Tabanlar sırasıyla −1 ve −9'dur; ikisi de sıfırdan farklıdır, iki çözüm de geçerlidir.
- Taban 1: 2x − 5 = 1, x = 3. Üs 5'tir; 1⁵ = 1, geçerlidir.
- Taban −1: 2x − 5 = −1, x = 2. Üs 0 (çift) olduğundan geçerlidir ama bu çözüm zaten bulunmuştur.

Farklı çözümler −2, 2 ve 3'tür; 3 tanedir. Doğru cevap **B**. x = 2'yi iki kez sayan öğrenci 4 bulur.
:::

:::ornek Örnek 10 — Değişken değiştirme
4ˣ − 6 · 2ˣ + 8 = 0 denkleminin köklerinin toplamı kaçtır?

A) 1
B) 2
C) 3
D) 6
E) 8
---
2ˣ = t dersek 4ˣ = t² olur ve denklem t² − 6t + 8 = 0'a dönüşür: (t − 2)(t − 4) = 0. t = 2 için 2ˣ = 2 ve x = 1; t = 4 için 2ˣ = 4 ve x = 2'dir. Köklerin toplamı 3'tür. Doğru cevap **C**.

6 seçeneği t'nin köklerinin toplamını x'in köklerinin toplamı sanan öğrenciyi yakalar; dönüşüm geri çevrilmeden cevap verilmemelidir.
:::

**Sınav ipucu:** Üslü denklemde iki tarafı aynı tabana çevirdikten sonra üs ifadelerini mutlaka paranteze alın. aⁿ = 1 türü sorularda üç durumu sırayla yazın ve aynı x'i iki kez saymadığınızı denetleyin.

## 6. Üslü Sayılarda Sıralama

### Kurallar

- Tabanlar eşit ve a > 1 ise üssü büyük olan büyüktür: 2¹⁰ > 2⁸.
- Tabanlar eşit ve 0 < a < 1 ise üssü büyük olan küçüktür: (1/2)¹⁰ < (1/2)⁸.
- Üsler eşit ve pozitif ise (pozitif tabanlarda) tabanı büyük olan büyüktür: 5⁷ > 3⁷.
- Ne taban ne üs eşitse üsler ortak bir bölene göre eşitlenir ya da tabanlar ortak bir sayının kuvvetine çevrilir.

### Üsleri eşitleme yöntemi

2⁶⁰, 3⁴⁰, 7²⁰ gibi sayılarda üslerin EBOB'u (20) bulunur: 2⁶⁰ = (2³)²⁰ = 8²⁰, 3⁴⁰ = (3²)²⁰ = 9²⁰. Artık üsler eşittir ve tabanlar karşılaştırılır.

:::ornek Örnek 11 — Üsleri eşitleyerek sıralama
a = 2⁶⁰, b = 3⁴⁰ ve c = 7²⁰ sayılarının sıralanışı aşağıdakilerden hangisidir?

A) a < b < c
B) c < a < b
C) b < a < c
D) a < c < b
E) c < b < a
---
Üslerin EBOB'u 20'dir: a = (2³)²⁰ = 8²⁰, b = (3²)²⁰ = 9²⁰, c = 7²⁰. Tabanlar 7 < 8 < 9 olduğundan c < a < b'dir. Doğru cevap **B**.

Üssü en büyük olan a'yı en büyük sanmak, tabanların farklı olduğunu görmezden gelmektir.
:::

:::ornek Örnek 12 — 0 ile 1 arasındaki tabanlar
x = (0,5)¹⁰, y = (0,5)⁸ ve z = (0,25)³ sayılarının sıralanışı aşağıdakilerden hangisidir?

A) x < y < z
B) z < y < x
C) y < x < z
D) x < z < y
E) z < x < y
---
0,25 = (0,5)² olduğundan z = (0,5)⁶'dır. Taban 0 ile 1 arasında olduğundan üs büyüdükçe değer küçülür: (0,5)¹⁰ < (0,5)⁸ < (0,5)⁶. Sıralama x < y < z'dir. Doğru cevap **A**.

1'den büyük tabanlardaki kuralı burada uygulayan öğrenci sıralamayı ters çevirir ve z < y < x seçeneğini işaretler.
:::

:::dikkat Sık yapılan hata: 0 ile 1 arasındaki tabanda sıralamayı ters çevirmemek
a > 1 için üs büyüdükçe sayı büyür; 0 < a < 1 için ise küçülür: (1/3)² = 1/9 > (1/3)³ = 1/27. Negatif tabanlarda durum daha karmaşıktır ve işaret de değişir. Sıralama sorusunda tabanın hangi aralıkta olduğunu belirlemeden kural uygulamayın; tereddütte küçük bir değerle denetleyin.
:::

**Sınav ipucu:** Sıralama sorularında üslerin EBOB'unu bulmak en hızlı yoldur. EBOB küçükse (ör. 1 ya da 2) tabanları ortak bir sayının kuvvetine çevirmeyi ya da 2¹⁰ ≈ 10³ gibi tahminleri deneyin.

## 7. Birler Basamağı, Bilimsel Gösterim ve Büyüme Modelleri

### Kuvvetlerin birler basamağı

Bir sayının kuvvetlerinin son rakamı yalnız tabanın son rakamına bağlıdır ve döngü izler:

| Son rakam | Döngü | Uzunluk |
|---|---|---|
| 0, 1, 5, 6 | Sabit | 1 |
| 4 | 4, 6 | 2 |
| 9 | 9, 1 | 2 |
| 2 | 2, 4, 8, 6 | 4 |
| 3 | 3, 9, 7, 1 | 4 |
| 7 | 7, 9, 3, 1 | 4 |
| 8 | 8, 4, 2, 6 | 4 |

Üs döngü uzunluğuna bölünür; kalan k ise döngünün k. elemanı alınır, kalan 0 ise son elemanı alınır.

:::ornek Örnek 13 — Toplamın birler basamağı
8²⁰²⁵ + 4²⁰²⁵ toplamının birler basamağındaki rakam kaçtır?

A) 0
B) 2
C) 4
D) 6
E) 8
---
8'in döngüsü 8, 4, 2, 6'dır; 2025'in 4'e bölümünden kalan 1 olduğundan 8²⁰²⁵ 8 ile biter. 4'ün döngüsü 4, 6'dır; tek üslerde 4 ile biter. Toplamın son rakamı 8 + 4 = 12'nin son rakamı olan 2'dir. Doğru cevap **B**.
:::

### Bilimsel gösterim

Bir sayının a · 10ⁿ (1 ≤ a < 10, n tam sayı) biçiminde yazılmasına bilimsel gösterim denir. Çok büyük ve çok küçük büyüklüklerin (gezegen uzaklıkları, hücre boyutları) yazımında kullanılır.

- 3.200.000 = 3,2 · 10⁶
- 0,00045 = 4,5 · 10⁻⁴
- Çarpmada katsayılar çarpılır, üsler toplanır; bölmede katsayılar bölünür, üsler çıkarılır. Sonuçta katsayı 1–10 aralığının dışına çıkarsa üs düzeltilir: 0,6 · 10⁴ = 6 · 10³ ve 24 · 10⁵ = 2,4 · 10⁶.

### Üslü büyüme ve azalma

Belirli aralıklarla ikiye katlanan (bakteri, kâğıt katlama) ya da yarıya inen (radyoaktif bozunma) bir büyüklük için miktar = başlangıç · 2^(geçen süre / aralık) ya da başlangıç · (1/2)^(geçen süre / aralık) yazılır. Bu modellerde artış toplamsal değil çarpımsaldır.

:::ornek Örnek 14 — Bilimsel gösterimle süre hesabı
Bir bilgisayar saniyede 2,5 · 10⁶ işlem yapmaktadır. Bu bilgisayar 4,8 · 10⁹ işlemi kaç dakikada tamamlar?

A) 8
B) 16
C) 32
D) 64
E) 320
---
Süre = 4,8 · 10⁹ / (2,5 · 10⁶) = (4,8/2,5) · 10³ = 1,92 · 10³ = 1.920 saniyedir. Dakikaya çevrilirse 1.920/60 = 32 dakika bulunur. Doğru cevap **C**.

Saniyeyi dakikaya çevirmeyi unutan öğrenci 1.920 gibi seçeneklerde olmayan bir değere ulaşır; 320 seçeneği ise 1.920'yi 60 yerine 6'ya bölen öğrencinin değeridir.
:::

**Sınav ipucu:** Gerçek yaşam bağlamlı üslü sorularda önce birimleri eşitleyin, sonra kaç kez katlanma ya da yarılanma olduğunu bulun. Bilimsel gösterimde cevabı işaretlemeden önce katsayının 1 ile 10 arasında olduğunu denetleyin.

## 8. Özet Tablo

| Kural | İfade |
|---|---|
| Sıfırıncı kuvvet | a⁰ = 1 (a ≠ 0); 0⁰ tanımsız |
| Negatif taban | Çift kuvvet +, tek kuvvet − |
| Parantez | −aⁿ ≠ (−a)ⁿ (n çiftse) |
| Negatif üs | a⁻ⁿ = 1/aⁿ; (a/b)⁻ⁿ = (b/a)ⁿ |
| Çarpma | aᵐ · aⁿ = aᵐ⁺ⁿ |
| Bölme | aᵐ / aⁿ = aᵐ⁻ⁿ |
| Kuvvetin kuvveti | (aᵐ)ⁿ = aᵐⁿ; a^(mⁿ) farklıdır |
| Aynı üs | aⁿ · bⁿ = (ab)ⁿ |
| Eş terimler | k tane aⁿ = k · aⁿ |
| Ortak parantez | aⁿ⁺² + aⁿ = aⁿ(a² + 1) |
| Denklem | Taban eşitle, üs eşitle |
| aⁿ = 1 | n = 0; a = 1; a = −1 ve n çift |
| Sıralama | Üsleri EBOB'a göre eşitle |
| Bilimsel gösterim | a · 10ⁿ, 1 ≤ a < 10 |

:::akilda Akılda kalsın
Üslü sayılarda çarpma ve bölme üslerle, toplama ve çıkarma ortak parantezle yapılır. Negatif üs ters çevirir, işaret değiştirmez; işaret tabandan ve üssün tek-çift durumundan gelir. Denklemde tabanı eşitleyip üsleri parantezle eşitleyin, aⁿ = 1'de üç durumu unutmayın. Sıralamada üsleri EBOB'a göre eşitleyin ve 0 ile 1 arasındaki tabanlarda sıranın ters döndüğünü hatırlayın.
:::

**Sınav ipucu:** Bu tabloyu son tekrarda satır satır kendi örneğinizle sınayın. Özellikle "toplamada üsler toplanmaz" ve "negatif üs işaret değiştirmez" satırları, en çok puan kaybettiren iki yanılgıyı hedefler.

## 9. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **İşlem sorusu:** Negatif taban, negatif üs ve parantez farkını aynı anda sınayan dört işlem.
2. **Ortak tabana çevirme:** 4, 8, 16, 27, 0,25 gibi tabanların aynı asal tabana dönüştürülmesi.
3. **Ortak paranteze alma:** Eş terimli toplamlar ve farklı kuvvetlerin toplamı; çoğu zaman kesir biçiminde.
4. **Değişken türünden yazma:** "3ˣ = a ise 9ˣ⁺¹ = ?" ya da "2ˣ = 5 ve 5ʸ = 8 ise xy = ?" kalıpları.
5. **Üslü denklem:** Tabanları eşitleme, aⁿ = 1 durumları, değişken değiştirme.
6. **Sıralama:** Farklı taban ve üslerin karşılaştırılması; 0 ile 1 arasındaki tabanlar.
7. **Birler basamağı:** Döngü uzunluğu ve kalan ile son rakam.
8. **Bilimsel gösterim ve büyüme:** Bakteri, katlanma, işlem süresi gibi bağlamlı sorular.

### Zaman kazandıran stratejiler

- **Asal tabana indirgeme:** Bütün tabanları 2, 3, 5 veya 10'un kuvvetine çevirin; işlem tek satıra iner.
- **Değer verme:** Seçenekleri ifade olan sorularda x = 0 ya da x = 1 yazarak yanlış seçenekleri hızla eleyin.
- **Ortak kuvvet:** Bilinmeyeni çözmek yerine verilen eşitliği (2³ˣ = 5 gibi) bütünüyle kullanın.
- **Tahmin:** 2¹⁰ ≈ 10³ yaklaşımı, büyüklük karşılaştırmalarında hesap yapmadan sonuç verir.

### Çalışma önerisi

- 2'nin 10'a, 3'ün 6'ya, 5'in 4'e kadar kuvvetlerini ezbere bilin.
- Ortak paranteze alma sorularını bol çözün; TYT'de en sık gelen kalıp budur.
- Bu konuyu bitirdikten sonra Köklü Sayılar konusuna geçin; kökler kesirli üs olarak yazıldığında aynı kurallar geçerlidir. AYT'de üstel ve logaritmik fonksiyonlar bu temel üzerine kurulur.

**Sınav ipucu:** TYT'de üslü sayılar sorusu genellikle bir dakika içinde çözülecek biçimde tasarlanır. Uzun bir hesap yapıyorsanız büyük olasılıkla ortak paranteze almayı ya da ortak tabana çevirmeyi atlamışsınızdır.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın sayılar öğrenme alanındaki üslü ifadeler, üslü ifadelerle işlemler ve bilimsel gösterim içerikleri ile ÖSYM'nin YKS TYT Temel Matematik kapsamı (üslü sayılar) esas alınarak, yerleşik matematik bilgisi doğrultusunda özgün olarak hazırlanmıştır. Aynı içerik KPSS, ALES ve DGS sayısal bölümlerindeki üslü ifade soruları için de geçerlidir. Sınav kapsamları ve soru dağılımları yıldan yıla değişebileceğinden güncel ÖSYM kılavuzu takip edilmelidir. Örnek soruların tamamı özgündür.
:::
