:::bilgi Bu konuda neler öğreneceksiniz?
- Sayma ilkeleri, permütasyon, kombinasyon, tekrarlı ve dairesel düzenlemeler
- Çubuk-yıldız yöntemi, binom teoremi, içerme-dışarma ilkesi, dağınık permütasyon, güvercin yuvası ilkesi
- Olasılık aksiyomları, koşullu olasılık, bağımsızlık, toplam olasılık ve Bayes teoremi
- Kesikli ve sürekli rastgele değişkenler; beklenen değer, varyans ve özellikleri
- Binom, Poisson, geometrik, düzgün ve normal dağılımlar
- Betimsel istatistik: merkezî eğilim ve yayılım ölçüleri, çarpıklık, çeyrekler, korelasyon ve regresyon
:::

## 1. Kombinatorik: Sayma İlkeleri

Olasılık ve istatistik soruları ÖABT'de hem saf hesap hem de sınıf ortamına uyarlanmış senaryo biçiminde gelir. Bu soruların büyük kısmında asıl zorluk hesap değil, **doğru sayma modelini seçmektir**: Sıra önemli mi? Nesneler özdeş mi? Tekrar var mı? Kısıt "en az" mı, "tam" mı? Her soruya bu dört soruyla başlamak, çeldiricilerin çoğunu baştan eler.

### Temel ilkeler ve formüller

**Toplama ilkesi:** Ayrık durumların sayıları toplanır. **Çarpma ilkesi:** Ardışık ve bağımsız seçimlerin sayıları çarpılır.

| Durum | Sayı |
|---|---|
| n farklı nesnenin sıralanışı | n! |
| n nesneden r'li sıralı seçim (permütasyon) | P(n, r) = n!/(n − r)! |
| n nesneden r'li sırasız seçim (kombinasyon) | C(n, r) = n!/(r!(n − r)!) |
| Tekrarlı nesnelerin sıralanışı | n!/(n₁!·n₂!·…·nₖ!) |
| n kişinin dairesel sıralanışı | (n − 1)! |
| Tekrarlı seçim (n türden r tane) | C(n + r − 1, r) |

Kısıtlı sıralamalarda iki temel teknik vardır: **yan yana olması gerekenleri tek blok sayıp blok içini ayrıca sıralamak** ve **yan yana olmaması gerekenleri ötekilerin arasındaki boşluklara yerleştirmek**. "En az bir" türündeki sorularda ise tümleyen (tümü − hiç olmayan) çoğu zaman en kısa yoldur.

:::ornek Örnek 1 — Bloklu permütasyon
KİTAP kelimesinin harfleri, ünlü harfler yan yana olacak biçimde kaç farklı şekilde sıralanabilir?
A) 24
B) 48
C) 72
D) 120
E) 12
---
**Cevap: B.** Ünlüler İ ve A'dır. Bunlar tek blok sayılırsa sıralanacak birimler [İA], K, T, P: 4! = 24. Blok içinde İ ve A yer değiştirebilir: 2! = 2. Toplam 24·2 = 48. A seçeneği blok içi sıralamayı unutmaktır; D ise kısıtsız 5!'tir.
:::

### Çubuk-yıldız yöntemi ve dağıtım problemleri

x₁ + x₂ + … + xₖ = n denkleminin

- negatif olmayan tam sayı çözümlerinin sayısı C(n + k − 1, k − 1),
- pozitif tam sayı çözümlerinin sayısı C(n − 1, k − 1)'dir.

Bu, n özdeş nesnenin k farklı kutuya dağıtılmasıyla aynıdır. Farklı nesnelerin farklı kutulara dağıtımında ise her nesne için k seçenek vardır: kⁿ. Boş kutu yasağı varsa içerme-dışarma uygulanır: kⁿ − C(k, 1)(k − 1)ⁿ + C(k, 2)(k − 2)ⁿ − …

| Nesneler | Kutular | Boş kutu serbest | Boş kutu yok |
|---|---|---|---|
| Özdeş | Farklı | C(n + k − 1, k − 1) | C(n − 1, k − 1) |
| Farklı | Farklı | kⁿ | İçerme-dışarma ile |

:::ornek Örnek 2 — Dağıtım
Özdeş 10 şeker, her çocuk en az bir şeker alacak biçimde 4 çocuğa kaç farklı şekilde dağıtılabilir?
A) 84
B) 286
C) 120
D) 210
E) 35
---
**Cevap: A.** Önce her çocuğa birer şeker verilir; kalan 6 şeker serbestçe dağıtılır: C(6 + 3, 3) = C(9, 3) = 84. Doğrudan formül de pozitif çözüm sayısı C(10 − 1, 4 − 1) = 84'tür. B seçeneği C(13, 3) = 286, "en az bir" koşulunu göz ardı etmektir.
:::

### Binom teoremi

(a + b)ⁿ = Σ C(n, k)·aⁿ⁻ᵏ·bᵏ (k = 0, …, n). Genel terim T(k + 1) = C(n, k)aⁿ⁻ᵏbᵏ. Katsayılar toplamı değişkenlere 1 verilerek, sabit terim ise üs sıfıra eşitlenerek bulunur. Pascal üçgeni C(n, k) = C(n − 1, k − 1) + C(n − 1, k) bağıntısına dayanır; Σ C(n, k) = 2ⁿ.

:::ornek Örnek 3 — Sabit terim
(x² + 1/x)⁶ ifadesinin açılımındaki sabit terim kaçtır?
A) 6
B) 15
C) 20
D) 1
E) 30
---
**Cevap: B.** Genel terim C(6, k)(x²)⁶⁻ᵏ(1/x)ᵏ = C(6, k)x^(12 − 3k). Sabit terim için 12 − 3k = 0 ⇒ k = 4. C(6, 4) = 15. C seçeneği C(6, 3) = 20 ile, yani üssü yanlış eşitleyip ortadaki terimi almakla elde edilir.
:::

### İçerme-dışarma, dağınık permütasyon ve güvercin yuvası

Üç küme için eleman sayıları arasında s(A ∪ B ∪ C) = s(A) + s(B) + s(C) − s(A ∩ B) − s(A ∩ C) − s(B ∩ C) + s(A ∩ B ∩ C) bağıntısı vardır. Bu ilkenin önemli bir uygulaması **dağınık permütasyondur**: n nesnenin hiçbirinin kendi yerinde olmadığı sıralanışların sayısı Dₙ = n!(1 − 1/1! + 1/2! − … + (−1)ⁿ/n!). D₁ = 0, D₂ = 1, D₃ = 2, D₄ = 9, D₅ = 44. Büyük n için Dₙ/n! ≈ 1/e.

**Güvercin yuvası ilkesi:** n + 1 nesne n kutuya yerleştirilirse bir kutuda en az iki nesne vardır. Genel biçim: kn + 1 nesne n kutuya yerleştirilirse bir kutuda en az k + 1 nesne bulunur.

:::dikkat Sık yapılan hata
"En az bir kadın olsun" türündeki sorularda "önce bir kadın seç, sonra kalanları serbestçe seç" yaklaşımı aynı grubu birden fazla sayar. Örneğin 5 kadın, 4 erkekten 3 kişi seçiminde bu yöntem 5·C(8, 2) = 140 verir; doğru sonuç C(9, 3) − C(4, 3) = 80'dir. "En az" içeren sayma sorularında tümleyen ya da durum ayırma kullanın.
:::

Sınav ipucu: Sayma sorusunu okurken "sıra önemli mi, nesneler özdeş mi, tekrar var mı, kısıt ne?" sorularını yanıtlayıp tablodaki doğru satırı seçin.

## 2. Olasılık

### Aksiyomlar ve temel kurallar

Örnek uzay Ω, olaylar Ω'nın alt kümeleridir. Kolmogorov aksiyomları: P(A) ≥ 0, P(Ω) = 1 ve ayrık olaylar için P(A ∪ B) = P(A) + P(B). Bunlardan şu kurallar türetilir:

- P(A') = 1 − P(A), P(∅) = 0
- P(A ∪ B) = P(A) + P(B) − P(A ∩ B)
- A ⊆ B ⇒ P(A) ≤ P(B)
- Eş olasılıklı sonlu örnek uzayda P(A) = |A|/|Ω|

### Koşullu olasılık ve bağımsızlık

P(A|B) = P(A ∩ B)/P(B) (P(B) > 0). Bu tanım çarpma kuralını verir: P(A ∩ B) = P(B)·P(A|B). A ve B **bağımsızdır** ⇔ P(A ∩ B) = P(A)·P(B) ⇔ P(A|B) = P(A).

Bağımsızlık ile ayrıklık sıkça karıştırılır: Ayrık olaylar (A ∩ B = ∅) birbirini dışlar; biri gerçekleşirse diğerinin olasılığı sıfıra iner. Bu nedenle olasılıkları sıfırdan farklı iki ayrık olay **bağımsız olamaz**.

:::ornek Örnek 4 — Tablo yorumu ile koşullu olasılık
Bir okulda 100 öğrencinin cinsiyet ve bir sınavdaki başarı durumu aşağıdaki gibidir: 60 kız öğrenciden 30'u, 40 erkek öğrenciden 10'u sınavı geçmiştir. Sınavı geçenler arasından rastgele seçilen bir öğrencinin kız olma olasılığı kaçtır?
A) 1/2
B) 3/10
C) 3/4
D) 3/5
E) 2/5
---
**Cevap: C.** Koşul "sınavı geçmiş olmak"tır; örnek uzay 30 + 10 = 40 öğrenciye daralır. Bunların 30'u kızdır: P(Kız | Geçti) = 30/40 = 3/4. A seçeneği P(Geçti | Kız) = 30/60'tır; koşul ile olayın yeri değiştirilmiştir. B seçeneği P(Kız ∩ Geçti) = 30/100'dür.
:::

### Toplam olasılık ve Bayes teoremi

B₁, …, Bₙ ayrık ve birleşimleri Ω olan olaylar ise

- **Toplam olasılık:** P(A) = Σ P(A|Bᵢ)·P(Bᵢ)
- **Bayes teoremi:** P(Bⱼ|A) = P(A|Bⱼ)·P(Bⱼ)/Σ P(A|Bᵢ)·P(Bᵢ)

Bayes sorularını ağaç diyagramıyla çözmek hata riskini azaltır: önce dalların olasılıkları çarpılır, sonra istenen dal toplam içindeki payına bölünür.

:::ornek Örnek 5 — Üretim hattında Bayes
Bir fabrikada ürünlerin %60'ını M₁, %40'ını M₂ makinesi üretmektedir. M₁'in ürettiklerinin %2'si, M₂'nin ürettiklerinin %5'i kusurludur. Rastgele seçilen kusurlu bir ürünün M₂ tarafından üretilmiş olma olasılığı kaçtır?
A) 2/5
B) 5/8
C) 1/20
D) 3/8
E) 1/2
---
**Cevap: B.** P(K) = 0,6·0,02 + 0,4·0,05 = 0,012 + 0,020 = 0,032. P(M₂|K) = 0,020/0,032 = 5/8. M₂ daha az ürün üretmesine rağmen kusur oranı yüksek olduğundan kusurlu ürünlerin çoğu M₂'den gelir. A seçeneği M₂'nin üretim payıdır (ön olasılık); D ise P(M₁|K)'dir.
:::

:::dikkat Sık yapılan hata
P(A|B) ile P(B|A) genellikle eşit değildir. "Hastaların %90'ında test pozitiftir" bilgisi P(+|H) = 0,9 demektir; "testi pozitif olanların %90'ı hastadır" anlamına gelmez. Yaygınlığı düşük hastalıklarda P(H|+) çok küçük çıkabilir. Bu karışıklık hem tıbbi hem de adli bağlamlarda bilinen bir akıl yürütme hatasıdır.
:::

Sınav ipucu: Koşullu olasılık sorusunda "biliniyor ki", "olduğuna göre", "arasından" ifadelerinin ardından gelen bilgi koşuldur; örnek uzayı bu bilgiye göre daraltın.

## 3. Rastgele Değişkenler ve Beklenen Değer

### Kesikli ve sürekli rastgele değişkenler

Kesikli X, olasılık fonksiyonu p(x) ile verilir: p(x) ≥ 0 ve Σ p(x) = 1. Sürekli X, olasılık yoğunluk fonksiyonu f(x) ile verilir: f(x) ≥ 0, ∫ f(x) dx = 1 ve P(a ≤ X ≤ b) = ∫ₐᵇ f(x) dx. Sürekli değişkende tek bir noktanın olasılığı sıfırdır; bu nedenle P(X < a) = P(X ≤ a)'dır. Birikimli dağılım fonksiyonu F(x) = P(X ≤ x) azalmayan bir fonksiyondur; sürekli durumda F' = f'dir.

### Beklenen değer ve varyans

| Kavram | Kesikli | Sürekli |
|---|---|---|
| E(X) | Σ x·p(x) | ∫ x·f(x) dx |
| E(g(X)) | Σ g(x)·p(x) | ∫ g(x)·f(x) dx |
| Var(X) | E(X²) − [E(X)]² | E(X²) − [E(X)]² |

Özellikler:

- E(aX + b) = aE(X) + b; E(X + Y) = E(X) + E(Y) (bağımsızlık gerekmez)
- Var(aX + b) = a²Var(X); standart sapma |a| ile çarpılır
- X, Y bağımsız ise E(XY) = E(X)E(Y) ve Var(X ± Y) = Var(X) + Var(Y)
- Genel durumda Var(X + Y) = Var X + Var Y + 2Kov(X, Y)

:::ornek Örnek 6 — Dönüşümün varyansı
Hilesiz bir para 3 kez atılıyor ve X yazı sayısını gösteriyor. Y = 2X + 1 için Var(Y) kaçtır?
A) 3
B) 0,75
C) 1,5
D) 4
E) 7
---
**Cevap: A.** X ~ B(3; 1/2): E(X) = 1,5, Var(X) = np(1 − p) = 3·(1/2)·(1/2) = 0,75. Var(2X + 1) = 2²·0,75 = 3. Doğrudan hesap: E(X²) = (0·1 + 1·3 + 4·3 + 9·1)/8 = 24/8 = 3; Var(X) = 3 − 2,25 = 0,75. C seçeneği a² yerine a kullanmaktır; E ise sabiti varyansa eklemektir.
:::

:::ornek Örnek 7 — Sürekli dağılım ve ortanca
X'in olasılık yoğunluk fonksiyonu 0 ≤ x ≤ 1 için f(x) = 2x, diğer değerler için 0'dır. Buna göre P(X > 1/2) ve X'in ortancası (medyanı) sırasıyla aşağıdakilerden hangisidir?
A) 3/4 ve √2/2
B) 1/2 ve 1/2
C) 1/4 ve √2/2
D) 3/4 ve 1/2
E) 3/4 ve 2/3
---
**Cevap: A.** F(x) = ∫₀ˣ 2t dt = x². P(X > 1/2) = 1 − F(1/2) = 1 − 1/4 = 3/4. Ortanca m için F(m) = 1/2 ⇒ m² = 1/2 ⇒ m = √2/2 ≈ 0,707. E seçeneğindeki 2/3 beklenen değerdir (∫₀¹ x·2x dx = 2/3); ortanca ile beklenen değer bu asimetrik dağılımda farklıdır.
:::

Sınav ipucu: Yoğunluk fonksiyonunda bilinmeyen sabit varsa önce toplam integrali 1'e eşitleyin; bu adım atlanırsa bütün sonraki hesaplar yanlış çıkar.

## 4. Önemli Olasılık Dağılımları

| Dağılım | Olasılık (yoğunluk) | E(X) | Var(X) |
|---|---|---|---|
| Bernoulli(p) | P(1) = p, P(0) = 1 − p | p | p(1 − p) |
| Binom B(n, p) | C(n, k)pᵏ(1 − p)ⁿ⁻ᵏ | np | np(1 − p) |
| Geometrik (ilk başarıya kadar deneme) | (1 − p)ᵏ⁻¹p | 1/p | (1 − p)/p² |
| Poisson(λ) | e^(−λ)λᵏ/k! | λ | λ |
| Düzgün U(a, b) | 1/(b − a) | (a + b)/2 | (b − a)²/12 |
| Üstel(λ) | λe^(−λx), x ≥ 0 | 1/λ | 1/λ² |
| Normal N(μ, σ²) | Çan eğrisi | μ | σ² |

**Binom dağılımı**, birbirinden bağımsız, iki sonuçlu ve başarı olasılığı sabit n denemedeki başarı sayısını modeller. **Poisson dağılımı**, belirli bir zaman ya da alan aralığında nadir olayların sayısını modeller; n büyük ve p küçük iken B(n, p) ≈ Poisson(np). **Geometrik dağılım** belleksizdir: geçmiş başarısızlıklar gelecekteki bekleme süresini etkilemez.

**Normal dağılım** μ etrafında simetriktir; ortalama, ortanca ve tepe değer eşittir. z = (X − μ)/σ standartlaştırmasıyla N(0, 1)'e dönüştürülür. Ampirik kural: verilerin yaklaşık %68'i μ ± σ, %95'i μ ± 2σ, %99,7'si μ ± 3σ aralığındadır. Merkezî limit teoremine göre bağımsız ve aynı dağılımlı değişkenlerin ortalaması, n büyüdükçe yaklaşık normal dağılır.

:::ornek Örnek 8 — Binom ve tümleyen
Bir öğrencinin her soruyu doğru tahmin etme olasılığı 0,2'dir. Öğrenci birbirinden bağımsız 3 soruyu tahminle yanıtladığında en az birini doğru yanıtlama olasılığı kaçtır?
A) 0,488
B) 0,6
C) 0,512
D) 0,008
E) 0,384
---
**Cevap: A.** X ~ B(3; 0,2). P(X ≥ 1) = 1 − P(X = 0) = 1 − 0,8³ = 1 − 0,512 = 0,488. B seçeneği 3·0,2 olasılıkları toplamaktır; bu yaklaşım olaylar ayrık olmadığı için yanlıştır (beklenen değerle karıştırılmıştır). C, hiç doğru olmama olasılığıdır; E ise tam bir doğru olasılığıdır (3·0,2·0,64 = 0,384).
:::

:::ornek Örnek 9 — Normal dağılım ve z puanı
Bir sınavdaki puanlar ortalaması 70, standart sapması 8 olan normal dağılıma uymaktadır. 86 ve üzeri puan alan öğrencilerin oranı yaklaşık yüzde kaçtır?
A) %2,5
B) %5
C) %16
D) %34
E) %0,15
---
**Cevap: A.** z = (86 − 70)/8 = 2. μ ± 2σ aralığında yaklaşık %95 veri bulunur; dışarıda kalan %5 iki kuyruğa eşit bölünür. Üst kuyruk yaklaşık %2,5'tir. B seçeneği iki kuyruğun toplamıdır; C, z = 1'in üst kuyruğudur (%16); E ise z = 3'ün üst kuyruğudur.
:::

Sınav ipucu: Dağılım sorusunda önce senaryonun hangi dağılıma uyduğunu belirleyin: sabit sayıda deneme → binom; ilk başarıya kadar → geometrik; birim zamandaki olay sayısı → Poisson; ölçüm verisi → normal.

## 5. Betimsel İstatistik

### Merkezî eğilim ve yayılım ölçüleri

- **Aritmetik ortalama:** x̄ = Σxᵢ/n. Uç değerlerden çok etkilenir.
- **Ortanca (medyan):** Sıralı verinin ortasındaki değer; n çiftse ortadaki iki değerin ortalaması. Uç değerlere dirençlidir.
- **Tepe değer (mod):** En sık tekrarlanan değer; birden fazla olabilir ya da olmayabilir.
- **Açıklık:** En büyük − en küçük değer.
- **Çeyrekler açıklığı:** Q₃ − Q₁; kutu grafiğinde kutunun uzunluğudur.
- **Varyans ve standart sapma:** Kitle için σ² = Σ(xᵢ − μ)²/n; örneklem için s² = Σ(xᵢ − x̄)²/(n − 1).

Doğrusal dönüşümlerin etkisi:

| Dönüşüm | Ortalama, ortanca, tepe değer | Açıklık, standart sapma | Varyans |
|---|---|---|---|
| Her veriye c ekleme | c artar | Değişmez | Değişmez |
| Her veriyi a ile çarpma | a katına çıkar | a'nın mutlak değeri katına çıkar | a² katına çıkar |

### Dağılımın biçimi

Simetrik dağılımda ortalama ≈ ortanca ≈ tepe değer. Sağa (pozitif) çarpık dağılımda uzun kuyruk sağdadır ve genellikle ortalama > ortanca > tepe değer; sola çarpıkta sıralama terstir. Gelir dağılımı sağa çarpık dağılımın tipik örneğidir.

### Korelasyon ve regresyon

Pearson korelasyon katsayısı r = Kov(X, Y)/(s_x·s_y), −1 ≤ r ≤ 1. r'nin işareti ilişkinin yönünü, mutlak değeri doğrusal ilişkinin gücünü gösterir. r = 0 doğrusal ilişki olmadığını gösterir; doğrusal olmayan güçlü bir ilişki yine de olabilir. Korelasyon nedensellik kanıtı değildir. En küçük kareler regresyon doğrusu ŷ = a + bx'te b = r·(s_y/s_x) ve a = ȳ − b·x̄'tir; doğru her zaman (x̄, ȳ) noktasından geçer. r², y'deki değişimin x ile açıklanan oranıdır (belirlilik katsayısı).

:::ornek Örnek 10 — Çeyrekler ve kutu grafiği
3, 5, 7, 8, 9, 11, 13, 15 veri grubunun çeyrekler açıklığı, alt ve üst yarıların ortancaları alınarak hesaplandığında kaçtır?
A) 6
B) 12
C) 8,5
D) 4
E) 9
---
**Cevap: A.** Veri sayısı 8'dir; ortanca (8 + 9)/2 = 8,5. Alt yarı 3, 5, 7, 8 ⇒ Q₁ = (5 + 7)/2 = 6. Üst yarı 9, 11, 13, 15 ⇒ Q₃ = (11 + 13)/2 = 12. Çeyrekler açıklığı Q₃ − Q₁ = 6. B seçeneği açıklıktır (15 − 3); C ortancadır. Çeyreklerin hesaplanmasında farklı yöntemler (doğrusal ara değerleme gibi) küçük farklı sonuçlar verebilir; sınavda soruda belirtilen yöntem esas alınır.
:::

:::dikkat Sık yapılan hata
Yeni bir veri eklendiğinde ortalamanın nasıl değiştiğini hesaplarken eski ortalamaya yeni değeri eklemek yanlıştır. Toplam üzerinden çalışın: 10 verinin ortalaması 20 ise toplam 200'dür; 31 eklenince yeni ortalama 231/11 = 21 olur. Ayrıca her veriyi 3 ile çarpıp 2 eklemek standart sapmayı 3 katına çıkarır; 2 puanlık ekleme yayılımı değiştirmez.
:::

Sınav ipucu: Betimsel istatistik sorularında "uç değerden en çok etkilenen ölçü hangisidir?" sorusunun yanıtı ortalama ve açıklıktır; "en dirençli ölçü" ortanca ve çeyrekler açıklığıdır.

## 6. Özet Tablo

| Konu | Anahtar bilgi |
|---|---|
| Tekrarlı permütasyon | n!/(n₁!n₂!…) |
| Çubuk-yıldız | C(n + k − 1, k − 1) |
| Dağınık permütasyon | D₃ = 2, D₄ = 9, D₅ = 44 |
| Koşullu olasılık | P(A ∩ B)/P(B) |
| Bayes | Dalın payı / toplam |
| Varyans | E(X²) − [E(X)]² |
| Binom | np; np(1 − p) |
| Poisson | E = Var = λ |
| Normal | %68 – %95 – %99,7 |
| Regresyon eğimi | r·s_y/s_x |

:::akilda Akılda kalsın
- "En az bir" → tümleyen.
- Ayrık ≠ bağımsız; olasılıkları pozitif ayrık olaylar bağımlıdır.
- P(A|B) ≠ P(B|A); Bayes ile çevir.
- Var(aX + b) = a²Var(X); sabit varyansı etkilemez.
- Bağımsız X, Y: Var(X − Y) = Var X + Var Y.
- Korelasyon nedensellik değildir.
:::

## 7. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık karşılaşılan soru tipleri

1. **Sayma soruları:** Kısıtlı sıralama, komisyon seçimi, dağıtım, binom katsayısı. Doğru modeli seçmek için sıra, özdeşlik, tekrar ve kısıt sorularını sorun.
2. **Koşullu olasılık ve tablo yorumu:** İki yönlü tablolarda koşulun hangi satır ya da sütun olduğunu belirleyin.
3. **Bayes ve toplam olasılık:** Üretim, tıbbi test, torba problemleri. Ağaç diyagramı çizin.
4. **Beklenen değer ve varyans:** Tablo, yoğunluk fonksiyonu ya da dönüşüm üzerinden. Oyun senaryolarında net kazancı (ödül − ödeme) hesaplayın.
5. **Dağılım tanıma:** Senaryodan dağılımı belirleyip parametreleri bulun; ampirik kural ve z puanı soruları.
6. **Betimsel istatistik:** Ortalama-ortanca-tepe değer, dönüşüm etkisi, çarpıklık, çeyrekler, korelasyon yorumu.

### Çözüm stratejileri

- **Küçük örnekle doğrulama:** Genel formül kullandığınız sayma sorularında n = 2 ya da n = 3 için elle sayarak formülü sınayın.
- **Olasılık aralığı denetimi:** Bulduğunuz olasılık 0 ile 1 arasında olmalıdır; varyans negatif olamaz.
- **Simetriden yararlanma:** Hilesiz para, zar ve normal dağılım sorularında simetri hesabı yarıya indirir.
- **Birimlere dikkat:** Standart sapma verinin biriminde, varyans biriminin karesindedir; şıklarda ikisi birlikte bulunur.

:::dayanak Kaynak ve dayanak
Bu anlatım, ÖSYM'nin ÖABT Matematik alan bilgisi kapsamındaki kombinatorik, olasılık ve istatistik konuları ile lisans düzeyi olasılık ve istatistik derslerinde genel kabul görmüş tanım, teorem ve dağılım özellikleri esas alınarak özgün olarak hazırlanmıştır. Normal dağılıma ilişkin yüzdeler yaklaşık değerlerdir; çeyreklerin hesaplanmasında kaynaklara göre farklı yöntemler kullanılabilir. Örneklerdeki sayısal sonuçlar bilgisayarla denetlenmiştir. Sınav kapsamı için güncel ÖSYM kılavuzu esas alınmalıdır.
:::
