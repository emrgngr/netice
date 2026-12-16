:::bilgi Bu konuda neler öğreneceksiniz?
- Parametre, istatistik, tahmin edici ve tahmin kavramlarının ayrımı
- Örnek ortalaması, örnek oranı ve örnek varyansının örnekleme dağılımları; merkezî limit teoremi; χ², t ve F dağılımları
- Tahmin edicilerin özellikleri: yansızlık, hata kareler ortalaması, etkinlik, tutarlılık ve yeterlilik
- Nokta tahmin yöntemleri: momentler yöntemi ve en çok olabilirlik (EÇO) yöntemi
- Fisher bilgisi, Cramér-Rao alt sınırı, Rao-Blackwell ve Lehmann-Scheffé teoremleri
- Ortalama, oran, varyans ve iki ortalama farkı için güven aralıkları; gerekli örneklem büyüklüğü
:::

KPSS A Grubu İstatistik testinde tahmin konusu iki yönlü sorulur. Bir yanda tahmin edicilerin özelliklerini ve yöntemlerini yoklayan kavram soruları (hangi tahmin edici yansızdır, hangisi yeterlidir, EÇO nedir), öte yanda güven aralığı, standart hata, örneklem büyüklüğü ve olabilirlik tahmini hesaplatan işlem soruları yer alır. Bu anlatımda her alt başlık kısa ve kesin tanımlarla, ardından sınav tarzında çözümlü örneklerle işlenmiştir. Kritik tablo değerleri her örnekte verilmiştir; sınavda da genellikle soru içinde verilir.

## 1. Temel Kavramlar: Parametre, İstatistik ve Tahmin

### Anakütle ve örneklem

**Anakütle (kitle, popülasyon)**, incelenen birimlerin tamamıdır; **örneklem** ise anakütleden belirli bir yöntemle seçilen alt kümedir. İstatistiksel çıkarsamanın amacı, örneklemden elde edilen bilgiyle anakütle hakkında genelleme yapmaktır. Bu genelleme iki biçimde olur: **tahmin** (parametrenin değerini kestirme) ve **hipotez testi** (parametre hakkındaki bir iddiayı sınama). Bu konu birincisini, bir sonraki konu ikincisini işler.

### Parametre ve istatistik

| Kavram | Tanım | Simgeler |
|---|---|---|
| Parametre | Anakütleyi betimleyen sabit, genellikle bilinmeyen değer | μ, σ², p, θ |
| İstatistik | Örneklemden hesaplanan, örnekten örneğe değişen rastlantı değişkeni | X̄, S², p̂ |
| Tahmin edici | Parametreyi tahmin etmekte kullanılan istatistik (kural) | θ̂ |
| Tahmin | Tahmin edicinin belirli bir örneklemdeki sayısal değeri | θ̂ = 12,4 |

Tahmin edici bir **fonksiyondur** (ör. "gözlemleri topla, n'e böl"); tahmin ise bu fonksiyonun bir veri setine uygulanmasıyla bulunan **sayıdır**. Tahmin edicinin özellikleri (yansızlık, varyans) örnekleme dağılımı üzerinden tanımlanır; tek bir tahmin için "yansız" denmez.

### Nokta ve aralık tahmini

**Nokta tahmini** parametre için tek bir değer verir (ör. μ̂ = X̄ = 72). **Aralık tahmini** ise belirli bir güven düzeyiyle parametreyi kapsaması beklenen bir aralık verir (ör. %95 güvenle 68,08 ile 75,92 arası). Nokta tahmini ne kadar iyi olursa olsun neredeyse kesinlikle parametreye tam eşit değildir; aralık tahmini bu belirsizliği ölçülü biçimde ifade eder.

**Sınav ipucu:** "Hangisi parametredir?" sorusunda anahtar kelime "tüm", "bütün", "anakütle"dir; "seçilen", "örneklemdeki", "ankete katılan" ifadeleri istatistiği gösterir.

## 2. Örnekleme Dağılımları

### Örnek ortalamasının dağılımı

Bir istatistiğin tüm olası örneklemler üzerindeki olasılık dağılımına **örnekleme dağılımı**, bu dağılımın standart sapmasına **standart hata** denir. Ortalaması μ, varyansı σ² olan bir anakütleden alınan n birimlik rastgele örneklemde:

- E(X̄) = μ
- Var(X̄) = σ²/n, standart hata σ(X̄) = σ/√n
- İadesiz seçimde ve n/N > 0,05 ise: σ(X̄) = (σ/√n)·√[(N − n)/(N − 1)] (sonlu anakütle düzeltmesi)

Anakütle normal ise X̄ her n için tam olarak normaldir. Anakütle normal değilse **merkezî limit teoremi (MLT)** devreye girer: n yeterince büyük olduğunda (uygulamada çoğunlukla n ≥ 30) X̄ yaklaşık N(μ, σ²/n) dağılır. Standartlaştırma: Z = (X̄ − μ)/(σ/√n).

:::ornek Örnek 1 — Örnek ortalaması için olasılık
Ortalaması 200, standart sapması 40 olan bir anakütleden 64 birimlik rastgele örneklem alınıyor. Örnek ortalamasının 195 ile 210 arasında olma olasılığı yaklaşık kaçtır? (Φ(1) = 0,8413; Φ(2) = 0,9772)

A) 0,1359
B) 0,3413
C) 0,4772
D) 0,8185
E) 0,9545
---
Standart hata 40/√64 = 5'tir. z₁ = (195 − 200)/5 = −1, z₂ = (210 − 200)/5 = 2.

P(−1 < Z < 2) = Φ(2) − Φ(−1) = 0,9772 − (1 − 0,8413) = 0,9772 − 0,1587 = 0,8185.

0,4772 yalnız 0 ile 2 arasındaki alan, 0,3413 yalnız −1 ile 0 arasındaki alandır; ikisinin toplamı cevaptır. Standart hata yerine σ = 40 kullanılsaydı z değerleri çok küçük çıkardı. **Doğru cevap: D.**
:::

### Örnek oranının dağılımı

Başarı olasılığı p olan anakütlede örnek oranı p̂ = X/n için E(p̂) = p ve Var(p̂) = p(1 − p)/n'dir. np ≥ 5 ve n(1 − p) ≥ 5 koşulları sağlanıyorsa p̂ yaklaşık normal dağılır (bazı kaynaklar 10 sınırını kullanır).

:::ornek Örnek 2 — Örnek oranı için olasılık
Bir üretim hattında kusurlu ürün oranı 0,10'dur. Rastgele seçilen 400 üründe kusurlu oranının 0,12'yi aşma olasılığı yaklaşık kaçtır? (Φ(1,33) = 0,9082)

A) 0,0918
B) 0,1836
C) 0,4082
D) 0,9082
E) 0,0500
---
Standart hata √(0,10·0,90/400) = √0,000225 = 0,015. z = (0,12 − 0,10)/0,015 ≈ 1,33.

P(p̂ > 0,12) = 1 − 0,9082 = 0,0918. 0,9082 sol kuyruğu, 0,1836 iki kuyruğu verir; soru tek yönlüdür. **Doğru cevap: A.**
:::

### χ², t ve F dağılımları

Normal anakütleden örnekleme yapıldığında üç önemli dağılım ortaya çıkar:

| Dağılım | Nasıl oluşur | Kullanım |
|---|---|---|
| χ²(k) | k bağımsız Z²'nin toplamı; (n − 1)S²/σ² ~ χ²(n − 1) | Varyans aralığı ve testi, uyum ve bağımsızlık testleri |
| t(k) | Z/√(χ²(k)/k); (X̄ − μ)/(S/√n) ~ t(n − 1) | σ bilinmezken ortalama |
| F(k₁, k₂) | (χ²₁/k₁)/(χ²₂/k₂) | İki varyans oranı, ANOVA, regresyon |

Hatırlanması gereken özellikler: χ²(k) sağa çarpıktır, ortalaması k, varyansı 2k'dir; t simetriktir, kuyrukları normalden kalındır ve k → ∞ iken N(0, 1)'e yakınsar; t(k)² = F(1, k)'dir. F dağılımı da sağa çarpıktır ve F(α; k₁, k₂) = 1/F(1 − α; k₂, k₁) ters çevirme özelliği vardır.

:::dikkat Sık yapılan hata: standart sapma ile standart hatayı karıştırmak
σ, tek tek gözlemlerin yayılımını; σ/√n ise örnek ortalamasının yayılımını ölçer. "Bir ürünün ağırlığının 510 g'ı aşma olasılığı" sorusunda σ, "36 ürünün ortalama ağırlığının 510 g'ı aşma olasılığı" sorusunda σ/√n kullanılır. Sorudaki "ortalama" kelimesini atlamak en sık işlem hatasıdır.
:::

**Sınav ipucu:** Soru "ortalamanın" ya da "oranın" olasılığını soruyorsa önce standart hatayı hesaplayıp kenara yazın; z değerini bu sayıyla bulun. Sonlu anakütle bilgisi (N) verilmişse düzeltme çarpanının istendiğini düşünün.

## 3. Tahmin Edicilerin Özellikleri

İyi bir tahmin edicinin taşıması beklenen dört klasik özellik R. A. Fisher'ın 1920'lerdeki çalışmalarına dayanır: yansızlık, etkinlik, tutarlılık ve yeterlilik.

### Yansızlık

E(θ̂) = θ ise θ̂ yansızdır. **Yan (bias)** b(θ̂) = E(θ̂) − θ'dır. Temel sonuçlar:

- X̄, μ'nün yansız tahmin edicisidir; ağırlıkları toplamı 1 olan her doğrusal bileşim (Σaᵢ Xᵢ, Σaᵢ = 1) de yansızdır.
- p̂ = X/n, p'nin yansız tahmin edicisidir.
- S² = Σ(Xᵢ − X̄)²/(n − 1) yansızdır; σ̂² = Σ(Xᵢ − X̄)²/n'nin beklenen değeri (n − 1)σ²/n olduğundan yanlıdır.
- S, σ için yanlıdır: yansızlık doğrusal olmayan dönüşümlerde korunmaz (E(S) < σ).
- **Asimptotik yansızlık:** n → ∞ iken yan sıfıra gidiyorsa tahmin edici asimptotik yansızdır (ör. σ̂²).

### Hata kareler ortalaması (HKO)

Yansız ve yanlı tahmin edicileri birlikte karşılaştırmak için HKO kullanılır:

HKO(θ̂) = E(θ̂ − θ)² = Var(θ̂) + [b(θ̂)]²

Yansız tahmin edicide HKO varyansa eşittir. HKO ölçütü, küçük bir yanın varyansta büyük bir düşüşle telafi edilebileceğini gösterir (**yan-varyans ödünleşimi**).

:::ornek Örnek 3 — HKO ile karşılaştırma
Normal anakütleden alınan n = 5 birimlik örneklemde σ²'nin iki tahmin edicisi S² (n − 1 bölenli) ve σ̂² (n bölenli) karşılaştırılıyor. Var(S²) = 2σ⁴/(n − 1) ve HKO(σ̂²) = (2n − 1)σ⁴/n² olduğuna göre aşağıdakilerden hangisi doğrudur?

A) HKO(S²) = 0,36σ⁴ olduğundan S² tercih edilir.
B) İki tahmin edicinin HKO'su eşittir.
C) HKO(σ̂²) = 0,36σ⁴ < HKO(S²) = 0,50σ⁴ olduğundan HKO ölçütüyle σ̂² tercih edilir.
D) σ̂² yanlı olduğu için HKO'su her zaman daha büyüktür.
E) HKO(S²) = 2σ⁴ olur.
---
S² yansız olduğu için HKO(S²) = Var(S²) = 2σ⁴/4 = 0,50σ⁴. HKO(σ̂²) = 9σ⁴/25 = 0,36σ⁴.

Yanlı σ̂²'nin HKO'su daha küçüktür; bu, yan-varyans ödünleşiminin klasik örneğidir. D seçeneği "yanlı = kötü" yanılgısıdır. **Doğru cevap: C.**
:::

### Etkinlik

Aynı parametrenin iki yansız tahmin edicisinden varyansı küçük olan **daha etkindir**. Göreli etkinlik:

e(θ̂₁, θ̂₂) = Var(θ̂₂)/Var(θ̂₁)

Oran 1'den büyükse θ̂₁ daha etkindir. Örneğin normal anakütlede büyük örneklemde medyanın varyansı yaklaşık πσ²/(2n) olduğundan X̄'nın medyana göre göreli etkinliği π/2 ≈ 1,57'dir; yani ortalama, medyandan daha etkindir. Tüm yansız tahmin ediciler arasında en küçük varyanslı olana **en iyi yansız** ya da **düzgün en küçük varyanslı yansız tahmin edici (UMVUE)** denir.

:::ornek Örnek 4 — En etkin doğrusal bileşim
Aynı anakütleden bağımsız olarak n₁ = 10 ve n₂ = 40 birimlik iki örneklem alınmış, ortalamaları X̄₁ ve X̄₂ bulunmuştur. μ'nün T = aX̄₁ + (1 − a)X̄₂ biçimindeki yansız tahmin edicileri arasında varyansı en küçük olanı için a kaçtır?

A) 0,5
B) 0,8
C) 0,25
D) 0,2
E) 0,1
---
Var(T) = a²σ²/10 + (1 − a)²σ²/40. a'ya göre türev alıp sıfıra eşitlersek: 2a/10 − 2(1 − a)/40 = 0 → 4a = 1 − a → a = 0,2.

Genel kural: ağırlıklar örneklem büyüklükleriyle orantılıdır, a = n₁/(n₁ + n₂) = 10/50 = 0,2. Bu, iki örneklemi birleştirip tek ortalama almakla aynıdır ve Var(T) = σ²/50 olur. 0,5 eşit ağırlık hatasıdır. **Doğru cevap: D.**
:::

### Tutarlılık

θ̂ₙ, her ε > 0 için lim P(∣θ̂ₙ − θ∣ < ε) = 1 koşulunu sağlıyorsa **tutarlıdır** (plim θ̂ₙ = θ). Yeterli bir koşul: n → ∞ iken yan → 0 ve varyans → 0 (yani HKO → 0). Tutarlılık büyük örneklem özelliğidir; yansızlıktan bağımsızdır:

- X̄ hem yansız hem tutarlıdır.
- Yalnız ilk gözlemi kullanan X₁ yansızdır ama tutarsızdır (varyansı σ², n'den bağımsız).
- σ̂² yanlıdır ama tutarlıdır.

:::ornek Örnek 5 — Öncüllü tutarlılık sorusu
μ'nün aşağıdaki tahmin edicilerinden hangileri tutarlıdır?
I. T₁ = X̄ + 1/n
II. T₂ = X₁
III. T₃ = nX̄/(n + 1)

A) Yalnız I
B) Yalnız II
C) I ve III
D) II ve III
E) I, II ve III
---
I: Yan 1/n → 0, varyans σ²/n → 0; yanlı ama tutarlıdır. II: Yansızdır ama varyansı σ² sabittir, sıfıra gitmez; tutarsızdır. III: Yan −μ/(n + 1) → 0, varyans n²σ²/[n(n + 1)²] → 0; tutarlıdır. **Doğru cevap: C.**
:::

### Yeterlilik

Bir T istatistiği, örneklemin θ hakkındaki bilgisinin tamamını taşıyorsa **yeterlidir**: T verildiğinde örneklemin koşullu dağılımı θ'ya bağlı değildir. Pratikte **Fisher-Neyman çarpanlara ayırma ölçütü** kullanılır: olabilirlik

L(θ; x) = g(T(x), θ)·h(x)

biçiminde yazılabiliyorsa T yeterlidir.

| Dağılım | Yeterli istatistik |
|---|---|
| Bernoulli(p), Binom | ΣXᵢ (toplam başarı) |
| Poisson(λ) | ΣXᵢ |
| Normal (σ² bilinir) | ΣXᵢ ya da X̄ |
| Normal (ikisi de bilinmez) | (ΣXᵢ, ΣXᵢ²) ya da (X̄, S²) |
| Uniform(0, θ) | X₍ₙ₎ = max Xᵢ |
| Üstel(λ) | ΣXᵢ |

Yeterli istatistiğin birebir fonksiyonu da yeterlidir (ΣXᵢ yeterliyse X̄ de yeterlidir).

**Rao-Blackwell teoremi:** Yansız bir tahmin ediciyi yeterli istatistiğe koşullamak (E(θ̂ ∣ T)) yansızlığı korur ve varyansı artırmaz. **Lehmann-Scheffé teoremi:** Tam ve yeterli bir istatistiğin fonksiyonu olan yansız tahmin edici tek UMVUE'dir.

:::ornek Örnek 6 — Kavram eşleştirme
Aşağıdaki eşleştirmelerden hangisi yanlıştır?

A) E(θ̂) = θ — yansızlık
B) plim θ̂ₙ = θ — tutarlılık
C) Yansızlar arasında en küçük varyans — etkinlik
D) Örneklemdeki parametre bilgisinin tamamını taşıma — yeterlilik
E) Yanın karesi ile varyansın farkı — hata kareler ortalaması
---
HKO, varyans ile yanın karesinin **toplamıdır**: HKO = Var(θ̂) + b². "Fark" ifadesi yanlıştır. Diğer dört eşleştirme tanımlara uygundur. **Doğru cevap: E.**
:::

:::dikkat Sık yapılan hata: yansızlığın dönüşümle korunduğunu sanmak
S² σ²'nin yansız tahmin edicisidir, fakat √S² = S σ'nın yansız tahmin edicisi değildir. Benzer biçimde X̄ μ için yansızken X̄², μ² için yanlıdır: E(X̄²) = μ² + σ²/n. Yansızlık yalnızca doğrusal dönüşümlerde korunur. Buna karşılık EÇO'nun değişmezlik özelliği her dönüşümde geçerlidir; iki kavramı karıştırmayın.
:::

**Sınav ipucu:** Öncüllü sorularda her tahmin edici için iki sütunlu küçük bir tablo kurun: "beklenen değer" ve "n → ∞ iken varyans". Yansızlık ilk sütundan, tutarlılık iki sütunun birlikte sıfıra gitmesinden okunur.

## 4. Nokta Tahmin Yöntemleri

### Momentler yöntemi

Karl Pearson'ın önerdiği yöntemde anakütlenin ilk k momenti (k bilinmeyen parametre sayısı) örnek momentlerine eşitlenir:

E(X) = (1/n)ΣXᵢ, E(X²) = (1/n)ΣXᵢ², …

ve elde edilen denklem sistemi parametrelere göre çözülür. Sık kullanılan sonuçlar:

- Poisson(λ): λ̃ = X̄
- Üstel (yoğunluk λe^(−λx)): λ̃ = 1/X̄
- Uniform(0, θ): θ̃ = 2X̄
- Normal(μ, σ²): μ̃ = X̄, σ̃² = (1/n)Σ(Xᵢ − X̄)²

Yöntem kolaydır ve tahminler genellikle tutarlıdır; ancak etkin olmayabilir ve Uniform örneğinde olduğu gibi gözlenen en büyük değerden küçük, anlamsız tahmin üretebilir.

:::ornek Örnek 7 — İki parametreli momentler yöntemi
Normal(μ, σ²) dağılımından alınan örneklem 3, 5, 7, 9 değerlerinden oluşuyor. Momentler yöntemiyle μ ve σ² tahminleri sırasıyla nedir?

A) 6 ve 5
B) 6 ve 6,67
C) 6 ve 20
D) 5 ve 5
E) 6 ve 2,24
---
Birinci moment: μ̃ = X̄ = 24/4 = 6. İkinci moment: E(X²) = σ² + μ² ve (1/n)ΣXᵢ² = (9 + 25 + 49 + 81)/4 = 41. σ̃² = 41 − 36 = 5.

Aynı sonuç (1/n)Σ(Xᵢ − X̄)² = (9 + 1 + 1 + 9)/4 = 5 ile de bulunur. 6,67, n − 1'e bölünen S²'dir; momentler yöntemi n'e böler. 20 kareler toplamı, 2,24 ise √5'tir. **Doğru cevap: A.**
:::

### En çok olabilirlik (EÇO) yöntemi

R. A. Fisher'ın 1922'de sistemleştirdiği yöntemde, gözlenen verinin olasılığını (olabilirliğini) en büyük yapan parametre değeri seçilir:

L(θ) = Π f(xᵢ; θ), ln L(θ) = Σ ln f(xᵢ; θ)

Adımlar: (1) olabilirliği yaz, (2) logaritmasını al, (3) θ'ya göre türevini sıfıra eşitle, (4) ikinci türevle en büyük olduğunu kontrol et. Destek kümesi parametreye bağlıysa (Uniform(0, θ) gibi) türev yöntemi çalışmaz; L(θ) doğrudan incelenir.

| Dağılım | EÇO | Not |
|---|---|---|
| Bernoulli(p) | p̂ = X̄ = X/n | Yansız |
| Poisson(λ) | λ̂ = X̄ | Yansız ve etkin |
| Üstel(λ) | λ̂ = 1/X̄ | Yanlı |
| Normal μ | μ̂ = X̄ | Yansız |
| Normal σ² | σ̂² = Σ(Xᵢ − X̄)²/n | Yanlı, tutarlı |
| Uniform(0, θ) | θ̂ = X₍ₙ₎ | Yanlı; yansız hâli (n + 1)X₍ₙ₎/n |

EÇO'nun özellikleri: (1) **Değişmezlik:** θ̂ EÇO ise g(θ)'nın EÇO'su g(θ̂)'dır. (2) Düzenlilik koşullarında **tutarlı**, (3) **asimptotik normal**, (4) **asimptotik etkindir** (varyansı Cramér-Rao sınırına yaklaşır). (5) Yeterli istatistik varsa EÇO onun fonksiyonudur. Küçük örneklemde **yansızlık garanti değildir**.

:::ornek Örnek 8 — EÇO ve değişmezlik
Bir fabrikadan rastgele seçilen 100 parçanın 7'si kusurludur. Kusurlu olma olasılığı p için p/(1 − p) "bahis oranının" en çok olabilirlik tahmini yaklaşık kaçtır?

A) 0,070
B) 0,075
C) 0,930
D) 0,700
E) 13,3
---
Bernoulli örnekleminde p̂ = 7/100 = 0,07'dir. Değişmezlik özelliğine göre p/(1 − p)'nin EÇO'su p̂/(1 − p̂) = 0,07/0,93 ≈ 0,075 bulunur.

0,070 yalnız p̂'dır. 13,3 ise oranı ters kurmaktır (0,93/0,07). **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata: Uniform(0, θ)'da türevi sıfıra eşitlemek
L(θ) = θ^(−n) fonksiyonunun türevi −nθ^(−n−1) hiçbir zaman sıfır olmaz. Olabilirlik θ ≥ max xᵢ koşulunda tanımlıdır ve θ küçüldükçe büyür; bu yüzden en büyük değeri sınırda, θ̂ = X₍ₙ₎'de alır. Momentler yönteminin 2X̄ sonucu ile EÇO'nun X₍ₙ₎ sonucunu karıştırmak çok sık yapılan bir hatadır.
:::

**Sınav ipucu:** EÇO sorularında dağılımı tanıyıp tablodaki sonucu doğrudan kullanın; türev almak zaman kaybıdır. "Bir fonksiyonun EÇO'su" soruluyorsa değişmezlik özelliğini uygulayın: önce parametreyi tahmin edin, sonra fonksiyona yerleştirin.

## 5. Fisher Bilgisi ve Cramér-Rao Alt Sınırı

Tek bir gözlemin θ hakkında taşıdığı **Fisher bilgisi**:

I(θ) = E[(∂ ln f(X; θ)/∂θ)²] = −E[∂² ln f(X; θ)/∂θ²]

n bağımsız gözlemin bilgisi n·I(θ)'dır. **Cramér-Rao eşitsizliği** (H. Cramér 1946, C. R. Rao 1945): düzenlilik koşulları altında θ'nın her yansız tahmin edicisi için

Var(θ̂) ≥ 1/[n·I(θ)]

dir. Bu sınıra ulaşan yansız tahmin edici **etkindir** (ve UMVUE'dir). Sınır her zaman ulaşılabilir değildir; ulaşılamıyorsa UMVUE sınırın üstünde kalır. Destek kümesi θ'ya bağlı dağılımlarda (Uniform(0, θ)) düzenlilik koşulları sağlanmaz ve eşitsizlik uygulanamaz.

| Dağılım | I(θ) | Cramér-Rao sınırı | Sınıra ulaşan |
|---|---|---|---|
| Bernoulli(p) | 1/[p(1 − p)] | p(1 − p)/n | p̂ |
| Poisson(λ) | 1/λ | λ/n | X̄ |
| Normal μ (σ² bilinir) | 1/σ² | σ²/n | X̄ |

:::ornek Örnek 9 — Normal ortalama için sınır
Varyansı 36 olduğu bilinen normal bir anakütleden 9 birimlik örneklem alınıyor. μ'nün yansız tahmin edicileri için Cramér-Rao alt sınırı ve bu sınıra ulaşan tahmin edici aşağıdakilerin hangisinde birlikte verilmiştir?

A) 2; örnek medyanı
B) 4; X̄
C) 36; X₁
D) 4; örnek medyanı
E) 0,25; X̄
---
Normal dağılımda μ için I(μ) = 1/σ² = 1/36. Sınır 1/[n·I] = σ²/n = 36/9 = 4. Var(X̄) = σ²/n = 4 olduğundan X̄ sınıra ulaşır ve etkindir.

2, standart hatadır (√4). Medyanın varyansı büyük örneklemde yaklaşık πσ²/(2n) olup sınırın üstündedir. 0,25 = 9/36 oranı ters kurmaktır. **Doğru cevap: B.**
:::

**Sınav ipucu:** Cramér-Rao sorularında üç dağılımın sınırını ezberleyin: p(1 − p)/n, λ/n, σ²/n. Bunlar sırasıyla p̂, X̄ ve X̄'nın varyansına eşittir; "sınıra ulaşan tahmin edici hangisidir" sorusunun cevabı neredeyse her zaman örnek ortalaması ya da oranıdır.

## 6. Güven Aralıkları

### Genel mantık

(1 − α) güven düzeyli bir aralık, tekrarlanan örneklemelerde parametreyi (1 − α) oranında kapsayan bir yöntemle kurulur (J. Neyman, 1937). Genel biçim:

Nokta tahmini ± (kritik değer) × (standart hata)

Kritik değer × standart hata çarpımına **hata payı (E)** denir. Aralık genişliği 2E'dir.

| Güven düzeyi | α | z(α/2) |
|---|---|---|
| %90 | 0,10 | 1,645 |
| %95 | 0,05 | 1,96 |
| %99 | 0,01 | 2,576 |

### Anakütle ortalaması

- σ biliniyor (ya da n büyük): X̄ ± z(α/2)·σ/√n
- σ bilinmiyor, anakütle normal, n küçük: X̄ ± t(α/2; n − 1)·S/√n
- σ bilinmiyor, n büyük: MLT ile X̄ ± z(α/2)·S/√n kabul edilebilir

:::ornek Örnek 10 — %99 güven aralığı
Standart sapması 20 olan bir anakütleden 64 birimlik örneklem alınmış ve ortalama 150 bulunmuştur. μ için %99 güven aralığı aşağıdakilerden hangisidir? (z(0,005) = 2,576)

A) (145,10; 154,90)
B) (148,71; 151,29)
C) (143,56; 156,44)
D) (98,48; 201,52)
E) (145,89; 154,11)
---
Standart hata 20/√64 = 2,5. Hata payı 2,576·2,5 = 6,44. Aralık 150 ± 6,44 = (143,56; 156,44).

A seçeneği %95 (1,96·2,5 = 4,9), E seçeneği %90 (1,645·2,5 ≈ 4,11) aralığıdır; güven düzeyi arttıkça aralığın genişlediğine dikkat edin. **Doğru cevap: C.**
:::

:::ornek Örnek 11 — Küçük örneklem, σ bilinmiyor
Normal dağılımlı bir anakütleden alınan 9 gözlemin ortalaması 12, standart sapması 3'tür. μ için %95 güven aralığı nedir? (t(0,025; 8) = 2,306; t(0,025; 9) = 2,262; z(0,025) = 1,96)

A) (10,04; 13,96)
B) (9,694; 14,306)
C) (9,738; 14,262)
D) (5,082; 18,918)
E) (11,23; 12,77)
---
σ bilinmiyor ve n = 9 küçük olduğundan t kullanılır; serbestlik derecesi n − 1 = 8. Standart hata 3/√9 = 1. Aralık 12 ± 2,306·1 = (9,694; 14,306).

C seçeneği serbestlik derecesini 9 almaktır; A seçeneği z kullanmaktır. D, standart hatayı √n'e bölmeden 3 almaktır. **Doğru cevap: B.**
:::

### Anakütle oranı

Büyük örneklemde: p̂ ± z(α/2)·√[p̂(1 − p̂)/n]. Aralık kurulurken standart hata **gözlenen oranla** (p̂), örneklem büyüklüğü planlanırken ise **varsayılan ya da tutucu oranla** (p = 0,5) hesaplanır.

:::ornek Örnek 12 — %90 oran aralığı
Bir ilçede rastgele seçilen 250 haneden 50'sinde kombi yoktur. Kombisi olmayan hanelerin oranı için %90 güven aralığı yaklaşık aşağıdakilerden hangisidir? (z(0,05) = 1,645)

A) (0,150; 0,250)
B) (0,175; 0,225)
C) (0,148; 0,252)
D) (0,158; 0,242)
E) (0,135; 0,265)
---
p̂ = 50/250 = 0,20. Standart hata √(0,2·0,8/250) = √0,00064 ≈ 0,0253. Hata payı 1,645·0,0253 ≈ 0,0416. Aralık (0,158; 0,242).

A seçeneği %95 düzeyine (1,96·0,0253 ≈ 0,0496) karşılık gelir. **Doğru cevap: D.**
:::

### Anakütle varyansı

Normal anakütlede (n − 1)S²/σ² ~ χ²(n − 1) olduğundan σ² için aralık:

[(n − 1)S²/χ²(α/2; n − 1) , (n − 1)S²/χ²(1 − α/2; n − 1)]

Burada χ²(α/2) sağ kuyruğu α/2 olan **büyük** değerdir ve alt sınırı verir. Standart sapma aralığı, uçların karekökü alınarak bulunur. Varyans aralığı **simetrik değildir**.

:::ornek Örnek 13 — Varyans aralığı
Normal dağılımlı bir anakütleden alınan 21 birimlik örneklemde S² = 50 bulunmuştur. σ² için %95 güven aralığı yaklaşık nedir? (Sağ kuyruk alanlarıyla χ²(0,025; 20) = 34,170; χ²(0,975; 20) = 9,591)

A) (30,73; 109,48)
B) (1,46; 5,21)
C) (40,00; 60,00)
D) (29,27; 104,27)
E) (104,27; 29,27)
---
(n − 1)S² = 20·50 = 1000. Alt sınır 1000/34,170 ≈ 29,27; üst sınır 1000/9,591 ≈ 104,27.

A seçeneği payda n·S² = 1050 kullanmaktır. E sınırları ters yazar: büyük χ² değeri alt sınırı verir. Aralığın S² = 50'ye göre sağa uzun olduğuna dikkat edin. **Doğru cevap: D.**
:::

### İki ortalama farkı

- Varyanslar biliniyor: (X̄₁ − X̄₂) ± z·√(σ₁²/n₁ + σ₂²/n₂)
- Varyanslar bilinmiyor ama eşit kabul ediliyor: (X̄₁ − X̄₂) ± t(α/2; n₁ + n₂ − 2)·Sp·√(1/n₁ + 1/n₂), burada Sp² = [(n₁ − 1)S₁² + (n₂ − 1)S₂²]/(n₁ + n₂ − 2)
- Aralık 0'ı içermiyorsa iki ortalama, karşılık gelen anlamlılık düzeyinde farklıdır.

:::ornek Örnek 14 — Havuzlanmış varyansla aralık
İki yöntemle eğitilen 8'er kişilik gruplarda sınav ortalamaları 30 ve 25, havuzlanmış varyans Sp² = 16'dır. μ₁ − μ₂ için %95 güven aralığı nedir ve yorumu ne olur? (t(0,025; 14) = 2,145)

A) (0,71; 9,29); fark anlamlıdır
B) (−0,71; 10,71); fark anlamsızdır
C) (2,86; 7,14); fark anlamlıdır
D) (−3,58; 13,58); fark anlamsızdır
E) (0,71; 9,29); fark anlamsızdır
---
Standart hata Sp·√(1/8 + 1/8) = 4·0,5 = 2. Hata payı 2,145·2 = 4,29. Aralık 5 ± 4,29 = (0,71; 9,29).

Aralık 0'ı içermediğinden %5 düzeyinde iki yöntemin ortalamaları arasındaki fark anlamlıdır. E seçeneği doğru aralığı yanlış yorumlar. **Doğru cevap: A.**
:::

### Gerekli örneklem büyüklüğü

- Ortalama: n = (z·σ/E)²
- Oran: n = z²·p(1 − p)/E²; ön bilgi yoksa p = 0,5 (p(1 − p) en büyük, 0,25)
- Sonuç **her zaman yukarı** yuvarlanır.
- Hata payını yarıya indirmek için örneklem dört katına çıkarılmalıdır.

:::ornek Örnek 15 — Ön bilgili oran için örneklem
Önceki bir araştırmada oranın yaklaşık 0,20 olduğu biliniyor. Oranı %95 güvenle ±0,03 hata payıyla tahmin etmek için gereken en küçük örneklem büyüklüğü kaçtır? (z(0,025) = 1,96)

A) 682
B) 1068
C) 683
D) 427
E) 21
---
n = 1,96²·0,2·0,8/0,03² = 3,8416·0,16/0,0009 ≈ 682,95; yukarı yuvarlanarak 683.

682 aşağı yuvarlama hatasıdır. 1068, ön bilgiyi kullanmayıp p = 0,5 almaktır; ön bilgi varken gereksiz büyük örneklem demektir. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata: güven aralığını olasılık cümlesiyle yorumlamak
"μ'nün (68; 76) aralığında olma olasılığı 0,95'tir" yorumu frekansçı yaklaşımda yanlıştır; μ sabittir, hesaplanmış aralık onu ya kapsar ya kapsamaz. Doğrusu: "Bu yöntemle kurulan aralıkların uzun dönemde %95'i μ'yü kapsar." Ayrıca güven aralığı tek tek gözlemlerin değil, parametrenin aralığıdır.
:::

**Sınav ipucu:** Aralık sorularında şıklar çoğu zaman yanlış kritik değerle (z yerine t, yanlış serbestlik derecesi, yanlış güven düzeyi) kurulmuş aralıklardan oluşur. Önce aralığın merkezini (nokta tahmini) kontrol edin, sonra hata payını hesaplayın; yalnızca hata payı doğru olan şık kalır.

## 7. Özet Tablo

| Konu | Formül / kural | Sınavdaki tuzak |
|---|---|---|
| Standart hata | σ/√n; iadesizde √[(N − n)/(N − 1)] | σ ile karıştırmak |
| Oranın dağılımı | E(p̂) = p, Var = p(1 − p)/n | np ≥ 5 koşulunu unutmak |
| S² | n − 1 bölenli, yansız | S'nin de yansız sanılması |
| HKO | Var + yan² | Yanı karesiz eklemek |
| Tutarlılık | Yan → 0, Var → 0 | X₁'in tutarlı sanılması |
| Yeterlilik | Çarpanlara ayırma | Uniform'da X₍ₙ₎ |
| Momentler | Örnek momenti = anakütle momenti | Uniform'da 2X̄ |
| EÇO | ln L türevi = 0; değişmezlik | Küçük n'de yansız sanmak |
| Cramér-Rao | Var ≥ 1/[n·I(θ)] | Sınırın n ile arttığını sanmak |
| μ aralığı | z (σ bilinir) / t(n − 1) | Serbestlik derecesi n − 1 |
| σ² aralığı | (n − 1)S²/χ² | Uçları ters yazmak |
| Örneklem | n = (zσ/E)², z²p(1 − p)/E² | Aşağı yuvarlamak |

:::akilda Akılda kalsın
Tahmin edici bir kural, tahmin bir sayıdır. **Yansız** E(θ̂) = θ; **etkin** yansızlar arasında en küçük varyans; **tutarlı** n büyüdükçe θ'ya yaklaşır; **yeterli** bilginin tamamını taşır. HKO = Var + yan². Momentler yönteminde momentleri eşitle; EÇO'da olabilirliği en büyük yap; Uniform(0, θ)'da EÇO en büyük gözlemdir. Cramér-Rao sınırı p(1 − p)/n, λ/n, σ²/n. Güven aralığı = tahmin ± kritik değer × standart hata; örneklem büyüklüğü her zaman yukarı yuvarlanır.
:::

**Sınav ipucu:** Tablodaki "tuzak" sütunu, geçmiş sınavlardaki çeldiricilerin büyük kısmını kapsar; sınav öncesi bu sütunu tekrar etmek işlem hatalarını azaltır.

## 8. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Standart hata ve olasılık:** X̄ ya da p̂'nın belirli bir aralıkta olma olasılığı; sonlu anakütle düzeltmesi.
2. **Tahmin edici özellikleri (öncüllü):** Verilen birkaç tahmin edicinin yansız/tutarlı/etkin olup olmadığı.
3. **Göreli etkinlik ve HKO:** Varyans ve yan hesaplayıp karşılaştırma.
4. **Momentler ve EÇO:** Poisson, üstel, Bernoulli, normal ve Uniform için tahmin; değişmezlik özelliği.
5. **Cramér-Rao:** Fisher bilgisi ve sınır hesabı; sınıra ulaşan tahmin edici.
6. **Güven aralığı:** Ortalama (z/t), oran, varyans, iki ortalama farkı; aralığın yorumu.
7. **Örneklem büyüklüğü ve aralık genişliği:** n, güven düzeyi ve σ değiştiğinde genişliğin değişimi.
8. **Kavram:** Parametre-istatistik ayrımı, dağılımların özellikleri, teorem-kişi eşleştirme (Fisher, Cramér-Rao, Rao-Blackwell, Lehmann-Scheffé, Neyman).

### Zaman kazandıran stratejiler

- **Kritik değer seçimi:** σ verilmişse z; yalnız S verilmiş ve n < 30 ise t(n − 1). Soruda verilen tablo değerlerinden hangisinin kullanılması gerektiği çoğu zaman bu ayrımla belirlenir.
- **Varyans hesabı:** Var(aX + bY) = a²Var(X) + b²Var(Y) (bağımsız). Katsayıların karesini almayı unutmayın.
- **Yuvarlama:** Örneklem büyüklüğünde tam sayı çıkmıyorsa bir üst tam sayı.
- **Sağlama:** Güven aralığının orta noktası nokta tahminine eşit olmalıdır (varyans aralığı hariç).

### Çalışma önerisi

- Her dağılım için EÇO ve momentler yöntemi tahminlerini tek tabloda toplayın ve iki kez kendiniz türetin.
- Güven aralığı formüllerini "tahmin ± kritik değer × standart hata" kalıbında tek sayfada özetleyin.
- Bu konudan sonra hipotez testlerine geçin: güven aralığı ile iki yönlü test aynı bilgiyi verir; aralık 0'ı (ya da μ₀'ı) içermiyorsa H₀ reddedilir.

**Sınav ipucu:** KPSS A İstatistik testinde 40 soruya 60 dakika düşer; standart hata ve aralık sorularını bir dakikanın altında çözecek kadar alıştırma yapmak, uzun EÇO ve öncüllü sorulara zaman bırakır.

:::dayanak Kaynak ve dayanak
Bu anlatım, KPSS A Grubu İstatistik alan testinin istatistiksel çıkarsama (örnekleme dağılımları, nokta ve aralık tahmini) kapsamı esas alınarak lisans düzeyi matematiksel istatistik literatüründeki yerleşik bilgiyle özgün olarak hazırlanmıştır: R. A. Fisher, "On the Mathematical Foundations of Theoretical Statistics" (1922); K. Pearson (1894) momentler yöntemi; C. R. Rao (1945) ve H. Cramér, *Mathematical Methods of Statistics* (1946); D. Blackwell (1947); E. L. Lehmann ve H. Scheffé (1950); J. Neyman (1937) güven aralığı kuramı; G. Casella ve R. L. Berger, *Statistical Inference*; R. V. Hogg, J. W. McKean ve A. T. Craig, *Introduction to Mathematical Statistics*. ÖSYM kılavuzu alan testlerinin alt konu dağılımını ayrıntılı ilan etmediğinden (osym.gov.tr bu çalışma sırasında erişilemedi) kapsam, geçmiş sınavlarda sorulan konu alanları ve ikincil kaynaklardan hareketle belirlenmiştir. Tüm örnekler özgündür; sayısal sonuçlar Python (SciPy) ile hesaplanarak doğrulanmış, kritik tablo değerleri soru içinde verilmiştir.
:::
