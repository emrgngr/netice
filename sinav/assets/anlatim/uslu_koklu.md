:::bilgi Bu konuda neler öğreneceksiniz?
- Üslü ifadenin tanımı; sıfırıncı kuvvet, negatif kuvvet ve özel tabanlar (0, 1, −1)
- Negatif tabanlı ifadelerde işaret: −aⁿ ile (−a)ⁿ farkı
- Üs alma kuralları (çarpma, bölme, kuvvetin kuvveti) ve gerekçeleri
- Üslü ifadelerle toplama-çıkarma: ortak paranteze alma
- Üslü denklemler ve aᶠ⁽ˣ⁾ = 1 türündeki özel durumlar
- Üslü sayılarda sıralama, bilimsel gösterim ve basamak sayısı bulma
- Köklü ifadenin tanımı, √(a²) = |a| kuralı, kök dışına çıkarma ve kök içine alma
- Köklü ifadelerle dört işlem, rasyonel üs, paydayı rasyonel yapma (eşlenik), iç içe kökler ve köklü sayılarda sıralama
:::

## 1. Üslü İfadenin Tanımı

a bir gerçek sayı ve n bir pozitif tam sayı olmak üzere, n tane a'nın çarpımına **a'nın n. kuvveti** denir:

**aⁿ = a · a · … · a (n tane)**

Burada a'ya **taban**, n'ye **üs** (kuvvet) denir. Örneğin 2⁵ = 2 · 2 · 2 · 2 · 2 = 32.

Sık kullanılan kuvvetleri bilmek, sınavlarda ciddi zaman kazandırır:

| Taban | Kuvvetler |
|---|---|
| 2 | 2, 4, 8, 16, 32, 64, 128, 256, 512, 1 024 |
| 3 | 3, 9, 27, 81, 243, 729 |
| 4 | 4, 16, 64, 256, 1 024 |
| 5 | 5, 25, 125, 625, 3 125 |
| 6 | 6, 36, 216, 1 296 |
| 7 | 7, 49, 343, 2 401 |

### Sıfırıncı kuvvet

**a ≠ 0 olmak üzere a⁰ = 1'dir.** Gerekçe: aⁿ / aⁿ = 1'dir; aynı zamanda bölme kuralına göre aⁿ / aⁿ = aⁿ⁻ⁿ = a⁰'dır. Kuralların tutarlı kalması için a⁰ = 1 olmalıdır. **0⁰ ifadesi tanımsızdır** (bu gerekçe 0'a bölme içerdiğinden 0 tabanı için kullanılamaz).

### Negatif kuvvet

**a ≠ 0 olmak üzere a⁻ⁿ = 1/aⁿ'dir.** Negatif üs, sayının çarpmaya göre tersini almak anlamına gelir. Gerekçe: aⁿ · a⁻ⁿ = a⁰ = 1 olmalıdır; bu da a⁻ⁿ'nin aⁿ'nin tersi olduğunu gösterir.

- 5⁻² = 1/25 = 0,04
- (2/3)⁻² = (3/2)² = 9/4
- 10⁻³ = 1/1 000 = 0,001

Negatif üs, sayıyı **negatif yapmaz**; yalnızca ters çevirir. 2⁻³ pozitif bir sayıdır (1/8).

### Özel tabanlar

- **1ⁿ = 1** (her n için)
- **0ⁿ = 0** (n pozitif ise); 0'ın negatif kuvveti tanımsızdır (1/0 olur).
- **(−1)ⁿ:** n çift ise 1, n tek ise −1. Örneğin (−1)¹⁰⁰ = 1, (−1)²⁰²⁵ = −1.

## 2. Negatif Sayıların Kuvvetleri ve İşaret

- Negatif bir sayının **çift** kuvveti **pozitiftir**: (−2)⁴ = 16.
- Negatif bir sayının **tek** kuvveti **negatiftir**: (−2)³ = −8.
- Pozitif bir sayının her kuvveti pozitiftir.
- Sıfırdan farklı her sayının çift kuvveti pozitiftir; bu yüzden x² ≥ 0'dır.

### −aⁿ ile (−a)ⁿ arasındaki fark

**−aⁿ** ifadesinde üs yalnızca a'ya aittir; işlem −(aⁿ) biçiminde yapılır. **(−a)ⁿ** ifadesinde ise parantezin tamamının kuvveti alınır.

| İfade | Hesap | Sonuç |
|---|---|---|
| −2⁴ | −(2 · 2 · 2 · 2) | −16 |
| (−2)⁴ | (−2)(−2)(−2)(−2) | 16 |
| −2³ | −(2 · 2 · 2) | −8 |
| (−2)³ | (−2)(−2)(−2) | −8 |

Tek kuvvetlerde iki ifade eşit, çift kuvvetlerde ise birbirinin ters işaretlisidir.

:::ornek Örnek 1 — İşaret ve özel tabanlar
−2⁴ + (−2)⁴ − (−1)¹⁰¹ + 3⁰ − (−3)²

işleminin sonucu kaçtır?

A) −9
B) −7
C) 7
D) 9
E) 25
---
**1. adım (her terimi ayrı hesapla):**
- −2⁴ = −16
- (−2)⁴ = 16
- (−1)¹⁰¹ = −1 (tek kuvvet) → −(−1) = +1
- 3⁰ = 1
- (−3)² = 9 → −9

**2. adım (topla):** −16 + 16 + 1 + 1 − 9 = −7.

**Kontrol:** −2⁴'ü yanlışlıkla 16 alan öğrenci 16 + 16 + 1 + 1 − 9 = 25 bulur (E seçeneği). **Doğru cevap: B.**
:::

## 3. Üs Alma Kuralları

Aşağıdaki kurallar a, b ≠ 0 ve m, n tam sayılar için geçerlidir. Her kural, kuvvetin "tekrarlı çarpma" tanımından doğrudan çıkar.

| Kural | Formül | Örnek |
|---|---|---|
| Tabanları aynı, çarpma | aᵐ · aⁿ = aᵐ⁺ⁿ | 2⁵ · 2³ = 2⁸ = 256 |
| Tabanları aynı, bölme | aᵐ / aⁿ = aᵐ⁻ⁿ | 3⁷ / 3⁴ = 3³ = 27 |
| Kuvvetin kuvveti | (aᵐ)ⁿ = aᵐ·ⁿ | (3²)³ = 3⁶ = 729 |
| Üsleri aynı, çarpma | aⁿ · bⁿ = (a · b)ⁿ | 2⁴ · 5⁴ = 10⁴ |
| Üsleri aynı, bölme | aⁿ / bⁿ = (a/b)ⁿ | 6³ / 2³ = 3³ = 27 |
| Kesrin negatif kuvveti | (a/b)⁻ⁿ = (b/a)ⁿ | (2/5)⁻² = 25/4 |

**Gerekçeler:** aᵐ · aⁿ ifadesinde önce m tane, sonra n tane a çarpılır; toplam m + n tane a vardır. (aᵐ)ⁿ ifadesinde n tane aᵐ çarpılır; her birinde m tane a bulunduğundan toplam m · n tane a vardır. aⁿ · bⁿ ifadesinde ise a ve b'ler ikişer ikişer eşleştirilerek n tane (a · b) elde edilir.

### Tabanı eşitleme

Farklı tabanlar çoğu zaman **aynı asal tabana** dönüştürülerek kurallar uygulanabilir hâle getirilir: 4 = 2², 8 = 2³, 16 = 2⁴, 9 = 3², 27 = 3³, 0,25 = 2⁻², 0,125 = 2⁻³.

### Kuvvetin kuvveti ile kuvvet kulesi farkı

(aᵐ)ⁿ = aᵐ·ⁿ'dir; fakat a^(mⁿ) ifadesinde önce üs hesaplanır. Örneğin (2³)² = 2⁶ = 64, ama 2^(3²) = 2⁹ = 512. Parantez yoksa kuvvet kulesi **yukarıdan aşağıya** hesaplanır.

:::ornek Örnek 2 — Tabanı eşitleyerek sadeleştirme
(8³ · 4⁻²) / 16

işleminin sonucu kaçtır?

A) 1/2
B) 1
C) 2
D) 4
E) 8
---
**1. adım (tabanı 2 yap):** 8³ = (2³)³ = 2⁹; 4⁻² = (2²)⁻² = 2⁻⁴; 16 = 2⁴.

**2. adım (pay):** 2⁹ · 2⁻⁴ = 2⁹⁺⁽⁻⁴⁾ = 2⁵.

**3. adım (bölme):** 2⁵ / 2⁴ = 2¹ = 2.

**Kontrol (doğrudan):** 8³ = 512; 4⁻² = 1/16; 512/16 = 32; 32/16 = 2 ✓. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata
Üs kuralları **toplama ve çıkarmada geçerli değildir.** 2³ + 2⁴ ≠ 2⁷ (gerçek sonuç 8 + 16 = 24, 2⁷ = 128). Benzer biçimde (a + b)² ≠ a² + b²'dir; doğrusu (a + b)² = a² + 2ab + b²'dir. Ayrıca aᵐ · bⁿ ifadesi tabanlar ve üsler farklıysa birleştirilemez. Çarpma-bölme kurallarını toplamaya taşımak, bu konudaki en sık hatadır.
:::

## 4. Üslü İfadelerle Toplama ve Çıkarma

Aynı tabanlı üslü ifadeler toplanırken ya da çıkarılırken **en küçük kuvvet ortak paranteze alınır**:

- 3ⁿ + 3ⁿ + 3ⁿ = 3 · 3ⁿ = **3ⁿ⁺¹**
- 2ⁿ + 2ⁿ = 2 · 2ⁿ = **2ⁿ⁺¹**
- 5ⁿ⁺² − 5ⁿ = 5ⁿ(5² − 1) = 24 · 5ⁿ
- 2ⁿ⁺³ + 2ⁿ⁺¹ = 2ⁿ⁺¹(2² + 1) = 5 · 2ⁿ⁺¹

Genel kural: **k tane aⁿ'nin toplamı k · aⁿ'dir.** k, a'nın bir kuvvetiyse sonuç tek bir kuvvet olarak yazılabilir: 4 tane 2¹⁰'un toplamı 4 · 2¹⁰ = 2² · 2¹⁰ = 2¹²'dir.

:::ornek Örnek 3 — Ortak paranteze alma
(3ˣ⁺² − 3ˣ) / (3ˣ⁺¹ + 3ˣ)

ifadesinin değeri kaçtır?

A) 1/2
B) 1
C) 2
D) 3
E) 3ˣ
---
**1. adım (pay):** 3ˣ⁺² − 3ˣ = 3ˣ(3² − 1) = 3ˣ · 8.

**2. adım (payda):** 3ˣ⁺¹ + 3ˣ = 3ˣ(3 + 1) = 3ˣ · 4.

**3. adım (sadeleştirme):** (8 · 3ˣ) / (4 · 3ˣ) = 2. 3ˣ hiçbir zaman 0 olmadığından sadeleştirme geçerlidir.

**Kontrol (x = 0):** (9 − 1)/(3 + 1) = 8/4 = 2 ✓. x = 1 için (27 − 3)/(9 + 3) = 24/12 = 2 ✓. Sonuç x'e bağlı değildir. **Doğru cevap: C.**
:::

## 5. Üslü Denklemler

### Tabanları eşitleme

a > 0 ve a ≠ 1 olmak üzere **aˣ = aʸ ise x = y**'dir. Denklemin iki yanı aynı tabana dönüştürülür ve üsler eşitlenir.

Örneğin 2ˣ = 32 → 2ˣ = 2⁵ → x = 5. 9ˣ = 27 → 3²ˣ = 3³ → 2x = 3 → x = 3/2.

### Üsleri eşitleme

**aⁿ = bⁿ** (n ≠ 0) eşitliğinde: n **tek** ise a = b; n **çift** ise a = b ya da a = −b'dir. Örneğin x² = 3² ise x = 3 ya da x = −3; x³ = 2³ ise yalnızca x = 2.

### Üslü ifadenin 1'e eşit olması

f(x)ᵍ⁽ˣ⁾ = 1 eşitliği üç durumda sağlanır:

1. **Taban 1'dir:** f(x) = 1 (üs ne olursa olsun).
2. **Üs 0'dır:** g(x) = 0 ve bu değerde taban **0 değildir** (0⁰ tanımsız).
3. **Taban −1, üs çifttir:** f(x) = −1 ve bu değerde g(x) çift tam sayıdır.

Sınavlarda yalnızca ilk iki durumu düşünüp üçüncüyü unutmak sık rastlanan bir hatadır.

:::ornek Örnek 4 — Üslü denklem
4ˣ⁺¹ = 8ˣ⁻¹

olduğuna göre x kaçtır?

A) 1
B) 3
C) 5
D) 7
E) 9
---
**1. adım (tabanı 2 yap):** 4ˣ⁺¹ = (2²)ˣ⁺¹ = 2²ˣ⁺²; 8ˣ⁻¹ = (2³)ˣ⁻¹ = 2³ˣ⁻³.

**2. adım (üsleri eşitle):** 2x + 2 = 3x − 3 → x = 5.

**Kontrol:** 4⁶ = 4 096; 8⁴ = 4 096 ✓. **Doğru cevap: C.**
:::

:::ornek Örnek 5 — Üslü ifadenin 1'e eşit olması
(x − 2)ˣ⁺³ = 1

eşitliğini sağlayan x tam sayılarının toplamı kaçtır?

A) −3
B) 0
C) 1
D) 3
E) 4
---
**1. durum (taban 1):** x − 2 = 1 → x = 3. Kontrol: 1⁶ = 1 ✓.

**2. durum (üs 0):** x + 3 = 0 → x = −3. Taban −3 − 2 = −5 ≠ 0 olduğundan geçerlidir: (−5)⁰ = 1 ✓.

**3. durum (taban −1, üs çift):** x − 2 = −1 → x = 1. Üs 1 + 3 = 4 çift olduğundan geçerlidir: (−1)⁴ = 1 ✓.

**Toplam:** 3 + (−3) + 1 = 1.

Yalnızca ilk iki durumu kullanan öğrenci 3 + (−3) = 0 bulur (B seçeneği). **Doğru cevap: C.**
:::

## 6. Sıralama, Bilimsel Gösterim ve Basamak Sayısı

### Üslü sayılarda sıralama

- **Tabanlar eşitse:** a > 1 iken üssü büyük olan büyüktür (2⁷ > 2⁵); 0 < a < 1 iken üssü büyük olan **küçüktür** ((1/2)⁷ < (1/2)⁵).
- **Üsler eşitse (pozitif):** tabanı büyük olan büyüktür (5¹⁰ > 3¹⁰).
- **Ne tabanlar ne üsler eşitse:** Üslerin EBOB'u kullanılarak üsler eşitlenir ya da tabanlar ortak tabana çevrilir.

### Bilimsel gösterim

Bir sayının **a · 10ⁿ** (1 ≤ |a| < 10, n tam sayı) biçiminde yazılmasıdır. Çok büyük ve çok küçük sayıları ifade etmede kullanılır:

- 4 500 000 = 4,5 · 10⁶
- 0,00045 = 4,5 · 10⁻⁴
- 32 · 10⁵ bilimsel gösterimde değildir; 3,2 · 10⁶ biçiminde yazılmalıdır.

Ondalık sayıların kuvvetlerinde virgülden sonraki basamak sayısı üsle çarpılır: 0,2³ = 0,008 (3 basamak), 0,03² = 0,0009 (4 basamak).

### Basamak sayısı

Bir sayının basamak sayısını bulmak için sayı, **k · 10ⁿ** biçimine getirilir (k bir tam sayı). Bunun için 2 ve 5 çarpanları eşleştirilip 10'lar oluşturulur. Sonuçtaki basamak sayısı, k'nın basamak sayısı + n'dir.

:::ornek Örnek 6 — Sıralama
a = 2⁶⁰, b = 3⁴⁰, c = 5²⁰ sayıları için aşağıdaki sıralamalardan hangisi doğrudur?

A) a < b < c
B) a < c < b
C) b < a < c
D) c < a < b
E) c < b < a
---
**1. adım (üsleri eşitle):** Üslerin EBOB'u 20'dir.
- a = 2⁶⁰ = (2³)²⁰ = 8²⁰
- b = 3⁴⁰ = (3²)²⁰ = 9²⁰
- c = 5²⁰

**2. adım:** Üsler eşit ve pozitif olduğundan tabanı büyük olan büyüktür: 5 < 8 < 9.

**3. adım:** c < a < b.

Üslere bakarak "üssü en büyük olan a en büyüktür" demek hatalıdır (E seçeneği); taban da hesaba katılmalıdır. **Doğru cevap: D.**
:::

:::ornek Örnek 7 — Basamak sayısı
4⁸ · 5¹⁵ çarpımı kaç basamaklı bir sayıdır?

A) 15
B) 16
C) 17
D) 23
E) 31
---
**1. adım (tabanı 2 yap):** 4⁸ = 2¹⁶.

**2. adım (10'ları oluştur):** 2¹⁶ · 5¹⁵ = 2¹ · (2¹⁵ · 5¹⁵) = 2 · 10¹⁵.

**3. adım:** 2 · 10¹⁵ sayısı, 2'nin ardına 15 sıfır yazılarak elde edilir: 1 + 15 = 16 basamaklıdır.

**Kontrol (küçük örnekle aynı mantık):** 2 · 10³ = 2 000 dört basamaklıdır (1 + 3) ✓. A seçeneği, 2'nin basamağını saymayı unutan öğrenci içindir. **Doğru cevap: B.**
:::

## 7. Köklü İfadeler: Tanım ve Temel Özellikler

### Karekök

a ≥ 0 olmak üzere, karesi a olan **negatif olmayan** sayıya a'nın **karekökü** denir ve **√a** ile gösterilir. Örneğin √25 = 5'tir (−5 değil). x² = 25 denkleminin iki çözümü (5 ve −5) vardır, ama √25 sembolü yalnızca negatif olmayan değeri gösterir.

Gerçek sayılarda **negatif bir sayının karekökü tanımsızdır**: √(−4) bir gerçek sayı değildir.

### n. dereceden kök

ⁿ√a sayısı, n. kuvveti a olan sayıdır. Rasyonel üs biçiminde **ⁿ√a = a^(1/n)** ve genel olarak **ⁿ√(aᵐ) = a^(m/n)** yazılır.

- **n çift** ise a ≥ 0 olmalıdır (kök içi negatif olamaz) ve sonuç negatif değildir.
- **n tek** ise a herhangi bir gerçek sayı olabilir: ∛(−8) = −2.

### √(a²) = |a| kuralı

√(a²) ifadesi her zaman negatif olmayan bir sonuç verir; bu yüzden **√(a²) = |a|**'dır. Örneğin a = −3 için √((−3)²) = √9 = 3 = |−3|. Genel olarak çift dereceli köklerde ⁿ√(aⁿ) = |a|, tek dereceli köklerde ⁿ√(aⁿ) = a'dır.

Buna karşılık **(√a)² = a**'dır (a ≥ 0 olmak koşuluyla); burada önce kök alındığı için a zaten negatif olmayan bir sayıdır.

### Kök dışına çıkarma ve kök içine alma

Kök içindeki sayı, kökün derecesine uygun bir tam kuvvet çarpanı içeriyorsa bu çarpan kök dışına çıkarılır:

- √50 = √(25 · 2) = 5√2
- √72 = √(36 · 2) = 6√2
- ∛54 = ∛(27 · 2) = 3∛2

Bunun için kök içindeki sayının **en büyük tam kare çarpanı** aranır. √72'yi √(4 · 18) = 2√18 yazıp bırakmak sadeleştirmeyi yarım bırakmaktır.

Tersine, kök dışındaki pozitif bir çarpan kökün derecesinde kuvveti alınarak içeri alınır: 3√2 = √(9 · 2) = √18. Negatif katsayı içeri alınmaz, dışarıda kalır: −3√2 = −√18.

### Ondalık sayıların karekökü

Virgülden sonraki basamak sayısı çift olacak biçimde düşünülür; kök alındığında basamak sayısı yarıya iner: √0,09 = 0,3; √0,0016 = 0,04; √1,44 = 1,2.

:::ornek Örnek 8 — √(x²) = |x| kuralı
x < 0 olmak üzere

√(x²) + ∛(x³)

ifadesinin eşiti aşağıdakilerden hangisidir?

A) −2x
B) −x
C) 0
D) x
E) 2x
---
**1. adım:** √(x²) = |x|. x < 0 olduğundan |x| = −x.

**2. adım:** ∛(x³) = x (tek dereceli kökte mutlak değer gerekmez).

**3. adım:** −x + x = 0.

**Kontrol (x = −2):** √4 + ∛(−8) = 2 + (−2) = 0 ✓. √(x²)'yi doğrudan x alan öğrenci x + x = 2x bulur (E seçeneği). **Doğru cevap: C.**
:::

## 8. Köklü İfadelerle İşlemler

### Toplama ve çıkarma

Yalnızca **kök derecesi ve kök içi aynı** olan (benzer) köklü ifadeler toplanabilir; katsayılar toplanır, kök aynen yazılır: 5√2 + 3√2 = 8√2. Benzer görünmeyen kökler önce sadeleştirilir: √50 + √18 = 5√2 + 3√2 = 8√2.

**√a + √b ≠ √(a + b)**'dir: √9 + √16 = 3 + 4 = 7, ama √25 = 5.

### Çarpma ve bölme

a, b ≥ 0 olmak üzere: **√a · √b = √(a · b)** ve **√a / √b = √(a/b)** (b ≠ 0). Örnekler: √12 · √3 = √36 = 6; √50 / √2 = √25 = 5. Katsayılar kendi aralarında, kök içleri kendi aralarında çarpılır: 2√3 · 5√6 = 10√18 = 10 · 3√2 = 30√2.

Dereceleri farklı kökler çarpılacaksa önce rasyonel üsse çevrilip **dereceler eşitlenir**: √2 · ∛3 = 2^(1/2) · 3^(1/3) = ⁶√(2³) · ⁶√(3²) = ⁶√72.

### Paydayı rasyonel yapma

Paydada kök bulunan kesirlerde pay ve payda uygun bir ifadeyle çarpılarak payda kökten kurtarılır:

- Payda √a ise √a ile çarpılır: 6/√3 = 6√3/3 = 2√3.
- Payda √a ± √b ya da a ± √b ise **eşleniği** ile çarpılır. (√a − √b)(√a + √b) = a − b olduğundan kök ortadan kalkar.

### İç içe kökler

**√(a + 2√b) = √x + √y**, burada x + y = a ve x · y = b'dir (x ≥ y ≥ 0). Eksi işaretli durumda √(a − 2√b) = √x − √y (x > y). Gerekçe: (√x + √y)² = x + y + 2√(xy) olduğundan kök içindeki ifade bir tam karedir.

İç içe kökte 2 katsayısı görünmüyorsa önce oluşturulur: √(7 + 4√3) = √(7 + 2√12).

### Sonsuz kök ifadeleri

√(6 + √(6 + √(6 + …))) = x dersek, kökün içindeki ifade de x'e eşittir: √(6 + x) = x → x² = x + 6 → x = 3 (x pozitif olmalıdır). Bu tür ifadelerde "tekrar eden kısmın tamamı x'tir" fikri kullanılır.

:::ornek Örnek 9 — Benzer kökler
√48 − √27 + √75

işleminin sonucu kaçtır?

A) 2√3
B) 4√3
C) 6√3
D) 8√3
E) √96
---
**1. adım (sadeleştir):** √48 = √(16 · 3) = 4√3; √27 = √(9 · 3) = 3√3; √75 = √(25 · 3) = 5√3.

**2. adım:** 4√3 − 3√3 + 5√3 = (4 − 3 + 5)√3 = 6√3.

**Kontrol (yaklaşık değer):** √48 ≈ 6,93; √27 ≈ 5,20; √75 ≈ 8,66 → 6,93 − 5,20 + 8,66 ≈ 10,39; 6√3 ≈ 6 · 1,732 ≈ 10,39 ✓. E seçeneği, kök içlerini doğrudan toplayıp çıkaran (48 − 27 + 75 = 96) öğrenciyi hedefler. **Doğru cevap: C.**
:::

:::ornek Örnek 10 — Eşlenik ile paydayı rasyonel yapma
4 / (√5 − 1) − √5

işleminin sonucu kaçtır?

A) −1
B) 0
C) 1
D) √5 − 1
E) 2√5 + 1
---
**1. adım (eşlenikle çarp):** 4/(√5 − 1) = 4(√5 + 1) / [(√5 − 1)(√5 + 1)] = 4(√5 + 1)/(5 − 1) = 4(√5 + 1)/4 = √5 + 1.

**2. adım:** (√5 + 1) − √5 = 1.

**Kontrol (yaklaşık):** √5 ≈ 2,236; 4/1,236 ≈ 3,236; 3,236 − 2,236 = 1 ✓. **Doğru cevap: C.**
:::

:::ornek Örnek 11 — İç içe kök
√(7 + 4√3)

ifadesinin eşiti aşağıdakilerden hangisidir?

A) 1 + √3
B) 2 + √3
C) 3 + √2
D) 4 + √3
E) √7 + 2
---
**1. adım (2 katsayısını oluştur):** 4√3 = 2√12. İfade √(7 + 2√12) olur.

**2. adım:** Toplamı 7, çarpımı 12 olan iki sayı: 4 ve 3.

**3. adım:** √(7 + 2√12) = √4 + √3 = 2 + √3.

**Kontrol:** (2 + √3)² = 4 + 4√3 + 3 = 7 + 4√3 ✓. **Doğru cevap: B.**
:::

:::ornek Örnek 12 — Köklü sayılarda sıralama
a = √3, b = ∛5, c = ⁶√30 sayıları için aşağıdaki sıralamalardan hangisi doğrudur?

A) a < b < c
B) a < c < b
C) b < a < c
D) b < c < a
E) c < a < b
---
**1. adım (dereceleri eşitle):** Kök derecelerinin EKOK'u EKOK(2, 3, 6) = 6'dır. Her sayının 6. kuvvetini alırız (pozitif sayılarda kuvvet almak sıralamayı korur):
- a⁶ = (√3)⁶ = 3³ = 27
- b⁶ = (∛5)⁶ = 5² = 25
- c⁶ = 30

**2. adım:** 25 < 27 < 30 → b < a < c.

**Kontrol (yaklaşık):** √3 ≈ 1,732; ∛5 ≈ 1,710; ⁶√30 ≈ 1,763 ✓. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata
√(a · b) = √a · √b eşitliği yalnızca **a ve b negatif değilken** geçerlidir. √((−4)(−9)) = √36 = 6'dır; bunu √(−4) · √(−9) diye ayırmak, tanımsız ifadeler üretir. Ayrıca √(a²) = a yazmak a negatifken yanlıştır; doğrusu √(a²) = |a|'dır. Son olarak, köklü ifadelerde toplama kökün içine taşınmaz: √a + √b ≠ √(a + b).
:::

## 9. Özet Tablo

| Konu | Kural | Not |
|---|---|---|
| Sıfırıncı kuvvet | a⁰ = 1 | a ≠ 0; 0⁰ tanımsız |
| Negatif kuvvet | a⁻ⁿ = 1/aⁿ | Sayıyı negatif yapmaz |
| İşaret | (−a)^çift > 0 | −2⁴ = −16, (−2)⁴ = 16 |
| Çarpma / bölme | aᵐ⁺ⁿ / aᵐ⁻ⁿ | Toplamada geçerli değil |
| Kuvvetin kuvveti | (aᵐ)ⁿ = aᵐ·ⁿ | a^(mⁿ) farklıdır |
| Ortak paranteze alma | aⁿ⁺ᵏ ± aⁿ = aⁿ(aᵏ ± 1) | 3 · 3ⁿ = 3ⁿ⁺¹ |
| Denklem | aˣ = aʸ → x = y | a > 0, a ≠ 1 |
| f(x)ᵍ⁽ˣ⁾ = 1 | Taban 1; üs 0; taban −1 ve üs çift | Üs 0 iken taban ≠ 0 |
| Sıralama | Üsleri ya da tabanları eşitle | 0 < a < 1 ise sıra ters |
| Basamak sayısı | k · 10ⁿ biçimine getir | Basamak = k'nın basamağı + n |
| Karekök | √(a²), a'nın mutlak değeridir | (√a)² = a, a ≥ 0 |
| Rasyonel üs | ⁿ√(aᵐ) = a^(m/n) | Çift derecede kök içi ≥ 0 |
| Kök dışına çıkarma | √(a² · b) = a√b | a ≥ 0; en büyük kare çarpan |
| Toplama | Yalnız benzer kökler | √a + √b ≠ √(a + b) |
| Eşlenik | (√a − √b)(√a + √b) = a − b | Paydayı rasyonel yapar |
| İç içe kök | √(a + 2√b) = √x + √y | x + y = a, xy = b |

:::akilda Akılda kalsın
Üslü ve köklü ifadelerde altın kural: **çarpma ve bölmede kurallar işler, toplama ve çıkarmada işlemez.** Toplamada ortak paranteze alın, köklerde benzer terimleri birleştirin. Farklı tabanları **ortak asal tabana**, farklı kökleri **ortak dereceye** çevirin. Kök bir sayının negatif olmayan değerini verir: **√(a²) = |a|.** Rasyonel üs yazımı (ⁿ√(aᵐ) = a^(m/n)) köklü soruları üslü soruya dönüştürür ve bütün üs kurallarını kullanılabilir hâle getirir.
:::

## 10. Sınava Hazırlık: Soru Tipleri ve Çözüm Stratejileri

### En sık karşılaşılan soru tipleri

1. **İşlem soruları:** İşaret, sıfırıncı ve negatif kuvvet içeren dört işlem. Her terimi ayrı ayrı hesaplayın, işaretleri en sonda birleştirin.
2. **Sadeleştirme soruları:** Farklı tabanlar ortak asal tabana çevrilir; toplama-çıkarma içeren ifadelerde ortak paranteze alınır.
3. **Üslü denklemler:** Tabanlar eşitlenir; ifadenin 1'e eşit olduğu durumlarda üç durumun tamamı incelenir.
4. **Sıralama soruları:** Üslü sayılarda üsler ya da tabanlar eşitlenir; köklü sayılarda dereceler EKOK ile eşitlenir; ondalıklı tabanlarda (0 < a < 1) sıranın tersine döndüğü unutulmaz.
5. **Basamak sayısı soruları:** 2 ve 5 çarpanları eşleştirilerek 10'un kuvvetleri oluşturulur.
6. **Köklü işlem soruları:** Kökler sadeleştirilir, benzer terimler birleştirilir; paydada kök varsa eşlenikle çarpılır.
7. **İç içe kök soruları:** Kök içi a + 2√b biçimine getirilir; toplamı a, çarpımı b olan iki sayı aranır.

### Zaman kazandıran stratejiler

- **Değer verme:** İçinde değişken (x, n) bulunan sadeleştirme sorularında küçük bir değer (0 ya da 1) verip seçenekleri test etmek hızlı ve güvenlidir.
- **Yaklaşık değer kontrolü:** √2 ≈ 1,41; √3 ≈ 1,73; √5 ≈ 2,24 değerlerini bilmek, köklü sonuçların makul olup olmadığını kontrol etmeyi sağlar.
- **Ters işlemle sağlama:** Kök sonucunu kareleyerek, üslü denklemin çözümünü yerine koyarak doğrulayın.

### Çalışma önerisi

- 2'nin ilk 10, 3'ün ilk 6 kuvvetini ve 1'den 20'ye kadar sayıların karelerini ezberleyin.
- Kuralları gerekçeleriyle (tekrarlı çarpma) bir kez kendiniz türetin; özellikle a⁰ = 1 ve a⁻ⁿ = 1/aⁿ kurallarının neden böyle olduğunu anlamak, işaret ve tanımsızlık hatalarını önler.
- Bu uygulamadaki hap bilgi kartlarıyla kuralları tekrar edin; ardından karışık işlem soruları çözerek hız kazanın. Bu konu, ileride logaritma ve fonksiyonlar konularının da temelini oluşturacaktır.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın sayılar ve cebir öğrenme alanındaki üslü ve köklü ifadelerle ilgili kazanımları ile ÖSYM'nin TYT ve KPSS Temel Matematik kapsamı esas alınarak, yerleşik matematik bilgisi doğrultusunda özgün olarak hazırlanmıştır. 0⁰ ifadesi bu anlatımda, ortaöğretim programındaki yaygın kabule uygun olarak tanımsız alınmıştır. Örnek sorular özgündür; her sonuç doğrudan hesap ya da yaklaşık değerle kontrol edilmiştir.
:::
