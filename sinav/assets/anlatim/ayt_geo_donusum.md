:::bilgi Bu konuda neler öğreneceksiniz?
- Dönüşüm ve izometri kavramları; hangi niceliklerin korunduğu (uzunluk, açı, alan, yönelim)
- Analitik düzlemde öteleme: nokta, doğru ve eğrilerin ötelenmesi, öteleme vektörünü bulma
- Yansıma: eksenlere, orijine, y = ±x doğrularına, x = a ve y = b doğrularına, genel bir doğruya ve bir noktaya göre
- Dönme: orijin etrafında 90°, 180°, 270° ve genel θ açısıyla; başka bir nokta etrafında dönme ve dönme merkezini bulma
- Dönüşümlerin bileşkesi: sıra, iki yansımanın öteleme ya da dönmeye dönüşmesi, tekrarlanan dönüşümler
- Uygulamalar: kare ve eşkenar üçgen köşesi bulma, yansıma ile en kısa yol, doğru ve çemberin dönüşümü
:::

Dönüşüm geometrisi, ortaokulda kareli kâğıt üzerinde şekil kaydırma ve katlama olarak tanınır. AYT'de ise aynı fikirler **koordinatlarla** ifade edilir: her dönüşüm, (x, y) noktasını yeni bir (x', y') noktasına götüren bir kuraldır. Bu anlatımda her dönüşümü önce kural olarak yazacak, ardından noktaya, doğruya ve çembere uygulayacak, en sonda bileşkeleri ve tipik sınav uygulamalarını inceleyeceğiz. Şekil çizmeden çalışabilmek için her kuralı küçük bir "sağlama noktası" ile, örneğin (1, 0) noktasının nereye gittiğine bakarak denetlemeyi alışkanlık hâline getirin.

## 1. Temel Kavramlar: Dönüşüm ve İzometri

Düzlemin her noktasını yine düzlemin bir noktasına eşleyen birebir ve örten fonksiyona **dönüşüm** denir. P noktasının görüntüsü genellikle P' ile gösterilir.

**İzometri**, iki nokta arasındaki uzaklığı koruyan dönüşümdür: |P'Q'| = |PQ|. Öteleme, yansıma ve dönme izometridir. İzometri altında:

- Uzunluklar, açılar ve alanlar korunur; bir üçgen kendisine eş bir üçgene gider.
- Doğrular doğrulara, çemberler aynı yarıçaplı çemberlere gider.
- Paralel doğrular paralel kalır, dik doğrular dik kalır.
- Doğru parçasının orta noktası, görüntü doğru parçasının orta noktasına gider; üçgenin ağırlık merkezi görüntü üçgenin ağırlık merkezine gider.

**Yönelim**, bir şeklin köşelerinin saat yönünde mi saatin tersi yönünde mi sıralandığıdır. Öteleme ve dönme yönelimi korur; yansıma tersine çevirir (aynadaki sağ elin sol ele benzemesi gibi).

Orijin merkezli k kat büyütme (x, y) → (kx, ky) ise izometri değildir: uzunlukları k katına, alanları k² katına çıkarır; açıları korur ve şekli benzer bir şekle götürür.

| Dönüşüm | Uzunluk | Açı | Yönelim |
|---|---|---|---|
| Öteleme | Korunur | Korunur | Korunur |
| Dönme | Korunur | Korunur | Korunur |
| Yansıma | Korunur | Korunur | Ters döner |
| k kat büyütme | k katına çıkar | Korunur | Korunur (k > 0) |

**Sınav ipucu:** Bir dönüşüm sorusunda alan, uzunluk ya da açı soruluyorsa önce "izometri mi?" diye bakın. İzometriyse görüntünün koordinatlarını hesaplamadan, asıl şeklin ilgili niceliği hesaplanarak cevap bulunur.

## 2. Öteleme

### Kural

u = (a, b) vektörü kadar öteleme:

**(x, y) → (x + a, y + b)**

Öteleme vektörü, herhangi bir noktanın görüntüsünden kendisi çıkarılarak bulunur: u = P' − P. Ötelemede tüm noktalar aynı yönde ve aynı miktarda taşındığından P, Q, Q', P' bir paralelkenar oluşturur.

### Eğrinin ötelenmesi

Bir eğrinin u = (a, b) kadar ötelenmişini bulmak için eğrinin denkleminde **x yerine x − a, y yerine y − b** yazılır. Bu, fonksiyonlardaki y = f(x − a) + b kuralının aynısıdır. Öteleme doğrunun eğimini değiştirmez; çemberin yalnız merkezini taşır.

:::ornek Örnek 1 — Öteleme vektörünü kullanma
Bir öteleme A(−2, 5) noktasını A'(3, 1) noktasına götürmektedir. Aynı öteleme C(4, −2) noktasını hangi noktaya götürür?

A) (−1, 2)
B) (9, −6)
C) (9, 2)
D) (−1, −6)
E) (5, −4)
---
Öteleme vektörü u = A' − A = (3 − (−2), 1 − 5) = (5, −4).

C' = (4 + 5, −2 − 4) = **(9, −6)**, yanıt **B**.

(−1, 2) seçeneği vektörü ters yönde (A − A') almaktır. (5, −4) ise vektörün kendisidir, noktanın görüntüsü değildir.
:::

:::ornek Örnek 2 — Parabolün ötelenmesi
y = x² − 4x + 1 parabolü u = (−2, 3) vektörü kadar ötelendiğinde elde edilen eğrinin denklemi aşağıdakilerden hangisidir?

A) y = x²
B) y = x² − 8x + 16
C) y = x² + 4
D) y = (x − 4)² − 6
E) y = x² − 6
---
Denklemde x yerine x + 2 (çünkü a = −2), y yerine y − 3 yazılır:

y − 3 = (x + 2)² − 4(x + 2) + 1 = x² + 4x + 4 − 4x − 8 + 1 = x² − 3 → **y = x²**, yanıt **A**.

Kısa yol: Parabol y = (x − 2)² − 3 biçimindedir, tepe noktası (2, −3). Bu nokta (2 − 2, −3 + 3) = (0, 0)'a taşınır; baş katsayı değişmediğinden görüntü y = x²'dir. D seçeneği ötelemeyi ters yönde uygulamaktan doğar: tepe (4, −6) olurdu.
:::

**Sınav ipucu:** "Öteleme sonucu doğru kendine dönüşüyor" ifadesi, öteleme vektörünün doğrunun doğrultusuna paralel olduğunu söyler. Eğimi m olan doğrunun doğrultu vektörü (1, m)'dir.

## 3. Yansıma (Simetri)

### Eksenlere, orijine ve y = ±x doğrularına göre

| Yansıma | Kural | Sağlama (2, 1) |
|---|---|---|
| x eksenine göre | (x, −y) | (2, −1) |
| y eksenine göre | (−x, y) | (−2, 1) |
| Orijine göre | (−x, −y) | (−2, −1) |
| y = x doğrusuna göre | (y, x) | (1, 2) |
| y = −x doğrusuna göre | (−y, −x) | (−1, −2) |

Eğrinin yansımasında denklemde aynı değişiklik yapılır: örneğin y = x doğrusuna göre yansımada x ile y yer değiştirir; y = 2ˣ eğrisinin y = x'e göre yansıması x = 2ʸ, yani y = log₂x olur. Bu, bir fonksiyon ile tersinin grafiklerinin y = x'e göre simetrik olmasının analitik karşılığıdır.

:::ornek Örnek 3 — Art arda iki yansıma
P(−4, 7) noktasının x eksenine göre yansıması A, A noktasının y = x doğrusuna göre yansıması B'dir. B noktası aşağıdakilerden hangisidir?

A) (7, −4)
B) (−7, 4)
C) (−7, −4)
D) (4, −7)
E) (−4, −7)
---
A = (−4, −7). B, A'nın koordinatlarının yer değiştirmesidir: **(−7, −4)**, yanıt **C**.

E seçeneği yalnız ilk adımı yapmaktır. A seçeneği P'nin doğrudan y = x'e göre yansımasıdır. Not: bu iki yansımanın bileşkesi (x, y) → (−y, x), yani orijin etrafında 90° dönmedir; (−4, 7) → (−7, −4) bunu doğrular.
:::

### x = a ve y = b doğrularına göre

- x = a doğrusuna göre: **(x, y) → (2a − x, y)**
- y = b doğrusuna göre: **(x, y) → (x, 2b − y)**

Mantık basittir: doğru, nokta ile görüntüsünün orta dikmesidir; örneğin x = a için (x + x')/2 = a.

### Bir noktaya göre yansıma

M noktasına göre yansımada M, P ile P''nün orta noktasıdır: **P' = 2M − P**. Bu dönüşüm M etrafında 180° dönmeye eşittir.

:::ornek Örnek 4 — Dikey ve yatay doğruya göre yansıma
P(−1, 6) noktası önce x = 3 doğrusuna, sonra y = 2 doğrusuna göre yansıtılıyor. Son nokta aşağıdakilerden hangisidir?

A) (7, 6)
B) (−1, −2)
C) (7, −2)
D) (5, −2)
E) (7, 2)
---
x = 3'e göre: (2·3 − (−1), 6) = (7, 6). y = 2'ye göre: (7, 2·2 − 6) = **(7, −2)**, yanıt **C**.

Dikkat çekici sonuç: birbirine dik iki doğruya göre art arda yansıma, kesişim noktaları (3, 2) etrafında 180° dönmeye eşittir. Gerçekten 2M − P = (6 + 1, 4 − 6) = (7, −2) ✓. A seçeneği yalnız ilk yansımayı yapmaktır.
:::

### Genel bir doğruya göre yansıma

ax + by + c = 0 doğrusuna göre P(x₀, y₀) noktasının yansıması için iki koşul vardır: PP' doğruya diktir ve PP''nün orta noktası doğru üzerindedir. Uygulamada en güvenli yol:

1. P'den geçen ve doğruya dik olan doğru yazılır (eğimler çarpımı −1).
2. İki doğrunun kesişimi, yani dik ayak H bulunur.
3. P' = 2H − P.

Formül olarak: d = (ax₀ + by₀ + c)/(a² + b²) olmak üzere **x' = x₀ − 2ad, y' = y₀ − 2bd**.

Eğimi ±1 olan doğrular için kısa kurallar: y = x + c doğrusuna göre (y − c, x + c), y = −x + c doğrusuna göre (c − y, c − x).

:::ornek Örnek 5 — Genel doğruya göre yansıma
P(1, 7) noktasının x + 2y − 5 = 0 doğrusuna göre yansıması aşağıdakilerden hangisidir?

A) (−1, 3)
B) (−3, −1)
C) (3, −1)
D) (−3, 1)
E) (7, 1)
---
d = (1 + 14 − 5)/(1 + 4) = 2. x' = 1 − 2·1·2 = −3, y' = 7 − 2·2·2 = −1. Görüntü **(−3, −1)**, yanıt **B**.

Geometrik denetim: orta nokta (−1, 3) doğru üzerindedir (−1 + 6 − 5 = 0); PP''nün eğimi 8/4 = 2, doğrunun eğimi −1/2'dir, çarpım −1. A seçeneği dik ayaktır, yani yolun yarısıdır; bu, sınavda en sık konan çeldiricidir.
:::

:::dikkat Sık yapılan hata: Dik ayakta durmak
Genel doğruya göre yansımada dik ayak H bulunduktan sonra işlem bitmez; görüntü P' = 2H − P'dir. H, P ile P''nün orta noktasıdır. Seçeneklerde H neredeyse her zaman yer alır; bulduğunuz noktanın doğru üzerinde olup olmadığını kontrol edin: görüntü (doğru üzerindeki noktalar dışında) hiçbir zaman doğru üzerinde değildir.
:::

**Sınav ipucu:** Doğruya göre yansıma sorularında sonucu iki koşulla denetleyin: orta nokta doğruyu sağlamalı, PP' doğruya dik olmalı. İki koşulu sağlayan tek nokta vardır; seçenekleri bu testle 20 saniyede eleyebilirsiniz.

## 4. Dönme

### Orijin etrafında özel açılar

Analitik geometride **pozitif yön saatin tersi yönüdür.**

| Dönme (pozitif yönde) | Kural | (1, 0) nereye gider? |
|---|---|---|
| 90° | (−y, x) | (0, 1) |
| 180° | (−x, −y) | (−1, 0) |
| 270° (= −90°) | (y, −x) | (0, −1) |
| 360° | (x, y) | (1, 0) |

Kuralı ezberlemek yerine (1, 0) ve (0, 1) noktalarının nereye gittiğini düşünmek yeterlidir: 90° pozitif dönmede x ekseni y eksenine, y ekseni negatif x eksenine döner.

:::ornek Örnek 6 — Üçgenin köşesinin dönmesi
Köşeleri A(2, 1), B(5, 1) ve C(5, 4) olan üçgen orijin etrafında pozitif yönde 90° döndürülüyor. C köşesinin görüntüsü aşağıdakilerden hangisidir?

A) (4, −5)
B) (−4, 5)
C) (−5, −4)
D) (4, 5)
E) (−5, 4)
---
(x, y) → (−y, x): (5, 4) → **(−4, 5)**, yanıt **B**.

A seçeneği negatif yönde dönmedir; D seçeneği y = x'e göre yansımadır. Bu iki karışıklık sınavda en çok yapılan hatalardır.
:::

### Genel açı ile dönme

Orijin etrafında pozitif yönde θ kadar dönme:

**x' = x·cos θ − y·sin θ**
**y' = x·sin θ + y·cos θ**

Bu formül, noktayı kutupsal biçimde (r, α) olarak düşünüp açıya θ eklemekten gelir: x' = r cos(α + θ), y' = r sin(α + θ). Toplam formülleri açıldığında yukarıdaki ifadeler elde edilir. Bu nedenle formülü kullanmadan önce noktanın orijine uzaklığına ve açısına bakmak çoğu zaman işi kısaltır.

:::ornek Örnek 7 — 30° dönme
P(2√3, 2) noktası orijin etrafında pozitif yönde 30° döndürüldüğünde elde edilen nokta aşağıdakilerden hangisidir?

A) (2√3, 2)
B) (4, 0)
C) (2, 2√3)
D) (2√3, −2)
E) (0, 4)
---
**Kutupsal düşünce:** |OP| = √(12 + 4) = 4 ve P, x ekseniyle 30° açı yapar (tan α = 2/(2√3) = 1/√3). 30° daha dönünce açı 60° olur: (4 cos 60°, 4 sin 60°) = **(2, 2√3)**, yanıt **C**.

**Formülle:** x' = 2√3·(√3/2) − 2·(1/2) = 3 − 1 = 2; y' = 2√3·(1/2) + 2·(√3/2) = 2√3 ✓.

B seçeneği negatif yönde 30° dönmedir (açı 0° olur). E seçeneği 60° dönme sonucudur.
:::

### Başka bir nokta etrafında dönme

Merkez M(a, b) ise üç adım uygulanır:

1. Merkez orijine taşınır: P − M.
2. Bu vektör orijin etrafındaki kuralla döndürülür.
3. Merkez geri eklenir: P' = M + R(P − M).

:::ornek Örnek 8 — Merkezi orijin olmayan dönme
P(5, −1) noktası M(1, 2) noktası etrafında pozitif yönde 270° döndürülüyor. Elde edilen nokta aşağıdakilerden hangisidir?

A) (−2, −2)
B) (4, 6)
C) (−3, −4)
D) (−1, −5)
E) (4, 1)
---
P − M = (4, −3). 270° kuralı (x, y) → (y, −x): (−3, −4). M eklenir: (−3 + 1, −4 + 2) = **(−2, −2)**, yanıt **A**.

C seçeneği merkezi geri eklemeyi unutmaktır. B seçeneği 270° yerine 90° dönme uygulamaktır: (4, −3) → (3, 4), M eklenince (4, 6). Denetim: |MP| = 5 ve |MP'| = √(9 + 16) = 5 ✓.
:::

### Doğrunun ve çemberin döndürülmesi

- **Doğru:** Üzerinden iki nokta seçilir (çoğu zaman eksenleri kestiği noktalar), bu noktalar döndürülür ve yeni doğru yazılır. Orijin etrafında 90° dönme eğimi m olan doğruyu eğimi −1/m olan doğruya götürür.
- **Çember:** Yalnız merkez döndürülür; yarıçap aynı kalır.

:::ornek Örnek 9 — Doğrunun 90° döndürülmesi
y = x/2 + 3 doğrusu orijin etrafında pozitif yönde 90° döndürüldüğünde elde edilen doğrunun denklemi aşağıdakilerden hangisidir?

A) y = −2x + 6
B) y = 2x − 6
C) y = −2x − 6
D) y = −x/2 − 3
E) y = 2x + 6
---
Eksen kesim noktaları (0, 3) ve (−6, 0). 90° dönme: (0, 3) → (−3, 0), (−6, 0) → (0, −6).

(−3, 0) ve (0, −6)'dan geçen doğrunun eğimi −6/3 = −2, y'yi kestiği nokta −6: **y = −2x − 6**, yanıt **C**.

Eğim kontrolü: 1/2 → −1/(1/2) = −2 ✓. A seçeneği eğimi doğru bulup kesim noktasını negatif yönde dönmeden almaktır; D seçeneği orijine göre yansımadır.
:::

:::dikkat Sık yapılan hata: Pozitif yönü saat yönü sanmak
Analitik düzlemde açılar x ekseninin pozitif yönünden başlayarak **saatin tersi yönünde** ölçülür; pozitif yönde 90° dönme (x, y) → (−y, x)'tir. Saat yönünde düşünen öğrenci (y, −x) kuralını uygular ve sınavda mutlaka seçeneklerde bulunan negatif dönme sonucunu işaretler. Kuralı her seferinde (1, 0) → (0, 1) sağlamasıyla denetleyin.
:::

**Sınav ipucu:** Dönme sorularında sonucu "orijine (ya da merkeze) uzaklık korunuyor mu?" ve "konum vektörleri arasındaki açı doğru mu?" sorularıyla denetleyin. 90° dönmede iki vektörün iç çarpımı sıfır olmalıdır.

## 5. Dönüşümlerin Bileşkesi

### Sıra ve değişmezlik

İki dönüşümün bileşkesi T₂∘T₁ yazıldığında **önce T₁, sonra T₂** uygulanır (fonksiyonlardaki gibi sağdan sola). Dönüşümlerin bileşkesi genel olarak değişmeli değildir: önce öteleme sonra yansıma ile önce yansıma sonra öteleme farklı sonuç verebilir.

### İki yansımanın bileşkesi

Bu, konunun en önemli teorik sonucudur:

- **Paralel iki doğruya göre** art arda yansıma, doğrulara dik doğrultuda, aralarındaki uzaklığın **iki katı** kadar ötelemedir (birinci doğrudan ikinciye doğru).
- **Kesişen iki doğruya göre** art arda yansıma, kesişim noktası etrafında, doğrular arasındaki açının **iki katı** kadar dönmedir.
- Aynı doğruya göre iki kez yansıma birim dönüşümdür (her nokta yerinde kalır).

Örneğin x eksenine (y = 0) ve y = x doğrusuna göre art arda yansıma, aradaki açı 45° olduğundan orijin etrafında 90° dönmedir. Dik iki doğruya göre yansıma ise kesişim noktasına göre 180° dönmedir (Örnek 4'teki gibi).

:::ornek Örnek 10 — Paralel doğrulara göre yansıma
P(2, 5) noktası önce y = 1 doğrusuna, sonra y = −3 doğrusuna göre yansıtılıyor. Bu iki yansımanın bileşkesi hangi ötelemeye eşittir ve P'nin son görüntüsü nedir?

A) (0, −4) ötelemesi; (2, 1)
B) (0, −8) ötelemesi; (2, −3)
C) (0, 8) ötelemesi; (2, 13)
D) (0, −8) ötelemesi; (2, −11)
E) (−8, 0) ötelemesi; (−6, 5)
---
Doğrular arasındaki uzaklık 4'tür; birinci doğrudan (y = 1) ikinciye (y = −3) doğru yön aşağıdır. Öteleme vektörü (0, −8).

P'nin görüntüsü (2, 5 − 8) = **(2, −3)**, yanıt **B**. Adım adım: y = 1'e göre (2, 2 − 5) = (2, −3); bu nokta y = −3 doğrusunun üzerinde olduğundan ikinci yansımada yerinde kalır ✓.

A seçeneği iki katı almayı unutmaktır; C seçeneği yönü ters almaktır.
:::

:::ornek Örnek 11 — Dönme ile yansımanın bileşkesi
Bir nokta önce orijin etrafında pozitif yönde 90° döndürülüyor, sonra y eksenine göre yansıtılıyor. Bu bileşke tek bir dönüşüm olarak aşağıdakilerden hangisidir?

A) x eksenine göre yansıma
B) Orijine göre yansıma
C) y = x doğrusuna göre yansıma
D) y = −x doğrusuna göre yansıma
E) Orijin etrafında 270° dönme
---
90° dönme: (x, y) → (−y, x). y eksenine göre yansıma: (−y, x) → (y, x). Sonuç **y = x doğrusuna göre yansıma**, yanıt **C**.

Bir dönme ile bir yansımanın bileşkesi yönelimi tersine çevirdiğinden yine bir yansımadır; bu, E seçeneğini (dönme yönelimi korur) baştan eler. Sırayı ters çevirmek (önce yansıma, sonra dönme) (x, y) → (−x, y) → (−y, −x) verir: y = −x'e göre yansıma.
:::

### Tekrarlanan dönüşümler

Orijin etrafında 90°'lik dönme 4 kez uygulanınca başa dönülür; bu nedenle n kez uygulama n'nin 4'e bölümünden kalana göre belirlenir. Genel olarak θ kadar dönme, 360°/θ bir tam sayıysa o kadar adımda başa döner.

**Sınav ipucu:** Bileşke sorularında önce yönelime bakın: çift sayıda yansıma yönelimi korur (sonuç öteleme ya da dönmedir), tek sayıda yansıma tersine çevirir (sonuç yansımadır ya da kayma-yansımadır). Bu gözlem seçeneklerin yarısını hesap yapmadan eler.

## 6. Uygulamalar

### Kare ve eşkenar üçgen köşeleri

- **Kare:** A ve B biliniyor, köşeler saatin tersi yönünde sıralanıyorsa AB vektörü pozitif yönde 90° döndürülür: D = A + R₉₀(B − A), C = B + R₉₀(B − A).
- **Eşkenar üçgen:** B, A etrafında 60° döndürülür: C = A + R₆₀(B − A).

:::ornek Örnek 12 — Karenin dördüncü köşesi
ABCD karesinin köşeleri saatin tersi yönünde sıralanmıştır. A(2, 0) ve B(5, 4) olduğuna göre C köşesi aşağıdakilerden hangisidir?

A) (−2, 3)
B) (9, 1)
C) (1, 7)
D) (8, 8)
E) (6, −3)
---
AB = (3, 4). Pozitif yönde 90° dönme: (−4, 3). C = B + (−4, 3) = **(1, 7)**, yanıt **C**.

A seçeneği D köşesidir: A + (−4, 3) = (−2, 3). B seçeneği negatif yönde dönmeyle bulunan köşedir: (5, 4) + (4, −3); bu durumda köşeler saat yönünde sıralanırdı. Kenar denetimi: |BC| = √(16 + 9) = 5 = |AB| ✓.
:::

:::ornek Örnek 13 — Eşkenar üçgenin köşesi
A(0, 0) ve B(2, 2) noktaları veriliyor. B noktası A etrafında pozitif yönde 60° döndürülerek C noktası elde ediliyor. C noktası aşağıdakilerden hangisidir?

A) (1 − √3, 1 + √3)
B) (1 + √3, 1 − √3)
C) (√3 − 1, √3 + 1)
D) (2, 2√3)
E) (1, √3)
---
x' = 2 cos 60° − 2 sin 60° = 1 − √3; y' = 2 sin 60° + 2 cos 60° = √3 + 1. C = **(1 − √3, 1 + √3)**, yanıt **A**.

B seçeneği negatif yönde dönmedir. Denetim: |AC|² = (1 − √3)² + (1 + √3)² = 8 = |AB|² ✓. E seçeneği (2, 0) gibi x ekseni üzerindeki bir noktayı döndürmüş gibi hesaplamaktır.
:::

### Yansıma ile en kısa yol

A ve B noktaları bir d doğrusunun aynı tarafındaysa ve d üzerinde |AP| + |PB| toplamını en küçük yapan P aranıyorsa, A'nın d'ye göre yansıması A' alınır. Her P için |AP| = |A'P| olduğundan toplam en az |A'B| olur ve P, A'B doğru parçasının d'yi kestiği noktadır. Bu yöntem fizikteki ışığın yansıma yasasıyla aynı fikre dayanır: geliş açısı yansıma açısına eşittir.

:::ornek Örnek 14 — En kısa yol
A(1, 2) ve B(5, 1) noktaları ile x ekseni üzerinde değişen bir P noktası veriliyor. |AP| + |PB| toplamının en küçük değeri kaçtır?

A) √17
B) 4
C) 5
D) 3√2
E) 6
---
A'nın x eksenine göre yansıması A'(1, −2). En küçük değer |A'B| = √((5 − 1)² + (1 + 2)²) = √(16 + 9) = **5**, yanıt **C**.

A seçeneği |AB| = √(16 + 1) uzaklığıdır; P eksen üzerinde olmak zorunda olduğundan bu değere ulaşılamaz. B seçeneği yalnız yatay farkı almaktır.
:::

:::dikkat Sık yapılan hata: Bileşkede sırayı ters uygulamak
"T₂∘T₁" ya da "önce …, sonra …" ifadelerinde işlem sırası soruyu belirler. Yansıma ile öteleme, yansıma ile dönme ya da farklı merkezli dönmeler genelde değişmeli değildir. Seçeneklerde ters sıranın sonucu neredeyse her zaman bulunur; ara sonuçları sırasıyla yazın.
:::

**Sınav ipucu:** Kare ve eşkenar üçgen sorularında "köşeler saatin tersi yönünde" ifadesi dönme yönünü belirler. Bu ifade yoksa genellikle iki çözüm vardır ve soru ek bir koşul (ör. "birinci bölgede") verir; bu koşulu bulduğunuz iki aday noktayla denetleyin.

## 7. Özet Tablo

| Dönüşüm | Kural |
|---|---|
| Öteleme u = (a, b) | (x + a, y + b) |
| x eksenine göre yansıma | (x, −y) |
| y eksenine göre yansıma | (−x, y) |
| Orijine göre yansıma | (−x, −y) |
| y = x / y = −x | (y, x) / (−y, −x) |
| x = a / y = b | (2a − x, y) / (x, 2b − y) |
| M noktasına göre | 2M − P |
| Genel doğru | Dik ayak H; P' = 2H − P |
| Orijin, 90° / 180° / 270° | (−y, x) / (−x, −y) / (y, −x) |
| Orijin, θ | (x cos θ − y sin θ, x sin θ + y cos θ) |
| M merkezli dönme | M + R(P − M) |
| Paralel doğrulara göre iki yansıma | 2d kadar öteleme |
| Kesişen doğrulara göre iki yansıma | 2α kadar dönme |

:::akilda Akılda kalsın
**Öteleme ekler, yansıma aynalar, dönme çevirir; üçü de uzunluğu korur.** Pozitif yön saatin tersidir ve 90° dönme (−y, x)'tir. Doğruya göre yansımada dik ayak yolun yarısıdır. İki yansıma ya öteleme ya dönmedir; hangisi olduğunu doğruların paralel ya da kesişen olması belirler.
:::

**Sınav ipucu:** Tabloyu her satır için (2, 1) gibi tek bir noktayla deneyerek tekrar edin. Sınavda kuralı hatırlamakta tereddüt ederseniz aynı küçük sağlamayı yapmanız yeterlidir.

## 8. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Noktanın görüntüsü:** Öteleme, eksen/doğru/nokta yansıması, özel açılı dönme.
2. **Ters yönde çalışma:** Görüntüsü verilen noktanın kendisini bulma; dönüşüm geri alınır.
3. **Genel doğruya göre yansıma:** Dik ayak ve 2H − P.
4. **Genel açılı ya da başka merkezli dönme:** Formül, kutupsal düşünce, merkezi orijine taşıma.
5. **Doğru, parabol ve çemberin dönüşümü:** Denklemde değişken değiştirme ya da iki nokta/merkez taşıma.
6. **Bileşke:** Sıra, iki yansımanın sonucu, tekrarlanan dönüşüm (kalan alma).
7. **Korunan nicelikler:** Alan, uzunluk, ağırlık merkezi, yönelim; öncüllü sorular.
8. **Uygulama:** Kare/eşkenar üçgen köşesi, en kısa yol, dönme merkezini bulma.

### Zaman kazandıran stratejiler

- **Sağlama noktası:** Her kuralı (1, 0) ya da soruda verilen basit bir noktayla deneyin.
- **Uzaklık testi:** Dönmede merkeze, yansımada doğruya uzaklık korunur; seçenekleri bu testle eleyin.
- **Yönelim testi:** Bileşkenin dönme mi yansıma mı olduğunu yansıma sayısının tek ya da çift olmasından anlayın.
- **Kutupsal düşünce:** Genel açılı dönmede noktanın orijine uzaklığı ve açısı tanıdık değerlerse (30°, 45°, 60°) formül yerine açı ekleyin.

### Çalışma önerisi

- Trigonometri konusundaki toplam formüllerini dönme formülüyle birlikte tekrar edin; formülün nereden geldiğini bilmek işaret hatalarını önler.
- Fonksiyon grafiklerinin dönüşümleri (y = f(x − a) + b, y = −f(x), y = f(−x)) ile bu konudaki kuralları karşılaştırarak çalışın; ikisi aynı fikrin farklı dilleridir.
- Çemberin analitik incelemesi konusunda çember denklemlerini öteleme ve dönme sorularıyla birleştirin.

**Sınav ipucu:** AYT'de dönüşüm soruları çoğu zaman bir analitik geometri sorusunun içine gömülür (ör. döndürülmüş doğrunun eksenlerle oluşturduğu üçgenin alanı). Önce dönüşümü uygulayın, sonra analitik geometri bilginizle ikinci adımı tamamlayın; iki adımı birbirine karıştırmayın.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın dönüşümler ünitesinde yer alan analitik düzlemde öteleme, yansıma ve dönme ile bunların bileşkelerine ilişkin kazanımlar ve ÖSYM'nin YKS AYT Matematik (geometri) kapsamı esas alınarak yerleşik matematik bilgisi doğrultusunda özgün olarak hazırlanmıştır. Genel doğruya göre yansıma formülü ve genel açılı dönme formülü, programın temel dönüşüm kazanımlarının analitik genellemesi olarak verilmiştir. 2024'ten itibaren 9–11. sınıflarda Türkiye Yüzyılı Maarif Modeli programı uygulandığından konunun sınıf düzeyindeki yeri değişebilir; güncel ÖSYM kılavuzu takip edilmelidir. Örnek soruların tamamı özgündür ve sayısal sonuçları ayrıca hesaplanarak doğrulanmıştır.
:::
