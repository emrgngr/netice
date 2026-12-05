:::bilgi Bu konuda neler öğreneceksiniz?
- Bölme işleminin terimleri, bölme bağıntısı ve kalanın sağlaması gereken koşullar
- 2, 3, 4, 5, 6, 8, 9, 10 ve 11 ile bölünebilme kuralları ile bunların gerekçeleri
- Bileşik sayılarla (12, 15, 18, 24, 36, 45, 72 …) bölünebilmeyi aralarında asal çarpanlarla inceleme
- Bölünebilme kurallarını kullanarak doğrudan kalan bulma
- Toplam, çarpım ve kuvvetlerin kalanı; birler basamağı ve kalan çevrimleri
- Asal çarpanlara ayırma, pozitif ve tam bölen sayısı, bölenlerin toplamı, tek/çift bölen sayısı
- Belirli bir aralıkta bir sayıya bölünebilen sayıları sayma ve faktöriyelde asal çarpan üssü
:::

## 1. Bölme İşlemi

### Terimler ve bölme bağıntısı

A, B, C ve K doğal sayılar ve B ≠ 0 olmak üzere, A sayısı B'ye bölündüğünde bölüm C, kalan K ise:

**A = B · C + K ve 0 ≤ K < B**

Burada A **bölünen**, B **bölen**, C **bölüm**, K **kalan**dır. Bu bağıntı, bölme konusunun tamamının temelidir; hemen her bölme sorusu bu eşitliğin yazılmasıyla başlar.

### Kalanın koşulları

- **Kalan, bölenden küçüktür** (K < B). Kalan bölene eşit ya da ondan büyük olsaydı, bölüm en az bir artırılabilirdi.
- Kalan negatif olamaz (K ≥ 0).
- Bu nedenle bir sayının B'ye bölümünden kalan en çok **B − 1** olabilir. 7 ile bölmede kalan 0, 1, 2, 3, 4, 5 ya da 6 olabilir.
- **K = 0** ise A, B'ye **tam bölünür**; A, B'nin bir katıdır ve B, A'nın bir bölenidir.

### Bölüm ile bölen arasındaki ilişki

A = B · C + K bağıntısında bölen ile bölüm yer değiştirebilir: A = C · B + K. Bu durumda kalanın değişmemesi için K'nın **C'den de küçük** olması gerekir. Sınavlarda "bölen ile bölüm yer değiştirdiğinde kalan değişmiyor" ifadesi, K < B ve K < C koşullarının ikisinin birden sağlandığını anlatır.

### En büyük–en küçük bölünen soruları

Bölen sabitken bölüneni en büyük yapmak için bölüm ve kalan en büyük seçilir; kalan en çok bölen − 1 olabilir. Örneğin "Bir sayı 8'e bölündüğünde bölüm 12 ise bu sayı en çok kaçtır?" sorusunda kalan en çok 7'dir: A = 8 · 12 + 7 = 103.

:::ornek Örnek 1 — Bölme bağıntısı
Bir bölme işleminde bölen 9, kalan 5'tir. Bölünen ile bölümün toplamı 105 olduğuna göre bölünen kaçtır?

A) 86
B) 90
C) 95
D) 99
E) 104
---
**1. adım (bağıntı):** Bölünen A, bölüm C olsun. A = 9C + 5.

**2. adım (verilen koşul):** A + C = 105 → (9C + 5) + C = 105 → 10C = 100 → C = 10.

**3. adım:** A = 9 · 10 + 5 = 95.

**Kontrol:** 95 ÷ 9 = 10, kalan 5 (9 · 10 = 90, 95 − 90 = 5) ✓; 95 + 10 = 105 ✓. Ayrıca kalan 5 < 9 koşulu sağlanmaktadır. **Doğru cevap: C.**
:::

## 2. Bölünebilme Kuralları

Bölünebilme kuralları, uzun bölme yapmadan bir sayının belirli bir sayıya tam bölünüp bölünmediğini ve çoğu zaman **kalanını** da bulmamızı sağlar. Her kuralın arkasında, 10'un kuvvetlerinin bölene göre kalanlarına dayanan basit bir gerekçe vardır. Gerekçeyi bilmek, kuralın kalan bulmada nasıl kullanılacağını da açıklar.

### 2 ile bölünebilme

Birler basamağındaki rakam çift (0, 2, 4, 6, 8) olan sayılar 2 ile tam bölünür.

**Gerekçe:** Her sayı 10a + b biçiminde yazılabilir (b birler basamağı). 10a her zaman 2'ye bölündüğünden, sayının 2 ile bölünmesi yalnızca b'ye bağlıdır. **Kalan:** Sayının 2'ye bölümünden kalan, birler basamağının 2'ye bölümünden kalandır.

### 3 ve 9 ile bölünebilme

Rakamları toplamı 3'ün katı olan sayılar 3 ile, 9'un katı olan sayılar 9 ile tam bölünür.

**Gerekçe:** 10 = 9 + 1, 100 = 99 + 1, 1000 = 999 + 1 … Yani 10'un her kuvveti 9'a (dolayısıyla 3'e) bölündüğünde 1 kalanını verir. Bu nedenle abc = 100a + 10b + c sayısı, 9'a göre a + b + c ile aynı kalanı verir.

**Kalan:** Bir sayının 3'e (9'a) bölümünden kalan, rakamları toplamının 3'e (9'a) bölümünden kalana eşittir. Örneğin 58 471'in rakamları toplamı 5 + 8 + 4 + 7 + 1 = 25'tir; 25'in 9'a bölümünden kalan 7 olduğundan 58 471'in 9'a bölümünden kalan da 7'dir.

### 4 ve 8 ile bölünebilme

Son iki basamağın oluşturduğu sayı 4'ün katı olan sayılar 4 ile; son üç basamağın oluşturduğu sayı 8'in katı olan sayılar 8 ile tam bölünür.

**Gerekçe:** 100 = 4 · 25 olduğundan yüzler ve daha büyük basamaklar 4'e her zaman bölünür; geriye son iki basamak kalır. Aynı biçimde 1000 = 8 · 125 olduğundan 8 için son üç basamak yeterlidir. **Kalan:** 4'e göre kalan, son iki basamağın 4'e bölümünden kalan; 8'e göre kalan, son üç basamağın 8'e bölümünden kalandır.

Pratik bir ipucu: Son iki basamak "ab" olan bir sayının 4'e bölünmesi için a çiftse b ∈ {0, 4, 8}, a tekse b ∈ {2, 6} olmalıdır. Örneğin 32, 36, 52, 76 sayıları 4'ün katıdır.

### 5 ve 10 ile bölünebilme

Birler basamağı 0 ya da 5 olan sayılar 5 ile; birler basamağı 0 olan sayılar 10 ile tam bölünür. **Kalan:** 5'e göre kalan, birler basamağının 5'e bölümünden kalan; 10'a göre kalan ise doğrudan birler basamağıdır.

### 11 ile bölünebilme

Sayının rakamları **sağdan sola doğru** sırasıyla +, −, +, −, … işaretleriyle toplanır. Elde edilen sonuç 11'in katıysa (0 da 11'in katıdır) sayı 11 ile tam bölünür.

**Gerekçe:** 10 = 11 − 1 olduğundan 10, 11'e göre −1 gibi davranır; 100 = 99 + 1 ise +1 gibi, 1000 ise yine −1 gibi davranır. Basamaklar bu nedenle dönüşümlü işaret alır.

**Kalan:** Bulunan işaretli toplamın 11'e bölümünden kalan, sayının 11'e bölümünden kalandır. Toplam negatif çıkarsa 11'in katları eklenerek 0 ile 10 arasına getirilir. Örneğin işaretli toplam −3 ise kalan −3 + 11 = 8'dir.

### 7 ile bölünebilme (ek bilgi)

Rakamlar **sağdan sola** sırasıyla 1, 3, 2, −1, −3, −2, 1, 3, 2, … katsayılarıyla çarpılıp toplanır; sonuç 7'nin katıysa sayı 7'ye bölünür. Bu katsayılar, 10'un kuvvetlerinin 7'ye göre kalanlarıdır (1, 3, 2, 6 ≡ −1, 4 ≡ −3, 5 ≡ −2). Örneğin 3 248 için: 8 · 1 + 4 · 3 + 2 · 2 + 3 · (−1) = 8 + 12 + 4 − 3 = 21, 7'nin katıdır; gerçekten 3 248 = 7 · 464'tür. Sınavlarda 7 kuralı nadiren gerekir; çoğu zaman doğrudan bölme daha hızlıdır.

### Bileşik sayılarla bölünebilme

Bir sayının bileşik bir sayıya bölünebilmesi için, o bileşik sayıyı **aralarında asal çarpanlarına** ayırıp her çarpana ayrı ayrı bölünebilirliği kontrol ederiz:

| Bölen | Aralarında asal çarpanlar | Koşul |
|---|---|---|
| 6 | 2 · 3 | Hem 2 hem 3 ile bölünmeli |
| 12 | 3 · 4 | Hem 3 hem 4 ile bölünmeli |
| 15 | 3 · 5 | Hem 3 hem 5 ile bölünmeli |
| 18 | 2 · 9 | Hem 2 hem 9 ile bölünmeli |
| 20 | 4 · 5 | Hem 4 hem 5 ile bölünmeli |
| 24 | 3 · 8 | Hem 3 hem 8 ile bölünmeli |
| 36 | 4 · 9 | Hem 4 hem 9 ile bölünmeli |
| 45 | 5 · 9 | Hem 5 hem 9 ile bölünmeli |
| 72 | 8 · 9 | Hem 8 hem 9 ile bölünmeli |

:::dikkat Sık yapılan hata
Çarpanların **aralarında asal** olması şarttır. "12 ile bölünebilme için 2 ve 6'ya bölünebilme yeterlidir" düşüncesi yanlıştır: 6 sayısı hem 2'ye hem 6'ya bölünür, ama 12'ye bölünmez. 2 ve 6 aralarında asal olmadığı için bu ayrıştırma geçersizdir; doğru ayrıştırma 12 = 3 · 4'tür. Benzer biçimde 24 için 4 · 6 değil 3 · 8, 36 için 6 · 6 değil 4 · 9 kullanılmalıdır.
:::

:::ornek Örnek 2 — İki kuralın birlikte kullanılması
Beş basamaklı 7a46b sayısı 15 ile tam bölünebilmektedir.

Buna göre a + b toplamının alabileceği en büyük değer kaçtır?

A) 9
B) 11
C) 12
D) 13
E) 15
---
**1. adım (ayrıştırma):** 15 = 3 · 5 ve 3 ile 5 aralarında asaldır. Sayı hem 5'e hem 3'e bölünmelidir.

**2. adım (5 kuralı):** b = 0 ya da b = 5.

**3. adım (3 kuralı):** Rakamlar toplamı 7 + a + 4 + 6 + b = 17 + a + b, 3'ün katı olmalıdır.
- b = 0 ise 17 + a, 3'ün katı olmalı → a ∈ {1, 4, 7}. En büyük a + b = 7 + 0 = 7.
- b = 5 ise 22 + a, 3'ün katı olmalı → a ∈ {2, 5, 8}. En büyük a + b = 8 + 5 = 13.

**4. adım:** a + b'nin en büyük değeri 13'tür.

**Kontrol:** Sayı 78 465 olur. Rakamlar toplamı 7 + 8 + 4 + 6 + 5 = 30 (3'ün katı) ✓, son rakam 5 ✓. 78 465 = 15 · 5 231 ✓. E seçeneği, a = 9 ve b = 5 alıp 3 koşulunu kontrol etmeyen öğrenci içindir (rakamlar toplamı 31 olur). **Doğru cevap: D.**
:::

:::ornek Örnek 3 — 72 ile bölünebilme
Dört basamaklı 3a2b sayısı 72 ile tam bölünebilmektedir.

Buna göre a + b toplamının alabileceği değerlerin toplamı kaçtır?

A) 4
B) 9
C) 13
D) 17
E) 21
---
**1. adım (ayrıştırma):** 72 = 8 · 9; sayı hem 8'e hem 9'a bölünmelidir.

**2. adım (9 kuralı):** 3 + a + 2 + b = 5 + a + b, 9'un katı olmalıdır. a + b en çok 18 olabileceği için 5 + a + b ∈ {9, 18}, yani **a + b = 4 ya da a + b = 13**.

**3. adım (8 kuralı):** Son üç basamak a2b, 8'in katı olmalıdır. a + b koşuluna uyan adayları deneriz:
- a + b = 4: (0, 4) → 024 = 24 = 8 · 3 ✓; (1, 3) → 123 tek ✗; (2, 2) → 222 = 8 · 27 + 6 ✗; (3, 1) tek ✗; (4, 0) → 420 = 8 · 52 + 4 ✗.
- a + b = 13: b çift olmalıdır. (9, 4) → 924 = 8 · 115 + 4 ✗; (7, 6) → 726 = 8 · 90 + 6 ✗; (5, 8) → 528 = 8 · 66 ✓.

**4. adım:** Uygun sayılar 3 024 ve 3 528'dir. a + b değerleri 4 ve 13; toplamları 17.

**Kontrol:** 3 024 = 72 · 42 ✓; 3 528 = 72 · 49 ✓. **Doğru cevap: D.**
:::

:::ornek Örnek 4 — 11 ile bölümden kalan
3 254 617 sayısının 11 ile bölümünden kalan kaçtır?

A) 1
B) 3
C) 5
D) 8
E) 10
---
**1. adım:** Rakamlar sağdan sola: 7, 1, 6, 4, 5, 2, 3. İşaretler +, −, +, −, +, −, + biçiminde verilir.

**2. adım:** 7 − 1 + 6 − 4 + 5 − 2 + 3 = 14.

**3. adım:** 14'ün 11'e bölümünden kalan 3'tür. Dolayısıyla sayının 11'e bölümünden kalan 3'tür.

**Kontrol (doğrudan bölme):** 11 · 295 874 = 3 254 614; 3 254 617 − 3 254 614 = 3 ✓.

İşaretleri soldan başlatan öğrenci 3 − 2 + 5 − 4 + 6 − 1 + 7 = 14 bulur; bu örnekte basamak sayısı tek olduğu için sonuç değişmez. Ancak çift basamaklı sayılarda soldan başlamak işaretleri ters çevirir ve kalanı yanlış verir; bu yüzden **her zaman sağdan başlayın.** **Doğru cevap: B.**
:::

## 3. Kalan Aritmetiği

### Toplam, fark ve çarpımın kalanı

Bir toplamın, farkın ya da çarpımın belirli bir sayıya bölümünden kalanı bulmak için, işlemi doğrudan sayılarla değil **kalanlarla** yapabiliriz. Sonuç yine aynı sayıya bölünüp kalan alınır.

**Gerekçe:** x = 8m + 5 ve y = 8n + 6 olsun. x · y = 64mn + 48m + 40n + 30 olur. İlk üç terim 8'in katıdır; dolayısıyla x · y'nin 8'e bölümünden kalan, 30'un 8'e bölümünden kalana (6) eşittir. Yani yalnızca kalanların çarpımı (5 · 6 = 30) önemlidir.

Bu kural toplama, çıkarma, çarpma ve kuvvet alma için geçerlidir; **bölme için geçerli değildir.**

### Kalan verilen sayıyı yeniden yazma

"Bir sayının 6 ile bölümünden kalan 4'tür; 3 ile bölümünden kalan kaçtır?" türündeki sorularda sayı A = 6k + 4 biçiminde yazılır ve yeni bölene göre düzenlenir: 6k + 4 = 3(2k + 1) + 1. Kalan 1'dir. Bu yöntem **ancak yeni bölen eski bölenin bir böleniyse** tek bir cevap verir. Örneğin 6'ya bölümünden kalanı bilinen bir sayının 4'e bölümünden kalanı kesin olarak bulunamaz, çünkü 4, 6'nın böleni değildir.

### Kuvvetlerin kalanı ve çevrim

Bir sayının ardışık kuvvetlerinin bir bölene göre kalanları **belli bir adımdan sonra tekrar eder.** Bu tekrara **çevrim** denir. Çevrimin uzunluğu bulunduktan sonra üs, çevrim uzunluğuna bölünür ve kalana bakılır.

Örneğin 2'nin kuvvetlerinin 7'ye göre kalanları: 2¹ → 2, 2² → 4, 2³ = 8 → 1, 2⁴ → 2, … Çevrim uzunluğu 3'tür (2³ ≡ 1). 2¹⁰⁰ için 100 = 3 · 33 + 1 olduğundan 2¹⁰⁰ = (2³)³³ · 2 → kalan 1³³ · 2 = 2'dir.

### Birler basamağı

Bir sayının birler basamağı, o sayının **10'a bölümünden kalandır.** Kuvvetlerin birler basamağı da çevrimlidir:

| Taban (birler basamağı) | Birler basamağı çevrimi | Çevrim uzunluğu |
|---|---|---|
| 0, 1, 5, 6 | Hep kendisi | 1 |
| 4 | 4, 6 | 2 |
| 9 | 9, 1 | 2 |
| 2 | 2, 4, 8, 6 | 4 |
| 3 | 3, 9, 7, 1 | 4 |
| 7 | 7, 9, 3, 1 | 4 |
| 8 | 8, 4, 2, 6 | 4 |

Çevrim uzunluğu 4 olan tabanlarda üs 4'e bölünür: kalan 1, 2, 3 ise çevrimin sırasıyla 1., 2., 3. elemanı; **kalan 0 ise 4. (son) elemanı** alınır.

:::ornek Örnek 5 — Kalanlarla işlem
x ve y pozitif tam sayılardır. x'in 8 ile bölümünden kalan 5, y'nin 8 ile bölümünden kalan 6'dır.

Buna göre x · y + x² ifadesinin 8 ile bölümünden kalan kaçtır?

A) 1
B) 3
C) 5
D) 6
E) 7
---
**1. adım:** x · y'nin kalanı: 5 · 6 = 30; 30 = 8 · 3 + 6 → kalan 6.

**2. adım:** x²'nin kalanı: 5² = 25; 25 = 8 · 3 + 1 → kalan 1.

**3. adım:** Toplamın kalanı: 6 + 1 = 7 → kalan 7.

**Kontrol (somut değerle):** x = 5, y = 6 alalım: 5 · 6 + 25 = 55; 55 = 8 · 6 + 7 → kalan 7 ✓. x = 13, y = 14 alalım: 182 + 169 = 351; 351 = 8 · 43 + 7 ✓. **Doğru cevap: E.**
:::

:::ornek Örnek 6 — Birler basamağı
3²⁰²⁷ + 7²⁰²⁶ toplamının birler basamağındaki rakam kaçtır?

A) 0
B) 2
C) 4
D) 6
E) 8
---
**1. adım (3'ün çevrimi):** 3, 9, 7, 1 (uzunluk 4). 2027 = 4 · 506 + 3 → kalan 3 → çevrimin 3. elemanı: **7**.

**2. adım (7'nin çevrimi):** 7, 9, 3, 1 (uzunluk 4). 2026 = 4 · 506 + 2 → kalan 2 → çevrimin 2. elemanı: **9**.

**3. adım:** 7 + 9 = 16 → birler basamağı **6**.

**Kontrol:** 4 · 506 = 2 024; 2 027 − 2 024 = 3 ✓; 2 026 − 2 024 = 2 ✓. **Doğru cevap: D.**
:::

## 4. Asal Çarpanlara Ayırma ve Bölenler

### Aritmetiğin temel teoremi

1'den büyük her doğal sayı, asal sayıların çarpımı biçiminde **tek bir şekilde** (çarpanların sırası dışında) yazılabilir. Örneğin 360 = 2³ · 3² · 5'tir. Bu yazılışa **asal çarpanlara ayırma** (kanonik gösterim) denir.

Asal çarpanlara ayırırken sayı, en küçük asaldan başlanarak art arda bölünür: 360 → 180 → 90 → 45 (2'ye üç kez), 45 → 15 → 5 (3'e iki kez), 5 → 1 (5'e bir kez).

### Pozitif bölen sayısı

A = aˣ · bʸ · cᶻ (a, b, c farklı asallar) ise A'nın **pozitif bölen sayısı**:

**(x + 1) · (y + 1) · (z + 1)**

**Gerekçe:** A'nın her pozitif böleni aᵖ · bᵠ · cʳ biçimindedir; burada p, 0'dan x'e kadar (x + 1 seçenek), q, 0'dan y'ye kadar (y + 1 seçenek), r, 0'dan z'ye kadar (z + 1 seçenek) değer alabilir. Çarpma ilkesine göre toplam seçenek sayısı bu sayıların çarpımıdır.

Bu temel formülden şu sonuçlar çıkar:

- **Tam sayı bölen sayısı** = 2 × pozitif bölen sayısı (her pozitif bölenin bir de negatifi vardır).
- **Asal bölen sayısı** = farklı asal çarpan sayısı.
- **Asal olmayan pozitif bölen sayısı** = pozitif bölen sayısı − asal bölen sayısı (1 de asal olmayan bölenlere dahildir).
- **Tek bölen sayısı:** 2 çarpanı tamamen atılır, kalan kısmın bölen sayısı bulunur.
- **Çift bölen sayısı** = pozitif bölen sayısı − tek bölen sayısı.
- Bir sayının **tek sayıda pozitif böleni** varsa o sayı **tam karedir** (bütün üsler çifttir, bu yüzden bütün (üs + 1) çarpanları tektir).

### Pozitif bölenlerin toplamı

A = aˣ · bʸ ise pozitif bölenlerin toplamı:

**(1 + a + a² + … + aˣ) · (1 + b + b² + … + bʸ)**

Örneğin 72 = 2³ · 3² için: (1 + 2 + 4 + 8) · (1 + 3 + 9) = 15 · 13 = 195. Kontrol: 72'nin bölenleri 1, 2, 3, 4, 6, 8, 9, 12, 18, 24, 36, 72'dir ve toplamları 195'tir.

:::ornek Örnek 7 — Bölen türleri
720 sayısının pozitif bölenlerinden kaç tanesi çift sayıdır?

A) 6
B) 18
C) 24
D) 27
E) 30
---
**1. adım (asal çarpanlar):** 720 = 2⁴ · 3² · 5. (Kontrol: 16 · 9 · 5 = 144 · 5 = 720 ✓.)

**2. adım (tüm pozitif bölenler):** (4 + 1)(2 + 1)(1 + 1) = 5 · 3 · 2 = 30.

**3. adım (tek bölenler):** 2 çarpanı atılır: 3² · 5 → (2 + 1)(1 + 1) = 6 tek bölen (1, 3, 5, 9, 15, 45).

**4. adım (çift bölenler):** 30 − 6 = 24.

**Doğrudan yol (kontrol):** Çift bölende 2'nin üssü en az 1 olmalıdır: üs 1, 2, 3 ya da 4 (4 seçenek). Diğerleri serbest: 4 · 3 · 2 = 24 ✓.

E seçeneği tüm pozitif bölenleri, D seçeneği asal olmayan bölenleri (30 − 3 = 27), A seçeneği tek bölenleri verir. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata
Bölen sayısı formülü yalnızca sayı **asal çarpanlarına** ayrıldıktan sonra uygulanır. 72'yi 8 · 9 = 2³ · 3² yerine 4 · 18 biçiminde yazıp (1 + 1)(1 + 1) gibi işlemler yapmak yanlış sonuç verir. Ayrıca soru "pozitif bölen" yerine "tam sayı bölen" diyorsa sonuç 2 ile çarpılmalıdır; "asal olmayan bölen" sorulduğunda 1'in de bu gruba girdiği unutulmamalıdır.
:::

## 5. Belirli Bir Aralıkta Bölünebilen Sayıları Sayma

### Temel kural

1'den n'ye kadar (n dahil) k ile bölünebilen sayıların adedi, **n/k bölümünün tam kısmıdır** (kalan atılır). Örneğin 1'den 100'e kadar 7 ile bölünebilen sayılar 100/7 = 14, kalan 2 → 14 tanedir.

İki sınır arasında sayarken "a'dan b'ye kadar" ifadesinde, 1'den b'ye kadar olan adetten 1'den (a − 1)'e kadar olan adet çıkarılır. Alternatif olarak, aralıktaki ilk ve son katlar bulunup terim sayısı formülü uygulanır: (son kat − ilk kat)/k + 1.

### "Ya da" ve "ne … ne" soruları

1'den n'ye kadar a **ya da** b ile bölünebilen sayıların adedi:

**[n/a] + [n/b] − [n/EKOK(a, b)]**

Burada köşeli parantez tam kısmı gösterir. Her iki sayıya da bölünenler iki kez sayıldığı için bir kez çıkarılır (içerme-dışlama ilkesi). "Ne a ne b ile bölünebilen" sayıların adedi ise n'den bu sonuç çıkarılarak bulunur.

:::ornek Örnek 8 — İçerme-dışlama ile sayma
1'den 200'e kadar (200 dahil) olan doğal sayılardan kaç tanesi 4 ile ya da 6 ile tam bölünür?

A) 61
B) 67
C) 73
D) 83
E) 99
---
**1. adım:** 4 ile bölünenler: 200/4 = 50 → 50 sayı.

**2. adım:** 6 ile bölünenler: 200/6 = 33, kalan 2 → 33 sayı.

**3. adım:** Her ikisiyle de bölünenler EKOK(4, 6) = 12 ile bölünenlerdir: 200/12 = 16, kalan 8 → 16 sayı.

**4. adım:** 50 + 33 − 16 = 67.

**Kontrol:** "Ne 4 ne 6 ile bölünenler" 200 − 67 = 133'tür. D seçeneği ortak sayıları çıkarmayı unutan (50 + 33 = 83) öğrenci içindir; her ikisine bölünenleri 4 · 6 = 24 ile hesaplayan öğrenci 50 + 33 − 8 = 75 bulur, bu da hatalıdır, çünkü ortak katlar çarpımla değil EKOK ile bulunur. **Doğru cevap: B.**
:::

## 6. Faktöriyelde Asal Çarpan Üssü

n! içinde p asalının kaç kez çarpan olarak bulunduğunu bulmak için n art arda p'ye bölünür ve bölümler toplanır (Legendre yöntemi). Bu yöntem, "n! sayısı 12ᵏ ile tam bölünüyorsa k en çok kaçtır?" gibi sorularda kullanılır. Bileşik bir sayının kuvveti sorulduğunda, o sayının asal çarpanlarının üsleri ayrı ayrı bulunur ve **en kısıtlayıcı** olan seçilir.

:::ornek Örnek 9 — Faktöriyel ve en büyük kuvvet
40! = 12ⁿ · k eşitliğinde n ve k pozitif tam sayılardır.

Buna göre n en çok kaçtır?

A) 13
B) 18
C) 19
D) 20
E) 38
---
**1. adım:** 12 = 2² · 3. Her bir 12 için iki tane 2 ve bir tane 3 gerekir.

**2. adım (2'nin üssü):** 40/2 = 20, 20/2 = 10, 10/2 = 5, 5/2 = 2, 2/2 = 1 → 20 + 10 + 5 + 2 + 1 = 38. Bu, 38/2 = 19 tane 2² demektir.

**3. adım (3'ün üssü):** 40/3 = 13, 13/3 = 4, 4/3 = 1 → 13 + 4 + 1 = 18.

**4. adım:** n, hem 19'dan hem 18'den büyük olamaz: n = min(19, 18) = 18.

C seçeneği yalnızca 2'leri, E seçeneği 2'nin üssünü ikiye bölmeyi unutan öğrenciyi, A seçeneği 3'e yalnızca bir kez bölen öğrenciyi hedefler. **Doğru cevap: B.**
:::

:::ornek Örnek 10 — Tek sayıda böleni olan sayılar
1'den 150'ye kadar (150 dahil) olan doğal sayılardan kaç tanesinin pozitif bölen sayısı tektir?

A) 10
B) 11
C) 12
D) 13
E) 75
---
**1. adım (kavram):** Pozitif bölen sayısı (x + 1)(y + 1)… biçimindedir. Bu çarpımın tek olması için bütün çarpanların tek, yani bütün üslerin çift olması gerekir. Bütün üsleri çift olan sayılar **tam karelerdir**.

**2. adım (sayma):** 150'yi aşmayan tam kareler: 1², 2², …, 12² (12² = 144). 13² = 169 > 150 olduğundan 13² dahil değildir.

**3. adım:** 12 tane sayı vardır.

**Kontrol:** 1'in bir böleni (tek), 36'nın dokuz böleni (tek), 12'nin altı böleni (çift) vardır ✓. **Doğru cevap: C.**
:::

## 7. Özet Tablo

| Konu | Kural | Not |
|---|---|---|
| Bölme | A = B · C + K, 0 ≤ K < B | Kalan en çok B − 1 |
| 2, 5, 10 | Son rakam | Kalan da son rakamdan |
| 4 / 8 | Son 2 / son 3 basamak | 100 = 4 · 25, 1000 = 8 · 125 |
| 3 / 9 | Rakamlar toplamı | Kalan = toplamın kalanı |
| 11 | Sağdan +, −, +, − | Negatifse 11 ekle |
| Bileşik bölen | Aralarında asal çarpanlar | 12 = 3 · 4, 72 = 8 · 9 |
| Kalan aritmetiği | Kalanlarla topla-çarp | Bölmede geçerli değil |
| Birler basamağı | 4'lük çevrim (2, 3, 7, 8) | Kalan 0 → son eleman |
| Bölen sayısı | (x + 1)(y + 1)(z + 1) | Tam bölen = 2 katı |
| Bölenler toplamı | (1 + a + … + aˣ)(1 + b + … + bʸ) | 72 → 195 |
| Tek bölen | 2'nin çarpanını at | Çift = toplam − tek |
| Tek sayıda bölen | Tam kare sayılar | Üslerin hepsi çift |
| Sayma | [n/k] | "Ya da" → EKOK'u çıkar |
| n! içinde p | n/p + n/p² + … | Bileşikte en kısıtlayıcı |

:::akilda Akılda kalsın
Bölünebilme kurallarının hepsi aynı fikre dayanır: **10'un kuvvetlerinin bölene göre kalanı.** 9 için her basamak 1 gibi davrandığından rakamları toplarız; 11 için basamaklar +1, −1 diye dönüşümlü davrandığından işaretli toplarız; 4 ve 8 için yüksek basamaklar sıfır gibi davrandığından son basamaklara bakarız. **Kural = kalan bulma yöntemi.** Bileşik sayılarda ise yalnızca **aralarında asal** çarpanlara ayırın.
:::

## 8. Sınava Hazırlık: Soru Tipleri ve Çözüm Stratejileri

### En sık karşılaşılan soru tipleri

1. **Bilinmeyen rakam soruları:** "4a7b sayısı 36 ile bölünüyorsa a kaç farklı değer alır?" gibi. Önce **son basamaklara bağlı kuralı** (2, 4, 5, 8, 10) uygulayıp b'nin seçeneklerini daraltın, ardından **rakam toplamı** kuralıyla (3, 9) a'yı bulun. Her durumu tablo hâlinde yazmak hata yapmayı önler.
2. **Kalan soruları:** Bölünebilme kuralıyla doğrudan kalan bulma, kalanlarla işlem yapma ve kalanı verilen sayıyı yeniden yazma. Kalanı verilmiş bir sayıyla çalışırken somut bir sayı (ör. 6k + 4 için 4 ya da 10) seçerek sonucu kontrol edin.
3. **Bölme bağıntısı soruları:** Bölünen, bölen, bölüm ve kalan arasında verilen ilişkilerle denklem kurma. Kalanın bölenden küçük olma koşulunu mutlaka kontrol edin.
4. **Birler basamağı ve kuvvet kalanı soruları:** Çevrimi bulun, üssü çevrim uzunluğuna bölün; kalan 0 ise son elemanı alın.
5. **Bölen sayısı soruları:** Asal çarpanlara ayırın; sorunun hangi bölen türünü (pozitif, tam, tek, çift, asal olmayan) istediğini altını çizerek okuyun.
6. **Sayma soruları:** Tam kısım alın; "ya da" sorularında ortak katları EKOK ile bulup bir kez çıkarın.

### Zaman kazandıran stratejiler

- **Seçeneklerden geriye gitme:** Bilinmeyen rakam sorularında seçeneklerdeki değerleri sayıya yerleştirip kuralı kontrol etmek çoğu zaman en hızlı yoldur.
- **İki kural, iki kontrol:** Bileşik bölenli sorularda bulduğunuz sayıyı her iki çarpanla da ayrı ayrı kontrol edin; tek koşulu sağlayan sayılar seçeneklerde tuzak olarak bulunur.
- **Doğrudan bölmeyle sağlama:** Bulduğunuz sonucu, süre elverdiğinde bir kez doğrudan bölerek doğrulayın.

### Çalışma önerisi

- Her kuralın gerekçesini (10'un kuvvetlerinin kalanı) bir kez kâğıt üzerinde kendiniz çıkarın; bu, kuralı unutmanızı önler ve kalan sorularında size esneklik kazandırır.
- 2, 3, 7 ve 8'in birler basamağı çevrimlerini ezberleyin.
- Bu uygulamadaki hap bilgi kartlarıyla kuralları tekrar edin, ardından EBOB-EKOK konusuna geçin; asal çarpanlara ayırma becerisi orada doğrudan kullanılacaktır.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın sayılar ve cebir öğrenme alanındaki ilgili kazanımları ile ÖSYM'nin TYT ve KPSS Temel Matematik kapsamı esas alınarak, yerleşik sayılar kuramı bilgisi (bölme algoritması, aritmetiğin temel teoremi, Legendre yöntemi) doğrultusunda özgün olarak hazırlanmıştır. Örnek sorular özgündür; her sonuç doğrudan bölme ya da ikinci bir yöntemle kontrol edilmiştir.
:::
