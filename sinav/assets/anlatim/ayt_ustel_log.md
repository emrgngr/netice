:::bilgi Bu konuda neler öğreneceksiniz?
- Üstel fonksiyon f(x) = aˣ: tanım ve görüntü kümesi, artan–azalan olma koşulu, grafiği ve ötelemeleri
- Logaritmanın tanımı, tanımlı olma koşulları ve logaritma ile üstel ifade arasında geçiş
- Logaritmanın özellikleri: çarpım, bölüm, kuvvet, a^(logₐ x) = x
- Taban değiştirme kuralı, zincir kuralı; onluk logaritma, e sayısı ve doğal logaritma (ln)
- Logaritma fonksiyonu ve grafiği; üstel ve logaritma fonksiyonlarının birbirinin tersi olması
- Üstel ve logaritmik denklemler; değişken değiştirme ve kök denetimi
- Üstel ve logaritmik eşitsizlikler; tabana göre yön kuralı
- Uygulamalar: bileşik faiz, nüfus ve bakteri büyümesi, yarı ömür, pH, deprem büyüklüğü, ses düzeyi, basamak sayısı
:::

Logaritma, 12. sınıf programının ve AYT Matematiğin en çok soru üreten konularından biridir. Hem doğrudan özellik ve denklem soruları hem de gerçek yaşam bağlamlı modelleme soruları bu konudan gelir. Ayrıca türev ve integral konularında eˣ ve ln x fonksiyonları sürekli karşınıza çıkacaktır.

## 1. Üstel Fonksiyon

### Üslü ifadeler hatırlatma

a, b > 0 ve m, n gerçek sayılar olmak üzere: aᵐ·aⁿ = aᵐ⁺ⁿ, aᵐ/aⁿ = aᵐ⁻ⁿ, (aᵐ)ⁿ = aᵐⁿ, (ab)ⁿ = aⁿbⁿ, a⁰ = 1, a⁻ⁿ = 1/aⁿ, a^(m/n) = ⁿ√(aᵐ). Üstel ve logaritmik denklemlerin çoğu bu kuralların doğru kullanımına dayanır.

### Tanım

a > 0 ve a ≠ 1 olmak üzere

**f(x) = aˣ**

fonksiyonuna **üstel fonksiyon** denir. Tabanın koşulları önemlidir: a = 1 ise fonksiyon sabit (1ˣ = 1) olur; a ≤ 0 ise aˣ birçok x için tanımsızdır (ör. (−4)^(1/2)).

### Özellikler

| Özellik | a > 1 | 0 < a < 1 |
|---|---|---|
| Tanım kümesi | ℝ | ℝ |
| Görüntü kümesi | (0, ∞) | (0, ∞) |
| Sabit nokta | (0, 1) | (0, 1) |
| Monotonluk | Artan | Azalan |
| Yatay asimptot | y = 0 (x → −∞) | y = 0 (x → +∞) |

- Üstel fonksiyon **bire birdir**: aᵘ = aᵛ ⇔ u = v. Üstel denklemlerin çözüm ilkesi budur.
- y = aˣ ile y = (1/a)ˣ grafikleri y eksenine göre simetriktir.
- Üstel fonksiyon **hiçbir zaman sıfır ya da negatif olmaz**; bu yüzden grafiği x eksenini kesmez.

### Ötelemeler

f(x) = a^(x − h) + k fonksiyonunda grafik h birim sağa, k birim yukarı ötelenir. Yatay asimptot y = k, görüntü kümesi (k, ∞) olur; y eksenini kestiği nokta f(0) = a⁻ʰ + k'dir.

:::ornek Örnek 1 — Üstel grafik yorumu
f(x) = (1/2)ˣ + 2 fonksiyonu ile ilgili aşağıdaki ifadelerden hangisi yanlıştır?

A) Azalandır.
B) y eksenini (0, 3) noktasında keser.
C) y = 2 doğrusu yatay asimptotudur.
D) Görüntü kümesi (2, ∞) aralığıdır.
E) x eksenini bir noktada keser.
---
Taban 1/2 < 1 olduğundan fonksiyon azalandır (A doğru). f(0) = 1 + 2 = 3 (B doğru). (1/2)ˣ > 0 olduğundan f(x) > 2'dir: görüntü (2, ∞) ve asimptot y = 2 (C ve D doğru).

f(x) > 2 > 0 olduğundan grafik x eksenini **hiç kesmez**; yanlış ifade **E**'dir. Yukarı ötelenmiş bir üstel fonksiyon, öteleme miktarı pozitifse x eksenine ulaşamaz; f(x) = 2ˣ − 4 gibi aşağı ötelemelerde ise x eksenini tam bir noktada keser.
:::

:::ornek Örnek 2 — Artan olma koşulu
f(x) = (2m − 1)ˣ fonksiyonu artan bir üstel fonksiyon olduğuna göre m'nin alabileceği en küçük tam sayı değeri kaçtır?

A) 0
B) 1
C) 2
D) 3
E) 1/2
---
Artan üstel fonksiyon için taban 1'den büyük olmalıdır: 2m − 1 > 1 → m > 1.

En küçük tam sayı **2**, yanıt **C**. B seçeneği eşitliği dahil eden öğrencinin hatasıdır: m = 1 iken taban 1 olur ve f(x) = 1 sabit fonksiyondur, üstel fonksiyon değildir. Azalan olsaydı koşul 0 < 2m − 1 < 1, yani 1/2 < m < 1 olurdu.
:::

**Sınav ipucu:** Üstel fonksiyon sorusunda önce tabana bakın: 1'den büyükse artan, 0 ile 1 arasındaysa azalan. Sonra ötelemeyi okuyun: asimptot y = k, görüntü (k, ∞). Bu iki adım grafik sorularının hepsini çözer.

## 2. Logaritmanın Tanımı

### Tanım

a > 0, a ≠ 1 ve b > 0 olmak üzere

**aˣ = b ⇔ x = logₐ b**

logₐ b ifadesi "a'nın hangi kuvveti b'yi verir?" sorusunun cevabıdır. a'ya **taban**, b'ye logaritması alınan sayı denir.

- log₂ 8 = 3, çünkü 2³ = 8
- log₅ (1/25) = −2, çünkü 5⁻² = 1/25
- log₉ 3 = 1/2, çünkü 9^(1/2) = 3
- log₇ 1 = 0, çünkü 7⁰ = 1

### Tanımlı olma koşulları

logₐ b ifadesinin tanımlı olması için üç koşul birlikte sağlanmalıdır:

1. **a > 0** (taban pozitif)
2. **a ≠ 1** (taban 1'den farklı)
3. **b > 0** (logaritması alınan ifade pozitif)

Taban ve içerik x'e bağlıysa üç koşul ayrı ayrı yazılıp kesiştirilir.

### Özel tabanlar

- **Onluk logaritma:** log₁₀ x yerine kısaca **log x** yazılır. log 1000 = 3, log 0,01 = −2.
- **Doğal logaritma:** Tabanı e ≈ 2,718 olan logaritmadır; **ln x** = logₑ x. ln e = 1, ln 1 = 0.

:::ornek Örnek 3 — Tanımdan değer bulma
log₄ 8 + log₉ (1/3) ifadesinin değeri kaçtır?

A) 1/2
B) 1
C) 3/2
D) 2
E) −1
---
log₄ 8: 4ˣ = 8 → 2^(2x) = 2³ → x = 3/2.

log₉ (1/3): 9ʸ = 3⁻¹ → 3^(2y) = 3⁻¹ → y = −1/2.

Toplam 3/2 − 1/2 = **1**, yanıt **B**. C seçeneği ikinci terimi atlayan ya da onu 0 sanan öğrencinin hatasıdır. Taban ve sayı ortak bir tabanın kuvveti olarak yazılınca logaritma kesirli olsa bile kolayca bulunur.
:::

:::ornek Örnek 4 — Tanım koşulları
log_(x + 1)(9 − x²) ifadesini tanımlı yapan kaç farklı x tam sayısı vardır?

A) 1
B) 3
C) 4
D) 2
E) 5
---
Taban: x + 1 > 0 → x > −1; x + 1 ≠ 1 → x ≠ 0.

İçerik: 9 − x² > 0 → −3 < x < 3.

Kesişim: −1 < x < 3 ve x ≠ 0. Tam sayılar 1 ve 2: **2** değer, yanıt **D**. B seçeneği x = 0'ı eleme adımını unutan öğrencinin hatasıdır (0, 1, 2).
:::

**Sınav ipucu:** "Tanımlı yapan" ya da "en geniş tanım kümesi" ifadesini görünce üç koşulu madde madde yazın. Sınavın en sevdiği eleme, tabanın 1 olduğu değerdir.

## 3. Logaritmanın Özellikleri

a > 0, a ≠ 1 ve x, y > 0 olmak üzere:

| Özellik | Kural |
|---|---|
| Birin logaritması | logₐ 1 = 0 |
| Tabanın logaritması | logₐ a = 1 |
| Çarpım | logₐ(xy) = logₐ x + logₐ y |
| Bölüm | logₐ(x/y) = logₐ x − logₐ y |
| Kuvvet | logₐ(xⁿ) = n·logₐ x |
| Tabanda kuvvet | log_(aᵐ) xⁿ = (n/m)·logₐ x |
| Ters işlem | a^(logₐ x) = x ve logₐ(aˣ) = x |

### Olmayan kurallar

Aşağıdaki "kurallar" **yanlıştır** ve sınav çeldiricilerinin kaynağıdır:

- log(x + y) ≠ log x + log y
- log x · log y ≠ log(xy)
- log x / log y ≠ log(x/y)
- (log x)² ≠ log(x²) = 2 log x

:::ornek Örnek 5 — Özelliklerle sadeleştirme
2·log 5 + log 12 − log 3 ifadesinin değeri kaçtır?

A) 1
B) log 34
C) 3
D) 2
E) 10
---
Katsayı üste çıkarılır: 2·log 5 = log 25.

log 25 + log 12 − log 3 = log(25·12/3) = log 100 = **2**, yanıt **D**.

B seçeneği log 25 + log 12 − log 3'ü log(25 + 12 − 3) = log 34 yapan öğrencinin hatasıdır; toplam ve fark, çarpım ve bölüme dönüşür.
:::

:::ornek Örnek 6 — a^(logₐ x) özelliği
4^(log₂ 3) + 9^(log₃ 2) toplamı kaçtır?

A) 5
B) 6
C) 13
D) 12
E) 36
---
4^(log₂ 3) = (2²)^(log₂ 3) = 2^(2·log₂ 3) = 2^(log₂ 9) = 9.

9^(log₃ 2) = (3²)^(log₃ 2) = 3^(log₃ 4) = 4.

Toplam 9 + 4 = **13**, yanıt **C**. A seçeneği iki terimi 3 ve 2 sanan öğrencinin hatasıdır; taban ile logaritmanın tabanı aynı değilse a^(logₐ x) = x doğrudan uygulanamaz, önce tabanlar eşitlenir.

Akılda tutulacak genelleme: a^(log_b c) = c^(log_b a). Örneğin 4^(log₂ 3) = 3^(log₂ 4) = 3² = 9.
:::

:::dikkat Sık yapılan hata: logaritmayı dağıtmak
log(x + y)'yi log x + log y biçiminde açmak, logaritmanın en yaygın yanılgısıdır. Logaritma çarpımı toplama çevirir; toplamı hiçbir şeye çevirmez. log(x + y) içeren bir ifadeyle karşılaşırsanız ya parantez içini çarpanlarına ayırın ya da ifadeyi olduğu gibi bırakın.
:::

**Sınav ipucu:** Sadeleştirme sorularında önce bütün katsayıları üste çıkarın, sonra toplamları çarpım, farkları bölüm yapıp tek bir logaritmaya indirin. Sonuç genellikle 1, 2, 3 gibi temiz bir sayıdır; çıkmıyorsa bir işaret hatası aranmalıdır.

## 4. Taban Değiştirme, Onluk ve Doğal Logaritma

### Taban değiştirme kuralı

c > 0, c ≠ 1 olmak üzere

**logₐ b = log_c b / log_c a**

Bu kuraldan çıkan sonuçlar:

- logₐ b = 1 / log_b a
- logₐ b · log_b c = logₐ c (**zincir kuralı**)
- logₐ b · log_b a = 1

Hesap makinesi kullanılmayan sınavlarda log 2 ≈ 0,30 ve log 3 ≈ 0,48 gibi değerler verilerek başka logaritmaların yaklaşık değeri istenir. log 5 = log(10/2) = 1 − log 2 dönüşümü bu soruların anahtarıdır.

:::ornek Örnek 7 — Verilen logaritmalarla ifade
log 2 = a ve log 3 = b olduğuna göre log₆ 45 ifadesinin a ve b türünden eşiti aşağıdakilerden hangisidir?

A) (2b + 1 − a)/(a + b)
B) (2b + a)/(a + b)
C) (b + 1 − a)/(a + b)
D) 2b + 1 − a
E) (2b − a)/(a + b + 1)
---
Taban değiştirme: log₆ 45 = log 45 / log 6.

log 45 = log(9·5) = 2·log 3 + log 5 = 2b + (1 − a).

log 6 = log 2 + log 3 = a + b.

Sonuç **(2b + 1 − a)/(a + b)**, yanıt **A**. B seçeneği log 5'i log 2 sanan öğrencinin, D seçeneği ise paydaya bölmeyi unutan öğrencinin hatasıdır.
:::

:::ornek Örnek 8 — Zincir kuralı
log₃ 2 · log₄ 5 · log₅ 27 çarpımı kaçtır?

A) 1
B) 3/2
C) 2
D) 3
E) 6
---
Hepsi onluk logaritmaya çevrilir:

(log 2/log 3)·(log 5/log 4)·(log 27/log 5) = (log 2/log 3)·(3·log 3)/(2·log 2) = **3/2**, yanıt **B**.

Zincir doğrudan kurulmadığı için (log₃ 2'nin ardından log₂ … gelmiyor) kuralı körü körüne uygulamak yanlış sonuç verir. En güvenli yol her terimi log x/log y biçiminde yazıp sadeleştirmektir.
:::

### e sayısı ve doğal logaritma

e ≈ 2,71828 irrasyonel bir sayıdır; (1 + 1/n)ⁿ ifadesinin n büyüdükçe yaklaştığı değer olarak tanımlanabilir. Sürekli büyüme ve bozunma süreçlerinin doğal tabanıdır. Temel eşitlikler:

- ln e = 1, ln 1 = 0, ln(eˣ) = x, e^(ln x) = x (x > 0)
- ln(xy) = ln x + ln y ve diğer bütün logaritma özellikleri ln için de geçerlidir.
- logₐ x = ln x / ln a

**Sınav ipucu:** Verilen logaritma değerleriyle çalışırken sayıyı 2, 3, 5 ve 10'un çarpımı olarak yazın; 5'i her zaman 10/2 olarak düşünün. Çarpanlara ayırma doğru yapılırsa soru iki satırda biter.

## 5. Logaritma Fonksiyonu ve Grafiği

### Tanım ve özellikler

a > 0, a ≠ 1 olmak üzere f(x) = logₐ x fonksiyonu, üstel fonksiyon g(x) = aˣ'in **tersidir**. Bu yüzden grafikleri y = x doğrusuna göre simetriktir.

| Özellik | a > 1 | 0 < a < 1 |
|---|---|---|
| Tanım kümesi | (0, ∞) | (0, ∞) |
| Görüntü kümesi | ℝ | ℝ |
| Sabit nokta | (1, 0) | (1, 0) |
| Monotonluk | Artan | Azalan |
| Düşey asimptot | x = 0 | x = 0 |

f(x) = logₐ(x − h) + k ötelemesinde tanım kümesi (h, ∞), düşey asimptot x = h olur; grafik x eksenini logₐ(x − h) = −k eşitliğinden bulunan noktada keser.

### Ters fonksiyon

- y = a^(mx + n) + k ise x ve y yer değiştirip çözülerek f⁻¹ bulunur.
- f⁻¹(c) değeri isteniyorsa ters fonksiyonu açıkça bulmak gerekmez: f(a) = c denkleminden a bulunur.

:::ornek Örnek 9 — Ters fonksiyon
f(x) = 2^(3x − 1) olduğuna göre f⁻¹(32) kaçtır?

A) 1
B) 5/3
C) 3
D) 11/3
E) 2
---
f⁻¹(32) = a ise f(a) = 32: 2^(3a − 1) = 2⁵ → 3a − 1 = 5 → a = **2**, yanıt **E**.

Ters fonksiyonun kendisi: y = 2^(3x − 1) → 3x − 1 = log₂ y → x = (log₂ y + 1)/3; f⁻¹(x) = (log₂ x + 1)/3 ve f⁻¹(32) = (5 + 1)/3 = 2 ✓. B seçeneği (5/3) +1'i eklemeyi unutan öğrencinin hatasıdır.
:::

:::ornek Örnek 10 — Ötelenmiş logaritma grafiği
y = log₃(x + 2) − 1 fonksiyonunun grafiğinin düşey asimptotu x = p doğrusu, x eksenini kestiği noktanın apsisi q'dur. Buna göre p + q toplamı kaçtır?

A) −1
B) −3
C) 0
D) 1
E) 3
---
Düşey asimptot: x + 2 = 0 → p = −2.

x ekseni: log₃(x + 2) − 1 = 0 → x + 2 = 3 → q = 1.

p + q = **−1**, yanıt **A**. B seçeneği x eksenini kestiği noktayı log₃(x + 2) = 0'dan (x = −1) bulan öğrencinin hatasıdır; −1 ötelemesi unutulmuştur.
:::

**Sınav ipucu:** Logaritma grafiği sorusunda önce "içi sıfır" yaparak asimptotu, sonra "içi bir" yaparak (öteleme yoksa) x eksenini kestiği noktayı bulun. Düşey öteleme varsa x eksenini kestiği noktayı fonksiyonu sıfıra eşitleyerek yeniden hesaplayın.

## 6. Üstel Denklemler

### Çözüm yöntemleri

1. **Tabanları eşitleme:** Her iki taraf aynı tabanın kuvveti olarak yazılır, üsler eşitlenir.
2. **Ortak çarpan parantezi:** 3^(x + 2) − 3ˣ = 72 gibi denklemlerde 3ˣ ortak çarpan alınır: 3ˣ(9 − 1) = 72 → 3ˣ = 9 → x = 2.
3. **Değişken değiştirme:** 4ˣ, 2ˣ gibi terimler t = 2ˣ (t > 0) ile ikinci dereceye indirgenir.
4. **Logaritma alma:** Tabanlar eşitlenemiyorsa iki tarafın logaritması alınır: 2ˣ = 5 → x = log₂ 5.

:::ornek Örnek 11 — Tabanları eşitleme
8^(x + 1) = 4^(2x − 1) denklemini sağlayan x değeri kaçtır?

A) 1
B) 3
C) 5
D) 7
E) −5
---
8 = 2³ ve 4 = 2²: 2^(3x + 3) = 2^(4x − 2).

Üsler eşitlenir: 3x + 3 = 4x − 2 → x = **5**, yanıt **C**. E seçeneği taraf değiştirirken işaret hatası yapan öğrencinin sonucudur. Denetim: 8⁶ = 2¹⁸ ve 4⁹ = 2¹⁸ ✓.
:::

:::ornek Örnek 12 — Değişken değiştirme
9ˣ − 4·3ˣ + 3 = 0 denkleminin köklerinin çarpımı kaçtır?

A) 0
B) 1
C) 3
D) 4
E) ln 3
---
t = 3ˣ (t > 0): t² − 4t + 3 = 0 → t = 1 ya da t = 3.

3ˣ = 1 → x = 0; 3ˣ = 3 → x = 1. Köklerin çarpımı 0·1 = **0**, yanıt **A**.

C seçeneği t'lerin çarpımını (1·3) x'lerin çarpımı sanan öğrencinin hatasıdır. t'lerin çarpımı 3^(x₁ + x₂)'ye eşittir ve köklerin **toplamını** verir (x₁ + x₂ = 1); köklerin çarpımı için kökler tek tek bulunmalıdır.
:::

:::dikkat Sık yapılan hata: t = aˣ dönüşümünde negatif t'yi kabul etmek
t = 2ˣ dönüşümünde t her zaman pozitiftir. t² − t − 6 = 0 denkleminden t = 3 ve t = −2 bulunursa t = −2 atılır; 2ˣ = −2 denkleminin çözümü yoktur. Bu eleme yapılmazsa kök sayısı ve köklerin toplamı yanlış çıkar.
:::

**Sınav ipucu:** Üstel denklemde tabanlar 2, 4, 8, 16 ya da 3, 9, 27 gibi bir sayının kuvvetleriyse ilk iş ortak tabana geçmektir. Aynı tabanlı terimler farklı üslerle toplanıyorsa ortak çarpan parantezini, kare ilişkisi varsa t dönüşümünü düşünün.

## 7. Logaritmik Denklemler

### Çözüm yöntemleri

1. **Tanımdan üstele geçiş:** logₐ f(x) = c ⇔ f(x) = aᶜ.
2. **Tek logaritmaya indirgeme:** Özelliklerle logₐ f(x) = logₐ g(x) biçimine getirilir; logaritma fonksiyonu bire bir olduğundan f(x) = g(x) yazılır.
3. **Değişken değiştirme:** (log x)² − 3 log x + 2 = 0 gibi denklemlerde t = log x.
4. **Logaritma alma:** x^(log x) gibi değişkenin hem tabanda hem üste olduğu ifadelerde iki tarafın logaritması alınır.

Her yöntemin sonunda **kök denetimi** zorunludur: bulunan her değer, ilk denklemdeki bütün logaritmaları tanımlı yapmalıdır.

:::ornek Örnek 13 — Kök denetimi
log x + log(x − 3) = 1 denkleminin çözüm kümesi aşağıdakilerden hangisidir?

A) {−2, 5}
B) {5}
C) {−2}
D) {2, 5}
E) Ø
---
log(x(x − 3)) = 1 → x² − 3x = 10 → x² − 3x − 10 = 0 → (x − 5)(x + 2) = 0.

Tanım koşulları: x > 0 ve x − 3 > 0, yani x > 3. x = −2 atılır, x = 5 kalır. Çözüm kümesi **{5}**, yanıt **B**.

A seçeneği kök denetimini atlayan öğrencinin cevabıdır. Dikkat: denetim, sadeleştirilmiş denklemde (log(x² − 3x) = 1) değil, **ilk** denklemde yapılır; x = −2 için x² − 3x = 10 > 0 olduğundan sadeleştirilmiş hâl onu kabul eder ama log(−2) tanımsızdır.
:::

:::ornek Örnek 14 — Değişken hem tabanda hem üste
x^(log x) = 100x denkleminin köklerinin çarpımı kaçtır?

A) 10
B) 100
C) 1/10
D) 1000
E) 1
---
İki tarafın onluk logaritması alınır: log x · log x = log 100 + log x → t = log x: t² − t − 2 = 0 → t = 2 ya da t = −1.

x = 10² = 100 ya da x = 10⁻¹ = 1/10. Çarpım **10**, yanıt **A**.

Kısa yol: t₁ + t₂ = 1 = log x₁ + log x₂ = log(x₁x₂) → x₁x₂ = 10. B seçeneği yalnız büyük kökü yazan öğrencinin cevabıdır. İki kök de pozitif olduğundan tanım koşulunu sağlar.
:::

:::dikkat Sık yapılan hata: kök denetimini sadeleştirilmiş denklemde yapmak
log(x − 1) + log(x − 2) = log 6 denklemi log((x − 1)(x − 2)) = log 6 biçimine getirildiğinde x = 4 ve x = −1 bulunur. x = −1 sadeleştirilmiş denklemde (−2)(−3) = 6 > 0 olduğu için geçerli görünür; oysa ilk denklemde log(−2) tanımsızdır. Denetimi her zaman ilk verilen denklemde yapın.
:::

**Sınav ipucu:** Logaritmik denklem sorusunda seçeneklerde hem "{a, b}" hem "{a}" varsa sınav sizden kök denetimi bekliyordur. Bulduğunuz her kökü ilk denklemdeki her logaritmanın içine koyup işaretini kontrol edin.

## 8. Üstel ve Logaritmik Eşitsizlikler

### Yön kuralı

| Taban | Üstel: aᵘ < aᵛ | Logaritmik: logₐ u < logₐ v |
|---|---|---|
| a > 1 | u < v (yön korunur) | 0 < u < v (yön korunur) |
| 0 < a < 1 | u > v (yön değişir) | u > v > 0 (yön değişir) |

Logaritmik eşitsizliklerde **tanım koşulu** (logaritması alınan ifadeler pozitif) ayrıca yazılır ve çözümle kesiştirilir. Taban x'e bağlıysa a > 1 ve 0 < a < 1 durumları ayrı ayrı incelenir.

:::ornek Örnek 15 — Üstel eşitsizlik
(1/9)ˣ > 27 eşitsizliğini sağlayan en büyük x tam sayısı kaçtır?

A) −3
B) −1
C) 0
D) 1
E) −2
---
3 tabanına geçilir: 3^(−2x) > 3³. Taban 3 > 1, yön korunur: −2x > 3 → x < −3/2.

En büyük tam sayı **−2**, yanıt **E**. B seçeneği −3/2'yi −1'e yuvarlayan öğrencinin hatasıdır; x < −1,5 koşulunu −1 sağlamaz. (1/9) tabanıyla çalışılsaydı yön değişirdi: (1/9)ˣ > (1/9)^(−3/2) → x < −3/2; iki yol aynı sonucu verir.
:::

:::ornek Örnek 16 — Logaritmik eşitsizlik
log_(0,5)(2x − 1) ≥ −3 eşitsizliğini sağlayan kaç farklı x tam sayısı vardır?

A) 3
B) 5
C) 4
D) 8
E) 9
---
**Tanım:** 2x − 1 > 0 → x > 1/2.

**Eşitsizlik:** −3 = log_(0,5)(0,5⁻³) = log_(0,5) 8. Taban 0,5 < 1 olduğundan yön değişir: 2x − 1 ≤ 8 → x ≤ 9/2.

Çözüm 1/2 < x ≤ 9/2; tam sayılar 1, 2, 3, 4 → **4**, yanıt **C**. D seçeneği 2x − 1 ≤ 8 eşitsizliğindeki 8'i cevap sanan öğrencinin hatasıdır. B seçeneği 9/2'yi 5'e yuvarlayıp 5'i de sayan öğrencinin hatasıdır. Yön değiştirilmeseydi 2x − 1 ≥ 8 → x ≥ 9/2 bulunur ve sonsuz çoklukta tam sayı çıkardı.
:::

**Sınav ipucu:** Eşitsizlik sorusunda ilk iş tabana bakmaktır. Tabanı 1'den büyük yapmak için (1/a)ˣ = a⁻ˣ dönüşümünü kullanırsanız yön değiştirme kuralını hiç düşünmek zorunda kalmazsınız.

## 9. Uygulamalar: Logaritma Gerçek Hayatta

AYT'de üstel ve logaritmik modeller genellikle bir senaryo ile verilir. Senaryodaki formül çoğu zaman soruda yazılıdır; sizden beklenen, onu doğru kullanmaktır.

| Uygulama | Model |
|---|---|
| Bileşik faiz | A = P(1 + r)ᵗ |
| Sürekli büyüme | N = N₀·eᵏᵗ |
| Katlanarak büyüme | N = N₀·2^(t/T) (T: ikiye katlanma süresi) |
| Radyoaktif bozunma | m = m₀·(1/2)^(t/T) (T: yarı ömür) |
| Asitlik | pH = −log[H⁺] |
| Deprem büyüklüğü | M = log(A/A₀); 1 birim artış = genlikte 10 kat |
| Ses düzeyi | L = 10·log(I/I₀) desibel |
| Basamak sayısı | N'nin basamak sayısı = ⌊log N⌋ + 1 |

:::ornek Örnek 17 — Bileşik faiz
50 000 TL yıllık %10 bileşik faizle iki yıllığına bankaya yatırılıyor. İki yılın sonunda elde edilen faiz geliri kaç TL'dir?

A) 10 000
B) 11 000
C) 60 500
D) 5 000
E) 10 500
---
A = 50 000·(1,1)² = 50 000·1,21 = 60 500 TL. Faiz geliri 60 500 − 50 000 = **10 500** TL, yanıt **E**.

A seçeneği basit faiz hesabıdır (her yıl 5 000 TL); bileşik faizde ikinci yılın faizi, birinci yılın faiziyle büyümüş anapara üzerinden hesaplanır (55 000·0,1 = 5 500). C seçeneği toplam tutarı faiz geliri sanmaktır.
:::

:::ornek Örnek 18 — Yarı ömür
Yarı ömrü 8 saat olan radyoaktif bir maddenin 64 gramlık örneği bekletiliyor. 24 saat sonunda maddenin başlangıçtaki miktarının kaçta kaçı bozunmuş olur?

A) 1/8
B) 3/4
C) 7/8
D) 3/8
E) 1/3
---
24 saat = 3 yarı ömür. Kalan: 64·(1/2)³ = 8 gram, yani başlangıcın 1/8'i.

Bozunan kısım 1 − 1/8 = **7/8**, yanıt **C**. A seçeneği kalan miktarı bozunan miktar sanan öğrencinin hatasıdır. Soru kökündeki "bozunmuş" ile "kalan" ayrımı bu soru tipinin asıl ölçtüğü şeydir.
:::

:::ornek Örnek 19 — Basamak sayısı
log 3 ≈ 0,477 olduğuna göre 3⁴⁰ sayısı kaç basamaklıdır?

A) 19
B) 21
C) 18
D) 20
E) 40
---
log 3⁴⁰ = 40·0,477 = 19,08. Basamak sayısı ⌊19,08⌋ + 1 = **20**, yanıt **D**.

A seçeneği tam kısmı basamak sayısı sanan öğrencinin hatasıdır: log N = 19,08 demek 10¹⁹ ≤ N < 10²⁰ demektir; 10¹⁹ ise 20 basamaklıdır.
:::

:::ornek Örnek 20 — Ses düzeyi
Ses düzeyi L = 10·log(I/I₀) desibel bağıntısıyla hesaplanmaktadır (I: ses şiddeti, I₀: sabit eşik şiddeti). 90 desibellik bir iş makinesinin ses şiddeti, 60 desibellik bir konuşmanın ses şiddetinin kaç katıdır?

A) 30
B) 3
C) 100
D) 1000
E) 1,5
---
L₁ − L₂ = 10·log(I₁/I₂) = 90 − 60 = 30 → log(I₁/I₂) = 3 → I₁/I₂ = 10³ = **1000**, yanıt **D**.

E seçeneği desibel değerlerini oranlayan (90/60), A seçeneği farkı oran sanan öğrencinin hatasıdır. Logaritmik ölçeklerde (pH, deprem, desibel) **fark**, gerçek büyüklükler arasındaki **oranın** logaritmasıdır.
:::

:::dikkat Sık yapılan hata: logaritmik ölçeği doğrusal okumak
Büyüklüğü 6 olan deprem, büyüklüğü 3 olandan "iki kat" büyük değildir; genliği 10³ = 1000 kat büyüktür. pH'ı 2 olan çözelti, pH'ı 4 olandan iki kat değil 100 kat daha asidiktir (H⁺ derişimi). Logaritmik ölçekte her birimlik fark, taban kadar katlık bir oran demektir.
:::

**Sınav ipucu:** Senaryo sorularında formülü yazdıktan sonra bilinmeyenleri ayırın: önce katsayıya bölün, sonra tabanları eşitleyin ya da logaritma alın. Sonucu senaryoyla karşılaştırın; yarı ömür sorusunda kalan miktarın başlangıçtan büyük çıkması, faiz sorusunda tutarın azalması bir hata işaretidir.

## 10. Özet Tablo

| Konu | Kural |
|---|---|
| Üstel fonksiyon | aˣ, a > 0, a ≠ 1; görüntü (0, ∞); (0, 1)'den geçer |
| Logaritma tanımı | aˣ = b ⇔ x = logₐ b |
| Tanım koşulları | a > 0, a ≠ 1, b > 0 |
| Çarpım / bölüm | log x + log y; log x − log y |
| Kuvvet | log xⁿ = n log x; log_(aᵐ) xⁿ = (n/m) logₐ x |
| Ters işlem | a^(logₐ x) = x |
| Taban değiştirme | logₐ b = log b / log a |
| Zincir | logₐ b · log_b c = logₐ c |
| Logaritma grafiği | Tanım (0, ∞); (1, 0)'dan geçer; x = 0 asimptot |
| Denklem | Tabanları eşitle ya da logaritma al; kök denetimi |
| Eşitsizlik | Taban > 1 yön korunur; 0 < taban < 1 yön değişir |
| Basamak sayısı | ⌊log N⌋ + 1 |

:::akilda Akılda kalsın
Logaritma **üssü bulan** işlemdir: logₐ b, a'yı kaçıncı kuvvete yükseltince b'yi elde edeceğinizi söyler. Üç tanım koşulunu (taban pozitif, taban 1 değil, içerik pozitif) hiç unutmayın; denklemde kök denetimi, eşitsizlikte tanım kesişimi bu koşullardan gelir. Taban 1'den küçükse eşitsizliğin yönü döner. Logaritmik ölçeklerde fark, oranın logaritmasıdır.
:::

**Sınav ipucu:** Bu tabloyu bir sayfa hâlinde yazıp sınavdan önceki son hafta her gün bir kez okuyun. Özellikle "tabanda kuvvet" ve "zincir kuralı" satırları, uzun hesapları tek adıma indirir.

## 11. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Değer hesaplama:** log₄ 8, log₉ (1/3) gibi ifadeler; ortak tabana geçiş.
2. **Tanım koşulu:** Taban ve içerik x'e bağlı ifadelerde tam sayı sayma.
3. **Özelliklerle sadeleştirme:** Tek logaritmaya indirgeme; a^(logₐ x) = x.
4. **Verilen değerlerle ifade:** log 2 = a, log 3 = b türünden yazma; taban değiştirme.
5. **Grafik ve ters fonksiyon:** Asimptot, eksen kesişimleri, öteleme; f⁻¹(c) bulma.
6. **Üstel ve logaritmik denklemler:** Taban eşitleme, t dönüşümü, kök denetimi; kökler toplamı ve çarpımı.
7. **Eşitsizlikler:** Yön kuralı ve tanım kesişimi.
8. **Modelleme:** Faiz, büyüme, yarı ömür, pH, deprem, ses, basamak sayısı.
9. **Sıralama:** log₂ 5, log₃ 8 gibi sayıları tam sayılarla ya da birbirleriyle karşılaştırma.

### Zaman kazandıran stratejiler

- **Ortak taban refleksi:** 2, 4, 8, 16, 32 ve 3, 9, 27, 81 kuvvetlerini ezbere bilin.
- **Vieta ile kök ilişkisi:** t = aˣ dönüşümünde t₁t₂ = a^(x₁ + x₂); t = log x dönüşümünde t₁ + t₂ = log(x₁x₂).
- **Sıralamada ara değer:** Sayıları önce 1, 2, 3 gibi tam sayılarla karşılaştırın; aynı aralıkta kalanları tabanı eşitleyerek ayırın.
- **Seçenek denetimi:** Denklem sorularında seçenekteki değeri ilk denkleme koymak hem çözümü hem kök denetimini aynı anda yapar.

### Çalışma önerisi

- Önce tanım ve özellikleri bol değer hesaplama sorusuyla otomatikleştirin.
- Ardından denklem ve eşitsizliklerde kök denetimi ve yön kuralını hata yapmadan uygulayana kadar çalışın.
- Son olarak modelleme sorularıyla konuyu bağlama taşıyın; bu sorular son yıllarda AYT'de yeni nesil soru tarzının bir parçasıdır.
- Türev ve integral konusuna geçmeden önce eˣ ve ln x'in özelliklerini sağlamlaştırın.

**Sınav ipucu:** Logaritma sorusunda bir dakikadan fazla hesap yapıyorsanız büyük olasılıkla bir özelliği atlıyorsunuzdur. Durun ve şu üç soruyu sorun: ortak tabana geçebilir miyim, tek logaritmaya indirebilir miyim, değişken değiştirebilir miyim?

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın 12. sınıf "Üstel ve Logaritmik Fonksiyonlar" ünitesindeki üstel fonksiyon, logaritma fonksiyonu, üstel ve logaritmik denklem ve eşitsizlikler ile gerçek hayat uygulamaları kazanımları ve ÖSYM'nin YKS AYT Matematik kapsamı (ortaöğretim matematik programına dayalı) esas alınarak, yerleşik matematik bilgisi doğrultusunda özgün olarak hazırlanmıştır. Modelleme örneklerindeki pH, deprem büyüklüğü ve ses düzeyi bağıntıları öğretim amaçlı basitleştirilmiş standart biçimleriyle verilmiştir. Sınav kapsamları yıldan yıla değişebileceğinden güncel ÖSYM kılavuzu takip edilmelidir. Örnek soruların tamamı özgündür.
:::
