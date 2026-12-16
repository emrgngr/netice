:::bilgi Bu konuda neler öğreneceksiniz?
- Karmaşık sayıların güncel AYT kapsamındaki yeri (kapsam notu)
- Sanal birim i, negatif sayıların karekökü ve √a·√b kuralının sınırı
- i'nin kuvvetleri ve dörtlü döngü; ardışık kuvvetlerin toplamı
- Karmaşık sayı, gerçel kısım, sanal kısım; gerçek sayı ve saf sanal sayı koşulları; eşitlik
- Eşlenik ve özellikleri
- Diskriminantı negatif olan ikinci dereceden denklemlerin karmaşık kökleri ve Vieta bağıntıları
- İleri düzey (ÖABT): dört işlem, modül, karmaşık düzlem, uzaklık ve geometrik yerler, kutupsal biçime kısa giriş
:::

## 1. Kapsam Notu ve Karmaşık Sayıya Neden İhtiyaç Duyulur?

### Güncel AYT kapsamı

YKS'ye giren adayların öğrenim gördüğü Ortaöğretim Matematik Dersi Öğretim Programı'nda (2018) karmaşık sayılar **ayrı bir ünite değildir.** Konu, 10. sınıf ikinci dereceden denklemler ünitesinde, diskriminantı negatif olan denklemlerin köklerini ifade etmek için tanıtılır: sanal birim i, a + bi gösterimi ve eşlenik. Programın açıklamalarına göre karmaşık sayılarla işlemlere (dört işlem, modül, karmaşık düzlem) girilmez. Bu nedenle:

- **AYT için çekirdek:** i ve kuvvetleri, a + bi biçimi, gerçel–sanal kısım, eşitlik, eşlenik, Δ < 0 iken karmaşık kökler ve bu köklerle Vieta bağıntıları (Bölüm 2–6).
- **ÖABT ve ileri düzey:** dört işlem, modül, karmaşık düzlem ve geometrik yerler, kutupsal biçim (Bölüm 7–9). Ortaöğretim matematik öğretmenliği alan bilgisinde bu başlıklar beklenen temel bilgidir; ayrıca üniversite matematiğinin önkoşuludur.

2024'te uygulamaya giren Türkiye Yüzyılı Maarif Modeli öğretim programı sınıf sınıf yürürlüğe girmektedir; bu programla mezun olacak adayların sınav kapsamı ÖSYM kılavuzundan ayrıca kontrol edilmelidir. Her yıl sınavdan önce ÖSYM'nin yayımladığı kılavuz ve MEB programı esas alınmalıdır.

### Neden yeni bir sayı kümesi?

x² + 1 = 0 denkleminin gerçek sayılarda çözümü yoktur, çünkü hiçbir gerçek sayının karesi negatif değildir. Matematikçiler bu denklemi çözülebilir kılmak için karesi −1 olan yeni bir sayı tanımlamıştır. Bu genişleme, her ikinci dereceden denklemin (hatta her polinom denkleminin) kökünü ifade etmeyi mümkün kılar ve elektrik mühendisliğinden sinyal işlemeye kadar pek çok alanda doğal bir dil olarak kullanılır.

**Sınav ipucu:** AYT'ye hazırlanıyorsanız Bölüm 2–6'yı eksiksiz çalışın; özellikle "kökü 2 + 3i olan gerçek katsayılı denklem" kalıbı ikinci dereceden denklemler sorularının içinde karşınıza çıkabilir. ÖABT'ye hazırlanıyorsanız konunun tamamı kapsamınızdadır.

## 2. Sanal Birim ve Negatif Sayıların Karekökü

### Tanım

**i² = −1** eşitliğini sağlayan sayıya **sanal birim** denir. a > 0 olmak üzere

**√−a = i·√a**

yazılır. Örneğin √−16 = 4i, √−7 = i√7, √−12 = 2i√3.

### √a·√b kuralının sınırı

Gerçek sayılarda a ≥ 0 ve b ≥ 0 iken √a·√b = √(ab) kuralı geçerlidir. Bu kural **iki sayı da negatifken geçerli değildir.**

- Doğru: √−4·√−9 = (2i)(3i) = 6i² = −6
- Yanlış: √−4·√−9 = √36 = 6

Kural: negatif sayıların karekökleri **önce i ile yazılır**, sonra işlem yapılır.

:::ornek Örnek 1 — Negatif sayıların karekökleri
√−25 + √−49 − √−4 ifadesinin değeri aşağıdakilerden hangisidir?

A) 10
B) −10i
C) 14i
D) √−70
E) 10i
---
Her kök ayrı ayrı yazılır: √−25 = 5i, √−49 = 7i, √−4 = 2i.

Toplam 5i + 7i − 2i = **10i**, yanıt **E**.

D seçeneği kökleri birleştiren öğrencinin hatasıdır; gerçek sayılarda da √25 + √49 − √4 ≠ √70'tir. A seçeneği ise i'yi unutmaktır.
:::

:::dikkat Sık yapılan hata: √−a·√−b = √ab yazmak
Bu hata hem sınavda hem de "ispat" görünümlü yanıltıcı akıl yürütmelerde karşınıza çıkar: −1 = i·i = √−1·√−1 = √((−1)(−1)) = √1 = 1 gibi bir zincir, işte bu kuralın yanlış kullanılmasından doğar. Negatif sayıların karekökünü daima önce i ile yazın.
:::

**Sınav ipucu:** "√−a" gördüğünüz anda i√a'ya çevirin; işlemin geri kalanını bu biçimle yapın. Bu tek alışkanlık, bu konudaki kavram yanılgısı sorularının hepsini çözer.

## 3. i'nin Kuvvetleri

### Dörtlü döngü

| Kuvvet | Değer |
|---|---|
| i¹ | i |
| i² | −1 |
| i³ | −i |
| i⁴ | 1 |
| i⁵ | i (döngü yeniden başlar) |

n doğal sayısı 4'e bölündüğünde kalan k ise **iⁿ = iᵏ**'dir. Kalan 0 ise iⁿ = 1.

- i¹⁰¹: 101 = 4·25 + 1 → i
- i⁸⁸: kalan 0 → 1
- i²⁰²⁶: 2026 = 4·506 + 2 → −1

### Negatif kuvvetler

1/i = i/i² = −i olduğundan i⁻¹ = −i, i⁻² = −1, i⁻³ = i, i⁻⁴ = 1. Kısaca i⁻ⁿ = i^(4k − n) yazılabilir; örneğin i⁻³ = i¹ = i.

### Ardışık kuvvetlerin toplamı

Ardışık **dört** kuvvetin toplamı daima sıfırdır: iⁿ + iⁿ⁺¹ + iⁿ⁺² + iⁿ⁺³ = iⁿ(1 + i − 1 − i) = 0. Uzun toplamlarda tam döngüler atılır, artan terimler toplanır.

:::ornek Örnek 2 — Uzun toplam
i + i² + i³ + … + i²⁰²⁶ toplamı aşağıdakilerden hangisidir?

A) 0
B) i
C) −1
D) −1 + i
E) 1 + i
---
2026 = 4·506 + 2. İlk 4·506 = 2024 terim tam döngülerden oluşur ve toplamları 0'dır.

Geriye i²⁰²⁵ + i²⁰²⁶ kalır: 2025'in kalanı 1, 2026'nın kalanı 2. Toplam i + (−1) = **−1 + i**, yanıt **D**.

A seçeneği terim sayısının 4'ün katı olduğunu sanan öğrencinin hatasıdır. Terim sayısı ile son kuvvet bu soruda aynıdır (ilk terim i¹); toplam i⁰'dan başlasaydı terim sayısı bir fazla olurdu.
:::

**Sınav ipucu:** Kuvvetin yalnız son iki basamağına bakarak 4'e bölümden kalanı bulabilirsiniz (100, 4'ün katıdır): i²⁰²⁷ için 27'nin kalanı 3'tür, sonuç −i.

## 4. Karmaşık Sayı, Gerçel ve Sanal Kısım, Eşitlik

### Tanım

a ve b gerçek sayılar olmak üzere **z = a + bi** biçimindeki sayılara **karmaşık sayı** denir. Karmaşık sayılar kümesi ℂ ile gösterilir.

- **Re(z) = a**: gerçel (reel) kısım
- **Im(z) = b**: sanal (imajiner) kısım. Sanal kısım **b sayısıdır, bi değildir.**

| Koşul | z'nin türü | Örnek |
|---|---|---|
| b = 0 | Gerçek sayı | 5 = 5 + 0i |
| a = 0, b ≠ 0 | Saf sanal sayı | −3i |
| a = 0, b = 0 | Sıfır | 0 |
| b ≠ 0 | Gerçek olmayan karmaşık sayı | 2 − i |

Her gerçek sayı sanal kısmı sıfır olan bir karmaşık sayıdır; bu yüzden **ℝ ⊂ ℂ**.

### Eşitlik

İki karmaşık sayı, gerçel kısımları ve sanal kısımları ayrı ayrı eşitse eşittir:

**a + bi = c + di ⇔ a = c ve b = d**

Bu ilke, içinde bilinmeyen bulunan karmaşık bir denklemi iki gerçek denkleme ayırır. Karmaşık sayılarda "büyüktür–küçüktür" sıralaması tanımlı değildir; 2 + i > 1 + i gibi bir ifade anlamsızdır.

:::ornek Örnek 3 — Eşitlikten bilinmeyen bulma
x ve y gerçek sayılar olmak üzere (x − y) + (x + y)i = 4 + 6i eşitliği sağlandığına göre x·y çarpımı kaçtır?

A) 1
B) 4
C) 5
D) 6
E) 24
---
Gerçel kısımlar: x − y = 4. Sanal kısımlar: x + y = 6.

Toplanırsa 2x = 10 → x = 5, y = 1. Çarpım **5**, yanıt **C**.

E seçeneği gerçel ve sanal kısımları çarpan (4·6) öğrencinin hatasıdır. Eşitlikte i'li terimler yalnız i'li terimlerle eşleştirilir.
:::

:::ornek Örnek 4 — Saf sanal olma koşulu
z = (m² − 9) + (m − 3)i karmaşık sayısı saf sanal olduğuna göre z aşağıdakilerden hangisidir?

A) 6i
B) −6i
C) 0
D) −3i
E) 3i
---
Saf sanal: gerçel kısım 0, sanal kısım sıfırdan farklı.

m² − 9 = 0 → m = 3 ya da m = −3. m = 3 iken sanal kısım m − 3 = 0 olur ve z = 0 çıkar; 0 saf sanal kabul edilmez. Bu yüzden m = −3.

z = 0 + (−6)i = **−6i**, yanıt **B**. C seçeneği m = 3'ü eleme adımını atlayan öğrencinin hatasıdır.
:::

**Sınav ipucu:** "Gerçek sayıdır" koşulu sanal kısmı, "saf sanaldır" koşulu gerçel kısmı sıfıra eşitler. Saf sanal koşulunda sanal kısmın sıfırdan farklı olduğunu denetlemeyi unutmayın; bu, sınavın sevdiği eleme adımıdır.

## 5. Eşlenik

### Tanım ve özellikler

z = a + bi'nin **eşleniği** z̄ = a − bi'dir: gerçel kısım aynı kalır, sanal kısmın işareti değişir.

- z + z̄ = 2a (gerçek sayı)
- z − z̄ = 2bi (0 ya da saf sanal)
- **z·z̄ = a² + b²** (negatif olmayan gerçek sayı)
- Eşleniğin eşleniği kendisidir: (z̄)̄ = z.
- z gerçek sayı ⇔ z = z̄.
- Toplamın, farkın, çarpımın ve bölümün eşleniği, eşleniklerin toplamı, farkı, çarpımı ve bölümüdür.

z·z̄ = a² + b² özelliği bölme işleminin ve modül kavramının temelidir: bir karmaşık sayıyı eşleniğiyle çarpmak onu gerçek sayıya dönüştürür.

:::ornek Örnek 5 — Eşlenik işlemleri
z = 2 − 5i olduğuna göre z·z̄ + (z − z̄)·i ifadesinin değeri kaçtır?

A) 19
B) 29
C) 39
D) 29 − 10i
E) 49
---
z·z̄ = 2² + 5² = 29.

z − z̄ = (2 − 5i) − (2 + 5i) = −10i; (−10i)·i = −10i² = 10.

Toplam 29 + 10 = **39**, yanıt **C**. A seçeneği −10i² ifadesini −10 alan öğrencinin hatasıdır. D seçeneği ise (z − z̄)'yi i ile çarpmayı unutmaktır.
:::

:::ornek Örnek 6 — Eşlenikli denklem
z = a + bi olmak üzere 2z − z̄ = 3 + 9i eşitliği sağlandığına göre a + b toplamı kaçtır?

A) 3
B) 4
C) 5
D) 6
E) 12
---
2z − z̄ = 2a + 2bi − a + bi = a + 3bi.

Eşitlikten a = 3 ve 3b = 9 → b = 3. Toplam **6**, yanıt **D**.

z̄'nin sanal kısmını +b alıp 2b − b = b yazan öğrenci b = 9 bulur ve 12'ye (E) ulaşır. Eşlenikteki eksi işareti, çıkarma işlemiyle birleşince artıya döner.
:::

**Sınav ipucu:** Eşlenikli denklemlerde z = a + bi ve z̄ = a − bi yazıp her şeyi gerçel ve sanal kısım olarak toplayın; sonra iki gerçek denklem çözün. Bu şablon, bu türdeki hemen her soruyu çözer.

## 6. İkinci Dereceden Denklemin Karmaşık Kökleri

Bu bölüm, karmaşık sayıların AYT'deki asıl kullanım alanıdır.

### Δ < 0 durumu

Gerçek katsayılı ax² + bx + c = 0 denkleminde **Δ = b² − 4ac < 0** ise gerçek kök yoktur; kökler

**x₁,₂ = (−b ± i√(−Δ)) / (2a)**

biçimindedir. Bu iki kök **birbirinin eşleniğidir**: biri p + qi ise diğeri p − qi'dir.

### Vieta bağıntıları karmaşık köklerde de geçerlidir

Kökler p ± qi ise:

- x₁ + x₂ = 2p = −b/a
- x₁·x₂ = p² + q² = c/a

Buradan önemli bir kalıp çıkar: kökü p + qi olan, baş katsayısı 1 olan gerçek katsayılı denklem

**x² − 2p·x + (p² + q²) = 0**

:::ornek Örnek 7 — Karmaşık kökleri bulma
2x² − 2x + 5 = 0 denkleminin kökleri aşağıdakilerden hangisidir?

A) 1/2 ± (3/2)i
B) 1 ± 3i
C) −1/2 ± (3/2)i
D) 1/2 ± 3i
E) 1 ± 6i
---
Δ = 4 − 40 = −36. √Δ = 6i.

x = (2 ± 6i)/4 = **1/2 ± (3/2)i**, yanıt **A**.

B seçeneği payı 2'ye bölüp paydadaki 4'ü 2 sanan öğrencinin hatasıdır. Denetim: kökler toplamı 1 = −(−2)/2 ✓, çarpımı 1/4 + 9/4 = 5/2 = 5/2 ✓.
:::

:::ornek Örnek 8 — Kökü verilen denklem
Gerçek katsayılı x² + mx + n = 0 denkleminin köklerinden biri 2 + i√3 olduğuna göre m + n toplamı kaçtır?

A) 3
B) 11
C) −3
D) 7
E) 1
---
Diğer kök eşlenik: 2 − i√3.

Toplam 4 = −m → m = −4. Çarpım 4 + 3 = 7 = n.

m + n = **3**, yanıt **A**. B seçeneği m'yi +4 alan öğrencinin hatasıdır. Kısa yol: m + n = f(1) − 1; f(1) = (1 − 2)² + 3 = 4, sonuç 4 − 1 = 3.
:::

:::ornek Örnek 9 — Köklerin gerçek olmaması koşulu
x² − 2mx + 4m − 3 = 0 denkleminin kökleri gerçek sayı olmadığına göre m'nin alabileceği tam sayı değeri kaçtır?

A) 0
B) 1
C) 3
D) 2
E) 4
---
Gerçek kök olmaması için Δ < 0. b = −2m çift olduğundan Δ' = m² − (4m − 3) = m² − 4m + 3 < 0 → (m − 1)(m − 3) < 0 → 1 < m < 3.

Tek tam sayı **2**, yanıt **D**. B ve C seçenekleri uç noktalardır; m = 1 ya da m = 3 iken Δ = 0 olur ve çakışık gerçek kök vardır.
:::

:::dikkat Sık yapılan hata: katsayılar gerçek değilken eşlenik kök kuralını uygulamak
"Karmaşık kökler eşlenik çift oluşturur" kuralı yalnız **gerçek katsayılı** denklemler için geçerlidir. Örneğin x² − 3ix − 2 = 0 denkleminin kökleri i ve 2i'dir; bunlar birbirinin eşleniği değildir. Sorularda "a ve b gerçek sayılar olmak üzere" ifadesi bu kuralın kullanılabileceğini söyler.
:::

**Sınav ipucu:** "Kökü p + qi" ifadesini görünce aklınıza hemen iki sayı gelsin: toplam 2p ve çarpım p² + q². Soru katsayıları ya da onların bir bileşimini sorar; kökleri yerine koyup açmaya gerek kalmaz.

## 7. Karmaşık Sayılarda Dört İşlem (İleri Düzey)

Bu bölümden itibaren anlatılanlar ÖABT ve ileri düzey hazırlık içindir.

### Toplama ve çıkarma

Gerçel ve sanal kısımlar ayrı ayrı toplanır ya da çıkarılır:

(a + bi) ± (c + di) = (a ± c) + (b ± d)i

### Çarpma

Dağılma özelliği uygulanır ve i² = −1 yazılır:

(a + bi)(c + di) = (ac − bd) + (ad + bc)i

Sık kullanılan sonuçlar: (1 + i)² = 2i, (1 − i)² = −2i, (a + bi)(a − bi) = a² + b².

:::ornek Örnek 10 — Çarpma
(3 − 2i)(4 + i) çarpımı aşağıdakilerden hangisidir?

A) 14 − 5i
B) 10 − 5i
C) 12 − 2i
D) 14 + 5i
E) 10 + 11i
---
3·4 + 3i − 8i − 2i² = 12 − 5i + 2 = **14 − 5i**, yanıt **A**.

B seçeneği −2i²'yi −2 alan öğrencinin hatasıdır. C seçeneği gerçel kısımları ve sanal kısımları ayrı ayrı çarpmaktır (3·4 ve −2·1); çarpmada dört terim oluşur.
:::

### Bölme

Pay ve payda, **paydanın eşleniğiyle** çarpılır; payda c² + d² gerçek sayısına dönüşür:

(a + bi)/(c + di) = (a + bi)(c − di) / (c² + d²)

Akılda tutulacak sonuçlar: 1/i = −i, (1 + i)/(1 − i) = i, (1 − i)/(1 + i) = −i.

:::ornek Örnek 11 — Bölme
(5 + 5i)/(2 + i) bölümü aşağıdakilerden hangisidir?

A) 1 + 3i
B) 3 − i
C) 3 + i
D) 5 + i
E) 2 + 2i
---
Payda eşleniği 2 − i ile çarpılır.

Pay: (5 + 5i)(2 − i) = 10 − 5i + 10i − 5i² = 15 + 5i. Payda: 4 + 1 = 5.

Sonuç (15 + 5i)/5 = **3 + i**, yanıt **C**. Denetim: (3 + i)(2 + i) = 6 + 3i + 2i + i² = 5 + 5i ✓. A seçeneği payı paydanın eşleniği yerine kendisiyle (2 + i) çarpan öğrencinin sonucudur: (5 + 5i)(2 + i) = 5 + 15i, 5'e bölünce 1 + 3i.
:::

**Sınav ipucu:** Bölme sonucunu seçeneklerle çarparak denetlemek, bölmeyi yeniden yapmaktan hızlıdır. Bölen ile seçeneği çarptığınızda bölüneni bulmalısınız.

## 8. Modül ve Karmaşık Düzlem (İleri Düzey)

### Karmaşık düzlem

z = a + bi sayısı düzlemde **(a, b)** noktasıyla gösterilir. Yatay eksen **gerçel eksen**, düşey eksen **sanal eksen**dir. Bu gösterimde:

- z̄, z'nin gerçel eksene göre simetriğidir.
- −z, z'nin orijine göre simetriğidir.
- z₁ + z₂, vektörlerin toplamı gibi paralelkenar kuralıyla bulunur.

### Modül

z = a + bi'nin **modülü** (mutlak değeri):

**|z| = √(a² + b²)**

|z|, z'ye karşılık gelen noktanın orijine uzaklığıdır. Özellikler:

- |z| = |z̄| = |−z|
- z·z̄ = |z|²
- |z₁·z₂| = |z₁|·|z₂|, |z₁/z₂| = |z₁|/|z₂|, |zⁿ| = |z|ⁿ
- |z₁ + z₂| ≤ |z₁| + |z₂| (üçgen eşitsizliği); genelde eşit değildir.

:::ornek Örnek 12 — Modülün çarpım özelliği
z = (1 + i)⁴·(3 − 4i)/(2i) olduğuna göre |z| kaçtır?

A) 5
B) 20
C) 5√2
D) 40
E) 10
---
Modül çarpma, bölme ve kuvvetle uyumludur:

|z| = |1 + i|⁴·|3 − 4i|/|2i| = (√2)⁴·5/2 = 4·5/2 = **10**, yanıt **E**.

B seçeneği |2i| ile bölmeyi unutan öğrencinin hatasıdır. Sayıyı açıp a + bi biçimine getirmek mümkündür ama gereksizdir.
:::

:::ornek Örnek 13 — Modüllü denklem
z + |z| = 2 + 8i olduğuna göre |z| kaçtır?

A) 8
B) 13
C) 15
D) 17
E) 289
---
z = a + bi. |z| gerçek sayı olduğundan sanal kısımlar: b = 8. Gerçel kısımlar: a + √(a² + 64) = 2.

√(a² + 64) = 2 − a → a² + 64 = 4 − 4a + a² → 4a = −60 → a = −15. (2 − a = 17 > 0 olduğundan kök geçerlidir.)

z = −15 + 8i, |z| = √(225 + 64) = **17**, yanıt **D**. C seçeneği a'nın mutlak değerini cevap sanan öğrencinin hatasıdır.
:::

:::ornek Örnek 14 — Modül özellikleri (öncüllü)
z₁ ve z₂ karmaşık sayıları için;

I. |z₁ + z₂| = |z₁| + |z₂|
II. |z₁·z₂| = |z₁|·|z₂|
III. |z̄₁| = |z₁|

eşitliklerinden hangileri her zaman doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve II
D) II ve III
E) I, II ve III
---
I: Karşı örnek: z₁ = 1, z₂ = −1 için |0| = 0 ama |1| + |−1| = 2. Her zaman doğru değildir; genel olarak |z₁ + z₂| ≤ |z₁| + |z₂|'dir.

II: Modül çarpmayla uyumludur; doğru.

III: Eşlenik, gerçel eksene göre simetriktir; orijine uzaklık değişmez; doğru.

Yanıt **D**.
:::

### Uzaklık ve geometrik yerler

|z₁ − z₂|, düzlemde z₁ ve z₂ noktaları arasındaki uzaklıktır. Bu yorumla:

- |z − z₀| = r: merkezi z₀, yarıçapı r olan **çember**
- |z − z₀| < r: çemberin içi (açık daire)
- |z − z₀| ≤ r: **daire** (çember ve içi)
- |z − z₁| = |z − z₂|: z₁ ve z₂'yi birleştiren doğru parçasının **orta dikmesi**

Önemli: |z − 1 + 2i| ifadesinde merkez 1 − 2i, yani (1, −2) noktasıdır; ifadeyi |z − (1 − 2i)| biçimine getirmek merkez hatasını önler.

:::ornek Örnek 15 — Geometrik yerin alanı
Karmaşık düzlemde |z − 1 + 2i| ≤ 2 koşulunu sağlayan z sayılarının oluşturduğu bölgenin alanı kaç birimkaredir?

A) 2π
B) π
C) 4π
D) 8π
E) 16π
---
|z − 1 + 2i| = |z − (1 − 2i)|. Koşul, (1, −2) merkezli ve yarıçapı 2 olan dairenin (çember ve içi) belirttiği bölgedir.

Alan π·2² = **4π**, yanıt **C**. E seçeneği yarıçapı 4 alan öğrencinin hatasıdır. Merkezin yeri alanı etkilemez; ama bölgeyi çizmek istenirse merkez (−1, 2) değil (1, −2)'dir.
:::

:::dikkat Sık yapılan hata: |z − a + bi| ifadesinde merkezi yanlış okumak
|z − 3 + i| = 2 çemberinin merkezi (3, −1)'dir, (3, 1) değil. İfadeyi her zaman |z − (merkez)| biçiminde yazın: z − 3 + i = z − (3 − i). Benzer biçimde |z + 2| = 1 çemberinin merkezi (−2, 0)'dır.
:::

**Sınav ipucu:** Modül sorularında sayıyı açmadan önce çarpım–bölüm özelliğini düşünün. Geometrik yer sorularında |z − z₀| ifadesini "z ile z₀ arasındaki uzaklık" diye okumak, sorunun yarısını çözer.

## 9. Kutupsal Biçime Kısa Giriş (ÖABT)

Sıfırdan farklı z = a + bi sayısı, modülü r = |z| ve gerçel eksenle yaptığı açı θ (argüman) ile

**z = r(cos θ + i·sin θ)**

biçiminde yazılabilir; burada cos θ = a/r ve sin θ = b/r'dir. Bu biçimin en büyük kolaylığı çarpma ve kuvvet almadadır:

- Çarpımda modüller çarpılır, argümanlar toplanır.
- Bölümde modüller bölünür, argümanlar çıkarılır.
- **De Moivre:** zⁿ = rⁿ(cos nθ + i·sin nθ).

Bu kalıp, (1 + i)⁸ ya da (1 + i√3)⁶ gibi yüksek kuvvetleri birkaç satırda hesaplamayı sağlar ve ÖABT alan bilgisinde beklenir.

:::ornek Örnek 16 — De Moivre
z = 1 + i√3 olduğuna göre z⁶ aşağıdakilerden hangisidir?

A) −64
B) 64i
C) 32
D) 64
E) −64i
---
r = √(1 + 3) = 2. cos θ = 1/2, sin θ = √3/2 → θ = 60°.

z⁶ = 2⁶(cos 360° + i·sin 360°) = 64(1 + 0i) = **64**, yanıt **D**.

A seçeneği z³ = −8 bulduktan sonra z⁶'yı −64 sanan öğrencinin hatasıdır; (−8)² = 64'tür. Denetim: z² = 1 + 2i√3 − 3 = −2 + 2i√3; z³ = z²·z = (−2 + 2i√3)(1 + i√3) = −2 − 2i√3 + 2i√3 − 6 = −8; z⁶ = (−8)² = 64 ✓.
:::

**Sınav ipucu:** Kuvveti 4'ten büyük olan sorularda önce (1 ± i)² = ±2i gibi küçük kuvvetleri bulun ya da kutupsal biçime geçin. Doğrudan binom açılımı neredeyse her zaman yanlış yoldur.

## 10. Özet Tablo

| Kavram | Kural |
|---|---|
| Sanal birim | i² = −1; √−a = i√a (a > 0) |
| i'nin kuvvetleri | n'nin 4'e bölümünden kalan: 0 → 1, 1 → i, 2 → −1, 3 → −i |
| Ardışık dört kuvvet | Toplam 0 |
| Karmaşık sayı | z = a + bi; Re z = a, Im z = b |
| Eşitlik | Gerçel ve sanal kısımlar ayrı ayrı eşit |
| Eşlenik | z̄ = a − bi; z + z̄ = 2a; z·z̄ = a² + b² |
| Δ < 0 | Kökler (−b ± i√(−Δ))/(2a), eşlenik çift |
| Kökü p + qi olan denklem | x² − 2px + p² + q² = 0 |
| Bölme | Paydanın eşleniğiyle genişletme |
| Modül | √(a² + b²); çarpımın modülü modüllerin çarpımı |
| Uzaklık | z₁ − z₂ farkının modülü |
| Çember | z − z₀ farkının modülü r'ye eşit |
| De Moivre | zⁿ = rⁿ(cos nθ + i sin nθ) |

:::akilda Akılda kalsın
Karmaşık sayılarda her şey iki kurala dayanır: **i² = −1** ve **gerçel ile sanal kısımlar ayrı ayrı işlenir.** AYT'de konu, Δ < 0 olan denklemlerin kökleri ve eşlenik kök kuralıyla karşınıza çıkar: kökü p + qi ise toplam 2p, çarpım p² + q². İleri düzeyde ise modülü "orijine uzaklık", |z₁ − z₂|'yi "iki nokta arası uzaklık" diye okumak, geometrik yer sorularını analitik geometri sorularına çevirir.
:::

**Sınav ipucu:** Tablodaki "Kökü p + qi olan denklem" satırını ve i'nin kuvvetleri döngüsünü ezbere bilin; AYT kapsamındaki soruların büyük çoğunluğu bu iki satırla çözülür.

## 11. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **i'nin kuvvetleri:** Tek kuvvet ya da uzun toplam; kalan hesabı ve tam döngülerin atılması.
2. **Kavram yanılgısı:** √−a·√−b, sanal kısmın b olduğu, i'nin gerçek sayı olmadığı.
3. **Eşitlik ve eşlenikli denklemler:** z = a + bi yazılarak iki gerçek denklem kurulur.
4. **Gerçek / saf sanal olma koşulu:** Parametre bulunur, eleme adımı yapılır.
5. **Δ < 0 kökler:** Kökleri bulma, köklerden denklem kurma, Vieta ile ifade hesaplama.
6. **(İleri)** Dört işlem, modül, uzaklık ve geometrik yer, kutupsal biçim.

### Zaman kazandıran stratejiler

- **Kalıp ezberi:** (1 + i)² = 2i, (1 − i)² = −2i, (1 + i)/(1 − i) = i, 1/i = −i.
- **Vieta önceliği:** Karmaşık köklü denklemlerde kökleri açıkça yazmadan toplam ve çarpımla çalışın.
- **Seçenekten geri çarpma:** Bölme sorularında seçeneği bölenle çarpıp bölüneni elde edip etmediğinize bakın.
- **Modülde özellik:** Çarpım ve bölüm biçimindeki sayılarda modülü parça parça alın.

### Çalışma önerisi

- Önce i'nin kuvvetlerini ve Δ < 0 durumunu ikinci dereceden denklemler konusuyla birlikte çalışın; AYT için bu yeterli çekirdektir.
- ÖABT adayıysanız modül ve geometrik yer sorularını analitik geometri (çember, orta dikme) bilgisiyle birleştirin; ardından kutupsal biçim ve De Moivre ile yüksek kuvvetleri çalışın.
- Her yıl ÖSYM kılavuzunda AYT kapsamının değişip değişmediğini kontrol edin; program değişikliklerinde ilk etkilenen başlıklardan biri bu konudur.

**Sınav ipucu:** Karmaşık sayılar sorusunda takıldığınızda her şeyi a + bi biçimine getirip gerçel ve sanal kısımları ayırın; bu "kaba kuvvet" yolu uzun olsa da her zaman sonuca götürür.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın (2018) 10. sınıf ikinci dereceden denklemler ünitesinde yer alan karmaşık sayı kavramı ve eşlenik ile ilgili kazanımlar, ÖSYM'nin YKS AYT Matematik kapsamı (ortaöğretim programına dayalı) ve ÖABT Matematik alan bilgisinde beklenen karmaşık sayılar konuları esas alınarak, yerleşik matematik bilgisi doğrultusunda özgün olarak hazırlanmıştır. Güncel programda karmaşık sayılarla dört işlem, modül ve karmaşık düzlem ayrı kazanım olarak yer almadığından bu bölümler ileri düzey ve ÖABT için ayrılmıştır; kapsamın her sınav yılı ÖSYM kılavuzu ve yürürlükteki MEB programından doğrulanması önerilir. Örnek soruların tamamı özgündür.
:::
