:::bilgi Bu konuda neler öğreneceksiniz?
- İkinci dereceden bir bilinmeyenli denklemi çarpanlara ayırma, tam kareye tamamlama ve kök formülüyle çözme
- Diskriminant (Δ) ile kök sayısını ve köklerin türünü belirleme; parametreli denklemler
- Kökler ile katsayılar arasındaki bağıntılar (Vieta) ve bunlardan türetilen simetrik ifadeler
- Kökleri verilen ya da başka bir denklemin köklerine bağlı denklemi kurma; ortak kök
- Köklerin işaretlerini katsayılardan yorumlama
- Parabol: tepe noktası, simetri ekseni, eksenlerle kesişim, grafikten a, b, c işaretlerini okuma
- Doğru ile parabolün durumu (kesişme, teğetlik, kesişmeme)
- En büyük ve en küçük değer problemleri
- İkinci dereceden eşitsizlikler, işaret tablosu, çarpım ve bölüm biçimindeki eşitsizlikler, eşitsizlik sistemleri
:::

Bu konu AYT Matematiğin en verimli başlıklarından biridir: hem doğrudan sorulur hem de fonksiyonlar, polinomlar, limit ve türev sorularının içine gömülü olarak karşınıza çıkar. Her bölümde önce kuralı, sonra sınavda nasıl sorulduğunu ve hangi tuzakların kurulduğunu göreceğiz.

## 1. İkinci Dereceden Denklem ve Çözüm Yöntemleri

### Tanım

a, b, c gerçek sayılar ve **a ≠ 0** olmak üzere

**ax² + bx + c = 0**

biçimindeki denklemlere ikinci dereceden bir bilinmeyenli denklem denir. a ≠ 0 koşulu kritik önemdedir: a parametreye bağlıysa (ör. (m − 1)x² + …) "ikinci dereceden denklem" ifadesi m ≠ 1 koşulunu da içerir.

### Çarpanlara ayırma

Sıfır çarpım kuralı: A·B = 0 ise A = 0 ya da B = 0'dır. Denklem çarpanlarına ayrılabiliyorsa en hızlı yöntem budur.

- x² − 5x + 6 = 0 → (x − 2)(x − 3) = 0 → x ∈ {2, 3}
- 2x² + x − 6 = 0 → (2x − 3)(x + 2) = 0 → x ∈ {3/2, −2}
- x² − 7x = 0 → x(x − 7) = 0 → x ∈ {0, 7}

Son örnekte iki tarafı x'e bölmek x = 0 kökünü kaybettirir; bilinmeyene bölme yapılmaz.

### Tam kareye tamamlama ve kök formülü

ax² + bx + c = 0 denklemi tam kareye tamamlanırsa genel **kök formülü** elde edilir:

**x₁,₂ = (−b ± √Δ) / (2a)**, Δ = b² − 4ac

b çift sayı olduğunda b = 2b' yazılarak Δ' = b'² − ac ve x₁,₂ = (−b' ± √Δ')/a kısa formülü kullanılabilir.

### Değişken değiştirme

Dördüncü dereceden ya da karmaşık görünen bazı denklemler uygun bir yerine koymayla ikinci dereceye indirgenir:

- x⁴ − 5x² + 4 = 0 → t = x²
- (x² − 2x)² − 2(x² − 2x) − 3 = 0 → t = x² − 2x
- x − 5√x + 6 = 0 → t = √x (t ≥ 0)

Bulunan her t değeri için asıl denklem ayrıca çözülür; t = x² ya da t = √x ise t'nin negatif değerleri atılır.

:::ornek Örnek 1 — Çarpanlara ayırarak çözme
2x² − 5x − 3 = 0 denkleminin büyük kökü ile küçük kökü arasındaki fark kaçtır?

A) 5/2
B) 3
C) 7/2
D) 4
E) 9/2
---
Çarpanlar: 2x² − 5x − 3 = (2x + 1)(x − 3). Kökler x = −1/2 ve x = 3.

Fark 3 − (−1/2) = **7/2**, yanıt **C**.

İkinci yol: |x₁ − x₂| = √Δ/|a| = √(25 + 24)/2 = 7/2. 5/2 seçeneği köklerden birini +1/2 alan öğrencinin hatasıdır; çarpan 2x + 1 = 0 ise x = −1/2'dir.
:::

**Sınav ipucu:** Önce çarpanlara ayırmayı deneyin; katsayılar küçük tam sayılarsa çoğu zaman 10 saniyede biter. Ayrılamıyorsa ve soru kökleri değil kökler arasındaki bir ilişkiyi soruyorsa kök formülüne gitmeden Vieta bağıntılarını kullanın.

## 2. Diskriminant ve Kök Sayısı

### Δ'nın yorumu

| Δ = b² − 4ac | Gerçek kök durumu | Parabolde karşılığı |
|---|---|---|
| Δ > 0 | İki farklı gerçek kök | x eksenini iki noktada keser |
| Δ = 0 | Çakışık (çift katlı) kök, x = −b/(2a) | x eksenine teğettir |
| Δ < 0 | Gerçek kök yok | x eksenini kesmez |

Tam katsayılı bir denklemde Δ bir tam kare ise kökler rasyoneldir; Δ > 0 ama tam kare değilse kökler irrasyoneldir ve **eşlenik** çiftler (p + √q, p − √q) hâlinde gelir.

### Hızlı gözlemler

- a ile c ters işaretliyse (a·c < 0) −4ac pozitif olur ve Δ kesinlikle pozitiftir; kökler gerçek ve ters işaretlidir.
- "Denklemin gerçek kökü vardır" ifadesi Δ ≥ 0, "iki farklı gerçek kökü vardır" ifadesi Δ > 0 demektir.
- Baş katsayı parametreye bağlıysa önce a ≠ 0 koşulu yazılır.

:::ornek Örnek 2 — Parametreli Δ
(m − 1)x² − 4x + 2 = 0 ikinci dereceden denkleminin birbirinden farklı iki gerçek kökü olduğuna göre m'nin alabileceği kaç farklı doğal sayı değeri vardır?

A) 1
B) 2
C) 3
D) 4
E) 5
---
**İkinci dereceden olma:** m − 1 ≠ 0 → m ≠ 1.

**İki farklı kök:** b = −4 çift olduğundan Δ' = (−2)² − (m − 1)·2 = 4 − 2m + 2 = 6 − 2m > 0 → m < 3.

m < 3 ve m ≠ 1 koşulunu sağlayan doğal sayılar 0 ve 2'dir: **2** değer, yanıt **B**.

3 seçeneği m = 1'i de sayan öğrencinin hatasıdır: m = 1 iken denklem −4x + 2 = 0 olur, birinci dereceden ve tek köklüdür. m = 0 için −x² − 4x + 2 = 0 denkleminde Δ' = 4 + 2 = 6 > 0 olduğu doğrulanabilir.
:::

:::dikkat Sık yapılan hata: a ≠ 0 koşulunu unutmak
"ikinci dereceden denklem", "parabol" ya da "iki kökü vardır" ifadeleri baş katsayının sıfır olmamasını gerektirir. Parametre baş katsayıdaysa Δ koşuluyla birlikte a ≠ 0 koşulu da yazılmalı ve çözüm kümesinden çıkarılmalıdır. Sınav bu değeri çoğu zaman bir seçeneğe gizler.
:::

**Sınav ipucu:** Δ sorularında kök sayısını soran ifadeyi dikkatle okuyun: "gerçek kökü yoktur" → Δ < 0, "en az bir gerçek kökü vardır" → Δ ≥ 0, "farklı iki kök" → Δ > 0. Uçtaki değerin dahil olup olmaması sorunun asıl ölçtüğü şeydir.

## 3. Kökler ile Katsayılar Arasındaki Bağıntılar

### Temel bağıntılar

ax² + bx + c = 0 denkleminin kökleri x₁ ve x₂ ise:

- **x₁ + x₂ = −b/a**
- **x₁ · x₂ = c/a**
- **|x₁ − x₂| = √Δ / |a|**

Bu bağıntılar kökler gerçek olmasa da (Δ < 0) geçerlidir; ancak sınav soruları çoğunlukla gerçek köklerle sorulur.

### Simetrik ifadeler

s = x₁ + x₂, p = x₁x₂ olmak üzere:

| İfade | s ve p cinsinden |
|---|---|
| x₁² + x₂² | s² − 2p |
| (x₁ − x₂)² | s² − 4p |
| x₁³ + x₂³ | s³ − 3ps |
| 1/x₁ + 1/x₂ | s/p |
| x₁²x₂ + x₁x₂² | p·s |
| x₁/x₂ + x₂/x₁ | (s² − 2p)/p |

:::ornek Örnek 3 — Simetrik ifade
x² − 5x + 2 = 0 denkleminin kökleri x₁ ve x₂ olduğuna göre (x₁ − x₂)² ifadesinin değeri kaçtır?

A) 9
B) 13
C) 15
D) 17
E) 21
---
s = 5, p = 2. (x₁ − x₂)² = s² − 4p = 25 − 8 = **17**, yanıt **D**.

21 seçeneği (x₁ − x₂)²'yi s² − 2p sanan öğrencinin sonucudur; o ifade kareler toplamıdır. Denetim: Δ = 25 − 8 = 17 ve (x₁ − x₂)² = Δ/a² = 17 ✓.
:::

### Kökleri verilen denklemi kurma

Kökleri x₁ ve x₂ olan, baş katsayısı 1 olan denklem:

**x² − (x₁ + x₂)x + x₁·x₂ = 0**

Bir denklemin köklerine bağlı yeni kökler (2x₁ ve 2x₂, x₁ + 1 ve x₂ + 1, 1/x₁ ve 1/x₂ gibi) isteniyorsa yeni toplam ve yeni çarpım eski s ve p cinsinden hesaplanır. İki kısa yol:

- Köklerin **çarpmaya göre tersleri** isteniyorsa katsayılar ters sıraya yazılır: ax² + bx + c = 0 → cx² + bx + a = 0.
- Köklerin **ters işaretlileri** isteniyorsa x yerine −x yazılır: ax² − bx + c = 0.

:::ornek Örnek 4 — Ters köklerle denklem kurma
2x² − 3x − 1 = 0 denkleminin köklerinin çarpmaya göre terslerini kök kabul eden, baş katsayısı 1 olan denklem aşağıdakilerden hangisidir?

A) x² − 3x − 2 = 0
B) x² + 3x − 2 = 0
C) 2x² + 3x − 1 = 0
D) x² + 3x + 2 = 0
E) x² − 3x + 2 = 0
---
**Kısa yol:** Katsayılar ters sırada yazılır: −x² − 3x + 2 = 0. Baş katsayıyı 1 yapmak için −1 ile çarpılır: x² + 3x − 2 = 0.

**Denetim (Vieta):** s = 3/2, p = −1/2. Yeni toplam 1/x₁ + 1/x₂ = s/p = −3, yeni çarpım 1/p = −2. Denklem x² − (−3)x + (−2) = x² + 3x − 2 = 0. Yanıt **B**.

A seçeneği yeni toplamı +3 alan öğrencinin, C seçeneği ise yalnız x'in işaretini değiştiren öğrencinin hatasıdır (o, ters işaretli köklerin denklemidir).
:::

### Ortak kök

İki denklemin ortak kökü soruluyorsa kökleri kolay bulunan denklemin kökleri diğerinde denenir ya da iki denklem taraf tarafa çıkarılarak x² terimi yok edilir.

:::ornek Örnek 5 — Ortak kök
x² + mx − 6 = 0 ve x² − 5x + 6 = 0 denklemlerinin bir ortak kökü olduğuna göre m'nin alabileceği değerlerin çarpımı kaçtır?

A) −1
B) 0
C) 1
D) 2
E) −2
---
İkinci denklemin kökleri: (x − 2)(x − 3) = 0 → 2 ve 3.

- Ortak kök 2 ise 4 + 2m − 6 = 0 → m = 1.
- Ortak kök 3 ise 9 + 3m − 6 = 0 → m = −1.

Çarpım 1·(−1) = **−1**, yanıt **A**. Değerlerin toplamı sorulsaydı cevap 0 olurdu (B); soruda istenen işlem dikkatle okunmalıdır.
:::

### Köklerin işaretleri

| Koşul | Kökler |
|---|---|
| p < 0 | Ters işaretli (Δ > 0 kendiliğinden) |
| p < 0, s > 0 | Ters işaretli, pozitif kök mutlak değerce büyük |
| p < 0, s < 0 | Ters işaretli, negatif kök mutlak değerce büyük |
| p > 0, s > 0, Δ ≥ 0 | İki kök pozitif |
| p > 0, s < 0, Δ ≥ 0 | İki kök negatif |
| p = 0 | Köklerden biri 0 |

:::ornek Örnek 6 — Köklerin işaretleri
x² + (m + 2)x + m − 5 = 0 denkleminin kökleri ters işaretli ve pozitif kökün mutlak değeri negatif kökün mutlak değerinden büyüktür. Buna göre m'nin alabileceği en büyük tam sayı değeri kaçtır?

A) −3
B) −2
C) 4
D) 5
E) −1
---
**Ters işaret:** p = m − 5 < 0 → m < 5.

**Pozitif kök büyük:** s = −(m + 2) > 0 → m < −2.

İki koşulun kesişimi m < −2; en büyük tam sayı **−3**, yanıt **A**. 4 seçeneği yalnız ilk koşulu kullanan öğrencinin, −2 ise sınırı dahil eden öğrencinin hatasıdır (m = −2 iken s = 0 olur, kökler eşit mutlak değerlidir).
:::

**Sınav ipucu:** Vieta sorularında kökleri bulmaya çalışmayın; irrasyonel köklerle uğraşmak hem zaman kaybettirir hem hata riskini artırır. Soruyu s ve p cinsinden yazın, tablodaki kalıplardan birine benzetin.

## 4. Parabol: İkinci Dereceden Fonksiyonun Grafiği

### Tepe noktası ve simetri ekseni

f(x) = ax² + bx + c (a ≠ 0) fonksiyonunun grafiği bir **parabol**dür. Tepe noktası T(r, k):

- **r = −b / (2a)**
- **k = f(r) = (4ac − b²) / (4a)**

Parabol x = r doğrusuna göre simetriktir. Buradan önemli bir sonuç çıkar: **f(m) = f(n) ise r = (m + n)/2.** Kökler simetrik konumdadır, dolayısıyla r = (x₁ + x₂)/2'dir.

### Kolların yönü ve uç değer

- a > 0: kollar yukarı, k **en küçük** değerdir; fonksiyon r'nin solunda azalan, sağında artandır.
- a < 0: kollar aşağı, k **en büyük** değerdir; fonksiyon r'nin solunda artan, sağında azalandır.
- |a| büyüdükçe parabol daralır.

### Parabolün denklemini yazma

| Bilinen | Kullanılacak biçim |
|---|---|
| Üç nokta | y = ax² + bx + c, üç denklem |
| x eksenini kestiği noktalar (x₁, x₂) ve bir nokta | y = a(x − x₁)(x − x₂) |
| Tepe noktası (r, k) ve bir nokta | y = a(x − r)² + k |

:::ornek Örnek 7 — Tepe noktası
y = 2x² − 8x + 3 parabolünün tepe noktası T(r, k) olduğuna göre r + k toplamı kaçtır?

A) −5
B) −3
C) −1
D) 3
E) 5
---
r = −(−8)/(2·2) = 2. k = f(2) = 8 − 16 + 3 = −5.

r + k = 2 − 5 = **−3**, yanıt **B**. A seçeneği yalnız k'yi işaretleyen öğrenciyi yakalar. Tam kare biçimi denetim sağlar: 2x² − 8x + 3 = 2(x − 2)² − 5.
:::

:::ornek Örnek 8 — Tepe noktası verilen parabol
Tepe noktası (1, −2) olan ve (3, 6) noktasından geçen parabol y eksenini hangi noktada keser?

A) (0, −2)
B) (0, −1)
C) (0, 0)
D) (0, 1)
E) (0, 2)
---
y = a(x − 1)² − 2. (3, 6) noktası: 6 = a·4 − 2 → a = 2.

y = 2(x − 1)² − 2; x = 0 için y = 2 − 2 = 0. Parabol y eksenini **(0, 0)**'da keser, yanıt **C**. Yani parabol orijinden geçer. A seçeneği tepe noktasının ordinatını y kesişimi sanan öğrencinin hatasıdır.
:::

### Grafikten işaret okuma

Sınavlarda grafik çoğu zaman bir çizim olarak verilir; bu anlatımda grafiği sözle tarif ediyoruz. Okunacak bilgiler:

- **a:** Kollar yukarıysa a > 0, aşağıysa a < 0.
- **c:** Grafiğin y eksenini kestiği nokta (0, c); bu nokta x ekseninin üstündeyse c > 0.
- **b:** Tepe apsisi r = −b/(2a). r ile a aynı işaretliyse b < 0, ters işaretliyse b > 0'dır. Kısaca: "tepe sağda ve kollar yukarı → b < 0".
- **Δ:** x eksenini iki noktada kesiyorsa Δ > 0, teğetse Δ = 0, kesmiyorsa Δ < 0.
- **f(1) = a + b + c**, **f(−1) = a − b + c**: x = 1 ve x = −1'deki noktaların eksenin üstünde ya da altında olması bu ifadelerin işaretini verir.

:::ornek Örnek 9 — Grafik yorumu (öncüllü)
y = ax² + bx + c parabolünün kolları aşağı yönlüdür ve parabol x eksenini x = −1 ve x = 5 noktalarında kesmektedir. Buna göre;

I. a < 0
II. b > 0
III. c < 0

ifadelerinden hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve II
D) I ve III
E) I, II ve III
---
I: Kollar aşağı → a < 0. Doğru.

II: Tepe apsisi r = (−1 + 5)/2 = 2 > 0. a < 0 ve r = −b/(2a) > 0 için b > 0 olmalıdır. Doğru.

III: x = 0, iki kökün arasındadır. Kolları aşağı olan bir parabol kökleri arasında x ekseninin üstündedir; dolayısıyla c = f(0) > 0. III yanlıştır.

Yanıt **C**. III'ü doğru sayan öğrenci "kökler arasında ifade negatiftir" kuralını a'nın işaretine bakmadan uygulamıştır; kural a > 0 için geçerlidir, a < 0'da tersidir.
:::

:::ornek Örnek 10 — Grafik verisinden en büyük değer
Bir parabol x eksenini (−1, 0) ve (5, 0) noktalarında, y eksenini (0, 5) noktasında kesmektedir. Bu parabolün belirttiği fonksiyonun alabileceği en büyük değer kaçtır?

A) 5
B) 8
C) 10
D) 12
E) 9
---
y = a(x + 1)(x − 5). (0, 5): a·1·(−5) = 5 → a = −1. y = −(x + 1)(x − 5).

Tepe apsisi (−1 + 5)/2 = 2; y = −(3)(−3) = **9**, yanıt **E**. a < 0 olduğundan bu en büyük değerdir. A seçeneği y kesişimini tepe sanmaktır; tepe noktası y ekseni üzerinde değildir.
:::

**Sınav ipucu:** Parabol sorularında simetri en güçlü silahınızdır. İki kök ya da eşit değerli iki nokta verilmişse tepe apsisini ortalamadan bulun, a'yı tek bir noktayla belirleyin ve tepe ordinatına geçin.

## 5. Doğru ile Parabolün Durumu

y = mx + n doğrusu ile y = ax² + bx + c parabolünün ortak noktaları için ordinatlar eşitlenir:

ax² + (b − m)x + (c − n) = 0

Bu **ortak denklemin** diskriminantı durumu belirler:

| Ortak denklemin Δ'sı | Durum |
|---|---|
| Δ > 0 | Doğru parabolü iki farklı noktada keser |
| Δ = 0 | Doğru parabole teğettir |
| Δ < 0 | Doğru ile parabol kesişmez |

Kesim noktalarının apsisleri ortak denklemin kökleridir; ordinatlar doğru denklemine konarak (daha kolay) bulunur. Kesim noktalarının orta noktası sorulduğunda Vieta yeterlidir: orta apsis (x₁ + x₂)/2.

:::ornek Örnek 11 — Kesişim koşulu
y = x² − 2x + 3 parabolü ile y = 2x + m doğrusu iki farklı noktada kesiştiğine göre m'nin alabileceği en küçük tam sayı değeri kaçtır?

A) −1
B) 1
C) −2
D) 0
E) 2
---
Ortak denklem: x² − 2x + 3 = 2x + m → x² − 4x + 3 − m = 0.

İki farklı nokta için Δ > 0: 16 − 4(3 − m) > 0 → 16 − 12 + 4m > 0 → m > −1.

En küçük tam sayı **0**, yanıt **D**. −1 seçeneği sınırı dahil eden öğrencinin hatasıdır: m = −1 iken Δ = 0 olur ve doğru parabole x = 2 noktasında teğettir.
:::

:::ornek Örnek 12 — Kesim noktalarının orta noktası
y = x² + 1 parabolü ile y = 3x − 1 doğrusunun kesim noktalarını birleştiren doğru parçasının orta noktasının ordinatı kaçtır?

A) 2
B) 5/2
C) 3
D) 4
E) 7/2
---
x² + 1 = 3x − 1 → x² − 3x + 2 = 0 → x = 1 ve x = 2. Noktalar doğru üzerinde: (1, 2) ve (2, 5).

Orta nokta (3/2, 7/2); ordinat **7/2**, yanıt **E**. Kısa yol: orta apsis s/2 = 3/2, orta nokta doğru üzerinde olduğundan ordinat 3·(3/2) − 1 = 7/2. 5/2 seçeneği orta noktayı parabol denklemine koyan öğrencinin hatasıdır: orta nokta parabolün değil doğrunun üzerindedir.
:::

**Sınav ipucu:** Doğru–parabol sorularında ilk iş daima "eşitle ve sıfıra topla" olmalıdır. Ordinat istendiğinde doğru denklemini kullanın; parabolde hesap yapmak hem uzun hem de orta nokta gibi durumlarda yanlıştır.

## 6. En Büyük ve En Küçük Değer Problemleri

Gerçek yaşam problemlerinde ikinci dereceden bir büyüklüğün (alan, gelir, kâr, yükseklik) en büyük ya da en küçük değeri isteniyorsa:

1. Değişken seçilir ve büyüklük f(x) = ax² + bx + c biçiminde yazılır.
2. Tepe apsisi r = −b/(2a) bulunur.
3. Değişkenin tanım aralığı kontrol edilir (uzunluk pozitif, adet doğal sayı gibi).
4. f(r) hesaplanır.

Çarpım biçiminde yazılan büyüklüklerde (ör. (20 + x)(300 − 10x)) tepe apsisi, çarpanları sıfır yapan değerlerin ortalamasıdır; açılım yapmadan da bulunabilir.

:::ornek Örnek 13 — Alan en büyükleme (senaryo)
Bir çiftçi 60 metrelik tel örgüyle dikdörtgen biçiminde bir bölme yapacaktır. Bölmenin bir kenarı ahırın uzun duvarına dayanacak ve bu kenara tel çekilmeyecektir. Bölmenin alanı en çok kaç metrekare olabilir?

A) 400
B) 450
C) 600
D) 900
E) 225
---
Duvara dik kenarlar x, duvara paralel kenar y olsun: 2x + y = 60 → y = 60 − 2x.

Alan A(x) = x(60 − 2x) = −2x² + 60x. Kökler 0 ve 30; tepe apsisi 15.

A(15) = 15·30 = **450** m², yanıt **B**. 900 seçeneği duvara dik kenarlardan yalnız birini sayıp x + y = 60 yazan öğrencinin sonucudur (x = 30 için 30·30); dört kenar telle çevrilseydi en büyük alan 15·15 = 225 olurdu (E). Duvarın sağladığı avantaj alanı iki katına çıkarır.
:::

:::dikkat Sık yapılan hata: tepe değerini tanım aralığına bakmadan almak
Değişkenin bir aralıkla sınırlandığı sorularda (ör. "fiyat en çok 22 TL olabilir") tepe apsisi aralığın dışında kalabilir. Bu durumda en büyük ya da en küçük değer aralığın uç noktasında alınır. Kapalı bir aralıkta uç değer sorulduğunda tepe noktası ve iki uç noktanın değerleri karşılaştırılmalıdır.
:::

**Sınav ipucu:** Problemde "en çok", "en az", "en fazla kâr" ifadesi ve iki büyüklüğün çarpımı varsa ikinci dereceden fonksiyon ve tepe noktası düşünün. Çarpanların köklerini bulup ortalamasını almak, açılımdan çok daha hızlıdır.

## 7. İkinci Dereceden Eşitsizlikler ve İşaret Tablosu

### İşaret kuralı

f(x) = ax² + bx + c için:

- **Δ > 0** (kökler x₁ < x₂): köklerin **dışında** a'nın işareti, köklerin **arasında** a'nın ters işareti.
- **Δ = 0** (çakışık kök x₀): x₀ dışında her yerde a'nın işareti, x₀'da sıfır.
- **Δ < 0**: her x için a'nın işareti.

Buradan iki önemli sonuç:

- Her x için ax² + bx + c > 0 ⇔ a > 0 ve Δ < 0.
- Her x için ax² + bx + c < 0 ⇔ a < 0 ve Δ < 0.

:::ornek Örnek 14 — İkinci dereceden eşitsizlik
2x² − 3x − 2 ≥ 0 eşitsizliğini sağlayan ve [−3, 3] aralığında bulunan kaç farklı tam sayı vardır?

A) 5
B) 4
C) 6
D) 3
E) 7
---
2x² − 3x − 2 = (2x + 1)(x − 2); kökler −1/2 ve 2. a > 0 olduğundan ifade köklerin dışında pozitiftir ve eşitlik de dahildir: x ≤ −1/2 ya da x ≥ 2.

[−3, 3]'teki tam sayılar: −3, −2, −1 ve 2, 3 → **5**, yanıt **A**. 6 seçeneği 0'ı da alan öğrencinin hatasıdır; 0, −1/2 ile 2 arasındadır ve ifadeyi −2 yapar.
:::

### Çarpım ve bölüm biçimindeki eşitsizlikler

P(x)·Q(x)/R(x) biçimindeki eşitsizliklerde **işaret tablosu** kurulur:

1. Pay ve paydadaki her çarpanın kökü bulunur ve sayı doğrusuna sıralanır.
2. En sağdaki aralığa, çarpanların baş katsayılarının çarpımının işareti yazılır.
3. Sola doğru her **tek katlı** kökte işaret değişir; **çift katlı** kökte işaret değişmez.
4. Eşitsizliğin istediği işaretteki aralıklar seçilir. ≤ ya da ≥ varsa payın kökleri dahil edilir; **paydanın kökleri hiçbir zaman dahil edilmez.**

:::ornek Örnek 15 — İşaret tablosu
(x + 2)(4 − x) / (x − 1)² ≥ 0 eşitsizliğini sağlayan kaç farklı tam sayı vardır?

A) 3
B) 4
C) 5
D) 6
E) 7
---
Payda (x − 1)² her x ≠ 1 için pozitiftir; işareti etkilemez ama x = 1 tanımsızdır.

Pay (x + 2)(4 − x): baş katsayılar çarpımı 1·(−1) < 0, yani en sağda negatif; kökler arasında pozitif. Pay ≥ 0 ⇔ −2 ≤ x ≤ 4.

x = 1 çıkarılır: −2, −1, 0, 2, 3, 4 → **6** tam sayı, yanıt **D**. 7 seçeneği x = 1'i dışarıda bırakmayan öğrencinin hatasıdır. (4 − x) çarpanının baş katsayısının negatif olduğu gözden kaçarsa tablo tamamen ters çıkar; bu yüzden çarpanları önce (x − a) biçimine getirmek güvenlidir: (4 − x) = −(x − 4).
:::

:::dikkat Sık yapılan hata: paydayı sadeleştirmek ya da çarpmak
(x − 1)²'ye bölünmüş bir eşitsizliği "payda pozitif" diyerek atmak doğrudur ama x = 1'i çözüm kümesinden çıkarmak şarttır. Paydası işareti belirsiz bir eşitsizliği (ör. 1/(x − 2) > 3) içler dışlar çarpımıyla çözmek ise yanlıştır; payda negatifken eşitsizlik yön değiştirir. Doğru yol 1/(x − 2) − 3 > 0 yazıp tek kesirde toplamak ve işaret tablosu kurmaktır.
:::

### Her x için sağlanma

:::ornek Örnek 16 — Her x için negatif olma
(m − 2)x² + 4x − 1 < 0 eşitsizliği her x gerçek sayısı için sağlandığına göre m'nin alabileceği en büyük tam sayı değeri kaçtır?

A) −4
B) −3
C) −2
D) 1
E) 2
---
Her x için negatiflik: baş katsayı negatif ve Δ < 0.

- m − 2 < 0 → m < 2
- Δ = 16 − 4(m − 2)(−1) = 16 + 4(m − 2) = 4m + 8 < 0 → m < −2

Kesişim m < −2; en büyük tam sayı **−3**, yanıt **B**. −2 seçeneği sınırı dahil eden öğrencinin hatasıdır: m = −2 iken −4x² + 4x − 1 = −(2x − 1)², x = 1/2'de sıfır olur ve < 0 sağlanmaz. m = 2 için ifade 4x − 1 olur ve her x için negatif değildir; bu durum ayrıca incelenmelidir.
:::

**Sınav ipucu:** İşaret tablosunda en güvenli başlangıç, bütün çarpanları (x − a) biçimine getirip en sağa "+" yazmaktır. Eksi katsayılı çarpanları dışarı alırken eşitsizliğin yönünü çevirmeyi unutmayın.

## 8. Eşitsizlik Sistemleri ve Köklerin Konumu

### Eşitsizlik sistemleri

Birden fazla eşitsizliğin birlikte sağlanması istendiğinde her biri ayrı ayrı çözülür ve çözüm kümeleri sayı doğrusunda **kesiştirilir**. "ya da" bağlacıyla verilen eşitsizliklerde ise birleşim alınır.

:::ornek Örnek 17 — Eşitsizlik sistemi
x² − 3x − 10 < 0 ve x² − 1 > 0 eşitsizliklerini birlikte sağlayan tam sayıların en büyüğü ile en küçüğünün çarpımı kaçtır?

A) 6
B) 8
C) 10
D) 12
E) −8
---
x² − 3x − 10 = (x − 5)(x + 2) < 0 → −2 < x < 5.

x² − 1 > 0 → x < −1 ya da x > 1.

Kesişim: (−2, −1) ∪ (1, 5). (−2, −1) aralığında tam sayı yoktur; (1, 5)'teki tam sayılar 2, 3, 4.

En büyük 4, en küçük 2; çarpım **8**, yanıt **B**. E seçeneği −2'yi de çözüme alan öğrencinin sonucudur (4·(−2) = −8); oysa −2 birinci eşitsizlikte uç noktadır ve kesin eşitsizlik onu dışarıda bırakır.
:::

### Bir sayının köklere göre konumu

a > 0 olan f(x) = ax² + bx + c için:

- k sayısı iki kökün **arasında** ise f(k) < 0 (Δ > 0 kendiliğinden sağlanır).
- İki kök de k'den **büyük** ise Δ > 0, f(k) > 0 ve r = −b/(2a) > k.
- İki kök de k'den **küçük** ise Δ > 0, f(k) > 0 ve r < k.

a < 0 ise f(k)'nın işaret koşulları ters çevrilir; en güvenli yol, a·f(k) < 0 koşulunu kullanmaktır. Bu kurgu özellikle ÖABT ve AYT'nin zor sorularında karşınıza çıkar.

:::dikkat Sık yapılan hata: "kökler 1'den büyük" koşulunu yalnız f(1) > 0 ile yazmak
f(1) > 0 koşulu, 1'in köklerin dışında olduğunu söyler ama hangi tarafta olduğunu söylemez; iki kök de 1'den küçük olabilir. Ayrıca kökler hiç olmayabilir. Bu yüzden Δ > 0, f(1) > 0 ve tepe apsisi koşulu üçü birlikte yazılmalıdır.
:::

**Sınav ipucu:** Sistemlerde sayı doğrusunu mutlaka kısaca çizin; açık ve kapalı uçları ayrı sembollerle gösterin. "Tam sayıların toplamı/çarpımı" sorularında uç değerlerin dahil olup olmadığı sorunun asıl hedefidir.

## 9. Özet Tablo

| Konu | Kural |
|---|---|
| Kök formülü | x = (−b ± √Δ)/(2a) |
| Diskriminant | Δ = b² − 4ac |
| Kökler toplamı / çarpımı | −b/a ve c/a |
| Kökler farkı (mutlak değerce) | √Δ bölü a'nın mutlak değeri |
| Kökleri verilen denklem | x² − sx + p = 0 |
| Ters köklü denklem | Katsayılar ters sırada |
| Tepe noktası | r = −b/(2a), k = f(r) |
| Simetri | f(m) = f(n) ⇒ r = (m + n)/2 |
| Doğru–parabol | Ortak denklemin Δ'sı |
| İşaret kuralı | Kökler arası: a'nın tersi; dışı: a'nın işareti |
| Her x için > 0 | a > 0 ve Δ < 0 |
| İşaret tablosu | Çift katlı kökte işaret değişmez, payda kökü dahil değil |
| k köklerin arasında | a·f(k) < 0 |

:::akilda Akılda kalsın
Bu konunun üç anahtarı vardır: **Δ, Vieta ve tepe noktası.** Kök sayısı, teğetlik, kesişme ve "her x için" soruları Δ'ya; köklerle ilgili ifadeler Vieta'ya; en büyük–en küçük değer ve grafik yorumları tepe noktasına bağlanır. Eşitsizliklerde ise tek kural yeter: kökler arasında a'nın tersi, köklerin dışında a'nın işareti.
:::

**Sınav ipucu:** Tabloyu sınav öncesi tekrarında satır satır yüksek sesle okuyun ve her satır için aklınıza bir soru tipi getirin. Bir satırı bir soruya bağlayamıyorsanız o kuralı yeniden çalışmanız gerekir.

## 10. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Kök sayısı ve parametre:** Δ koşulu yazılır; baş katsayıdaki parametre için a ≠ 0 eklenir.
2. **Simetrik ifade:** s ve p bulunup kalıba yerleştirilir.
3. **Denklem kurma:** Yeni kökler için yeni toplam ve çarpım hesaplanır; ters kök ve ters işaret kısa yolları kullanılır.
4. **Köklerin işaretleri ve konumu:** p, s ve gerekirse f(k) koşulları kesiştirilir.
5. **Parabol grafiği:** Tepe noktası, eksen kesişimleri, simetri; sözle ya da çizimle verilen grafikten a, b, c işaretleri.
6. **Doğru–parabol:** Ortak denklem ve Δ.
7. **Optimizasyon:** Senaryodan ikinci dereceden fonksiyon kurulur; tepe noktası ve tanım aralığı.
8. **Eşitsizlik ve işaret tablosu:** Tam sayı sayma, çözüm kümesi seçme.
9. **Eşitsizlik sistemi:** Kesişim; uç noktalara dikkat.

### Zaman kazandıran stratejiler

- **Seçenekten deneme:** "Hangisi çözüm kümesidir?" sorularında seçenekler arasındaki farkı oluşturan bir sayıyı (genellikle uç nokta) eşitsizlikte deneyin.
- **Δ' kullanımı:** b çiftse Δ' = (b/2)² − ac ile hesap yarıya iner.
- **Ortalama ile tepe:** Kökler biliniyorsa tepe apsisi ortalamadır; açılım yapmayın.
- **Kesin–kesin olmayan ayrımı:** < ve > işaretlerinde uçlar dahil değildir; ≤ ve ≥'de payın kökleri dahildir, paydanınki asla.

### Çalışma önerisi

- Simetrik ifade tablosunu ezberleyin ve her satırdan en az üç soru çözün.
- Grafik sorularında, çizimi sözle tarif etmeyi alışkanlık edinin: "kollar ..., y eksenini ... kesiyor, tepe ... tarafta". Bu tarif doğrudan işaretleri verir.
- İşaret tablosunu polinomların çarpanlarına ayrılmasıyla birlikte çalışın; bu beceri türev konusundaki artan–azalan ve ekstremum sorularının da temelidir.

**Sınav ipucu:** AYT'de bu konudan gelen sorular çoğu zaman iki adımlıdır: önce Δ ya da Vieta ile bir parametre bulunur, sonra bu parametreyle parabol ya da eşitsizlik yorumlanır. İlk adımı hızla bitirip ikinci adıma zaman ayırın.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nda yer alan ikinci dereceden bir bilinmeyenli denklemler, ikinci dereceden fonksiyonlar ve grafikleri ile denklem ve eşitsizlik sistemleri kazanımları ve ÖSYM'nin YKS AYT Matematik kapsamı (ortaöğretim matematik programına dayalı) esas alınarak, yerleşik matematik bilgisi doğrultusunda özgün olarak hazırlanmıştır. Köklerin konumu ve ters köklü denklem kurma gibi ayrıntılar ÖABT Matematik adayları için genişletilmiştir. Sınav kapsamları yıldan yıla değişebileceğinden güncel ÖSYM kılavuzu takip edilmelidir. Örnek soruların tamamı özgündür.
:::
