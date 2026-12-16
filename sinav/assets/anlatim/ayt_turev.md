:::bilgi Bu konuda neler öğreneceksiniz?
- Ortalama değişim oranı ile anlık değişim oranı arasındaki fark; kesen ve teğet eğimi
- Türevin limit tanımı ve tanımdan türetilen limit kalıpları
- Türevlenebilirlik ile süreklilik ilişkisi; köşe noktaları ve parçalı fonksiyonlarda türev
- Temel türev kuralları; çarpım, bölüm ve zincir kuralı
- Üstel, logaritmik ve trigonometrik fonksiyonların türevi
- Kapalı fonksiyonun ve ters fonksiyonun türevi, ikinci ve daha yüksek mertebeden türevler
- Bir eğriye çizilen teğet ve normal doğrularının denklemleri
:::

Türev, bir niceliğin başka bir niceliğe göre **ne kadar hızlı değiştiğini** ölçer. Fizikte hız ve ivme, ekonomide marjinal maliyet, biyolojide büyüme hızı türevle ifade edilir. AYT Matematikte türev konusu iki başlıkta ağırlık taşır: türev alma kuralları (bu bölüm) ve türevin uygulamaları (artan-azalan fonksiyonlar, ekstremum, optimizasyon). Kuralları hızlı ve hatasız uygulayamayan öğrenci uygulama sorularında da zaman kaybeder; bu yüzden bu bölüm, analizin "işlem kası"dır.

## 1. Değişim Oranı: Ortalamadan Anlığa

### Ortalama değişim oranı

f fonksiyonunun [a, b] aralığındaki **ortalama değişim oranı**

(f(b) − f(a))/(b − a)

ifadesidir. Grafikte bu oran, (a, f(a)) ve (b, f(b)) noktalarından geçen **kesen doğrunun eğimidir**. Konum fonksiyonu için ortalama hız, maliyet fonksiyonu için birim başına ortalama maliyet artışı bu oranla hesaplanır.

### Anlık değişim oranı

Aralık daraltılıp b noktası a'ya yaklaştırılırsa kesen doğru, a noktasındaki **teğet doğruya** dönüşür. Bu limit, f'nin a'daki anlık değişim oranıdır ve türev olarak adlandırılır:

f′(a) = lim b→a (f(b) − f(a))/(b − a).

| Kavram | Geometrik anlam | Fiziksel anlam |
|---|---|---|
| Ortalama değişim oranı | Kesen eğimi | Ortalama hız |
| Anlık değişim oranı (türev) | Teğet eğimi | Anlık hız |

:::ornek Örnek 1 — Ortalama ve anlık değişimin eşitliği
f(x) = x² − x fonksiyonunun [1, 4] aralığındaki ortalama değişim oranı, hangi x değerindeki anlık değişim oranına eşittir?

A) 3/2
B) 2
C) 5/2
D) 3
E) 4
---
**Ortalama değişim:** f(4) = 16 − 4 = 12, f(1) = 0. Oran (12 − 0)/(4 − 1) = 4.

**Anlık değişim:** f′(x) = 2x − 1. 2x − 1 = 4 → x = 5/2.

E seçeneği ortalama değişim oranının kendisidir; soru bu oranın elde edildiği noktayı istemektedir. Bulunan nokta aralığın içindedir; bu durum ileride göreceğiniz Ortalama Değer Teoremi'nin somut bir örneğidir: sürekli ve türevlenebilir bir fonksiyonda kesenin eğimine eşit eğimli bir teğet aralığın içinde mutlaka bulunur. **Doğru cevap: C.**
:::

**Sınav ipucu:** "Ortalama" kelimesi kesen eğimini, "anlık" kelimesi türevi çağırır. Hız problemlerinde iki kavramın karıştırılması, seçeneklerde en sık bulunan çeldiricidir.

## 2. Türevin Tanımı

f fonksiyonunun x = a'daki türevi, limit var olmak koşuluyla

f′(a) = lim h→0 [f(a + h) − f(a)]/h

biçiminde tanımlanır. Eşdeğer biçim: f′(a) = lim x→a [f(x) − f(a)]/(x − a).

### Tanımdan türetilen kalıplar

ÖSYM, türevin tanımını genellikle doğrudan değil, değiştirilmiş limitler hâlinde sorar. Aşağıdaki genel sonuç hepsini kapsar:

lim h→0 [f(a + mh) − f(a + nh)]/h = (m − n) · f′(a).

| Limit | Sonuç |
|---|---|
| lim h→0 [f(a + 3h) − f(a)]/h | 3f′(a) |
| lim h→0 [f(a) − f(a − h)]/h | f′(a) |
| lim h→0 [f(a + h) − f(a − h)]/h | 2f′(a) |
| lim h→0 [f(a + 2h) − f(a − 3h)]/h | 5f′(a) |
| lim x→a [f(x) − f(a)]/(x² − a²) | f′(a)/(2a) |

Son satırdaki gibi paydası (x − a) olmayan limitlerde payda çarpanlarına ayrılır ve (x − a) çarpanı ayrılır.

:::ornek Örnek 2 — Tanımdan türetilmiş limit
f türevlenebilir bir fonksiyon ve f′(3) = 2 olduğuna göre lim h→0 [f(3 − 2h) − f(3 + h)]/h kaçtır?

A) 6
B) −2
C) −6
D) 2
E) −3
---
Genel kural ile m = −2, n = 1 alınır: (m − n) · f′(3) = (−2 − 1) · 2 = −6.

Aynı sonuç paya f(3) eklenip çıkarılarak da bulunur: [f(3 − 2h) − f(3)]/h − [f(3 + h) − f(3)]/h → −2f′(3) − f′(3) = −3f′(3) = −6.

A seçeneği katsayıların işaretlerini göz ardı edip 2 + 1 = 3 almaktan doğar. **Doğru cevap: C.**
:::

:::ornek Örnek 3 — Tanımı kullanarak türev hesabı
f(x) = 1/x fonksiyonunun x = 2'deki türevi, türev tanımı kullanılarak hesaplandığında kaç bulunur?

A) −1/4
B) 1/4
C) −1/2
D) 1/2
E) −4
---
[f(2 + h) − f(2)]/h = [1/(2 + h) − 1/2]/h. Payda eşitlenir:

[2 − (2 + h)]/(2(2 + h)) · 1/h = −h/(2h(2 + h)) = −1/(2(2 + h)).

h → 0 iken −1/4. Kural ile kontrol: (1/x)′ = −1/x², x = 2 için −1/4 ✓.

B seçeneği işaret hatasıdır; 1/x azalan bir fonksiyon olduğundan türevi negatiftir. **Doğru cevap: A.**
:::

**Sınav ipucu:** Tanım sorularında "h'nin önündeki katsayılar farkı çarpı türev" kuralı saniyeler içinde sonuç verir. Paydası (x − a) olmayan limitlerde önce payda çarpanlara ayrılır.

## 3. Türevlenebilirlik ve Süreklilik

### Temel ilişki

**f, x = a'da türevlenebilir ise orada süreklidir.** Tersi doğru değildir: sürekli bir fonksiyon bir noktada türevlenemeyebilir.

Bir fonksiyonun x = a'da türevi şu durumlarda yoktur:

1. **Süreksizlik:** f, a'da süreksizse türev yoktur.
2. **Köşe (kırılma):** Sol türev ile sağ türev farklıdır. Örnek: |x| fonksiyonu x = 0'da (sol türev −1, sağ türev 1).
3. **Düşey teğet:** Türev ±∞'a gider. Örnek: ∛x fonksiyonu x = 0'da.

### Sağdan ve soldan türev

f′(a⁻) = lim h→0⁻ [f(a + h) − f(a)]/h, f′(a⁺) = lim h→0⁺ [f(a + h) − f(a)]/h.

Türevin var olması için f′(a⁻) = f′(a⁺) olmalıdır.

### Parçalı fonksiyonlarda türevlenebilirlik

Kuralın değiştiği noktada iki adım izlenir:

1. **Süreklilik:** İki kuralın o noktadaki değerleri eşit olmalıdır.
2. **Türevlerin eşitliği:** İki kuralın türevlerinin o noktadaki değerleri eşit olmalıdır.

### Mutlak değerli fonksiyonlar

|g(x)| fonksiyonu, g'nin **tek katlı** köklerinde (işaret değiştirdiği yerde) genellikle köşe yapar. Çift katlı köklerde, ör. |(x − 1)²|, işaret değişmediği için köşe oluşmaz. g(a) = 0 olan bir noktada çarpan olarak (x − a) da varsa, ör. (x − a)·|x − a|, köşe kaybolabilir.

:::ornek Örnek 4 — Parçalı fonksiyonda türevlenebilirlik
f(x) = ax² + b (x ≤ 2) ve f(x) = 4x − 1 (x > 2) biçiminde tanımlı f fonksiyonu x = 2'de türevlenebilir olduğuna göre a + b kaçtır?

A) 3
B) 4
C) 5
D) 7
E) 1
---
**Türev eşitliği:** sol kuralın türevi 2ax → 4a; sağ kuralın türevi 4. 4a = 4 → a = 1.

**Süreklilik:** 4a + b = 4 · 2 − 1 = 7 → 4 + b = 7 → b = 3.

a + b = 4. D seçeneği (7) süreklilik denkleminin sağ tarafıdır. Yalnız türev koşulunu kullanıp b'yi bulmadan bırakmak da sık yapılan bir eksikliktir. **Doğru cevap: B.**
:::

:::ornek Örnek 5 — Türevlenemeyen noktalar
f(x) = |x² − 4x| + |x − 6| + (x − 3)² fonksiyonunun türevlenebilir olmadığı noktaların apsisleri toplamı kaçtır?

A) 4
B) 6
C) 13
D) 10
E) 7
---
x² − 4x = x(x − 4) ifadesi x = 0 ve x = 4'te işaret değiştirir: iki köşe. |x − 6| ifadesi x = 6'da köşe yapar. (x − 3)² bir polinomdur, her yerde türevlenebilir; köşe üretmez.

Köşeler 0, 4, 6; toplam 10. C seçeneği (x − 3)² teriminden x = 3'ü de saymaktan doğar; mutlak değer içinde olmayan polinom köşe oluşturmaz. **Doğru cevap: D.**
:::

:::dikkat Sık yapılan hata: yalnız türev eşitliğine bakmak
Parçalı fonksiyonlarda iki kuralın türevleri eşit olsa bile fonksiyon süreksizse türev yoktur. Örneğin x < 1 için x², x ≥ 1 için x² + 5 tanımlı fonksiyonda iki kuralın türevi de x = 1'de 2'dir; ama fonksiyon 1 ile 6 arasında sıçradığı için türevlenemez. Önce süreklilik, sonra türev eşitliği.
:::

**Sınav ipucu:** "Türevlenebilir" kelimesini gördüğünüzde iki denklem yazın: biri süreklilikten, biri türev eşitliğinden. Bilinmeyen sayısı genellikle ikidir ve iki denklem yeter.

## 4. Temel Türev Kuralları

| Fonksiyon | Türev |
|---|---|
| c (sabit) | 0 |
| xⁿ | n·xⁿ⁻¹ |
| √x | 1/(2√x) |
| 1/x | −1/x² |
| c·f(x) | c·f′(x) |
| f(x) ± g(x) | f′(x) ± g′(x) |

Kuvvet kuralı yalnız tam sayı üslerde değil, tüm gerçek üslerde geçerlidir. Köklü ve kesirli ifadeleri önce üslü biçime çevirmek işlemi standartlaştırır: ∛(x²) = x^(2/3), 5/x³ = 5x⁻³.

:::ornek Örnek 6 — Üslü yazımla türev
f(x) = 2x⁵ − 4√x + 3/x² olduğuna göre f′(1) kaçtır?

A) 2
B) 6
C) 10
D) 14
E) −2
---
Üslü yazım: f(x) = 2x⁵ − 4x^(1/2) + 3x⁻².

f′(x) = 10x⁴ − 2x^(−1/2) − 6x⁻³.

f′(1) = 10 − 2 − 6 = 2.

D seçeneği 3/x²'nin türevini +6/x³ almaktan (10 − 2 + 6) doğar; negatif üste kuvvet kuralı uygulanırken katsayının eksi olduğu unutulmamalıdır. **Doğru cevap: A.**
:::

**Sınav ipucu:** Polinom türevinde sabit terim kaybolur; bu, ters yönde integral alırken "+ C" sabitinin neden eklendiğinin de açıklamasıdır.

## 5. Çarpım ve Bölüm Kuralı

**Çarpım kuralı:** (f · g)′ = f′ · g + f · g′

**Bölüm kuralı:** (f/g)′ = (f′ · g − f · g′)/g², g ≠ 0

Çarpımın türevi türevlerin çarpımı **değildir**. Bölüm kuralında paydaki çıkarma sırası, "önce üstün türevi çarpı alt" biçiminde ezberlenebilir.

**Kısa yol:** (ax + b)/(cx + d) fonksiyonunun türevi (ad − bc)/(cx + d)²'dir.

:::ornek Örnek 7 — Değer tablosuyla çarpım ve bölüm
f ve g türevlenebilir fonksiyonlar için f(2) = 3, f′(2) = −1, g(2) = 4, g′(2) = 2'dir. Buna göre (f · g)′(2) − 8 · (f/g)′(2) ifadesinin değeri kaçtır?

A) −3
B) 3
C) 7
D) −7
E) 12
---
(f · g)′(2) = f′(2)g(2) + f(2)g′(2) = (−1)(4) + (3)(2) = 2.

(f/g)′(2) = [f′(2)g(2) − f(2)g′(2)]/g(2)² = [(−1)(4) − (3)(2)]/16 = −10/16 = −5/8.

İstenen: 2 − 8 · (−5/8) = 2 + 5 = 7.

A seçeneği bölüm kuralında paydaki sırayı ters çevirmekten doğar (+5/8 bulunur, 2 − 5 = −3). **Doğru cevap: C.**
:::

:::ornek Örnek 8 — Bölüm kuralı
f(x) = (x² + 1)/(x + 1) olduğuna göre f′(1) kaçtır?

A) 1
B) 1/4
C) 0
D) 1/2
E) 3/4
---
f′(x) = [2x(x + 1) − (x² + 1) · 1]/(x + 1)² = (x² + 2x − 1)/(x + 1)².

x = 1 için (1 + 2 − 1)/4 = 2/4 = 1/2.

A seçeneği türev yerine f(1) = 2/2 değerini hesaplamaktan doğar. Pay ve paydanın türevlerini ayrı ayrı bölmek (2x/1) ise bölüm kuralının yanlış uygulanmasıdır ve 2 sonucunu verir. **Doğru cevap: D.**
:::

**Sınav ipucu:** Bölüm kuralında payda olan g² terimini çoğu zaman açmayın; sayı yerleştirdikten sonra hesaplamak hem hızlıdır hem hata payını düşürür.

## 6. Zincir Kuralı

Bileşke fonksiyonun türevi:

[f(g(x))]′ = f′(g(x)) · g′(x).

"Dıştakinin türevi (içtekine dokunmadan) çarpı içtekinin türevi" diye okunur. Birden fazla katman varsa kural her katmana sırayla uygulanır:

[f(g(h(x)))]′ = f′(g(h(x))) · g′(h(x)) · h′(x).

Sık kullanılan biçimler:

- [g(x)]ⁿ′ = n · [g(x)]ⁿ⁻¹ · g′(x)
- [√g(x)]′ = g′(x)/(2√g(x))
- [f(ax + b)]′ = a · f′(ax + b)

:::ornek Örnek 9 — Tablo ile bileşke türevi
f türevlenebilir bir fonksiyon ve f(1) = 3, f′(1) = 2, f(3) = −1, f′(3) = 4 olduğuna göre (f ∘ f)′(1) kaçtır?

A) 4
B) 6
C) 8
D) −2
E) 12
---
(f ∘ f)′(1) = f′(f(1)) · f′(1) = f′(3) · 2 = 4 · 2 = 8.

A seçeneği f′(f(1)) = f′(3) değerini bulup iç türevle çarpmayı unutmaktan, D seçeneği ise f(f(1)) = f(3) = −1 gibi fonksiyon değerlerini türev sanmaktan doğar. **Doğru cevap: C.**
:::

:::ornek Örnek 10 — İç içe zincir kuralı
f(x) = (1 + √x)⁴ olduğuna göre f′(4) kaçtır?

A) 27
B) 54
C) 108
D) 81
E) 9
---
Dış katman: u⁴ → 4u³; iç katman: u = 1 + √x → u′ = 1/(2√x).

f′(x) = 4(1 + √x)³ · 1/(2√x).

x = 4 için: 4 · 3³ · 1/4 = 27.

C seçeneği iç türevi (1/4) unutmaktan doğar: 4 · 27 = 108. **Doğru cevap: A.**
:::

:::dikkat Sık yapılan hata: dış türevi yanlış noktada hesaplamak
h(x) = f(g(x)) için h′(2) = f′(g(2)) · g′(2)'dir; f′(2) değil. Sorularda f′(2) değeri özellikle tuzak olarak verilir. Önce g(2)'yi bulun, f′'yi **o değerde** hesaplayın.
:::

**Sınav ipucu:** Zincir kuralında içteki ifade bir sabit katsayılı doğrusal ifadeyse (ör. 3x − 1) iç türev yalnızca o katsayıdır; çoğu soruda zamanı bu kısayol kazandırır.

## 7. Üstel ve Logaritmik Fonksiyonların Türevi

| Fonksiyon | Türev |
|---|---|
| eˣ | eˣ |
| e^u | u′ · e^u |
| aˣ | aˣ · ln a |
| a^u | u′ · a^u · ln a |
| ln x | 1/x |
| ln u | u′/u |
| logₐ x | 1/(x · ln a) |

eˣ, türevi kendisine eşit olan tek üstel fonksiyondur (sabit katları dışında). Bu özellik, e sayısını doğal büyüme modellerinin temel tabanı yapar.

**Logaritma özellikleriyle sadeleştirme:** ln(a · b) = ln a + ln b, ln(a/b) = ln a − ln b, ln(aⁿ) = n · ln a. Türev almadan önce bu özellikleri uygulamak, uzun bölüm kuralı işlemlerini ortadan kaldırır.

:::ornek Örnek 11 — Logaritma özelliğiyle kısa yoldan türev
f(x) = ln[(x² + 3)/(x + 1)] olduğuna göre f′(1) kaçtır?

A) 1/2
B) 1
C) −1/2
D) 2
E) 0
---
Logaritma özelliğiyle f(x) = ln(x² + 3) − ln(x + 1).

f′(x) = 2x/(x² + 3) − 1/(x + 1).

f′(1) = 2/4 − 1/2 = 0.

Bölüm kuralıyla da aynı sonuca varılır ama işlem çok daha uzundur. A seçeneği yalnız ilk terimi hesaplayıp ikinci terimi unutmaktan doğar. **Doğru cevap: E.**
:::

**Sınav ipucu:** Değişken üste çıktığında kuvvet kuralı değil üstel kural, değişken hem tabanda hem üstte olduğunda (ör. xˣ) önce ln alınması gerekir; bu son durum ÖABT düzeyindedir.

## 8. Trigonometrik Fonksiyonların Türevi

Açılar radyan cinsinden olmak üzere:

| Fonksiyon | Türev |
|---|---|
| sin x | cos x |
| cos x | −sin x |
| tan x | 1 + tan² x = 1/cos² x |
| cot x | −(1 + cot² x) = −1/sin² x |
| sin u | u′ · cos u |
| cos u | −u′ · sin u |

Bu kurallar, bir önceki konudaki sin x/x → 1 limitinden türetilir; dolayısıyla derece ile çalışılırsa ek bir π/180 çarpanı ortaya çıkar. AYT'de aksi belirtilmedikçe açılar radyandır.

:::ornek Örnek 12 — Kuvvet ve trigonometrik zincir
f(x) = cos³(2x) olduğuna göre f′(π/8) kaçtır?

A) 3√2/2
B) −3√2/2
C) −3/2
D) −3√2
E) 3/2
---
Üç katman vardır: küp, kosinüs, 2x.

f′(x) = 3cos²(2x) · (−sin 2x) · 2 = −6cos²(2x) · sin(2x).

x = π/8 için 2x = π/4: cos² (π/4) = 1/2, sin(π/4) = √2/2.

f′(π/8) = −6 · 1/2 · √2/2 = −3√2/2.

A seçeneği cos'un türevindeki eksi işaretini, D seçeneği ise cos²'nin 1/2 olduğunu gözden kaçırmaktan doğar. **Doğru cevap: B.**
:::

**Sınav ipucu:** Trigonometrik türevde işaret hatalarının neredeyse tamamı kosinüs ve kotanjanttan gelir. "Co ile başlayanların türevi eksi" kuralı hızlı bir kontrol sağlar.

## 9. Kapalı Fonksiyon, Ters Fonksiyon ve Yüksek Mertebeden Türev

### Kapalı fonksiyonun türevi

y'nin x cinsinden açıkça yazılamadığı F(x, y) = 0 bağıntılarında her iki taraf x'e göre türetilir. y içeren her terimin türevi alınırken zincir kuralı gereği **y′ ile çarpılır**: (y²)′ = 2y · y′, (xy)′ = y + x · y′. Sonra y′ yalnız bırakılır. Bu yöntem AYT'den çok ÖABT ve üniversite düzeyinde sorulur; ancak çember gibi eğrilerde teğet eğimini hızla bulmak için AYT adaylarına da yarar sağlar.

:::ornek Örnek 13 — Kapalı türev
xy + y² = 6 bağıntısıyla verilen eğrinin (1, 2) noktasındaki teğetinin eğimi kaçtır?

A) −2/5
B) 2/5
C) −1/2
D) −2/3
E) 1/5
---
Kontrol: 1 · 2 + 4 = 6 ✓.

Türev: (xy)′ + (y²)′ = 0 → y + x · y′ + 2y · y′ = 0.

(1, 2) için: 2 + y′ + 4y′ = 0 → 5y′ = −2 → y′ = −2/5.

C seçeneği (xy)′ teriminde x · y′ kısmını unutmaktan doğar: 2 + 4y′ = 0 → y′ = −1/2. Çarpım kuralı x ve y'nin ikisine de uygulanmalıdır. **Doğru cevap: A.**
:::

### Ters fonksiyonun türevi

f bire bir ve türevlenebilir, f(a) = b ve f′(a) ≠ 0 ise

(f⁻¹)′(b) = 1/f′(a).

Grafikte f ile f⁻¹, y = x doğrusuna göre simetriktir; simetride eğimler birbirinin çarpmaya göre tersine dönüşür.

:::ornek Örnek 14 — Ters fonksiyonun türevi
f(x) = x⁵ + 2x − 1 olduğuna göre (f⁻¹)′(2) kaçtır?

A) 1/7
B) 7
C) 1/82
D) 1/5
E) 1
---
f(a) = 2 eşitliğini sağlayan a aranır: a = 1 için 1 + 2 − 1 = 2 ✓.

f′(x) = 5x⁴ + 2, f′(1) = 7. Sonuç (f⁻¹)′(2) = 1/7.

C seçeneği f′'yi x = 2'de hesaplamaktan (f′(2) = 82) doğar. Ters fonksiyonun türevinde verilen sayı f'nin **çıktısıdır**; f′, karşılık gelen girdide hesaplanır. **Doğru cevap: A.**
:::

### İkinci ve yüksek mertebeden türevler

f″(x) = (f′(x))′, f‴(x) = (f″(x))′ ve genel olarak f⁽ⁿ⁾. Konum fonksiyonu s(t) için s′(t) hızı, s″(t) ivmeyi verir. sin x ve cos x fonksiyonlarının türevleri 4 adımda bir tekrar eder:

sin x → cos x → −sin x → −cos x → sin x.

n. dereceden bir polinomun (n + 1). türevi sıfırdır.

:::ornek Örnek 15 — Periyodik türev
f(x) = sin x olduğuna göre f⁽²⁰²⁶⁾(π/2) kaçtır?

A) 1
B) 0
C) −1
D) 2026
E) −2026
---
Türevler 4 adımda tekrar eder. 2026 = 4 · 506 + 2 olduğundan f⁽²⁰²⁶⁾ = f″ = −sin x.

f⁽²⁰²⁶⁾(π/2) = −sin(π/2) = −1.

A seçeneği kalanı 0 sanmaktan, B seçeneği ise kalanı 1 alıp cos(π/2) hesaplamaktan doğar. **Doğru cevap: C.**
:::

**Sınav ipucu:** Ters fonksiyon türevinde ilk iş, f(a) = verilen değer denklemini **tahminle** çözmektir; seçilen polinomlar genellikle a = 0, 1 ya da −1'de istenen değeri verir.

## 10. Teğet ve Normal Denklemi

x = a noktasında y = f(x) eğrisine çizilen:

- **Teğet:** y − f(a) = f′(a)(x − a)
- **Normal:** y − f(a) = −(1/f′(a))(x − a), f′(a) ≠ 0

f′(a) = 0 ise teğet yataydır (y = f(a)) ve normal düşey doğrudur (x = a).

### Sık sorulan durumlar

| Bilgi | Kullanılacak koşul |
|---|---|
| Teğet bir doğruya paralel | f′(x) = doğrunun eğimi |
| Teğet bir doğruya dik | f′(x) · doğrunun eğimi = −1 |
| Teğet x eksenine paralel | f′(x) = 0 |
| Dış noktadan teğet | Değme noktası (a, f(a)) bilinmeyen alınır |
| Teğetin eksenlerle oluşturduğu üçgen | Eksen kesim noktaları bulunur |

:::ornek Örnek 16 — Teğet ve eksenlerle oluşan üçgen
f(x) = x³ − 3x² + 2 eğrisine x = 1 noktasında çizilen teğetin koordinat eksenleriyle oluşturduğu üçgenin alanı kaç birimkaredir?

A) 3
B) 3/2
C) 9/2
D) 1
E) 6
---
f(1) = 1 − 3 + 2 = 0; değme noktası (1, 0).

f′(x) = 3x² − 6x, f′(1) = −3.

Teğet: y − 0 = −3(x − 1) → y = −3x + 3.

Eksen kesimleri: x = 1 ve y = 3. Alan = (1 · 3)/2 = 3/2.

A seçeneği üçgen alanında 1/2'yi unutmaktan doğar. **Doğru cevap: B.**
:::

:::ornek Örnek 17 — Normal doğrusu
f(x) = √x eğrisine x = 4 noktasında çizilen normal doğrusunun y eksenini kestiği noktanın ordinatı kaçtır?

A) 2
B) 1
C) 14
D) 18
E) −14
---
Değme noktası (4, 2). Teğet eğimi f′(4) = 1/(2√4) = 1/4.

Normal eğimi −4: y − 2 = −4(x − 4) → y = −4x + 18.

x = 0 için y = 18.

B seçeneği teğetin y eksenini kestiği noktadır: y − 2 = (1/4)(x − 4) → y = x/4 + 1. E seçeneği ise normal eğimini +4 almaktan (y = 4x − 14) doğar. **Doğru cevap: D.**
:::

:::dikkat Sık yapılan hata: normal eğimini yalnız ters işaretli almak
Teğet eğimi m ise normal eğimi −m değil, **−1/m**'dir. Dik doğruların eğimleri çarpımı −1'dir. m = 1/4 ise normal eğimi −1/4 değil −4'tür.
:::

**Sınav ipucu:** Teğet sorularında üç bilgiyi sırayla yazın: değme noktası, eğim, denklem. Eksen kesimi, alan ya da başka bir doğruyla kesişim soruları bu üç satırdan sonra birkaç saniyelik işlemdir.

## 11. Özet Tablo

| Kural | Formül |
|---|---|
| Tanım | f′(a) = lim h→0 [f(a + h) − f(a)]/h |
| Tanım kalıbı | [f(a + mh) − f(a + nh)]/h → (m − n)f′(a) |
| Kuvvet | (xⁿ)′ = n·xⁿ⁻¹ |
| Çarpım | (fg)′ = f′g + fg′ |
| Bölüm | (f/g)′ = (f′g − fg′)/g² |
| Zincir | [f(g(x))]′ = f′(g(x))·g′(x) |
| Üstel | (e^u)′ = u′e^u; (aˣ)′ = aˣ ln a |
| Logaritma | (ln u)′ = u′/u; (logₐ x)′ = 1/(x ln a) |
| Trigonometri | (sin u)′ = u′cos u; (cos u)′ = −u′sin u; (tan x)′ = 1 + tan² x |
| Ters fonksiyon | (f⁻¹)′(f(a)) = 1/f′(a) |
| Teğet | y − f(a) = f′(a)(x − a) |
| Normal | eğim −1/f′(a) |

:::akilda Akılda kalsın
Türev **anlık değişim oranı** ve **teğet eğimidir**. Türevlenebilen fonksiyon süreklidir; tersi her zaman doğru değildir (köşe noktaları). Kuralların üç büyük tuzağı vardır: çarpımın türevi türevlerin çarpımı değildir, bölüm kuralında sıra önemlidir, zincir kuralında iç türev unutulmaz. Dış türevi **içtekinin değerinde** hesaplayın. Normal eğimi −1/m'dir.
:::

**Sınav ipucu:** Bu tablo deneme öncesi beş dakikalık tekrar için idealdir; özellikle logaritma ve trigonometri satırlarını yüksek sesle okuyarak pekiştirin.

## 12. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Doğrudan türev hesabı:** Bir noktadaki türev değeri. İfadeyi önce sadeleştirin (üslü yazım, logaritma özellikleri, trigonometrik özdeşlikler).
2. **Tanım kalıpları:** lim h→0 biçimli ifadeleri (m − n)·f′(a) kuralıyla çözün.
3. **Değer tablosu soruları:** f, g, f′, g′ değerleri verilir; çarpım, bölüm ya da bileşke türevi istenir.
4. **Türevlenebilirlik:** Parçalı fonksiyonda parametre bulma (iki denklem), mutlak değerde köşe sayısı.
5. **Teğet ve normal:** Denklem, eksen kesimi, alan, paralellik ve diklik koşulları, dış noktadan teğet.
6. **Fizik bağlamlı sorular:** Konum–hız–ivme ilişkisi; ortalama ve anlık hız ayrımı.
7. **ÖABT ek tipleri:** Kapalı türev, ters fonksiyonun türevi, yüksek mertebeden türev örüntüleri.

### Zaman kazandıran stratejiler

- **Sadeleştir, sonra türet:** ln[(x² + 3)/(x + 1)] gibi ifadelerde logaritma özellikleri işlem süresini yarıya indirir.
- **Sayıyı erken yerleştir:** Uzun bir türevi tam sadeleştirmek yerine, kuralı yazar yazmaz istenen noktayı yerine koyun.
- **İşaret kontrolü:** Fonksiyon o noktada artıyorsa türev pozitif, azalıyorsa negatif olmalıdır; bu basit gözlem birçok çeldiriciyi eler.
- **Kısa yol formülleri:** (ax + b)/(cx + d) için (ad − bc)/(cx + d)²; √u için u′/(2√u).

### Çalışma önerisi

- Türev tablolarını hap kartlarla her gün kısa sürelerle tekrar edin; kuralları düşünmeden yazabilir hâle gelmek hedeflenmelidir.
- Limit konusundaki "tanım kalıplarını" bu bölümle birlikte çalışın.
- Kuralları oturttuktan sonra "Türevin Uygulamaları" konusuna geçin; artan-azalan fonksiyonlar ve ekstremum soruları bu bölümdeki işlem hızına dayanır.

**Sınav ipucu:** AYT'de türev alma kuralları çoğunlukla tek başına değil, teğet, ekstremum ya da integral sorularının bir adımı olarak karşınıza çıkar; işlem hatasına karşı her sonucu bir kez geri kontrol etmek puan kaybını önler.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın 12. sınıf türev kazanımları (anlık değişim oranı, türevin tanımı, türevlenebilirlik, türev alma kuralları, teğet doğrusu) ile ÖSYM YKS AYT Matematik testinin kapsamı esas alınarak hazırlanmıştır. Kapalı fonksiyonun türevi ve ters fonksiyonun türevi ÖABT Matematik (analiz) alan bilgisi kapsamında eklenmiştir; bu başlıkların AYT'deki yeri öğretim programı sürümüne göre değişebileceğinden ÖSYM'nin güncel kılavuzu takip edilmelidir. Örnek soruların tamamı özgündür ve her sonuç ikinci bir yöntemle kontrol edilmiştir.
:::
