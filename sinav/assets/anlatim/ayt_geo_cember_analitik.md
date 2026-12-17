:::bilgi Bu konuda neler öğreneceksiniz?
- Çemberin merkezil denklemi; merkezi ve yarıçapı verilen, çapı verilen, eksenlere teğet olan çemberler
- Genel çember denklemi; merkez ve yarıçapı bulma, bir denklemin çember belirtme koşulları
- Üç noktadan geçen ve merkezi bir doğru üzerinde olan çemberin denklemi
- Bir noktanın çembere göre konumu; noktanın çembere en yakın ve en uzak uzaklığı
- Doğru ile çemberin birbirine göre durumları, kiriş uzunluğu, parametreli kesişme soruları
- Teğet denklemi: çember üzerindeki noktada, eğimi verilen, dış noktadan çizilen teğetler; teğet uzunluğu
- İki çemberin birbirine göre durumu ve ortak kiriş; çember üzerinde en büyük–en küçük değer
:::

Çember, düzlemde sabit bir noktaya (merkez) eşit uzaklıktaki noktaların kümesidir. Sentetik geometride açı ve uzunluk ilişkileriyle incelenen bu tanım, analitik geometride **iki nokta arasındaki uzaklık formülünün** bir denkleme dönüşmesidir. Bu konu, uzaklık formülü, doğru denklemi, noktanın doğruya uzaklığı ve ikinci dereceden denklemlerin diskriminantı gibi daha önce öğrendiğiniz araçları bir araya getirir. Bu nedenle her bölümde hangi aracı kullandığımızı açıkça belirteceğiz.

## 1. Çemberin Merkezil Denklemi

### Tanımdan denkleme

Merkezi M(a, b), yarıçapı r olan çember üzerindeki her P(x, y) noktası için |MP| = r'dir. Uzaklık formülü yazılıp kare alınırsa:

**(x − a)² + (y − b)² = r²**

Merkez orijindeyse denklem **x² + y² = r²** olur ve bu çembere merkezil çember de denir.

Okuma kuralları:
- Parantez içindeki işaret merkez koordinatının **tersidir**: (x + 3)² → a = −3.
- Sağ taraf **r²**'dir: (x − 1)² + y² = 7 çemberinin yarıçapı √7'dir.

### Özel konumlu çemberler

| Durum | Koşul |
|---|---|
| x eksenine teğet | r = ∣b∣ |
| y eksenine teğet | r = ∣a∣ |
| İki eksene de teğet | ∣a∣ = ∣b∣ = r |
| Orijinden geçer | a² + b² = r² |
| Çapın uçları A, B | Merkez AB'nin orta noktası, r = ∣AB∣/2 |
| Dik üçgenin çevrel çemberi | Hipotenüs çaptır |

:::ornek Örnek 1 — Çapı verilen çember
A(−3, 2) ve B(5, 8) noktaları bir çemberin çapının uç noktalarıdır. Bu çemberin denklemi aşağıdakilerden hangisidir?

A) x² + y² − 2x − 10y + 1 = 0
B) x² + y² + 2x + 10y + 1 = 0
C) x² + y² − 2x − 10y − 24 = 0
D) x² + y² − 2x − 10y + 26 = 0
E) x² + y² − 4x − 10y + 1 = 0
---
Merkez AB'nin orta noktası: M(1, 5). |AB| = √(64 + 36) = 10, r = 5.

(x − 1)² + (y − 5)² = 25 → x² − 2x + 1 + y² − 10y + 25 − 25 = 0 → **x² + y² − 2x − 10y + 1 = 0**, yanıt **A**.

C seçeneği (y − 5)² açılımındaki 25'i yazmayı unutmaktan (1 − 25 = −24), D seçeneği r²'yi çıkarmamaktan (1 + 25 = 26) doğar. B ise merkezi (−1, −5) almaktır. Denetim: A(−3, 2) denklemi sağlar: 9 + 4 + 6 − 20 + 1 = 0 ✓.
:::

:::ornek Örnek 2 — İki eksene teğet ve noktadan geçen çember
Birinci bölgede bulunan ve her iki koordinat eksenine teğet olan çemberler P(2, 1) noktasından geçmektedir. Bu koşulları sağlayan çemberlerin yarıçaplarının toplamı kaçtır?

A) 4
B) 5
C) 6
D) 7
E) 8
---
İki eksene teğet ve birinci bölgedeki çemberin merkezi (r, r)'dir. P üzerinde ise (2 − r)² + (1 − r)² = r² → r² − 6r + 5 = 0 → r = 1 ya da r = 5.

Her iki değer de uygundur (merkezler (1, 1) ve (5, 5)); yarıçaplar toplamı **6**, yanıt **C**.

Kısa yol: ikinci dereceden denklemin kökler toplamı −(−6)/1 = 6. B seçeneği yalnız büyük çemberi bulmaktır; soru "çemberler" dediğinde birden çok çözüm olabileceğini düşünün.
:::

**Sınav ipucu:** "Eksene teğet" ifadesini gördüğünüz anda yarıçapı merkezin bir koordinatına bağlayın; böylece bilinmeyen sayısı bire iner ve soru tek bir denkleme dönüşür.

## 2. Genel Çember Denklemi

### Açılım ve geri dönüş

Merkezil denklem açılırsa

**x² + y² + Dx + Ey + F = 0**

biçimi elde edilir. Burada D = −2a, E = −2b, F = a² + b² − r²'dir. Geri dönmek için:

- **Merkez:** M(−D/2, −E/2)
- **Yarıçap:** r² = (D/2)² + (E/2)² − F, yani r = √(D² + E² − 4F)/2

Pratikte tam kareye tamamlamak hem formülü hatırlatır hem hatayı önler: x² + y² − 6x + 4y − 3 = 0 → (x − 3)² − 9 + (y + 2)² − 4 − 3 = 0 → (x − 3)² + (y + 2)² = 16.

### Bir denklemin çember belirtme koşulları

Ax² + By² + Cxy + Dx + Ey + F = 0 denkleminin çember belirtmesi için:

1. **A = B ≠ 0** (x² ve y²'nin katsayıları eşit),
2. **C = 0** (xy terimi yok),
3. A = B = 1 yapıldıktan sonra **D² + E² − 4F > 0**.

Üçüncü koşulda eşitlik varsa denklem yalnız bir noktayı (merkezi) belirtir; negatifse hiçbir gerçek nokta denklemi sağlamaz.

:::ornek Örnek 3 — Merkez ve yarıçap
x² + y² + 8x − 2y − 8 = 0 çemberinin merkezi ve yarıçapı aşağıdakilerin hangisinde birlikte doğru verilmiştir?

A) M(4, −1), r = 5
B) M(−4, 1), r = 5
C) M(−4, 1), r = 3
D) M(−8, 2), r = 5
E) M(−4, 1), r = 25
---
Merkez (−8/2, −(−2)/2) = (−4, 1). r² = 16 + 1 − (−8) = 25, r = 5. Yanıt **B**.

C seçeneği F'nin işaretini yanlış alıp 16 + 1 − 8 = 9 hesaplamaktan doğar: F = −8 olduğundan −F = +8'dir. A seçeneği merkezin işaretini değiştirmeyi unutmaktır; D seçeneği 2'ye bölmeyi unutmaktır.
:::

:::ornek Örnek 4 — Yarıçapı verilen parametre
x² + y² − 6x + 2y + k = 0 çemberinin yarıçapı 2 birim olduğuna göre k kaçtır?

A) 2
B) 4
C) 6
D) 8
E) 10
---
r² = 9 + 1 − k = 10 − k = 4 → k = **6**, yanıt **C**.

E seçeneği k'yi r² = 0 (nokta çember) durumuyla karıştırmaktır. D seçeneği r² yerine r yazıp 10 − k = 2 denklemini çözmekten doğar.
:::

:::dikkat Sık yapılan hata: F'nin işaretini karıştırmak
r² = (D/2)² + (E/2)² − F formülünde F denklemdeki sabit terimin kendisidir ve **çıkarılır**. Denklem "… − 8 = 0" ise F = −8'dir ve r²'ye 8 eklenir. Öğrencilerin büyük kısmı sabit terimi işaretsiz düşünüp yanlış yarıçap bulur. Tam kareye tamamlayarak çalışırsanız bu hata kendiliğinden ortadan kalkar.
:::

**Sınav ipucu:** "Denklem bir çember belirttiğine göre" ifadesi gizli bir koşuldur: D² + E² − 4F > 0. Parametreli sorularda bu koşulu ayrıca yazın; seçeneklerde genellikle sınır değeri (nokta çember) bulunur.

## 3. Üç Noktadan ve Koşullu Merkezden Geçen Çember

Doğrusal olmayan üç nokta tek bir çember belirler. Merkez, iki kirişin **orta dikmelerinin** kesişimidir. Üç yöntem vardır:

1. **Orta dikme yöntemi:** İki noktanın apsisleri ya da ordinatları eşitse orta dikme yatay ya da düşey bir doğrudur; merkez bir koordinatı hemen belli olur.
2. **Eşit uzaklık yöntemi:** M(a, b) alınır; |MA|² = |MB|² ve |MA|² = |MC|² denklemleri çözülür.
3. **Genel denklem yöntemi:** D, E, F bilinmeyen alınır; üç nokta denklemde yerine konur, doğrusal sistem çözülür.

Dik üçgende ise iş daha kolaydır: hipotenüs çaptır.

Merkezin bir doğru üzerinde olduğu ve iki noktadan geçtiği söylenirse merkez, bu doğru ile iki noktanın orta dikmesinin kesişimidir.

:::ornek Örnek 5 — Dik üçgenin çevrel çemberi
A(1, 1), B(7, 1) ve C(1, 9) noktalarından geçen çemberin merkezi ve yarıçapı aşağıdakilerin hangisinde birlikte doğru verilmiştir?

A) (4, 5) ve 5
B) (4, 5) ve 10
C) (3, 4) ve 5
D) (4, 4) ve 5
E) (4, 5) ve √41
---
AB yatay, AC düşeydir; A köşesindeki açı 90°'dir. Hipotenüs BC çaptır: merkez BC'nin orta noktası (4, 5), |BC| = √(36 + 64) = 10, r = 5. Yanıt **A**.

B seçeneği çapı yarıçap sanmaktır. Denetim: merkezin A'ya uzaklığı √(9 + 16) = 5 ✓. C seçeneğindeki (3, 4) noktasının A'ya uzaklığı √13, B'ye uzaklığı 5 olduğundan bu nokta merkez olamaz; çevrel çemberin merkezi üç köşeye eşit uzaklıktadır.
:::

**Sınav ipucu:** Üç nokta verildiğinde önce aralarında yatay ya da düşey olan bir çift arayın. Varsa orta dikme hemen yazılır ve merkezin bir koordinatı bedavaya gelir.

## 4. Noktanın Çembere Göre Konumu

P(x₀, y₀) noktası ile (x − a)² + (y − b)² = r² çemberi için k = (x₀ − a)² + (y₀ − b)² hesaplanır:

| k ile r² | Konum |
|---|---|
| k < r² | P iç bölgede |
| k = r² | P çemberin üzerinde |
| k > r² | P dış bölgede |

Genel denklemde x₀² + y₀² + Dx₀ + Ey₀ + F değerinin negatif, sıfır ya da pozitif olması aynı bilgiyi verir.

### Noktanın çembere uzaklığı

P ile merkez arasındaki uzaklık |MP| olsun. Çember üzerindeki noktaların P'ye uzaklıkları:

- P dışarıdaysa: en yakın |MP| − r, en uzak |MP| + r.
- P içerideyse: en yakın r − |MP|, en uzak r + |MP|.

En yakın ve en uzak noktalar MP doğrusu üzerindedir.

:::ornek Örnek 6 — En yakın ve en uzak uzaklık
P(7, −3) noktası ile (x − 1)² + (y − 5)² = 9 çemberi veriliyor. Çember üzerindeki noktaların P'ye uzaklıklarının en küçüğü m, en büyüğü n olduğuna göre m + n toplamı kaçtır?

A) 13
B) 16
C) 18
D) 20
E) 26
---
|MP| = √(36 + 64) = 10, r = 3. P dışarıdadır: m = 7, n = 13. m + n = **20**, yanıt **D**.

Kısa yol: m + n = 2|MP| (P dışarıdaysa). A seçeneği yalnız n'yi vermektir; E seçeneği ise 2(|MP| + r) gibi her iki uzaklığı da en uzak noktaya göre hesaplamaktır.
:::

**Sınav ipucu:** Parametreli konum sorularında (ör. "P(k, 3) noktası çemberin içindedir") eşitsizliği kesin (<) yazın ve hem apsis hem ordinat katkısını hesaba katın; uç değerlerde nokta çemberin üzerindedir.

## 5. Doğru ile Çemberin Birbirine Göre Durumu

### Uzaklık yöntemi

Merkez M(a, b), doğru Ax + By + C = 0 olsun. Merkezin doğruya uzaklığı

**d = |Aa + Bb + C| / √(A² + B²)**

| d ile r | Durum | Ortak nokta |
|---|---|---|
| d < r | Kesen | 2 |
| d = r | Teğet | 1 |
| d > r | Kesmez | 0 |

### Diskriminant yöntemi

Doğru denkleminden y (ya da x) çekilip çember denkleminde yerine konur; ikinci dereceden denklemin Δ'sı pozitifse 2, sıfırsa 1, negatifse 0 ortak nokta vardır. Kesim noktalarının koordinatları istendiğinde bu yöntem zorunludur; yalnız durum soruluyorsa uzaklık yöntemi daha hızlıdır.

### Kiriş uzunluğu

Merkezden kirişe inilen dikme kirişi ortalar. Yarım kiriş, yarıçap ve d ile bir dik üçgen oluşturur:

**Kiriş = 2√(r² − d²)**

:::ornek Örnek 7 — Parametreli kesişme
k bir tam sayı olmak üzere x + y = k doğrusu x² + y² = 8 çemberini iki farklı noktada kesmektedir. k'nin alabileceği kaç farklı değer vardır?

A) 5
B) 7
C) 8
D) 9
E) 11
---
d = |k|/√2 < √8 = 2√2 → |k| < 4 → k ∈ {−3, −2, …, 3}: **7** değer, yanıt **B**.

D seçeneği k = ±4 değerlerini de saymaktır; bu değerlerde doğru çembere teğettir (tek ortak nokta). A seçeneği |k| < 3 gibi √2 paydasını unutmaktan doğar.
:::

:::ornek Örnek 8 — Kiriş uzunluğu
x² + y² − 2x + 4y − 20 = 0 çemberinin 4x − 3y + 5 = 0 doğrusu üzerinde ayırdığı kirişin uzunluğu kaç birimdir?

A) 4
B) 6
C) 8
D) 10
E) 2√21
---
Merkez (1, −2), r² = 1 + 4 + 20 = 25, r = 5. d = |4 + 6 + 5|/5 = 3.

Kiriş = 2√(25 − 9) = 2·4 = **8**, yanıt **C**.

A seçeneği yarım kiriştir. D seçeneği kirişi çap sanmaktır. 2√21 ise d = 2 alınmış bir hesaptır (√(25 − 4)); uzaklık formülündeki paydayı unutmamak gerekir.
:::

:::dikkat Sık yapılan hata: Uzaklık formülünde paydayı ya da merkezi unutmak
d formülüne merkezin koordinatları yazılır, orijin değil (merkez orijin olmadıkça). Ayrıca payda √(A² + B²)'dir; y = x + k gibi doğrular önce x − y + k = 0 biçimine getirilmeli ve payda √2 alınmalıdır. Seçeneklerde paydası unutulmuş sonuç hemen her zaman bulunur.
:::

**Sınav ipucu:** "Kaç noktada keser?" sorusunda önce doğrunun bilinen bir noktadan geçip geçmediğine bakın. Doğru (ya da doğru demeti) çemberin iç bölgesindeki bir noktadan geçiyorsa her durumda iki noktada keser; hesap gerekmez.

## 6. Teğet Denklemleri

### Çember üzerindeki noktada teğet

Teğet, değme noktasındaki yarıçapa diktir. Bu dikliğin analitik karşılığı şu formüllerdir:

- x² + y² = r² çemberine P(x₀, y₀)'da: **x₀x + y₀y = r²**
- (x − a)² + (y − b)² = r² çemberine P(x₀, y₀)'da: **(x₀ − a)(x − a) + (y₀ − b)(y − b) = r²**

Formülü kullanmadan önce P'nin gerçekten çember üzerinde olduğunu denetleyin; dışarıdaki bir noktaya bu formül uygulanırsa teğet değil, başka bir doğru (kutup doğrusu) elde edilir.

:::ornek Örnek 9 — Genel çemberde teğet
x² + y² − 4x + 2y − 20 = 0 çemberine üzerindeki P(5, 3) noktasında çizilen teğetin denklemi aşağıdakilerden hangisidir?

A) 3x + 4y − 27 = 0
B) 4x − 3y − 11 = 0
C) 3x + 4y − 25 = 0
D) 5x + 3y − 25 = 0
E) 3x − 4y − 3 = 0
---
Merkez (2, −1), r² = 4 + 1 + 20 = 25. P üzerinde mi? (5 − 2)² + (3 + 1)² = 9 + 16 = 25 ✓.

Teğet: 3(x − 2) + 4(y + 1) = 25 → 3x + 4y − 2 − 25 = 0 → **3x + 4y − 27 = 0**, yanıt **A**.

B seçeneği MP doğrultusuna dik değil, MP'nin kendisini taşıyan doğrudur (eğimi 4/3). C seçeneği formülü merkezi kaydırmadan uygulamak gibi bir sabit hatasıdır; P bu doğruyu sağlamaz (15 + 12 − 25 ≠ 0). D ise x₀x + y₀y = r² formülünü genel çembere uygulamaktır.
:::

### Eğimi verilen teğetler

Eğimi m olan teğetler y = mx + n alınır ve d = r koşuluyla n bulunur. Her eğim için iki teğet vardır ve bunlar merkeze göre simetriktir.

:::ornek Örnek 10 — Paralel teğetler
x² + y² = 5 çemberine teğet olan ve y = 2x doğrusuna paralel olan doğruların denklemleri aşağıdakilerden hangisidir?

A) y = 2x ± 5
B) y = 2x ± √5
C) y = 2x ± 5√5
D) y = 2x ± 10
E) y = −x/2 ± 5
---
y = 2x + n → 2x − y + n = 0. d = |n|/√5 = √5 → |n| = 5. Teğetler **y = 2x ± 5**, yanıt **A**.

B seçeneği payda √5'i unutmaktır (|n| = r). E seçeneği diklikle paralelliği karıştırmaktır.
:::

### Dış noktadan çizilen teğetler

Dış bir P noktasından çembere iki teğet çizilir; teğet parçaları eşittir. M merkez, T değme noktası olmak üzere MTP dik üçgendir:

**t² = |MP|² − r²**

Pratikte bu değer, P'nin koordinatlarının genel denklemin sol tarafına yazılmasıyla doğrudan bulunur (noktanın çembere göre kuvveti). Teğetler arasındaki açının yarısı α ise sin α = r/|MP|'dir.

:::ornek Örnek 11 — Teğet uzunluğu
P(4, 5) noktasından x² + y² − 2x + 4y − 4 = 0 çemberine çizilen teğet parçasının uzunluğu kaç birimdir?

A) 5
B) 6
C) 7
D) 3√5
E) √58
---
P'yi denklemin sol tarafına yazalım: 16 + 25 − 8 + 20 − 4 = 49. t = **7**, yanıt **C**.

Geometrik denetim: merkez (1, −2), r² = 1 + 4 + 4 = 9; |MP|² = 9 + 49 = 58; t² = 58 − 9 = 49 ✓. E seçeneği merkeze uzaklıktır.
:::

**Sınav ipucu:** Teğet sorularında her zaman "teğet ⟂ yarıçap" dik üçgenini düşünün. Teğet uzunluğu, değme noktası, teğetler arası açı ve teğetlik koşulu bu tek dik üçgenden çıkar.

## 7. İki Çemberin Birbirine Göre Durumu

Merkezler arası uzaklık d, yarıçaplar r₁ ≥ r₂ olsun:

| Koşul | Durum | Ortak nokta |
|---|---|---|
| d > r₁ + r₂ | Ayrık, birbirinin dışında | 0 |
| d = r₁ + r₂ | Dıştan teğet | 1 |
| r₁ − r₂ < d < r₁ + r₂ | İki noktada kesişir | 2 |
| d = r₁ − r₂ | İçten teğet | 1 |
| d < r₁ − r₂ | Biri diğerinin içinde | 0 |
| d = 0 | Eş merkezli | 0 (r₁ ≠ r₂) |

### Ortak kiriş

Kesişen iki çemberin genel denklemleri (x² ve y² katsayıları 1 yapılmış olarak) taraf tarafa çıkarılırsa ikinci dereceden terimler yok olur; kalan doğrusal denklem **ortak kirişi taşıyan doğrudur**. Ortak kiriş, merkezleri birleştiren doğruya diktir.

:::ornek Örnek 12 — Kesişme koşulu
(x − 1)² + (y − 2)² = 4 ve (x − 4)² + (y − 6)² = r² çemberleri iki farklı noktada kesiştiğine göre r'nin alabileceği kaç farklı tam sayı değeri vardır?

A) 2
B) 3
C) 4
D) 5
E) 6
---
d = √(9 + 16) = 5, r₁ = 2. Kesişme: |r − 2| < 5 < r + 2 → r > 3 ve −3 < r < 7 → 3 < r < 7. Tam sayılar 4, 5, 6: **3** değer, yanıt **B**.

D seçeneği uçları (3 ve 7) dahil etmektir; r = 3'te dıştan, r = 7'de içten teğettirler.
:::

:::ornek Örnek 13 — Ortak kiriş uzunluğu
x² + y² = 25 ve x² + y² − 10x = 0 çemberlerinin ortak kirişinin uzunluğu kaç birimdir?

A) 5
B) 5√2
C) 5√3
D) 10
E) 5√3/2
---
Denklemler çıkarılır: 10x − 25 = 0 → x = 5/2. Birinci çemberde x = 5/2: y² = 25 − 25/4 = 75/4 → y = ±5√3/2.

Kiriş uzunluğu 2·(5√3/2) = **5√3**, yanıt **C**.

E seçeneği yarım kiriştir. İkinci çember (x − 5)² + y² = 25'tir; iki çemberin yarıçapları 5 ve merkezler arası uzaklık 5 olduğundan merkezler ve kesim noktaları iki eşkenar üçgen oluşturur; bu da sonucu doğrular (eşkenar üçgen yüksekliğinin iki katı).
:::

**Sınav ipucu:** İki çember sorularında ilk iş d'yi hesaplamaktır. Sonra r₁ + r₂ ve |r₁ − r₂| değerlerini sayı doğrusuna yerleştirin; d'nin hangi aralıkta olduğu durumu doğrudan verir.

## 8. Çember Üzerinde En Büyük ve En Küçük Değer

Çember üzerindeki (x, y) noktaları için ax + by ifadesinin alabileceği değerler, ax + by = c paralel doğrularının çemberi kestiği c değerleridir. Uç değerler doğrunun teğet olduğu durumlarda alınır:

**c = (merkezdeki değer) ± r·√(a² + b²)**

Benzer şekilde, çember üzerindeki noktaların bir doğruya uzaklığı d − r ile d + r arasında değişir (d > r iken).

:::ornek Örnek 14 — Doğrusal ifadenin en büyük değeri
(x − 2)² + (y − 1)² = 8 çemberi üzerindeki (x, y) noktaları için x + y toplamının alabileceği en büyük değer kaçtır?

A) 3
B) 5
C) 3 + 2√2
D) 7
E) 11
---
Merkezde x + y = 3. r = 2√2, √(1² + 1²) = √2. En büyük değer 3 + 2√2·√2 = 3 + 4 = **7**, yanıt **D**.

C seçeneği √(a² + b²) çarpanını unutmaktır. Denetim: en büyük değer, merkezden (1, 1) doğrultusunda r kadar gidilen (4, 3) noktasında alınır: 4 + 3 = 7 ✓.
:::

:::dikkat Sık yapılan hata: Çember üzerindeki noktayı merkezle karıştırmak
"Çember üzerindeki noktalar için en büyük değer" sorularında merkezdeki değer yalnız başlangıç noktasıdır. Merkezde hesaplanan değeri cevap sanmak ya da r'yi ekleyip √(a² + b²) çarpanını unutmak en sık yapılan iki hatadır.
:::

**Sınav ipucu:** Bu tür sorularda cevabı bulduktan sonra uç değerin alındığı noktayı da hesaplayıp (merkez + r·birim normal) ifadeye yazın; bu sağlama 15 saniye sürer ve hatayı kesin olarak yakalar.

## 9. Özet Tablo

| Konu | Kural |
|---|---|
| Merkezil denklem | (x − a)² + (y − b)² = r² |
| Genel denklem | x² + y² + Dx + Ey + F = 0 |
| Merkez / yarıçap | (−D/2, −E/2); r² = (D² + E² − 4F)/4 |
| Çember koşulu | A = B, xy yok, D² + E² − 4F > 0 |
| Eksene teğet | r = ∣b∣ (x ekseni), r = ∣a∣ (y ekseni) |
| Nokta konumu | Yerine koy, r² ile karşılaştır |
| Doğru–çember | d ile r |
| Kiriş | 2√(r² − d²) |
| Teğet (üzerindeki nokta) | (x₀ − a)(x − a) + (y₀ − b)(y − b) = r² |
| Teğet uzunluğu | t² = ∣MP∣² − r² |
| İki çember | d ile r₁ + r₂ ve ∣r₁ − r₂∣ |
| Ortak kiriş | Denklemler çıkarılır |
| ax + by uç değeri | Merkezdeki değer ± r√(a² + b²) |

:::akilda Akılda kalsın
**Çemberde her soru bir uzaklık sorusudur.** Noktanın konumu → merkeze uzaklık; doğrunun durumu → merkezin doğruya uzaklığı; iki çember → merkezler arası uzaklık; teğet → yarıçapa diklik ve Pisagor. Önce merkezi ve yarıçapı bulun, sonra hangi uzaklığın sorulduğunu belirleyin.
:::

**Sınav ipucu:** Genel denklemle verilen her çemberde ilk satıra merkezi ve r²'yi yazın. AYT'deki çember sorularının büyük kısmı bu iki bilgi doğru bulunduğunda tek adımda biter.

## 10. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Denklem yazma:** Merkez–yarıçap, çap uçları, eksene teğetlik, üç nokta, merkezin bir doğru üzerinde olması.
2. **Genel denklemden okuma:** Merkez, yarıçap, çevre, alan; çember belirtme koşulu ve parametre.
3. **Noktanın konumu:** İç–dış, parametreli tam sayı sayma, en yakın–en uzak uzaklık.
4. **Doğru–çember:** Durum, teğetlik koşulu, kiriş uzunluğu, kesim noktaları, parametreli kesişme.
5. **Teğet:** Üzerindeki noktada denklem, eğimi verilen teğetler, dış noktadan teğet uzunluğu ve açısı, değme noktası.
6. **İki çember:** Durum, teğetlik, kesişme aralığı, ortak kiriş doğrusu ve uzunluğu, eş merkezli çemberlerde halka alanı.
7. **Uç değer:** ax + by ifadesi, doğruya en kısa uzaklık.

### Zaman kazandıran stratejiler

- **Uzaklıkla düşün:** Diskriminant hesabı yerine d ile r karşılaştırması çoğu soruyu üç satırda bitirir.
- **Noktanın kuvveti:** Teğet uzunluğu ve konum sorularında noktayı genel denkleme yazmak tek adımdır.
- **Simetri:** Eksenleri kestiği noktaların toplamı, eğimi aynı iki teğetin simetrisi gibi durumlarda merkezin koordinatı kısa yol sağlar.
- **Sağlama:** Bulduğunuz noktayı (değme noktası, kesim noktası) çember ve doğru denklemlerinin ikisinde de deneyin.

### Çalışma önerisi

- Önce uzaklık formülü ve noktanın doğruya uzaklığı formülünü pekiştirin; bu konunun tüm hesapları bu iki formüle dayanır.
- Sentetik geometrideki çember özelliklerini (teğet ⟂ yarıçap, merkezden kirişe dikme kirişi ortalar, dış noktadan teğetler eşittir) analitik sorularda araç olarak kullanın.
- Dönüşüm geometrisi konusuyla birlikte çalışarak ötelenmiş, yansıtılmış ve döndürülmüş çemberlerin denklemlerini yazın.

**Sınav ipucu:** AYT'de çember soruları genellikle tek bir kavramı değil iki kavramı birleştirir (ör. "teğet olduğuna göre … kirişin uzunluğu"). İlk koşuldan parametreyi bulun, ikinci adımda istenen niceliği hesaplayın; iki adımı ayrı satırlara yazmak işlem hatasını azaltır.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın çemberin analitik incelemesi kazanımları (çember denklemleri, doğru ile çemberin birbirine göre durumları, teğet) ve ÖSYM'nin YKS AYT Matematik (geometri) kapsamı esas alınarak yerleşik matematik bilgisi doğrultusunda özgün olarak hazırlanmıştır. İki çemberin durumu, ortak kiriş ve noktanın kuvveti gibi ayrıntılar sınav hazırlığı amacıyla genişletilmiştir. 2024'ten itibaren 9–11. sınıflarda Türkiye Yüzyılı Maarif Modeli programı uygulandığından konunun sınıf düzeyindeki yeri değişebilir; güncel ÖSYM kılavuzu takip edilmelidir. Örnek soruların tamamı özgündür ve sayısal sonuçları ayrıca hesaplanarak doğrulanmıştır.
:::
