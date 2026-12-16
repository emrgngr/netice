:::bilgi Bu konuda neler öğreneceksiniz?
- Ters türev kavramı, belirsiz integral ve integral sabiti
- Temel integral kuralları: kuvvet, üstel, logaritmik ve trigonometrik fonksiyonlar
- Değişken değiştirme yöntemi (belirsiz ve belirli integralde)
- Kısmi integrasyon (ÖABT düzeyi; AYT'deki yeri için kapsam notuna bakınız)
- Riemann toplamı: alt aralıklar, sol uç, sağ uç ve orta nokta toplamları; toplamın limiti
- Belirli integralin özellikleri; tek ve çift fonksiyonlarda simetri
- Analizin Temel Teoremi ve integralle tanımlı fonksiyonların türevi
- Eğri altındaki alan, iki eğri arasındaki alan, hız–yol uygulamaları
:::

İntegral, türevin tersine işleyen bir süreçtir: türev bir fonksiyonun **değişim hızını** verirken integral, değişim hızından **toplam değişimi** ve eğri altındaki **alanı** hesaplar. AYT Matematikte integral soruları genellikle testin son bölümünde yer alır; belirsiz integral kuralları, belirli integralin özellikleri ve alan hesabı en sık görülen tiplerdir. ÖABT Matematik adayları için ise integral, değişken değiştirme ve kısmi integrasyon gibi tekniklerle birlikte analizin ana gövdesini oluşturur.

## 1. Belirsiz İntegral ve Ters Türev

### Ters türev

F′(x) = f(x) ise F, f'nin bir **ters türevidir** (ilkel fonksiyonu). Örneğin (x³)′ = 3x² olduğundan x³, 3x²'nin bir ters türevidir. Ancak x³ + 5 ve x³ − 2 de aynı türeve sahiptir; sabitin türevi sıfırdır.

### Belirsiz integral

f'nin bütün ters türevlerinin kümesi **belirsiz integral** olarak adlandırılır:

∫f(x) dx = F(x) + C.

Burada ∫ integral işareti, f(x) integrand, dx integralin hangi değişkene göre alındığını gösterir ve C **integral sabitidir**. Türevi aynı olan iki fonksiyon yalnızca bir sabit kadar farklı olabileceğinden C mutlaka yazılır.

**Sağlama ilkesi:** Bir integral sonucunun doğruluğu, sonucun türevi alınarak denetlenir. Türev integrandı veriyorsa sonuç doğrudur.

**Başlangıç koşulu:** Soruda grafiğin geçtiği bir nokta ya da fonksiyonun bir değeri verilirse C belirlenir ve tek bir fonksiyon elde edilir.

:::ornek Örnek 1 — Türevden fonksiyona
f′(x) = 3x² − 2x + 1 ve f(1) = 2 olduğuna göre f(2) kaçtır?

A) 5
B) 6
C) 8
D) 9
E) 7
---
f(x) = ∫(3x² − 2x + 1) dx = x³ − x² + x + C.

f(1) = 1 − 1 + 1 + C = 2 → C = 1.

f(2) = 8 − 4 + 2 + 1 = 7.

B seçeneği integral sabitini (1) eklemeyi unutmaktan doğar: 8 − 4 + 2 = 6. **Doğru cevap: E.**
:::

:::ornek Örnek 2 — Önce sadeleştir, sonra integral al
∫(x² + 1)²/x² dx integralinin sonucu aşağıdakilerden hangisidir?

A) x³/3 + 2x − 1/x + C
B) (x² + 1)³/(3x²) + C
C) x³/3 + 2x + 1/x + C
D) x³/3 + x − 1/x + C
E) x² + 2 + 1/x² + C
---
Pay açılır ve her terim x²'ye bölünür: (x⁴ + 2x² + 1)/x² = x² + 2 + x⁻².

∫(x² + 2 + x⁻²) dx = x³/3 + 2x + x⁻¹/(−1) + C = x³/3 + 2x − 1/x + C.

B seçeneği bölümün integralini pay ve paydanın ayrı ayrı işlemi sanmaktan doğar; böyle bir kural yoktur. C seçeneği x⁻²'nin integralinde işaret hatasıdır. E seçeneği ise yalnız sadeleştirilmiş integranddır, integral değildir. **Doğru cevap: A.**
:::

**Sınav ipucu:** Bölüm ya da kare biçimindeki integrandları önce açıp terimlere ayırın. "Çarpımın/bölümün integrali, integrallerin çarpımı/bölümü değildir" kuralı en sık sınanan kavram yanılgısıdır.

## 2. Temel İntegral Kuralları

| İntegral | Sonuç |
|---|---|
| ∫xⁿ dx (n ≠ −1) | xⁿ⁺¹/(n + 1) + C |
| ∫(1/x) dx | ln∣x∣ + C |
| ∫eˣ dx | eˣ + C |
| ∫e^(kx) dx | e^(kx)/k + C |
| ∫aˣ dx | aˣ/ln a + C |
| ∫sin x dx | −cos x + C |
| ∫cos x dx | sin x + C |
| ∫(1 + tan² x) dx | tan x + C |
| ∫(1 + cot² x) dx | −cot x + C |

Tablodaki "ln∣x∣" ifadesinde dikey çizgiler mutlak değerdir: 1/x fonksiyonu negatif x'ler için de tanımlı olduğundan ters türevde mutlak değer kullanılır.

**Doğrusallık:** ∫[a·f(x) ± b·g(x)] dx = a∫f(x) dx ± b∫g(x) dx.

**İç ifade doğrusal ise:** ∫f(ax + b) dx = F(ax + b)/a + C. Türevde iç katsayı çarpılır, integralde bölünür.

:::ornek Örnek 3 — Üstel ve trigonometrik terimler
∫(4ˣ + cos 2x) dx integralinin sonucu aşağıdakilerden hangisidir?

A) 4ˣ ln 4 + 2 sin 2x + C
B) 4ˣ/ln 4 − sin 2x/2 + C
C) 4ˣ⁺¹/(x + 1) + sin 2x/2 + C
D) 4ˣ/ln 4 + sin 2x/2 + C
E) 4ˣ/ln 4 + 2 sin 2x + C
---
∫4ˣ dx = 4ˣ/ln 4 + C (üstel kural; ln 4'e bölünür).

∫cos 2x dx = sin 2x/2 + C (iç katsayıya bölünür).

A seçeneği her iki terimde de türev alır. C seçeneği kuvvet kuralını üstel fonksiyona uygulamaktır. E seçeneği iç katsayıya bölmek yerine çarpmaktır. **Doğru cevap: D.**
:::

**Sınav ipucu:** Seçenekli belirsiz integral sorularında en hızlı yol, seçeneklerin türevini almaktır; integrandı veren seçenek doğrudur.

## 3. Değişken Değiştirme Yöntemi

İntegrandın içinde bir **iç fonksiyon g(x)** ve onun **türevi g′(x)** (ya da sabit katı) birlikte bulunuyorsa u = g(x) dönüşümü yapılır:

u = g(x), du = g′(x) dx → ∫f(g(x))·g′(x) dx = ∫f(u) du.

Bu yöntem zincir kuralının tersidir.

### Sık görülen kalıplar

| İntegral | Sonuç |
|---|---|
| ∫[f(x)]ⁿ·f′(x) dx | [f(x)]ⁿ⁺¹/(n + 1) + C |
| ∫f′(x)/f(x) dx | ln∣f(x)∣ + C |
| ∫e^f(x)·f′(x) dx | e^f(x) + C |
| ∫f′(x)/√f(x) dx | 2√f(x) + C |
| ∫sin(f(x))·f′(x) dx | −cos(f(x)) + C |

### Belirli integralde değişken değiştirme

Belirli integralde u = g(x) dönüşümü yapılınca **sınırlar da değiştirilir**: x = a → u = g(a), x = b → u = g(b). Böylece sonuç eski değişkene geri çevrilmeden hesaplanabilir.

:::ornek Örnek 4 — Köklü ifade ve değişken değiştirme
∫x²√(x³ + 1) dx integralinin sonucu aşağıdakilerden hangisidir?

A) (2/3)(x³ + 1)^(3/2) + C
B) (2/9)(x³ + 1)^(3/2) + C
C) (1/3)(x³ + 1)^(1/2) + C
D) (x³/3)·(2/3)(x³ + 1)^(3/2) + C
E) (3/2)(x³ + 1)^(3/2) + C
---
u = x³ + 1 → du = 3x² dx → x² dx = du/3.

∫√u · du/3 = (1/3) · u^(3/2)/(3/2) + C = (1/3)(2/3)u^(3/2) + C = (2/9)(x³ + 1)^(3/2) + C.

A seçeneği du = 3x² dx'teki 3'e bölmeyi unutmaktır. D seçeneği x² çarpanını ayrıca integre etmektir; x² dx zaten du'nun içine girmiştir. **Doğru cevap: B.**
:::

:::ornek Örnek 5 — f′/f kalıbı
∫tan x dx integralinin sonucu aşağıdakilerden hangisidir?

A) 1 + tan² x + C
B) ln|sin x| + C
C) −ln|cos x| + C
D) tan² x/2 + C
E) ln|cos x| + C
---
tan x = sin x/cos x. Paydanın türevi (cos x)′ = −sin x'tir; pay, paydanın türevinin eksi katıdır.

∫sin x/cos x dx = −∫(−sin x)/cos x dx = −ln|cos x| + C.

A seçeneği tan x'in türevidir. E seçeneği eksi işaretini unutmaktır. Sağlama: (−ln|cos x|)′ = −(−sin x)/cos x = tan x ✓. **Doğru cevap: C.**
:::

:::ornek Örnek 6 — Belirli integralde sınır değiştirme
∫₀^(π/2) sin x · cos³ x dx integralinin değeri kaçtır?

A) 1/4
B) −1/4
C) 1/2
D) 1
E) 0
---
u = cos x → du = −sin x dx. Sınırlar: x = 0 → u = 1; x = π/2 → u = 0.

∫₁⁰ u³ · (−du) = ∫₀¹ u³ du = 1/4.

B seçeneği du'daki eksi işaretiyle sınırların yer değiştirmesinden doğan işaretleri birlikte düzeltmemekten doğar. İntegrand [0, π/2] aralığında pozitif olduğundan sonucun pozitif olması gerektiği bir kontroldür. **Doğru cevap: A.**
:::

:::dikkat Sık yapılan hata: du'daki sabiti unutmak
u = x³ + 1 için du = 3x² dx'tir; integrandda yalnız x² dx varsa x² dx = du/3 yazılmalıdır. Sabit çarpanı unutmak, seçeneklerde neredeyse her zaman bulunan bir çeldiriciye götürür. Ayrıca belirli integralde sınırları değiştirmeyi unutmak, sonucu tümüyle yanlış yapar.
:::

**Sınav ipucu:** Değişken değiştirmede "içerideki ifadenin türevi dışarıda var mı?" sorusunu sorun. Varsa u o ifadedir; sabit farkı varsa bölerek dengeleyin.

## 4. Kısmi İntegrasyon

Çarpımın türevi kuralı (uv)′ = u′v + uv′ her iki yanın integrali alınıp düzenlenirse

∫u dv = u·v − ∫v du

formülü elde edilir. Bu yöntem, integrand iki farklı türden fonksiyonun çarpımı olduğunda (polinom × üstel, polinom × trigonometrik, logaritma × polinom) kullanılır.

**u seçimi:** Türevi alındıkça basitleşen fonksiyon u seçilir. Yaygın öncelik sırası: logaritmik, polinom, trigonometrik, üstel (kaynaklarda "LAPTÜ" benzeri kısaltmalarla anılır).

**Kapsam notu:** Kısmi integrasyon, ÖABT Matematik ve üniversite analiz derslerinde temel bir tekniktir. AYT'deki yeri öğretim programı sürümüne göre değişmiştir; güncel ortaöğretim programında yer almadığı yaygın olarak belirtilmektedir. AYT adayları bu bölümü ÖSYM'nin güncel kılavuzuna göre değerlendirmeli, ÖABT adayları ise mutlaka çalışmalıdır.

:::ornek Örnek 7 — Polinom ve trigonometrik çarpım
∫x · cos x dx integralinin sonucu aşağıdakilerden hangisidir?

A) x sin x − cos x + C
B) (x²/2) sin x + C
C) x sin x + cos x + C
D) −x sin x + cos x + C
E) sin x + x cos x + C
---
u = x, dv = cos x dx → du = dx, v = sin x.

∫x cos x dx = x sin x − ∫sin x dx = x sin x − (−cos x) + C = x sin x + cos x + C.

A seçeneği ∫sin x dx = −cos x sonucundaki eksi işaretini ikinci kez kullanmamaktır. B seçeneği çarpanları ayrı ayrı integre etmektir. Sağlama: (x sin x + cos x)′ = sin x + x cos x − sin x = x cos x ✓. **Doğru cevap: C.**
:::

:::ornek Örnek 8 — Kısmi integrasyonla belirli integral
∫₀¹ x · eˣ dx integralinin değeri kaçtır?

A) e
B) e − 1
C) 0
D) 1
E) 2e − 1
---
Ters türev eˣ(x − 1) (u = x, dv = eˣ dx).

[eˣ(x − 1)]₀¹ = e¹ · 0 − e⁰ · (−1) = 0 + 1 = 1.

B seçeneği eˣ'in [0, 1]'deki integralidir; x çarpanını göz ardı etmektir. A seçeneği yalnız xeˣ terimini değerlendirmektir. **Doğru cevap: D.**
:::

**Sınav ipucu:** Kısmi integrasyonda sonucu her zaman türev alarak kontrol edin; işaret hataları bu yöntemde çok sıktır ve türev sağlaması onları anında yakalar.

## 5. Riemann Toplamı

### Fikir

f ≥ 0 sürekli bir fonksiyonun [a, b] üzerindeki grafiği altında kalan alanı yaklaşık hesaplamak için aralık n eşit parçaya bölünür:

Δx = (b − a)/n, xₖ = a + k·Δx.

Her parçada bir dikdörtgen kurulur; yüksekliği o parçada seçilen noktadaki fonksiyon değeridir.

| Toplam | Seçilen nokta | Artan fonksiyonda |
|---|---|---|
| Sol uç toplamı | Her parçanın sol ucu | Alanı eksik tahmin eder |
| Sağ uç toplamı | Her parçanın sağ ucu | Alanı fazla tahmin eder |
| Orta nokta toplamı | Her parçanın ortası | Genellikle daha iyi yaklaşım |

Azalan fonksiyonda sol ve sağ uç toplamlarının rolleri yer değiştirir.

### Toplamın limiti: belirli integral

n → ∞ iken Riemann toplamlarının limiti **belirli integral** olarak tanımlanır:

∫ₐᵇ f(x) dx = lim n→∞ Σ f(xₖ)·Δx.

Özel durum: lim n→∞ (1/n) Σ f(k/n) = ∫₀¹ f(x) dx.

:::ornek Örnek 9 — Sol uç Riemann toplamı
f(x) = 2x + 1 fonksiyonunun [0, 3] aralığı 3 eşit parçaya bölünerek sol uç noktalarla hesaplanan Riemann toplamı kaçtır?

A) 12
B) 15
C) 9
D) 6
E) 10
---
Δx = 1; sol uçlar 0, 1, 2. Fonksiyon değerleri 1, 3, 5.

Toplam: (1 + 3 + 5) · 1 = 9.

A seçeneği gerçek integral değeridir: ∫₀³ (2x + 1) dx = 9 + 3 = 12. B seçeneği sağ uç toplamıdır: (3 + 5 + 7) · 1 = 15. Artan fonksiyonda sol uç toplamı integralden küçük, sağ uç toplamı büyüktür; 9 < 12 < 15 sıralaması bunu doğrular. **Doğru cevap: C.**
:::

:::ornek Örnek 10 — Toplamın limitini integrale çevirme
lim n→∞ Σ (k = 1'den n'ye) (2/n)·(1 + 2k/n) limitinin değeri kaçtır?

A) 2
B) 3
C) 4
D) 6
E) 8
---
Δx = 2/n ve xₖ = 1 + 2k/n biçimi, [1, 3] aralığının n eşit parçaya bölündüğünü gösterir (k = 0'da 1, k = n'de 3). Fonksiyon f(x) = x'tir.

Limit = ∫₁³ x dx = [x²/2]₁³ = 9/2 − 1/2 = 4.

A seçeneği aralığı [0, 2] sanmaktan doğar: ∫₀² x dx = 2. Riemann toplamını integrale çevirirken önce Δx'i, sonra xₖ'nin başlangıç değerini (a) ve bitiş değerini (b) belirleyin. **Doğru cevap: C.**
:::

**Sınav ipucu:** Toplam sembolü içeren limit sorularında "1/n çarpanı Δx'tir, k/n ise x'tir" çevirisini yapın; çoğu soru tek satırlık bir belirli integrale dönüşür.

## 6. Belirli İntegralin Özellikleri

| Özellik | Açıklama |
|---|---|
| ∫ₐᵃ f(x) dx = 0 | Genişliği sıfır aralık |
| ∫ₐᵇ f = −∫ᵦᵃ f | Sınırlar yer değiştirince işaret değişir |
| ∫ₐᵇ f + ∫ᵦᶜ f = ∫ₐᶜ f | Aralık toplama |
| ∫ₐᵇ (k·f ± g) = k∫f ± ∫g | Doğrusallık |
| f ≥ 0 ise ∫ₐᵇ f ≥ 0 | Pozitiflik |
| f tek ise ∫₋ₐᵃ f = 0 | Simetrik aralıkta tek fonksiyon |
| f çift ise ∫₋ₐᵃ f = 2∫₀ᵃ f | Simetrik aralıkta çift fonksiyon |

### Parçalı ve mutlak değerli fonksiyonlar

İntegral, kuralın değiştiği noktalardan (parçalı fonksiyon) ya da mutlak değerin içini sıfır yapan noktalardan bölünür; her parçada uygun kural kullanılır.

:::ornek Örnek 11 — Simetriden yararlanma
∫₋π^π (x³ cos x + 2) dx integralinin değeri kaçtır?

A) 0
B) 2π
C) 4π
D) 2π³
E) π
---
g(x) = x³ cos x için g(−x) = (−x)³ cos(−x) = −x³ cos x = −g(x): tek fonksiyondur. Simetrik aralıktaki integrali 0'dır.

Geriye ∫₋π^π 2 dx = 2 · 2π = 4π kalır.

A seçeneği tüm integrandı tek sanmaktan, B seçeneği aralık uzunluğunu π almaktan doğar. Tek × çift = tek, tek × tek = çift kuralı fonksiyonun türünü hızla belirler. **Doğru cevap: C.**
:::

:::ornek Örnek 12 — Mutlak değerli integral
∫₀⁴ |x² − 4x + 3| dx integralinin değeri kaçtır?

A) 4/3
B) 8/3
C) 0
D) 4
E) 16/3
---
x² − 4x + 3 = (x − 1)(x − 3); [0, 1] ve [3, 4]'te pozitif, [1, 3]'te negatif. Ters türev F(x) = x³/3 − 2x² + 3x.

F(0) = 0, F(1) = 1/3 − 2 + 3 = 4/3, F(3) = 9 − 18 + 9 = 0, F(4) = 64/3 − 32 + 12 = 4/3.

∫₀¹ = 4/3 − 0 = 4/3; ∫₁³ |…| = −(0 − 4/3) = 4/3; ∫₃⁴ = 4/3 − 0 = 4/3. Toplam 4.

A seçeneği mutlak değeri yok saymaktır: F(4) − F(0) = 4/3, yani eksen altındaki parça artı parçalardan birini götürmüştür. C seçeneği ise eksi ve artı parçaların tamamen birbirini götürdüğünü sanmaktan doğar. **Doğru cevap: D.**
:::

**Sınav ipucu:** Simetrik aralık [−a, a] gördüğünüz anda integrandı tek ve çift parçalarına ayırın; tek parçalar hesap yapmadan sıfırlanır.

## 7. Analizin Temel Teoremi

### Birinci kısım: integral fonksiyonunun türevi

f sürekli ise G(x) = ∫ₐˣ f(t) dt fonksiyonu türevlenebilirdir ve

G′(x) = f(x).

Üst sınır bir fonksiyon olduğunda zincir kuralı eklenir:

d/dx ∫ₐ^g(x) f(t) dt = f(g(x)) · g′(x).

Her iki sınır da fonksiyonsa: d/dx ∫_h(x)^g(x) f(t) dt = f(g(x))·g′(x) − f(h(x))·h′(x).

### İkinci kısım: belirli integralin hesabı

F, f'nin bir ters türevi ise

∫ₐᵇ f(x) dx = F(b) − F(a).

Bu teorem türev ile integrali birbirine bağlar: belirli integral, alan gibi geometrik bir niceliği bir ters türevin iki değeri arasındaki farka indirger. Sonuç C'den bağımsızdır; çünkü C fark alınırken sadeleşir.

:::ornek Örnek 13 — Üst sınırı fonksiyon olan integral
F(x) = ∫₂^(x³) dt/(t + 1) olduğuna göre F′(1) kaçtır?

A) 1/2
B) 3/2
C) 3
D) 1/3
E) 3/4
---
F′(x) = [1/(x³ + 1)] · (x³)′ = 3x²/(x³ + 1).

F′(1) = 3/2.

A seçeneği iç türevi (3x²) unutmaktır. Alt sınır sabit olduğu için türeve katkısı yoktur. **Doğru cevap: B.**
:::

:::ornek Örnek 14 — İntegral denkleminden fonksiyon bulma
f sürekli bir fonksiyon ve her x için ∫₀ˣ f(t) dt = x³ + 2x² olduğuna göre f(1) kaçtır?

A) 3
B) 5
C) 4
D) 7
E) 11
---
Her iki tarafın x'e göre türevi alınır: f(x) = 3x² + 4x.

f(1) = 3 + 4 = 7.

A seçeneği eşitliğin sağ tarafının x = 1'deki değeridir (1 + 2); bu f'nin değil, integralin değeridir. **Doğru cevap: D.**
:::

**Sınav ipucu:** "∫ₐˣ" biçimli bir ifadenin türevi sorulduğunda integrali hesaplamaya çalışmayın; integrandı üst sınırda değerlendirin ve üst sınırın türeviyle çarpın.

## 8. Alan Hesabı

### Eğri ile x ekseni arasındaki alan

- f ≥ 0 ise alan = ∫ₐᵇ f(x) dx.
- f ≤ 0 ise alan = −∫ₐᵇ f(x) dx.
- f işaret değiştiriyorsa alan = ∫ₐᵇ |f(x)| dx: aralık köklerden bölünür, eksen altındaki parçaların işareti değiştirilir.

**Belirli integral ≠ alan:** Belirli integral, x ekseninin üstündeki alanlardan altındaki alanların çıkarılmasıyla elde edilen **işaretli alandır**.

### İki eğri arasındaki alan

f(x) ≥ g(x) olan [a, b] aralığında:

Alan = ∫ₐᵇ [f(x) − g(x)] dx (üstteki eksi alttaki).

1. Kesişim noktaları bulunur (f(x) = g(x)).
2. Hangi eğrinin üstte olduğu, aralıktan seçilen bir değerle belirlenir.
3. Eğriler aralık içinde yer değiştiriyorsa integral parçalanır.

**Kısa yol (parabol–doğru, parabol–parabol):** Fark fonksiyonu f − g ikinci dereceden ve baş katsayısı a ise, x₁ ve x₂ kökleri arasındaki alan |a|(x₂ − x₁)³/6'dır.

### y'ye göre integral

Bölge sağ ve sol eğrilerle daha kolay betimleniyorsa x = h(y) biçimine geçilir: Alan = ∫ (sağdaki − soldaki) dy.

:::ornek Örnek 15 — İşaret değiştiren fonksiyon
y = x³ − x eğrisi ile x ekseni arasında, x = −1 ile x = 1 arasında kalan bölgelerin toplam alanı kaç birimkaredir?

A) 0
B) 1/4
C) 1
D) 1/2
E) 2
---
x³ − x = x(x − 1)(x + 1); [−1, 0]'da pozitif, [0, 1]'de negatif.

Fonksiyon tek olduğundan iki parçanın alanları eşittir: ∫₀¹ (x − x³) dx = 1/2 − 1/4 = 1/4.

Toplam alan 2 · 1/4 = 1/2.

A seçeneği doğrudan ∫₋₁¹ (x³ − x) dx = 0 hesaplamaktır; tek fonksiyonun integrali sıfırdır ama alanı sıfır değildir. **Doğru cevap: D.**
:::

:::ornek Örnek 16 — Parabol ile doğru arasındaki alan
y = x² − 2x parabolü ile y = x doğrusu arasında kalan bölgenin alanı kaç birimkaredir?

A) 9/2
B) 9
C) 27/2
D) 3
E) 9/4
---
Kesişim: x² − 2x = x → x² − 3x = 0 → x = 0 ve x = 3.

Aralıkta doğru üsttedir (x = 1'de 1 > −1). Alan = ∫₀³ [x − (x² − 2x)] dx = ∫₀³ (3x − x²) dx = 27/2 − 9 = 9/2.

Kısa yol: |a|(x₂ − x₁)³/6 = 27/6 = 9/2 ✓. C seçeneği yalnız ∫₀³ 3x dx'tir. **Doğru cevap: A.**
:::

:::ornek Örnek 17 — y'ye göre integral
y = √x eğrisi, y = x − 2 doğrusu ve x ekseni arasında kalan bölgenin alanı kaç birimkaredir?

A) 8/3
B) 16/3
C) 10/3
D) 4
E) 2
---
Bölgeyi y'ye göre betimlemek daha kolaydır: eğri x = y², doğru x = y + 2. Eğri ile doğru y² = y + 2 → y = 2'de kesişir (y ≥ 0). Bölge 0 ≤ y ≤ 2 aralığında, solda x = y², sağda x = y + 2 ile sınırlıdır.

Alan = ∫₀² [(y + 2) − y²] dy = [y²/2 + 2y − y³/3]₀² = 2 + 4 − 8/3 = 10/3.

x'e göre çözmek iki ayrı integral gerektirir: ∫₀⁴ √x dx − (doğrunun altındaki üçgen) = 16/3 − 2 = 10/3 ✓. B seçeneği üçgeni çıkarmayı unutmaktır. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata: integrali alan sanmak
∫₀³ (x² − 2x) dx = 0 çıkar; ama bu, eğri ile x ekseni arasında alan olmadığı anlamına gelmez. Eksen altındaki ve üstündeki alanlar eşit olduğu için birbirini götürmüştür. Soruda "alan" kelimesi geçiyorsa her zaman önce kökleri bulun, işaret tablosu yapın.
:::

**Sınav ipucu:** Alan sorularında küçük bir taslak çizmek (kökler, kesişimler, hangi eğrinin üstte olduğu) hem integral sınırlarını hem işaretleri doğru kurmanın en güvenilir yoludur. Parabol–doğru alanlarında |a|(x₂ − x₁)³/6 formülü saniyeler kazandırır.

## 9. Uygulamalar: Hız, Yol ve Toplam Değişim

### Toplam değişim

∫ₐᵇ f′(x) dx = f(b) − f(a): bir niceliğin değişim hızının integrali, o niceliğin toplam değişimidir. Örneğin bir deponun dolma hızı integre edilirse depodaki su miktarının değişimi bulunur.

### Hız ve yol

- Yer değiştirme = ∫ₐᵇ v(t) dt = s(b) − s(a)
- Toplam yol = ∫ₐᵇ |v(t)| dt

Hız aralık içinde işaret değiştiriyorsa (cisim geri dönüyorsa) toplam yol yer değiştirmeden büyüktür.

:::ornek Örnek 18 — Toplam yol ve yer değiştirme
Doğrusal bir yolda hareket eden bir cismin hızı v(t) = t² − 4t + 3 m/s'dir. Cismin [0, 3] zaman aralığında aldığı toplam yol kaç metredir?

A) 0
B) 4/3
C) 8/3
D) 4
E) 3
---
v(t) = (t − 1)(t − 3): [0, 1]'de pozitif, [1, 3]'te negatif. Ters türev S(t) = t³/3 − 2t² + 3t.

S(0) = 0, S(1) = 4/3, S(3) = 9 − 18 + 9 = 0.

İlk parça: 4/3 − 0 = 4/3. İkinci parça: |0 − 4/3| = 4/3. Toplam yol 8/3 m.

A seçeneği yer değiştirmedir (S(3) − S(0) = 0): cisim başladığı yere geri dönmüştür ama yol almıştır. **Doğru cevap: C.**
:::

**Sınav ipucu:** "Toplam yol" ve "alan" sorularının matematiği aynıdır: mutlak değerin integrali. "Yer değiştirme" ve "belirli integral" de aynıdır: işaretli değer.

## 10. Özet Tablo

| Konu | Temel araç | Dikkat |
|---|---|---|
| Belirsiz integral | Ters türev + C | Sabit unutulmaz |
| Kuvvet kuralı | xⁿ⁺¹/(n + 1) | n = −1 için ln∣x∣ |
| Üstel | eˣ; aˣ/ln a | Kuvvet kuralı uygulanmaz |
| Trigonometrik | ∫sin = −cos; ∫cos = sin | İç katsayıya böl |
| Değişken değiştirme | u = iç ifade | du'daki sabit, sınırlar |
| Kısmi integrasyon | uv − ∫v du | ÖABT; u seçimi |
| Riemann toplamı | Σ f(xₖ)Δx | Sol/sağ uç farkı |
| Özellikler | Aralık toplama, simetri | Tek fonksiyon → 0 |
| Temel teorem | F(b) − F(a); G′ = f | Üst sınır fonksiyonsa zincir kuralı |
| Alan | ∫∣f∣ ya da ∫(üst − alt) | Kökleri bul, parçala |
| Hareket | ∫v = yer değiştirme; ∫∣v∣ = yol | Yön değişimi |

Tablodaki dikey çizgili ifadeler (ln∣x∣, ∫∣f∣, ∫∣v∣) mutlak değeri gösterir.

:::akilda Akılda kalsın
İntegral, türevin tersidir: **türev al, integrandı bul** sağlaması her zaman elinizdedir. Belirsiz integralde **+ C**, değişken değiştirmede **du'daki sabit ve yeni sınırlar**, alan sorularında **mutlak değer** unutulmaz. Belirli integral işaretli alandır; gerçek alan ve toplam yol için önce kökleri bulup parçalara ayırın. Analizin Temel Teoremi iki yönlü çalışır: ∫ₐᵇ f = F(b) − F(a) ve (∫ₐˣ f)′ = f(x).
:::

**Sınav ipucu:** Bu tabloyu deneme öncesinde gözden geçirirken özellikle "Dikkat" sütununa odaklanın; ÖSYM'nin integral çeldiricilerinin neredeyse tamamı bu sütundaki hatalardan üretilir.

## 11. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Belirsiz integral sonucu seçme:** Seçeneklerin türevini alarak çözün.
2. **f′ ve bir değer verilip f(b) istenmesi:** Ters türev + C'nin bulunması.
3. **Değişken değiştirme:** f′/f, fⁿ·f′, e^f·f′ kalıpları.
4. **Belirli integral hesabı ve özellikleri:** Aralık toplama, sınır değiştirme, simetri, parçalı fonksiyon.
5. **Temel teorem soruları:** ∫ₐ^g(x) türevleri, integral denklemlerinden f bulma, 0/0 limitlerinde integral fonksiyonu.
6. **Grafik bilgisiyle integral:** Grafik ile eksen arasındaki alanlar verilir; işaretli toplam istenir.
7. **Alan:** Eğri–eksen ve iki eğri arası; parametreli alan (alan verilip parametre istenmesi).
8. **Riemann toplamı:** Sol/sağ uç hesapları ve toplamın limitini integrale çevirme.
9. **Uygulama:** Hız–yol, değişim oranından toplam değişim, teğet eğiminden eğri denklemi.

### Zaman kazandıran stratejiler

- **Türevle sağlama:** Seçenekli belirsiz integrallerde integral almak yerine seçeneklerin türevine bakın.
- **Simetri:** [−a, a] aralığında tek terimleri hemen silin.
- **Alan formülü:** Parabol–doğru alanı |a|(x₂ − x₁)³/6.
- **Geometri:** Doğrusal ya da mutlak değerli integrandlarda integrali üçgen ve yamuk alanlarıyla hesaplayın.

### Çalışma önerisi

- Türev tablosunu ters yönde okuyarak integral tablosunu ezberleyin; iki tabloyu birlikte tekrar etmek kalıcılığı artırır.
- Değişken değiştirme için her gün birkaç soruda "u ne olmalı?" sorusunu yanıtlama alıştırması yapın.
- Alan sorularında her zaman taslak çizin; bu alışkanlık işaret hatalarını büyük ölçüde azaltır.
- ÖABT adayları kısmi integrasyon, trigonometrik dönüşümlü integraller ve hacim (dönel cisim) konularıyla çalışmayı genişletmelidir.

**Sınav ipucu:** AYT'de integral soruları testin sonunda yer aldığı için zaman baskısı altında çözülür; bu bölümdeki kısa yolları (türev sağlaması, simetri, alan formülü) otomatikleştirmek, son dakikalarda net kazandırır.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın 12. sınıf integral kazanımları (belirsiz integral, değişken değiştirme, Riemann toplamı, belirli integral ve özellikleri, Analizin Temel Teoremi, alan hesabı) ile ÖSYM YKS AYT Matematik testinin kapsamı esas alınarak hazırlanmıştır. Kısmi integrasyon ÖABT Matematik (analiz) alan bilgisi kapsamında eklenmiştir; AYT'deki yeri öğretim programı sürümüne göre değiştiğinden ÖSYM'nin güncel kılavuzu esas alınmalıdır. Türkiye Yüzyılı Maarif Modeli ile yenilenen ortaöğretim matematik programında integral konusuna yer verilmediği kamuoyuna duyurulmuştur; bu değişikliğin YKS'ye yansıyacağı yıl, yeni programla öğrenim gören öğrencilerin sınava gireceği döneme bağlıdır ve ÖSYM duyurularından izlenmelidir. Örnek soruların tamamı özgündür ve her sonuç türev sağlaması ya da ikinci bir yöntemle kontrol edilmiştir.
:::
