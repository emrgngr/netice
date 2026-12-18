:::bilgi Bu konuda neler öğreneceksiniz?
- Reel sayıların sıralı cisim yapısı, tamlık (en küçük üst sınır) aksiyomu, supremum ve infimum
- Arşimet özelliği, rasyonel ve irrasyonel sayıların yoğunluğu, iç içe aralıklar
- Dizilerde yakınsaklığın ε-N tanımı, limit kuralları, sandviç teoremi ve önemli limitler
- Monoton yakınsaklık teoremi, alt diziler, Bolzano-Weierstrass teoremi, Cauchy dizileri, limsup-liminf
- Seriler: kısmi toplamlar, geometrik ve teleskopik seriler, terim testi
- Yakınsaklık testleri: karşılaştırma, limit karşılaştırma, oran, kök, integral, Leibniz
- Mutlak ve koşullu yakınsaklık, Riemann yeniden düzenleme teoremi
- Kuvvet serileri, yakınsaklık yarıçapı ve aralığı; Taylor-Maclaurin serileri ve kalan terimi
:::

## 1. Reel Sayılar ve Tamlık

ÖABT İlköğretim Matematik testinde analiz soruları çoğunlukla hesaplama gibi görünür; ancak çeldiriciler, tanımların koşullarını bilmeyen adayı yakalamak için kurulur. Diziler ve seriler, limit kavramının en saf hâlidir ve hepsi reel sayıların tek bir özelliğine, tamlığa dayanır.

### Sıralı cisim ve tamlık aksiyomu

ℝ, toplama ve çarpmaya göre bir cisimdir ve bu işlemlerle uyumlu bir sıralamaya sahiptir. ℚ da sıralı bir cisimdir; ℝ'yi ℚ'dan ayıran özellik **tamlık aksiyomudur:** ℝ'nin üstten sınırlı ve boş olmayan her alt kümesinin ℝ'de bir en küçük üst sınırı (supremum) vardır. Buna denk olarak alttan sınırlı her boş olmayan kümenin infimumu vardır.

s = sup A olması iki koşulla ifade edilir:
1. Her a ∈ A için a ≤ s (s bir üst sınırdır).
2. Her ε > 0 için s − ε < a olan bir a ∈ A vardır (daha küçük üst sınır yoktur).

Supremum kümeye ait olmak zorunda değildir. sup A ∈ A ise sup A = max A'dır. Örneğin (0, 1) aralığında sup 1, inf 0'dır ama maksimum ve minimum yoktur. Yararlı kurallar: sup(A + B) = sup A + sup B, sup(cA) = c·sup A (c > 0), sup(−A) = −inf A, A ⊆ B ⇒ sup A ≤ sup B.

ℚ'nun tam olmadığının standart örneği {x ∈ ℚ : x² < 2} kümesidir: üstten sınırlıdır, ama ℚ içinde en küçük üst sınırı yoktur; çünkü bu rol için tek aday √2'dir ve √2 rasyonel değildir.

### Tamlığın sonuçları

- **Arşimet özelliği:** Her x > 0 ve y için nx > y olan n ∈ ℕ vardır. Denk biçimi: inf {1/n} = 0. Sonsuz küçük pozitif reel sayı yoktur.
- **Yoğunluk:** a < b ise a < r < b olan bir r ∈ ℚ ve bir irrasyonel sayı vardır.
- **İç içe aralıklar:** [a₁, b₁] ⊇ [a₂, b₂] ⊇ … kapalı aralıkların kesişimi boş değildir; uzunluklar 0'a gidiyorsa kesişim tek noktadır. (Açık aralıklarda bu bozulur: ⋂ (0, 1/n) = ∅.)
- **Karekök varlığı:** Her a > 0 için x² = a olan tek pozitif x vardır.

:::ornek Örnek 1 — Supremum ve infimum
B = {x ∈ ℚ : x² − 4x + 3 < 0} kümesi için aşağıdakilerden hangisi doğrudur?
A) sup B = 3 ve B'nin en büyük elemanı 3'tür.
B) sup B = 3, inf B = 1 ve B'nin en büyük ve en küçük elemanı yoktur.
C) B üstten sınırlı değildir.
D) inf B = 1 ve B'nin en küçük elemanı 1'dir.
E) B'nin ℚ'da supremumu yoktur.
---
**Cevap: B.** x² − 4x + 3 = (x − 1)(x − 3) < 0 ⇔ 1 < x < 3. B, bu aralıktaki rasyonel sayılardır. Yoğunluk nedeniyle 3'e ve 1'e keyfî yakın rasyonel sayılar vardır; sup B = 3, inf B = 1. Kesin eşitsizlik yüzünden 1 ve 3 kümede değildir; maksimum ve minimum yoktur. E yanlıştır: supremum 3 rasyoneldir, ℚ'da da vardır; burada ℚ'nun tam olmaması sorun yaratmaz.
:::

**Sınav ipucu:** Supremum sorusunda iki şeyi ayrı denetleyin: "en küçük üst sınır kaç?" ve "bu değer kümeye ait mi?". Çeldiricilerin çoğu supremum ile maksimumu eşitler.

## 2. Diziler ve Limit

### Tanım

Dizi, ℕ⁺'dan ℝ'ye bir fonksiyondur: n ↦ aₙ. (aₙ) dizisinin L'ye yakınsaması:

her ε > 0 için öyle bir N vardır ki n ≥ N olduğunda |aₙ − L| < ε.

Tanımın anlamı şudur: L'nin hangi dar komşuluğu seçilirse seçilsin, dizinin sonlu sayıda terimi dışındaki bütün terimleri o komşulukta kalır. N, ε'a bağlıdır; ε küçüldükçe N genellikle büyür. Limit varsa tektir. Yakınsamayan diziye ıraksak denir; aₙ → ∞ da ıraksaklığın bir türüdür.

ε-N sorularında |aₙ − L| ifadesi sadeleştirilir, ε'dan küçük olacak biçimde n çekilir ve en küçük uygun N bulunur. Eşitsizliğin kesin olduğuna dikkat edilmelidir.

:::ornek Örnek 2 — ε-N tanımıyla N bulma
aₙ = (3n − 2)/(n + 1) dizisinin limiti 3'tür. ε = 0,05 için her n ≥ N iken |aₙ − 3| < ε olmasını sağlayan en küçük N kaçtır?
A) 20
B) 95
C) 99
D) 100
E) 101
---
**Cevap: D.** |aₙ − 3| = |3n − 2 − 3n − 3|/(n + 1) = 5/(n + 1). 5/(n + 1) < 0,05 ⇔ n + 1 > 100 ⇔ n > 99, yani n ≥ 100. n = 99'da fark tam 0,05 olur ve kesin eşitsizlik sağlanmaz (C çeldiricisi). 20 seçeneği payı 1 alıp 1/(n + 1) < 0,05 çözmekten gelir.
:::

### Limit kuralları ve önemli limitler

Yakınsak dizilerde toplam, fark, çarpım ve (payda limiti sıfır değilse) bölüm limitleri, limitlerin toplamı, farkı, çarpımı ve bölümüdür. Sürekli f için lim f(aₙ) = f(lim aₙ).

**Sandviç teoremi:** aₙ ≤ bₙ ≤ cₙ ve aₙ, cₙ → L ise bₙ → L. Özel sonuç: sınırlı dizi × sıfıra giden dizi → 0 (ör. sin(n)/n → 0).

| Limit | Değer |
|---|---|
| rⁿ (∣r∣ < 1) | 0 |
| n^(1/n) | 1 |
| a^(1/n) (a > 0) | 1 |
| (1 + a/n)ⁿ | eᵃ |
| aⁿ/n! | 0 |
| nᵏ/aⁿ (a > 1) | 0 |
| (aⁿ + bⁿ)^(1/n), a ≥ b > 0 | a |
| (ln n)/n | 0 |

Büyüme hızı sıralaması akılda tutulmalıdır: ln n ≪ nᵏ ≪ aⁿ ≪ n! ≪ nⁿ. Kesirli ifadelerde baskın terim pay ve paydadan parantezine alınır.

:::ornek Örnek 3 — 1^∞ belirsizliği
lim(n→∞) (1 − 2/n)^(3n) limitinin değeri aşağıdakilerden hangisidir?
A) 1
B) e⁻²
C) e⁻⁶
D) e⁶
E) 0
---
**Cevap: C.** (1 + a/n)^(bn) → e^(ab) kuralıyla a = −2, b = 3 için sonuç e⁻⁶'dır. Logaritmayla: 3n·ln(1 − 2/n) ≈ 3n·(−2/n) = −6. A seçeneği 1^∞'u 1 sanmaktır; e⁻² üsteki 3'ü unutmaktır; e⁶ işaret hatasıdır.
:::

:::ornek Örnek 4 — Baskın terim
lim(n→∞) (3ⁿ + n²)/(3ⁿ⁺¹ − 2ⁿ) limitinin değeri kaçtır?
A) 0
B) 1/3
C) 1
D) 3
E) ∞
---
**Cevap: B.** Pay ve payda 3ⁿ'ye bölünür: (1 + n²/3ⁿ)/(3 − (2/3)ⁿ). n²/3ⁿ → 0 (üstel, polinomdan hızlı büyür) ve (2/3)ⁿ → 0 olduğundan limit 1/3'tür. 1 seçeneği 3ⁿ⁺¹ ile 3ⁿ'yi aynı mertebe sanıp katsayıyı unutmaktır; ∞ ise n²'yi baskın terim kabul etmektir.
:::

**Sınav ipucu:** Dizi limitinde önce baskın terimi belirleyin; 1^∞ görünümünde (1 + a/n)^(bn) → e^(ab) kalıbını, kökü n olan ifadelerde en büyük tabanı arayın.

## 3. Monoton Diziler, Alt Diziler ve Cauchy Dizileri

### Monoton yakınsaklık teoremi

Artan ve üstten sınırlı dizi sup {aₙ}'ye, azalan ve alttan sınırlı dizi inf {aₙ}'ye yakınsar. Bu teorem tamlık aksiyomunun doğrudan sonucudur ve limiti bilinmeyen dizilerin yakınsaklığını kanıtlamanın temel aracıdır.

Özyinelemeli dizilerde yöntem şöyledir:
1. Tümevarımla sınırlılığı gösterin.
2. aₙ₊₁ − aₙ'nin işaretiyle monotonluğu gösterin.
3. Yakınsaklık kesinleşince limit L'yi aₙ₊₁ = f(aₙ) ⇒ L = f(L) denkleminden bulun; uygun olmayan kökleri eleyin.

e sayısının tanımı da bu teoreme dayanır: (1 + 1/n)ⁿ artan ve 3 ile sınırlıdır; limitine e denir.

:::ornek Örnek 5 — Özyinelemeli dizi
a₁ = 1 ve aₙ₊₁ = √(6 + aₙ) biçiminde tanımlanan dizi için aşağıdakilerden hangisi doğrudur?
A) Dizi azalandır ve limiti 2'dir.
B) Dizi artandır, 3 ile sınırlıdır ve limiti 3'tür.
C) Dizi ıraksaktır.
D) Dizi artandır ve limiti −2'dir.
E) Dizi artandır ve limiti √6'dır.
---
**Cevap: B.** a₁ = 1, a₂ = √7 ≈ 2,65 > a₁. aₙ < 3 ise aₙ₊₁ < √9 = 3; tümevarımla dizi 3 ile sınırlıdır. aₙ < 3 iken aₙ² − aₙ − 6 = (aₙ − 3)(aₙ + 2) < 0 olduğundan aₙ₊₁² = 6 + aₙ > aₙ², dizi artandır. L = √(6 + L) ⇒ L² − L − 6 = 0 ⇒ L = 3 (L = −2 negatif olduğu için elenir). √6, a₂'yi yanlış hesaplamaktan doğar ve limit değildir.
:::

### Alt diziler ve Bolzano-Weierstrass

n₁ < n₂ < … olmak üzere (aₙₖ) bir alt dizidir. Dizi L'ye yakınsıyorsa her alt dizisi de L'ye yakınsar. Bunun karşıt tersi ıraksaklık için güçlü bir araçtır: farklı limitlere giden iki alt dizi varsa dizi ıraksaktır ((−1)ⁿ için çift ve tek indisli alt diziler).

**Bolzano-Weierstrass teoremi:** ℝ'deki her sınırlı dizinin yakınsak bir alt dizisi vardır. İspat, aralığı sürekli ikiye bölüp sonsuz terim içeren yarıyı seçerek iç içe aralıklar kurar.

### limsup ve liminf

Dizinin alt dizilerinin limitlerine yığılma (limit) noktaları denir. Sınırlı dizide en büyük yığılma noktası limsup, en küçüğü liminf'tir. Dizi yakınsaktır ⇔ limsup = liminf (ve sonlu). Örneğin aₙ = (−1)ⁿ + 1/n için limsup 1, liminf −1'dir; dizinin en büyük terimi 3/2 olsa da bu limsup değildir.

### Cauchy dizileri

(aₙ) Cauchy dizisidir: her ε > 0 için m, n ≥ N iken |aₘ − aₙ| < ε. Cauchy ölçütünün gücü, limiti bilmeden yakınsaklık göstermesidir. ℝ'de Cauchy ⇔ yakınsak; bu denklik ℝ'nin tamlığının bir başka ifadesidir. ℚ'da √2'nin ondalık yaklaşımlarından oluşan dizi Cauchy'dir ama ℚ'da limiti yoktur.

:::dikkat Sık yapılan hata
"aₙ₊₁ − aₙ → 0 ise dizi Cauchy'dir" yanlıştır. aₙ = √n için ardışık farklar 0'a gider, ama dizi ∞'a ıraksar; harmonik serinin kısmi toplamları da aynı durumdadır. Cauchy tanımı ardışık terimleri değil, N'den sonraki **her** m, n ikilisini kapsar. Ayrıca özyinelemeli dizide yakınsaklığı göstermeden L = f(L) çözmek hatalıdır: aₙ₊₁ = 2aₙ, a₁ = 1 için L = 2L ⇒ L = 0 bulunur, oysa dizi ∞'a gider.
:::

**Sınav ipucu:** Öncüllü dizi sorularında üç anahtar zinciri hatırlayın: yakınsak ⇒ sınırlı; monoton + sınırlı ⇒ yakınsak; sınırlı ⇒ yakınsak alt dizi. Her zincirin tersi için (−1)ⁿ ya da n gibi hazır aksine örnekleri kullanın.

## 4. Seriler: Temel Kavramlar

### Kısmi toplamlar

Σ aₙ serisinin n. kısmi toplamı Sₙ = a₁ + … + aₙ'dir. Seri, (Sₙ) dizisi S'ye yakınsıyorsa yakınsaktır ve toplamı S'dir. Yani her seri sorusu aslında bir dizi sorusudur. Yakınsak serilerin toplamı ve sabitle çarpımı yakınsaktır; sonlu sayıda terimi değiştirmek yakınsaklığı değiştirmez ama toplamı değiştirir.

### Geometrik seri

Σ (n = 0'dan ∞'a) arⁿ = a + ar + ar² + … , |r| < 1 ise a/(1 − r)'ye yakınsar; |r| ≥ 1 ise (a ≠ 0) ıraksar. Toplamı "ilk terim/(1 − oran)" diye ezberlemek alt sınır hatalarını önler. Devirli ondalık sayılar geometrik seridir: 0,121212… = (12/100)/(1 − 1/100) = 12/99 = 4/33.

### Teleskopik seri

aₙ = bₙ − bₙ₊₁ biçiminde yazılabilen serilerde Sₙ = b₁ − bₙ₊₁ olur; bₙ → b ise toplam b₁ − b'dir. Basit kesirlere ayırma (1/(n(n + k)) = (1/k)[1/n − 1/(n + k)]) ve logaritma özellikleri (ln((n + 1)/n) = ln(n + 1) − ln n) teleskopik yapıyı ortaya çıkarır. Adım k ise ilk k terim kalır.

:::ornek Örnek 6 — Teleskopik seri
Σ (n = 1'den ∞'a) 1/((2n − 1)(2n + 1)) serisinin toplamı kaçtır?
A) 1/4
B) 1/2
C) 1
D) 3/4
E) 2
---
**Cevap: B.** 1/((2n − 1)(2n + 1)) = (1/2)[1/(2n − 1) − 1/(2n + 1)]. Kısmi toplam (1/2)[1 − 1/(2N + 1)] olur ve limit 1/2'dir. 1 seçeneği 1/2 çarpanını unutmaktan doğar. Payda farkı 2 olduğundan katsayı 1/2'dir; bu, basit kesir sabitinin genel kuralıdır.
:::

### Terim testi

Σ aₙ yakınsaksa aₙ = Sₙ − Sₙ₋₁ → 0'dır. Karşıt tersi: aₙ ↛ 0 ise seri ıraksar. Bu test yalnız ıraksaklık kanıtlar. Harmonik seri Σ 1/n terimleri 0'a gittiği hâlde ıraksar: 1 + 1/2 + (1/3 + 1/4) + (1/5 + … + 1/8) + … ≥ 1 + 1/2 + 1/2 + 1/2 + … (Oresme'nin gruplama ispatı).

:::dikkat Sık yapılan hata
aₙ → 0 olduğu için seriyi yakınsak ilan etmek bu konudaki en yaygın hatadır. Terim testi tek yönlüdür: "sıfıra gitmiyorsa ıraksak" der, "sıfıra gidiyorsa yakınsak" demez. Benzer biçimde alterne serilerde işaretin değişmesi, terimler sıfıra gitmiyorsa seriyi kurtarmaz: Σ (−1)ⁿ·n/(n + 1) ıraksaktır.
:::

**Sınav ipucu:** Seri sorusunda ilk adım her zaman terim testidir; terimler sıfıra gitmiyorsa başka test aramaya gerek yoktur.

## 5. Pozitif Terimli Serilerde Yakınsaklık Testleri

Pozitif terimli serilerde kısmi toplamlar artandır; bu yüzden yakınsaklık, kısmi toplamların sınırlılığına denktir. Testlerin hepsi bu gözleme dayanır.

| Test | Koşul | Sonuç |
|---|---|---|
| p-serisi | Σ 1/nᵖ | p > 1 yakınsak, p ≤ 1 ıraksak |
| Karşılaştırma | 0 ≤ aₙ ≤ bₙ | Σbₙ yakınsak ⇒ Σaₙ yakınsak |
| Limit karşılaştırma | aₙ/bₙ → c, 0 < c < ∞ | İkisi birlikte yakınsar/ıraksar |
| Oran | ∣aₙ₊₁/aₙ∣ → L | L < 1 yakınsak, L > 1 ıraksak |
| Kök | ∣aₙ∣^(1/n) → L | L < 1 yakınsak, L > 1 ıraksak |
| İntegral | f pozitif, azalan, sürekli | Σf(n) ile ∫₁^∞ f birlikte |

### Hangi test ne zaman?

- **Rasyonel ve köklü ifadeler:** Limit karşılaştırma; karşılaştırma serisi derece farkıyla seçilir. Örneğin (2n + 3)/(n³ + 1) için derece farkı 2 ⇒ Σ 1/n² ile karşılaştırılır.
- **Faktöriyel ve üstel ifadeler:** Oran testi (n!, aⁿ, nⁿ).
- **Üssü n olan ifadeler:** Kök testi ((…)ⁿ biçimi).
- **Logaritmalı ifadeler:** İntegral testi; Σ 1/(n(ln n)ᵖ) yalnız p > 1 için yakınsar.

Oran ve kök testleri L = 1 çıktığında sonuç vermez; p-serileri (Σ 1/n ve Σ 1/n²) her ikisinde de L = 1 verir ama farklı davranır. Bu durumda karşılaştırma ya da integral testine geçilir.

:::ornek Örnek 7 — Test seçimi
Aşağıdaki serilerden hangisi yakınsaktır?
A) Σ 1/n^0,9
B) Σ n²/2ⁿ
C) Σ (n + 1)/(n² + 3)
D) Σ 2ⁿ/n³
E) Σ 1/(n·ln n) (n ≥ 2)
---
**Cevap: B.** Oran testi: (n + 1)²/(2n²) → 1/2 < 1, yakınsak. A, p = 0,9 ≤ 1 olan p-serisidir, ıraksar. C'de terim 1/n ile limit karşılaştırılır (oran 1), ıraksar. D'de terimler ∞'a gider (üstel, polinomdan hızlı). E'de integral testi ∫ dx/(x ln x) = ln(ln x) → ∞ verir, ıraksar.
:::

**Sınav ipucu:** "Hangisi yakınsaktır" sorusunda her şık için yalnız baskın davranışı yazın (1/n^0,9, 1/n, 2ⁿ/n³ …); çoğu şık bir saniyede elenir, ayrıntılı test yalnız kalanlara uygulanır.

## 6. Alterne Seriler, Mutlak ve Koşullu Yakınsaklık

### Leibniz testi

bₙ > 0, (bₙ) azalan ve bₙ → 0 ise Σ (−1)ⁿ⁺¹bₙ yakınsar. Kısmi toplamlar toplam S'nin iki yanında salınır ve **hata tahmini** |S − Sₙ| ≤ bₙ₊₁ geçerlidir; ilk atılan terim hatanın üst sınırıdır. Ayrıca S, Sₙ ile Sₙ₊₁ arasındadır.

### Mutlak ve koşullu yakınsaklık

Σ |aₙ| yakınsaksa Σ aₙ mutlak yakınsaktır; mutlak yakınsak her seri yakınsaktır. Seri yakınsak ama Σ |aₙ| ıraksaksa koşullu yakınsaktır.

| Seri | Durum |
|---|---|
| Σ (−1)ⁿ/n² | Mutlak yakınsak |
| Σ (−1)ⁿ⁺¹/n | Koşullu yakınsak, toplam ln 2 |
| Σ (−1)ⁿ/√n | Koşullu yakınsak |
| Σ (−1)ⁿ/(2n + 1) | Koşullu yakınsak, toplam π/4 |
| Σ (−1)ⁿ·n/(n + 1) | Iraksak (terim testi) |

**Riemann yeniden düzenleme teoremi:** Koşullu yakınsak bir serinin terimleri yeniden sıralanarak seri istenen herhangi bir reel sayıya yakınsatılabilir ya da ıraksatılabilir. Mutlak yakınsak serilerde her yeniden sıralama aynı toplamı verir. Bu yüzden sonsuz toplamlarda "değişme özelliği" ancak mutlak yakınsaklıkla güvencededir.

:::ornek Örnek 8 — Öncüllü yakınsaklık türü
Aşağıdaki ifadelerden hangileri doğrudur?
I. Σ (−1)ⁿ/ln n (n ≥ 2) koşullu yakınsaktır.
II. Σ (−1)ⁿ·n/2ⁿ mutlak yakınsaktır.
III. Σ (−1)ⁿ(1 + 1/n) yakınsaktır.
A) Yalnız I
B) Yalnız II
C) I ve II
D) II ve III
E) I, II ve III
---
**Cevap: C.** I: 1/ln n azalan ve 0'a gider, Leibniz ile yakınsar; 1/ln n > 1/n olduğundan mutlak değer serisi ıraksar, yakınsaklık koşulludur. II: Σ n/2ⁿ oran testiyle (limit 1/2) yakınsar; mutlak yakınsaktır. III: |aₙ| → 1, terim testiyle ıraksar.
:::

:::ornek Örnek 9 — Hata tahmini
Σ (n = 1'den ∞'a) (−1)ⁿ⁺¹/n² serisinin ilk 4 teriminin toplamı S₄ ile yaklaşık değeri hesaplanıyor. Leibniz hata tahminine göre hata için en iyi üst sınır kaçtır?
A) 1/16
B) 1/20
C) 1/25
D) 1/36
E) 1/5
---
**Cevap: C.** |S − S₄| ≤ b₅ = 1/5² = 1/25. 1/16 dördüncü terimdir; hata, atılan ilk terimle sınırlanır. 1/5 ise kareyi unutmaktır. S₄ = 1 − 1/4 + 1/9 − 1/16 = 115/144 ve gerçek toplam π²/12 ≈ 0,8225; fark yaklaşık 0,0239 < 0,04 olduğundan tahmin tutarlıdır.
:::

**Sınav ipucu:** Alterne seride önce Σ|aₙ|'ye bakın: yakınsaksa iş biter (mutlak). Iraksaksa Leibniz koşullarını (azalma, sıfıra gitme) denetleyin; ikisi sağlanıyorsa koşullu yakınsaktır.

## 7. Kuvvet Serileri

### Yakınsaklık yarıçapı

Σ cₙ(x − a)ⁿ biçimindeki seriye a merkezli kuvvet serisi denir. Her kuvvet serisi için öyle bir R ∈ [0, ∞] vardır ki seri |x − a| < R'de mutlak yakınsar, |x − a| > R'de ıraksar. R şu formüllerle bulunur:

- R = lim |cₙ/cₙ₊₁| (limit varsa)
- 1/R = limsup |cₙ|^(1/n) (Cauchy-Hadamard)

Uç noktalar (x = a ± R) her zaman ayrıca incelenir; dört durumun hepsi mümkündür:

| Seri | Yarıçap | Aralık |
|---|---|---|
| Σ xⁿ | 1 | (−1, 1) |
| Σ xⁿ/n | 1 | [−1, 1) |
| Σ xⁿ/n² | 1 | [−1, 1] |
| Σ (−1)ⁿxⁿ/n | 1 | (−1, 1] |
| Σ xⁿ/n! | ∞ | ℝ |
| Σ n!xⁿ | 0 | {0} |

:::ornek Örnek 10 — Yakınsaklık aralığı
Σ (n = 1'den ∞'a) (x − 2)ⁿ/(n·3ⁿ) kuvvet serisinin yakınsaklık aralığı aşağıdakilerden hangisidir?
A) (−1, 5)
B) [−1, 5)
C) (−1, 5]
D) [−1, 5]
E) (−3, 3)
---
**Cevap: B.** cₙ = 1/(n·3ⁿ), R = lim 3(n + 1)/n = 3; merkez 2 olduğundan açık aralık (−1, 5). x = 5'te seri Σ 1/n (harmonik) ıraksar; x = −1'de Σ (−1)ⁿ/n koşullu yakınsar. Aralık [−1, 5)'tir. E seçeneği merkezi 0 almaktır.
:::

### Türev, integral ve toplam bulma

Yakınsaklık aralığının içinde kuvvet serisi terim terim türetilip integrallenebilir ve yarıçap değişmez (uç noktalardaki davranış değişebilir). Geometrik seriden başlayarak pek çok toplam bulunur:

- Σ xⁿ = 1/(1 − x) ⇒ türev: Σ n xⁿ⁻¹ = 1/(1 − x)² ⇒ Σ n xⁿ = x/(1 − x)²
- Σ n² xⁿ = x(1 + x)/(1 − x)³
- İntegral: Σ xⁿ⁺¹/(n + 1) = −ln(1 − x)
- 1/(1 + x²) = Σ (−1)ⁿx²ⁿ ⇒ integral: arctan x = Σ (−1)ⁿx²ⁿ⁺¹/(2n + 1)

:::ornek Örnek 11 — Kuvvet serisiyle toplam
Σ (n = 1'den ∞'a) n²/2ⁿ serisinin toplamı kaçtır?
A) 2
B) 4
C) 6
D) 8
E) 12
---
**Cevap: C.** Σ n²xⁿ = x(1 + x)/(1 − x)³ formülünde x = 1/2 yazılır: (1/2)(3/2)/(1/8) = (3/4)·8 = 6. B seçeneği (4), Σ n·xⁿ⁻¹ = 1/(1 − x)² değerini kullanmaktır; 2 ise Σ n/2ⁿ toplamıdır. Formül, x/(1 − x)²'nin türevini alıp x ile çarparak elde edilir.
:::

**Sınav ipucu:** Yarıçapı bulduktan sonra iki uç noktayı mutlaka ayrı ayrı yerine koyun; şıklar çoğu zaman yalnız uç noktaların dahil olup olmamasıyla ayrışır.

## 8. Taylor ve Maclaurin Serileri

### Tanım ve kalan terim

f, a'nın komşuluğunda her mertebeden türevliyse Taylor serisi Σ f⁽ⁿ⁾(a)(x − a)ⁿ/n!'dir; a = 0 için Maclaurin serisi denir. n. dereceden Taylor polinomu Pₙ ile f arasındaki fark, Lagrange kalanıyla ifade edilir:

Rₙ(x) = f⁽ⁿ⁺¹⁾(c)(x − a)ⁿ⁺¹/(n + 1)!, c, a ile x arasında.

Seri, Rₙ(x) → 0 olduğu x'lerde f'ye eşittir. Her mertebeden türevli bir fonksiyonun Taylor serisi fonksiyona eşit olmayabilir: f(x) = e^(−1/x²) (x ≠ 0), f(0) = 0 fonksiyonunun Maclaurin serisi sıfırdır.

### Temel açılımlar

| Fonksiyon | Seri | Geçerlik |
|---|---|---|
| eˣ | 1 + x + x²/2! + x³/3! + … | ℝ |
| sin x | x − x³/3! + x⁵/5! − … | ℝ |
| cos x | 1 − x²/2! + x⁴/4! − … | ℝ |
| 1/(1 − x) | 1 + x + x² + … | (−1, 1) |
| ln(1 + x) | x − x²/2 + x³/3 − … | (−1, 1] |
| arctan x | x − x³/3 + x⁵/5 − … | [−1, 1] |
| (1 + x)ᵏ | 1 + kx + k(k − 1)x²/2! + … | (−1, 1) |

Yeni seriler bu tablodan yerine koyma (eˣ'te x yerine −x²), çarpma (x²eˣ), türev ve integralle üretilir. Katsayı ile türev arasındaki ilişki f⁽ⁿ⁾(0) = n!·cₙ, yüksek mertebeden türev sorularının kısa yoludur.

:::ornek Örnek 12 — Çarpımla katsayı
f(x) = x²·eˣ fonksiyonunun Maclaurin serisinde x⁵'li terimin katsayısı kaçtır?
A) 1/120
B) 1/24
C) 1/6
D) 1/2
E) 1/5
---
**Cevap: C.** x²eˣ = Σ xⁿ⁺²/n!; x⁵ için n = 3 ve katsayı 1/3! = 1/6. A seçeneği eˣ'teki x⁵ katsayısını (1/5!) almaktır; x² ile çarpmanın üssü 2 kaydırdığı unutulmuştur. 1/24 ise kaydırmayı yanlış yöne yapmaktır.
:::

:::ornek Örnek 13 — Katsayıdan türev
f(x) = arctan x için f⁽⁷⁾(0) değeri kaçtır?
A) −720
B) −1/7
C) 720
D) −5040
E) 0
---
**Cevap: A.** arctan x = x − x³/3 + x⁵/5 − x⁷/7 + … olduğundan c₇ = −1/7. f⁽⁷⁾(0) = 7!·c₇ = −5040/7 = −720. −1/7 katsayının kendisidir; −5040 ise 7!'i 7'ye bölmeyi unutmaktır. Tek fonksiyon olduğundan çift mertebeli türevler 0'dır; ama 7 tektir, E yanlıştır.
:::

:::ornek Örnek 14 — Lagrange kalanıyla hata sınırı
sin(0,1) değeri sin x ≈ x yaklaşımıyla 0,1 olarak alınıyor. Lagrange kalan terimine göre hata için aşağıdakilerden hangisi en iyi üst sınırdır?
A) 0,1
B) 0,01
C) 0,005
D) 0,001/6
E) 0,0001/24
---
**Cevap: D.** sin x'in Maclaurin serisinde x² terimi yoktur; bu yüzden x, aynı zamanda P₂(x)'tir ve kalan R₂ = f'''(c)x³/3! = −cos(c)·x³/6 biçimindedir. |R₂| ≤ (0,1)³/6 = 0,001/6 ≈ 0,000167. E seçeneği bir sonraki terimin sınırına (x⁴/4!) dayanır, ama sin'in dördüncü türevi sin c'dir ve bu sınır yalnız P₃ için geçerlidir. B ve C gereğinden kaba sınırlardır.
:::

:::dikkat Sık yapılan hata
Maclaurin katsayısı ile türev değerini karıştırmak (cₙ ile f⁽ⁿ⁾(0)) çok sık rastlanan bir hatadır; aradaki çarpan n!'dir. İkinci tipik hata, yerine koymada üssü ve faktöriyeli birlikte değiştirmektir: e^(−x²)'de x⁶ terimi (−x²)³/3!'ten gelir, 6!'ten değil. Üçüncüsü, ln(1 + x) ve arctan x serilerini yakınsaklık aralığı dışında (ör. x = 2) kullanmaktır.
:::

**Sınav ipucu:** Taylor sorularında türev almak yerine tablodaki temel seriden yerine koyma ile başlayın; f⁽ⁿ⁾(0) soruluyorsa katsayıyı n! ile çarpın.

## 9. Öğretimde Kavram Yanılgıları

Limit ve sonsuzluk, matematik eğitimi araştırmalarında en çok çalışılan konular arasındadır. Tall ve Schwarzenberger (1978), öğrencilerin limiti "yaklaşan ama ulaşmayan" bir süreç olarak düşündüğünü ve bunun resmî tanımla çatıştığını göstermiştir. Bu bakış, Aristoteles'ten beri tartışılan **potansiyel sonsuz** (bitmeyen süreç) ile **gerçek sonsuz** (tamamlanmış bütün) ayrımıyla da ilişkilidir.

Tipik yanılgılar:
- "0,999… < 1'dir, çünkü dokuzlar bitmez." (Sonsuz toplamı süreç olarak görme)
- "Dizi limitine hiçbir zaman ulaşmaz." (Sabit dizi aₙ = 5 limitine her adımda eşittir.)
- "Terimler sıfıra gidiyorsa seri yakınsar." (Harmonik seri aksine örnektir.)
- "Sonsuz tane pozitif sayının toplamı sonsuzdur." (Geometrik seri aksine örnektir.)
- "Limit, dizinin son terimidir." (Dizinin son terimi yoktur.)

:::ornek Örnek 15 — Sınıf içi vaka
Bir öğretmen, Zenon'un Aşil ile kaplumbağa paradoksunu tartıştırdıktan sonra öğrencilerine 1/2 + 1/4 + 1/8 + … toplamının kaç olduğunu sorar. Bir öğrenci "Toplam büyüdükçe 1'e yaklaşır ama 1 olmaz; sonsuz tane sayıyı toplayamayız." der. Öğretmenin bu noktada yapacağı en uygun açıklama aşağıdakilerden hangisidir?
A) Sonsuz toplamın, kısmi toplamlar dizisinin limiti olarak tanımlandığını; Sₙ = 1 − 1/2ⁿ dizisinin limiti 1 olduğu için toplamın tam olarak 1 olduğunu göstermek
B) Toplamın yaklaşık 1 olduğunu ve yuvarlama yapıldığını söylemek
C) Öğrencinin haklı olduğunu, sonsuz toplamların tanımsız olduğunu kabul etmek
D) Formülü (a/(1 − r)) ezberletip örnek çözdürmek
E) Paradoksun matematikle ilgisi olmadığını belirtip konuyu kapatmak
---
**Cevap: A.** Yanılgının kaynağı sonsuz toplamı yapılması gereken sonsuz sayıda işlem (potansiyel sonsuz) olarak görmektir. Tanımın vurgulanması, toplamın bir sürecin değil bir dizinin limitinin adı olduğunu gösterir; kısmi toplamların açık formülü sezgiyi destekler. B yanlış bir bilgi verir (eşitlik kesindir). D işlemsel bilgiyi kavramsal bilginin yerine koyar; C ve E öğrenme fırsatını kaçırır.
:::

**Sınav ipucu:** Alan eğitimi sorularında "tanıma dönüş + somut gösterim (kısmi toplam formülü, sayı doğrusu)" içeren seçenek genellikle doğrudur; yuvarlama ve ezber içeren seçenekler çeldiricidir.

## 10. Özet Tablo ve Akılda Kalsın

| Kavram | Anahtar bilgi |
|---|---|
| Tamlık | Üstten sınırlı ⇒ sup var; ℚ'da yok |
| Arşimet | 1/n → 0; sonsuz küçük reel sayı yok |
| Yakınsak dizi | Sınırlı, limiti tek, alt dizileri aynı limitte |
| Monoton yakınsaklık | Monoton + sınırlı ⇒ yakınsak |
| Bolzano-Weierstrass | Sınırlı ⇒ yakınsak alt dizi |
| Cauchy | ℝ'de Cauchy ⇔ yakınsak |
| Geometrik seri | a/(1 − r), ∣r∣ < 1 |
| Terim testi | aₙ ↛ 0 ⇒ ıraksak |
| p-serisi | p > 1 yakınsak |
| Oran/kök | L < 1 yakınsak, L = 1 sonuçsuz |
| Leibniz | Hata ≤ ilk atılan terim |
| Kuvvet serisi | R içinde mutlak; uçlar ayrı |
| Taylor | f⁽ⁿ⁾(0) = n!·cₙ |

:::akilda Akılda kalsın
- Supremum kümeye ait olmayabilir; aitse maksimumdur.
- (−1)ⁿ: sınırlı ama ıraksak; yakınsak alt dizisi var.
- Harmonik seri: terimler 0'a gider, seri ıraksar.
- Σ (−1)ⁿ⁺¹/n = ln 2, Σ (−1)ⁿ/(2n + 1) = π/4, Σ 1/n! = e.
- Oran testi faktöriyele, kök testi n. kuvvete, integral testi logaritmaya.
- Koşullu yakınsak seri yeniden düzenlenince toplam değişebilir.
- Kuvvet serisinin yarıçapı türev ve integralle değişmez.
- Maclaurin katsayısı × n! = n. türev.
:::

**Sınav ipucu:** Bu tablodaki on üç satırın her biri, sınavda en az bir şıkkın doğrudan dayanağıdır; özellikle "tersi doğru mu?" sorusunu her satır için kendinize sorun.

## 11. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık karşılaşılan soru tipleri

1. **Supremum-infimum:** Kümenin sınırları ve bunların kümeye ait olup olmadığı. Strateji: kümenin elemanlarını sıralayın, uç davranışı belirleyin.
2. **ε-N hesabı:** Verilen ε için en küçük N. Strateji: |aₙ − L|'yi sadeleştirin, kesin eşitsizliğe dikkat edin.
3. **Dizi limiti:** Baskın terim, 1^∞, n. kök, sandviç. Strateji: biçimi tanıyıp uygun kalıbı uygulayın.
4. **Özyinelemeli dizi:** Monotonluk-sınırlılık ve L = f(L). Strateji: uygun olmayan kökleri işaretle eleyin.
5. **Öncüllü teorem soruları:** Yakınsak-sınırlı-monoton-Cauchy ilişkileri, mutlak-koşullu yakınsaklık. Strateji: her öncül için hazır aksine örnek.
6. **Seri toplamı:** Geometrik, teleskopik, kuvvet serisinden türetme, Taylor tanıma (eˣ, ln 2, π/4).
7. **Yakınsaklık testi:** "Hangisi yakınsaktır/ıraksaktır?" Strateji: baskın davranış + uygun test.
8. **Kuvvet serisi aralığı:** Yarıçap + uç noktalar.
9. **Taylor katsayısı, türev değeri, yaklaşık hesap ve hata sınırı.**
10. **Alan eğitimi:** 0,999… = 1, Zenon paradoksu, "limite ulaşılmaz" yanılgısı.

### Çözüm stratejileri

- **Hazır aksine örnekler:** (−1)ⁿ, n, 1/n, √n, Σ 1/n, Σ (−1)ⁿ/n. Öncüllü soruların büyük bölümü bunlarla çözülür.
- **Şıkları sayısal denetleme:** Seri toplamı sorularında ilk birkaç kısmi toplamı hesaplayıp şıkla karşılaştırmak kaba ama etkili bir kontroldür.
- **Alt sınıra dikkat:** n = 0 ya da n = 1'den başlama farkı, geometrik ve üstel serilerde toplamı değiştirir.
- **Yöntem ile sonucu ayırın:** Oran testi L = 1 verdiyse "ıraksak" değil "sonuçsuz" deyin.

**Sınav ipucu:** Bu konuda süre kaybettiren sorular kuvvet serisi aralıkları ve Taylor hata sınırlarıdır; bunlara ilk turda değil, kolay soruları bitirdikten sonra dönün.

:::dayanak Kaynak ve dayanak
Bu anlatım, ÖSYM'nin ÖABT İlköğretim Matematik Öğretmenliği testindeki analiz kapsamında yer alan reel sayılar, diziler, seriler, kuvvet ve Taylor serileri konuları ile alan eğitimi boyutu esas alınarak özgün biçimde hazırlanmıştır. Tanım ve teoremler için: R. G. Bartle ve D. R. Sherbert, Introduction to Real Analysis; J. Stewart, Calculus; T. M. Apostol, Calculus Cilt 1. Alan eğitimi için: D. Tall ve R. L. E. Schwarzenberger (1978), Conflicts in the learning of real numbers and limits, Mathematics Teaching, 82. Örneklerdeki sayısal sonuçlar bilgisayar cebiriyle denetlenmiştir. Güncel sınav kapsamı için ÖSYM kılavuzu esas alınmalıdır.
:::
