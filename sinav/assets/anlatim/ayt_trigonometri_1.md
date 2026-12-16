:::bilgi Bu konuda neler öğreneceksiniz?
- Yönlü açı, derece-dakika-saniye ve radyan ölçü birimleri; birimler arası dönüşüm, yay uzunluğu
- Bir açının esas ölçüsünü derece ve radyan cinsinden bulma
- Birim çember üzerinde sinüs, kosinüs, tanjant, kotanjant, sekant ve kosekantın tanımı
- Trigonometrik fonksiyonların bölgelere göre işaretleri ve eksen açılarındaki değerleri
- Özel açılar (30°, 45°, 60°) ve tümler açı ilişkileri
- İndirgeme formülleri ve negatif açılar
- Trigonometrik fonksiyonların grafikleri, periyot, genlik ve görüntü kümesi
- Dik üçgende trigonometrik oranlar ve yükselme açısı problemleri
- Sinüs teoremi, kosinüs teoremi ve üçgenin alanı
:::

## 1. Açı Ölçü Birimleri ve Esas Ölçü

### Yönlü açı

Başlangıç noktaları ortak iki ışından biri **başlangıç kenarı**, diğeri **bitim kenarı** olarak sıralandığında **yönlü açı** elde edilir. Matematikte saatin dönme yönünün **tersi pozitif yön**, saat yönü **negatif yön** kabul edilir. Analitik düzlemde başlangıç kenarı pozitif x ekseni alınır; bitim kenarının hangi bölgede kaldığı, açının **bölgesini** belirler.

### Derece ve radyan

- **Derece:** Tam çemberin 360'ta biri 1°'dir. Daha küçük birimler: 1° = 60′ (dakika), 1′ = 60″ (saniye). Bu altmışlık sistem nedeniyle 37,25° = 37°15′ olur, 37°25′ değil.
- **Radyan:** Yarıçap uzunluğundaki yayı gören merkez açının ölçüsü 1 radyandır. Çemberin çevresi 2πr olduğundan tam açı 2π radyandır.

Dönüşüm bağıntısı: **D/180 = R/π.** Sık kullanılan karşılıklar:

| Derece | Radyan |
|---|---|
| 30° | π/6 |
| 45° | π/4 |
| 60° | π/3 |
| 90° | π/2 |
| 120° | 2π/3 |
| 135° | 3π/4 |
| 150° | 5π/6 |
| 180° | π |
| 270° | 3π/2 |

Radyan tanımının doğal sonucu olarak, θ radyanlık merkez açının gördüğü yayın uzunluğu **l = r · θ**, daire diliminin alanı **A = r²θ/2**'dir.

### Esas ölçü

Bir açının ölçüsü 360°'nin (2π'nin) tam katları kadar artırılır ya da azaltılırsa bitim kenarı değişmez. [0°, 360°) aralığındaki karşılığa **esas ölçü** denir.

- Pozitif açıda: açı 360'a bölünür, **kalan** esas ölçüdür. 1210° = 3 · 360° + 130° → esas ölçü 130°.
- Negatif açıda: 360°'nin uygun katı **eklenir.** −1000° + 1080° = 80°.
- Radyanda kπ/n biçiminde: k, **2n**'e bölünür ve kalan alınır. 47π/6 için 47 = 3 · 12 + 11 → 11π/6.

:::ornek Örnek 1 — Radyanda esas ölçü
−29π/4 radyanlık açının esas ölçüsü aşağıdakilerden hangisidir?

A) π/4
B) 3π/4
C) 5π/4
D) 7π/4
E) 3π/2
---
Tam tur 2π = 8π/4'tür. Negatif açıya 8π/4'ün katları eklenir: −29π/4 + 32π/4 = 3π/4. Sonuç [0, 2π) aralığında olduğu için esas ölçü 3π/4'tür.

Sık hata: Önce 29π/4'ün esas ölçüsünü bulup (29 − 24 = 5 → 5π/4) işareti göz ardı etmek. Negatif açının esas ölçüsü 2π − 5π/4 = 3π/4 olur; iki yol aynı sonucu verir. **Doğru cevap: B.**
:::

:::ornek Örnek 2 — Yay uzunluğu ve saat
Bir saatin yelkovanı 12 cm uzunluğundadır. Yelkovanın ucu 20 dakikada kaç cm'lik yay çizer?

A) 4π
B) 6π
C) 8π
D) 12π
E) 24π
---
Yelkovan 60 dakikada tam tur (2π) döner; 20 dakikada turun üçte birini, yani 2π/3 radyan döner.

Yay uzunluğu l = r · θ = 12 · 2π/3 = 8π cm.

Derece ile kontrol: 20 dakika = 120°; l = 2π · 12 · 120/360 = 8π. 24π seçeneği çemberin tamamıdır; 4π ise 60°'lik (10 dakikalık) yaydır. **Doğru cevap: C.**
:::

**Sınav ipucu:** Esas ölçü sorularında negatif açıyı pozitife çevirmeyi unutmayın; radyan sorularında payın paydanın **iki katına** bölünmesi gerektiğini akılda tutun.

## 2. Birim Çember ve Trigonometrik Fonksiyonlar

### Tanımlar

Merkezi orijin, yarıçapı 1 birim olan çembere **birim çember** denir; denklemi x² + y² = 1'dir. θ yönlü açısının bitim kenarı birim çemberi P(x, y) noktasında kessin:

- **cos θ = x** (apsis), **sin θ = y** (ordinat)
- **tan θ = sin θ / cos θ** (cos θ ≠ 0), **cot θ = cos θ / sin θ** (sin θ ≠ 0)
- **sec θ = 1/cos θ**, **csc θ = 1/sin θ**

P noktası çemberin üzerinde olduğundan **sin²θ + cos²θ = 1** temel özdeşliği her θ için geçerlidir. Ayrıca −1 ≤ sin θ ≤ 1 ve −1 ≤ cos θ ≤ 1'dir; tanjant ve kotanjant ise tüm gerçek değerleri alabilir.

Bu özdeşlikten türeyen iki bağıntı da sık kullanılır: 1 + tan²θ = sec²θ ve 1 + cot²θ = csc²θ.

### Bölgelere göre işaretler

| Bölge | Pozitif olanlar |
|---|---|
| I. (0°–90°) | Hepsi |
| II. (90°–180°) | sin, csc |
| III. (180°–270°) | tan, cot |
| IV. (270°–360°) | cos, sec |

### Eksen açılarındaki değerler

| Açı | sin | cos | tan | cot |
|---|---|---|---|---|
| 0° | 0 | 1 | 0 | tanımsız |
| 90° | 1 | 0 | tanımsız | 0 |
| 180° | 0 | −1 | 0 | tanımsız |
| 270° | −1 | 0 | tanımsız | 0 |

Bu değerler birim çemberdeki (1, 0), (0, 1), (−1, 0) ve (0, −1) noktalarından okunur.

:::ornek Örnek 3 — Bir orandan diğerleri
x ∈ (π, 3π/2) ve tan x = 5/12 olduğuna göre sin x − cos x farkı kaçtır?

A) −17/13
B) −7/13
C) 7/13
D) 17/13
E) 5/13
---
x üçüncü bölgededir: sin x < 0, cos x < 0, tan x > 0 (verilen değerle uyumlu).

Mutlak değerler için karşı kenarı 5, komşu kenarı 12 olan dik üçgen kurulur; hipotenüs 13'tür. |sin x| = 5/13, |cos x| = 12/13.

İşaretler eklenir: sin x = −5/13, cos x = −12/13. Fark: −5/13 − (−12/13) = 7/13.

İşaretleri dikkate almayan öğrenci 5/13 − 12/13 = −7/13 bulur ve B'yi seçer. **Doğru cevap: C.**
:::

### Özel açılar

| Açı | sin | cos | tan |
|---|---|---|---|
| 30° | 1/2 | √3/2 | √3/3 |
| 45° | √2/2 | √2/2 | 1 |
| 60° | √3/2 | 1/2 | √3 |

Tablo, kenarları 1-√3-2 olan 30-60-90 üçgeni ile 1-1-√2 olan ikizkenar dik üçgenden türetilir. Tümler açılarda isimler yer değiştirir: **sin x = cos(90° − x), tan x = cot(90° − x).** Bu yüzden sin²37° + sin²53° = 1 ve tan 20° · tan 70° = 1'dir.

### Karşılaştırma ve sıralama

0° < x < 45° için sin x < cos x, 45° < x < 90° için sin x > cos x'tir. Dar açılarda tan x > sin x'tir (çünkü 0 < cos x < 1). Sıralama sorularında açıları önce I. bölgeye indirgeyip işaret, sonra büyüklük karşılaştırılır.

:::ornek Örnek 4 — Sıralama
a = sin 70°, b = cos 70°, c = tan 70° olduğuna göre aşağıdaki sıralamalardan hangisi doğrudur?

A) a < b < c
B) b < a < c
C) b < c < a
D) c < b < a
E) a < c < b
---
70° > 45° olduğundan sin 70° > cos 70°, yani b < a.

tan 70° > tan 45° = 1 olduğundan c > 1; sinüs ise 1'den büyük olamaz. Bu yüzden a < c.

Sıralama b < a < c'dir. 40° gibi 45°'den küçük bir açı olsaydı sinüs ile kosinüs yer değiştirirdi; 45° sınırını unutan öğrenci A'yı seçer. **Doğru cevap: B.**
:::

**Sınav ipucu:** Bir trigonometrik oran ve bölge verildiğinde iki adım kuralını izleyin: dik üçgenden mutlak değerleri, bölgeden işaretleri bulun; ikisini karıştırmak bu konudaki hataların çoğunun kaynağıdır.

## 3. İndirgeme Formülleri

### Kural

Herhangi bir açıdaki trigonometrik değer, dar açıdaki değere indirgenebilir. Açı **π ± x, 2π − x** (yatay eksen) ya da **π/2 ± x, 3π/2 ± x** (düşey eksen) biçiminde yazılır:

1. **İsim:** Yatay eksende (π, 2π) isim **değişmez**; düşey eksende (π/2, 3π/2) **sin ↔ cos, tan ↔ cot** olur.
2. **İşaret:** x dar açı kabul edilir; açının düştüğü bölgede **ilk** (dönüştürülmeden önceki) fonksiyonun işareti alınır.

| İfade | Sonuç |
|---|---|
| sin(π − x) | sin x |
| cos(π − x) | −cos x |
| sin(π + x) | −sin x |
| tan(π + x) | tan x |
| sin(π/2 + x) | cos x |
| cos(π/2 + x) | −sin x |
| tan(3π/2 − x) | cot x |
| cos(3π/2 + x) | sin x |

### Negatif açılar

sin(−x) = −sin x, tan(−x) = −tan x, cot(−x) = −cot x (tek fonksiyonlar); cos(−x) = cos x (çift fonksiyon). Birim çemberde −x açısı, x açısının x eksenine göre simetriğidir: apsis aynı, ordinat ters işaretlidir.

:::ornek Örnek 5 — İndirgeme ile sadeleştirme
sin(π + x) · cos(π/2 − x) + cos(−x) · sin(3π/2 + x)

ifadesinin en sade biçimi aşağıdakilerden hangisidir?

A) −1
B) 1
C) −cos 2x
D) sin²x − cos²x
E) 0
---
Tek tek indirgenir (x dar açı kabul edilerek):

- sin(π + x) = −sin x (III. bölge, sinüs negatif)
- cos(π/2 − x) = sin x (I. bölge, isim değişir)
- cos(−x) = cos x
- sin(3π/2 + x) = −cos x (IV. bölge, sinüs negatif; isim değişir)

İfade: (−sin x)(sin x) + (cos x)(−cos x) = −sin²x − cos²x = −(sin²x + cos²x) = −1.

sin(3π/2 + x) ifadesinde isim değişimini unutan öğrenci −sin x yazar ve −sin²x − sin x·cos x gibi sadeleşmeyen bir ifadeye ulaşır. **Doğru cevap: A.**
:::

:::dikkat Sık yapılan hata
İşaret belirlenirken **dönüşmüş** fonksiyonun değil, **ilk** fonksiyonun işaretine bakılır. sin(3π/2 + x) için 3π/2 + x dördüncü bölgededir ve orada **sinüs** negatiftir; sonuç −cos x'tir. Dördüncü bölgede kosinüsün pozitif olduğuna bakıp +cos x yazmak, bu konunun en yaygın hatasıdır.
:::

### Büyük açılarda değer bulma

Önce esas ölçü, sonra indirgeme yapılır: sin 1590° → esas ölçü 150° → sin 150° = sin 30° = 1/2. cos(−840°) → cos 840° (çift fonksiyon) → esas ölçü 120° → cos 120° = −1/2.

:::ornek Örnek 6 — Büyük açı
tan 1125° + cos(−600°) toplamının değeri kaçtır?

A) 1/2
B) 3/2
C) −1/2
D) 1 − √3/2
E) 0
---
1125 = 3 · 360 + 45 → tan 1125° = tan 45° = 1.

cos(−600°) = cos 600°; 600 − 360 = 240 → cos 240° = −cos 60° = −1/2.

Toplam: 1 + (−1/2) = 1/2.

cos 240°'nin işaretini pozitif alan öğrenci 3/2 bulur. **Doğru cevap: A.**
:::

**Sınav ipucu:** İndirgeme sorularında x'i dar açı (ör. 10°) kabul edip açının bölgesini zihinde çizin; çok parçalı ifadelerde her terimi ayrı satırda indirgeyip sonra birleştirin.

## 4. Trigonometrik Fonksiyonların Grafikleri

### Temel grafikler

- **y = sin x:** Periyot 2π, görüntü [−1, 1]. Orijinden geçer; π/2'de en büyük (1), 3π/2'de en küçük (−1) değerini alır; sıfırları kπ'dir. Tek fonksiyondur (orijine göre simetrik).
- **y = cos x:** Periyot 2π, görüntü [−1, 1]. (0, 1) noktasından geçer; sıfırları π/2 + kπ'dir. Çift fonksiyondur (y eksenine göre simetrik). Grafiği, sinüs grafiğinin π/2 sola kaydırılmışıdır: cos x = sin(x + π/2).
- **y = tan x:** Periyot π, görüntü ℝ. x = π/2 + kπ'de dikey asimptotları vardır; her aralıkta artandır.
- **y = cot x:** Periyot π, görüntü ℝ. x = kπ'de dikey asimptotları vardır; her aralıkta azalandır.

### Periyot, genlik ve görüntü kümesi

f(x) = a · sin(bx + c) + d (ya da cos) için:

| Özellik | Değer |
|---|---|
| Esas periyot | 2π/b (b > 0 alınarak) |
| Genlik | a'nın mutlak değeri |
| Görüntü kümesi (a > 0) | [d − a, d + a] |
| Yatay kayma | −c/b |

Tanjant ve kotanjantta periyot **π/|b|**'dir. Toplam ya da fark biçimindeki fonksiyonlarda periyot, terimlerin periyotlarının **EKOK**'udur. Çift kuvvetlerde periyot yarıya inebilir: sin²x = (1 − cos 2x)/2 olduğundan periyodu π'dir; |sin x|'in periyodu da π'dir.

:::ornek Örnek 7 — Grafikten fonksiyon (metinle verilen grafik)
f(x) = a·cos(bx) + d fonksiyonunun grafiği ile ilgili şu bilgiler veriliyor (a, b > 0):

- Grafik x = 0'da en büyük değeri olan 5'e ulaşıyor.
- Grafiğin en küçük değeri −1'dir.
- Ardışık iki tepe noktası arasındaki yatay uzaklık 4π'dir.

Buna göre a + b + d toplamı kaçtır?

A) 5
B) 5,5
C) 6
D) 6,5
E) 7
---
**Genlik ve kayma:** En büyük ve en küçük değerin ortası d = (5 + (−1))/2 = 2; genlik a = (5 − (−1))/2 = 3.

**Periyot:** Ardışık iki tepe arası bir tam periyottur: 2π/b = 4π → b = 1/2.

a + b + d = 3 + 1/2 + 2 = 5,5.

Ardışık tepeler arasını yarım periyot sanan öğrenci b = 1/4 alır ve 5,25 bulur; d'yi unutan ise genliği 5 alır. **Doğru cevap: B.**
:::

:::ornek Örnek 8 — Görüntü kümesi
f(x) = 4 − 2cos(3x) fonksiyonunun alabileceği tam sayı değerlerinin toplamı kaçtır?

A) 12
B) 15
C) 18
D) 20
E) 24
---
−1 ≤ cos 3x ≤ 1 → −2 ≤ −2cos 3x ≤ 2 → 2 ≤ 4 − 2cos 3x ≤ 6.

Görüntü kümesi [2, 6]'dır; tam sayılar 2, 3, 4, 5, 6 ve toplamları 20'dir.

İçteki 3 katsayısı görüntü kümesini etkilemez, yalnızca periyodu (2π/3) belirler. Bu katsayıyı genlikle karıştıran öğrenci yanlış aralık bulur. **Doğru cevap: D.**
:::


:::dikkat Periyodu ne belirler?
Periyodu yalnızca x'in katsayısı belirler: 5cos(4x − 1) + 2 ile cos 4x'in periyodu aynıdır (π/2). Genlik (5) ve kaydırmalar (−1, +2) periyodu değiştirmez. Öte yandan kare ve mutlak değer periyodu yarıya indirebilir: sin x'in periyodu 2π iken sin²x ve |sin x| fonksiyonlarının periyodu π'dir. Bu iki durumu karıştırmak, periyot sorularının en sık hata kaynağıdır.
:::

**Sınav ipucu:** Grafik sorusu metinle verildiğinde önce en büyük ve en küçük değerden genlik ve düşey kaymayı, sonra tepe ya da sıfır aralıklarından periyodu çıkarın; "ardışık iki sıfır arası" yarım periyot, "ardışık iki tepe arası" tam periyottur.

## 5. Dik Üçgende Trigonometri ve Uygulamalar

Dik üçgende dar açı α için:

- sin α = karşı dik kenar / hipotenüs
- cos α = komşu dik kenar / hipotenüs
- tan α = karşı / komşu, cot α = komşu / karşı

Bu tanım, birim çember tanımının dar açılardaki özel hâlidir. Bir oran verildiğinde Pisagor teoremiyle üçüncü kenar bulunur ve diğer oranlar yazılır.

### Yükselme ve alçalma açısı

Yatay doğrultu ile göz-cisim doğrultusu arasındaki açıya, cisim yukarıdaysa **yükselme açısı**, aşağıdaysa **alçalma açısı** denir. Bu problemler bir ya da iki dik üçgenle modellenir; ortak dik kenar (yükseklik) üzerinden denklem kurulur.

:::ornek Örnek 9 — İki gözlem noktası
Bir deniz fenerinin tepesinden bakan bir gözcü, aynı doğrultuda bulunan iki tekneyi 45° ve 30° lik alçalma açılarıyla görüyor. Fener 30 m yüksekliğinde olduğuna göre iki tekne arasındaki uzaklık kaç metredir? (Teknelerin feneri aynı tarafta olduğu kabul edilecektir.)

A) 30
B) 30√3
C) 30(√3 − 1)
D) 30(√3 + 1)
E) 15√3
---
Alçalma açısı, tekneden fenere bakıldığındaki yükselme açısına eşittir (iç ters açılar).

45°'lik teknenin fenere uzaklığı: tan 45° = 30/x₁ → x₁ = 30 m.

30°'lik teknenin uzaklığı: tan 30° = 30/x₂ → x₂ = 30/(√3/3) = 30√3 m.

Aradaki uzaklık: 30√3 − 30 = 30(√3 − 1) m.

İki uzaklığı toplayan öğrenci D'yi seçer; bu, teknelerin farklı taraflarda olduğu duruma karşılık gelir. **Doğru cevap: C.**
:::

**Sınav ipucu:** Yükselme açısı problemlerinde şekli kendiniz çizin, yüksekliği h ile gösterin ve her dik üçgen için bir tan denklemi yazın; ortak bilinmeyen h üzerinden eşitleyin.

## 6. Sinüs Teoremi, Kosinüs Teoremi ve Alan

### Sinüs teoremi

ABC üçgeninde a, b, c sırasıyla A, B, C köşelerinin karşısındaki kenarlar ve R çevrel çemberin yarıçapı olmak üzere:

**a/sin A = b/sin B = c/sin C = 2R**

Kullanım yerleri: Bir kenar ve karşısındaki açı biliniyorsa diğer kenar ya da açı; sinüs oranlarından kenar oranları (sin A : sin B : sin C = a : b : c); çevrel çemberin yarıçapı.

:::dikkat İki çözüm olasılığı
Sinüs teoremiyle sin B bulunduğunda B'nin dar ya da geniş iki değeri olabilir (sin 60° = sin 120°). İki değerin de üçgen oluşturup oluşturmadığı kontrol edilmelidir: A + B < 180° olmalı ve büyük kenarın karşısında büyük açı bulunmalıdır. Yalnız dar açıyı yazmak, öncüllü sorularda "iki farklı üçgen çizilebilir" ifadesini kaçırmaya yol açar.
:::

### Kosinüs teoremi

**a² = b² + c² − 2bc · cos A** (benzer biçimde b² ve c² için)

Kullanım yerleri: İki kenar ve aradaki açı verildiğinde üçüncü kenar; üç kenar verildiğinde açı. A = 90° alınırsa cos A = 0 ve Pisagor teoremi elde edilir; kosinüs teoremi, Pisagor'un genellemesidir.

Açının türü kenarlardan anlaşılabilir: a² < b² + c² ise A dar, a² = b² + c² ise dik, a² > b² + c² ise geniştir.

### Üçgenin alanı

- **Alan = (1/2) · b · c · sin A** (iki kenar ve aradaki açı)
- Alan = abc / (4R)
- Alan = √(u(u − a)(u − b)(u − c)), u = yarı çevre (Heron)

sin(180° − x) = sin x olduğundan geniş açılı üçgenlerde de alan formülü doğrudan uygulanır.

:::ornek Örnek 10 — Kosinüs teoremi (üç kenar)
Kenar uzunlukları 5, 7 ve 8 birim olan bir üçgende 7 birimlik kenarın karşısındaki açının ölçüsü kaç derecedir?

A) 30°
B) 45°
C) 60°
D) 90°
E) 120°
---
Kosinüs teoremi: 7² = 5² + 8² − 2 · 5 · 8 · cos α → 49 = 89 − 80cos α → 80cos α = 40 → cos α = 1/2 → α = 60°.

cos α = −1/2 bulan (işareti ters taşıyan) öğrenci 120°'yi seçer. Kontrol: 7² = 49 < 25 + 64 = 89 olduğundan açı dardır; 120° olamaz. **Doğru cevap: C.**
:::

:::ornek Örnek 11 — Sinüs teoremi ve oran
ABC üçgeninde m(B) = 45°, m(C) = 60° ve |AB| = 6√2 birimdir. Buna göre |AC| kaç birimdir?

A) 4√3
B) 6
C) 4√6
D) 12
E) 6√3
---
|AB| = c, C açısının karşısındadır; |AC| = b, B açısının karşısındadır.

Sinüs teoremi: b/sin B = c/sin C → b/(√2/2) = 6√2/(√3/2) → b = 6√2 · (√2/2) · (2/√3) = 12/√3 = 4√3.

Açı-kenar eşleşmesini karıştırıp |AB|'yi B'nin karşısına koyan öğrenci farklı bir sonuç (ör. 6√3) bulur. Her kenar, adında **bulunmayan** köşenin karşısındadır: AC kenarı B'nin karşısındadır. **Doğru cevap: A.**
:::

:::ornek Örnek 12 — Alan (öncüllü)
ABC üçgeninde |AB| = 6, |AC| = 8 birimdir. Buna göre aşağıdaki ifadelerden hangileri doğrudur?

I. m(A) = 30° ise üçgenin alanı 12 birimkaredir.
II. m(A) = 150° ise üçgenin alanı 12 birimkaredir.
III. Üçgenin alanı en fazla 24 birimkare olabilir.

A) Yalnız I
B) I ve II
C) I ve III
D) II ve III
E) I, II ve III
---
**I:** (1/2) · 6 · 8 · sin 30° = 24 · 1/2 = 12 ✓.

**II:** sin 150° = sin 30° = 1/2 olduğundan alan yine 12 ✓.

**III:** Alan = 24 · sin A ve sin A ≤ 1'dir; en büyük alan A = 90°'de 24'tür ✓.

Geniş açının sinüsünü negatif sanan öğrenci II'yi yanlış sayar ve C'yi seçer. **Doğru cevap: E.**
:::

:::ornek Örnek 13 — Paralelkenar (açık uçlu)
Kenarları 5 cm ve 8 cm, aralarındaki açı 60° olan bir paralelkenarın uzun köşegeni kaç cm'dir?
---
Paralelkenarda komşu açılar bütünlerdir: 60° ve 120°. Uzun köşegen, 120°'lik açının karşısındaki köşegendir.

Kosinüs teoremi: d² = 5² + 8² − 2 · 5 · 8 · cos 120° = 25 + 64 + 40 = 129 → d = √129 cm.

Kısa köşegen: 25 + 64 − 40 = 49 → 7 cm. Uzun köşegeni bulmak için geniş açı kullanılır; cos 120° negatif olduğundan eksi işareti artıya döner.
:::

**Sınav ipucu:** Bilinen elemanlara göre teoremi seçin: iki kenar + aradaki açı → kosinüs teoremi ve alan formülü; bir kenar + karşı açı → sinüs teoremi; üç kenar → kosinüs teoremi ile açı. Kenar-açı eşleşmesini (a ↔ A) şekil üzerinde işaretlemeden işleme başlamayın.

## 7. Özet Tablo

| Konu | Temel bilgi |
|---|---|
| Dönüşüm | D/180 = R/π; l = r·θ |
| Esas ölçü | [0°, 360°); negatife 360k eklenir |
| Birim çember | P(cos θ, sin θ); sin²θ + cos²θ = 1 |
| İşaret | I: hepsi, II: sin, III: tan-cot, IV: cos |
| İndirgeme | π, 2π: isim aynı; π/2, 3π/2: isim değişir |
| Periyot (b > 0) | sin, cos: 2π/b; tan, cot: π/b |
| Görüntü (a > 0) | a·sin(...) + d → [d − a, d + a] |
| Sinüs teoremi | a/sin A = 2R |
| Kosinüs teoremi | a² = b² + c² − 2bc·cos A |
| Alan | (1/2)·b·c·sin A |

:::akilda Akılda kalsın
Birim çemberde kosinüs yatay, sinüs düşey koordinattır; bütün işaret ve indirgeme kuralları bu tek resimden çıkar. İndirgemede **isim** ekseni, **işaret** ilk fonksiyonun bölgesini izler. Periyodu yalnızca x'in katsayısı belirler; genlik ve kaydırma belirlemez. Üçgende kenar-açı eşleşmesini doğru kurun; sinüs teoreminde iki açı olasılığını, kosinüs teoreminde cos'un işaretini unutmayın.
:::

**Sınav ipucu:** Bu tabloyu soru çözümüne başlamadan önce bir kez gözden geçirin; trigonometri sorularının büyük bölümü tablodaki tek bir satırın doğru uygulanmasıyla çözülür.

## 8. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Birim dönüşümü ve esas ölçü:** Derece-radyan, derece-dakika, negatif ve büyük açılar.
2. **Bir orandan diğerleri:** Dik üçgen + bölge işareti.
3. **İşaret ve sıralama:** Bölge tablosu; 45° sınırı; tanjantın 1'den büyük olabileceği.
4. **İndirgeme ile sadeleştirme:** Çok terimli ifadeler, sonuç çoğu zaman ±1, 0 ya da tek bir fonksiyondur.
5. **Özdeşlik kullanımı:** cos x − sin x verilip sin x·cos x istenmesi gibi kare alma soruları.
6. **Periyot ve görüntü kümesi:** Toplam fonksiyonda EKOK; tam sayı değerlerini sayma.
7. **Metinle verilen grafik:** Tepe, dip ve sıfır bilgilerinden a, b, d bulma.
8. **Yükselme açısı problemleri:** İki dik üçgen, ortak yükseklik.
9. **Sinüs/kosinüs teoremi ve alan:** Kenar-açı eşleşmesi, iki çözüm olasılığı, paralelkenar köşegeni.
10. **Öncüllü ve "hangisi yanlıştır" soruları:** Tanımsızlık (tan 90°, cot 0°, sec x'in tanım kümesi) ve geniş açının sinüsü sık kullanılan tuzaklardır.

### Zaman kazandıran stratejiler

- **Değer verme:** Sadeleştirme sorularında x = 30° gibi bir değer verip seçenekleri hesaplayın; tek uyan seçenek doğrudur (birden fazla uyarsa ikinci bir değer deneyin).
- **3-4-5, 5-12-13, 8-15-17 üçgenleri:** Oran sorularının çoğu bu Pisagor üçlüleriyle kurulur.
- **Kenar kontrolü:** Kosinüs teoreminden bulunan açının dar/geniş olduğunu a² ile b² + c²'yi karşılaştırarak saniyeler içinde doğrulayın.

### Çalışma önerisi

Bu konu, "Trigonometri II" (toplam-fark, iki kat açı, denklemler) konusunun altyapısıdır. Özel açı tablosunu ve indirgeme kuralını tam oturtmadan formüllere geçmeyin. ÖABT adayları, trigonometrik fonksiyonların türev ve integral uygulamalarında periyot ve simetri bilgisini sık kullanacaklarını göz önünde bulundurmalıdır.

**Sınav ipucu:** AYT'de trigonometri soruları çoğu zaman başka konularla (fonksiyon, türev, geometri) birleşik gelir; bu nedenle trigonometrik değerleri hızlı ve hatasız hesaplamak, diğer konulardaki soruları da kurtarır.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın trigonometri ünitelerindeki yönlü açılar, trigonometrik fonksiyonlar, üçgende trigonometri (sinüs ve kosinüs teoremleri) ve trigonometrik fonksiyonların grafikleri ile ilgili kazanımları ve ÖSYM'nin YKS AYT Matematik testi kapsamı esas alınarak, yerleşik matematik bilgisi doğrultusunda özgün olarak hazırlanmıştır. Konu, ÖABT Matematik adaylarının temel trigonometri bilgisini de kapsar. Program ve sınav kapsamları zaman içinde güncellenebileceğinden güncel kılavuzların takip edilmesi önerilir. Örneklerin tamamı özgündür; her sonuç ikinci bir yolla kontrol edilmiştir.
:::
