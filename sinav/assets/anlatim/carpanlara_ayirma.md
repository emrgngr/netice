:::bilgi Bu konuda neler öğreneceksiniz?
- Cebirsel ifade, terim, katsayı ve benzer terim kavramları; özdeşlik ile denklem farkı
- Ortak çarpan parantezine alma ve gruplandırarak çarpanlara ayırma
- Temel özdeşlikler: tam kare, iki kare farkı, küp açılımları, iki küp toplamı ve farkı, üç terimin karesi
- Özdeşliklerden türetilen değer bulma bağıntıları (a² + b², a³ + b³, x² + 1/x² gibi)
- x² + bx + c ve ax² + bx + c biçimindeki üç terimlilerin çarpanlarına ayrılması
- Tam kareye tamamlama, terim ekleyip çıkarma ve değişken değiştirme teknikleri
- Özdeşliklerin sayısal hesaplamalarda kullanımı
- Rasyonel ifadeler: tanımsızlık koşulu, sadeleştirme, dört işlem, bileşik kesirler ve rasyonel denklemler
:::

## 1. Temel Kavramlar

### Cebirsel ifade, terim ve katsayı

Harf ve sayıların dört işlem, kuvvet ve kök gibi işlemlerle birleştirilmesiyle oluşan ifadelere **cebirsel ifade** denir: 3x² − 5xy + 7 bir cebirsel ifadedir. Toplama ya da çıkarma işaretleriyle ayrılan parçaların her birine **terim**, terimdeki sayısal çarpana **katsayı**, harf içermeyen terime **sabit terim** denir. Yukarıdaki ifadede terimler 3x², −5xy ve 7; katsayılar 3, −5 ve sabit terim 7'dir.

Harf kısımları ve bu harflerin kuvvetleri aynı olan terimlere **benzer terim** denir. Yalnızca benzer terimler toplanıp çıkarılabilir: 4x²y − x²y = 3x²y; ancak 4x²y ile 4xy² benzer değildir.

### Açılım ve çarpanlara ayırma

Bir çarpımı toplam biçiminde yazmaya **açılım**, bir toplamı çarpım biçiminde yazmaya **çarpanlara ayırma** denir. İki işlem birbirinin tersidir:

- Açılım: (x + 3)(x − 2) → x² + x − 6
- Çarpanlara ayırma: x² + x − 6 → (x + 3)(x − 2)

Çarpanlara ayırmanın önemi üç noktada ortaya çıkar: (1) rasyonel ifadelerde **sadeleştirme** yalnızca çarpanlar arasında yapılabilir; (2) A · B = 0 ise A = 0 ya da B = 0 olduğundan **denklem çözmek** kolaylaşır; (3) 99² ya da 2026² − 2024² gibi **sayısal işlemler** zahmetsizce yapılır.

### Özdeşlik

Değişkenlerin bütün değerleri için doğru olan eşitliklere **özdeşlik** denir. (a + b)² = a² + 2ab + b² bir özdeşliktir; a ve b yerine hangi sayılar yazılırsa yazılsın iki taraf eşit çıkar. Bu konudaki bütün kurallar özdeşliktir ve iki yönde kullanılır: soldan sağa (açılım) ve sağdan sola (çarpanlara ayırma).

## 2. Ortak Çarpan Parantezine Alma ve Gruplandırma

### Ortak çarpan parantezine alma

Bir ifadenin bütün terimlerinde ortak bulunan çarpan, dağılma özelliğinin tersi kullanılarak parantez dışına alınır: **ab + ac = a(b + c).** Ortak çarpan seçilirken katsayıların EBOB'u ve her harfin **en küçük kuvveti** alınır:

- 6x³y − 9x²y² = 3x²y(2x − 3y)
- 4aⁿ⁺² − 4aⁿ = 4aⁿ(a² − 1)
- x(a − b) + y(a − b) = (a − b)(x + y)

İşaret dönüşümü sık kullanılır: **b − a = −(a − b).** Bu nedenle x(a − b) − y(b − a) = x(a − b) + y(a − b) = (a − b)(x + y) olur. Çift kuvvette işaret kaybolur: (b − a)² = (a − b)²; tek kuvvette korunur: (b − a)³ = −(a − b)³.

### Gruplandırma

Bütün terimlerde ortak çarpan yoksa terimler ikişerli (bazen üçlü-birli) gruplara ayrılır; her gruptan ortak çarpan alındıktan sonra ortaya çıkan **ortak parantez** dışarı alınır. Grupların doğru kurulması için önce hangi terimlerin ortak çarpanı olduğuna bakılır; bir gruplama işe yaramazsa terimlerin sırası değiştirilerek yeniden denenir.

:::ornek Örnek 1 — Gruplandırma
x³ − 2x² − 9x + 18

ifadesi aşağıdakilerden hangisine **bölünemez**?

A) x − 2
B) x − 3
C) x + 3
D) x + 2
E) x² − 9
---
**1. adım (grupla):** (x³ − 2x²) + (−9x + 18) = x²(x − 2) − 9(x − 2).

**2. adım (ortak parantez):** (x − 2)(x² − 9).

**3. adım (iki kare farkı):** x² − 9 = (x − 3)(x + 3) olduğundan ifade (x − 2)(x − 3)(x + 3) biçimindedir.

İfade x − 2, x − 3, x + 3 ve bunların çarpımı olan x² − 9'a bölünür; x + 2 bir çarpan değildir.

**Kontrol:** x = −2 yazıldığında −8 − 8 + 18 + 18 = 20 ≠ 0; dolayısıyla x + 2 çarpan olamaz. **Doğru cevap: D.**
:::

## 3. Temel Özdeşlikler

### Özdeşlikler tablosu

| Ad | Özdeşlik |
|---|---|
| Toplamın karesi | (a + b)² = a² + 2ab + b² |
| Farkın karesi | (a − b)² = a² − 2ab + b² |
| İki kare farkı | a² − b² = (a − b)(a + b) |
| Toplamın küpü | (a + b)³ = a³ + 3a²b + 3ab² + b³ |
| Farkın küpü | (a − b)³ = a³ − 3a²b + 3ab² − b³ |
| İki küp toplamı | a³ + b³ = (a + b)(a² − ab + b²) |
| İki küp farkı | a³ − b³ = (a − b)(a² + ab + b²) |
| Üç terimin karesi | (a + b + c)² = a² + b² + c² + 2(ab + ac + bc) |

### Özdeşliklerin gerekçesi

Tam kare özdeşliği, (a + b)(a + b) çarpımının dağılma özelliğiyle açılmasından gelir: a · a + a · b + b · a + b · b = a² + 2ab + b². Geometrik olarak kenarı a + b olan bir kare; a² ve b² alanlı iki kareye ve ab alanlı iki dikdörtgene ayrılır. İki kare farkında ise (a − b)(a + b) açılınca −ab ve +ab terimleri birbirini götürür.

İki küp farkının doğruluğu da açılımla görülür: (a − b)(a² + ab + b²) = a³ + a²b + ab² − a²b − ab² − b³ = a³ − b³.

### Genelleşmiş biçimler

- **İki kare farkının tekrarlı uygulanması:** x⁴ − 16 = (x² − 4)(x² + 4) = (x − 2)(x + 2)(x² + 4). Burada x² + 4 gerçek sayılarda daha fazla ayrılamaz.
- **Kuvvetlerin farkı:** xⁿ − 1 ifadesi her n için x − 1'e bölünür; x⁶ − 1 hem iki kare farkı hem iki küp farkı olarak ayrılabilir: (x³ − 1)(x³ + 1) = (x − 1)(x² + x + 1)(x + 1)(x² − x + 1).
- **Binom açılımı:** (a + b)ⁿ açılımının katsayıları Pascal üçgeninden okunur: n = 4 için 1, 4, 6, 4, 1. Açılımda n + 1 terim vardır; katsayılar toplamı a = b = 1 yazılarak 2ⁿ bulunur.

:::dikkat Sık yapılan hata
- **(a + b)² ≠ a² + b².** Ortadaki 2ab terimi unutulmamalıdır. (x + 3)² = x² + 6x + 9'dur.
- **a² + b² gerçek sayılarda çarpanlarına ayrılmaz** (a ve b sıfırdan farklıyken). x² + 9 ifadesini (x + 3)(x − 3) yazmak yanlıştır; o çarpım x² − 9'dur.
- İki küp toplamında ikinci çarpanın orta terimi **eksidir:** a³ + b³ = (a + b)(a² − ab + b²). İki küp farkında ise artıdır. Bu çarpanlardaki a² ± ab + b² ifadesi tam kare değildir; 2ab değil ab vardır.
- −x² + 9 ifadesini (x − 3)(x + 3) yazmak işaret hatasıdır; doğrusu 9 − x² = (3 − x)(3 + x)'tir.
:::

### Sayısal hesaplamalarda özdeşlikler

Özdeşlikler, büyük sayılarla yapılan işlemleri hızlandırır:

- 99² = (100 − 1)² = 10 000 − 200 + 1 = 9 801
- 103 · 97 = (100 + 3)(100 − 3) = 10 000 − 9 = 9 991
- 2026² − 2024² = (2026 − 2024)(2026 + 2024) = 2 · 4 050 = 8 100
- 15² = 225; genel olarak sonu 5 olan iki basamaklı sayıların karesi: (10a + 5)² = 100a(a + 1) + 25 → 65² = 100 · 6 · 7 + 25 = 4 225.

Kesirli ifadelerde bir sayıyı harfle göstermek de etkilidir: 1001² − 999² gibi bir ifadede x = 1000 alınırsa (x + 1)² − (x − 1)² = 4x = 4 000 bulunur.

:::ornek Örnek 2 — Sayısal uygulama
101² − 99² + 51² − 49²

işleminin sonucu kaçtır?

A) 400
B) 500
C) 600
D) 700
E) 800
---
**1. adım (ilk fark):** 101² − 99² = (101 − 99)(101 + 99) = 2 · 200 = 400.

**2. adım (ikinci fark):** 51² − 49² = (51 − 49)(51 + 49) = 2 · 100 = 200.

**3. adım:** 400 + 200 = 600.

**Kontrol:** 10 201 − 9 801 = 400 ve 2 601 − 2 401 = 200 ✓ **Doğru cevap: C.**
:::

## 4. Özdeşliklerden Türetilen Değer Bulma Bağıntıları

Sınavlarda a ve b ayrı ayrı bulunmadan, yalnızca **a + b** ve **ab** (ya da a − b) bilgisiyle başka ifadelerin değeri istenir. Bunun için özdeşlikler yeniden düzenlenir:

| İstenen | Bağıntı |
|---|---|
| a² + b² | (a + b)² − 2ab ya da (a − b)² + 2ab |
| (a − b)² | (a + b)² − 4ab |
| a³ + b³ | (a + b)³ − 3ab(a + b) |
| a³ − b³ | (a − b)³ + 3ab(a − b) |
| x² + 1/x² | (x + 1/x)² − 2 ya da (x − 1/x)² + 2 |
| x³ + 1/x³ | (x + 1/x)³ − 3(x + 1/x) |
| a² + b² + c² | (a + b + c)² − 2(ab + ac + bc) |

x + 1/x türündeki ifadelerde x · (1/x) = 1 olduğundan "ab" yerine 1 yazılır. Bu yüzden x + 1/x = k ise x² + 1/x² = k² − 2 olur.

:::ornek Örnek 3 — Toplam ve çarpımdan küpler toplamı
a + b = 7 ve a · b = 10

olduğuna göre a³ + b³ toplamı kaçtır?

A) 97
B) 113
C) 133
D) 153
E) 343
---
**1. yol (bağıntı):** a³ + b³ = (a + b)³ − 3ab(a + b) = 343 − 3 · 10 · 7 = 343 − 210 = 133.

**2. yol (çarpanlar):** a³ + b³ = (a + b)(a² − ab + b²). Önce a² + b² = 49 − 20 = 29; sonra a² − ab + b² = 29 − 10 = 19. Sonuç 7 · 19 = 133.

**Kontrol:** Toplamı 7, çarpımı 10 olan sayılar 5 ve 2'dir: 125 + 8 = 133 ✓

(a + b)³ = 343 değerini doğrudan cevap sanan öğrenci yanılır. **Doğru cevap: C.**
:::

:::ornek Örnek 4 — x ile 1/x
x − 1/x = 3

olduğuna göre x⁴ + 1/x⁴ ifadesinin değeri kaçtır?

A) 109
B) 115
C) 117
D) 119
E) 121
---
**1. adım (kare al):** (x − 1/x)² = x² − 2 + 1/x² = 9 → x² + 1/x² = 11.

**2. adım (bir kez daha kare al):** (x² + 1/x²)² = x⁴ + 2 + 1/x⁴ = 121 → x⁴ + 1/x⁴ = 119.

İlk adımda farkın karesinde **−2** geldiğine, bu yüzden 9'a 2 eklendiğine dikkat edin. 9 − 2 = 7 alan öğrenci 49 − 2 = 47'ye ulaşır; ikinci adımda 2'yi çıkarmayı unutan ise 121'i seçer. **Doğru cevap: D.**
:::

:::ornek Örnek 5 — Eşlenik sayılar
a = √5 + 2 ve b = √5 − 2

olduğuna göre a² + b² toplamı kaçtır?

A) 14
B) 16
C) 18
D) 20
E) 22
---
**1. adım (toplam ve çarpım):** a + b = 2√5; a · b = (√5)² − 2² = 5 − 4 = 1.

**2. adım (bağıntı):** a² + b² = (a + b)² − 2ab = 20 − 2 = 18.

**Kontrol (doğrudan):** a² = 5 + 4√5 + 4 = 9 + 4√5; b² = 9 − 4√5; toplam 18 ✓ **Doğru cevap: C.**
:::

## 5. Üç Terimli İfadelerin Çarpanlara Ayrılması

### x² + bx + c biçimi

x² + bx + c ifadesi, **çarpımı c, toplamı b** olan iki sayı m ve n bulunarak (x + m)(x + n) biçiminde yazılır. Gerekçe: (x + m)(x + n) = x² + (m + n)x + mn.

İşaret ipuçları sayı aramayı hızlandırır:

| c'nin işareti | b'nin işareti | m ve n |
|---|---|---|
| Pozitif | Pozitif | İkisi de pozitif |
| Pozitif | Negatif | İkisi de negatif |
| Negatif | Herhangi | Zıt işaretli; mutlak değerce büyüğü b'nin işaretini taşır |

Örnekler: x² + 7x + 12 = (x + 3)(x + 4); x² − 9x + 20 = (x − 4)(x − 5); x² − x − 12 = (x − 4)(x + 3); x² + 2x − 15 = (x + 5)(x − 3).

İki değişkenli biçimde de aynı yol izlenir: x² − 5xy + 6y² = (x − 2y)(x − 3y).

:::ornek Örnek 6 — Ortak çarpan bulma
x² − 5x − 14 ve x² − 49

ifadelerinin ortak çarpanı aşağıdakilerden hangisidir?

A) x − 7
B) x + 7
C) x + 2
D) x − 2
E) x + 14
---
**1. adım:** Çarpımı −14, toplamı −5 olan sayılar −7 ve 2'dir: x² − 5x − 14 = (x − 7)(x + 2).

**2. adım:** x² − 49 = (x − 7)(x + 7).

**3. adım:** Ortak çarpan x − 7'dir.

**Kontrol:** x = 7 iki ifadeyi de sıfır yapar: 49 − 35 − 14 = 0 ve 49 − 49 = 0 ✓ **Doğru cevap: A.**
:::

### ax² + bx + c biçimi (a ≠ 1)

Başkatsayı 1'den farklıysa iki yöntem kullanılır:

**Çapraz (makas) yöntemi:** a, iki çarpana (p · r) ve c, iki çarpana (q · s) ayrılır; çapraz çarpımların toplamı ps + qr = b olacak biçimde denenir. Sonuç (px + q)(rx + s) olur.

**ac yöntemi (terimi bölme):** Çarpımı a · c, toplamı b olan iki sayı bulunur; orta terim bu iki sayıya göre ikiye bölünür ve gruplandırma yapılır. Örneğin 6x² − x − 2 için a · c = −12; çarpımı −12, toplamı −1 olan sayılar −4 ve 3'tür:

6x² − 4x + 3x − 2 = 2x(3x − 2) + 1(3x − 2) = (3x − 2)(2x + 1).

Başkatsayı negatifse önce −1 parantezine alınır: −2x² + 5x + 3 = −(2x² − 5x − 3) = −(2x + 1)(x − 3).

:::ornek Örnek 7 — Başkatsayısı 1'den farklı üç terimli
6x² − x − 2 = (ax + b)(cx + d)

eşitliğinde a, b, c, d tam sayılar ve a < c pozitiftir. Buna göre a + b + c + d toplamı kaçtır?

A) 2
B) 3
C) 4
D) 5
E) 6
---
**1. adım (çarpanlara ayır):** Yukarıdaki ac yöntemiyle 6x² − x − 2 = (2x + 1)(3x − 2).

**2. adım (eşleştir):** a < c olduğundan a = 2, b = 1, c = 3, d = −2.

**3. adım:** 2 + 1 + 3 + (−2) = 4.

**Kontrol (açılım):** (2x + 1)(3x − 2) = 6x² − 4x + 3x − 2 = 6x² − x − 2 ✓ **Doğru cevap: C.**
:::

### Çarpanlar ile kökler arasındaki bağ

Bir ifade (x − r) çarpanını içeriyorsa x = r yazıldığında ifade sıfır olur; tersine, x = r ifadeyi sıfır yapıyorsa (x − r) bir çarpandır. Bu bilgi hem çarpanı tahmin etmede hem de seçenekleri test etmede kullanılır. Örneğin x³ − 7x + 6 ifadesinde x = 1 yazınca 1 − 7 + 6 = 0 çıktığından x − 1 bir çarpandır; bölme yapılınca ifade (x − 1)(x² + x − 6) = (x − 1)(x − 2)(x + 3) biçiminde ayrılır.

## 6. İleri Teknikler

### Tam kareye tamamlama

x² + bx ifadesine (b/2)² eklenip çıkarılarak tam kare elde edilir:

**x² + bx + c = (x + b/2)² + c − (b/2)²**

Örneğin x² − 6x + 11 = (x − 3)² + 2. Kare ifade en az 0 olduğundan bu ifadenin **en küçük değeri 2'dir** ve x = 3'te alınır. Tam kareye tamamlama, en küçük/en büyük değer sorularının yanı sıra "kareler toplamı sıfır" sorularında da kullanılır: gerçek sayılar için A² + B² = 0 ise A = 0 ve B = 0'dır.

:::ornek Örnek 8 — Kareler toplamı sıfır
x ve y gerçek sayılardır.

x² + y² − 6x + 4y + 13 = 0

olduğuna göre x · y çarpımı kaçtır?

A) −6
B) −5
C) 1
D) 5
E) 6
---
**1. adım (13'ü böl):** 13 = 9 + 4 olarak yazılır ve terimler gruplanır: (x² − 6x + 9) + (y² + 4y + 4) = 0.

**2. adım (tam kare):** (x − 3)² + (y + 2)² = 0.

**3. adım (yorum):** Negatif olmayan iki sayının toplamı 0 ise ikisi de 0'dır: x = 3, y = −2.

**4. adım:** x · y = −6.

**Kontrol:** 9 + 4 − 18 − 8 + 13 = 0 ✓ **Doğru cevap: A.**
:::

### Terim ekleyip çıkarma

Bazı ifadeler doğrudan bir kalıba uymaz; uygun bir terim eklenip aynı terim çıkarılarak iki kare farkı elde edilir:

- x⁴ + 4 = (x⁴ + 4x² + 4) − 4x² = (x² + 2)² − (2x)² = (x² − 2x + 2)(x² + 2x + 2)
- x⁴ + x² + 1 = (x⁴ + 2x² + 1) − x² = (x² + 1)² − x² = (x² − x + 1)(x² + x + 1)

:::ornek Örnek 9 — Terim ekleyip çıkarma
x⁴ + x² + 1

ifadesinin çarpanlarından biri aşağıdakilerden hangisidir?

A) x² + 1
B) x² − x + 1
C) x² + 2x + 1
D) x² − 1
E) x² + x − 1
---
**1. adım (tam kare oluştur):** x⁴ + x² + 1 = x⁴ + 2x² + 1 − x² = (x² + 1)² − x².

**2. adım (iki kare farkı):** (x² + 1 − x)(x² + 1 + x) = (x² − x + 1)(x² + x + 1).

**Kontrol (x = 2):** 16 + 4 + 1 = 21; (4 − 2 + 1)(4 + 2 + 1) = 3 · 7 = 21 ✓ Çeldiricilerin hiçbiri çarpan olamaz: örneğin x² − 1 çarpan olsaydı x = 1 ifadeyi sıfır yapardı, oysa 1 + 1 + 1 = 3'tür. x² + 1 de çarpan değildir, çünkü ifade (x² + 1)² − x² biçimindedir ve x² + 1'e tam bölünmez. **Doğru cevap: B.**
:::

### Değişken değiştirme

Bir ifadede aynı alt ifade tekrar ediyorsa o alt ifade yeni bir harfle gösterilir, ifade çarpanlarına ayrılır, sonra eski hâline dönülür. Örneğin x⁴ − 5x² + 4 ifadesinde t = x² alınırsa t² − 5t + 4 = (t − 1)(t − 4) = (x² − 1)(x² − 4) = (x − 1)(x + 1)(x − 2)(x + 2) bulunur.

:::ornek Örnek 10 — Değişken değiştirme
(x² + 3x)² − 2(x² + 3x) − 8

ifadesinin çarpanlarından biri **değildir?**

A) x + 4
B) x − 1
C) x + 1
D) x + 2
E) x − 2
---
**1. adım (t = x² + 3x):** t² − 2t − 8 = (t − 4)(t + 2).

**2. adım (geri dön):** (x² + 3x − 4)(x² + 3x + 2).

**3. adım (her birini ayır):** x² + 3x − 4 = (x + 4)(x − 1); x² + 3x + 2 = (x + 1)(x + 2).

İfade (x + 4)(x − 1)(x + 1)(x + 2) biçimindedir; x − 2 çarpan değildir.

**Kontrol (x = 2):** t = 10; 100 − 20 − 8 = 72 ≠ 0 ✓ **Doğru cevap: E.**
:::

## 7. Rasyonel İfadeler

### Tanım ve tanımsızlık koşulu

P(x) ve Q(x) polinomlar ve Q(x) sıfır polinomu olmamak üzere **P(x)/Q(x)** biçimindeki ifadelere **rasyonel ifade** denir. Rasyonel ifade, paydayı sıfır yapan değerlerde **tanımsızdır.** Örneğin (x + 1)/(x² − 4) ifadesi x = 2 ve x = −2 için tanımsızdır.

Tanımsızlık koşulu **sadeleştirmeden önce** belirlenir. (x² − 4)/(x − 2) ifadesi sadeleşince x + 2 olur; fakat ilk ifade x = 2'de tanımsız olduğundan bu eşitlik yalnızca x ≠ 2 için geçerlidir.

Rasyonel ifadenin **sıfır** olması için pay sıfır, payda sıfırdan farklı olmalıdır. (x² − 9)/(x − 3) = 0 denkleminde pay x = 3 ve x = −3 için sıfırdır; x = 3 paydayı da sıfırladığından tek çözüm x = −3'tür.

### Sadeleştirme

Sadeleştirme yalnızca **çarpanlar** arasında yapılır. Bu yüzden pay ve payda önce tamamen çarpanlarına ayrılır, sonra ortak çarpanlar sadeleştirilir. (x + 6)/(x + 3) ifadesinde x'ler ya da 6 ile 3 sadeleştirilemez; çünkü x ve 3 bir toplamın terimleridir, çarpanı değildir.

Zıt çarpanlar −1 verir: (a − b)/(b − a) = −1 (a ≠ b).

### Çarpma ve bölme

- **Çarpma:** Paylar ve paydalar çarpılır; ama önce her şey çarpanlarına ayrılıp çapraz sadeleştirmeler yapılır.
- **Bölme:** Birinci ifade, ikincinin **ters çevrilmişiyle** çarpılır. Ters çevrilen ifadenin payının da sıfır olmaması gerekir; bu da yeni bir tanımsızlık koşulu getirir.

:::ornek Örnek 11 — Çarpma ve sadeleştirme
(x² − 9)/(x² + x − 6) · (x² − 4x + 4)/(x² − 5x + 6)

ifadesinin en sade biçimi aşağıdakilerden hangisidir?

A) 1/(x − 2)
B) 1
C) x − 2
D) (x + 3)/(x − 2)
E) x − 3
---
**1. adım (çarpanlara ayır):**
- x² − 9 = (x − 3)(x + 3)
- x² + x − 6 = (x + 3)(x − 2)
- x² − 4x + 4 = (x − 2)²
- x² − 5x + 6 = (x − 2)(x − 3)

**2. adım (yaz ve sadeleştir):** [(x − 3)(x + 3) · (x − 2)²] / [(x + 3)(x − 2) · (x − 2)(x − 3)]. Paydaki (x − 3), (x + 3) ve (x − 2)² paydadaki çarpanların tamamıyla sadeleşir; sonuç **1**'dir (x ≠ −3, 2, 3 için).

**Kontrol (x = 4):** (7/14) · (4/2) = (1/2) · 2 = 1 ✓ **Doğru cevap: B.**
:::

### Toplama ve çıkarma

Paydalar çarpanlarına ayrılır, **paydaların EKOK'u** ortak payda olarak alınır, her kesir genişletilir ve paylar toplanır. Son adımda sonuç yeniden sadeleştirilmeye çalışılır.

:::ornek Örnek 12 — Rasyonel ifadelerde çıkarma
1/(x − 1) − 2/(x² − 1)

ifadesinin en sade biçimi aşağıdakilerden hangisidir?

A) 1/(x + 1)
B) 1/(x − 1)
C) −1/(x + 1)
D) (x − 3)/(x² − 1)
E) 2/(x + 1)
---
**1. adım (ortak payda):** x² − 1 = (x − 1)(x + 1) olduğundan ortak payda (x − 1)(x + 1)'dir. Birinci kesir (x + 1) ile genişletilir.

**2. adım (paylar):** [(x + 1) − 2] / [(x − 1)(x + 1)] = (x − 1) / [(x − 1)(x + 1)].

**3. adım (sadeleştir):** 1/(x + 1).

Payı "x + 1 − 2" yerine "x − 1 − 2" yazan öğrenci (x − 3)/(x² − 1) seçeneğine ulaşır. **Kontrol (x = 2):** 1 − 2/3 = 1/3 ve 1/(2 + 1) = 1/3 ✓ **Doğru cevap: A.**
:::

### Bileşik (katlı) kesirler

Pay ya da paydasında kesir bulunan ifadelerde iki yol vardır: (1) pay ve payda ayrı ayrı tek kesre çevrilir, sonra bölme yapılır; (2) bütün ifade, içteki paydaların EKOK'u ile genişletilir. İkinci yol çoğunlukla daha hızlıdır.

Örneğin (x − 4/x) / (1 + 2/x) ifadesinde pay ve payda x ile çarpılırsa (x² − 4)/(x + 2) = (x − 2)(x + 2)/(x + 2) = **x − 2** bulunur (x ≠ 0, x ≠ −2).

### Rasyonel denklemler

Paydasında bilinmeyen bulunan denklemlerde (1) tanımsızlık koşulu yazılır, (2) her şey çarpanlarına ayrılır, (3) paydalar yok edilir, (4) bulunan kökler koşulla karşılaştırılır. Denklemi bir çarpana **bölmek**, o çarpanı sıfır yapan kökü kaybettirebilir; bunun yerine her şeyi bir tarafa toplayıp ortak çarpan parantezine almak güvenlidir.

:::ornek Örnek 13 — Rasyonel denklem
(x² − 5x + 6)/(x − 2) = x² − 9

denklemini sağlayan x değerlerinin toplamı kaçtır?

A) −2
B) −1
C) 1
D) 3
E) 5
---
**1. adım (koşul):** x ≠ 2.

**2. adım (sadeleştir):** x² − 5x + 6 = (x − 2)(x − 3) olduğundan sol taraf x − 3 olur.

**3. adım (bölmeden çöz):** x − 3 = (x − 3)(x + 3) → (x − 3)(x + 3) − (x − 3) = 0 → (x − 3)(x + 2) = 0.

**4. adım (kökler):** x = 3 ya da x = −2. İkisi de x ≠ 2 koşulunu sağlar. Toplam 3 + (−2) = 1.

İki tarafı x − 3'e bölen öğrenci 1 = x + 3 → x = −2 bulur ve x = 3 kökünü kaybeder (−2 seçeneği). **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata
- Toplam içindeki terimleri sadeleştirmek: (x + 6)/6 ≠ x + 1, (x² + 4)/(x + 2) ≠ x + 2.
- Sadeleştirme sonrasında tanımsızlık koşulunu unutmak. Sadeleşen çarpanı sıfır yapan değer, sonuç ifadede görünmese bile tanım kümesi dışındadır.
- Bölme işleminde ikinci kesri ters çevirmeyi unutmak ya da birinci kesri ters çevirmek.
- Kesrin önündeki eksiyi payın tamamına dağıtmamak: a − (b − c)/d = (ad − b + c)/d.
:::

## 8. Özet Tablo

| Teknik / Kural | Ne zaman kullanılır? | Örnek |
|---|---|---|
| Ortak çarpan | Her terimde ortak çarpan var | 6x³ − 9x² = 3x²(2x − 3) |
| Gruplandırma | Dört terim, ikişerli ortak çarpan | x³ − 2x² − 9x + 18 = (x − 2)(x² − 9) |
| İki kare farkı | a² − b² | x² − 25 = (x − 5)(x + 5) |
| Tam kare | a² ± 2ab + b² | x² − 10x + 25 = (x − 5)² |
| Küp toplamı / farkı | a³ ± b³ | x³ − 8 = (x − 2)(x² + 2x + 4) |
| x² + bx + c | Toplamı b, çarpımı c | x² − x − 12 = (x − 4)(x + 3) |
| ax² + bx + c | Çapraz ya da ac yöntemi | 6x² − x − 2 = (2x + 1)(3x − 2) |
| Tam kareye tamamlama | En küçük değer, kareler toplamı | x² − 6x + 11 = (x − 3)² + 2 |
| Terim ekle-çıkar | x⁴ + 4, x⁴ + x² + 1 | (x² + 1)² − x² |
| Değişken değiştirme | Tekrar eden alt ifade | t = x² |
| a² + b² | (a + b)² − 2ab | a + b = 7, ab = 10 → 29 |
| x² + 1/x² | (x ± 1/x)² ∓ 2 | x + 1/x = 3 → 7 |
| Rasyonel ifade | Önce tanımsızlık, sonra çarpanlar | (x² − 4)/(x − 2) = x + 2, x ≠ 2 |

:::akilda Akılda kalsın
Çarpanlara ayırmada sıra şöyledir: **önce ortak çarpan, sonra özdeşlik kalıbı, sonra üç terimli, en sonda gruplandırma veya özel teknik.** Her adımdan sonra çıkan çarpanlar yeniden incelenir; x² − 9 gibi bir çarpan hâlâ ayrılabiliyorsa ayrılır. a² + b² gerçek sayılarda ayrılmaz; (a + b)² açılımında 2ab unutulmaz. Rasyonel ifadelerde altın kural: **tanımsızlık koşulunu en başta yaz, yalnızca çarpanları sadeleştir.** Bir çarpanı sıfır yapan değeri denklemde iki tarafı bölerek kaybetme; her şeyi bir tarafa alıp ortak paranteze al.
:::

## 9. Sınava Hazırlık: Soru Tipleri ve Çözüm Stratejileri

### En sık karşılaşılan soru tipleri

1. **"Hangisi çarpanıdır / çarpanı değildir?":** İfadeyi tamamen çarpanlarına ayırın ya da seçenekteki çarpanı sıfır yapan değeri ifadede yerine koyun; sonuç sıfır değilse o seçenek çarpan değildir.
2. **Sadeleştirme soruları:** Pay ve paydayı ayrı ayrı çarpanlarına ayırın; çarpma-bölme içeren uzun ifadelerde hepsini tek kesir gibi yazıp çapraz sadeleştirin.
3. **Değer bulma (a + b, ab verilmiş):** Türetilmiş bağıntılar tablosunu kullanın; a ve b'yi tek tek bulmaya çalışmayın, çünkü çoğu zaman irrasyoneldirler.
4. **x ± 1/x soruları:** Kare almada ortaya çıkan ±2 terimine dikkat edin.
5. **Sayısal hesaplama:** 2026² − 2024², 999 · 1001 gibi işlemleri özdeşlikle yapın; uzun çarpmaya girmeyin.
6. **Tam kareye tamamlama:** "En küçük değer" ve "kareler toplamı sıfır" sorularında sabit terimi uygun biçimde bölün.
7. **Rasyonel denklem:** Koşulu yazın, çarpanlara ayırın, kökleri kontrol edin.

### Zaman kazandıran stratejiler

- **Değer vererek test:** Sadeleştirme sorularında tanımlı bir değer (x = 3, x = 4 gibi) seçip soru ifadesini ve seçenekleri hesaplayın. Paydayı sıfır yapan ya da 0, 1 gibi birçok seçeneği aynı anda doğrulayabilecek değerlerden kaçının.
- **Açılımla doğrulama:** Bulduğunuz çarpanları zihinden açarak orta terimi kontrol edin; bu, işaret hatalarını hemen yakalar.
- **Kök testi:** "x − r çarpan mı?" sorusu, "x = r ifadeyi sıfır yapıyor mu?" sorusuna dönüşür.

### Çalışma önerisi

- Özdeşlikler tablosunu iki yönde (açılım ve çarpanlara ayırma) yazarak çalışın; 1'den 25'e kadar sayıların karelerini ve 1'den 10'a kadar küplerini hazır bilin.
- Bu konu, "Denklemler, Eşitsizlikler ve Mutlak Değer" konusundaki denklem çözme becerisiyle birlikte ikinci dereceden denklemlerin ve fonksiyonların temelidir; üslü ifadelerdeki ortak paranteze alma tekniğiyle de doğrudan bağlantılıdır.
- Hap kartlarla bağıntıları tekrar edin, ardından karışık sadeleştirme sorularıyla hız kazanın.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın sayılar ve cebir öğrenme alanında yer alan cebirsel ifadeler, özdeşlikler, çarpanlara ayırma ve rasyonel ifadelerle ilgili kazanımları ile ÖSYM'nin TYT Temel Matematik ve KPSS Genel Yetenek (matematik) kapsamı esas alınarak, yerleşik matematik bilgisi doğrultusunda özgün olarak hazırlanmıştır. Program ve sınav kapsamları zaman içinde güncellenebileceğinden güncel kılavuzlar takip edilmelidir. Örnek soruların tamamı özgündür; her sonuç açılım, değer verme ya da ikinci bir yöntemle kontrol edilmiştir.
:::
