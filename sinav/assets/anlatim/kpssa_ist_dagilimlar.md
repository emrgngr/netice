:::bilgi Bu konuda neler öğreneceksiniz?
- Kesikli dağılımlar: Bernoulli, binom, Poisson, geometrik (ve negatif binom), hipergeometrik
- Dağılımlar arası yaklaşımlar: binomun Poisson ve normal yaklaşımı, hipergeometriğin binom yaklaşımı
- Sürekli dağılımlar: düzgün, üstel (belleksizlik), normal
- Standart normal dağılım ve z tablosunun kullanımı; ters normal (persentil) problemleri
- Örnekleme dağılımları: ki-kare, Student t, F ve aralarındaki ilişkiler
- Merkezî limit teoremi, standart hata ve uygulamaları
- Senaryodan doğru dağılımı seçme stratejileri
:::

Olasılık dağılımları KPSS A İstatistik testinin en çok soru gelen başlıklarından biridir. Sorular iki tiptir: (1) bir senaryodan doğru dağılımı seçip olasılık, ortalama ya da varyans hesaplamak; (2) dağılımların özelliklerini ve birbirleriyle ilişkilerini öncüllü ya da "hangisi yanlıştır" kalıbıyla yoklamak. Normal dağılım sorularında gerekli Φ (standart normal birikimli dağılım) değerleri soruda verilir; bu anlatımda da her örnekte tablo değerleri verilmiştir. Değerler betikle hesaplanmıştır.

## 1. Bernoulli ve Binom Dağılımı

**Bernoulli denemesi** yalnızca iki sonucu (başarı = 1, başarısızlık = 0) olan tek denemedir. P(X = 1) = p, P(X = 0) = 1 − p; E(X) = p, Var(X) = p(1 − p).

**Binom dağılımı**, aşağıdaki koşulları sağlayan n denemedeki başarı sayısıdır:
1. Deneme sayısı n sabittir.
2. Her denemenin iki sonucu vardır.
3. Başarı olasılığı p her denemede aynıdır.
4. Denemeler bağımsızdır.

**P(X = k) = C(n,k)·pᵏ·(1 − p)ⁿ⁻ᵏ**, k = 0, 1, ..., n
**E(X) = np, Var(X) = np(1 − p)**, MÇF: [(1 − p) + peᵗ]ⁿ

Özellikler: p = 0,5 iken dağılım simetriktir; p < 0,5 iken sağa, p > 0,5 iken sola çarpıktır. Varyans p = 0,5'te en büyük değerini (n/4) alır ve her zaman ortalamadan küçüktür. Aynı p'li bağımsız binomların toplamı binomdur: Binom(n₁, p) + Binom(n₂, p) = Binom(n₁ + n₂, p).

:::ornek Örnek 1 — "En az" binom olasılığı
Hilesiz bir para 6 kez atılıyor. En az 5 yazı gelme olasılığı kaçtır?

A) 6/64
B) 1/64
C) 7/64
D) 15/64
E) 22/64
---
X ~ Binom(6; 0,5). P(X = 5) = C(6,5)/64 = 6/64; P(X = 6) = 1/64. "En az 5" ikisinin toplamıdır: **7/64** ≈ 0,109. Yanıt **C**. A seçeneği yalnızca tam 5'i alır; "en az" ifadesi üst değerleri de kapsar.
:::

**Sınav ipucu:** Binom sorusunda önce dört koşulu kontrol edin; özellikle "iadesiz çekiliş" bağımsızlığı bozar ve binom yerine hipergeometrik gerekir.

## 2. Poisson Dağılımı

Belirli bir zaman aralığında, alanda ya da hacimde **nadir ve bağımsız** olarak gerçekleşen olayların sayısını modeller: saatte gelen çağrı sayısı, sayfa başına baskı hatası, metrekarede kusur sayısı, günlük trafik kazası sayısı. Siméon Denis Poisson'un adını taşır (1837).

**P(X = k) = e^(−λ)·λᵏ/k!**, k = 0, 1, 2, ...
**E(X) = Var(X) = λ**, MÇF: e^(λ(eᵗ − 1))

Özellikler:
- λ, aralık uzunluğuyla **orantılı** ölçeklenir: haftada 1,5 kaza → 2 haftada λ = 3.
- Bağımsız Poisson değişkenlerinin toplamı Poisson'dur: λ'lar toplanır.
- Ortalamanın varyansa eşit olması tanımlayıcı özelliktir; varyans ortalamadan çok büyükse "aşırı yayılım" vardır ve Poisson modeli uygun olmayabilir.
- Sağa çarpıktır; λ büyüdükçe simetrikleşir ve normal dağılıma yaklaşır.

**Binomun Poisson yaklaşımı:** n büyük, p küçük olduğunda (yaygın kural: n ≥ 20 ve p ≤ 0,05) Binom(n, p) ≈ Poisson(λ = np). Nadir olaylar yasası da denir.

:::ornek Örnek 2 — λ'yı ölçekleme
Bir kavşakta haftada ortalama 1,5 kaza olmaktadır (Poisson). İki haftalık bir dönemde tam 2 kaza olma olasılığı yaklaşık kaçtır? (e⁻³ ≈ 0,0498)

A) 0,224
B) 0,149
C) 0,251
D) 0,0498
E) 0,448
---
İki haftada λ = 2·1,5 = 3. P(X = 2) = e⁻³·3²/2! = 0,0498·4,5 ≈ **0,224**. Yanıt **A**. E seçeneği 2! paydasını unutur (0,0498·9). λ'yı ölçeklemeden 1,5 ile hesaplamak da sık yapılan bir hatadır.
:::

:::ornek Örnek 3 — Poisson yaklaşımı
Bir ilacın ciddi yan etki görülme olasılığı 0,004'tür. İlacı kullanan 500 hastadan en fazla 1'inde ciddi yan etki görülme olasılığı Poisson yaklaşımıyla yaklaşık kaçtır? (e⁻² ≈ 0,135)

A) 0,135
B) 0,271
C) 0,594
D) 0,406
E) 0,865
---
λ = np = 500·0,004 = 2. P(X ≤ 1) = e⁻²(1 + 2) = 3·0,135 ≈ **0,406**. Yanıt **D**. A yalnızca P(X = 0), B yalnızca P(X = 1)'dir; C ise tümleyen olan P(X ≥ 2)'dir.
:::

**Sınav ipucu:** "Birim zamanda ortalama ... olay" ifadesi Poisson'u, "ilk ... olana kadar geçen süre" ifadesi üstel dağılımı işaret eder; ikisi aynı sürecin iki yüzüdür.

## 3. Geometrik, Negatif Binom ve Hipergeometrik Dağılımlar

### Geometrik dağılım

Bağımsız Bernoulli denemelerinde **ilk başarıya kadar** yapılan deneme sayısıdır (başarılı deneme dahil):

**P(X = k) = (1 − p)ᵏ⁻¹·p**, k = 1, 2, ...
**E(X) = 1/p, Var(X) = (1 − p)/p²**, P(X > k) = (1 − p)ᵏ

Bazı kaynaklar başarıdan önceki başarısızlık sayısını (Y = X − 1) tanım olarak alır; bu durumda E(Y) = (1 − p)/p olur, varyans değişmez. Geometrik dağılım **belleksiz olan tek kesikli dağılımdır**: P(X > s + t ∣ X > s) = P(X > t).

**Negatif binom** dağılımı r. başarıya kadar yapılan deneme sayısıdır: P(X = k) = C(k − 1, r − 1)pʳ(1 − p)ᵏ⁻ʳ, E(X) = r/p, Var(X) = r(1 − p)/p². Geometrik dağılım r = 1 özel hâlidir.

:::ornek Örnek 4 — İlk başarı
Hilesiz bir zar ilk kez 6 gelene kadar atılıyor. Zarın tam 4 kez atılması olasılığı yaklaşık kaçtır?

A) 0,0965
B) 0,1667
C) 0,3858
D) 0,0008
E) 0,4823
---
İlk üç atış 6 değil, dördüncü 6: (5/6)³·(1/6) = 125/1296 ≈ **0,0965**. Yanıt **A**. C seçeneği binom katsayısı C(4,1) = 4 ile çarpar; oysa başarının yeri sabittir (son deneme). Beklenen atış sayısı 1/p = 6'dır.
:::

### Hipergeometrik dağılım

N birimlik, K'si "başarılı" olan sonlu bir kitleden **iadesiz** n birim seçildiğinde başarılı birim sayısıdır:

**P(X = k) = C(K,k)·C(N − K, n − k)/C(N,n)**
**E(X) = n·K/N**, **Var(X) = n·(K/N)·(1 − K/N)·(N − n)/(N − 1)**

(N − n)/(N − 1) çarpanı **sonlu kitle düzeltme faktörüdür**; iadesiz seçimin belirsizliği azalttığını gösterir. Örnekleme oranı n/N küçükse (yaygın kural ≤ 0,05) faktör 1'e yaklaşır ve binom yaklaşımı kullanılabilir. Kalite kontrolde kabul örneklemesi, piyango ve kart problemleri tipik uygulamalardır.

:::ornek Örnek 5 — Kabul örneklemesi
20 parçalık bir partide 4 kusurlu parça vardır. Partiden iadesiz 3 parça seçilip incelenecek ve hiç kusurlu bulunmazsa parti kabul edilecektir. Partinin kabul edilme olasılığı yaklaşık kaçtır?

A) 0,512
B) 0,2
C) 0,6
D) 0,491
E) 0,8
---
P(X = 0) = C(4,0)·C(16,3)/C(20,3) = 560/1140 ≈ **0,491**. Yanıt **D**. A seçeneği iadeli seçim (binom) varsayımıyla 0,8³ = 0,512 bulur; kitle küçük ve n/N = 0,15 olduğundan binom yaklaşımı burada iyi değildir.
:::

:::dikkat Binom mu hipergeometrik mi?
Her iki dağılım da "n denemede başarı sayısını" sayar. Fark **iade**dedir: iadeli seçim ya da sonsuz kitle → binom (p sabit, denemeler bağımsız); iadesiz seçim ve sonlu kitle → hipergeometrik (p her çekilişte değişir). İki dağılımın ortalaması aynıdır (np), varyansları sonlu kitle düzeltmesi kadar farklıdır.
:::

**Sınav ipucu:** Kesikli dağılım sorusunda kendinize üç soru sorun: Deneme sayısı sabit mi (binom/hipergeometrik) yoksa başarıya kadar mı (geometrik/negatif binom)? İade var mı? Deneme yerine bir zaman aralığı mı var (Poisson)?

## 4. Sürekli Düzgün ve Üstel Dağılım

### Sürekli düzgün dağılım

X ~ U(a, b): aralıktaki her eşit uzunluklu alt aralık eşit olasılıklıdır.

**f(x) = 1/(b − a)**, a ≤ x ≤ b; F(x) = (x − a)/(b − a)
**E(X) = (a + b)/2, Var(X) = (b − a)²/12**

Olasılık, aralık uzunluğunun toplam uzunluğa oranıdır. Düzgün dağılım simetriktir ve basıktır (moment basıklığı 1,8). Rastgele sayı üretiminin ve benzetim (simülasyon) yöntemlerinin temelidir.

:::ornek Örnek 6 — Düzgün dağılım
Bir kargonun teslim süresi 10 ile 30 saat arasında düzgün dağılmaktadır. Teslimatın 25 saati aşma olasılığı ile teslim süresinin varyansı sırasıyla nedir?

A) 0,25 ve 33,33
B) 0,25 ve 20
C) 0,75 ve 33,33
D) 0,5 ve 400
E) 0,25 ve 100
---
P(X > 25) = (30 − 25)/(30 − 10) = 5/20 = **0,25**. Var = (30 − 10)²/12 = 400/12 ≈ **33,33**. Yanıt **A**. D seçeneği 12'ye bölmeyi unutur; E ise 4'e böler.
:::

### Üstel dağılım

Poisson sürecinde ardışık iki olay arasındaki süreyi ya da sabit bozulma hızına sahip bir parçanın ömrünü modeller. λ birim zamandaki ortalama olay sayısıdır (oran parametresi).

**f(x) = λe^(−λx)**, x ≥ 0; **F(x) = 1 − e^(−λx)**; **P(X > x) = e^(−λx)**
**E(X) = 1/λ, Var(X) = 1/λ²**, medyan = ln2/λ ≈ 0,693/λ

Özellikler:
- Ortalama ile standart sapma eşittir (DK = %100).
- Sağa çarpıktır (çarpıklık 2); medyan ortalamadan küçüktür.
- **Belleksizdir:** P(X > s + t ∣ X > s) = P(X > t). Sürekli dağılımlar içinde bu özelliğe sahip tek dağılımdır.
- Parametre bazen ortalama θ = 1/λ ile verilir: f(x) = (1/θ)e^(−x/θ). Soruda hangisinin verildiğine dikkat edin.

:::ornek Örnek 7 — Üstel dağılımda olasılık
Bir web sitesine saatte ortalama 0,5 hata bildirimi gelmektedir (Poisson süreci). Bir bildirimden sonra 1 saat içinde yeni bir bildirim gelme olasılığı yaklaşık kaçtır? (e⁻⁰·⁵ ≈ 0,607)

A) 0,607
B) 0,5
C) 0,393
D) 0,303
E) 0,865
---
Bildirimler arası süre λ = 0,5 olan üsteldir. P(T ≤ 1) = 1 − e^(−0,5) = 1 − 0,607 = **0,393**. Yanıt **C**. A seçeneği 1 saat boyunca bildirim gelmeme olasılığıdır. Aynı soru Poisson ile de çözülebilir: 1 saatte en az bir olay = 1 − P(X = 0) = 1 − e⁻⁰·⁵.
:::

:::dikkat λ mı ortalama mı?
"Ortalama ömür 200 saat" verilirse λ = 1/200'dür; P(X > 100) = e^(−100/200) = e^(−0,5). "Saatte 3 müşteri" verilirse λ = 3, ortalama bekleme 1/3 saat = 20 dakikadır. λ ile ortalamayı karıştırmak seçeneklerde mutlaka bulunan bir çeldiricidir. Ayrıca belleksizlik sorularında "şimdiye kadar çalıştığı süre" bilgisi çözümde kullanılmaz.
:::

**Sınav ipucu:** Üstel dağılımda neredeyse her soru P(X > x) = e^(−λx) formülüyle çözülür; "en fazla", "içinde" ifadeleri için 1'den çıkarın.

## 5. Normal Dağılım ve z Tablosu

### Tanım ve özellikler

X ~ N(μ, σ²): f(x) = [1/(σ√(2π))]·e^(−(x − μ)²/(2σ²)). Carl Friedrich Gauss'un hata kuramındaki çalışmaları nedeniyle Gauss dağılımı da denir; binomun limiti olarak ilk kez Abraham de Moivre (1733) tarafından elde edilmiştir.

- Çan biçimli, tek tepeli ve μ etrafında simetriktir: AO = Me = Mo.
- Çarpıklık 0, moment basıklığı 3'tür.
- Eğri altındaki toplam alan 1'dir; kuyruklar yatay eksene asimptottur.
- Dönüm noktaları μ ± σ'dadır. σ büyüdükçe eğri yayvanlaşır, tepe alçalır.
- Bağımsız normallerin doğrusal bileşimi normaldir: aX + bY ~ N(aμX + bμY, a²σX² + b²σY²).

### Standartlaştırma ve tablo kullanımı

**Z = (X − μ)/σ ~ N(0, 1).** Tablo genellikle Φ(z) = P(Z ≤ z) sol kuyruk birikimli olasılığını verir.

| İstenen | Formül |
|---|---|
| P(Z < a) | Φ(a) |
| P(Z > a) | 1 − Φ(a) |
| P(Z < −a) | 1 − Φ(a) |
| P(a < Z < b) | Φ(b) − Φ(a) |
| P(−a < Z < a) | 2Φ(a) − 1 |

Sık kullanılan değerler: Φ(1) = 0,8413; Φ(1,28) ≈ 0,90; Φ(1,645) = 0,95; Φ(1,96) = 0,975; Φ(2) = 0,9772; Φ(2,576) = 0,995; Φ(3) = 0,9987.

**Ampirik kural:** μ ± σ ≈ %68,27; μ ± 2σ ≈ %95,45; μ ± 3σ ≈ %99,73.

:::ornek Örnek 8 — Aralık olasılığı
Bir bölgede yetişkin erkeklerin boyları N(170, 36) dağılımına uymaktadır (cm). Rastgele seçilen bir erkeğin boyunun 176 ile 182 cm arasında olma olasılığı kaçtır? (Φ(1) = 0,8413; Φ(2) = 0,9772)

A) 0,8185
B) 0,1587
C) 0,3413
D) 0,1359
E) 0,0228
---
σ = √36 = 6. z₁ = (176 − 170)/6 = 1, z₂ = (182 − 170)/6 = 2. P = Φ(2) − Φ(1) = 0,9772 − 0,8413 = **0,1359**. Yanıt **D**. A seçeneği (Φ(2) − Φ(−1)) alt sınırı ortalamanın altında sanır; varyansı (36) standart sapma gibi kullanmak da sık yapılan bir hatadır.
:::

:::ornek Örnek 9 — Ters normal (persentil)
Bir kurumda performans puanları N(70, 10²) dağılımına uymaktadır. Ödül, en yüksek %10'luk dilime verilecektir. Ödül için gereken en düşük puan yaklaşık kaçtır? (Φ(1,28) ≈ 0,90)

A) 80
B) 82,8
C) 86,5
D) 72,8
E) 57,2
---
P(X > x) = 0,10 → Φ(z) = 0,90 → z ≈ 1,28. x = μ + zσ = 70 + 1,28·10 = **82,8**. Yanıt **B**. E seçeneği z'yi negatif alarak en düşük %10'luk dilimin sınırını verir (70 − 12,8).
:::

### Binomun normal yaklaşımı

np ≥ 5 ve n(1 − p) ≥ 5 (bazı kaynaklarda 10) olduğunda Binom(n, p) ≈ N(np, np(1 − p)) (De Moivre-Laplace teoremi). Kesikli bir değişkeni sürekliyle yaklaştırırken **süreklilik düzeltmesi** yapılır:

| Binom | Normal yaklaşım |
|---|---|
| P(X ≤ k) | P(Y ≤ k + 0,5) |
| P(X < k) | P(Y ≤ k − 0,5) |
| P(X ≥ k) | P(Y ≥ k − 0,5) |
| P(X = k) | P(k − 0,5 ≤ Y ≤ k + 0,5) |

:::ornek Örnek 10 — Süreklilik düzeltmesi
Bir seçimde adayın gerçek oy oranı %50'dir. 400 kişilik rastgele örneklemde adaya oy verecek kişi sayısının en fazla 185 olma olasılığı yaklaşık kaçtır? (Φ(1,45) = 0,9265; Φ(1,5) = 0,9332)

A) 0,0668
B) 0,4265
C) 0,9265
D) 0,0735
E) 0,1335
---
μ = 400·0,5 = 200, σ = √(400·0,25) = 10. P(X ≤ 185) ≈ P(Y ≤ 185,5); z = (185,5 − 200)/10 = −1,45. P = 1 − Φ(1,45) = 1 − 0,9265 = **0,0735**. Yanıt **D**. A seçeneği düzeltmesiz z = −1,5 kullanır; C ise işareti ters yorumlar.
:::

**Sınav ipucu:** Normal dağılım sorusunda önce şekil çizip istenen alanı tarayın; sonra z'yi hesaplayın. Seçeneklerde neredeyse her zaman Φ(z), 1 − Φ(z) ve Φ(z) − 0,5 birlikte bulunur.

## 6. Ki-Kare, t ve F Dağılımları

Bu üç dağılım normal anakütleden çekilen örneklemlerin istatistiklerinden türetildiği için **örnekleme dağılımları** olarak anılır; tahmin ve hipotez testlerinin temelidir.

### Ki-kare (χ²) dağılımı

Z₁, ..., Zₖ bağımsız standart normal ise **Z₁² + ... + Zₖ² ~ χ²(k)**. Yalnızca pozitif değer alır, sağa çarpıktır; serbestlik derecesi arttıkça simetrikleşir. **E = k, Var = 2k.** Bağımsız ki-karelerin toplamı ki-karedir (serbestlik dereceleri toplanır). Normal anakütlede **(n − 1)s²/σ² ~ χ²(n − 1)**. Kullanım: varyans için güven aralığı ve test, uyum iyiliği ve bağımsızlık testleri.

### Student t dağılımı

Z ~ N(0,1) ve V ~ χ²(ν) bağımsız ise **T = Z/√(V/ν) ~ t(ν)**. W. S. Gosset 1908'de "Student" takma adıyla yayımlamıştır. Sıfır etrafında simetrik, çan biçimlidir; **kuyrukları normalden kalındır**. E = 0 (ν > 1), **Var = ν/(ν − 2)** (ν > 2). ν → ∞ iken N(0,1)'e yaklaşır. σ bilinmeyen normal anakütlede (x̄ − μ)/(s/√n) ~ t(n − 1).

### F dağılımı

V₁ ~ χ²(ν₁) ve V₂ ~ χ²(ν₂) bağımsız ise **F = (V₁/ν₁)/(V₂/ν₂) ~ F(ν₁, ν₂)**. R. A. Fisher ve G. W. Snedecor'un adlarını taşır. Pozitif değerli, sağa çarpıktır. **1/F(ν₁, ν₂) ~ F(ν₂, ν₁)**; bu nedenle sol kuyruk kritik değeri F₁₋α(ν₁, ν₂) = 1/Fα(ν₂, ν₁). **t²(ν) ~ F(1, ν)**. Kullanım: iki varyansın karşılaştırılması, ANOVA, regresyonun genel anlamlılık testi.

| Dağılım | Tanım | Ortalama | Varyans |
|---|---|---|---|
| χ²(k) | ΣZᵢ² | k | 2k |
| t(ν) | Z/√(V/ν) | 0 | ν/(ν − 2) |
| F(ν₁, ν₂) | (V₁/ν₁)/(V₂/ν₂) | ν₂/(ν₂ − 2) | Karmaşık |

:::ornek Örnek 11 — Örnekleme dağılımı istatistiği
Normal dağılan bir anakütlenin varyansının σ² = 25 olduğu iddia edilmektedir. n = 16 birimlik örneklemde s² = 36 bulunmuştur. İddiayı sınamak için kullanılan istatistiğin değeri ve dağılımı nedir?

A) 21,6; χ²(15)
B) 23,04; χ²(16)
C) 1,44; F(15, 15)
D) 21,6; t(15)
E) 14,4; χ²(15)
---
Test istatistiği (n − 1)s²/σ² = 15·36/25 = **21,6**; normal anakütlede bu istatistik **χ²(15)** dağılır. Yanıt **A**. B seçeneği n'yi kullanır (16·36/25 = 23,04); serbestlik derecesi n − 1'dir. C, iki örneklem varyansı karşılaştırılırken kullanılan F oranına benzer bir hata yapar.
:::

:::ornek Örnek 12 — Öncüllü dağılım ilişkileri
Aşağıdaki ifadelerden hangileri doğrudur?
I. Serbestlik derecesi arttıkça t dağılımının kritik değerleri küçülür ve z değerlerine yaklaşır.
II. F dağılımı negatif değer alabilir.
III. Ki-kare dağılımının varyansı ortalamasının iki katıdır.

A) Yalnız I
B) Yalnız II
C) I ve II
D) I ve III
E) II ve III
---
I doğrudur: ν arttıkça kuyruklar incelir; ör. %95 iki yönlü kritik değer ν = 10'da yaklaşık 2,23, ν = ∞'da 1,96'dır. II yanlıştır: F iki pozitif ki-kare oranıdır, negatif olamaz. III doğrudur: E = k, Var = 2k. Yanıt **D**.
:::

:::dikkat t tablosu ile z tablosunu karıştırmayın
σ biliniyorsa (ya da n çok büyükse) z, σ bilinmiyor ve anakütle normalse t kullanılır. t'nin kuyrukları kalın olduğundan aynı güven düzeyi için t kritik değeri z'den büyüktür; küçük örneklemde z kullanmak güven aralığını olduğundan dar gösterir.
:::

**Sınav ipucu:** Bu üç dağılımı tanımlarıyla ezberleyin: "kareler toplamı → ki-kare; normal bölü kök ki-kare → t; ki-kare oranı → F". Öncüllü soruların çoğu bu tanımlardan ve momentlerden çıkar.

## 7. Merkezî Limit Teoremi

**Merkezî limit teoremi (MLT):** X₁, ..., Xₙ ortalaması μ, varyansı σ² (sonlu) olan herhangi bir dağılımdan bağımsız örneklem ise n büyüdükçe

- x̄ ≈ N(μ, σ²/n), yani (x̄ − μ)/(σ/√n) ≈ N(0, 1)
- ΣXᵢ ≈ N(nμ, nσ²)

Uygulamada n ≥ 30 genellikle yeterli sayılır; anakütle çok çarpıksa daha büyük n gerekebilir. Anakütle zaten normalse x̄ her n için tam normaldir. **Standart hata** σ/√n'dir; örneklem büyüklüğü 4 katına çıkarsa yarıya iner. Sonlu kitleden iadesiz örneklemede standart hata √((N − n)/(N − 1)) çarpanıyla düzeltilir.

MLT, normal dağılımın istatistikte merkezî rol oynamasının nedenidir: binomun ve Poisson'un normal yaklaşımı, büyük örneklem güven aralıkları ve testler bu teoreme dayanır. **Büyük sayılar yasası** ise x̄'ın μ'ye yakınsadığını söyler; MLT bu yakınsamanın dağılımını (hız ve biçim) verir.

:::ornek Örnek 13 — Örneklem ortalamasının olasılığı
Bir fabrikada ürünlerin ağırlığı ortalaması 200 g, standart sapması 40 g olan (biçimi bilinmeyen) bir dağılıma uymaktadır. 64 ürünlük bir örneklemin ortalamasının 190 g ile 210 g arasında olma olasılığı yaklaşık kaçtır? (Φ(2) = 0,9772; Φ(0,25) = 0,5987)

A) 0,1974
B) 0,6826
C) 0,9544
D) 0,4772
E) 0,9772
---
n = 64 ≥ 30 olduğundan MLT uygulanır. Standart hata 40/√64 = 5. z = ±10/5 = ±2. P = 2Φ(2) − 1 = 2·0,9772 − 1 = **0,9544**. Yanıt **C**. A seçeneği standart hata yerine σ = 40'ı kullanır (z = ±0,25). D yalnızca bir yarıyı alır.
:::

:::ornek Örnek 14 — Senaryodan dağılım seçimi
Aşağıdaki eşleştirmelerden hangisi doğrudur?

A) Bir bankaya iki müşteri arasında geçen süre – Poisson
B) Bir öğrencinin 20 soruluk testte rastgele işaretlemeyle doğru sayısı – Hipergeometrik
C) 50 kişilik bir sınıftan iadesiz seçilen 5 kişide gözlüklü sayısı – Binom
D) Bir metrekare kumaştaki dokuma hatası sayısı – Poisson
E) Bir avcının ilk isabetine kadar yaptığı atış sayısı – Üstel
---
Birim alanda nadir olayların sayısı **Poisson**'dur (D doğru). İki olay arasındaki süre üsteldir (A yanlış). Sabit p'li bağımsız sorularda doğru sayısı binomdur (B yanlış). Küçük kitleden iadesiz seçim hipergeometriktir (C yanlış). İlk başarıya kadar deneme sayısı kesiklidir ve geometriktir; üstel onun sürekli karşılığıdır (E yanlış). Yanıt **D**.
:::

**Sınav ipucu:** MLT sorusunda paydaya σ değil σ/√n yazıldığını kontrol edin; toplam istendiğinde ise standart sapma √n·σ olur. Seçeneklerde bu iki hata neredeyse her zaman bulunur.

## 8. Özet Tablo

| Dağılım | Ortalama | Varyans |
|---|---|---|
| Bernoulli(p) | p | p(1 − p) |
| Binom(n, p) | np | np(1 − p) |
| Poisson(λ) | λ | λ |
| Geometrik(p) | 1/p | (1 − p)/p² |
| Negatif binom(r, p) | r/p | r(1 − p)/p² |
| Hipergeometrik | nK/N | np(1 − p)(N − n)/(N − 1) |
| Düzgün(a, b) | (a + b)/2 | (b − a)²/12 |
| Üstel(λ) | 1/λ | 1/λ² |
| Normal(μ, σ²) | μ | σ² |
| χ²(k) | k | 2k |
| t(ν) | 0 | ν/(ν − 2) |
| x̄ (MLT) | μ | σ²/n |

:::akilda Akılda kalsın
- Poisson'da ortalama = varyans; λ zamanla ölçeklenir.
- İade yoksa hipergeometrik; ilk başarıya kadar geometrik.
- Belleksiz dağılımlar: kesiklide geometrik, süreklide üstel.
- Normalde önce z, sonra tablo; şekil çizmeyi unutmayın.
- Binomdan normale geçerken ±0,5 süreklilik düzeltmesi.
- Kareler toplamı ki-kare, normal/√(ki-kare/ν) t, ki-kare oranı F.
- Standart hata σ/√n; dört kat örneklem, yarı hata.
:::

**Sınav ipucu:** Özet tablodaki ortalama-varyans çiftleri doğrudan soru olarak gelir; özellikle binom ile Poisson'un, geometrik ile üstelin karıştırılmasına dayalı çeldiricilere dikkat edin.

## 9. Sınava hazırlık: soru tipleri ve stratejiler

- **Senaryodan dağılım seçimi:** Kısa durumlar verilir, uygun dağılım sorulur. Strateji: sabit deneme sayısı, iade, zaman aralığı ve "ilk başarı" anahtar sözcüklerini arayın.
- **Binom ve hipergeometrik olasılık:** "Tam", "en az", "en fazla" kalıpları. Strateji: "en az bir" için tümleyen; iadesizlikte kombinasyon oranı.
- **Poisson hesapları:** λ'yı ölçekleme, Poisson yaklaşımı, Poisson toplamı. Strateji: önce λ'yı istenen aralığa uyarlayın; e değerleri soruda verilir.
- **Üstel ve belleksizlik:** Ömür, bekleme süresi. Strateji: P(X > x) = e^(−λx); koşullu sorularda geçmiş süreyi yok sayın.
- **Normal olasılık ve persentil:** Strateji: şekil çizin, z hesaplayın, tablo değerini doğru kuyruğa uygulayın; ters problemde x = μ + zσ.
- **Normal yaklaşım:** Strateji: μ = np, σ = √(np(1 − p)) ve süreklilik düzeltmesi.
- **Örnekleme dağılımları (χ², t, F):** Tanım, moment ve ilişki öncülleri. Strateji: üç tanımı ve 1/F, t² = F ilişkilerini ezberleyin.
- **MLT:** Ortalama ya da toplam için olasılık. Strateji: standart hatayı (σ/√n ya da √n·σ) doğru seçin.

**Sınav ipucu:** Dağılım sorularında seçenekler genellikle aynı formülün küçük hatalarla uygulanmasından üretilir (k! unutmak, λ'yı ölçeklememek, varyansı standart sapma sanmak, süreklilik düzeltmesini atlamak); çözdükten sonra bu dört hatayı hızla kontrol edin.

:::dayanak Kaynak ve dayanak
- ÖSYM KPSS A Grubu İstatistik testi (40 soru) kapsamı; osym.gov.tr bu ortamdan erişilemedi, konu kapsamı hazırlık kaynakları ve ÖSYM'nin yayımladığı geçmiş yıl KPSS İstatistik testlerinin konu dağılımından ikincil olarak doğrulandı.
- A. de Moivre (1733) ve P.-S. Laplace: binomun normal yaklaşımı; C. F. Gauss: normal dağılım ve hata kuramı.
- S. D. Poisson (1837): Poisson dağılımı.
- W. S. Gosset ("Student"), "The Probable Error of a Mean", Biometrika (1908): t dağılımı.
- K. Pearson (1900): ki-kare; R. A. Fisher ve G. W. Snedecor: F dağılımı.
- Lisans düzeyi olasılık ve matematiksel istatistik ders kitaplarındaki standart tanımlar. Yaklaşım koşulları (n ≥ 30, np ≥ 5 vb.) kaynaklara göre küçük farklılıklar gösterir.
- Φ değerleri betikle hesaplanmıştır; tüm sayısal örnekler özgündür ve betikle doğrulanmıştır.
:::
