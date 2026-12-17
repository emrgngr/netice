:::bilgi Bu konuda neler öğreneceksiniz?
- Bileşke fonksiyonu hesaplama, bileşkeden bilinmeyen fonksiyonu bulma, devirli (periyodik) bileşkeler
- Ters fonksiyonun varlık koşulu, ters bulma yöntemleri, (f∘g)⁻¹ kuralı ve kendi tersine eşit fonksiyonlar
- Tanım kümesi kısıtlanarak birebir yapılan fonksiyonların (parabol, kök, üstel, logaritmik) tersleri
- Parçalı tanımlı fonksiyonlarda değer hesaplama, denklem çözme, görüntü kümesi bulma
- Grafik dönüşümleri: öteleme, eksenlere ve orijine göre yansıma, y = |f(x)|, y = f(|x|), genişleme–daralma
- Dönüşümlerin tanım kümesine, görüntü kümesine, simetriye ve artan–azalan olmaya etkisi
- Sözle ya da köşe noktalarıyla verilen grafikten değer okuma, kök sayma, eşitsizlik ve bileşke denklemi çözme
:::

TYT'de fonksiyon kavramı, fonksiyon değeri ve temel bileşke–ters işlemleri sorulur. AYT ise aynı kavramları bir adım öteye taşır: parçalı ya da mutlak değerli fonksiyonlarla kurulan bileşkeler, tanım kümesi kısıtlanmış fonksiyonların tersleri ve özellikle **grafik dönüşümleri** ile **grafikten yorum** soruları. Bu anlatımda şekil çizmek yerine grafikleri köşe noktalarıyla ya da sözle tarif edeceğiz; sınavda karşınıza çıkacak çizimleri kafanızda aynı biçimde canlandırmayı alışkanlık edinmeniz, hız açısından büyük avantaj sağlar.

## 1. Temel Kavramların Hatırlatılması

A'dan B'ye bir **fonksiyon**, A'nın her elemanını B'nin yalnız bir elemanıyla eşleyen kuraldır. A tanım kümesi, B değer kümesi, f(A) ise **görüntü kümesidir** (f(A) ⊆ B).

- **Birebir (1-1):** Farklı girdiler farklı çıktılar verir: x₁ ≠ x₂ ⇒ f(x₁) ≠ f(x₂). Grafikte her yatay doğru grafiği en çok bir noktada keser.
- **Örten:** Görüntü kümesi değer kümesine eşittir: f(A) = B.
- **Düşey doğru testi:** Bir eğrinin y = f(x) biçiminde bir fonksiyon grafiği olması için her düşey doğru eğriyi en çok bir noktada kesmelidir. x = y² bağıntısı bu testi geçemez.
- **Artan / azalan:** x₁ < x₂ ⇒ f(x₁) < f(x₂) ise f artandır. Kesin artan ya da kesin azalan bir fonksiyon birebirdir.
- **Çift / tek:** f(−x) = f(x) ise çift (grafik y eksenine göre simetrik), f(−x) = −f(x) ise tek (grafik orijine göre simetrik).

Bu tanımların AYT'deki önemi şudur: ters fonksiyon sorularında birebirlik, grafik dönüşümlerinde simetri ve monotonluk, grafik yorumunda düşey ve yatay doğru testleri doğrudan kullanılır.

**Sınav ipucu:** "Fonksiyon mudur?" sorusunda düşey doğruyu, "birebir midir, tersi var mıdır?" sorusunda yatay doğruyu zihninizde grafiğin üzerinde gezdirin; iki farklı testi karıştırmak en sık yapılan hatadır.

## 2. Bileşke Fonksiyon

### Tanım ve hesaplama

f: B → C ve g: A → B olmak üzere

**(f∘g)(x) = f(g(x))**

fonksiyonuna f ile g'nin bileşkesi denir. Okunuşu "f bileşke g"dir ve **önce g, sonra f** uygulanır. Hesaplama her zaman içten dışa doğrudur.

- f(x) = x² + 1, g(x) = x − 2 için (f∘g)(x) = (x − 2)² + 1, (g∘f)(x) = x² − 1.
- Aynı örnek bileşkenin değişme özelliği olmadığını gösterir: f∘g ≠ g∘f.

### Özellikler

| Özellik | İfade |
|---|---|
| Birleşme | (f∘g)∘h = f∘(g∘h) |
| Değişme | Genel olarak yok: f∘g ≠ g∘f |
| Birim eleman | I(x) = x için f∘I = I∘f = f |
| Ters ile bileşke | f∘f⁻¹ = f⁻¹∘f = I |

f∘g'nin tanımlı olabilmesi için g'nin aldığı değerlerin f'nin tanım kümesinde bulunması gerekir. Örneğin f(x) = √x ve g(x) = x − 3 ise f∘g yalnız x ≥ 3 için tanımlıdır.

:::ornek Örnek 1 — Parçalı fonksiyonla bileşke
f(x) = x² − 2 (x ≥ 1 için), f(x) = 4 − x (x < 1 için) ve g(x) = x − 3 olduğuna göre (f∘g)(2) + (g∘f)(2) toplamı kaçtır?

A) 0
B) 2
C) 4
D) 6
E) 8
---
**(f∘g)(2):** g(2) = −1; −1 < 1 olduğundan f(−1) = 4 − (−1) = 5.

**(g∘f)(2):** 2 ≥ 1 olduğundan f(2) = 4 − 2 = 2; g(2) = −1.

Toplam 5 + (−1) = **4**, yanıt **C**.

En sık hata, f(−1) hesaplanırken x ≥ 1 kuralını kullanıp (−1)² − 2 = −1 bulmaktır; bu durumda toplam −2 çıkar ve seçeneklerde yoktur. 8 seçeneği ise (g∘f)(2)'yi +3 ile hesaplamaktır.
:::

### Bileşkeden bilinmeyen fonksiyonu bulma

Üç durum vardır:

1. **f ve f∘g biliniyor, g isteniyor:** f'nin kuralında x yerine g(x) yazılır ve g(x) yalnız bırakılır. f(x) = 2x + 5, (f∘g)(x) = 6x − 1 ⇒ 2g(x) + 5 = 6x − 1 ⇒ g(x) = 3x − 3.
2. **g ve f∘g biliniyor, f isteniyor:** g(x) = t denir, x t cinsinden yazılır ve f∘g'de yerine konur. Alternatif olarak f∘g ifadesi g(x) cinsinden düzenlenir.
3. **Yalnız bir değer isteniyor:** İç ifadeyi istenen sayıya eşitleyen x bulunur; fonksiyonun tamamını bulmaya gerek yoktur.

:::ornek Örnek 2 — İç ifadeyi eşitleme
g(x) = 3x − 2 ve (f∘g)(x) = 9x² − 6x + 5 olduğuna göre f(1) kaçtır?

A) 5
B) 6
C) 8
D) 9
E) 12
---
f(1) değerini bulmak için g(x) = 1 olmalıdır: 3x − 2 = 1 → x = 1.

O hâlde f(1) = f(g(1)) = (f∘g)(1) = 9 − 6 + 5 = **8**, yanıt **C**.

Denetim: t = 3x − 2 için 9x² − 6x + 5 = (3x − 2)² + 2(3x − 2) + 5, yani f(t) = t² + 2t + 5 ve f(1) = 8 ✓. 5 seçeneği x = 0 alıp (f∘g)(0)'ı hesaplamaktan doğar; oysa g(0) = −2'dir ve bu f(−2)'yi verir.
:::

### Devirli bileşke

Bazı fonksiyonlar kendileriyle birkaç kez bileşke alındığında birim fonksiyona döner. Örneğin f(x) = 1 − 1/x için f(f(x)) = −1/(x − 1) ve f(f(f(x))) = x'tir. Bu durumda fⁿ, n'nin devir uzunluğuna bölümünden kalana göre belirlenir.

:::ornek Örnek 3 — Devir bulma
f(x) = 1 − 1/x olmak üzere f'nin kendisiyle 100 kez bileşkesi f¹⁰⁰ ile gösteriliyor. f¹⁰⁰(2) kaçtır?

A) −1
B) 1/2
C) 1
D) 2
E) 3
---
Değerleri sırayla hesaplayalım: f(2) = 1 − 1/2 = 1/2, f(1/2) = 1 − 2 = −1, f(−1) = 1 + 1 = 2. Üç adımda başa dönüldü; devir uzunluğu 3'tür.

100 = 3·33 + 1 olduğundan f¹⁰⁰(2) = f¹(2) = **1/2**, yanıt **B**.

2 seçeneği 100'ün 3'e tam bölündüğünü sanmaktan, −1 ise kalanı 2 almaktan doğar.
:::

**Sınav ipucu:** Bileşke sorularında hesaplamayı her zaman içten dışa yapın ve her ara değeri kâğıda yazın. Parçalı fonksiyon içeren bileşkelerde ara değerin hangi aralığa düştüğünü ayrıca işaretleyin; hata çoğunlukla burada yapılır.

## 3. Ters Fonksiyon

### Varlık koşulu ve tanım

f: A → B fonksiyonu **birebir ve örten** ise f⁻¹: B → A ters fonksiyonu vardır ve

**f(a) = b ⇔ f⁻¹(b) = a**

eşdeğerliği geçerlidir. Grafik açısından f ile f⁻¹, **y = x doğrusuna göre simetriktir**: (a, b) noktası f'nin grafiğinde ise (b, a) noktası f⁻¹'in grafiğindedir.

### Ters bulma yöntemi

1. y = f(x) yazılır.
2. x yalnız bırakılır: x = h(y).
3. x ile y yer değiştirir: f⁻¹(x) = h(x).
4. f⁻¹'in tanım kümesi, f'nin görüntü kümesidir.

### Sık kullanılan kalıplar

| f(x) | f⁻¹(x) |
|---|---|
| ax + b | (x − b)/a |
| (ax + b)/(cx + d) | (−dx + b)/(cx − a) |
| ∛(x − a) + b | (x − b)³ + a |
| aˣ⁻ᵐ + n | m + logₐ(x − n) |
| logₐ(x − m) + n | aˣ⁻ⁿ + m |

Rasyonel kalıbın pratik okunuşu: **a ile d'nin yerleri ve işaretleri değişir**, b ve c aynen kalır. Bu kalıptan önemli bir sonuç çıkar: **a = −d ise f kendi tersine eşittir** (f = f⁻¹, yani f∘f = I). Böyle bir fonksiyonun grafiği y = x doğrusuna göre simetriktir.

:::ornek Örnek 4 — Rasyonel fonksiyonun tersi
f(x) = (2x + 1)/(x − 3) olduğuna göre f⁻¹(4) kaçtır?

A) 9/2
B) 5
C) 11/2
D) 6
E) 13/2
---
**Kalıpla:** a = 2, b = 1, c = 1, d = −3 → f⁻¹(x) = (3x + 1)/(x − 2). f⁻¹(4) = 13/2.

**Tanımla:** f(a) = 4 → 2a + 1 = 4a − 12 → 2a = 13 → a = 13/2.

Yanıt **E**. Sağlama: f(13/2) = 14/(7/2) = 4 ✓. Kalıbı uygularken a ile d'nin işaretlerini değiştirmeyi unutan öğrenci (−3x + 1)/(x − 2) yazar ve −11/2 gibi seçeneklerde olmayan bir sonuca ulaşır; bu, işlemin yeniden gözden geçirilmesi gerektiğinin işaretidir.
:::

### Birebir olmayan fonksiyonların tersi

y = x² gibi bir parabol birebir değildir; tersinden söz edebilmek için tanım kümesi tepe noktasının bir tarafıyla kısıtlanır. Tam kareye tamamlanıp kök alınırken **hangi işaretin seçileceğine tanım kümesi karar verir.**

:::ornek Örnek 5 — Kısıtlanmış parabolün tersi
f: (−∞, −2] → [−3, ∞), f(x) = x² + 4x + 1 olduğuna göre f⁻¹(6) kaçtır?

A) −5
B) −3
C) 1
D) 3
E) 5
---
f(x) = (x + 2)² − 3. y = (x + 2)² − 3 → x + 2 = ±√(y + 3). Tanım kümesinde x ≤ −2, yani x + 2 ≤ 0 olduğundan eksi işaret seçilir: f⁻¹(x) = −2 − √(x + 3).

f⁻¹(6) = −2 − 3 = **−5**, yanıt **A**.

1 seçeneği artı işareti seçmekten doğar: x = 1 gerçekten x² + 4x + 1 = 6 denklemini sağlar ama tanım kümesinde değildir. Sağlama: f(−5) = 25 − 20 + 1 = 6 ✓.
:::

### Bileşkenin tersi

**(f∘g)⁻¹ = g⁻¹∘f⁻¹**

Sıranın tersine dönmesi günlük bir örnekle akılda tutulabilir: önce çorap sonra ayakkabı giyilir; çıkarırken önce ayakkabı sonra çorap çıkarılır.

:::ornek Örnek 6 — (g∘f)⁻¹ değeri
f(x) = 2x + 3 ve g(x) = x³ olduğuna göre (g∘f)⁻¹(125) kaçtır?

A) −1
B) 0
C) 1
D) 2
E) 5
---
(g∘f)⁻¹(125) = a ise (g∘f)(a) = 125 → (2a + 3)³ = 125 → 2a + 3 = 5 → a = **1**, yanıt **C**.

Kuralla: g⁻¹(125) = 5, f⁻¹(5) = (5 − 3)/2 = 1; (g∘f)⁻¹ = f⁻¹∘g⁻¹ ✓. 5 seçeneği yalnız g⁻¹(125)'i bulup durmaktır.
:::

:::dikkat Sık yapılan hata: f⁻¹ ile 1/f'yi karıştırmak
f⁻¹(x), "x değerini veren girdi" demektir; [f(x)]⁻¹ = 1/f(x) ise çarpmaya göre terstir. f(x) = x + 2 için f⁻¹(x) = x − 2 iken 1/f(x) = 1/(x + 2)'dir. Üs gösterimine benzediği için öğrenciler f⁻¹(3) yerine 1/f(3) hesaplayabilir; sınavda bu hatayı yakalayan seçenek mutlaka bulunur.
:::

**Sınav ipucu:** Ters fonksiyonun yalnız bir değeri soruluyorsa tersin kuralını bulmaya uğraşmayın; f⁻¹(b) = a yerine f(a) = b denklemini çözün. Kural isteniyorsa seçeneklerden birini bir sayı ile sağlamak (f(f⁻¹(x)) = x) en hızlı kontroldür.

## 4. Parçalı Tanımlı Fonksiyonlar

### Değer hesaplama ve denklem çözme

Parçalı fonksiyon, tanım kümesinin farklı aralıklarında farklı kurallarla verilir:

f(x) = 2x − 1 (x ≥ 2 için), f(x) = x² − 1 (x < 2 için)

Değer hesaplarken önce girdinin aralığı belirlenir. Denklem çözerken her parça ayrı ayrı çözülür ve bulunan kök **o parçanın koşuluyla** denetlenir.

:::ornek Örnek 7 — Parçalı denklemde koşul denetimi
Yukarıdaki f fonksiyonu için f(x) = 3 denklemini sağlayan x değerlerinin toplamı kaçtır?

A) −2
B) 0
C) 2
D) 4
E) 6
---
**x ≥ 2 parçası:** 2x − 1 = 3 → x = 2, koşulu sağlar.

**x < 2 parçası:** x² − 1 = 3 → x = 2 ya da x = −2. x = 2 bu parçanın x < 2 koşulunu sağlamaz, atılır; x = −2 kabul edilir.

Çözümler 2 ve −2; toplam **0**, yanıt **B**.

2 seçeneği ikinci parçadaki x = 2'yi de ayrı bir kök sayıp 2 + 2 − 2 hesaplamaktan doğar; aynı sayı iki kez sayılmaz ve zaten koşulu sağlamaz.
:::

### Mutlak değerli fonksiyonların parçalı yazımı

|x − a| ifadesi x = a noktasında işaret değiştirir. Birden çok mutlak değer içeren fonksiyonlar kritik noktalarla aralıklara bölünür:

f(x) = |x + 2| − |x − 1| için:
- x < −2: f(x) = −(x + 2) + (x − 1) = −3
- −2 ≤ x < 1: f(x) = (x + 2) + (x − 1) = 2x + 1
- x ≥ 1: f(x) = (x + 2) − (x − 1) = 3

Grafik solda y = −3 yatay doğrusu, ortada eğimi 2 olan bir doğru parçası, sağda y = 3 yatay doğrusudur.

:::ornek Örnek 8 — Görüntü kümesi
f(x) = |x + 2| − |x − 1| fonksiyonunun görüntü kümesi aşağıdakilerden hangisidir?

A) [−3, 3]
B) (−3, 3)
C) [0, 3]
D) [−1, 3]
E) ℝ
---
Yukarıdaki parçalı yazımda sol parça −3, sağ parça 3 değerini sabit olarak alır; orta parça 2x + 1, x ∈ [−2, 1) için [−3, 3) aralığını tarar. Birleşim **[−3, 3]**, yanıt **A**.

(−3, 3) seçeneği uç değerlerin sabit parçalarda alındığını gözden kaçırmaktır. C seçeneği mutlak değerin her zaman negatif olmayan sonuç verdiğini sanmaktan doğar; iki mutlak değerin farkı negatif olabilir.
:::

### En büyük–en küçük ile tanımlanan fonksiyonlar

h(x) = max{f(x), g(x)} grafiği iki grafiğin her noktada üstte kalanından, min{f(x), g(x)} ise altta kalanından oluşur. Kesim noktaları kuralın değiştiği noktalardır; bu yüzden bu fonksiyonlar da parçalıdır.

:::dikkat Sık yapılan hata: Parçalı fonksiyonda koşulu denetlememek
Bir parçanın denklemini çözüp kökü doğrudan kabul etmek, sınavda en çok puan kaybettiren hatadır. x < 2 koşullu parçadan çıkan x = 2 kökü geçersizdir; ama x ≥ 2 parçasından da aynı kök çıkıyorsa o parçadan kabul edilir. Her kökün yanına hangi parçadan geldiğini ve koşulu sağlayıp sağlamadığını yazın.
:::

**Sınav ipucu:** Mutlak değerli fonksiyonların grafiği doğru parçalarından oluşur; kritik noktalardaki değerleri hesaplayıp (köşeler) uçlardaki eğimleri belirlemek grafiği çizmeye yeter. Görüntü kümesi ve en büyük–en küçük değer soruları bu köşe değerlerinden okunur.

## 5. Grafik Dönüşümleri: Öteleme

### Yatay ve düşey öteleme

a > 0 ve b > 0 olmak üzere:

| Fonksiyon | Grafiğe etkisi | Nokta dönüşümü |
|---|---|---|
| y = f(x − a) | a birim sağa | (x, y) → (x + a, y) |
| y = f(x + a) | a birim sola | (x, y) → (x − a, y) |
| y = f(x) + b | b birim yukarı | (x, y) → (x, y + b) |
| y = f(x) − b | b birim aşağı | (x, y) → (x, y − b) |

Yatay ötelemede yön, parantez içindeki işaretin **tersidir**; çünkü y = f(x − a) grafiğinde f'nin x = 0'daki değeri artık x = a'da alınır. Düşey ötelemede yön işaretle aynıdır.

Öteleme grafiğin biçimini değiştirmez. Bu nedenle:
- Parabolün tepe noktası, kübik fonksiyonun simetri merkezi, asimptotlar aynı miktarda taşınır.
- Yatay öteleme yatay asimptotu, düşey öteleme düşey asimptotu değiştirmez.
- y = a(x − r)² + k parabolü, y = ax² parabolünün r birim sağa, k birim yukarı ötelenmişidir.

:::ornek Örnek 9 — Birleşik dönüşümle nokta bulma
y = f(x) fonksiyonunun grafiği (−1, 4) noktasından geçmektedir. Buna göre y = 2f(x + 3) − 5 fonksiyonunun grafiği aşağıdaki noktalardan hangisinden geçer?

A) (2, 3)
B) (−4, 3)
C) (−4, −1)
D) (2, −1)
E) (−4, 13)
---
f(−1) değerini kullanmak için iç ifade −1 olmalıdır: x + 3 = −1 → x = −4.

y = 2f(−1) − 5 = 8 − 5 = 3. Nokta **(−4, 3)**, yanıt **B**.

(2, 3) seçeneği sola ötelemeyi sağa yapmaktan; (−4, −1) ise 2 katı uygulamayı unutmaktan (4 − 5 = −1) doğar. (−4, 13) ise 5'i çıkarmak yerine eklemekten doğar.
:::

### Tanım ve görüntü kümesine etki

- Yatay dönüşümler (f(x − a), f(kx), f(−x)) **tanım kümesini** değiştirir, görüntü kümesini değiştirmez.
- Düşey dönüşümler (f(x) + b, k·f(x), −f(x)) **görüntü kümesini** değiştirir, tanım kümesini değiştirmez.

:::ornek Örnek 10 — Yeni tanım kümesi
f fonksiyonunun tanım kümesi [0, 8] olduğuna göre g(x) = f(4 − 2x) fonksiyonunun en geniş tanım kümesi aşağıdakilerden hangisidir?

A) [−2, 2]
B) [0, 4]
C) [−12, 4]
D) [2, 6]
E) [−4, 0]
---
0 ≤ 4 − 2x ≤ 8 → −4 ≤ −2x ≤ 4 → −2 ≤ x ≤ 2 (eksi sayıya bölerken eşitsizlik yön değiştirir). Tanım kümesi **[−2, 2]**, yanıt **A**.

C seçeneği uç noktaları 4 − 2x kuralına koymaktan doğar: 4 − 0 = 4 ve 4 − 16 = −12. Bu, iç ifadeyi değil dış dönüşümü uygulamaktır.
:::

**Sınav ipucu:** Nokta sorularında dönüşüm sırasını ezberlemek yerine "bilinen f değerini kullanmak için iç ifade ne olmalı?" sorusunu sorun; iç ifadeyi bilinen girdiye eşitleyip x'i bulun, sonra dış işlemleri sırayla yapın. Bu yöntem dönüşüm ne kadar karmaşık olursa olsun hatasız sonuç verir.

## 6. Yansıma, Mutlak Değer ve Genişleme–Daralma

### Eksenlere ve orijine göre yansıma

| Fonksiyon | Dönüşüm | Nokta |
|---|---|---|
| y = −f(x) | x eksenine göre yansıma | (x, y) → (x, −y) |
| y = f(−x) | y eksenine göre yansıma | (x, y) → (−x, y) |
| y = −f(−x) | Orijine göre yansıma | (x, y) → (−x, −y) |
| y = f⁻¹(x) | y = x doğrusuna göre yansıma | (x, y) → (y, x) |

Yansıma monotonluğu tersine çevirir: f artan ise −f(x) ve f(−x) azalandır; iki yansıma art arda uygulanırsa (−f(−x)) monotonluk korunur.

### y = |f(x)| ve y = f(|x|)

Bu iki dönüşüm AYT'nin en sevdiği karşılaştırmalardır:

- **y = |f(x)|:** Grafiğin x ekseni üstündeki kısmı aynen kalır, altındaki kısmı x eksenine göre yukarı katlanır. Sonuç hiç negatif değer almaz.
- **y = f(|x|):** Grafiğin y ekseninin sağındaki (x ≥ 0) kısmı aynen kalır; sol kısım silinir ve sağ kısmın y eksenine göre aynası çizilir. Sonuç her zaman çift fonksiyondur.

:::ornek Örnek 11 — İki farklı mutlak değer dönüşümü
Tanım kümesi [−4, 5] olan f fonksiyonunun grafiği (−4, 2), (−1, −3), (2, 3) ve (5, 0) noktalarını bu sırayla birleştiren doğru parçalarından oluşmaktadır. f(|x|) = 1 denkleminin kök sayısı m, |f(x)| = 2 denkleminin kök sayısı n olduğuna göre m + n toplamı kaçtır?

A) 6
B) 7
C) 8
D) 9
E) 10
---
**m:** x ≥ 0 için f(x) = 1 çözülür. (−1, −3)–(2, 3) parçasının eğimi 2'dir; f(0) = −1 ve f(1) = 1 → x = 1. (2, 3)–(5, 0) parçası her birimde 1 iner; f(4) = 1 → x = 4. Pozitif kökler 1 ve 4, simetrikleriyle birlikte m = 4.

**n:** f(x) = 2 ya da f(x) = −2. f(x) = 2: ilk parçada x = −4, ikinci parçada x = 3/2, üçüncü parçada x = 3 → 3 kök. f(x) = −2: ilk parçada (2'den −3'e iner) x = −8/5, ikinci parçada x = −1/2 → 2 kök; üçüncü parça 0'ın altına inmez. n = 5.

m + n = **9**, yanıt **D**.

Hatalar: f(|x|) yerine f'nin kendi grafiğini kullanmak (sol parçadaki kökü de saymak) m'yi 3 yapar; f(x) = −2 durumunu unutmak n'yi 3'e düşürür.
:::

### Genişleme ve daralma

k > 0 olmak üzere:

- **y = k·f(x):** Ordinatlar k ile çarpılır; k > 1 ise grafik düşey yönde uzar, 0 < k < 1 ise basıklaşır. Kökler değişmez.
- **y = f(kx):** Apsisler k'ye bölünür; k > 1 ise grafik yatay yönde daralır. y eksenini kestiği nokta değişmez.

:::ornek Örnek 12 — Ötelenmiş çift fonksiyon
f(x) = x² + ax + 3 olmak üzere y = f(x − 1) fonksiyonu çift fonksiyondur. Buna göre f(1) kaçtır?

A) 2
B) 4
C) 5
D) 6
E) 8
---
y = f(x − 1) çift ise grafiği y eksenine (x = 0) göre simetriktir. Bu grafik f'nin 1 birim sağa ötelenmişi olduğuna göre f'nin simetri ekseni x = −1'dir: −a/2 = −1 → a = 2.

f(1) = 1 + 2 + 3 = **6**, yanıt **D**.

a = −2 alan öğrenci (öteleme yönünü ters düşünerek) f(1) = 2 bulur; A seçeneği bu hatanın karşılığıdır.
:::

:::dikkat Sık yapılan hata: Dönüşüm sırasını önemsiz sanmak
Düşey dönüşümlerde sıra önemlidir: önce 2 ile çarpıp sonra 1 çıkarmak 2f(x) − 1 verir; önce 1 çıkarıp sonra 2 ile çarpmak 2f(x) − 2 verir. Aynı şekilde "x eksenine göre yansıt, sonra 3 yukarı ötele" −f(x) + 3 iken "3 yukarı ötele, sonra yansıt" −f(x) − 3'tür. Sorudaki "sırasıyla" ifadesini her zaman işaretleyin.
:::

**Sınav ipucu:** |f(x)| sorularında yatay doğrunun negatif kısmı hiç kesmeyeceğini, f(|x|) sorularında ise grafiğin y eksenine göre simetrik olduğunu, yani sıfırdan farklı her kökün eşiyle geldiğini kullanın. Kök sayısı soruları bu iki gözlemle birkaç saniyede çözülür.

## 7. Grafiklerle Yorum

### Grafikten değer ve kök okuma

Grafik, köşe noktalarıyla verilmiş doğru parçalarından oluşuyorsa ara değerler eğimle hesaplanır. Aşağıdaki sorular grafik yorumunun ana türleridir:

- **f(a) değeri:** x = a düşey doğrusunun grafiği kestiği noktanın ordinatı.
- **f(x) = k kök sayısı:** y = k yatay doğrusunun grafiği kesme sayısı.
- **f(x) > 0 çözümü:** Grafiğin x ekseni üstündeki apsisleri; ≥ işaretinde x eksenini kestiği noktalar da eklenir.
- **f(x) > g(x):** f'nin grafiğinin g'nin grafiğinin üstünde kaldığı aralıklar.
- **f(f(x)) = k:** Önce f(t) = k'nin t köklerini bul; sonra her t için f(x) = t'nin köklerini say.

:::ornek Örnek 13 — Parametreye göre kök sayısı
Tanım kümesi [−4, 5] olan f fonksiyonunun grafiği (−4, −2), (−1, 4), (2, 1) ve (5, 5) noktalarını bu sırayla birleştiren doğru parçalarından oluşur. f(x) = m denkleminin tam 3 gerçek kökünün olmasını sağlayan kaç farklı m tam sayısı vardır?

A) 1
B) 2
C) 3
D) 4
E) 5
---
Parçaların taradığı değerler: birinci parça [−2, 4], ikinci parça [1, 4], üçüncü parça [1, 5].

- 1 < m < 4 iken y = m doğrusu her parçayı birer kez keser: 3 kök.
- m = 1 iken birinci parçada bir kök, ikinci ve üçüncü parçanın ortak köşesi x = 2'de bir kök: 2 kök.
- m = 4 iken x = −1 köşesi ve üçüncü parçada bir kök: 2 kök.

Uygun tam sayılar 2 ve 3: **2** değer, yanıt **B**.

C ya da D seçeneği uç değerleri (1 ve 4) dahil edip köşede iki parçanın aynı kökü paylaştığını gözden kaçırmaktan doğar.
:::

### Asimptotlu grafiklerin dönüşümü

y = 1/x grafiğinin asimptotları x = 0 ve y = 0'dır. y = 1/(x − a) + b grafiği bunun a birim sağa, b birim yukarı ötelenmişidir; asimptotlar x = a ve y = b olur. (px + q)/(x − a) biçimindeki bir fonksiyon bölme yapılarak bu kalıba getirilir: (2x + 1)/(x − 3) = 2 + 7/(x − 3).

:::ornek Örnek 14 — Asimptotları bulma
f(x) = (2x + 1)/(x − 3) fonksiyonunun grafiği y = 7/x grafiğinin hangi ötelemesiyle elde edilir?

A) 3 birim sağa, 2 birim yukarı
B) 3 birim sola, 2 birim yukarı
C) 2 birim sağa, 3 birim yukarı
D) 3 birim sağa, 1 birim yukarı
E) 1 birim sola, 3 birim aşağı
---
Bölme: 2x + 1 = 2(x − 3) + 7 olduğundan f(x) = 2 + 7/(x − 3). Bu, y = 7/x'te x yerine x − 3 yazıp 2 eklemektir: **3 birim sağa, 2 birim yukarı**, yanıt **A**. Asimptotlar x = 3 ve y = 2'dir.

B seçeneği x − 3'ü sola öteleme sanmaktır; D seçeneği yatay asimptotu pay ile paydanın sabitlerinden yanlış okumaktan doğar. Yatay asimptot baş katsayıların oranıdır: 2/1 = 2.
:::

:::dikkat Sık yapılan hata: Köşe noktalarını iki kez saymak
Doğru parçalarından oluşan grafiklerde yatay doğru tam bir köşeden geçiyorsa o köşe tek bir köktür; iki parçaya ait diye iki kez sayılmaz. Ayrıca en büyük ya da en küçük değerin alındığı köşede yatay doğru grafiğe "dokunur", geçmez; kök sayısı sorularında uç değerler ayrıca incelenmelidir.
:::

**Sınav ipucu:** Grafik sorularında önce köşe noktalarının ordinatlarını sıralayın (en küçükten en büyüğe). Kök sayısı yalnız bu değerlerde değişir; aradaki her aralık için kök sayısını bir kez hesaplamanız yeterlidir.

## 8. Özet Tablo

| Konu | Kural |
|---|---|
| Bileşke | (f∘g)(x) = f(g(x)), içten dışa |
| Bileşke özellikleri | Birleşmeli, değişmeli değil, I etkisiz |
| Ters varlığı | Birebir ve örten |
| Ters tanımı | f(a) = b ⇔ f⁻¹(b) = a |
| Bileşkenin tersi | (f∘g)⁻¹ = g⁻¹∘f⁻¹ |
| Rasyonel ters | (ax + b)/(cx + d) → (−dx + b)/(cx − a) |
| Kendi tersi | a = −d |
| Parçalı fonksiyon | Kök, parçanın koşuluyla denetlenir |
| f(x − a) + b | a sağa, b yukarı |
| −f(x) / f(−x) | x eksenine / y eksenine göre yansıma |
| ∣f(x)∣ | Negatif kısım yukarı katlanır |
| f(∣x∣) | Sağ yarı y eksenine göre aynalanır |
| k·f(x) / f(kx) | Düşey uzama / yatay daralma |
| Tanım kümesi | Yatay dönüşümlerle değişir |
| Görüntü kümesi | Düşey dönüşümlerle değişir |

:::akilda Akılda kalsın
**İçten dışa, tersten geri, parantez ters yönde.** Bileşkede içteki fonksiyon önce uygulanır; tersin sırası bileşkenin sırasının tersidir; parantez içindeki öteleme ters yönde, parantez dışındaki aynı yönde etki eder. Parçalı fonksiyonlarda her kök kendi aralığının koşuluyla, grafik sorularında her kök yatay doğruyla sayılır.
:::

**Sınav ipucu:** Bu tabloyu sınavdan önce bir kez de "nokta dönüşümü" diliyle tekrar edin: her dönüşümün (x, y) noktasını nereye götürdüğünü bilmek, grafik çizmeden çoğu soruyu çözmeye yeter.

## 9. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Parçalı fonksiyonla bileşke değeri:** Ara değerin aralığı belirlenir, doğru kural seçilir.
2. **Bileşkeden fonksiyon ya da değer bulma:** İç ifade bilinen sayıya eşitlenir.
3. **Devirli bileşke:** Birkaç değer hesaplanıp devir bulunur, üs devre bölünür.
4. **Ters fonksiyon değeri ve kuralı:** f(a) = b denklemi; rasyonel kalıp; kısıtlanmış parabolde işaret seçimi.
5. **(f∘g)⁻¹ ve f = f⁻¹ koşulu:** Sıra tersine döner; a = −d.
6. **Parçalı/mutlak değerli denklem:** Kritik noktalar, parça parça çözüm, koşul denetimi.
7. **Öteleme–yansıma ile nokta, tanım ve görüntü kümesi:** İç ifadeyi eşitleme yöntemi.
8. **∣f(x)∣ ve f(∣x∣) ile kök sayısı:** Katlama ve aynalama.
9. **Grafikten yorum:** Değer okuma, f(x) = k, f(x) ≤ 0, f(f(x)) = k sayma.
10. **Simetri ve monotonluk:** Ötelenmiş çift/tek fonksiyonun ekseni ya da merkezi; yansımanın artanlığı çevirmesi.

### Zaman kazandıran stratejiler

- **Seçenek sağlama:** Ters ya da bileşke kuralı soran sorularda bir x değeri (0, 1 gibi) seçip hem verilen ilişkiyi hem seçenekleri hesaplayın; uyuşmayanları eleyin.
- **Köşe tablosu:** Doğru parçalarıyla verilen grafiklerde köşe noktalarını bir tabloya yazın; her soruyu bu tablodan okuyun.
- **Kritik değer listesi:** Kök sayısı parametreye bağlıysa yalnız köşe ordinatlarında ve asimptot değerlerinde durum değişir.
- **Koşul sütunu:** Parçalı denklemlerde her kökün yanına "kabul/ret" yazın.

### Çalışma önerisi

- Her dönüşüm türü için kendi küçük örneğinizi kurun: y = x², y = |x|, y = 1/x ve y = 2ˣ grafiklerine sırayla öteleme, yansıma ve mutlak değer uygulayıp sonucu sözle tarif edin.
- Ters fonksiyon sorularını üstel–logaritmik fonksiyonlar konusuyla birlikte çalışın; AYT'de bu iki konu sık sık aynı soruda birleşir.
- Grafik yorum sorularını türev konusundaki artan–azalan ve ekstremum yorumlarıyla ilişkilendirin.

**Sınav ipucu:** AYT'de bu konudan gelen sorular genellikle tek adımlık bir kural sorusu değil, iki ya da üç kavramın birleşimidir (ör. parçalı fonksiyonun tersi, ötelenmiş grafiğin kök sayısı). Soruyu okurken kavramları ayrı ayrı işaretleyin ve sırayla uygulayın.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın fonksiyonlar (bileşke ve ters fonksiyon) ve fonksiyonlarda uygulamalar (fonksiyon grafiklerinin dönüşümleri, grafik yorumu) kazanımları ile ÖSYM'nin YKS AYT Matematik kapsamı (ortaöğretim matematik programına dayalı) esas alınarak yerleşik matematik bilgisi doğrultusunda özgün olarak hazırlanmıştır. 2024'ten itibaren 9–11. sınıflarda Türkiye Yüzyılı Maarif Modeli programı uygulandığından konu dağılımı sınıf düzeyine göre değişebilir; güncel ÖSYM kılavuzu takip edilmelidir. Örnek soruların tamamı özgündür ve sayısal sonuçları ayrıca hesaplanarak doğrulanmıştır.
:::
