:::bilgi Bu konuda neler öğreneceksiniz?
- Limitin ε-δ tanımı, tek yönlü limitler, belirsizlik biçimleri ve özel limitler
- Süreklilik, süreksizlik türleri, ara değer ve ekstremum değer teoremleri
- Türevin tanımı, türev kuralları, kapalı türev, ters fonksiyonun türevi
- Rolle ve ortalama değer teoremleri; artan-azalan, ekstremum, bükeylik ve büküm noktası
- Belirsiz ve belirli integral, integrasyon teknikleri, analizin temel teoremi
- Alan, hacim, yay uzunluğu; has olmayan integraller
- Diziler, seriler, yakınsaklık testleri, kuvvet ve Taylor serileri
- Çok değişkenli fonksiyonlar: limit, kısmi türev, gradyan, yönlü türev, ekstremum, çift katlı integral
:::

## 1. Limit ve Süreklilik

ÖABT Matematik testinde analiz soruları, lise müfredatının hemen üzerindeki kavramsal derinliği ölçer. Soru kökü çoğu zaman kısa bir hesap ister; ancak çeldiriciler tipik kavram hatalarına göre kurulur. Bu nedenle her bölümde hem "nasıl hesaplanır" hem de "hangi hata hangi şıkka götürür" sorusunu birlikte düşünmek gerekir.

### Limitin tanımı

f fonksiyonu a noktasının bir komşuluğunda (a hariç olabilir) tanımlı olsun. Her ε > 0 için öyle bir δ > 0 bulunabiliyorsa ki 0 < |x − a| < δ olduğunda |f(x) − L| < ε oluyorsa lim(x→a) f(x) = L yazılır. Bu tanımın iki önemli sonucu vardır: limit, fonksiyonun a noktasındaki değerine bağlı değildir ve limit varsa tektir.

Tek yönlü limitler (x → a⁺ ve x → a⁻) eşitse limit vardır. Parçalı tanımlı fonksiyonlarda, mutlak değerli ve tam değerli ifadelerde kırılma noktalarında iki yönün ayrı ayrı incelenmesi gerekir. Örneğin f(x) = |x|/x için sağdan limit 1, soldan limit −1 olduğundan x = 0'da limit yoktur.

### Temel limitler ve belirsizlikler

| Limit | Değer |
|---|---|
| lim(x→0) sin x / x | 1 |
| lim(x→0) (1 − cos x) / x² | 1/2 |
| lim(x→0) (eˣ − 1) / x | 1 |
| lim(x→0) ln(1 + x) / x | 1 |
| lim(x→∞) (1 + a/x)^(bx) | e^(ab) |
| lim(x→0⁺) x·ln x | 0 |

Belirsizlik biçimleri yedi tanedir: 0/0, ∞/∞, 0·∞, ∞ − ∞, 1^∞, 0⁰ ve ∞⁰. L'Hôpital kuralı yalnız ilk ikisine doğrudan uygulanır: f ve g türevli, g' ≠ 0 ve lim f/g biçimi 0/0 ya da ∞/∞ ise lim f/g = lim f'/g' (sağdaki limit varsa). Üstel belirsizliklerde y = f^g yazıp ln y = g·ln f limiti bulunur, sonra e üssüne çıkılır. ∞ − ∞ biçiminde eşlenikle çarpma ya da ortak payda kullanılır.

Polinom ve köklü ifadelerin sonsuzdaki limitinde baskın terim kuralı hız kazandırır: lim(x→∞) (3x² + 1)/(5x² − x) = 3/5; pay derecesi büyükse limit ±∞, payda derecesi büyükse 0'dır.

### Süreklilik

f'nin a'da sürekli olması için üç koşul birlikte sağlanmalıdır: f(a) tanımlı, lim(x→a) f(x) var ve bu limit f(a)'ya eşit. Süreksizlik türleri şöyle sınıflandırılır:

- **Kaldırılabilir süreksizlik:** Limit var ama f(a) ya tanımsız ya da limitten farklı (ör. (x² − 1)/(x − 1), x = 1).
- **Sıçrama süreksizliği:** Sağ ve sol limitler var ama farklı (ör. tam değer fonksiyonu tam sayılarda).
- **Sonsuz süreksizlik:** Tek yönlü limitlerden en az biri sonsuz (ör. 1/x, x = 0).

Kapalı aralıkta sürekli fonksiyonlar için iki temel teorem vardır. **Ekstremum değer teoremi:** f, [a, b]'de sürekli ise bu aralıkta mutlak maksimum ve minimum değerlerini alır. **Ara değer teoremi:** f, [a, b]'de sürekli ve k, f(a) ile f(b) arasında bir değer ise f(c) = k olan bir c ∈ [a, b] vardır. Özel olarak f(a)·f(b) < 0 ise (a, b)'de en az bir kök vardır (Bolzano).

:::ornek Örnek 1 — Parçalı fonksiyonda süreklilik
f(x) = (x² − 9)/(x − 3) (x ≠ 3) ve f(3) = k biçiminde tanımlanan fonksiyon x = 3'te sürekli olduğuna göre k kaçtır?
A) 0
B) 3
C) 6
D) 9
E) Hiçbir k için sürekli olamaz
---
**Cevap: C.** x ≠ 3 için (x² − 9)/(x − 3) = x + 3 olduğundan lim(x→3) f(x) = 6. Süreklilik için f(3) = 6 olmalıdır. Bu bir kaldırılabilir süreksizlik örneğidir; k = 6 seçilerek giderilir. 0 seçeneği "0/0 = 0" yanılgısından, 9 ise payı tek başına hesaplamaktan doğar. E seçeneği yanlıştır; çünkü limit vardır ve sonludur.
:::

:::ornek Örnek 2 — Üstel belirsizlik
lim(x→0) (1 + 3x)^(1/x) limitinin değeri kaçtır?
A) 1
B) 3
C) e
D) e³
E) e^(1/3)
---
**Cevap: D.** 1^∞ belirsizliği. y = (1 + 3x)^(1/x) ⇒ ln y = ln(1 + 3x)/x. 0/0 biçimine L'Hôpital uygulanır: [3/(1 + 3x)]/1 → 3. Dolayısıyla y → e³. A seçeneği 1^∞'u 1 sanmaktır; e^(1/3) katsayıyı ters çevirmekten gelir.
:::

Sınav ipucu: Limit sorusunda ilk iş, ifadeyi yerine koyup biçimi belirlemektir; belirsizlik yoksa sonuç doğrudan bulunur, varsa biçime uygun aracı (eşlenik, L'Hôpital, logaritma, özel limit) seçin.

## 2. Türev ve Uygulamaları

### Tanım ve kurallar

f'(a) = lim(h→0) [f(a + h) − f(a)]/h. Bu limit varsa f, a'da türevlidir. Geometrik olarak f'(a), eğrinin (a, f(a)) noktasındaki teğetinin eğimidir. **Türevlenebilen fonksiyon süreklidir**; ancak sürekli her fonksiyon türevli değildir. Köşe (|x|), sivri uç (x^(2/3)) ve düşey teğet (x^(1/3)) noktalarında türev yoktur.

Temel kurallar:

- (u·v)' = u'v + uv'; (u/v)' = (u'v − uv')/v²
- Zincir kuralı: (f(g(x)))' = f'(g(x))·g'(x)
- (eᵘ)' = u'·eᵘ; (ln u)' = u'/u; (aᵘ)' = u'·aᵘ·ln a
- (sin u)' = u'·cos u; (cos u)' = −u'·sin u; (tan u)' = u'·(1 + tan²u)
- (arcsin u)' = u'/√(1 − u²); (arctan u)' = u'/(1 + u²)

**Kapalı türev:** F(x, y) = 0 eğrisinde dy/dx = −Fₓ/F_y. **Ters fonksiyonun türevi:** f(a) = b ve f'(a) ≠ 0 ise (f⁻¹)'(b) = 1/f'(a). **Parametrik türev:** x = x(t), y = y(t) için dy/dx = y'(t)/x'(t).

:::ornek Örnek 3 — Ters fonksiyonun türevi
f(x) = x³ + 2x − 1 fonksiyonunun tersi f⁻¹ olmak üzere (f⁻¹)'(2) kaçtır?
A) 1/14
B) 1/5
C) 5
D) 14
E) 1/2
---
**Cevap: B.** Önce f(a) = 2 olan a bulunur: a³ + 2a − 1 = 2 ⇒ a³ + 2a − 3 = 0 ⇒ a = 1 (f artan olduğundan tek kök). f'(x) = 3x² + 2 ⇒ f'(1) = 5. (f⁻¹)'(2) = 1/f'(1) = 1/5. 1/14 seçeneği f'(2) = 14 alarak yapılan tipik hatadır: türev, görüntüye değil ön görüntüye göre hesaplanır.
:::

### Ortalama değer teoremleri

**Rolle teoremi:** f, [a, b]'de sürekli, (a, b)'de türevli ve f(a) = f(b) ise f'(c) = 0 olan bir c ∈ (a, b) vardır. **Ortalama değer teoremi (Lagrange):** Aynı süreklilik-türevlilik koşullarında f'(c) = [f(b) − f(a)]/(b − a) olan bir c vardır. Geometrik anlamı: eğrinin bir noktasında teğet, uç noktaları birleştiren kirişe paraleldir.

Teoremin sonuçları sınavda sıkça öncül olarak gelir: Bir aralıkta f' = 0 ise f sabittir; f' = g' ise f − g sabittir; |f'| ≤ M ise |f(b) − f(a)| ≤ M·|b − a|.

### Artan-azalan, ekstremum, bükeylik

- f' > 0 olan aralıkta f artan, f' < 0 olan aralıkta azalandır.
- f'(c) = 0 ya da f'(c) tanımsız olan iç noktalar **kritik noktalardır**. f' işaret değiştiriyorsa yerel ekstremum vardır (birinci türev testi).
- İkinci türev testi: f'(c) = 0 ve f''(c) < 0 ise yerel maksimum, f''(c) > 0 ise yerel minimum; f''(c) = 0 ise test sonuç vermez.
- f'' > 0 ise eğri konveks (yukarı bükey, "çukur"), f'' < 0 ise konkavdır. f''nin işaret değiştirdiği noktalar **büküm noktalarıdır**.

Kapalı aralıkta mutlak ekstremum aranırken kritik noktalardaki değerler **uç noktalardaki değerlerle** birlikte karşılaştırılır.

:::ornek Örnek 4 — Optimizasyon
Çevresi 40 cm olan dikdörtgenler arasından alanı en büyük olanın alanı kaç cm²'dir?
A) 80
B) 96
C) 100
D) 120
E) 400
---
**Cevap: C.** Kenarlar x ve 20 − x olsun: A(x) = x(20 − x) = 20x − x². A'(x) = 20 − 2x = 0 ⇒ x = 10; A''(x) = −2 < 0 olduğundan maksimum. A(10) = 100. Sonuç, sabit çevreli dikdörtgenler içinde karenin en büyük alanlı olduğunu gösterir. 96 (8 × 12) ve 80 gibi değerler ekstremum olmayan örnek kenar seçimleridir.
:::

:::dikkat Sık yapılan hata
f'(c) = 0 olması c'nin ekstremum olduğunu göstermez: f(x) = x³ için f'(0) = 0 ama 0 ne maksimum ne minimumdur. Benzer biçimde f''(c) = 0 büküm noktası için yeterli değildir: f(x) = x⁴ için f''(0) = 0 olduğu hâlde eğri her yerde konvekstir. Her iki durumda da **işaret değişimi** kontrol edilmelidir.
:::

Sınav ipucu: Öncüllü türev sorularında "kritik nokta", "ekstremum noktası" ve "büküm noktası" kavramlarını ayrı ayrı test edin; çeldiriciler genellikle f' = 0 ile f'' = 0 köklerini yer değiştirerek kurulur.

## 3. İntegral ve Uygulamaları

### Belirsiz integral ve teknikler

F' = f ise ∫f(x) dx = F(x) + C. Temel teknikler:

- **Değişken değiştirme:** ∫f(g(x))·g'(x) dx = ∫f(u) du. Örneğin ∫2x·cos(x²) dx = sin(x²) + C.
- **Kısmi integrasyon:** ∫u dv = uv − ∫v du. Seçimde LAPTÜ sırası (Logaritma, Ters trigonometrik, Polinom, Trigonometrik, Üstel) u için öncelik verir. ∫x·eˣ dx = (x − 1)eˣ + C, ∫ln x dx = x·ln x − x + C.
- **Basit kesirler:** Paydası çarpanlarına ayrılan rasyonel fonksiyonlar parçalanır: 1/(x² − 1) = (1/2)[1/(x − 1) − 1/(x + 1)].
- **Trigonometrik dönüşümler:** √(a² − x²) için x = a·sin θ; ∫dx/(a² + x²) = (1/a)·arctan(x/a) + C.

### Belirli integral ve temel teorem

[a, b] aralığı n eşit parçaya bölünür, Δx = (b − a)/n ve xₖ = a + kΔx olmak üzere Riemann toplamının limiti belirli integrali verir: ∫ₐᵇ f(x) dx = lim(n→∞) Σ f(xₖ)Δx. Bu bağıntı tersinden de kullanılır: lim (1/n)·Σ f(k/n) = ∫₀¹ f(x) dx.

**Analizin temel teoremi:** (1) f sürekli ise G(x) = ∫ₐˣ f(t) dt türevlidir ve G'(x) = f(x). Genelleştirilmiş biçim: d/dx ∫_{h(x)}^{g(x)} f(t) dt = f(g(x))·g'(x) − f(h(x))·h'(x). (2) F, f'nin bir ters türevi ise ∫ₐᵇ f(x) dx = F(b) − F(a).

Tek ve çift fonksiyon özelliği hesapları kısaltır: f tek ise ∫₋ₐᵃ f = 0, çift ise ∫₋ₐᵃ f = 2∫₀ᵃ f.

:::ornek Örnek 5 — Temel teorem
G(x) = ∫ₓ^{2x} e^(t²) dt fonksiyonu için G'(0) kaçtır?
A) 0
B) 1
C) 2
D) 3
E) e
---
**Cevap: B.** Genelleştirilmiş temel teoremle G'(x) = e^((2x)²)·2 − e^(x²)·1 = 2e^(4x²) − e^(x²). G'(0) = 2 − 1 = 1. A seçeneği, G(0) = 0 değerini türevle karıştırmaktan; C seçeneği alt sınırın katkısını unutmaktan doğar.
:::

### Uygulamalar

| Uygulama | Formül |
|---|---|
| İki eğri arası alan | A = ∫ₐᵇ [üst − alt] dx |
| Disk yöntemi (x ekseni) | V = π∫ₐᵇ f(x)² dx |
| Pul (halka) yöntemi | V = π∫ₐᵇ [R(x)² − r(x)²] dx |
| Kabuk yöntemi (y ekseni) | V = 2π∫ₐᵇ x·f(x) dx |
| Yay uzunluğu | L = ∫ₐᵇ √(1 + f'(x)²) dx |
| Ortalama değer | f_ort = [1/(b − a)]∫ₐᵇ f(x) dx |

:::ornek Örnek 6 — Kabuk yöntemi
y = x − x² eğrisi ile x ekseni arasında kalan bölge y ekseni etrafında döndürülüyor. Oluşan cismin hacmi kaç birim küptür?
A) π/6
B) π/3
C) π/30
D) π/12
E) π/2
---
**Cevap: A.** Eğri x ekseninin 0 ve 1 noktalarını keser. Kabuk yöntemi: V = 2π∫₀¹ x(x − x²) dx = 2π∫₀¹ (x² − x³) dx = 2π(1/3 − 1/4) = 2π/12 = π/6. π/30, aynı bölgenin x ekseni etrafındaki disk hacmidir: π∫₀¹ (x − x²)² dx = π(1/3 − 1/2 + 1/5) = π/30. Hangi eksen etrafında döndürüldüğüne dikkat edilmelidir.
:::

### Has olmayan integraller

Sınırlardan biri sonsuz ya da integrand aralıkta sınırsız ise integral limit olarak tanımlanır: ∫₁^∞ f dx = lim(b→∞) ∫₁ᵇ f dx. Temel referans: ∫₁^∞ dx/xᵖ, p > 1 iken 1/(p − 1)'e yakınsar, p ≤ 1 iken ıraksar; ∫₀¹ dx/xᵖ ise p < 1 iken 1/(1 − p)'ye yakınsar. Pozitif integrandlarda bu referanslar karşılaştırma testine temel oluşturur: 0 ≤ f ≤ g ve ∫g yakınsaksa ∫f de yakınsar.

:::dikkat Sık yapılan hata
∫₋₁¹ dx/x² integralini doğrudan [−1/x]₋₁¹ = −2 diye hesaplamak yanlıştır. İntegrand x = 0'da sınırsızdır; integral ∫₋₁⁰ ve ∫₀¹ parçalarına ayrılmalıdır ve her ikisi de ıraksar. Pozitif bir fonksiyonun integralinin negatif çıkması hatanın işaretidir.
:::

Sınav ipucu: Hacim sorularında önce dönme eksenini, sonra kesitin disk mi halka mı olduğunu belirleyin; y ekseni etrafında döndürmede kabuk yöntemi çoğu zaman daha kısadır.

## 4. Diziler ve Seriler

### Diziler

(aₙ) dizisi, her ε > 0 için n > N iken |aₙ − L| < ε olacak biçimde N varsa L'ye yakınsar. Monoton ve sınırlı her dizi yakınsaktır (monoton yakınsaklık teoremi). Sık kullanılan limitler: lim (1 + 1/n)ⁿ = e, lim n^(1/n) = 1, |r| < 1 ise lim rⁿ = 0, lim (ln n)/n = 0.

### Seriler ve yakınsaklık testleri

Σaₙ serisi, kısmi toplamlar dizisi Sₙ yakınsaksa yakınsaktır.

| Test | Kural |
|---|---|
| Terim (n. terim) testi | aₙ → 0 değilse seri ıraksar (tersi geçerli değil) |
| Geometrik seri | Σ a·rⁿ, −1 < r < 1 ⇒ toplam a/(1 − r) |
| p-serisi | Σ 1/nᵖ, p > 1 ⇒ yakınsak |
| Oran testi | aₙ₊₁/aₙ oranının mutlak değerinin limiti L: L < 1 yakınsak, L > 1 ıraksak, L = 1 belirsiz |
| Kök testi | aₙ'nin mutlak değerinin n. kökünün limiti L; aynı yorum |
| Alterne seri (Leibniz) | bₙ azalan ve bₙ → 0 ise Σ(−1)ⁿbₙ yakınsak |
| Limit karşılaştırma | lim aₙ/bₙ = c > 0 ise iki seri birlikte yakınsar/ıraksar |

Bir seri Σ|aₙ| yakınsaksa **mutlak yakınsaktır**; Σaₙ yakınsak ama Σ|aₙ| ıraksaksa **koşullu yakınsaktır** (ör. alterne harmonik seri). Teleskopik serilerde kısmi toplam açık yazılarak bulunur.

:::ornek Örnek 7 — Öncüllü yakınsaklık
Aşağıdaki serilerden hangileri yakınsaktır?
I. Σ n/(n + 1)
II. Σ (−1)ⁿ/√n
III. Σ 2ⁿ/n!
A) Yalnız I
B) Yalnız II
C) Yalnız III
D) II ve III
E) I, II ve III
---
**Cevap: D.** I: aₙ = n/(n + 1) → 1 ≠ 0; terim testi gereği ıraksaktır. II: bₙ = 1/√n azalan ve 0'a gider; Leibniz ölçütüyle yakınsaktır (mutlak değil, koşullu yakınsak; çünkü Σ 1/√n, p = 1/2 olan p-serisidir). III: oran testi aₙ₊₁/aₙ = 2/(n + 1) → 0 < 1; yakınsaktır (toplamı e² − 1).
:::

### Kuvvet serileri ve Taylor serileri

Σ cₙ(x − a)ⁿ kuvvet serisinin yakınsaklık yarıçapı R = lim |cₙ/cₙ₊₁| (ya da 1/lim |cₙ|^(1/n)) ile bulunur. Seri |x − a| < R'de mutlak yakınsar, |x − a| > R'de ıraksar; **uç noktalar ayrıca test edilir**.

f'nin a çevresindeki Taylor serisi Σ f⁽ⁿ⁾(a)(x − a)ⁿ/n!'dir; a = 0 için Maclaurin serisi adını alır:

- eˣ = 1 + x + x²/2! + x³/3! + … (her x)
- sin x = x − x³/3! + x⁵/5! − …; cos x = 1 − x²/2! + x⁴/4! − …
- 1/(1 − x) = 1 + x + x² + … (|x| < 1)
- ln(1 + x) = x − x²/2 + x³/3 − … (−1 < x ≤ 1)

Bu seriler hem limit hesabında hem de katsayı sorularında kullanılır. Örneğin e^(x²) = 1 + x² + x⁴/2 + x⁶/6 + … olduğundan e^(x²) fonksiyonunun 6. türevinin 0'daki değeri 6!·(1/6) = 120'dir.

:::ornek Örnek 8 — Taylor katsayısından türev
f(x) = x²·cos x fonksiyonu için f⁽⁴⁾(0) kaçtır?
A) −12
B) −1/2
C) 12
D) 24
E) 0
---
**Cevap: A.** x²·cos x = x² − x⁴/2 + x⁶/24 − … Maclaurin serisinde x⁴'ün katsayısı f⁽⁴⁾(0)/4! olduğundan f⁽⁴⁾(0) = 4!·(−1/2) = −12. −1/2 seçeneği katsayıyı türev değeri sanmaktan doğar.
:::

Sınav ipucu: Yakınsaklık aralığı sorularında yarıçapı bulduktan sonra mutlaka iki ucu ayrı ayrı yerine koyun; şıklar genellikle yalnız uç noktaların açık-kapalı olmasıyla ayrışır.

## 5. Çok Değişkenli Fonksiyonlara Giriş

### Limit ve süreklilik

İki değişkenli fonksiyonda (x, y) → (a, b) yaklaşımı sonsuz farklı yoldan yapılabilir. İki farklı yolda farklı değer bulmak limitin **olmadığını** gösterir; birkaç yolda aynı değer bulmak ise limitin varlığını kanıtlamaz. Varlık için genellikle kutupsal koordinatlar (x = r·cos θ, y = r·sin θ) ya da sıkıştırma kullanılır: x²y/(x² + y²) için |x²y/(x² + y²)| ≤ |y| → 0 olduğundan limit 0'dır.

### Kısmi türev, gradyan, yönlü türev

fₓ hesaplanırken y sabit, f_y hesaplanırken x sabit tutulur. İkinci kısmi türevler sürekli ise karma türevler eşittir: fₓ_y = f_yx (Clairaut-Schwarz teoremi). Gradyan ∇f = (fₓ, f_y); u **birim** vektörü yönündeki yönlü türev D_u f = ∇f · u'dur. Yönlü türev en büyük değerini gradyan yönünde alır ve bu değer |∇f|'dir. Gradyan, seviye eğrisine diktir. Zincir kuralı: z = f(x(t), y(t)) için dz/dt = fₓ·x'(t) + f_y·y'(t).

### Ekstremum ve çift katlı integral

Kritik noktalar fₓ = f_y = 0 çözülerek bulunur. D = fₓₓ·f_yy − (fₓ_y)² olmak üzere:

| Koşul | Sonuç |
|---|---|
| D > 0, fₓₓ > 0 | Yerel minimum |
| D > 0, fₓₓ < 0 | Yerel maksimum |
| D < 0 | Eyer noktası |
| D = 0 | Test sonuç vermez |

Çift katlı integral dikdörtgen bölgede Fubini teoremiyle ardışık integrallere ayrılır. Genel bölgede sınırlar bölge çizilerek yazılır; integrand temel ters türeve sahip değilse (e^(x²), sin(y²) gibi) **integrasyon sırası değiştirilir**. Kutupsal koordinatlarda dA = r dr dθ'dır.

:::ornek Örnek 9 — Gradyan ve en hızlı artış
f(x, y) = x²y − y³ fonksiyonunun (2, 1) noktasında en hızlı arttığı yöndeki yönlü türevin değeri kaçtır?
A) 1
B) 4
C) 5
D) √17
E) 17
---
**Cevap: D.** ∇f = (2xy, x² − 3y²) ⇒ (2, 1)'de ∇f = (4, 1). En büyük yönlü türev |∇f| = √(16 + 1) = √17. 17 karekökü almayı unutmaktır; 5 ise bileşenleri toplamaktır.
:::

:::ornek Örnek 10 — Kutupsal koordinatlarda integral
D, x² + y² ≤ 4 dairesel bölgesi olmak üzere ∬_D (x² + y²) dA integralinin değeri kaçtır?
A) 4π
B) 8π
C) 16π
D) 2π
E) 32π/3
---
**Cevap: B.** Kutupsal koordinatlarda x² + y² = r², dA = r dr dθ: ∫₀^{2π} ∫₀² r²·r dr dθ = 2π·[r⁴/4]₀² = 2π·4 = 8π. Jakobyen r'yi unutan aday ∫₀^{2π}∫₀² r² dr dθ = 2π·8/3 = 16π/3 bulur; 32π/3 gibi değerler de benzer hatalardan doğar.
:::

:::dikkat Sık yapılan hata
Yönlü türev formülünde vektörün birim olması şarttır. u = (3, 4) verildiğinde (3/5, 4/5) kullanılmalıdır. Ayrıca D < 0 olan noktayı "maksimum" ya da "minimum" diye sınıflandırmak yanlıştır; bu nokta eyer noktasıdır ve bir yönde artarken başka bir yönde azalır.
:::

Sınav ipucu: Çift katlı integralde ters türevi olmayan bir integrand görürseniz hesaba başlamadan önce sırayı değiştirmeyi düşünün; soru büyük olasılıkla bunu ölçüyordur.

## 6. Özet Tablo

| Kavram | Anahtar bağıntı |
|---|---|
| Süreklilik | lim(x→a) f(x) = f(a) |
| Türev | f'(a) = lim(h→0) [f(a + h) − f(a)]/h |
| Ortalama değer teoremi | f'(c) = [f(b) − f(a)]/(b − a) |
| Kısmi integrasyon | ∫u dv = uv − ∫v du |
| Temel teorem | (∫ₐ^{g(x)} f)' = f(g(x))·g'(x) |
| Geometrik seri | a/(1 − r), −1 < r < 1 |
| Taylor katsayısı | cₙ = f⁽ⁿ⁾(a)/n! |
| Yönlü türev | D_u f = ∇f · u, u birim |
| İkinci türev testi | D = fₓₓf_yy − fₓ_y² |

:::akilda Akılda kalsın
- Türevli ⇒ sürekli; sürekli ⇏ türevli.
- f' = 0 ekstremum için yeterli değil; işaret değişimi gerekir.
- p > 1: Σ 1/nᵖ ve ∫₁^∞ dx/xᵖ yakınsar.
- Terim testi yalnız ıraksaklık kanıtlar.
- Kuvvet serisinde uç noktalar ayrı test edilir.
- İki yol iki farklı değer ⇒ çok değişkenli limit yok.
:::

## 7. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık karşılaşılan soru tipleri

1. **Doğrudan hesap:** Limit, türev, integral ya da seri toplamı. Sonucu bulduktan sonra çeldiricilerin hangi hatayı temsil ettiğini düşünmek, kendi hatanızı yakalamanızı sağlar.
2. **Parametre bulma:** Süreklilik ya da türevlilik koşulundan bilinmeyen katsayı bulunur. Türevlilik için hem süreklilik hem de sağ-sol türev eşitliği yazılır (iki denklem).
3. **Öncüllü kavram soruları:** Kritik nokta, büküm noktası, mutlak-koşullu yakınsaklık gibi kavramlar birlikte sınanır. Her öncülü bağımsız değerlendirin.
4. **"Hangisi yanlıştır" soruları:** Genellikle bir teoremin hipotezi eksik bırakılır (ör. Rolle teoreminde f(a) = f(b) koşulu).
5. **Uygulama soruları:** Alan, hacim, yay uzunluğu, optimizasyon. Şekli zihinde çizin; sınırları ve üst-alt fonksiyonu belirleyin.
6. **Öğrenci hatası analizi:** Bir öğrencinin çözümü verilir ve hata sorulur (ör. ∫₋₁¹ dx/x² = −2). Teoremin koşullarını sorgulayın.

### Çözüm stratejileri

- **Yerine koyarak eleme:** Belirsiz integral sorularında şıkların türevini almak çoğu zaman integrali hesaplamaktan hızlıdır.
- **Özel değer denemesi:** Genel formül soran sorularda basit bir fonksiyon ya da sayı (x = 0, n = 1) koyarak şıkları eleyin.
- **Boyut ve işaret kontrolü:** Alan ve hacim pozitiftir; olasılık 0 ile 1 arasındadır; seri toplamı ilk teriminin işaretiyle tutarlı olmalıdır.
- **Zaman yönetimi:** Çok değişkenli sorularda gradyanı bir kez hesaplayıp hem yönlü türev hem de en hızlı artış sorusunda kullanın.

:::dayanak Kaynak ve dayanak
Bu anlatım, ÖSYM'nin ÖABT Matematik (lise ve ilköğretim) alan bilgisi kapsamında yer alan analiz konuları ile lisans düzeyi analiz derslerinde genel kabul görmüş tanım ve teoremler esas alınarak özgün olarak hazırlanmıştır. Örneklerdeki tüm sayısal sonuçlar ayrıca bilgisayar cebiri ile denetlenmiştir. Sınav kapsamı ve ağırlıkları için güncel ÖSYM kılavuzu esas alınmalıdır.
:::
