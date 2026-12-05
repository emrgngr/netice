:::bilgi Bu konuda neler öğreneceksiniz?
- Diferansiyel denklemin mertebesi, derecesi, lineerliği; genel, özel ve tekil çözüm kavramları
- Birinci mertebe denklemler: değişkenlerine ayrılabilen, lineer, tam, homojen ve Bernoulli denklemleri
- Varlık-teklik teoremi, otonom denklemler ve denge noktalarının kararlılığı
- Sabit katsayılı lineer ikinci mertebe homojen denklemler ve karakteristik denklem
- Homojen olmayan denklemler: belirsiz katsayılar ve parametrelerin değişimi yöntemleri; Wronskiyen
- Euler-Cauchy denklemi ve dik yörüngeler
- Uygulamalar: üstel büyüme-azalma, Newton soğuma yasası, karışım, lojistik model, yay-kütle sistemleri
:::

## 1. Temel Kavramlar ve Sınıflandırma

Diferansiyel denklemler, ÖABT Matematik testinde genellikle iki biçimde karşımıza çıkar: denklem türünü tanıyıp doğru yöntemi uygulamak ve bir modelleme senaryosunu denkleme dönüştürmek. Bu nedenle bu konuyu çalışırken her denklem türünün **tanıma ipucunu** ve **standart çözüm kalıbını** birlikte öğrenmek gerekir.

### Mertebe, derece, lineerlik

Bilinmeyen fonksiyonu ve türevlerini içeren denkleme diferansiyel denklem denir. Tek bağımsız değişken varsa adi, birden fazla varsa kısmi diferansiyel denklemdir.

- **Mertebe:** Denklemdeki en yüksek türevin mertebesi.
- **Derece:** Denklem türevlere göre polinom biçimindeyse, en yüksek mertebeli türevin kuvveti. Örneğin (y'')³ + (y')⁵ = x denkleminin mertebesi 2, derecesi 3'tür.
- **Lineerlik:** aₙ(x)y⁽ⁿ⁾ + … + a₁(x)y' + a₀(x)y = g(x) biçiminde yazılabiliyorsa denklem lineerdir. y·y', (y')², sin y, eʸ gibi terimler lineerliği bozar; katsayıların x'e bağlı olması bozmaz.

### Çözüm türleri

n. mertebe denklemin **genel çözümü** n tane bağımsız keyfî sabit içerir. Sabitlere değer verilerek elde edilen çözüm **özel çözümdür**. Genel çözümden hiçbir sabit değeriyle elde edilemeyen çözüme **tekil çözüm** denir. Başlangıç değer probleminde (BDP) y(x₀) = y₀, y'(x₀) = y₁ gibi koşullar sabitleri belirler.

:::ornek Örnek 1 — Öncüllü sınıflandırma
Aşağıdaki diferansiyel denklemlerle ilgili verilen ifadelerden hangileri doğrudur?
I. x²y'' + xy' + y = cos x denklemi lineerdir.
II. y''' + (y')² = 0 denkleminin mertebesi 3, derecesi 2'dir.
III. y' = √y denklemi lineerdir.
A) Yalnız I
B) Yalnız II
C) I ve II
D) I ve III
E) I, II ve III
---
**Cevap: A.** I: Katsayılar x², x ve 1 yalnız x'e bağlıdır; y ve türevleri birinci kuvvettendir; lineerdir. II: Mertebe 3'tür; ancak derece, **en yüksek mertebeli türevin** kuvvetidir: y''' birinci kuvvettendir, derece 1'dir. (y')²'deki 2 dereceyi belirlemez; II yanlış. III: √y terimi lineer değildir; III yanlış.
:::

Sınav ipucu: Derece sorularında yalnız en yüksek mertebeli türevin kuvvetine bakın; diğer türevlerin kuvvetleri çeldirici olarak verilir.

## 2. Birinci Mertebe Denklemler

### Değişkenlerine ayrılabilen denklemler

**Tanıma:** y' = f(x)·g(y). **Yöntem:** dy/g(y) = f(x) dx, iki taraf integre edilir. g(y₀) = 0 olan y = y₀ sabit çözümleri ayrıca kontrol edilir; bölme sırasında kaybolabilirler.

:::ornek Örnek 2 — Değişkenlerine ayırma
y' = x/y, y(0) = 2 başlangıç değer probleminin çözümü için y(√5) kaçtır?
A) 3
B) √5
C) 9
D) √7
E) 1
---
**Cevap: A.** y dy = x dx ⇒ y²/2 = x²/2 + C ⇒ y² = x² + 2C. y(0) = 2 ⇒ 2C = 4 ⇒ y² = x² + 4. Başlangıç değeri pozitif olduğundan y = √(x² + 4). x = √5 için y = √9 = 3. C seçeneği y² ile y'yi karıştırmaktır.
:::

### Birinci mertebe lineer denklemler

**Tanıma:** y' + P(x)y = Q(x). **Yöntem:** İntegrasyon çarpanı μ(x) = e^(∫P dx). Denklem μ ile çarpılınca sol taraf (μy)' olur:

(μy)' = μQ ⇒ y = (1/μ)·[∫μQ dx + C]

Sabit katsayılı durumda (y' + ay = b) çözüm y = b/a + Ce^(−ax) biçimindedir; x → ∞ iken (a > 0) y → b/a **denge değerine** yaklaşır.

:::ornek Örnek 3 — İntegrasyon çarpanı
y' − y = e^(2x), y(0) = 2 başlangıç değer probleminin çözümü için y(ln 2) kaçtır?
A) 4
B) 5
C) 6
D) 8
E) 3
---
**Cevap: C.** P = −1 ⇒ μ = e^(−x). (e^(−x)y)' = e^(−x)·e^(2x) = eˣ ⇒ e^(−x)y = eˣ + C ⇒ y = e^(2x) + Ceˣ. y(0) = 1 + C = 2 ⇒ C = 1. y(ln 2) = e^(2ln 2) + e^(ln 2) = 4 + 2 = 6. A seçeneği homojen kısmı (Ceˣ) unutmaktır.
:::

### Tam diferansiyel denklemler

**Tanıma:** M(x, y) dx + N(x, y) dy = 0 ve ∂M/∂y = ∂N/∂x. **Yöntem:** F = ∫M dx + h(y); F_y = N koşulundan h(y) bulunur; çözüm F(x, y) = C. Denklem tam değilse bazen yalnız x'e ya da yalnız y'ye bağlı bir integrasyon çarpanı bulunabilir: (M_y − Nₓ)/N yalnız x'e bağlıysa μ(x) = e^(∫(M_y − Nₓ)/N dx).

:::ornek Örnek 4 — Tam denklem ve başlangıç koşulu
(3x² + y) dx + (x + 2y) dy = 0 denkleminin (1, 1) noktasından geçen çözüm eğrisi aşağıdakilerden hangisidir?
A) x³ + xy + y² = 3
B) x³ + xy + y² = 1
C) x³ + 2xy + y² = 4
D) 3x² + xy + 2y = 6
E) x³ + y² = 2
---
**Cevap: A.** M_y = 1 = Nₓ olduğundan denklem tamdır. F = ∫(3x² + y) dx = x³ + xy + h(y); F_y = x + h'(y) = x + 2y ⇒ h(y) = y². Çözüm x³ + xy + y² = C; (1, 1) için C = 1 + 1 + 1 = 3. B seçeneği C'yi belirlemeyi atlamaktır; E ise xy terimini (iki kez sayılmaması gereken ortak terimi) tamamen atmaktır.
:::

### Homojen ve Bernoulli denklemleri

**Homojen denklem:** y' = f(y/x) biçiminde yazılabilen denklem (M ve N aynı dereceden homojen fonksiyonlar). y = vx dönüşümüyle v + xv' = f(v) olur ve değişkenler ayrılır.

**Bernoulli denklemi:** y' + P(x)y = Q(x)yⁿ (n ≠ 0, 1). v = y^(1 − n) dönüşümüyle v' + (1 − n)Pv = (1 − n)Q lineer denklemine indirgenir. n = 0 ya da n = 1 ise denklem zaten lineerdir.

| Tür | Tanıma ipucu | Dönüşüm / araç |
|---|---|---|
| Ayrılabilir | y' = f(x)g(y) | dy/g(y) = f(x)dx |
| Lineer | y' + Py = Q | μ = e^(∫P dx) |
| Tam | M_y = Nₓ | F(x, y) = C |
| Homojen | y' = f(y/x) | y = vx |
| Bernoulli | y' + Py = Qyⁿ | v = y^(1 − n) |

### Varlık-teklik ve otonom denklemler

**Picard teoremi:** f ve ∂f/∂y, (x₀, y₀)'ı içeren bir dikdörtgende sürekli ise y' = f(x, y), y(x₀) = y₀ probleminin o noktanın bir komşuluğunda tek çözümü vardır. Yalnız f'nin sürekliliği varlığı garanti eder; teklik için ∂f/∂y koşulu gerekir. Klasik karşı örnek y' = 3y^(2/3), y(0) = 0: hem y = 0 hem y = x³ çözümdür.

**Otonom denklem** y' = f(y)'de f(yₑ) = 0 olan sabit çözümler denge noktalarıdır. f'(yₑ) < 0 ise denge kararlı (çekici), f'(yₑ) > 0 ise kararsızdır (itici). Faz doğrusu çizilerek y' işaretleri incelenir.

:::dikkat Sık yapılan hata
Değişkenlerine ayırırken g(y)'ye bölmek, g(y) = 0 olan sabit çözümleri kaybettirir. Örneğin y' = y² denkleminde −1/y = x + C genel çözümü y = 0 çözümünü içermez; bu tekil çözüm ayrıca yazılmalıdır. Ayrıca lineer denklemde integrasyon çarpanını bulmadan önce y' katsayısının 1 olduğundan emin olun: xy' + 2y = x² denklemi önce x'e bölünmelidir.
:::

Sınav ipucu: Birinci mertebe denklemde önce "ayrılabilir mi?", sonra "lineer mi?", sonra "tam mı?" sorularını sırayla sorun; bu sıra çoğu soruyu en kısa yoldan çözer.

## 3. Lineer İkinci Mertebe Sabit Katsayılı Denklemler

### Homojen denklem ve karakteristik denklem

ay'' + by' + cy = 0 denkleminde y = e^(rx) denenince ar² + br + c = 0 **karakteristik denklemi** elde edilir. Diskriminant Δ = b² − 4ac'ye göre üç durum vardır:

| Kökler | Genel çözüm |
|---|---|
| Δ > 0: farklı reel r₁, r₂ | y = C₁e^(r₁x) + C₂e^(r₂x) |
| Δ = 0: çift kök r | y = (C₁ + C₂x)e^(rx) |
| Δ < 0: α ± βi | y = e^(αx)(C₁cos βx + C₂sin βx) |

Karmaşık kök durumu Euler formülünden (e^(iθ) = cos θ + i·sin θ) gelir. Ters yönde de düşünülmelidir: Genel çözüm verildiğinde kökler okunur ve Vieta bağıntılarıyla denklem yazılır.

:::ornek Örnek 5 — Çift kökte başlangıç değer problemi
y'' − 2y' + y = 0, y(0) = 1, y'(0) = 3 başlangıç değer probleminin çözümü için y(1) kaçtır?
A) e
B) 2e
C) 3e
D) 4e
E) e²
---
**Cevap: C.** r² − 2r + 1 = (r − 1)² = 0 ⇒ r = 1 çift kök. y = (C₁ + C₂x)eˣ. y(0) = C₁ = 1. y' = (C₁ + C₂ + C₂x)eˣ ⇒ y'(0) = C₁ + C₂ = 3 ⇒ C₂ = 2. y = (1 + 2x)eˣ ⇒ y(1) = 3e. D seçeneği C₂'yi 3 almaktır (y'(0) koşulunu yalnız C₂'ye uygulamak).
:::

### Çözüm uzayı ve Wronskiyen

Lineer homojen ikinci mertebe denklemin çözümleri iki boyutlu bir vektör uzayıdır: iki çözümün her doğrusal birleşimi de çözümdür (süperpozisyon ilkesi). y₁, y₂ çözümlerinin **Wronskiyeni** W = y₁y₂' − y₂y₁'tir. W ≠ 0 ise çözümler bağımsızdır ve {y₁, y₂} bir temel çözüm kümesidir. Abel teoremine göre çözümlerin Wronskiyeni ya her yerde sıfırdır ya da hiçbir yerde sıfır değildir.

### Homojen olmayan denklem

ay'' + by' + cy = g(x) için genel çözüm **y = y_h + y_p**'dir; y_h homojen denklemin genel çözümü, y_p herhangi bir özel çözümdür.

**Belirsiz katsayılar yöntemi:** g(x) polinom, üstel, sinüs-kosinüs ya da bunların çarpımıysa uygulanır.

| g(x) | y_p için deneme |
|---|---|
| n. derece polinom | n. derece genel polinom |
| e^(kx) | Ae^(kx) |
| sin kx ya da cos kx | A·cos kx + B·sin kx |
| e^(kx)·polinom | e^(kx)·(genel polinom) |

**Değiştirme kuralı (rezonans):** Deneme fonksiyonunun bir terimi homojen çözümde varsa deneme x ile çarpılır; yine çakışıyorsa (çift kök) x² ile çarpılır. Örneğin y'' + 4y = sin 2x denkleminde sin 2x homojen çözümde olduğundan y_p = x(A·cos 2x + B·sin 2x) denenir ve y_p = −(x/4)cos 2x bulunur. Bu, genliği zamanla büyüyen rezonans davranışıdır.

**Parametrelerin değişimi:** y'' + p(x)y' + q(x)y = g(x) için y_p = −y₁∫(y₂g/W) dx + y₂∫(y₁g/W) dx. Sağ taraf sec x, tan x, ln x gibi belirsiz katsayılarla çözülemeyen bir fonksiyon olduğunda kullanılır.

:::ornek Örnek 6 — Belirsiz katsayılar
y'' + 4y = 3·sin x diferansiyel denkleminin özel çözümü aşağıdakilerden hangisidir?
A) y_p = sin x
B) y_p = 3·sin x
C) y_p = (3/4)·sin x
D) y_p = −(3/4)x·cos 2x
E) y_p = cos x
---
**Cevap: A.** sin x homojen çözümde (cos 2x, sin 2x) yer almaz; y_p = A·cos x + B·sin x denenir. y_p'' = −y_p olduğundan y_p'' + 4y_p = 3y_p = 3A·cos x + 3B·sin x = 3·sin x ⇒ A = 0, B = 1. Kontrol: −sin x + 4·sin x = 3·sin x. C seçeneği y_p'' terimini unutup 4B = 3 yazmaktan doğar; D ise rezonans biçimini gereksiz yere uygulamaktır.
:::

:::ornek Örnek 7 — Parametrelerin değişimi
0 < x < π/2 aralığında y'' + y = sec x denkleminin bir özel çözümü aşağıdakilerden hangisidir?
A) y_p = x·sin x + cos x·ln(cos x)
B) y_p = x·cos x + sin x·ln(sin x)
C) y_p = sec x
D) y_p = tan x
E) y_p = x·sin x
---
**Cevap: A.** sec x için belirsiz katsayılar yöntemi uygulanamaz. y₁ = cos x, y₂ = sin x, W = cos²x + sin²x = 1. u₁' = −y₂g/W = −sin x·sec x = −tan x ⇒ u₁ = ln(cos x); u₂' = y₁g/W = cos x·sec x = 1 ⇒ u₂ = x. y_p = u₁y₁ + u₂y₂ = cos x·ln(cos x) + x·sin x. E seçeneği yalnız u₂ katkısıdır; ln(cos x) terimi olmadan denklem sağlanmaz.
:::

### Euler-Cauchy denklemi

x²y'' + axy' + by = 0 (x > 0) denkleminde y = xʳ denenir: r(r − 1) + ar + b = 0. Farklı reel köklerde y = C₁x^(r₁) + C₂x^(r₂); çift kökte y = (C₁ + C₂·ln x)xʳ; karmaşık köklerde (α ± βi) y = x^α[C₁cos(β·ln x) + C₂sin(β·ln x)]. Bu denklem x = eᵗ dönüşümüyle sabit katsayılı denkleme indirgenir.

:::dikkat Sık yapılan hata
Çift kökte ikinci çözümü unutmak ya da yanlış yazmak sık yapılır: y = C₁e^(rx) + C₂e^(rx) aslında tek sabitli bir çözümdür. Doğrusu (C₁ + C₂x)e^(rx)'tir. Benzer biçimde belirsiz katsayılarda deneme fonksiyonu homojen çözümle çakışıyorsa x ile çarpılmadan yapılan deneme sol tarafı sıfır yapar ve hiçbir katsayı bulunamaz.
:::

Sınav ipucu: Homojen olmayan denklemde y_p'yi denemeden önce mutlaka y_h'yi yazın; çakışma kontrolü ancak böyle yapılabilir.

## 4. Uygulamalar

### Üstel büyüme ve azalma

Değişim hızı miktarla orantılıysa y' = ky ⇒ y = y₀e^(kt). Katlanma süresi T₂ = ln 2/k; yarı ömür T için y = y₀(1/2)^(t/T). Bileşik faiz, nüfus artışı ve radyoaktif bozunma bu modelle açıklanır.

### Newton soğuma yasası

Bir cismin sıcaklık değişim hızı, ortam sıcaklığı Tₒ ile farkla orantılıdır: T' = −k(T − Tₒ) ⇒ T = Tₒ + (T₀ − Tₒ)e^(−kt). Pratik yorum: **sıcaklık farkı** üstel olarak azalır; eşit sürelerde fark aynı oranda küçülür.

:::ornek Örnek 8 — Newton soğuma yasası
90 °C'deki bir kahve, sıcaklığı 20 °C olan bir odaya bırakılıyor. 5 dakika sonra kahvenin sıcaklığı 55 °C olduğuna göre kahvenin sıcaklığı kaçıncı dakikada 28,75 °C olur?
A) 10
B) 12
C) 15
D) 20
E) 25
---
**Cevap: C.** Sıcaklık farkı başlangıçta 70, 5 dakikada 35 olmuştur; yani her 5 dakikada yarıya iner. 28,75 °C'de fark 8,75 = 70/8 = 70·(1/2)³'tür; bu da 3·5 = 15 dakika demektir. Doğrusal düşünen aday her 5 dakikada 35 °C düşüş bekler ve kahvenin 10. dakikada oda sıcaklığına ineceğini sanır; bu, üstel modelle çelişir.
:::

### Karışım problemleri

Tanktaki madde miktarı Q(t) için Q' = (giriş derişimi × giriş hızı) − (Q/V(t)) × çıkış hızı. Giriş ve çıkış hızları eşitse hacim sabittir. Denklem birinci mertebe lineerdir ve uzun vadede Q, giriş derişimi × hacim değerine yaklaşır.

:::ornek Örnek 9 — Karışım ve denge değeri
50 L saf su bulunan bir tanka litresinde 0,5 kg tuz bulunan çözelti dakikada 2 L hızla girmekte, iyice karışan çözelti aynı hızla çıkmaktadır. Uzun süre sonra tanktaki tuz miktarı kaç kilograma yaklaşır?
A) 1
B) 12,5
C) 25
D) 50
E) Sınırsız artar
---
**Cevap: C.** Giriş hızı 2·0,5 = 1 kg/dk, çıkış hızı 2·Q/50 = Q/25 kg/dk. Q' = 1 − Q/25, Q(0) = 0 ⇒ Q = 25(1 − e^(−t/25)). t → ∞ için Q → 25 kg; bu da tankın giriş derişimine (0,5 kg/L·50 L) ulaşması demektir. E seçeneği çıkışı hesaba katmamaktır.
:::

### Lojistik model

P' = rP(1 − P/K). P = 0 kararsız, P = K kararlı denge noktasıdır; K taşıma kapasitesidir. Çözüm S biçimli bir eğridir: P = K/(1 + Ae^(−rt)). Büyüme hızı rP(1 − P/K), P'nin ikinci derece fonksiyonu olduğundan en büyük değerini P = K/2'de alır; bu nokta eğrinin büküm noktasıdır.

### Yay-kütle sistemleri

my'' + cy' + ky = 0 (m kütle, c sönüm katsayısı, k yay sabiti). Sönümsüz durumda (c = 0) y = A·cos(ωt − φ), ω = √(k/m), periyot 2π/ω. Sönümlü durumda karakteristik denklemin diskriminantı c² − 4mk:

| Durum | Koşul | Davranış |
|---|---|---|
| Az sönümlü | c² < 4mk | Genliği azalan salınım |
| Kritik sönümlü | c² = 4mk | Salınımsız, en hızlı dengeye dönüş |
| Aşırı sönümlü | c² > 4mk | Salınımsız, yavaş dönüş |

Dış kuvvet F₀cos(γt) eklenirse ve γ = ω (sönümsüz durumda) ise rezonans oluşur; genlik t ile orantılı büyür.

:::ornek Örnek 10 — Sönüm türü ve sanki-periyot
y'' + 2y' + 10y = 0 denklemiyle modellenen sistem için aşağıdakilerden hangisi doğrudur?
A) Az sönümlüdür ve salınımın sanki-periyodu 2π/3'tür.
B) Kritik sönümlüdür.
C) Aşırı sönümlüdür.
D) Sönümsüzdür ve periyodu 2π/√10'dur.
E) Az sönümlüdür ve sanki-periyodu 2π'dir.
---
**Cevap: A.** r² + 2r + 10 = 0 ⇒ r = −1 ± 3i. Çözüm y = e^(−t)(C₁cos 3t + C₂sin 3t): genliği e^(−t) ile azalan, açısal frekansı 3 olan bir salınım; sanki-periyot 2π/3. c² = 4 < 4mk = 40 olduğundan az sönümlüdür. D seçeneği sönüm terimini yok sayıp ω = √10 almaktır.
:::

### Dik yörüngeler

Bir eğri ailesinin her üyesini dik açıyla kesen eğrilere dik yörünge denir. Yöntem: aile denklemini türet, sabiti yok et, y' = f(x, y) bul; dik yörüngelerin denklemi y' = −1/f(x, y)'dir. Örneğin x² + y² = C çemberlerinin dik yörüngeleri orijinden geçen y = kx doğrularıdır.

Sınav ipucu: Modelleme sorularında önce "neyin değişim hızı neyle orantılı?" sorusunu yanıtlayın; Newton soğumasında fark, karışımda derişim, lojistikte P ve (K − P) birlikte belirleyicidir.

## 5. Özet Tablo

| Konu | Anahtar bilgi |
|---|---|
| Lineer birinci mertebe | μ = e^(∫P dx) |
| Tam denklem | M_y = Nₓ, F(x, y) = C |
| Bernoulli | v = y^(1 − n) |
| Karakteristik denklem | ar² + br + c = 0 |
| Çift kök | (C₁ + C₂x)e^(rx) |
| Karmaşık kök | e^(αx)(C₁cos βx + C₂sin βx) |
| Rezonans | Deneme x (ya da x²) ile çarpılır |
| Wronskiyen | W = y₁y₂' − y₂y₁' |
| Newton soğuması | Fark üstel azalır |
| Lojistik | En hızlı büyüme K/2'de |

:::akilda Akılda kalsın
- Derece: en yüksek mertebeli türevin kuvveti.
- Ayrılabilir denklemde sabit çözümleri kaybetme.
- Lineer denklemde önce y' katsayısını 1 yap.
- Δ > 0, Δ = 0, Δ < 0: üstel, x·üstel, üstel·trigonometrik.
- y_p homojen çözümle çakışırsa x ile çarp.
- Kritik sönüm: c² = 4mk.
:::

## 6. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık karşılaşılan soru tipleri

1. **Sınıflandırma:** Mertebe, derece, lineerlik; "hangisi lineerdir?" ve öncüllü sorular.
2. **Birinci mertebe çözüm:** Türü tanı, yöntemi uygula, başlangıç koşulunu kullan ve istenen değeri hesapla.
3. **Karakteristik denklem:** Genel çözüm seçimi ya da genel çözümden denklemi bulma (Vieta).
4. **Özel çözüm biçimi:** "y_p hangi biçimde aranmalıdır?" soruları; rezonans kontrolü kritiktir.
5. **Modelleme:** Büyüme-azalma, soğuma, karışım, lojistik ve yay soruları. Çoğu zaman üstel fonksiyonun yarılanma ya da katlanma özelliği hesap yapmadan sonuca götürür.
6. **Kuramsal sorular:** Varlık-teklik, Wronskiyen, denge noktası kararlılığı.

### Çözüm stratejileri

- **Şıkkı denkleme yerleştirme:** Özel ya da genel çözüm soran sorularda şıkkın türevini alıp denkleme koymak en güvenilir denetimdir.
- **Başlangıç koşuluyla eleme:** BDP sorularında y(x₀) koşulunu sağlamayan şıklar hemen elenir.
- **Uzun vade davranışı:** Karışım ve soğuma sorularında t → ∞ limitini önce hesaplayın; şıklardaki fiziksel olarak imkânsız değerleri (oda sıcaklığının altına inmek gibi) eleyin.

:::dayanak Kaynak ve dayanak
Bu anlatım, ÖSYM'nin ÖABT Matematik alan bilgisi kapsamındaki diferansiyel denklemler konuları ile lisans düzeyi adi diferansiyel denklemler derslerinde genel kabul görmüş yöntem ve teoremler (Picard varlık-teklik teoremi, süperpozisyon ilkesi, Abel teoremi) esas alınarak özgün olarak hazırlanmıştır. Örneklerdeki sayısal sonuçlar bilgisayar cebiri ile denetlenmiştir. Sınav kapsamı için güncel ÖSYM kılavuzu esas alınmalıdır.
:::
