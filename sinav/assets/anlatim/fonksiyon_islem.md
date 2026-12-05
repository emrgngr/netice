:::bilgi Bu konuda neler öğreneceksiniz?
- Sıralı ikili, bağıntı ve fonksiyon kavramları; tanım, değer ve görüntü kümesi
- Bir bağıntının fonksiyon olma koşulları, düşey doğru testi ve fonksiyon sayısı hesapları
- Birebir, örten, içine, sabit, birim, doğrusal, tek ve çift fonksiyonlar
- Fonksiyonlarda değer ve kural bulma, parçalı fonksiyonlar, fonksiyonlarla dört işlem
- Bileşke fonksiyon, ters fonksiyon ve bunların özellikleri; grafik yorumlama
- İkili işlem kavramı; kapalılık, değişme, birleşme, birim, ters ve yutan eleman
- Modüler aritmetik: denklik, kalan sınıfları, işlem özellikleri, kuvvetlerin kalanı, denklik denklemleri, takvim ve saat problemleri
:::

## 1. Fonksiyon Kavramı

### Sıralı ikili ve bağıntı

(a, b) biçiminde, elemanlarının sırası önemli olan ikililere **sıralı ikili** denir: (2, 5) ≠ (5, 2). A ve B kümeleri için A × B kartezyen çarpımı, birinci bileşeni A'dan, ikinci bileşeni B'den alınan bütün sıralı ikililerin kümesidir (bkz. "Kümeler, Sayma ve Olasılık"). A × B'nin her alt kümesine **A'dan B'ye bir bağıntı** denir.

### Fonksiyonun tanımı

A ve B boş olmayan iki küme olsun. A'dan B'ye bir bağıntı şu iki koşulu sağlıyorsa **fonksiyondur:**

1. **A'da açıkta eleman kalmaz:** A'nın her elemanı B'de bir elemanla eşlenir.
2. **A'nın hiçbir elemanı birden fazla elemanla eşlenmez.**

Fonksiyon f: A → B biçiminde gösterilir. A'ya **tanım kümesi**, B'ye **değer kümesi**, A'nın elemanlarının eşlendiği elemanlardan oluşan f(A) kümesine **görüntü kümesi** denir. Görüntü kümesi her zaman değer kümesinin alt kümesidir: f(A) ⊆ B.

Fonksiyonda B'de açıkta eleman kalabilir; B'nin bir elemanı birden fazla elemanın görüntüsü olabilir. Kısıtlamalar yalnızca **tanım kümesi** tarafındadır.

### Gösterim biçimleri

- **Şema (Venn):** A'dan B'ye oklarla eşleme.
- **Liste:** f = {(1, 3), (2, 5), (3, 7)}.
- **Kural (formül):** f(x) = 2x + 1.
- **Grafik:** Analitik düzlemde (x, f(x)) noktaları.

Grafikle verilen bir bağıntının fonksiyon olup olmadığı **düşey doğru testi** ile anlaşılır: Tanım kümesinin her noktasından y eksenine paralel çizilen doğru grafiği **tam olarak bir** noktada kesiyorsa bağıntı fonksiyondur. Örneğin x² + y² = 25 çemberi fonksiyon değildir; x = 3 doğrusu çemberi (3, 4) ve (3, −4) noktalarında keser.

### Fonksiyon sayısı

s(A) = m ve s(B) = n olsun:

| Ne sayılıyor? | Sayı | Gerekçe |
|---|---|---|
| A'dan B'ye bağıntı | 2^(m·n) | A × B'nin alt küme sayısı |
| A'dan B'ye fonksiyon | nᵐ | A'nın her elemanı için n seçenek |
| Birebir fonksiyon (m ≤ n) | n · (n − 1) · … · (n − m + 1) | Görüntüler farklı olmalı |
| Birebir örten (m = n) | n! | Sıralama sayısı |
| Sabit fonksiyon | n | Tek görüntü seçilir |

:::ornek Örnek 1 — Fonksiyon sayısı
A = {1, 2, 3} ve B = {a, b, c, d}

olduğuna göre A'dan B'ye tanımlı fonksiyonlardan kaç tanesi birebir **değildir?**

A) 24
B) 36
C) 40
D) 48
E) 64
---
**1. adım (tüm fonksiyonlar):** A'nın her elemanı B'nin 4 elemanından birine gider: 4³ = 64.

**2. adım (birebir fonksiyonlar):** Görüntüler farklı olmalıdır: 4 · 3 · 2 = 24.

**3. adım (tümleyen):** 64 − 24 = 40.

Doğrudan birebir fonksiyon sayısını (24) ya da tüm fonksiyon sayısını (64) işaretlemek tipik hatadır. **Doğru cevap: C.**
:::

## 2. Fonksiyon Türleri

### Birebir, örten ve içine fonksiyon

- **Birebir (1-1) fonksiyon:** Tanım kümesinin farklı elemanlarının görüntüleri de farklıdır. Yani f(a) = f(b) ise a = b'dir. Grafikte **yatay doğru testi** uygulanır: x eksenine paralel her doğru grafiği en fazla bir noktada keser. f(x) = 2x + 1 birebirdir; f(x) = x² (ℝ'de) birebir değildir, çünkü f(2) = f(−2) = 4.
- **Örten fonksiyon:** Değer kümesinde açıkta eleman kalmaz; görüntü kümesi değer kümesine eşittir: f(A) = B.
- **İçine fonksiyon:** Örten olmayan fonksiyondur; değer kümesinde en az bir eleman açıkta kalır.
- **Birebir ve örten fonksiyon (eşleme):** Hem birebir hem örtendir. Sonlu kümelerde ancak s(A) = s(B) ise mümkündür. Ters fonksiyonu yalnızca bu fonksiyonların vardır.

Sonlu kümelerde şu kısa yorumlar işe yarar: s(A) > s(B) ise birebir fonksiyon yazılamaz; s(A) < s(B) ise örten fonksiyon yazılamaz.

### Özel fonksiyonlar

| Fonksiyon | Kural | Özellik |
|---|---|---|
| Birim (özdeşlik) | I(x) = x | Her elemanı kendisine gönderir |
| Sabit | f(x) = c | Görüntü kümesi tek elemanlı |
| Doğrusal | f(x) = ax + b | Grafiği doğru; a ≠ 0 ise birebir ve örten (ℝ'den ℝ'ye) |
| Sıfır | f(x) = 0 | Sabit fonksiyonun özel hâli |

Doğrusal fonksiyonda a, x bir birim arttığında f(x)'in ne kadar değiştiğini gösterir. f(1) = 5 ve f(3) = 11 ise x 2 birim artarken f 6 artmıştır; a = 3 ve b = 2 bulunur: f(x) = 3x + 2.

### Tek ve çift fonksiyon

- **Çift fonksiyon:** Her x için f(−x) = f(x). Grafiği **y eksenine göre simetriktir.** Örnekler: x², x⁴, mutlak değer, sabit fonksiyon.
- **Tek fonksiyon:** Her x için f(−x) = −f(x). Grafiği **orijine göre simetriktir.** Örnekler: x, x³, 1/x.

Polinom fonksiyonlarda kısa kural: yalnızca **çift kuvvetli** terimler (sabit terim x⁰ sayılır) varsa fonksiyon çift, yalnızca **tek kuvvetli** terimler varsa tektir. Tek fonksiyonda sabit terim bulunamaz ve tanımlıysa f(0) = 0'dır. Hem tek hem çift olan tek fonksiyon f(x) = 0'dır.

:::ornek Örnek 2 — Tek fonksiyon koşulu
f(x) = (a − 3)x² + 5x + b − 4

fonksiyonu tek fonksiyon olduğuna göre a + b toplamı kaçtır?

A) 3
B) 4
C) 6
D) 7
E) 12
---
**1. adım (kural):** Tek fonksiyonda yalnızca tek kuvvetli terimler bulunabilir. x² terimi (çift kuvvet) ve sabit terim (x⁰, çift kuvvet) sıfır olmalıdır.

**2. adım:** a − 3 = 0 → a = 3; b − 4 = 0 → b = 4.

**3. adım:** a + b = 7. Fonksiyon f(x) = 5x olur.

**Kontrol:** f(−x) = −5x = −f(x) ✓ **Doğru cevap: D.**
:::

## 3. Fonksiyonlarda Değer ve Kural Bulma

### f(x) kuralı verildiğinde

f(a) bulmak için kuralda x yerine a yazılır. x yerine bir ifade de yazılabilir: f(x) = x² − 1 ise f(x + 2) = (x + 2)² − 1 = x² + 4x + 3.

### f(ax + b) verildiğinde

İki yöntem vardır:

- **Belirli bir değer isteniyorsa:** Parantez içi istenen değere eşitlenir ve x bulunur. f(2x − 1) = 6x + 5 için f(7) isteniyorsa 2x − 1 = 7 → x = 4 → f(7) = 29.
- **f(x) kuralı isteniyorsa:** Parantez içi yeni bir harfle gösterilir (t = 2x − 1 → x = (t + 1)/2) ve kural t cinsinden yazılır: f(t) = 6 · (t + 1)/2 + 5 = 3t + 8. Harf değiştirilince f(x) = 3x + 8 olur.

:::ornek Örnek 3 — Kural bulma
f(2x − 1) = 6x + 5

olduğuna göre f(x) aşağıdakilerden hangisine eşittir?

A) 3x + 8
B) 3x + 5
C) 6x + 4
D) 3x + 2
E) 6x − 1
---
**1. adım (değişken değiştir):** t = 2x − 1 → x = (t + 1)/2.

**2. adım (yerine yaz):** f(t) = 6 · (t + 1)/2 + 5 = 3(t + 1) + 5 = 3t + 8.

**3. adım:** f(x) = 3x + 8.

**Kontrol:** x = 4 için f(7) = 6 · 4 + 5 = 29; bulunan kuralla 3 · 7 + 8 = 29 ✓ "6x + 5"in katsayısını doğrudan kullanmak (6x + 4 gibi) en sık yapılan hatadır. **Doğru cevap: A.**
:::

### Ardışık değer ilişkileri

f(x + 1) = f(x) + 3 ve f(1) = 2 gibi verilerde fonksiyon her adımda 3 artar; f(10) = f(1) + 9 · 3 = 29 olur. f(x + 1) = 2 · f(x) gibi çarpımsal ilişkilerde ise her adımda 2 ile çarpılır.

### Parçalı fonksiyonlar

Tanım kümesinin farklı aralıklarında farklı kurallarla tanımlanan fonksiyonlardır. Değer bulurken önce x'in **hangi aralıkta** olduğuna bakılır, sonra o aralığın kuralı uygulanır. Sınır noktasının hangi parçaya ait olduğu (≤ mi < mi) dikkatle okunmalıdır.

:::ornek Örnek 4 — Parçalı fonksiyon
f(x) = x² − 1 (x < 2 için)
f(x) = 3x + 1 (x ≥ 2 için)

olduğuna göre f(−3) + f(f(2)) toplamı kaçtır?

A) 22
B) 26
C) 28
D) 30
E) 32
---
**1. adım:** −3 < 2 olduğundan birinci kural: f(−3) = 9 − 1 = 8.

**2. adım:** 2 ≥ 2 olduğundan ikinci kural: f(2) = 7. Sonra 7 ≥ 2: f(7) = 22. Dolayısıyla f(f(2)) = 22.

**3. adım:** 8 + 22 = 30.

f(2)'yi birinci kuralla hesaplayan öğrenci f(2) = 3, f(3) = 10 bulur ve 18'e ulaşır; sınır noktası x = 2'nin ikinci parçaya ait olduğuna dikkat edin. **Doğru cevap: D.**
:::

### Fonksiyonlarla dört işlem

f ve g fonksiyonları için (f + g)(x) = f(x) + g(x), (f − g)(x) = f(x) − g(x), (f · g)(x) = f(x) · g(x) ve g(x) ≠ 0 olmak üzere (f/g)(x) = f(x)/g(x)'tir. Bu işlemlerin tanım kümesi, f ve g'nin tanım kümelerinin **kesişimidir;** bölmede ayrıca g(x) = 0 yapan değerler çıkarılır. Örneğin f(x) = x + 2 ve g(x) = x² − 4 için (f/g)(x) = 1/(x − 2), fakat tanım kümesi ℝ − {−2, 2}'dir.

## 4. Bileşke Fonksiyon

### Tanım

f: A → B ve g: B → C fonksiyonları için **(g ∘ f)(x) = g(f(x))** biçiminde tanımlanan fonksiyona f ile g'nin bileşkesi denir. "g bileşke f" diye okunur ve **sağdan sola** uygulanır: önce f, sonra g.

### Özellikler

- **Değişme özelliği yoktur:** Genel olarak f ∘ g ≠ g ∘ f.
- **Birleşme özelliği vardır:** (f ∘ g) ∘ h = f ∘ (g ∘ h).
- **Birim fonksiyon etkisiz elemandır:** f ∘ I = I ∘ f = f.
- f birebir ve örtense f ∘ f⁻¹ = f⁻¹ ∘ f = I.

:::ornek Örnek 5 — Bileşkede sıra
f(x) = 2x − 1 ve g(x) = x² + 1

olduğuna göre (f ∘ g)(2) − (g ∘ f)(2) farkı kaçtır?

A) −3
B) −1
C) 0
D) 1
E) 3
---
**1. adım:** (f ∘ g)(2) = f(g(2)) = f(5) = 9.

**2. adım:** (g ∘ f)(2) = g(f(2)) = g(3) = 10.

**3. adım:** 9 − 10 = −1.

Sonucun 0 çıkmaması, bileşke işleminin değişmeli olmadığını gösterir. **Doğru cevap: B.**
:::

### Bileşkeden bilinmeyen fonksiyonu bulma

- **f ve f ∘ g biliniyorsa g bulunur:** f(g(x)) yazılır ve g(x) bir bilinmeyen gibi çözülür.
- **g ve f ∘ g biliniyorsa f bulunur:** g(x) yeni bir harfle gösterilir ya da f ∘ g'ye sağdan g⁻¹ uygulanır: f = (f ∘ g) ∘ g⁻¹.

:::ornek Örnek 6 — İçteki fonksiyonu bulma
f(x) = 3x + 2 ve (f ∘ g)(x) = 6x − 7

olduğuna göre g(4) kaçtır?

A) 3
B) 5
C) 7
D) 9
E) 11
---
**1. adım:** (f ∘ g)(x) = f(g(x)) = 3 · g(x) + 2.

**2. adım:** 3 · g(x) + 2 = 6x − 7 → 3 · g(x) = 6x − 9 → g(x) = 2x − 3.

**3. adım:** g(4) = 5.

**Kısa yol:** x = 4 yazılırsa f(g(4)) = 17 → 3 · g(4) + 2 = 17 → g(4) = 5 ✓ **Doğru cevap: B.**
:::

## 5. Ters Fonksiyon

### Tanım ve temel bağıntı

f: A → B birebir ve örten bir fonksiyon olsun. B'nin her elemanını A'daki **ön görüntüsüne** gönderen fonksiyona f'nin tersi denir ve f⁻¹: B → A ile gösterilir. Temel bağıntı:

**f(a) = b ⇔ f⁻¹(b) = a**

Bu bağıntı, ters fonksiyonu açıkça bulmadan f⁻¹(b) değerini hesaplamayı sağlar: f⁻¹(b) istendiğinde f(a) = b denklemi çözülür.

f⁻¹'deki −1 bir üs değildir; f⁻¹(x) ile 1/f(x) farklı şeylerdir.

### Ters fonksiyonun kuralını bulma

y = f(x) yazılır, x yalnız bırakılır, sonra x ile y'nin yeri değiştirilir. Sık kullanılan kalıplar:

| f(x) | f⁻¹(x) |
|---|---|
| ax + b | (x − b)/a |
| (ax + b)/(cx + d) | (−dx + b)/(cx − a) |
| x³ + k | ∛(x − k) |
| kˣ (k > 0, k ≠ 1) | logₖ x (ileri konularda) |

İkinci kalıpta pratik kural: **a ile d'nin yerleri ve işaretleri değiştirilir**, b ve c aynen kalır.

### Ters fonksiyonun özellikleri

- (f⁻¹)⁻¹ = f.
- **(f ∘ g)⁻¹ = g⁻¹ ∘ f⁻¹** (sıra ters döner; çorap-ayakkabı benzetmesi: önce giyilen en son çıkarılır).
- f ve f⁻¹'in grafikleri **y = x doğrusuna göre simetriktir.** (a, b) noktası f'nin grafiğindeyse (b, a) noktası f⁻¹'in grafiğindedir.

:::ornek Örnek 7 — Ters fonksiyonda değer
f(x) = (2x + 3)/(x − 1)

olduğuna göre f⁻¹(5) kaçtır?

A) 2
B) 7/3
C) 8/3
D) 3
E) 13/4
---
**1. yol (temel bağıntı):** f⁻¹(5) = a ise f(a) = 5'tir: (2a + 3)/(a − 1) = 5 → 2a + 3 = 5a − 5 → 3a = 8 → a = 8/3.

**2. yol (kalıp):** a = 2, b = 3, c = 1, d = −1 olduğundan f⁻¹(x) = (x + 3)/(x − 2). f⁻¹(5) = 8/3.

**Kontrol:** f(8/3) = (16/3 + 9/3) / (5/3) = (25/3)/(5/3) = 5 ✓

f(5) = 13/4 değerini hesaplayan öğrenci çeldiriciye düşer. **Doğru cevap: C.**
:::

:::ornek Örnek 8 — Bileşkenin tersi
f(x) = 2x + 1 ve g(x) = x − 3

olduğuna göre (f ∘ g)⁻¹(9) kaçtır?

A) 3
B) 5
C) 7
D) 9
E) 13
---
**1. yol:** (f ∘ g)(x) = 2(x − 3) + 1 = 2x − 5. Tersi (x + 5)/2; x = 9 için 7.

**2. yol (özellik):** (f ∘ g)⁻¹(9) = g⁻¹(f⁻¹(9)). f⁻¹(9): 2a + 1 = 9 → a = 4. g⁻¹(4): b − 3 = 4 → b = 7.

**Kontrol:** (f ∘ g)(7) = f(4) = 9 ✓

Sırayı karıştırıp f⁻¹(g⁻¹(9)) hesaplayan öğrenci f⁻¹(12) = 5,5 gibi seçeneklerde olmayan bir değer bulur ve yeniden işlem yapmak zorunda kalır. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata
- (f ∘ g)(x) hesabında önce f'yi uygulamak. Bileşke **sağdan sola** okunur: önce g, sonra f.
- f⁻¹(x)'i 1/f(x) sanmak.
- (f ∘ g)⁻¹ = f⁻¹ ∘ g⁻¹ yazmak. Doğrusu g⁻¹ ∘ f⁻¹'dir.
- Birebir ya da örten olmayan bir fonksiyonun tersinden söz etmek. Ters fonksiyon yalnızca eşlemelerde vardır; f(x) = x² gibi fonksiyonlarda tanım kümesi kısıtlanarak ters tanımlanır.
- Parçalı fonksiyonda sınır noktasını yanlış parçaya koymak.
:::

### Grafik yorumlama

Grafikle verilen bir fonksiyonda:

- f(a) değeri, x = a noktasındaki grafiğin **yüksekliğidir.**
- f(x) = 0 denkleminin kökleri, grafiğin **x eksenini kestiği** noktalardır; f(0) ise grafiğin y eksenini kestiği noktadır.
- f(x) > 0 olan x'ler, grafiğin x ekseninin **üstünde** kaldığı aralıklardır.
- Grafikle verilen fonksiyonda bileşke ve ters adım adım okunur: (f ∘ f)(a) için önce f(a) grafikten okunur, sonra bu değerin görüntüsü. f⁻¹(b) için ise y = b yüksekliğindeki noktanın x değeri aranır.
- Grafiğin sağa doğru yükseldiği aralıkta fonksiyon **artan**, alçaldığı aralıkta **azalandır.**

## 6. İşlem

### İkili işlem kavramı

A boş olmayan bir küme olsun. A × A'dan A'ya tanımlanan her fonksiyona **A'da bir ikili işlem** denir. Toplama ve çarpma, gerçek sayılarda bilinen ikili işlemlerdir. Sınavlarda ise *, ∘, Δ, ⊕ gibi sembollerle yeni işlemler tanımlanır: örneğin x * y = 2x + y − 3 ise 4 * 1 = 8 + 1 − 3 = 6'dır.

Yeni tanımlanan işlemlerde **sıra önemlidir:** x * y kuralında x her zaman birinci, y ikinci elemandır. İşlem önceliği parantezle belirtilir; parantez varsa önce o hesaplanır.

### İşlemin özellikleri

| Özellik | Koşul | Kısa kontrol |
|---|---|---|
| Kapalılık | Her a, b ∈ A için a * b ∈ A | Sonuç kümenin dışına çıkıyor mu? |
| Değişme | a * b = b * a | Kuralda x ile y yer değiştirince aynı mı? |
| Birleşme | (a * b) * c = a * (b * c) | Genellikle doğrudan hesapla denenir |
| Birim (etkisiz) eleman e | a * e = e * a = a | e işlemi etkilemez |
| Ters eleman a⁻¹ | a * a⁻¹ = a⁻¹ * a = e | Önce e bulunmalı |
| Yutan eleman | a * y = y * a = y | Her şeyi kendine dönüştürür |

Örneğin gerçek sayılarda toplamanın birim elemanı 0, a'nın tersi −a'dır; çarpmanın birim elemanı 1, a ≠ 0'ın tersi 1/a, yutan elemanı 0'dır. Değişme özelliği olmayan işlemlerde birim eleman bulunurken a * e = a ve e * a = a eşitliklerinin **ikisi de** kontrol edilmelidir.

### Sık kullanılan kalıplar

- **x * y = x + y + k:** Birim eleman e = −k; a'nın tersi −a − 2k.
- **x * y = x + y + kxy:** Birim eleman 0.
- **x * y = (x − a)(y − a) + a:** Birim eleman a + 1, yutan eleman a. Örneğin xy − 2x − 2y + 6 = (x − 2)(y − 2) + 2 olduğundan birim 3, yutan 2'dir.
- Değişme özelliği için kuralın x ve y'ye göre **simetrik** olması yeterlidir: 2x + 2y − xy değişmelidir, 2x + y değildir.

:::ornek Örnek 9 — Birim ve ters eleman
Gerçek sayılar kümesinde x * y = x + y − 3 işlemi tanımlanıyor. 4'ün bu işleme göre tersi a, 7'nin tersi b'dir.

Buna göre a * b kaçtır?

A) −2
B) −1
C) 0
D) 1
E) 2
---
**1. adım (birim eleman):** x * e = x → x + e − 3 = x → e = 3.

**2. adım (tersler):** 4 * a = 3 → 4 + a − 3 = 3 → a = 2. 7 * b = 3 → 7 + b − 3 = 3 → b = −1.

**3. adım:** a * b = 2 + (−1) − 3 = −2.

Birim elemanı bulmadan "tersin toplamı 0 verir" diye a = −4, b = −7 alan öğrenci yanlış sonuca ulaşır; ters, birim elemana göre tanımlanır. **Doğru cevap: A.**
:::

:::ornek Örnek 10 — Birim ve yutan eleman
Gerçek sayılarda x ∘ y = xy − 2x − 2y + 6 işlemi tanımlanıyor. Bu işleme göre birim eleman e, yutan eleman y₀'dır.

Buna göre e + y₀ toplamı kaçtır?

A) 2
B) 3
C) 4
D) 5
E) 6
---
**1. adım (düzenle):** xy − 2x − 2y + 4 = (x − 2)(y − 2) olduğundan x ∘ y = (x − 2)(y − 2) + 2.

**2. adım (birim):** (x − 2)(e − 2) + 2 = x → (x − 2)(e − 2) = x − 2. Her x için doğru olması için e − 2 = 1 → e = 3.

**3. adım (yutan):** (x − 2)(y₀ − 2) + 2 = y₀ → (x − 2)(y₀ − 2) = y₀ − 2. Her x için doğru olması için y₀ − 2 = 0 → y₀ = 2.

**4. adım:** e + y₀ = 5.

**Kontrol:** 5 ∘ 3 = 15 − 10 − 6 + 6 = 5 ✓ (3 birim); 7 ∘ 2 = 14 − 14 − 4 + 6 = 2 ✓ (2 yutan). **Doğru cevap: D.**
:::

### Tablo ile tanımlanan işlemler

Sonlu kümelerde işlem bir tabloyla verilebilir. Satır başındaki eleman **birinci**, sütun başındaki eleman **ikinci** elemandır. Tablodan özellikler şöyle okunur:

- **Kapalılık:** Tablonun içindeki bütün elemanlar kümeye aitse işlem kapalıdır.
- **Değişme:** Tablo, sol üstten sağ alta inen **köşegene göre simetrikse** işlem değişmelidir.
- **Birim eleman:** Satırı başlık satırının, sütunu başlık sütununun aynısı olan elemandır.
- **Ters eleman:** Bir elemanın satırında birim elemanın bulunduğu sütunun başlığı, o elemanın tersidir.

:::ornek Örnek 11 — Tablo ile işlem
K = {a, b, c, d} kümesinde ⊗ işlemi aşağıdaki tabloyla tanımlanmıştır.

| ⊗ | a | b | c | d |
|---|---|---|---|---|
| a | c | d | a | b |
| b | d | a | b | c |
| c | a | b | c | d |
| d | b | c | d | a |

d'nin ⊗ işlemine göre tersi d⁻¹ olduğuna göre (d⁻¹ ⊗ a) ⊗ b işleminin sonucu nedir?

A) a
B) b
C) c
D) d
E) Birim eleman olmadığından hesaplanamaz.
---
**1. adım (birim eleman):** c satırı (a, b, c, d) başlık satırıyla aynıdır; c sütunu da başlık sütunuyla aynıdır. Birim eleman **c**'dir.

**2. adım (d'nin tersi):** d satırında c, b sütunundadır: d ⊗ b = c. Ayrıca b ⊗ d = c. Dolayısıyla d⁻¹ = b.

**3. adım:** b ⊗ a = d; ardından d ⊗ b = c.

Sonuç **c**'dir. **Doğru cevap: C.**
:::

## 7. Modüler Aritmetik

### Denklik bağıntısı

m > 1 bir tam sayı olmak üzere, a ve b tam sayılarının m'ye bölümünden kalanlar eşitse a ile b **m modülüne göre denktir** denir ve **a ≡ b (mod m)** yazılır. Eşdeğer tanım: **m, a − b farkını tam böler.**

- 17 ≡ 2 (mod 5), çünkü 17 − 2 = 15, 5'in katıdır.
- 23 ≡ −1 (mod 8), çünkü 23 − (−1) = 24.
- Her tam sayı, m'ye bölümünden kalanına denktir; kalanlar 0, 1, …, m − 1'dir.

Bölme işleminin temel bağıntısı ve kalanın özellikleri "Bölünebilme ve Bölme" konusunda işlenmiştir; modüler aritmetik bu bilgilerin **denklik dili** ile sistemli biçimde ifade edilmesidir.

### Kalan sınıfları

m modülüne göre kalanı aynı olan tam sayılar bir **kalan sınıfı** oluşturur. Mod 3'e göre üç sınıf vardır: kalanı 0 olanlar {…, −3, 0, 3, 6, …}, kalanı 1 olanlar {…, −2, 1, 4, 7, …} ve kalanı 2 olanlar {…, −1, 2, 5, 8, …}. Bu sınıfların kümesi ℤ/3 (ya da ℤ₃) ile gösterilir ve bu kümede toplama ile çarpma, kalanlar üzerinden yapılır.

Negatif sayıların kalanı her zaman 0 ile m − 1 arasında alınır: −7 = 5 · (−2) + 3 olduğundan −7 ≡ 3 (mod 5). Pratik yol: negatif sayıya m'nin uygun bir katı eklenir: −7 + 10 = 3.

### İşlem özellikleri

a ≡ b ve c ≡ d (mod m) ise:

- **Toplama ve çıkarma:** a ± c ≡ b ± d (mod m)
- **Çarpma:** a · c ≡ b · d (mod m)
- **Kuvvet:** n pozitif tam sayı ise aⁿ ≡ bⁿ (mod m)
- **Sabitle çarpma:** k · a ≡ k · b (mod m)

Bu özellikler sayesinde büyük sayılar yerine **kalanlarıyla** işlem yapılır. Örneğin 1 234 · 5 678 sayısının 9'a bölümünden kalanı için 1 234 ≡ 1 (rakamlar toplamı 10) ve 5 678 ≡ 8 (rakamlar toplamı 26) alınır: 1 · 8 = 8.

**Bölme konusunda dikkat:** Denkliğin iki tarafı her sayıya bölünemez. 2 · 3 ≡ 2 · 8 (mod 10) doğrudur (6 ile 16), ama 3 ≢ 8 (mod 10). Bölme ancak bölünen sayı modülle **aralarında asal** ise güvenlidir.

### Kuvvetlerin kalanı

Kuvvetlerin m'ye bölümünden kalanları bir süre sonra **tekrar eder (devreder).** Tabanın kuvvetleri, kalan 1 olana kadar hesaplanır; devir uzunluğu bulunur ve üs devir uzunluğuna bölünür. Ayrıntılı çevrim tabloları "Bölünebilme ve Bölme" konusundadır; burada sık kullanılan bir kısa yol eklenebilir: **a ≡ −1 (mod m) ise a'nın çift kuvvetleri 1'e, tek kuvvetleri −1'e denktir.** Örneğin 10 ≡ −1 (mod 11) olduğundan 10²⁰²⁵ ≡ −1 ≡ 10 (mod 11).

:::ornek Örnek 12 — Kuvvetlerin kalanı
3¹⁰⁰ + 5²³

toplamının 7 ile bölümünden kalan kaçtır?

A) 0
B) 1
C) 2
D) 3
E) 4
---
**1. adım (3'ün kuvvetleri, mod 7):** 3, 2, 6, 4, 5, 1 → devir 6. 100 = 6 · 16 + 4 olduğundan 3¹⁰⁰ ≡ 3⁴ ≡ 4.

**2. adım (5'in kuvvetleri, mod 7):** 5, 4, 6, 2, 3, 1 → devir 6. 23 = 6 · 3 + 5 olduğundan 5²³ ≡ 5⁵ ≡ 3.

**3. adım:** 4 + 3 = 7 ≡ 0 (mod 7).

**Kontrol (kısa yol):** 3³ = 27 ≡ −1 (mod 7) olduğundan 3¹⁰⁰ = 3 · (3³)³³ ≡ 3 · (−1)³³ = −3 ≡ 4 ✓ **Doğru cevap: A.**
:::

### Çarpmaya göre ters ve denklik denklemleri

a ile m aralarında asal ise a · x ≡ 1 (mod m) koşulunu sağlayan bir x vardır; buna a'nın **mod m'de çarpmaya göre tersi** denir. Mod 7'de 4 · 2 = 8 ≡ 1 olduğundan 4'ün tersi 2'dir.

**a · x ≡ b (mod m)** biçimindeki denklik denklemleri iki yolla çözülür:

- **Deneme:** x yerine 0, 1, …, m − 1 değerleri tek tek yazılır (m küçükse en hızlı yol).
- **Ters ile çarpma:** İki taraf a'nın tersiyle çarpılır.

Çözüm tek bir sayı değil, bir **kalan sınıfıdır:** x ≡ r (mod m) ise x = mk + r (k tam sayı) biçimindeki bütün sayılar çözümdür.

:::ornek Örnek 13 — Denklik denklemi
4x ≡ 3 (mod 7)

denkliğini sağlayan ve 50'den küçük olan kaç tane pozitif tam sayı vardır?

A) 5
B) 6
C) 7
D) 8
E) 9
---
**1. adım (tersi bul):** 4 · 2 = 8 ≡ 1 (mod 7); 4'ün tersi 2'dir.

**2. adım (iki tarafı 2 ile çarp):** 8x ≡ 6 → x ≡ 6 (mod 7).

**3. adım (listele):** x = 7k + 6: 6, 13, 20, 27, 34, 41, 48 → 7 sayı (55 sınırı aşar).

**Kontrol:** 4 · 6 = 24 = 7 · 3 + 3 ✓ **Doğru cevap: C.**
:::

### Takvim ve saat problemleri

Haftanın günleri mod 7, saatler mod 12 ya da mod 24, aylar mod 12 ile çalışır. Yöntem: geçen süre ilgili modüle bölünür, **yalnızca kalan kadar** ilerlenir (geriye gidiliyorsa kalan kadar geri gelinir).

- Bugün çarşamba ise 100 gün sonra: 100 ≡ 2 (mod 7) → cuma.
- Saat 15.00'ten 50 saat sonra: 50 ≡ 2 (mod 24) → 17.00.
- Bugün pazartesi ise 30 gün önce: 30 ≡ 2 (mod 7) → iki gün geri → cumartesi.

:::ornek Örnek 14 — Büyük kuvvetle gün bulma
Bugün günlerden salıdır.

Bugünden 2²⁰ gün sonra günlerden hangisidir?

A) Pazartesi
B) Çarşamba
C) Perşembe
D) Cumartesi
E) Pazar
---
**1. adım (2'nin kuvvetleri, mod 7):** 2, 4, 1 → devir 3.

**2. adım:** 20 = 3 · 6 + 2 olduğundan 2²⁰ ≡ 2² = 4 (mod 7).

**3. adım:** Salıdan 4 gün sonra: çarşamba (1), perşembe (2), cuma (3), cumartesi (4).

Salı gününü de saymaya katan öğrenci cumaya ulaşır; "n gün sonra" ifadesinde bugün sayılmaz. **Doğru cevap: D.**
:::

:::dikkat Sık yapılan hata
- Negatif sayının kalanını negatif yazmak: −7'nin 5'e bölümünden kalan −2 değil, 3'tür.
- Denkliğin iki tarafını modülle ortak böleni olan bir sayıya bölmek.
- Kuvvet devrinde üs devir uzunluğuna tam bölündüğünde kalanı 0 sanmak; bu durumda kuvvet devrin **son** elemanına (genellikle 1'e) denktir.
- Gün problemlerinde başlangıç gününü saymak ya da "önce" ile "sonra" yönünü karıştırmak.
- İşlem sorularında birim elemanı bulmadan ters eleman hesaplamaya çalışmak.
:::

## 8. Özet Tablo

| Kavram | Kural | Dikkat |
|---|---|---|
| Fonksiyon | Tanım kümesinde açıkta ve iki görüntülü eleman yok | Değer kümesinde açıkta eleman olabilir |
| Fonksiyon sayısı | nᵐ (m elemandan n elemana) | Birebir: n(n − 1)…(n − m + 1) |
| Birebir | f(a) = f(b) → a = b | Yatay doğru testi |
| Örten | f(A) = B | Görüntü = değer kümesi |
| Tek / çift | f(−x) = −f(x) / f(−x) = f(x) | Orijin / y ekseni simetrisi |
| f(ax + b) verilmiş | İçi istenen değere eşitle | Kural için t = ax + b |
| Bileşke | (f ∘ g)(x) = f(g(x)) | Değişmeli değil, birleşmeli |
| Ters | f(a) = b ⇔ f⁻¹(b) = a | Yalnızca birebir ve örtende |
| (ax + b)/(cx + d) tersi | (−dx + b)/(cx − a) | a ile d yer ve işaret değiştirir |
| Bileşkenin tersi | (f ∘ g)⁻¹ = g⁻¹ ∘ f⁻¹ | Sıra ters döner |
| Birim eleman | a * e = e * a = a | Tabloda başlığı tekrar eden satır/sütun |
| Ters eleman | a * a⁻¹ = e | Önce e bulunur |
| Denklik | a ≡ b (mod m) ⇔ m, a − b'yi böler | Kalan 0 ile m − 1 arasında |
| Kuvvet kalanı | Devir uzunluğu ile üssü böl | a ≡ −1 ise işaret değişir |
| Denklik denklemi | Tersle çarp ya da dene | Çözüm bir kalan sınıfıdır |
| Takvim | Gün mod 7, saat mod 24 | Başlangıç günü sayılmaz |

:::akilda Akılda kalsın
Fonksiyonun bütün kısıtları **tanım kümesindedir:** her elemanın tam olarak bir görüntüsü olmalı. f(ax + b) verilen sorularda parantez içini istenen değere eşitleyin. Bileşkeyi **sağdan sola**, bileşkenin tersini **ters sırayla** uygulayın; f⁻¹(b) istendiğinde çoğu zaman f(a) = b denklemini çözmek yeter. İşlem sorularında sıra hep aynıdır: **önce birim eleman, sonra ters eleman.** Modüler aritmetikte büyük sayılarla değil, **kalanlarla** çalışın; kuvvetlerde devri bulun, gün ve saat sorularında yalnızca kalan kadar ilerleyin.
:::

## 9. Sınava Hazırlık: Soru Tipleri ve Çözüm Stratejileri

### En sık karşılaşılan soru tipleri

1. **Fonksiyon olma ve fonksiyon sayısı:** Şema, liste ya da grafikle verilen bağıntılarda iki koşul kontrol edilir; sayma sorularında tümleyen yolu (tüm − istenmeyen) çoğu zaman en kısasıdır.
2. **Değer bulma:** f(ax + b) türünde parantez içi eşitleme; parçalı fonksiyonlarda aralık kontrolü.
3. **Bileşke:** İç fonksiyondan dışa doğru adım adım hesap; bilinmeyen fonksiyonu bulmada kısa yol olarak belirli bir x değeri yazmak.
4. **Ters fonksiyon:** f(a) = b ⇔ f⁻¹(b) = a bağıntısı ve (ax + b)/(cx + d) kalıbı.
5. **Grafik soruları:** Grafikten değer okuma, kök bulma, bileşke ve ters değerlerini okuma.
6. **İşlem soruları:** Yeni tanımlanan işlemle hesap, birim-ters-yutan eleman, tablo yorumlama.
7. **Modüler aritmetik:** Büyük kuvvetlerin kalanı, denklik denklemleri, haftanın günü ve saat problemleri.

### Zaman kazandıran stratejiler

- **Değer yazma:** Kural bulma sorularında seçenekleri tek bir x değeri için test edin (Örnek 3'teki gibi f(7) = 29 kontrolü).
- **Ters işlemle kontrol:** f⁻¹(b) = a bulduysanız f(a)'nın b olduğunu doğrulayın.
- **Kalanları küçük tutma:** Mod hesabında her adımdan sonra kalanı alın; gerekirse negatif temsilci (ör. 6 ≡ −1 mod 7) kullanarak işlemi kısaltın.
- **Tablo okuma alışkanlığı:** Satır = birinci eleman, sütun = ikinci eleman kuralını her tablo sorusunda yeniden hatırlayın.

### Çalışma önerisi

- Fonksiyon türlerini birer basit örnekle (x², 2x + 1, sabit fonksiyon) eşleştirerek öğrenin; tanımları ezberlemek yerine örnek üzerinden kontrol edin.
- 2, 3 ve 5'in kuvvetlerinin mod 7, mod 9 ve mod 11'e göre devirlerini bir kez kendiniz çıkarın.
- Bu konu, "Denklemler, Eşitsizlikler ve Mutlak Değer" ile "Çarpanlara Ayırma" konularındaki cebirsel becerileri kullanır; "Bölünebilme ve Bölme" konusundaki kalan bilgisi de modüler aritmetiğin temelidir.
- Hap kartlarla kalıpları tekrar edin, karışık sorularla hız çalışması yapın.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın fonksiyonlar ve sayılar-cebir öğrenme alanlarında yer alan fonksiyon, bileşke ve ters fonksiyon kazanımları ile ÖSYM'nin TYT Temel Matematik ve KPSS Genel Yetenek (matematik) kapsamında yer alan işlem ve modüler aritmetik konuları esas alınarak, yerleşik matematik bilgisi doğrultusunda özgün olarak hazırlanmıştır. İşlem ve modüler aritmetiğin öğretim programındaki yeri ve sınavlardaki ağırlığı dönemden döneme değişebileceğinden güncel program ve sınav kılavuzları takip edilmelidir. Örnek soruların tamamı özgündür; her sonuç yerine koyma ya da ikinci bir yöntemle kontrol edilmiştir.
:::
