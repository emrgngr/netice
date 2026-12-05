:::bilgi Bu konuda neler öğreneceksiniz?
- Matris türleri, matris işlemleri, devrik ve ters matris
- Determinantın tanımı, açılımı ve özellikleri; elemanter satır işlemlerinin etkisi
- Lineer denklem sistemleri: Gauss eliminasyonu, rank ölçütü, Cramer kuralı, homojen sistemler
- Vektör uzayı, alt uzay, lineer bağımsızlık, taban ve boyut
- Lineer dönüşümler, dönüşüm matrisi, çekirdek-görüntü ve boyut teoremi
- Özdeğer, özvektör, karakteristik polinom, köşegenleştirme ve Cayley-Hamilton teoremi
- İç çarpım, izdüşüm, ortogonal matrisler ve Gram-Schmidt yöntemi
:::

## 1. Matrisler ve Determinant

Lineer cebir, ÖABT Matematik testinde hem hesap hem de kavram ağırlıklı sorulduğu için iki yönlü çalışılmalıdır. Hesap soruları genellikle 2×2 ya da 3×3 matrislerle sınırlıdır; kavram soruları ise "her zaman doğru mudur?" sorusu üzerine kurulur. Bu nedenle bir özelliği öğrenirken onun **karşı örneğini** de öğrenmek büyük avantaj sağlar.

### Matris işlemleri

m×n türündeki A ile n×p türündeki B'nin çarpımı m×p türündedir; (AB)ᵢⱼ = Σₖ aᵢₖbₖⱼ. Matris çarpımı birleşme ve dağılma özelliklerine sahiptir ancak **değişmeli değildir**. Ayrıca AB = 0 iken A ≠ 0 ve B ≠ 0 olabilir; yani matrislerde "sıfır bölen" vardır. Örneğin A = [[1, 1], [1, 1]] ve B = [[1, −1], [−1, 1]] için AB = 0'dır.

Sık kullanılan özellikler:

- (AB)ᵀ = BᵀAᵀ, (A⁻¹)ᵀ = (Aᵀ)⁻¹, (AB)⁻¹ = B⁻¹A⁻¹ (sıra tersine döner)
- Simetrik matris: Aᵀ = A; ters simetrik: Aᵀ = −A (köşegeni sıfırdır)
- Her kare matris simetrik ve ters simetrik bir matrisin toplamı olarak tek biçimde yazılır: A = (A + Aᵀ)/2 + (A − Aᵀ)/2
- 2×2 matrisin tersi: [[a, b], [c, d]]⁻¹ = (1/(ad − bc))·[[d, −b], [−c, a]]

### Determinant ve özellikleri

3×3 determinant, bir satır ya da sütuna göre kofaktör açılımıyla ya da Sarrus kuralıyla hesaplanır. Kofaktör Cᵢⱼ = (−1)^(i + j)·Mᵢⱼ'dir; işaretler satranç tahtası düzenindedir. Bir satırda çok sayıda sıfır varsa açılım o satıra göre yapılır.

| İşlem ya da bağıntı | Determinanta etkisi |
|---|---|
| İki satırı yer değiştirme | İşaret değişir |
| Bir satırı k ile çarpma | k ile çarpılır |
| Bir satırın katını başka satıra ekleme | Değişmez |
| kA (n×n) | kⁿ·det A |
| AB | det A·det B |
| Aᵀ | det A |
| A⁻¹ | 1/det A |
| Üçgen matris | Köşegen elemanlarının çarpımı |
| İki satırı orantılı matris | 0 |

Ek matris (adjoint) ile ters matris A⁻¹ = (1/det A)·Ek(A) biçimindedir; buradan det(Ek A) = (det A)^(n − 1) sonucu çıkar.

:::ornek Örnek 1 — Determinant özellikleri
3×3 türünden bir A matrisi için det A = 4'tür. det(−2A) kaçtır?
A) −32
B) 32
C) −8
D) −24
E) 8
---
**Cevap: A.** det(kA) = kⁿ·det A kuralıyla n = 3, k = −2 için (−2)³·4 = −8·4 = −32. 32 seçeneği işareti ihmal etmekten; −8 ise k yerine kⁿ yazmayı unutup −2·4 hesaplamaktan doğar. n tek olduğu için (−2)ⁿ negatiftir; n çift olsaydı sonuç pozitif olurdu.
:::

Sınav ipucu: Determinant sorularında matrisi açmadan önce satır işlemleriyle sıfır üretmeye çalışın; özellikle üçgen biçime getirmek açılımdan daha az hata riski taşır.

## 2. Lineer Denklem Sistemleri

### Gauss eliminasyonu ve rank ölçütü

Ax = b sistemi genişletilmiş matris [A|b] üzerinde elemanter satır işlemleriyle basamak biçimine getirilir. Basamak biçimindeki sıfırdan farklı satır sayısı **rank**tır. Genişletilmiş matrisi G = [A|b] ile gösterelim. n bilinmeyenli sistem için (Rouché-Capelli teoremi):

| Durum | Sonuç |
|---|---|
| rank A = rank G = n | Tek çözüm |
| rank A = rank G < n | Sonsuz çözüm (n − rank kadar serbest değişken) |
| rank A < rank G | Çözüm yok (tutarsız) |

Kare sistemde det A ≠ 0 tek çözüm demektir. det A = 0 ise sistem ya tutarsızdır ya da sonsuz çözümlüdür; hangisi olduğu genişletilmiş matrise bakılarak anlaşılır.

**Cramer kuralı:** det A ≠ 0 olan kare sistemde xᵢ = det Aᵢ / det A; Aᵢ, A'nın i. sütununun b ile değiştirilmesiyle elde edilir.

**Homojen sistem** Ax = 0 her zaman tutarlıdır (x = 0 çözümü). Aşikâr olmayan çözüm, rank A < n, yani kare sistemde det A = 0 olması durumunda vardır. Bilinmeyen sayısı denklem sayısından fazla olan homojen sistemin daima aşikâr olmayan çözümü vardır.

:::ornek Örnek 2 — Parametreli sistem
x + y + z = 1, x + 2y + 3z = 2, 2x + 3y + az = b sisteminin sonsuz çözümü olması için (a, b) ikilisi ne olmalıdır?
A) (4, 3)
B) (4, 2)
C) (3, 4)
D) (2, 3)
E) (4, herhangi bir değer)
---
**Cevap: A.** Genişletilmiş matris satır işlemleriyle indirgenir: R₂ − R₁ ⇒ [0, 1, 2 | 1]; R₃ − 2R₁ ⇒ [0, 1, a − 2 | b − 2]; ardından R₃ − R₂ ⇒ [0, 0, a − 4 | b − 3]. Son satır (a − 4)z = b − 3'tür. a ≠ 4 ise tek çözüm; a = 4 ve b ≠ 3 ise 0 = b − 3 ≠ 0 çelişkisi, yani çözüm yok; a = 4 ve b = 3 ise son satır sıfırlanır ve sonsuz çözüm vardır. E seçeneği, b ≠ 3 durumundaki tutarsızlığı gözden kaçırır.
:::

:::dikkat Sık yapılan hata
"det A = 0 ise sistemin çözümü yoktur" yargısı yanlıştır. det A = 0 yalnızca tek çözüm olmadığını söyler; sistem sonsuz çözümlü de olabilir. Ayrıca Cramer kuralı yalnız det A ≠ 0 iken uygulanabilir; det A = 0 iken Dₓ = D_y = 0 bulunması sonsuz çözümü garanti etmez, rank karşılaştırması yapılmalıdır.
:::

Sınav ipucu: Parametreli sistemlerde son satırı (a − c)z = b − d biçimine getirin; üç durumu (tek, sonsuz, yok) bu tek satırdan okuyun.

## 3. Vektör Uzayları

### Tanım ve alt uzay

Bir F cismi (R ya da C) üzerinde vektör uzayı, toplama ve skalerle çarpma işlemleri altında sekiz aksiyomu (değişme, birleşme, sıfır vektör, ters vektör, dağılma vb.) sağlayan bir kümedir. Rⁿ, m×n matrisler, polinomlar ve sürekli fonksiyonlar bilinen örneklerdir.

V'nin boş olmayan bir W alt kümesi aşağıdaki koşulları sağlıyorsa **alt uzaydır**:

1. 0 ∈ W
2. u, v ∈ W ⇒ u + v ∈ W
3. u ∈ W, c ∈ F ⇒ cu ∈ W

Pratik kural: Rⁿ'de **sıfır sağ taraflı doğrusal denklemlerle** tanımlanan kümeler alt uzaydır; sabit terim, kare, çarpım, mutlak değer ya da eşitsizlik içeren tanımlar genellikle değildir.

### Lineer bağımsızlık, taban, boyut

v₁, …, vₖ vektörleri c₁v₁ + … + cₖvₖ = 0 eşitliği yalnız c₁ = … = cₖ = 0 için sağlanıyorsa lineer bağımsızdır. Rⁿ'de n vektör, ancak oluşturdukları matrisin determinantı sıfırdan farklıysa bağımsızdır; Rⁿ'de n'den fazla vektör daima bağımlıdır.

Hem bağımsız hem de uzayı geren kümeye **taban**, tabandaki vektör sayısına **boyut** denir. Standart boyutlar:

| Uzay | Boyut |
|---|---|
| Rⁿ | n |
| Pₙ (derecesi ≤ n polinomlar) | n + 1 |
| m×n matrisler | mn |
| n×n simetrik matrisler | n(n + 1)/2 |
| n×n ters simetrik matrisler | n(n − 1)/2 |
| n×n üst üçgen matrisler | n(n + 1)/2 |

Alt uzayların toplamı için boyut formülü: dim(U + W) = dim U + dim W − dim(U ∩ W).

:::ornek Örnek 3 — Alt uzay belirleme
P₂, derecesi en çok 2 olan gerçel katsayılı polinomların uzayıdır. Aşağıdaki kümelerden hangisi P₂'nin alt uzayı değildir?
A) {p ∈ P₂ : p(1) = 0}
B) {p ∈ P₂ : p(0) = 1}
C) {p ∈ P₂ : p'(0) = 0}
D) {p ∈ P₂ : p(−x) = p(x)}
E) {p ∈ P₂ : p(2) = p(3)}
---
**Cevap: B.** Sıfır polinomu p(0) = 0 verdiğinden p(0) = 1 koşulunu sağlamaz; küme sıfırı içermez ve alt uzay olamaz. Diğer koşulların hepsi doğrusal ve homojendir: iki polinomun toplamı ve skaler katı da aynı koşulu sağlar. D kümesi çift polinomlardır (a + cx²).
:::

:::ornek Örnek 4 — Boyut hesabı
W = {p ∈ P₃ : p(1) = 0} alt uzayının boyutu kaçtır?
A) 1
B) 2
C) 3
D) 4
E) 5
---
**Cevap: C.** dim P₃ = 4'tür (1, x, x², x³). p(1) = 0 koşulu tek bir doğrusal homojen denklemdir: a + b + c + d = 0. Bu, serbest değişken sayısını bir azaltır; boyut 4 − 1 = 3. Bir taban: {x − 1, x² − 1, x³ − 1}. D seçeneği P₃'ün boyutunu, E ise "derece 3 ⇒ 3 + 2" gibi bir karışıklığı temsil eder.
:::

Sınav ipucu: Boyut sorusunda "uzayın boyutu − bağımsız doğrusal koşul sayısı" kuralını kullanın; koşulların gerçekten bağımsız olduğunu kontrol edin.

## 4. Lineer Dönüşümler

### Tanım ve matris gösterimi

T: V → W dönüşümü her u, v ve her skaler c için T(u + v) = T(u) + T(v) ve T(cu) = cT(u) sağlıyorsa lineerdir. Sonuç olarak T(0) = 0'dır; bu, lineer olmayanları hızla elemenin yoludur.

Rⁿ → Rᵐ lineer dönüşümünün standart matrisi, sütunları T(e₁), …, T(eₙ) olan m×n matristir. Bileşke dönüşümün matrisi çarpımdır: önce R sonra S uygulanırsa matris SR'dir (sağdaki önce etki eder).

Düzlemde sık karşılaşılan dönüşümler:

| Dönüşüm | Matris |
|---|---|
| Orijin etrafında θ dönme | [[cos θ, −sin θ], [sin θ, cos θ]] |
| x eksenine göre yansıma | [[1, 0], [0, −1]] |
| y = x doğrusuna göre yansıma | [[0, 1], [1, 0]] |
| k katlı ölçekleme | [[k, 0], [0, k]] |
| x yönünde kayma | [[1, k], [0, 1]] |

### Çekirdek, görüntü ve boyut teoremi

Çek T = {v : T(v) = 0}, Görüntü T = {T(v)}. Boyut (rank-sıfırlık) teoremi: **dim V = dim Çek T + dim Görüntü T**. T birebir ⇔ Çek T = {0}; T örten ⇔ Görüntü T = W. Sonlu ve eşit boyutlu uzaylar arasında birebirlik ile örtenlik denktir.

:::ornek Örnek 5 — Bileşke dönüşüm
Düzlemde önce orijin etrafında pozitif yönde 90° dönme, ardından y = x doğrusuna göre yansıma uygulanıyor. Bileşke dönüşüm aşağıdakilerden hangisine eşittir?
A) x eksenine göre yansıma
B) y eksenine göre yansıma
C) Orijine göre yansıma
D) 180° dönme
E) Birim dönüşüm
---
**Cevap: A.** Dönme R = [[0, −1], [1, 0]], yansıma S = [[0, 1], [1, 0]]. Önce R uygulandığı için bileşke SR = [[0·0 + 1·1, 0·(−1) + 1·0], [1·0 + 0·1, 1·(−1) + 0·0]] = [[1, 0], [0, −1]], yani x eksenine göre yansımadır. Kontrol: (1, 2) → R → (−2, 1) → S → (1, −2). Sırayı ters alırsanız RS = [[−1, 0], [0, 1]] yani y eksenine göre yansıma bulursunuz; B seçeneği bu hatadır.
:::

:::ornek Örnek 6 — Türev dönüşümü ve boyut teoremi
T: P₃ → P₂, T(p) = p' (türev) dönüşümü için dim Çek T ve rank T sırasıyla aşağıdakilerden hangisidir?
A) 0 ve 4
B) 1 ve 3
C) 1 ve 4
D) 2 ve 2
E) 3 ve 1
---
**Cevap: B.** Türevi sıfır olan polinomlar sabitlerdir; Çek T = {sabit polinomlar}, boyutu 1. Boyut teoremi: dim P₃ = 4 = 1 + rank ⇒ rank = 3; gerçekten her q ∈ P₂ bir kübik polinomun türevidir, T örtendir. C seçeneği 1 + 4 = 5 vererek boyut teoremini ihlal eder.
:::

Sınav ipucu: "Lineer mi?" sorularında ilk olarak T(0) = 0 testini uygulayın; geçen şıklarda kare, çarpım, mutlak değer ve sabit terim arayın.

## 5. Özdeğer, Özvektör ve Köşegenleştirme

### Karakteristik denklem

A kare matrisi için Av = λv eşitliğini sağlayan sıfırdan farklı v vektörüne özvektör, λ'ya özdeğer denir. Özdeğerler det(A − λI) = 0 karakteristik denkleminin kökleridir. 2×2 matriste karakteristik polinom λ² − (iz A)λ + det A'dır.

Temel özellikler:

- Özdeğerlerin toplamı iz A'ya, çarpımı det A'ya eşittir. Bu nedenle A tersinir ⇔ 0 özdeğer değildir.
- Üçgen ve köşegen matrislerin özdeğerleri köşegen elemanlarıdır.
- p(A) polinomunun özdeğerleri p(λ)'dır: A² → λ², A⁻¹ → 1/λ, A + cI → λ + c. Özvektörler değişmez.
- A ve Aᵀ aynı özdeğerlere sahiptir (özvektörleri farklı olabilir).
- Benzer matrisler (B = P⁻¹AP) aynı karakteristik polinoma, dolayısıyla aynı iz ve determinanta sahiptir.

Bir özdeğerin karakteristik polinomdaki kök katı **cebirsel kat**, özuzayının boyutu **geometrik kat**tır; geometrik kat ≤ cebirsel kat.

### Köşegenleştirme

n×n A matrisinin n tane lineer bağımsız özvektörü varsa A = PDP⁻¹ yazılır; P'nin sütunları özvektörler, D köşegeni özdeğerlerdir. Bu durumda Aᵏ = PDᵏP⁻¹ ile kuvvet hesabı kolaylaşır. Yeterli koşul: n farklı özdeğer. Gerekli ve yeterli koşul: her özdeğer için geometrik kat = cebirsel kat.

Gerçel **simetrik** matrisler (spektral teorem) her zaman köşegenleştirilebilir; özdeğerleri reeldir ve P ortogonal seçilebilir (A = QDQᵀ).

**Cayley-Hamilton teoremi:** Her kare matris kendi karakteristik denklemini sağlar. 2×2 için A² − (iz A)·A + (det A)·I = 0. Bu bağıntı hem A⁻¹'i hem de yüksek kuvvetleri A ve I cinsinden yazmayı sağlar.

:::ornek Örnek 7 — Özdeğer dönüşümü
2×2 türünden bir A matrisinin özdeğerleri 1 ve −2'dir. B = A² + 2A matrisinin determinantı kaçtır?
A) 0
B) 3
C) −6
D) 9
E) 12
---
**Cevap: A.** B'nin özdeğerleri λ² + 2λ'dır: λ = 1 için 3, λ = −2 için 4 − 4 = 0. det B = 3·0 = 0. Bu tür sorularda matrisi bulmaya gerek yoktur; özdeğer üzerinde işlem yapmak yeterlidir. 3 seçeneği yalnız ilk özdeğeri değerlendirmekten doğar.
:::

:::ornek Örnek 8 — Köşegenleştirme ile kuvvet
A = [[1, 2], [2, 1]] olmak üzere A⁵ matrisinin sağ üst (1, 2) elemanı kaçtır?
A) 121
B) 122
C) 243
D) 244
E) 32
---
**Cevap: B.** A simetrik; özdeğerleri 3 (özvektör (1, 1)) ve −1 (özvektör (1, −1)). Köşegenleştirme ile Aⁿ = (1/2)·[[3ⁿ + (−1)ⁿ, 3ⁿ − (−1)ⁿ], [3ⁿ − (−1)ⁿ, 3ⁿ + (−1)ⁿ]]. n = 5 için (1, 2) elemanı (243 + 1)/2 = 122; (1, 1) elemanı ise (243 − 1)/2 = 121'dir. A seçeneği köşegen elemanı ile karıştırmaktır.
:::

:::ornek Örnek 9 — Cayley-Hamilton ile kuvvet
A = [[2, 1], [1, 1]] matrisi için A³ aşağıdakilerden hangisine eşittir?
A) 3A − I
B) 8A − 3I
C) 9A − 3I
D) 8A + 3I
E) 5A − 2I
---
**Cevap: B.** iz A = 3, det A = 1 ⇒ A² − 3A + I = 0 ⇒ A² = 3A − I. A³ = A·A² = 3A² − A = 3(3A − I) − A = 8A − 3I. Kontrol: 8A − 3I = [[13, 8], [8, 5]] ve doğrudan çarpımla da A³ = [[13, 8], [8, 5]]. A seçeneği A²'nin ifadesidir.
:::

:::dikkat Sık yapılan hata
Tekrarlı özdeğere sahip her matris köşegenleştirilemez değildir; örneğin birim matris I'nın tek özdeğeri 1'dir ama zaten köşegendir. Belirleyici olan geometrik katın cebirsel kata eşit olup olmadığıdır. Öte yandan [[1, 1], [0, 1]] gibi bir Jordan bloğu köşegenleştirilemez. Ayrıca "özdeğerleri reel olan matris simetriktir" yargısı da yanlıştır; tersi doğrudur.
:::

Sınav ipucu: Özdeğer sorularında önce iz ve determinant kontrolü yapın; şıkların çoğu yalnız bu iki bilgiyle elenir.

## 6. İç Çarpım ve Ortogonallik

Rⁿ'de standart iç çarpım u · v = Σ uᵢvᵢ, norm |u| = √(u · u)'dur. Cauchy-Schwarz eşitsizliği |u · v| ≤ |u||v| ve üçgen eşitsizliği |u + v| ≤ |u| + |v| temel sonuçlardır. İki vektör arasındaki açı cos θ = (u · v)/(|u||v|) ile bulunur; u · v = 0 ise vektörler diktir.

v'nin u üzerine **dik izdüşümü** proj_u v = [(u · v)/(u · u)]·u; skaler izdüşüm (u · v)/|u|'dur. v − proj_u v vektörü u'ya diktir.

**Gram-Schmidt yöntemi:** Bağımsız {u₁, u₂, …} kümesinden dik küme üretir: v₁ = u₁, v₂ = u₂ − proj_{v₁} u₂, v₃ = u₃ − proj_{v₁} u₃ − proj_{v₂} u₃. Her vᵢ kendi normuna bölünerek ortonormal taban elde edilir.

**Ortogonal matris:** QᵀQ = I. Sütunları (ve satırları) ortonormaldir, Q⁻¹ = Qᵀ, det Q = ±1, |Qx| = |x|. det Q = 1 ise dönme, −1 ise yansıma içerir. Özdeğerlerin mutlak değeri 1'dir ama özdeğerler karmaşık olabilir.

:::ornek Örnek 10 — Gram-Schmidt
u₁ = (1, 1, 0) ve u₂ = (1, 0, 1) vektörlerine Gram-Schmidt yöntemi uygulanarak elde edilen ikinci (henüz normlanmamış) vektör v₂ aşağıdakilerden hangisidir?
A) (1/2, −1/2, 1)
B) (1, −1, 1)
C) (0, −1, 1)
D) (1/2, 1/2, 1)
E) (1, 0, 1)
---
**Cevap: A.** v₂ = u₂ − [(u₂ · u₁)/(u₁ · u₁)]·u₁ = (1, 0, 1) − (1/2)(1, 1, 0) = (1/2, −1/2, 1). Kontrol: v₂ · u₁ = 1/2 − 1/2 + 0 = 0, diktir. (0, −1, 1) seçeneği u₁ · u₁ ile bölmeyi unutmaktır ve u₁'e dik değildir (iç çarpım −1). (1, −1, 1), v₂'nin 2 katı değildir; 2v₂ = (1, −1, 2)'dir.
:::

:::dikkat Sık yapılan hata
İzdüşüm formülünde payda |u| değil u · u = |u|²'dir. Paydaya |u| yazmak skaler izdüşümü verir; bunu u ile çarpmak, u birim değilse yanlış vektörü üretir.
:::

## 7. Özet Tablo

| Kavram | Temel bağıntı |
|---|---|
| Ters matris | A⁻¹ = Ek(A)/det A |
| Determinant ölçeklemesi | det(kA) = kⁿ det A |
| Sistem çözümü | rank A ile genişletilmiş matrisin rankının karşılaştırması |
| Boyut teoremi | dim V = dim Çek + rank |
| Karakteristik polinom (2×2) | λ² − (iz)λ + det |
| Köşegenleştirme | A = PDP⁻¹, Aᵏ = PDᵏP⁻¹ |
| İzdüşüm | [(u · v)/(u · u)]u |
| Ortogonal matris | Q⁻¹ = Qᵀ, det = ±1 |

:::akilda Akılda kalsın
- Satır değiştir: işaret değişir; satır ekle: değişmez; satırı k ile çarp: k ile çarpılır.
- det A = 0: tek çözüm yok; ama "çözüm yok" da demek değildir.
- Alt uzay testi: sıfır vektörü var mı?
- İz = özdeğer toplamı, det = özdeğer çarpımı.
- Simetrik ⇒ reel özdeğer, dik özvektör, köşegenleştirilebilir.
- Bileşke dönüşümde sağdaki matris önce etki eder.
:::

## 8. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık karşılaşılan soru tipleri

1. **Determinant ve ters matris hesabı:** Özellikle det(kA⁻¹Aᵀ) gibi bileşik ifadeler. Her işlemin etkisini sırayla yazın.
2. **Parametreli sistemler:** Tek çözüm, sonsuz çözüm ya da çözümsüzlük için parametre aralığı sorulur. Basamak biçime getirip son satırı yorumlayın.
3. **Alt uzay ve bağımsızlık:** "Hangisi alt uzaydır?" ya da "k kaç olursa bağımlıdır?" Sıfır vektörü testi ve determinant ölçütü yeterlidir.
4. **Boyut teoremi:** Çekirdek ya da görüntü boyutu sorulur; birebir-örten bilgisini rank bilgisine çevirin.
5. **Özdeğer-özvektör:** Doğrudan hesap, p(A)'nın özdeğerleri, iz-determinant ilişkisi, köşegenleştirilebilirlik öncülleri.
6. **Öncüllü kavram soruları:** Simetrik, ortogonal, nilpotent, idempotent (A² = A, özdeğerleri 0 ya da 1) matrislerin özellikleri. Her öncül için bir karşı örnek arayın.

### Çözüm stratejileri

- **Şıkları geri yerine koyma:** Ters matris ya da özvektör sorularında şıkkı A ile çarpıp kontrol etmek, hesaplamaktan hızlıdır.
- **Özel matris denemesi:** "Her zaman doğrudur" iddialarını birim matris, sıfır matris, [[0, 1], [0, 0]] ve 90° dönme matrisi üzerinde test edin; bu dört matris kavram sorularının çoğunda karşı örnek üretir.
- **İz-determinant kontrolü:** Bulduğunuz özdeğerlerin toplamının ize, çarpımının determinanta eşit olduğunu doğrulayın.

:::dayanak Kaynak ve dayanak
Bu anlatım, ÖSYM'nin ÖABT Matematik alan bilgisi kapsamındaki lineer cebir konuları ile lisans düzeyi lineer cebir derslerinde genel kabul görmüş tanım ve teoremler (Rouché-Capelli teoremi, boyut teoremi, spektral teorem, Cayley-Hamilton teoremi) esas alınarak özgün olarak hazırlanmıştır. Örneklerdeki sayısal sonuçlar bilgisayar cebiri ile denetlenmiştir. Sınav kapsamı için güncel ÖSYM kılavuzu esas alınmalıdır.
:::
