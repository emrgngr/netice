:::bilgi Bu konuda neler öğreneceksiniz?
- Düzlemde doğru denklemleri, uzaklık ve açı formülleri, alan hesabı
- Çember, elips, hiperbol ve parabol; standart ve genel denklemler, dış merkezlik
- Genel ikinci derece denklemin sınıflandırılması; kutupsal ve parametrik gösterim
- Vektörler: iç çarpım, vektörel çarpım, karma çarpım ve geometrik anlamları
- Uzayda doğru ve düzlem denklemleri; uzaklık ve açı hesapları
- Dönüşüm geometrisi: öteleme, dönme, yansıma, kaymalı yansıma, homoteti ve bileşkeleri
- Öklid'in postulatları ve Öklid dışı (hiperbolik ve eliptik) geometrilere giriş
:::

## 1. Düzlemde Doğru ve Temel Formüller

ÖABT Matematik testinde geometri soruları, lise analitik geometrisinin üniversite düzeyindeki uzantısıdır: düzlemden uzaya geçiş, vektörlerle ispat, koniklerin genel teorisi ve dönüşümlerin cebirsel yapısı. Bu soruların çoğu birkaç formülün doğru seçilmesiyle çözülür; ancak çeldiriciler, formüldeki küçük bir eksikliğin (normu unutmak, yarıya bölmemek, işareti atlamak) doğurduğu sonuçlardır.

### Doğru denklemleri

| Bilgi | Denklem |
|---|---|
| Nokta ve eğim | y − y₀ = m(x − x₀) |
| İki nokta | m = (y₂ − y₁)/(x₂ − x₁) |
| Eksen kesenleri a ve b | x/a + y/b = 1 |
| Genel biçim | ax + by + c = 0, eğim −a/b, normal vektör (a, b) |
| Parametrik | (x, y) = (x₀, y₀) + t(u₁, u₂) |

Paralel doğrularda m₁ = m₂, dik doğrularda m₁·m₂ = −1'dir. Genel biçimde iki doğrunun dikliği a₁a₂ + b₁b₂ = 0 koşuluna denktir; bu biçim düşey doğruları da kapsadığından daha güvenlidir.

### Uzaklık, açı ve alan

- İki nokta arası uzaklık: √((x₂ − x₁)² + (y₂ − y₁)²)
- Noktanın doğruya uzaklığı: |ax₀ + by₀ + c|/√(a² + b²)
- Paralel ax + by + c₁ = 0 ve ax + by + c₂ = 0 doğruları arası uzaklık: |c₁ − c₂|/√(a² + b²) (katsayılar **aynı** olmalıdır)
- İki doğru arasındaki açı: tan θ = |(m₁ − m₂)/(1 + m₁m₂)|
- Üçgen alanı: (1/2)|x₁(y₂ − y₃) + x₂(y₃ − y₁) + x₃(y₁ − y₂)|; alan sıfırsa noktalar doğrusaldır.

:::ornek Örnek 1 — Paralel doğrular arası uzaklık
3x + 4y − 2 = 0 ve 6x + 8y + 11 = 0 doğruları arasındaki uzaklık kaç birimdir?
A) 3/2
B) 13/5
C) 9/10
D) 13/10
E) 3
---
**Cevap: A.** Formül uygulanmadan önce katsayılar eşitlenmelidir. İkinci denklem 2'ye bölünür: 3x + 4y + 11/2 = 0. Uzaklık |−2 − 11/2|/√(9 + 16) = (15/2)/5 = 3/2. B seçeneği katsayıları eşitlemeden |−2 − 11|/5 = 13/5 hesaplamaktır; bu, sık yapılan bir hatadır.
:::

Sınav ipucu: Paralel doğru uzaklığında önce x ve y katsayılarının birebir aynı olduğunu kontrol edin; değilse bir denklemi uygun sayıya bölün.

## 2. Çember ve Konikler

### Çember

Merkezi (a, b), yarıçapı r olan çember (x − a)² + (y − b)² = r². Genel biçim x² + y² + Dx + Ey + F = 0'da merkez (−D/2, −E/2) ve r² = (D² + E²)/4 − F; bu değer negatifse gerçel çember yoktur. Doğru-çember konumu, merkezin doğruya uzaklığı d ile r karşılaştırılarak belirlenir: d < r kesen, d = r teğet, d > r dışta.

Bir P(x₀, y₀) noktasının çembere göre **kuvveti**, koordinatların genel denklemde yerine yazılmasıyla elde edilen değerdir. Kuvvet pozitifse nokta dışarıdadır ve teğet uzunluğunun karesine eşittir.

:::ornek Örnek 2 — Teğet çember
Merkezi (2, −1) olan ve 3x − 4y + 5 = 0 doğrusuna teğet olan çemberin denklemi aşağıdakilerden hangisidir?
A) (x − 2)² + (y + 1)² = 9
B) (x − 2)² + (y + 1)² = 3
C) (x + 2)² + (y − 1)² = 9
D) (x − 2)² + (y + 1)² = 15
E) (x − 2)² + (y + 1)² = 225
---
**Cevap: A.** Teğetlikte yarıçap, merkezin doğruya uzaklığıdır: r = |3·2 − 4·(−1) + 5|/5 = 15/5 = 3. Denklem (x − 2)² + (y + 1)² = 9. B seçeneği r ile r²'yi karıştırmaktır; E ise normla bölmeyi unutup r = 15 almaktır. C'de merkezin işaretleri ters yazılmıştır.
:::

### Konikler

Konikler, bir odak ve doğrultman doğrusu ile tanımlanabilir: odağa uzaklığın doğrultmana uzaklığa oranı sabit e (dış merkezlik) olan noktalar. e < 1 elips, e = 1 parabol, e > 1 hiperboldür.

| Konik | Standart denklem | Temel bağıntı | Tanım özelliği |
|---|---|---|---|
| Elips | x²/a² + y²/b² = 1 (a > b) | c² = a² − b², e = c/a | Odaklara uzaklıklar toplamı 2a |
| Hiperbol | x²/a² − y²/b² = 1 | c² = a² + b², e = c/a | Uzaklıklar farkının mutlak değeri 2a |
| Parabol | y² = 4px | Odak (p, 0), doğrultman x = −p | Odağa ve doğrultmana eşit uzaklık |

Hiperbolün asimptotları y = ±(b/a)x'tir; a = b ise hiperbol ikizkenar (eşkenar) hiperbol adını alır ve e = √2 olur. Merkez (h, k)'ye ötelenmiş koniklerde x yerine x − h, y yerine y − k yazılır.

:::ornek Örnek 3 — Elips denklemi kurma
Odakları (−3, 0) ve (3, 0) olan ve büyük ekseninin uzunluğu 10 birim olan elipsin denklemi aşağıdakilerden hangisidir?
A) x²/25 + y²/16 = 1
B) x²/25 + y²/9 = 1
C) x²/100 + y²/91 = 1
D) x²/16 + y²/25 = 1
E) x²/25 − y²/16 = 1
---
**Cevap: A.** 2a = 10 ⇒ a = 5; c = 3. Elipste b² = a² − c² = 25 − 9 = 16. Odaklar x ekseninde olduğundan büyük eksen x eksenindedir: x²/25 + y²/16 = 1. B seçeneği b² yerine c² yazmaktır; C, 2a'yı a sanmaktır; D eksenleri yer değiştirir; E hiperboldür.
:::

### Genel ikinci derece denklem

Ax² + Bxy + Cy² + Dx + Ey + F = 0 denkleminde dejenere olmayan durumda ayırt edici B² − 4AC'dir: negatifse elips (B = 0 ve A = C ise çember), sıfırsa parabol, pozitifse hiperbol. B = 0 olduğunda tam kareye tamamlama ile merkez ve eksenler doğrudan bulunur. B ≠ 0 ise eksenler cot 2θ = (A − C)/B açısı kadar döndürülerek xy terimi yok edilir.

:::ornek Örnek 4 — Tam kareye tamamlama
4x² − 9y² − 16x − 18y − 29 = 0 denklemiyle ilgili aşağıdakilerden hangisi doğrudur?
A) Merkezi (2, −1) olan bir hiperboldür.
B) Merkezi (−2, 1) olan bir hiperboldür.
C) Merkezi (2, −1) olan bir elipstir.
D) Tepe noktası (2, −1) olan bir paraboldür.
E) Bir çift kesişen doğrudur.
---
**Cevap: A.** 4(x² − 4x) − 9(y² + 2y) = 29 ⇒ 4(x − 2)² − 16 − 9(y + 1)² + 9 = 29 ⇒ 4(x − 2)² − 9(y + 1)² = 36 ⇒ (x − 2)²/9 − (y + 1)²/4 = 1. Kare terimlerin katsayıları zıt işaretli olduğundan hiperboldür (B² − 4AC = 0 − 4·4·(−9) = 144 > 0); merkez (2, −1). Sağ taraf 0 çıksaydı E seçeneğindeki dejenere durum (kesişen doğrular) oluşurdu.
:::

### Kutupsal ve parametrik gösterim

x = r·cos θ, y = r·sin θ, r² = x² + y². r = 2a·cos θ merkezi (a, 0) ve yarıçapı a olan çemberdir; r = 2a·sin θ merkezi (0, a) olan çemberdir. Odak orijinde olmak üzere koniklerin kutupsal denklemi r = ed/(1 + e·cos θ) biçimindedir. Parametrik gösterimde elips x = a·cos t, y = b·sin t; çember x = h + r·cos t, y = k + r·sin t ile verilir.

:::dikkat Sık yapılan hata
Elips ve hiperbolde c bağıntıları karıştırılır: elipste c² = a² − b² (odaklar eğrinin içinde), hiperbolde c² = a² + b² (odaklar köşelerin dışında). Dış merkezlik sonucunu kontrol edin: elipste e < 1, hiperbolde e > 1 çıkmalıdır. Ayrıca elipste a her zaman büyük yarı eksendir; payda büyük olan değişken büyük ekseni belirler.
:::

Sınav ipucu: Konik sorularında önce türü (B² − 4AC ya da kare terimlerin işaretleri), sonra merkezi (tam kareye tamamlama), en son a, b, c değerlerini belirleyin.

## 3. Vektörler

### İç çarpım ve vektörel çarpım

u · v = u₁v₁ + u₂v₂ + u₃v₃ = |u||v|cos θ. İç çarpım sıfırsa vektörler diktir. Vektörel çarpım u × v, hem u'ya hem v'ye dik bir vektördür; yönü sağ el kuralıyla belirlenir ve uzunluğu |u||v|sin θ'dır. Bileşenleri determinantla hesaplanır: u × v = (u₂v₃ − u₃v₂, u₃v₁ − u₁v₃, u₁v₂ − u₂v₁).

Özellikler: u × v = −(v × u) (değişmeli değil), u × u = 0, u ∥ v ⇔ u × v = 0.

| Geometrik büyüklük | Vektörel ifade |
|---|---|
| Paralelkenar alanı | u × v vektörünün uzunluğu (u, v kenar vektörleri) |
| Üçgen alanı | AB × AC uzunluğunun yarısı |
| Paralelyüzlü hacmi | u · (v × w) karma çarpımının mutlak değeri |
| Dörtyüzlü hacmi | Karma çarpımın mutlak değerinin 1/6'sı |
| Aynı düzlemde olma | u · (v × w) = 0 |

:::ornek Örnek 5 — Düzlemdeşlik
(1, 2, k), (2, 1, 0) ve (0, 1, 1) vektörlerinin aynı düzlemde olması için k kaç olmalıdır?
A) 3/2
B) −3/2
C) 3
D) 2/3
E) 0
---
**Cevap: A.** Üç vektör ancak karma çarpımları sıfırsa düzlemdeştir: det [[1, 2, k], [2, 1, 0], [0, 1, 1]] = 1·(1 − 0) − 2·(2 − 0) + k·(2 − 0) = 1 − 4 + 2k = 2k − 3 = 0 ⇒ k = 3/2. B seçeneği kofaktör işaretini yanlış almaktan doğar.
:::

Sınav ipucu: Alan sorusunda "paralelkenar mı üçgen mi?" sorusunu, hacim sorusunda "paralelyüzlü mü dörtyüzlü mü?" sorusunu sorun; 1/2 ve 1/6 katsayıları en sık unutulan ayrıntılardır.

## 4. Uzayda Doğru ve Düzlem

### Düzlem denklemleri

(x₀, y₀, z₀) noktasından geçen ve normali n = (a, b, c) olan düzlem: a(x − x₀) + b(y − y₀) + c(z − z₀) = 0, kısaca ax + by + cz + d = 0. Üç noktadan geçen düzlemin normali, iki kenar vektörünün vektörel çarpımıdır. Eksenleri a, b, c'de kesen düzlem x/a + y/b + z/c = 1'dir.

### Doğru denklemleri

P(x₀, y₀, z₀) noktasından geçen ve doğrultmanı d = (d₁, d₂, d₃) olan doğru: vektörel (x, y, z) = P + t·d; simetrik (x − x₀)/d₁ = (y − y₀)/d₂ = (z − z₀)/d₃.

### Uzaklık ve açı formülleri

| Durum | Formül |
|---|---|
| Nokta-düzlem uzaklığı | ax₀ + by₀ + cz₀ + d değerinin mutlak değeri bölü √(a² + b² + c²) |
| Nokta-doğru uzaklığı | PQ × d uzunluğu bölü d uzunluğu |
| Aykırı doğrular arası uzaklık | PQ · (d₁ × d₂) mutlak değeri bölü d₁ × d₂ uzunluğu |
| Düzlemler arası açı | cos θ = n₁ · n₂ mutlak değeri bölü normların çarpımı |
| Doğru-düzlem açısı | sin θ = d · n mutlak değeri bölü uzunlukların çarpımı |

İki doğru uzayda paralel, kesişen ya da aykırı olabilir. Doğrultmanlar paralel değilse ve ortak nokta yoksa doğrular aykırıdır.

:::ornek Örnek 6 — Üç noktadan geçen düzlem
A(1, 0, 1), B(2, 1, 0) ve C(0, 2, 1) noktalarından geçen düzlemin denklemi aşağıdakilerden hangisidir?
A) 2x + y + 3z = 5
B) x + y + z = 2
C) 2x − y + 3z = 5
D) 2x + y + 3z = 0
E) x + 2y + 3z = 4
---
**Cevap: A.** AB = (1, 1, −1), AC = (−1, 2, 0). Normal n = AB × AC = (1·0 − (−1)·2, (−1)·(−1) − 1·0, 1·2 − 1·(−1)) = (2, 1, 3). A noktası kullanılarak 2(x − 1) + 1·(y − 0) + 3(z − 1) = 0 ⇒ 2x + y + 3z = 5. Kontrol: B için 4 + 1 + 0 = 5, C için 0 + 2 + 3 = 5. B seçeneğindeki x + y + z = 2 düzlemi A noktasını sağlar ama B noktasını sağlamaz (2 + 1 + 0 = 3). En hızlı denetim, şıklara üç noktayı da yerleştirmektir.
:::

:::dikkat Sık yapılan hata
Düzlemler arasındaki açı **normaller** arasındaki açıdır ve kosinüs formülüyle bulunur; doğru ile düzlem arasındaki açı ise doğrultman ile normal arasındaki açının tümleridir ve **sinüs** formülüyle bulunur. Bu iki formülün karıştırılması, 30° ile 60°'nin yer değiştirdiği çeldiricileri doğurur.
:::

## 5. Dönüşüm Geometrisi

### İzometriler

Uzaklığı koruyan dönüşümlere izometri denir. Düzlemdeki her izometri şu dört türden biridir:

| İzometri | Yön | Sabit nokta |
|---|---|---|
| Öteleme (sıfırdan farklı) | Korur | Yok |
| Dönme (0°'den farklı) | Korur | Yalnız merkez |
| Doğruya göre yansıma | Ters çevirir | Eksen üzerindeki noktalar |
| Kaymalı yansıma | Ters çevirir | Yok |

Sık kullanılan koordinat kuralları:

- Orijin etrafında pozitif yönde 90° dönme: (x, y) → (−y, x); 180°: (x, y) → (−x, −y)
- θ açılı dönme: (x, y) → (x·cos θ − y·sin θ, x·sin θ + y·cos θ)
- x eksenine göre yansıma: (x, y) → (x, −y); y = x'e göre: (x, y) → (y, x); y = −x'e göre: (x, y) → (−y, −x)
- Orijinden geçen ve x ekseniyle θ açısı yapan doğruya göre yansıma matrisi: [[cos 2θ, sin 2θ], [sin 2θ, −cos 2θ]]
- (h, k) merkezli dönme: merkezi orijine taşı, döndür, geri taşı.

### Bileşkeler

- Paralel iki doğruya göre ardışık yansıma: doğrulara dik yönde, aralarındaki uzaklığın iki katı kadar öteleme.
- Kesişen iki doğruya göre ardışık yansıma: kesişim noktası etrafında, aradaki açının iki katı kadar dönme.
- İki dönmenin bileşkesi dönme ya da ötelemedir; yansıma ile ötelemenin bileşkesi (öteleme eksene paralelse) kaymalı yansımadır.

### Benzerlik dönüşümleri

Merkezi O, oranı k olan **homoteti**: P → O + k·(P − O). Uzunluklar |k|, alanlar k², hacimler |k|³ katına çıkar. k < 0 ise görüntü merkeze göre ters taraftadır. Homoteti açıları korur, doğruları paralel doğrulara götürür.

:::ornek Örnek 7 — Eğik doğruya göre yansıma
(5, 0) noktasının y = 2x doğrusuna göre yansıması aşağıdakilerden hangisidir?
A) (−3, 4)
B) (3, 4)
C) (0, 5)
D) (−4, 3)
E) (1, 2)
---
**Cevap: A.** tan θ = 2 ⇒ cos 2θ = (1 − tan²θ)/(1 + tan²θ) = −3/5, sin 2θ = 2tan θ/(1 + tan²θ) = 4/5. Yansıma matrisi [[−3/5, 4/5], [4/5, 3/5]]; (5, 0)'ın görüntüsü (−3, 4). Kontrol: orta nokta (1, 2) doğru üzerindedir ve (5, 0) − (−3, 4) = (8, −4) vektörü doğrultman (1, 2) ile diktir (8 − 8 = 0). E seçeneği orta noktadır; görüntü değildir.
:::

:::ornek Örnek 8 — Kavram ve gerçek yaşam bağlantısı
Kumda yürüyen bir kişinin sol ve sağ ayak izlerinden oluşan dizide, bir sol ayak izini bir sonraki sağ ayak izine götüren dönüşüm aşağıdakilerden hangisidir?
A) Öteleme
B) Dönme
C) Doğruya göre yansıma
D) Kaymalı yansıma
E) Homoteti
---
**Cevap: D.** Sol ayak izi sağ ayak izinin ayna görüntüsüdür (yön ters çevrilmiş), üstelik yürüme doğrultusunda ileriye kaymıştır. Yansıma (yürüme çizgisine göre) ile bu çizgiye paralel ötelemenin bileşkesi kaymalı yansımadır. Öteleme bir sol izi bir sonraki sol ize götürür; tek başına yansıma ise ileriye kayma içermez. Bu tür örnekler, dönüşüm geometrisinin sınıf içi öğretiminde de sıkça kullanılır.
:::

:::ornek Örnek 9 — Homoteti
Merkezi (1, 1) ve oranı 3 olan homoteti altında (2, 3) noktasının görüntüsü aşağıdakilerden hangisidir?
A) (6, 9)
B) (4, 7)
C) (3, 5)
D) (4, 8)
E) (5, 7)
---
**Cevap: B.** P' = O + k(P − O) = (1, 1) + 3·(1, 2) = (4, 7). A seçeneği homotetiyi orijin merkezli sanıp koordinatları doğrudan 3 ile çarpmaktır.
:::

Sınav ipucu: Merkezi orijin olmayan dönme ve homotetide "taşı, uygula, geri taşı" sırasını izleyin.

## 6. Öklid Dışı Geometrilere Giriş

### Öklid'in postulatları ve paralellik sorunu

Öklid'in Elemanlar'ındaki beş postulattan ilk dördü (iki noktadan doğru geçer, doğru uzatılabilir, çember çizilebilir, bütün dik açılar eşittir) sezgisel olarak kabul görmüştür. Beşinci postulat ise uzun ve karmaşık ifadesi nedeniyle yüzyıllarca diğerlerinden türetilmeye çalışılmıştır. Bugün en çok kullanılan denk biçimi **Playfair aksiyomudur**: Bir doğrunun dışındaki bir noktadan o doğruya bir ve yalnız bir paralel çizilebilir.

Mutlak geometri (ilk dört postulat) içinde beşinci postulata denk önermeler: üçgenin iç açıları toplamının 180° olması, benzer ama eş olmayan üçgenlerin varlığı, bir doğruya eş uzaklıktaki noktaların doğru oluşturması, her üçgenin çevrel çemberinin olması. Saccheri ve Lambert'in dörtgenler üzerindeki çalışmaları, beşinci postulatı çelişkiyle kanıtlama girişimleri olarak yeni geometrilerin habercisi olmuştur.

### Hiperbolik ve eliptik geometri

| Özellik | Öklid | Hiperbolik | Eliptik (küresel) |
|---|---|---|---|
| Bir noktadan geçen paralel sayısı | 1 | Sonsuz | 0 |
| Üçgen iç açıları toplamı | 180° | 180°'den küçük | 180°'den büyük |
| Eğrilik | Sıfır | Negatif | Pozitif |
| Benzer ama eş olmayan üçgen | Var | Yok | Yok |
| Model | Düzlem | Poincaré diski, üst yarı düzlem | Küre (büyük çemberler) |

Hiperbolik geometri Lobaçevski ve Bolyai tarafından bağımsız olarak geliştirilmiş, Riemann ise pozitif eğrilikli (eliptik) geometriyi ve genel eğrilik kavramını ortaya koymuştur. Küresel geometride "doğrular" büyük çemberlerdir; iki büyük çember her zaman kesiştiğinden paralel doğru yoktur. R yarıçaplı kürede küresel üçgenin alanı R²(A + B + C − π)'dir (Girard teoremi); hiperbolik düzlemde ise alan, açı eksiği π − (A + B + C) ile orantılıdır.

:::ornek Örnek 10 — Kuram-kuramcı eşleştirme
Aşağıdaki eşleştirmelerden hangisi yanlıştır?
A) Lobaçevski — Eliptik geometri
B) Bolyai — Hiperbolik geometri
C) Riemann — Pozitif eğrilikli geometri
D) Playfair — Paralellik aksiyomunun tek paralel biçimi
E) Saccheri — Beşinci postulatı dörtgenlerle kanıtlama girişimi
---
**Cevap: A.** Lobaçevski, Bolyai ile birlikte hiperbolik (negatif eğrilikli) geometrinin kurucularındandır. Eliptik geometri Riemann ile özdeşleşir. Diğer eşleştirmeler doğrudur.
:::

:::dikkat Sık yapılan hata
"Öklid dışı geometride üçgenin açıları toplamı 180° değildir" bilgisi doğru olsa da yönü karıştırılır: **hiperbolikte küçük, küreselde büyük**. Ayrıca bu geometrilerde açıları eşit olan üçgenler eştir; yani "benzer ama eş olmayan üçgen" yalnız Öklid geometrisinde vardır.
:::

## 7. Özet Tablo

| Konu | Anahtar bilgi |
|---|---|
| Nokta-doğru uzaklığı | ax₀ + by₀ + c mutlak değeri bölü √(a² + b²) |
| Elips | c² = a² − b², toplam 2a |
| Hiperbol | c² = a² + b², fark 2a, asimptot ±b/a |
| Parabol y² = 4px | Odak (p, 0), doğrultman x = −p |
| Konik türü | B² − 4AC işareti |
| Vektörel çarpım | Alan; karma çarpım hacim |
| İki yansıma | Paralel: öteleme (2d), kesişen: dönme (2θ) |
| Öklid dışı | Hiperbolik < 180° < küresel |

:::akilda Akılda kalsın
- Paralel doğru uzaklığında katsayılar önce eşitlenir.
- Elipste e < 1, parabolde e = 1, hiperbolde e > 1.
- Üçgen alanı = |AB × AC|/2; dörtyüzlü hacmi = karma çarpım/6.
- Düzlem-düzlem açısı: cos; doğru-düzlem açısı: sin.
- Yönü ters çeviren ve sabit noktası olmayan izometri: kaymalı yansıma.
- Homotetide alan k², hacim |k|³ katına çıkar.
:::

## 8. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık karşılaşılan soru tipleri

1. **Formül uygulama:** Uzaklık, açı, alan, hacim. Formülün tüm bileşenlerini (norm, mutlak değer, 1/2 ya da 1/6) yazın.
2. **Denklem kurma:** Verilen koşullardan doğru, çember, konik ya da düzlem denklemi. Şıklara verilen noktaları yerleştirmek en hızlı denetimdir.
3. **Konik tanıma ve parametre okuma:** Tam kareye tamamlama, B² − 4AC, dış merkezlik, asimptot ve odak.
4. **Dönüşüm hesapları:** Bir noktanın dönme, yansıma ya da homoteti altındaki görüntüsü; bileşke dönüşümün türü.
5. **Kavram ve öncül soruları:** İzometri sınıflandırması, Öklid dışı geometrilerin özellikleri, beşinci postulata denk önermeler.
6. **Kuramcı eşleştirme:** Lobaçevski, Bolyai, Riemann, Gauss, Saccheri, Playfair ve Girard isimleri.

### Çözüm stratejileri

- **Geri yerine koyma:** Bulduğunuz nokta ya da denklem, sorudaki tüm koşulları (orta nokta doğru üzerinde mi, uzaklık doğru mu?) sağlamalıdır.
- **Simetri ve özel durum:** Genel formülü hatırlayamadığınızda koşulları sağlayan özel bir durum seçip şıkları deneyin (ör. açı 90° iken yansıma matrisi).
- **Birim ve işaret denetimi:** Uzaklık, alan ve hacim negatif çıkamaz; dış merkezlik konik türüyle tutarlı olmalıdır.

:::dayanak Kaynak ve dayanak
Bu anlatım, ÖSYM'nin ÖABT Matematik alan bilgisi kapsamındaki analitik geometri, vektörler, dönüşüm geometrisi ve geometrinin temelleri konuları ile lisans düzeyi analitik geometri ve geometrinin temelleri derslerinde genel kabul görmüş tanım ve teoremler esas alınarak özgün olarak hazırlanmıştır. Tarihsel bilgiler genel kabul gören kaynaklara dayanmaktadır; ayrıntılarda kaynaklara göre farklılık görülebilir. Sınav kapsamı için güncel ÖSYM kılavuzu esas alınmalıdır.
:::
