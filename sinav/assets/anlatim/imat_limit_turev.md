:::bilgi Bu konuda neler öğreneceksiniz?
- Limitin ε-δ tanımı ve tanımla ispat yazma; tek yönlü limitler, sonsuzda limit, asimptotlar
- Limit hesaplama araçları: limit kuralları, sandviç teoremi, eşlenik, özel limitler
- Süreklilik, süreksizlik türleri, ara değer ve ekstremum değer teoremleri, düzgün süreklilik
- Türevin tanımı, türevlenebilirlik ve süreklilik ilişkisi, parçalı fonksiyonlarda türev
- Türev kuralları: zincir, kapalı, logaritmik, parametrik türev; ters ve ters trigonometrik fonksiyonların türevi
- Rolle, ortalama değer (Lagrange) ve Cauchy ortalama değer teoremleri ve sonuçları; Darboux teoremi
- L'Hôpital kuralı ve tüm belirsizlik biçimleri
- Türevin uygulamaları: monotonluk, ekstremum, bükeylik, optimizasyon, teğet-normal, doğrusal yaklaşım
:::

## 1. Limit Kavramı ve ε-δ Tanımı

ÖABT İlköğretim Matematik testinde limit ve türev, analiz sorularının çekirdeğini oluşturur. Lise düzeyinden farkı, sorunun yalnız "hesapla" değil "neden böyle, hangi koşulla?" diye sormasıdır: ε-δ tanımı, teoremlerin hipotezleri ve aksine örnekler sık sınanır.

### Sezgisel ve biçimsel tanım

lim(x→a) f(x) = L ifadesi, x a'ya yeterince yakın (ama a'dan farklı) seçildiğinde f(x)'in L'ye istenildiği kadar yakın olacağını söyler. Biçimsel tanım:

Her ε > 0 için öyle bir δ > 0 vardır ki 0 < |x − a| < δ olduğunda |f(x) − L| < ε olur.

Tanımın üç önemli sonucu vardır:
- **0 < |x − a|** koşulu nedeniyle limit, f'nin a'daki değerinden bağımsızdır; f(a) tanımsız da olabilir.
- Limit varsa tektir.
- δ, ε'a (ve a noktasına) bağlıdır; ε küçüldükçe δ da genellikle küçülür.

### Tanımla ispat: δ bulma

**Doğrusal fonksiyonlar:** f(x) = mx + n için |f(x) − L| = |m|·|x − a|, dolayısıyla δ = ε/|m| yeterlidir; daha küçük her δ de iş görür.

**Doğrusal olmayan fonksiyonlar:** |f(x) − L| ifadesi |x − a| çarpanı ve sınırlanması gereken bir başka çarpana ayrılır. Örneğin lim(x→3) x² = 9 için |x² − 9| = |x − 3|·|x + 3|. Önce δ ≤ 1 alınır; bu durumda 2 < x < 4 ve |x + 3| < 7 olur. Sonra 7|x − 3| < ε için δ = min(1, ε/7) seçilir. "min" kullanımı iki koşulun birlikte sağlanmasını garanti eder.

:::ornek Örnek 1 — ε'a karşılık δ
lim(x→1) (5 − 2x) = 3 limiti için ε = 0,1 alınıyor. 0 < |x − 1| < δ iken |(5 − 2x) − 3| < 0,1 olmasını sağlayan en büyük δ kaçtır?
A) 0,02
B) 0,05
C) 0,1
D) 0,2
E) 0,5
---
**Cevap: B.** |(5 − 2x) − 3| = |2 − 2x| = 2|x − 1|. 2|x − 1| < 0,1 ⇔ |x − 1| < 0,05. Eğim negatif olsa da mutlak değer alındığından δ = ε/|m| = 0,1/2. C seçeneği eğimi yok saymaktır; D seçeneği ε'u bölmek yerine 2 ile çarpmaktır.
:::

### Tek yönlü limitler ve sonsuz limitler

lim(x→a⁺) ve lim(x→a⁻) tek yönlü limitlerdir; limit ⇔ iki tek yönlü limit var ve eşit. Mutlak değer, tam değer (⌊x⌋), işaret fonksiyonu ve parçalı fonksiyonların kırılma noktalarında iki yön ayrı hesaplanmalıdır. lim(x→a) f(x) = ∞ ifadesi limitin var olduğunu değil, belirli bir biçimde ıraksadığını söyler.

**Sınav ipucu:** ε-δ sorularında önce |f(x) − L| ifadesini |x − a| çarpanını gösterecek biçimde düzenleyin; sabit katsayıyı ε'u bölmek için kullanın.

## 2. Limit Hesaplama ve Asimptotlar

### Temel araçlar

- **Limit kuralları:** Toplam, fark, çarpım, bölüm (payda limiti ≠ 0) ve sürekli fonksiyonla bileşke.
- **Sandviç teoremi:** g ≤ f ≤ h ve g, h → L ise f → L. Özellikle "sınırlı × sıfıra giden → 0": x·sin(1/x) → 0, x²cos(1/x) → 0.
- **Çarpanlara ayırma ve eşlenik:** 0/0 biçiminde ortak çarpan sadeleştirilir; köklü ifadelerde eşlenikle çarpılır.
- **Özel limitler:**

| Limit (x → 0) | Değer |
|---|---|
| sin x / x | 1 |
| tan x / x | 1 |
| (1 − cos x) / x² | 1/2 |
| (eˣ − 1) / x | 1 |
| ln(1 + x) / x | 1 |
| ((1 + x)ᵏ − 1) / x | k |
| (1 + x)^(1/x) | e |

Bu limitlerin her biri bir türevin tanımıdır: örneğin (eˣ − 1)/x → 1, eˣ'in 0'daki türevidir. Bu bakış açısı unutulan bir özel limiti hemen yeniden üretir.

:::ornek Örnek 2 — Trigonometrik limit
lim(x→0) sin(4x)/tan(2x) limitinin değeri kaçtır?
A) 1/2
B) 1
C) 2
D) 4
E) 8
---
**Cevap: C.** sin(4x)/tan(2x) = [sin(4x)/(4x)]·[(2x)/tan(2x)]·(4x/2x). İlk iki çarpan 1'e, son çarpan 2'ye gider; limit 2'dir. A seçeneği oranı ters kurmaktır; D ve E katsayıları çarpmak ya da kare almaktan doğar. Kısa yol: x → 0 iken sin(ax) ≈ ax, tan(bx) ≈ bx, oran a/b.
:::

### Sonsuzda limit

Rasyonel fonksiyonlarda baskın terim kuralı: pay ve paydanın derecesi eşitse limit baş katsayıların oranı, pay derecesi küçükse 0, büyükse ±∞'dur. Köklü ∞ − ∞ ifadelerinde eşlenik kullanılır: √(x² + bx + c) − x → b/2, √(a²x² + bx) − ax → b/(2a) (a > 0).

:::ornek Örnek 3 — ∞ − ∞
lim(x→∞) (√(4x² + x) − 2x) limitinin değeri kaçtır?
A) 0
B) 1/4
C) 1/2
D) 1
E) ∞
---
**Cevap: B.** Eşlenikle çarpılır: x/(√(4x² + x) + 2x). Pay ve payda x'e bölününce 1/(√(4 + 1/x) + 2) → 1/(2 + 2) = 1/4. C seçeneği (1/2), b/2 kuralını a = 2 iken de doğrudan uygulamaktır; doğru kural b/(2a)'dır. A ise iki terimin "aynı hızla büyüdüğünü" düşünüp farkı sıfır saymaktır.
:::

### Asimptotlar

- **Düşey asimptot:** lim(x→a±) f(x) = ±∞ ise x = a. Rasyonel fonksiyonda sadeleştikten sonra paydanın kökleri.
- **Yatay asimptot:** lim(x→±∞) f(x) = L ise y = L.
- **Eğik asimptot:** lim [f(x) − (mx + n)] = 0 ise y = mx + n; m = lim f(x)/x, n = lim [f(x) − mx]. Rasyonel fonksiyonda pay derecesi paydadan bir fazlaysa polinom bölmesiyle bulunur.

:::ornek Örnek 4 — Asimptot sayısı
f(x) = (x² + 1)/(x² − 4) fonksiyonunun grafiğinin toplam kaç asimptotu vardır?
A) 1
B) 2
C) 3
D) 4
E) 0
---
**Cevap: C.** Payda x = ±2'de sıfırdır ve pay bu noktalarda 5 ≠ 0 olduğundan iki düşey asimptot vardır. Dereceler eşit olduğundan y = 1 yatay asimptottur. Toplam 3. Eğik asimptot yoktur, çünkü yatay asimptot var. Pay ile paydanın ortak kökü olsaydı o nokta asimptot değil, delik (kaldırılabilir süreksizlik) olurdu.
:::

**Sınav ipucu:** Belirsizlik gördüğünüzde aracı biçime göre seçin: çarpanlara ayırma ya da eşlenik (cebirsel 0/0), özel limit (trigonometrik/üstel), baskın terim (∞/∞), eşlenik (∞ − ∞).

## 3. Süreklilik

### Tanım ve süreksizlik türleri

f, a noktasında süreklidir ⇔ f(a) tanımlı, lim(x→a) f(x) var ve bu limit f(a)'ya eşit. ε-δ diliyle: her ε > 0 için δ > 0 vardır ki |x − a| < δ ⇒ |f(x) − f(a)| < ε. Dizilerle: xₙ → a olan her dizi için f(xₙ) → f(a). Bu son biçim süreksizlik ispatı için çok elverişlidir: limitleri farklı iki dizi bulmak yeter.

| Tür | Özellik | Örnek |
|---|---|---|
| Kaldırılabilir | Limit var; f(a) yok ya da farklı | sin x/x, x = 0 |
| Sıçrama | Tek yönlü limitler var, farklı | ⌊x⌋, tam sayılarda |
| Sonsuz | Bir tek yönlü limit ±∞ | 1/x, x = 0 |
| Salınım | Limit yok, sınırlı salınım | sin(1/x), x = 0 |

Polinomlar, rasyonel fonksiyonlar (tanım kümelerinde), üstel, logaritmik ve trigonometrik fonksiyonlar tanım kümelerinde süreklidir. Sürekli fonksiyonların toplamı, çarpımı, bölümü (payda ≠ 0) ve bileşkesi süreklidir.

İlginç örnekler: x rasyonelken x, irrasyonelken 0 değerini alan fonksiyon yalnız 0'da süreklidir; Dirichlet fonksiyonu (rasyonelde 1, irrasyonelde 0) hiçbir yerde sürekli değildir.

:::ornek Örnek 5 — Süreklilik parametresi
f(x) = sin(ax)/x (x ≠ 0) ve f(0) = 3 biçiminde tanımlı f fonksiyonu x = 0'da sürekli olduğuna göre a kaçtır?
A) 1/3
B) 1
C) 3
D) 6
E) 9
---
**Cevap: C.** lim(x→0) sin(ax)/x = a·lim sin(ax)/(ax) = a. Süreklilik için a = f(0) = 3. A seçeneği oranı ters kurmaktır. Bu fonksiyonun 0'daki süreksizliği kaldırılabilir türdendir; f(0) değeri limit olarak seçilince süreksizlik giderilir.
:::

### Kapalı aralıkta sürekli fonksiyonlar

1. **Ara değer teoremi:** f, [a, b]'de sürekli ve k, f(a) ile f(b) arasında ise f(c) = k olan c ∈ [a, b] vardır. Özel hâli Bolzano: f(a)·f(b) < 0 ise (a, b)'de kök vardır. İkiye bölme (bisection) yöntemi bu teoremin algoritmik biçimidir.
2. **Ekstremum değer teoremi:** f, [a, b]'de sürekli ise mutlak maksimum ve minimum değerlerini alır. Aralık açıksa (x, (0, 1)) ya da sınırsızsa ya da f süreksizse garanti yoktur.
3. **Düzgün süreklilik (Heine-Cantor):** f, [a, b]'de sürekli ise düzgün süreklidir: δ yalnız ε'a bağlı seçilebilir, noktaya bağlı değil. 1/x, (0, 1)'de sürekli ama düzgün sürekli değildir.

:::ornek Örnek 6 — Ara değer teoremi
Aşağıdaki ifadelerden hangileri doğrudur?
I. cos x = x denkleminin (0, π/2) aralığında en az bir kökü vardır.
II. f, [0, 1]'de sürekli ve 0 ≤ f(x) ≤ 1 ise f(c) = c olan bir c ∈ [0, 1] vardır.
III. f(x) = 1/x için f(−1) < 0 < f(1) olduğundan (−1, 1)'de f'nin bir kökü vardır.
A) Yalnız I
B) Yalnız III
C) I ve II
D) II ve III
E) I, II ve III
---
**Cevap: C.** I: g(x) = cos x − x için g(0) = 1 > 0, g(π/2) = −π/2 < 0; g sürekli olduğundan kök vardır. II: g(x) = f(x) − x için g(0) = f(0) ≥ 0, g(1) = f(1) − 1 ≤ 0; ara değer teoremiyle g(c) = 0 (bir boyutlu sabit nokta teoremi). III yanlıştır: 1/x, x = 0'da süreksizdir; Bolzano teoreminin süreklilik hipotezi sağlanmaz ve 1/x'in hiç kökü yoktur.
:::

:::dikkat Sık yapılan hata
Ara değer ve ekstremum değer teoremlerinde hipotezleri denetlemeden sonuç çıkarmak en yaygın hatadır. f(a)f(b) < 0 olması, f sürekli değilse kök garantisi vermez (1/x). Tersine, f(a)f(b) > 0 olması kök olmadığını göstermez (x² − 1/4, [−1, 1]). Ayrıca Bolzano yalnız "en az bir" kök söyler; tam sayısını bulmak için monotonluk (türev) gerekir.
:::

**Sınav ipucu:** Teorem soruları genellikle bir hipotezi bilerek bozar: açık aralık, süreksiz nokta ya da tanımsız değer. Önce hipotez listesini çıkarın, sonra soruya bakın.

## 4. Türev: Tanım ve Türevlenebilirlik

### Tanım

f'(a) = lim(h→0) [f(a + h) − f(a)]/h = lim(x→a) [f(x) − f(a)]/(x − a).

Geometrik olarak f'(a), grafiğe (a, f(a)) noktasında çizilen teğetin eğimidir ve kiriş eğimlerinin limitidir. Fiziksel olarak anlık değişim hızıdır. Tanımın değişik biçimleri sık sorulur: lim(h→0) [f(a + kh) − f(a)]/h = k·f'(a); lim(h→0) [f(a + h) − f(a − h)]/(2h) = f'(a) (f, a'da türevliyse).

### Türevlenebilirlik ve süreklilik

**Türevlenebilen fonksiyon süreklidir:** f(a + h) − f(a) = h·[f(a + h) − f(a)]/h → 0·f'(a) = 0. Tersi yanlıştır:
- |x|, 0'da süreklidir ama sağ türev 1, sol türev −1 (köşe).
- ∛x, 0'da süreklidir ama türev ∞ (düşey teğet).
- x·sin(1/x) (f(0) = 0), 0'da süreklidir ama fark bölümü sin(1/h) salınır.

Türevlenebilirlik dereceleri arasındaki ince farklar:
- x|x|: 0'da türevli (f'(0) = 0), ama f'(x) = 2|x| köşeli olduğundan f''(0) yoktur.
- x²sin(1/x) (f(0) = 0): her yerde türevli, f'(0) = 0; ama f' 0'da sürekli değildir. Bu fonksiyon "türevli ⇏ sürekli türevli" ayrımının standart örneğidir.

### Parçalı fonksiyonlarda türev

Kırılma noktasında türevlenebilirlik için iki koşul birlikte yazılır: (1) süreklilik (değerler eşit), (2) sağ ve sol türevlerin eşitliği. Yalnız türev formüllerini eşitlemek yetmez; süreklilik sağlanmıyorsa türev yoktur.

:::ornek Örnek 7 — Türevlenemeyen noktalar
f(x) = |x² − 4| fonksiyonunun türevlenemediği kaç nokta vardır?
A) 0
B) 1
C) 2
D) 3
E) Sonsuz çoklukta
---
**Cevap: C.** x² − 4 işaret değiştirdiği x = ±2 noktalarında mutlak değer köşe oluşturur. x = 2'de sağ türev 2x → 4, sol türev −2x → −4; farklıdır. x = −2'de de benzer biçimde ±4 bulunur. x = 0'da f(x) = 4 − x² ve türev 0'dır; tepe noktası köşe değildir (B ya da D bu noktayı yanlış saymaktan doğar). Genel kural: |g(x)|, g'nin basit (işaret değiştiren) köklerinde ve g' ≠ 0 iken türevlenemez.
:::

:::dikkat Sık yapılan hata
Parçalı fonksiyonda türevlenebilirliği yalnız "türev formüllerinin kırılma noktasındaki değerleri eşit mi?" diye denetlemek yanlıştır. f(x) = x (x < 0), x + 1 (x ≥ 0) fonksiyonunda iki parçanın türevi de 1'dir; ama f 0'da süreksiz olduğundan türevlenemez. Önce süreklilik, sonra sağ-sol türev denetlenmelidir. Ayrıca sağ türevi lim f'(x) ile hesaplamak, ancak f o noktada sürekliyse geçerlidir.
:::

**Sınav ipucu:** "Türevli mi?" sorusunda önce "sürekli mi?" diye sorun; süreksizlik varsa iş biter. Sürekliyse sağ ve sol türevi tanım ya da türev limitleriyle karşılaştırın.

## 5. Türev Kuralları

### Temel kurallar

- (f ± g)' = f' ± g', (cf)' = cf'
- Çarpım: (fg)' = f'g + fg'
- Bölüm: (f/g)' = (f'g − fg')/g²
- Zincir: (f ∘ g)'(x) = f'(g(x))·g'(x)

| Fonksiyon | Türev |
|---|---|
| xⁿ | n·xⁿ⁻¹ |
| aˣ | aˣ ln a |
| logₐ x | 1/(x ln a) |
| sin x, cos x | cos x, −sin x |
| tan x | 1 + tan² x = sec² x |
| arcsin x | 1/√(1 − x²) |
| arccos x | −1/√(1 − x²) |
| arctan x | 1/(1 + x²) |

### Özel türev teknikleri

- **Kapalı türev:** F(x, y) = 0 eğrisinde her iki taraf x'e göre türetilir, y' çekilir; ya da y' = −Fₓ/F_y. İkinci türev için y' ifadesi yeniden türetilip y' yerine konur (x² + y² = r² için y'' = −r²/y³).
- **Logaritmik türev:** Üssü değişken olan (xˣ, (sin x)^x) ya da çok çarpanlı ifadelerde ln alınır: y = xˣ ⇒ y' = xˣ(ln x + 1).
- **Parametrik türev:** x = x(t), y = y(t) ⇒ dy/dx = y'(t)/x'(t); d²y/dx² = [d(dy/dx)/dt]/x'(t).
- **Ters fonksiyon:** f birebir ve türevli, f'(a) ≠ 0, b = f(a) ise (f⁻¹)'(b) = 1/f'(a). Önce f(a) = b denklemi çözülür.
- **Yüksek mertebe:** Örüntü ya da Leibniz kuralı (fg)⁽ⁿ⁾ = Σ C(n, k)f⁽ᵏ⁾g⁽ⁿ⁻ᵏ⁾ kullanılır. Örneğin (sin x)⁽ⁿ⁾ = sin(x + nπ/2).

:::ornek Örnek 8 — Ters fonksiyonun türevi
f(x) = x + eˣ fonksiyonunun tersi f⁻¹ olmak üzere (f⁻¹)'(1) kaçtır?
A) 1/(1 + e)
B) 1/2
C) 1
D) 2
E) 1 + e
---
**Cevap: B.** f(a) = 1 denklemi: a + eᵃ = 1 ⇒ a = 0 (f kesin artan olduğundan tek çözüm). f'(x) = 1 + eˣ ⇒ f'(0) = 2. (f⁻¹)'(1) = 1/f'(0) = 1/2. A seçeneği türevi x = 1'de hesaplamaktır, yani f⁻¹'in argümanını f'ye vermektir; bu konudaki en yaygın hatadır. D ise ters almayı unutmaktır.
:::

**Sınav ipucu:** Ters fonksiyon türevinde "önce f(a) = b'yi çöz, sonra 1/f'(a)" sırasını bozmayın; şıklardan biri neredeyse her zaman 1/f'(b) hatasıdır.

## 6. Ortalama Değer Teoremleri

### Rolle teoremi

f, [a, b]'de sürekli, (a, b)'de türevli ve f(a) = f(b) ise f'(c) = 0 olan en az bir c ∈ (a, b) vardır. İspat: ekstremum değer teoremiyle f bir iç noktada ekstremum alır (f sabit değilse), Fermat teoremine göre orada türev sıfırdır.

Hipotezlerin her biri gereklidir:
- Süreklilik bozulursa: f(x) = x (0 ≤ x < 1), f(1) = 0; f(0) = f(1) ama türev hiç sıfır olmaz.
- Türevlenebilirlik bozulursa: |x|, [−1, 1]; uçlar eşit ama f'(c) = 0 olan c yok.
- f(a) ≠ f(b) ise: x, [0, 1]; türev hiç sıfır olmaz.

:::ornek Örnek 9 — Rolle hipotezi
f(x) = 1 − x^(2/3) fonksiyonu için f(−1) = f(1) = 0'dır; ancak (−1, 1) aralığında f'(c) = 0 olan bir c yoktur. Bu durum Rolle teoreminin hangi hipotezinin sağlanmamasından kaynaklanır?
A) f'nin [−1, 1]'de sürekli olmaması
B) f'nin (−1, 1)'in her noktasında türevlenebilir olmaması
C) f(−1) ≠ f(1) olması
D) Aralığın kapalı olmaması
E) f'nin sınırlı olmaması
---
**Cevap: B.** f'(x) = −(2/3)x^(−1/3) olup x ≠ 0 için hiç sıfır olmaz; x = 0'da ise türev yoktur (sivri uç, düşey teğet). f, [−1, 1]'de süreklidir (A yanlış), uç değerler eşittir (C yanlış), aralık kapalıdır ve f sınırlıdır. Teorem çökmemiştir; yalnız hipotezi sağlanmadığı için uygulanamaz.
:::

### Ortalama değer (Lagrange) teoremi

f, [a, b]'de sürekli ve (a, b)'de türevli ise f'(c) = [f(b) − f(a)]/(b − a) olan bir c ∈ (a, b) vardır. Geometrik anlamı: kirişe paralel en az bir teğet vardır. Fiziksel anlamı: ortalama hıza eşit anlık hızın en az bir kez gerçekleşmesi.

**Sonuçları:**
1. Bir aralıkta f' = 0 ise f sabittir; f' = g' ise f − g sabittir.
2. f' > 0 ise f kesin artandır; f' ≥ 0 ise artandır.
3. |f'| ≤ M ise |f(x) − f(y)| ≤ M|x − y| (Lipschitz). Örnek: |sin x − sin y| ≤ |x − y|, |arctan x − arctan y| ≤ |x − y|.
4. Eşitsizlik ispatı: x > 0 için ln(1 + x) = x/(1 + c) < x; eˣ − 1 = x·e^c > x.
5. Kök sayısı: f'nin hiç sıfır olmaması, f'nin en fazla bir kökü olduğunu gösterir (iki kök arasında Rolle'den f' = 0 olurdu).

:::ornek Örnek 10 — OD teoreminin c değeri
f(x) = x² − 3x fonksiyonu için [1, 4] aralığında ortalama değer teoremini sağlayan c değeri kaçtır?
A) 3/2
B) 2
C) 5/2
D) 3
E) 7/2
---
**Cevap: C.** Kiriş eğimi: [f(4) − f(1)]/(4 − 1) = (4 − (−2))/3 = 2. f'(c) = 2c − 3 = 2 ⇒ c = 5/2. İkinci dereceden polinomda c her zaman aralığın orta noktasıdır: (1 + 4)/2 = 5/2. Bu özellik yalnız ikinci derece için geçerlidir; x³ ya da √x gibi fonksiyonlarda orta nokta genellikle c değildir. A seçeneği f'(c) = 0 çözmekten (Rolle ile karıştırma) doğar.
:::

### Cauchy ortalama değer teoremi ve Darboux

f ve g, [a, b]'de sürekli, (a, b)'de türevli ise [f(b) − f(a)]·g'(c) = [g(b) − g(a)]·f'(c) olan bir c vardır. g(x) = x alınınca Lagrange teoremi elde edilir. L'Hôpital kuralının ispatı bu teoreme dayanır. Dikkat: f ve g'ye ayrı ayrı Lagrange uygulamak farklı c'ler verebilir; Cauchy teoremi tek ortak c verir.

**Darboux teoremi:** f, [a, b]'de türevli ise f', f'(a) ile f'(b) arasındaki her değeri alır. Yani türevin sıçrama süreksizliği olamaz; ⌊x⌋ gibi fonksiyonlar hiçbir fonksiyonun türevi değildir.

**Sınav ipucu:** OD teoremi sorusunda önce hipotezleri (süreklilik kapalı aralıkta, türevlilik açık aralıkta) denetleyin; sonra kiriş eğimini hesaplayıp f'(c) = eğim denklemini çözün ve c'nin açık aralıkta olduğunu kontrol edin.

## 7. L'Hôpital Kuralı ve Belirsizlikler

### Kuralın ifadesi

f ve g, a'nın bir komşuluğunda türevli, g'(x) ≠ 0; lim f/g biçimi 0/0 ya da ∞/∞ ve lim f'/g' = L (sonlu ya da ±∞) ise lim f/g = L. Kural a = ±∞ için ve tek yönlü limitlerde de geçerlidir.

### Diğer belirsizlikler

| Biçim | Dönüşüm |
|---|---|
| 0·∞ | f·g = f/(1/g) |
| ∞ − ∞ | Ortak payda ya da eşlenik |
| 1^∞, 0⁰, ∞⁰ | y = f^g, ln y = g·ln f |

Önemli sonuçlar: lim(x→0⁺) x ln x = 0, lim(x→0⁺) xˣ = 1, lim(x→∞) x^(1/x) = 1, lim(x→∞) (ln x)/xᵏ = 0 (k > 0), lim(x→∞) xⁿ/eˣ = 0.

:::ornek Örnek 11 — Tekrarlı L'Hôpital ya da Taylor
lim(x→0) (eˣ − e^(−x) − 2x)/(x − sin x) limitinin değeri kaçtır?
A) 0
B) 1
C) 2
D) 1/3
E) Limit yoktur
---
**Cevap: C.** Taylor açılımıyla: eˣ − e^(−x) = 2x + x³/3 + …, dolayısıyla pay ≈ x³/3. x − sin x ≈ x³/6. Oran (1/3)/(1/6) = 2. L'Hôpital üç kez uygulanarak da aynı sonuç bulunur: (eˣ + e^(−x))/cos x → 2. D seçeneği paydayı 1 sanmaktır; A ise pay ve paydadaki x'leri birbirini götürür sayıp kalan terimleri hiç hesaplamamaktır.
:::

:::ornek Örnek 12 — 1^∞ belirsizliği
lim(x→0) (cos x)^(1/x²) limitinin değeri aşağıdakilerden hangisidir?
A) 1
B) e
C) e^(−1/2)
D) e^(−2)
E) 0
---
**Cevap: C.** y = (cos x)^(1/x²) ⇒ ln y = ln(cos x)/x². 0/0 biçimine L'Hôpital: (−tan x)/(2x) → −1/2. Dolayısıyla y → e^(−1/2). Kısa yol: ln(cos x) ≈ cos x − 1 ≈ −x²/2. A seçeneği 1^∞'u 1 sanmaktır; e^(−2) ise (1 − cos x)/x² limitini 2 almaktan doğar.
:::

:::dikkat Sık yapılan hata
L'Hôpital kuralı, biçim 0/0 ya da ∞/∞ değilken uygulanırsa yanlış sonuç verir: lim(x→0) (x + 1)/(x + 2) = 1/2'dir, ama "türevlerin oranı" 1 verir. İkinci hata, kuralı bölümün türevi gibi uygulamaktır; kural (f/g)' değil f'/g''dir. Üçüncüsü, türev oranının limiti yoksa asıl limitin de olmadığını sanmaktır: (x + sin x)/x → 1, ama (1 + cos x)/1 salınır.
:::

**Sınav ipucu:** L'Hôpital'e geçmeden önce biçimi yazın; iki kez uyguladığınız hâlde sonuç çıkmıyorsa Taylor açılımına geçin, çoğu ÖABT limiti üçüncü dereceden terimle çözülür.

## 8. Türevin Uygulamaları

### Monotonluk ve ekstremum

Kritik nokta: f'(c) = 0 ya da f'(c) tanımsız (c tanım kümesinde). Fermat teoremi: f, iç bir c noktasında yerel ekstremuma sahip ve türevliyse f'(c) = 0'dır; tersi doğru değildir (x³).

- **Birinci türev testi:** f' c'de + → − ise yerel maksimum, − → + ise yerel minimum; işaret değişmiyorsa ekstremum yok.
- **İkinci türev testi:** f'(c) = 0, f''(c) < 0 ⇒ maksimum; f''(c) > 0 ⇒ minimum; f''(c) = 0 ⇒ test sonuçsuz (x⁴ ve x³ ikisi de f''(0) = 0 verir).
- **Kapalı aralıkta mutlak ekstremum:** Kritik noktalardaki ve uç noktalardaki değerler karşılaştırılır.

:::ornek Örnek 13 — Kapalı aralıkta mutlak ekstremum
f(x) = x³ − 6x² + 9x + 1 fonksiyonunun [0, 4] aralığındaki mutlak maksimum ve mutlak minimum değerlerinin toplamı kaçtır?
A) 2
B) 5
C) 6
D) 8
E) 10
---
**Cevap: C.** f'(x) = 3x² − 12x + 9 = 3(x − 1)(x − 3); kritik noktalar 1 ve 3. Değerler: f(0) = 1, f(1) = 5, f(3) = 1, f(4) = 5. Mutlak maksimum 5, mutlak minimum 1; toplam 6. Yalnız kritik noktalara bakmak bu soruda aynı sonucu verir, ama uç noktalar her zaman tabloya eklenmelidir; birçok soruda mutlak ekstremum uçta oluşur. E seçeneği maksimumu iki kez saymaktır.
:::

### Bükeylik ve büküm noktası

f'' > 0 olan aralıkta f yukarı bükey (konveks), f'' < 0 olan aralıkta aşağı bükeydir (konkav). Büküm noktası, f''nin işaret değiştirdiği ve f'nin sürekli olduğu noktadır. f''(c) = 0 gerekli olabilir ama yeterli değildir: x⁴'te f''(0) = 0 olduğu hâlde büküm yoktur. ∛x'te ise f''(0) tanımsızdır ama 0 büküm noktasıdır.

### Optimizasyon

Yöntem: (1) değişkenleri ve kısıtı yazın, (2) amaç fonksiyonunu tek değişkene indirin, (3) tanım aralığını belirleyin, (4) kritik noktaları ve uçları karşılaştırın, (5) sonucun anlamlı olduğunu kontrol edin.

:::ornek Örnek 14 — Optimizasyon
Bir duvarın önüne, duvar bir kenarı oluşturacak biçimde dikdörtgen bir bahçe yapılacak ve diğer üç kenar 40 m tel ile çevrilecektir. Bahçenin alanı en çok kaç m² olabilir?
A) 100
B) 150
C) 200
D) 400
E) 800
---
**Cevap: C.** Duvara dik kenarlar x, duvara paralel kenar 40 − 2x olsun (0 < x < 20). A(x) = x(40 − 2x) = 40x − 2x². A'(x) = 40 − 4x = 0 ⇒ x = 10, A''(x) = −4 < 0. Maksimum alan 10·20 = 200 m². D seçeneği (400), 40 m'yi dört kenara paylaştırıp kare kurmaktır; oysa bir kenarı duvar oluşturur. A ise kare 10×10 almaktır.
:::

### Teğet, normal ve doğrusal yaklaşım

Teğet: y − f(a) = f'(a)(x − a); normal: y − f(a) = −(1/f'(a))(x − a) (f'(a) ≠ 0). Doğrusal yaklaşım: f(a + Δx) ≈ f(a) + f'(a)Δx; diferansiyel dy = f'(x)dx. f yukarı bükeyse teğet grafiğin altında kalır ve yaklaşım gerçek değeri küçük tahmin eder; aşağı bükeyse büyük tahmin eder.

**Sınav ipucu:** Optimizasyon sorusunda şıklardan biri neredeyse her zaman "kısıtı yanlış kuran" çözümdür (duvar, üstü açık kutu, iki kenar ortak); şekli çizip her kenarı adlandırmak bu tuzağı önler.

## 9. Öğretimde Kavram Yanılgıları

Orton'un (1983) çalışması, öğrencilerin türev kurallarını uygulayabildiği hâlde türevin değişim hızı ve kiriş eğimlerinin limiti olduğunu açıklamakta zorlandığını göstermiştir. Tall (1987) ise teğet kavramında öğrencilerin çemberden gelen "eğriye tek noktada değen ve kesmeyen doğru" imajını taşıdığını vurgulamıştır.

Tipik yanılgılar:
- Teğet eğriyi kesmez ve tek noktada değer (y = x³'ün orijindeki teğeti eğriyi keser; y = sin x'in y = 1 teğeti sonsuz noktada değer).
- f'(c) = 0 ise c ekstremumdur (x³).
- Sürekli fonksiyon türevlidir (|x|).
- Limit, fonksiyonun o noktadaki değeridir (kaldırılabilir süreksizlik).
- f(x) ile f'(x) grafiklerinin karıştırılması: f'nin maksimumunu f'nin maksimum noktası sanmak.

Öğretimde değişim hızı bağlamı (hız, maliyet, büyüme), dinamik geometri yazılımlarıyla kirişin teğete dönüşümünü gözlemleme ve "yerel doğrusallık" (grafiği büyütünce doğruya benzeme) etkinlikleri önerilir.

:::ornek Örnek 15 — Sınıf içi vaka
Bir öğretmen, öğrencilerine f(x) = x³ − 3x fonksiyonunun grafiği ile türevinin grafiğini birlikte gösterip "f'nin hangi noktalarda yerel ekstremumu vardır?" diye sorar. Bir öğrenci "f' grafiğinin tepe noktası x = 0'da; demek ki f'nin maksimumu x = 0'dadır." der. Bu öğrencinin hatası ve öğretmenin yapacağı en uygun yönlendirme aşağıdakilerden hangisidir?
A) Öğrenci f ile f' grafiklerini karıştırmaktadır; f'nin sıfır olduğu ve işaret değiştirdiği noktaların (x = ±1) f'nin ekstremumları olduğu, f' grafiğinin x eksenini kestiği yerler üzerinden gösterilmelidir.
B) Öğrenci doğru söylemektedir; f'nin en büyük değeri f'nin maksimumunu verir.
C) Öğrencinin hatası işlem hatasıdır; türev yeniden hesaplatılmalıdır.
D) Öğrenciye ikinci türev testi formülü ezberletilmelidir.
E) Grafik kullanmak kafa karıştırdığı için yalnız cebirsel yöntemle çalışılmalıdır.
---
**Cevap: A.** f'(x) = 3x² − 3 bir parabol değil, aslında x = 0'da minimumu olan bir paraboldür; öğrencinin "tepe" dediği nokta f'nin minimumudur ve f için büküm noktasına karşılık gelir. Asıl hata, f' grafiğinin özelliklerini f'ye aktarmaktır. f'nin ekstremumları f' = 0 ve işaret değişimi olan x = −1 (maksimum) ve x = 1 (minimum) noktalarıdır. C ve D kavramsal hatayı gidermez; E ise çoklu temsillerin değerini göz ardı eder.
:::

**Sınav ipucu:** Grafik-türev ilişkisi sorularında üç eşlemeyi hatırlayın: f'nin işareti ↔ f'nin artma-azalması, f'nin sıfırları (işaret değişimiyle) ↔ f'nin ekstremumları, f'nin ekstremumları ↔ f'nin büküm noktaları.

## 10. Özet Tablo ve Akılda Kalsın

| Kavram | Anahtar bilgi |
|---|---|
| ε-δ (doğrusal) | δ = ε/∣m∣ |
| ε-δ (x², a = 3) | δ = min(1, ε/7) |
| Süreklilik | lim f = f(a) |
| Ara değer | Sürekli + [a, b] ⇒ arada her değer |
| Ekstremum değer | Sürekli + kapalı aralık ⇒ maks/min |
| Türevli ⇒ sürekli | Tersi yanlış (∣x∣, ∛x) |
| Ters fonksiyon türevi | (f⁻¹)'(f(a)) = 1/f'(a) |
| Rolle | f(a) = f(b) ⇒ f'(c) = 0 |
| Lagrange OD | f'(c) = kiriş eğimi |
| Cauchy OD | Tek ortak c |
| Darboux | Türev ara değer özelliğine sahip |
| L'Hôpital | Yalnız 0/0, ∞/∞ |
| Büküm | f'' işaret değiştirir |

:::akilda Akılda kalsın
- Limit, noktadaki değere bakmaz; süreklilik bakar.
- Teoremlerin hipotezi bozulursa sonuç garanti edilmez ama yanlış da olmayabilir.
- x|x| türevli, x²sin(1/x) türevli ama türevi süreksiz.
- İkinci derece polinomda OD teoreminin c'si orta noktadır.
- f' > 0 her yerde ⇒ en fazla bir kök.
- L'Hôpital'de türev oranının limiti yoksa kural susar, limit var olabilir.
- f''(c) = 0 büküm için yeterli değildir.
- Doğrusal yaklaşım: konveks ⇒ küçük tahmin, konkav ⇒ büyük tahmin.
:::

**Sınav ipucu:** Bu tabloyu teorem-hipotez-aksine örnek üçlüsüyle çalışın; ÖABT'de teorem sorularının neredeyse tamamı bir hipotezin bozulmasıyla kurulur.

## 11. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık karşılaşılan soru tipleri

1. **ε-δ hesabı:** Verilen ε için δ ya da uygun δ formülü. Strateji: |x − a| çarpanını ayırın, kalan çarpanı δ ≤ 1 ile sınırlayın.
2. **Limit hesabı:** Özel limitler, eşlenik, baskın terim, L'Hôpital, Taylor. Strateji: önce biçimi belirleyin.
3. **Süreklilik/türevlilik parametresi:** Parçalı ya da köklü fonksiyonda bilinmeyen katsayı. Strateji: süreklilik + türev eşitliği iki denklem verir.
4. **Teorem hipotezi soruları:** Rolle, OD, ara değer, ekstremum değer teoreminin uygulanabilirliği. Strateji: hipotez listesi.
5. **Öncüllü kavram soruları:** Türevli-sürekli ilişkisi, Darboux, kritik nokta-ekstremum. Strateji: |x|, x³, x²sin(1/x) gibi standart aksine örnekler.
6. **Türev hesabı:** Zincir, kapalı, parametrik, logaritmik, ters fonksiyon, yüksek mertebe.
7. **Uygulama:** Ekstremum, büküm, optimizasyon, teğet-normal, doğrusal yaklaşım.
8. **Alan eğitimi:** Teğet imajı, f ile f' grafiklerinin karıştırılması, türev öğretiminde sıralama.

### Çözüm stratejileri

- **Standart aksine örnek kataloğu:** |x| (sürekli, türevsiz), ∛x (düşey teğet), x³ (f' = 0, ekstremum yok), x⁴ (f'' = 0, büküm yok), x²sin(1/x) (türev süreksiz), 1/x (açık aralık, sınırsız).
- **Şıkları geri koyma:** OD teoremi c değerini ve ters fonksiyon türevini şıktan geriye doğrulamak hızlıdır.
- **Taylor yedeği:** L'Hôpital iki adımda bitmiyorsa sin x, cos x, eˣ, ln(1 + x), tan x açılımlarının ilk iki terimini kullanın.
- **Birim ve işaret kontrolü:** Optimizasyon sonucunun pozitif ve tanım aralığında olduğunu, ikinci türevin işaretinin bükeylikle uyumlu olduğunu denetleyin.

**Sınav ipucu:** Limit-türev soruları ÖABT'de genellikle kısa sürede çözülebilir; bu sorularda kazanılan zamanı ispat ve kavram ağırlıklı öncüllü sorulara ayırın.

:::dayanak Kaynak ve dayanak
Bu anlatım, ÖSYM'nin ÖABT İlköğretim Matematik Öğretmenliği testindeki analiz kapsamında yer alan limit, süreklilik, türev ve uygulamaları konuları ile alan eğitimi boyutu esas alınarak özgün biçimde hazırlanmıştır. Tanım ve teoremler için: M. Spivak, Calculus; J. Stewart, Calculus; R. G. Bartle ve D. R. Sherbert, Introduction to Real Analysis. Alan eğitimi için: A. Orton (1983), Students' understanding of differentiation, Educational Studies in Mathematics, 14(3); D. Tall (1987), Constructing the concept image of a tangent. Örneklerdeki sayısal sonuçlar bilgisayar cebiriyle denetlenmiştir. Güncel sınav kapsamı için ÖSYM kılavuzu esas alınmalıdır.
:::
