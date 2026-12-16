:::bilgi Bu konuda neler öğreneceksiniz?
- Türevin işaretiyle artan ve azalan aralıkları belirleme; her yerde artan olma koşulu
- Kritik nokta kavramı, birinci türev testi ve yerel ekstremumlar
- Kapalı aralıkta mutlak maksimum ve mutlak minimum bulma
- İkinci türev testi, konkavlık (bükülme yönü) ve büküm noktası
- f′ ya da f″ hakkında verilen bilgiden f'nin grafiğini yorumlama
- Polinom grafiklerinin çizimi ve denklemlerin gerçek kök sayısı
- Optimizasyon (en büyük–en küçük değer) problemleri
- Hız–ivme problemleri ve ilişkili değişim oranları; Rolle ve Ortalama Değer teoremleri
:::

Türev alma kurallarını öğrendikten sonra asıl soru şudur: **Türev bize fonksiyon hakkında ne söyler?** Bu bölümde türevin işaretinden fonksiyonun arttığı-azaldığı yerleri, en büyük ve en küçük değerlerini, grafiğin bükülme yönünü okumayı öğreneceğiz. AYT Matematikte türev sorularının büyük kısmı bu uygulamalardan gelir; özellikle **f′ grafiğini yorumlama** ve **optimizasyon** soruları her yıl beklenmesi gereken tiplerdir.

## 1. Artan ve Azalan Fonksiyonlar

### Tanım ve türevle ilişkisi

Bir aralıktaki her x₁ < x₂ için f(x₁) < f(x₂) ise f o aralıkta **artan**, f(x₁) > f(x₂) ise **azalandır**. Türev teğetin eğimi olduğundan:

| Türevin işareti (aralıkta) | f'nin davranışı |
|---|---|
| f′(x) > 0 | Artan |
| f′(x) < 0 | Azalan |
| f′(x) = 0 (aralığın tamamında) | Sabit |

f′'nin yalnızca **tek tek noktalarda** sıfır olması artanlığı bozmaz. Örneğin f(x) = x³ için f′(0) = 0 olduğu hâlde f her yerde artandır.

### İşaret tablosu yöntemi

1. f′(x) bulunur ve çarpanlarına ayrılır.
2. Kökler (ve f′'nin tanımsız olduğu noktalar) sayı doğrusuna yerleştirilir.
3. Her aralıkta f′'nin işareti belirlenir: tek katlı köklerde işaret değişir, çift katlı köklerde değişmez.

### Her yerde artan (ya da azalan) olma koşulu

f′(x) = ax² + bx + c ikinci dereceden ise:

- Her yerde artan: a > 0 ve Δ ≤ 0
- Her yerde azalan: a < 0 ve Δ ≤ 0

Δ = 0 durumunda f′ yalnız bir noktada sıfır olur; bu, artanlığı bozmaz. Bu nedenle uç değerler dahil edilir.

:::ornek Örnek 1 — Azalan aralıktaki tam sayılar
f(x) = 2x³ + 3x² − 12x + 4 fonksiyonunun azalan olduğu en geniş aralıkta kaç tam sayı vardır?

A) 1
B) 2
C) 3
D) 4
E) 5
---
f′(x) = 6x² + 6x − 12 = 6(x² + x − 2) = 6(x + 2)(x − 1).

Baş katsayı pozitif olduğundan türev kökler arasında negatiftir: f, (−2, 1) aralığında azalandır.

Açık aralıktaki tam sayılar −1 ve 0'dır: 2 tane.

D seçeneği uç noktaları (−2 ve 1) da saymaktan doğar; azalan aralık açık aralık olarak (−2, 1) biçiminde yazıldığında uçlar dahil değildir. **Doğru cevap: B.**
:::

:::ornek Örnek 2 — Her yerde artan olma koşulu
f(x) = x³ − mx² + 12x fonksiyonu gerçek sayılarda artan olduğuna göre m'nin alabileceği en büyük değer kaçtır?

A) 3
B) 4
C) 12
D) 36
E) 6
---
f′(x) = 3x² − 2mx + 12 ≥ 0 her x için. Baş katsayı 3 > 0; Δ ≤ 0 olmalı:

4m² − 4 · 3 · 12 ≤ 0 → m² ≤ 36 → −6 ≤ m ≤ 6.

En büyük değer 6'dır. D seçeneği (36) m² için bulunan sınırdır; karekök almayı unutmak sık yapılan bir hatadır. **Doğru cevap: E.**
:::

**Sınav ipucu:** "Artan olduğu aralık" sorularında türevin baş katsayısının işaretini kontrol edin: pozitifse ikinci dereceden türev kökler **arasında** negatif, dışında pozitiftir.

## 2. Kritik Nokta ve Yerel Ekstremum

### Kritik nokta

Tanım kümesindeki bir a noktasında **f′(a) = 0** ya da **f′(a) tanımsız** ise a bir kritik noktadır. Yerel maksimum ve minimum yalnız kritik noktalarda (ve tanım kümesinin uçlarında) oluşabilir.

### Yerel ekstremum

x = a'nın yakınındaki tüm x'ler için f(a) ≥ f(x) ise f, a'da **yerel maksimum**, f(a) ≤ f(x) ise **yerel minimum** yapar. Yerel maksimum ve minimum değerlerine birlikte **yerel ekstremum** denir.

### Birinci türev testi

| f′'nin işaret değişimi (a'dan geçerken) | Sonuç |
|---|---|
| + → − | Yerel maksimum |
| − → + | Yerel minimum |
| Değişmiyor | Ekstremum yok |

**Fermat teoremi:** f, a'da türevlenebilir ve a'da yerel ekstremum yapıyorsa f′(a) = 0'dır. Bu koşul **gereklidir ama yeterli değildir.**

:::ornek Örnek 3 — Katlı köklerde işaret
Türevi f′(x) = x(x − 2)²(x + 3)³ olan bir f fonksiyonunun kaç yerel ekstremum noktası vardır?

A) 1
B) 3
C) 2
D) 0
E) 4
---
Kökler ve katlılıkları: x = 0 (tek katlı), x = 2 (çift katlı), x = −3 (üç katlı).

Tek katlı ve tek sayıda katlı köklerde işaret değişir; çift katlı köklerde değişmez. Bu nedenle x = 0 ve x = −3'te işaret değişir, x = 2'de değişmez.

Ekstremum sayısı 2'dir. B seçeneği her kökü ekstremum sayma hatasıdır; A seçeneği ise üç katlı kökü çift katlı gibi değerlendirmekten doğar. **Doğru cevap: C.**
:::

:::ornek Örnek 4 — Türevin tanımsız olduğu kritik noktalar
f(x) = |x² − 4| fonksiyonunun kaç yerel ekstremum noktası vardır?

A) 1
B) 2
C) 4
D) 3
E) 0
---
x² − 4'ün kökleri ±2'dir. Bu noktalarda fonksiyonun değeri 0'dır ve köşe vardır (f′ tanımsız). Mutlak değer hiçbir zaman negatif olmadığından f(±2) = 0 değerleri yerel minimumdur.

−2 < x < 2 aralığında f(x) = 4 − x²'dir; f′(x) = −2x, x = 0'da sıfırdır ve işaret + dan − ye döner: yerel maksimum, f(0) = 4.

Toplam 3 yerel ekstremum vardır. B seçeneği türevin tanımsız olduğu köşe noktalarını kritik nokta saymamaktan doğar. **Doğru cevap: D.**
:::

**Sınav ipucu:** Ekstremum sayısı sorularında türevin her kökünün **katlılığını** yazın. Tek katlı (ve tek sayıda katlı) kökler ekstremum, çift katlılar ekstremum değil. Mutlak değerli fonksiyonlarda köşe noktalarını da kritik nokta listesine ekleyin.

## 3. Mutlak Ekstremum

f'nin tanım kümesindeki en büyük değeri **mutlak maksimum**, en küçük değeri **mutlak minimum**dur.

**Ekstremum Değer Teoremi:** [a, b] kapalı aralığında sürekli bir fonksiyon bu aralıkta mutlak maksimum ve mutlak minimum değerlerini mutlaka alır.

**Yöntem (kapalı aralık):**

1. (a, b) içindeki kritik noktalar bulunur.
2. Kritik noktalardaki ve uç noktalardaki (a ve b) fonksiyon değerleri hesaplanır.
3. En büyüğü mutlak maksimum, en küçüğü mutlak minimumdur.

Açık aralıkta ya da tüm gerçek sayılarda mutlak ekstremum olmayabilir: f(x) = x³ fonksiyonunun ne mutlak maksimumu ne de mutlak minimumu vardır.

:::ornek Örnek 5 — Uç noktanın kazandığı durum
f(x) = x³ − 12x fonksiyonunun [−3, 5] aralığındaki mutlak maksimum değeri kaçtır?

A) 16
B) 9
C) 65
D) −16
E) 45
---
f′(x) = 3x² − 12 = 0 → x = ±2 (ikisi de aralıkta).

| x | f(x) |
|---|---|
| −3 | −27 + 36 = 9 |
| −2 | −8 + 24 = 16 |
| 2 | 8 − 24 = −16 |
| 5 | 125 − 60 = 65 |

Mutlak maksimum 65'tir (sağ uç). A seçeneği yerel maksimum değeridir; yerel maksimum her zaman mutlak maksimum değildir. D seçeneği ise mutlak minimumdur. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata: uç noktaları unutmak
Kapalı aralık sorularında yalnız türevin sıfır olduğu noktaları kontrol eden öğrenci, en büyük ya da en küçük değerin uç noktada alındığı durumlarda yanılır. Ayrıca kritik nokta aralığın dışındaysa (ör. parabolün tepe noktası) hesaba katılmaz. Her zaman tablo yapın: kritik noktalar + uç noktalar.
:::

**Sınav ipucu:** Mutlak ekstremum sorularında dört-beş satırlık bir değer tablosu yazmak, hem hatayı önler hem de aynı tablodan "maksimum + minimum", "maksimum − minimum" gibi farklı soru köklerine hızla yanıt verir.

## 4. İkinci Türev Testi, Konkavlık ve Büküm Noktası

### İkinci türev testi

f′(a) = 0 olsun.

- f″(a) < 0 ise a'da **yerel maksimum** (grafik aşağı doğru bükülmüş, tepe).
- f″(a) > 0 ise a'da **yerel minimum** (grafik yukarı doğru bükülmüş, çukur).
- f″(a) = 0 ise test **sonuç vermez**; birinci türev testi kullanılır.

### Konkavlık (bükülme yönü)

| İkinci türev | Grafiğin bükülmesi | Teğetlerin konumu |
|---|---|---|
| f″ > 0 | Yukarı doğru (çukurluk yukarıda, dışbükey/konveks) | Grafik teğetlerin üstünde |
| f″ < 0 | Aşağı doğru (çukurluk aşağıda, içbükey/konkav) | Grafik teğetlerin altında |

Terim kullanımı kaynaklara göre farklılık gösterebilir; soruda "çukurluk yönü" ya da "konkav" kelimesinin hangi anlamda kullanıldığına dikkat edin. Ders kitaplarında yaygın kullanım: f″ < 0 için "konkav", f″ > 0 için "konveks".

### Büküm (dönüm) noktası

Grafiğin bükülme yönünün değiştiği noktadır. **f″ işaret değiştirmelidir.** f″(a) = 0 olması tek başına yetmez: f(x) = x⁴ için f″(0) = 0 ama f″ her yerde ≥ 0 olduğundan büküm noktası yoktur.

**Üçüncü dereceden polinomlar:** f(x) = ax³ + bx² + cx + d'nin her zaman tek bir büküm noktası vardır ve apsisi **x = −b/(3a)**'dır. Grafik bu noktaya göre simetriktir; yerel ekstremum noktaları varsa bunların orta noktası büküm noktasıdır.

:::ornek Örnek 6 — İkinci türev testi
f(x) = x⁴ − 8x² fonksiyonunun yerel minimum değeri kaçtır?

A) 0
B) −8
C) −16
D) 16
E) −32
---
f′(x) = 4x³ − 16x = 4x(x − 2)(x + 2); kritik noktalar 0, 2, −2.

f″(x) = 12x² − 16: f″(0) = −16 < 0 → x = 0'da yerel maksimum; f″(±2) = 32 > 0 → x = ±2'de yerel minimum.

f(2) = 16 − 32 = −16 (f(−2) de aynı). Yerel minimum değeri −16'dır.

A seçeneği yerel maksimum değeridir (f(0) = 0). **Doğru cevap: C.**
:::

:::ornek Örnek 7 — Büküm noktaları
f(x) = x⁴ − 6x³ + 12x² − 5x fonksiyonunun grafiğinin büküm noktalarının apsisleri toplamı kaçtır?

A) 3
B) 2
C) 1
D) 6
E) 4
---
f″(x) = 12x² − 36x + 24 = 12(x² − 3x + 2) = 12(x − 1)(x − 2).

Kökler tek katlı olduğundan f″ her ikisinde de işaret değiştirir: büküm apsisleri 1 ve 2; toplam 3.

Kökler toplamı Vieta ile de −(−36)/12 = 3 olarak bulunur. Büküm için her zaman f″'nin işaret değiştirdiği kökler aranır; f′'nin kökleri ise ekstremum adaylarıdır ve bu iki liste karıştırılmamalıdır. **Doğru cevap: A.**
:::

:::ornek Örnek 8 — Üçüncü dereceden polinomun simetrisi
f(x) = x³ − 3x² + 4 fonksiyonunun yerel ekstremum noktalarını birleştiren doğru parçasının orta noktası aşağıdakilerden hangisidir?

A) (1, 4)
B) (2, 0)
C) (0, 4)
D) (1, 2)
E) (1, 0)
---
f′(x) = 3x² − 6x = 3x(x − 2): ekstremum noktaları (0, 4) ve (2, 8 − 12 + 4) = (2, 0).

Orta nokta ((0 + 2)/2, (4 + 0)/2) = (1, 2).

Kısa yol: üçüncü dereceden polinomun grafiği büküm noktasına göre simetriktir. Büküm apsisi −b/(3a) = 3/3 = 1, f(1) = 1 − 3 + 4 = 2. Sonuç aynıdır. **Doğru cevap: D.**
:::

**Sınav ipucu:** Üçüncü dereceden polinom sorularında büküm noktasını x = −b/(3a) ile hemen yazın; simetri sayesinde ekstremum noktalarının orta noktası, kök ortalaması gibi bilgiler tek adımda elde edilir.

## 5. f ve f′ Grafiklerini Yorumlama

ÖSYM bu konuda sıklıkla **f′'nin grafiğini** verir ve f hakkında soru sorar. Okuma kuralları:

| f′ grafiğinde gördüğünüz | f için anlamı |
|---|---|
| f′ > 0 (eksenin üstü) | f artan |
| f′ < 0 (eksenin altı) | f azalan |
| f′ ekseni keserek geçiyor (− → +) | f'nin yerel minimumu |
| f′ ekseni keserek geçiyor (+ → −) | f'nin yerel maksimumu |
| f′ eksene teğet (işaret değişmiyor) | Ekstremum yok |
| f′'nin yerel ekstremumu (tepe/çukur) | f'nin büküm noktası |
| f′ artan | f″ > 0, f'nin grafiği yukarı bükük |

**En sık hata:** f′'nin tepe noktasını f'nin maksimumu sanmak. f′'nin en büyük olduğu yer, f'nin **en hızlı arttığı** yerdir; maksimumu değil.

:::ornek Örnek 9 — f′ grafiğinden öncüllü yorum
Türevlenebilir bir f fonksiyonunun türevinin grafiği şöyle betimleniyor: f′ grafiği x = −3'te x eksenini aşağıdan yukarı keser, x = −1'de bir tepe yapar, x = 1'de x eksenine üstten teğet olur (değer 0, işaret pozitif kalır), x = 3'te yine bir tepe yapar ve x = 5'te x eksenini yukarıdan aşağı keser.

Buna göre
I. f'nin iki yerel ekstremum noktası vardır.
II. f, x = 1'de yerel minimum yapar.
III. f'nin grafiğinin büküm noktalarının apsisleri −1, 1 ve 3'tür.

ifadelerinden hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve II
D) I ve III
E) II ve III
---
**I:** f′ işaretini yalnız x = −3 (− → +, yerel minimum) ve x = 5'te (+ → −, yerel maksimum) değiştirir. İki ekstremum vardır. Doğru.

**II:** x = 1'de f′ = 0 ama işaret değişmez (iki yanda pozitif); ekstremum yoktur. Yanlış.

**III:** f′'nin yerel ekstremumları (−1'de tepe, 1'de çukur, 3'te tepe) f″'nin işaret değiştirdiği noktalardır; bunlar f'nin büküm noktalarıdır. Doğru.

Burada dikkat: x = 1, f′'nin hem sıfırı hem yerel minimumudur; f için ekstremum değil, büküm noktasıdır. **Doğru cevap: D.**
:::

:::ornek Örnek 10 — Değerleri sıralama
Türevi f′(x) = (x − 1)(x − 4) olan bir f fonksiyonu için f(1), f(2) ve f(4) değerlerinin doğru sıralaması aşağıdakilerden hangisidir?

A) f(1) < f(2) < f(4)
B) f(4) < f(2) < f(1)
C) f(2) < f(1) < f(4)
D) f(2) < f(4) < f(1)
E) f(4) < f(1) < f(2)
---
f′ işareti: x < 1'de +, 1 < x < 4'te −, x > 4'te +. Yani f, (1, 4) aralığında azalandır.

1 < 2 < 4 ve f bu aralıkta azaldığından f(1) > f(2) > f(4).

A seçeneği x değerlerinin sırasını f değerlerinin sırası sanmaktan doğar. Türevin işareti, aralık içindeki değerleri karşılaştırmanın en hızlı yoludur. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata: f′ grafiğini f grafiği gibi okumak
Soruda "f′'nin grafiği" yazıyorsa grafikteki tepe ve çukurlar f'nin ekstremumları değil, **büküm noktalarıdır**. f'nin ekstremumları f′'nin **x eksenini kestiği** yerlerdedir. Soru kökündeki üs işaretini (′) okumadan çözüme başlamak, bu konudaki en pahalı hatadır.
:::

**Sınav ipucu:** f′ grafiği verilen sorularda önce grafiğin altına f′'nin işaret tablosunu çıkarın (+, −), sonra okları (↗, ↘) çizin. Öncüllerin büyük kısmı bu iki satırla yanıtlanır.

## 6. Grafik Çizimi ve Gerçek Kök Sayısı

Bir polinomun grafiğini çizmek için şu bilgiler yeterlidir: kökler (varsa), y eksenini kestiği nokta, artan-azalan aralıklar, yerel ekstremum değerleri, büküm noktası ve x → ±∞ davranışı (baş terim).

### Kök sayısı

f(x) = 0 denkleminin gerçek kök sayısı, grafiğin x eksenini kesme sayısıdır. Üçüncü dereceden (baş katsayısı pozitif) bir polinom için:

| Yerel ekstremum değerleri | Gerçek kök sayısı |
|---|---|
| Maks > 0 ve min < 0 | 3 farklı |
| Maks = 0 ya da min = 0 | 2 farklı (biri çift katlı) |
| İkisi de aynı işaretli | 1 |
| Ekstremum yok | 1 |

**f(x) = k tipi sorular:** Denklemin kök sayısı, y = k yatay doğrusunun grafiği kaç noktada kestiğine bağlıdır.

:::ornek Örnek 11 — Parametreye göre kök sayısı
x³ − 3x² − 9x + m = 0 denkleminin üç farklı gerçek kökü olduğuna göre m'nin alabileceği kaç farklı tam sayı değeri vardır?

A) 29
B) 31
C) 33
D) 32
E) 30
---
g(x) = x³ − 3x² − 9x yazılırsa denklem g(x) = −m olur.

g′(x) = 3x² − 6x − 9 = 3(x − 3)(x + 1). Yerel maksimum g(−1) = −1 − 3 + 9 = 5, yerel minimum g(3) = 27 − 27 − 27 = −27.

y = −m doğrusu grafiği üç noktada kesmeli: −27 < −m < 5 → −5 < m < 27.

Tam sayılar −4, −3, …, 26: 26 − (−4) + 1 = 31 tane.

C seçeneği uçları (−5 ve 27) dahil etmekten doğar; uçlarda doğru grafiğe ekstremum noktasında teğet olur ve iki farklı kök kalır. **Doğru cevap: B.**
:::

**Sınav ipucu:** Parametreli kök sayısı sorularında parametreyi denklemin bir yanına yalnız bırakın (g(x) = k biçimi). Böylece sabit bir grafiği yatay bir doğruyla kesmek yeterli olur; ekstremum değerleri sınırları verir.

## 7. Optimizasyon (Maksimum–Minimum) Problemleri

Optimizasyon problemleri, bir niceliğin belirli kısıtlar altında en büyük ya da en küçük değerini bulmayı amaçlar.

### Çözüm adımları

1. **Değişkenleri tanımlayın** ve gerekiyorsa şekil çizin.
2. **Amaç fonksiyonunu** yazın (alan, hacim, maliyet, uzaklık…).
3. **Kısıt** yardımıyla amacı tek değişkene indirin.
4. **Tanım aralığını** belirleyin (uzunluklar pozitif, vb.).
5. Türevi sıfıra eşitleyin, kritik noktayı bulun.
6. Maksimum ya da minimum olduğunu doğrulayın (işaret tablosu ya da ikinci türev) ve **sorunun istediği niceliği** hesaplayın.

### Sık kullanılan sonuçlar

- Çevresi sabit dikdörtgenlerden alanı en büyük olan karedir.
- Toplamı sabit iki pozitif sayının çarpımı, sayılar eşitken en büyüktür.
- x > 0 için x + a/x ifadesinin en küçük değeri 2√a'dır (x = √a).
- Bir noktadan bir eğriye en kısa uzaklıkta, uzaklığın karesini en küçültmek yeterlidir.

:::ornek Örnek 12 — Nehir kenarında çit
Alanı 600 m² olan dikdörtgen biçimindeki bir arazinin bir kenarı nehir kıyısıdır ve bu kenara çit çekilmeyecektir. Diğer üç kenar için gereken çitin uzunluğu en az kaç metredir?

A) 40√3
B) 60
C) 20√6
D) 20√3
E) 100
---
Nehre dik kenarlar x, nehre paralel kenar y olsun: xy = 600 → y = 600/x.

Çit uzunluğu L(x) = 2x + 600/x, x > 0.

L′(x) = 2 − 600/x² = 0 → x² = 300 → x = 10√3. L″ = 1200/x³ > 0: minimum.

L = 20√3 + 600/(10√3) = 20√3 + 60/√3 = 20√3 + 20√3 = 40√3.

D seçeneği yalnız 2x terimini hesaplamaktan doğar. Kontrol: x + a/x tipine benzetirsek 2(x + 300/x) ≥ 2 · 2√300 = 40√3 ✓. **Doğru cevap: A.**
:::

:::ornek Örnek 13 — Bir noktaya en yakın uzaklık
y = x² parabolü üzerindeki noktaların (0, 5) noktasına olan en kısa uzaklığı kaç birimdir?

A) √19/2
B) 5
C) √21/2
D) 2
E) √5
---
Parabol üzerindeki nokta (x, x²) olsun. Uzaklığın karesi: d² = x² + (x² − 5)².

t = x² (t ≥ 0) alınırsa d² = t + (t − 5)². Türev: 1 + 2(t − 5) = 0 → t = 9/2.

d² = 9/2 + (9/2 − 5)² = 9/2 + 1/4 = 19/4 → d = √19/2.

B seçeneği parabolün tepe noktası (0, 0) ile olan uzaklıktır; "dik inen en kısadır" sezgisi burada yanıltıcıdır. √19/2 ≈ 2,18 < 5 olduğu kolayca görülür. **Doğru cevap: A.**
:::

:::ornek Örnek 14 — Toplam ve ters ile en küçük değer
x pozitif bir gerçek sayı olmak üzere x + 9/x ifadesinin alabileceği en küçük değer kaçtır?

A) 3
B) 9
C) 10
D) 6
E) 18
---
f(x) = x + 9/x → f′(x) = 1 − 9/x² = 0 → x = 3 (x > 0). f′ burada − den + ya geçer: minimum.

f(3) = 3 + 3 = 6.

A seçeneği en küçük değerin elde edildiği x değeridir. C seçeneği ise x = 1 için hesaplanan 1 + 9 değeridir. Genel sonuç: x + a/x ≥ 2√a. **Doğru cevap: D.**
:::

**Sınav ipucu:** Optimizasyonda en çok puan kaybı, kritik noktayı bulduktan sonra sorunun istediği niceliği hesaplamamaktan gelir. Soru "en büyük alan" diyorsa x'i değil alanı yazın; cevap anahtarında x değeri genellikle çeldirici olarak bulunur.

## 8. Hız, İvme, İlişkili Değişim Oranları ve Ortalama Değer Teoremleri

### Konum, hız, ivme

Doğrusal hareket eden bir cismin konumu s(t) ise:

- Hız: v(t) = s′(t)
- İvme: a(t) = v′(t) = s″(t)
- v(t) = 0 ve işaret değiştiriyorsa cisim o anda **yön değiştirir**.
- **Toplam yol**, yön değiştirme anlarından aralıklara bölünüp her aralıktaki yer değiştirmenin mutlak değerleri toplanarak bulunur. Yer değiştirme ise yalnız s(son) − s(ilk)'tir.

:::ornek Örnek 15 — Yön değiştirme anında ivme
Doğrusal bir yolda hareket eden bir cismin konumu s(t) = 2t³ − 15t² + 24t metredir. Cismin ilk kez yön değiştirdiği andaki ivmesi kaç m/s²'dir?

A) 18
B) −30
C) 0
D) −18
E) 6
---
v(t) = 6t² − 30t + 24 = 6(t − 1)(t − 4). Hız t = 1 ve t = 4'te işaret değiştirir; ilk yön değişimi t = 1'dedir.

a(t) = 12t − 30, a(1) = −18 m/s².

C seçeneği yön değiştirme anında ivmenin de sıfır olacağını sanmaktan doğar; o anda sıfır olan hızdır. A seçeneği t = 4'teki ivmedir (48 − 30). **Doğru cevap: D.**
:::

### İlişkili değişim oranları

Zamanla değişen ve birbirine bağlı nicelikler arasındaki bağıntı yazılır, **zamana göre türetilir** (zincir kuralı) ve bilinen oranlar yerine konur. Önemli kural: sayısal değerler **türev alındıktan sonra** yerine konur; önce konursa değişen nicelik sabitmiş gibi davranır.

:::ornek Örnek 16 — Koni biçimli kaba su doldurma
Tepesi aşağıda olan dik dairesel koni biçimli bir kabın taban yarıçapının yüksekliğine oranı 1/2'dir. Kaba saniyede 2π cm³ su akmaktadır. Su yüksekliği 4 cm olduğu anda su seviyesi saniyede kaç cm yükselir?

A) 2
B) 1/4
C) 1
D) 1/8
E) 1/2
---
Su yüksekliği h iken su yüzeyinin yarıçapı r = h/2'dir. Hacim: V = (1/3)πr²h = (1/3)π(h²/4)h = πh³/12.

Zamana göre türev: dV/dt = (πh²/4) · dh/dt.

h = 4 için: 2π = (π · 16/4) · dh/dt = 4π · dh/dt → dh/dt = 1/2 cm/s.

Sık yapılan hata, r = h/2 ilişkisini yerine koymadan r'yi sabit sanarak türev almaktır; bu durumda değişim hızı olduğundan büyük bulunur. Önce tek değişkenli hacim formülü kurulmalı, sayılar türev alındıktan sonra yerine konmalıdır. **Doğru cevap: E.**
:::

### Rolle ve Ortalama Değer Teoremi (ÖABT ağırlıklı)

- **Rolle:** f, [a, b]'de sürekli, (a, b)'de türevlenebilir ve f(a) = f(b) ise f′(c) = 0 olan en az bir c ∈ (a, b) vardır.
- **Ortalama Değer Teoremi:** Aynı süreklilik ve türevlenebilirlik koşullarında f′(c) = (f(b) − f(a))/(b − a) olan en az bir c ∈ (a, b) vardır. Geometrik olarak: kesene paralel bir teğet bulunur.

:::ornek Örnek 17 — Ortalama Değer Teoremi
f(x) = x² + 2x fonksiyonu için [0, 4] aralığında Ortalama Değer Teoremi'ni sağlayan c sayısı kaçtır?

A) 1
B) 3
C) 2
D) 3/2
E) 6
---
Kesen eğimi: [f(4) − f(0)]/4 = (16 + 8 − 0)/4 = 6.

f′(c) = 2c + 2 = 6 → c = 2.

İkinci dereceden fonksiyonlarda c her zaman aralığın orta noktasıdır; bu soruda da (0 + 4)/2 = 2. E seçeneği kesen eğiminin kendisidir. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata: yer değiştirme ile toplam yolu karıştırmak
s(son) − s(ilk) yer değiştirmedir. Cisim yol üzerinde geri dönmüşse toplam yol bundan büyüktür. "Toplam yol" ya da "aldığı yol" ifadesini gördüğünüzde önce hızın sıfır olduğu anları bulun ve yolu parçalara ayırın.
:::

**Sınav ipucu:** Fizik bağlamlı sorularda birimler de ipucudur: m → konum, m/s → hız (birinci türev), m/s² → ivme (ikinci türev). Sorulan birim hangi türevin hesaplanacağını gösterir.

## 9. Özet Tablo

| Soru | Araç | Kritik kontrol |
|---|---|---|
| Artan/azalan aralık | f′'nin işareti | Baş katsayı ve kök sırası |
| Her yerde artan | f′ ≥ 0: a > 0, Δ ≤ 0 | Uç değerler dahil |
| Yerel ekstremum | f′ işaret değişimi | Çift katlı kök ekstremum değil |
| Mutlak ekstremum | Kritik + uç noktalar | Aralık dışındaki kritik nokta atılır |
| İkinci türev testi | f″(a) işareti | f″(a) = 0 ise sonuç yok |
| Büküm noktası | f″ işaret değişimi | x⁴ örneği: f″ = 0 yetmez |
| Kübik polinom | Büküm x = −b/(3a) | Simetri merkezi |
| f′ grafiği | Kesim → ekstremum, tepe → büküm | f′ tepesi f'nin maksimumu değil |
| Kök sayısı | Ekstremum değerlerinin işareti | g(x) = k yaklaşımı |
| Optimizasyon | Amaç + kısıt → tek değişken | İstenen nicelik |
| Hareket | v = s′, a = s″ | Toplam yol ≠ yer değiştirme |
| İlişkili oranlar | Bağıntıyı zamana göre türet | Değerleri türevden sonra koy |

:::akilda Akılda kalsın
**f′ yönü, f″ biçimi söyler.** f′ pozitifse fonksiyon yükselir, negatifse alçalır; f″ pozitifse grafik gülümser, negatifse kaşlarını çatar. Ekstremum için türevin **işaret değiştirmesi**, büküm için ikinci türevin **işaret değiştirmesi** gerekir; sıfır olmak tek başına yetmez. Kapalı aralıkta uç noktaları asla unutmayın. Optimizasyonda amaç fonksiyonunu doğru kurmak sorunun yarısıdır.
:::

**Sınav ipucu:** Bu tablonun "Kritik kontrol" sütunu, ÖSYM'nin çeldiricilerini kurduğu noktaların listesidir; soruyu çözdükten sonra ilgili satırdaki kontrolü yapmak puanınızı korur.

## 10. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Aralık bulma:** Artan/azalan aralıklar ve bu aralıklardaki tam sayılar.
2. **Parametreli monotonluk:** "Her yerde artan" koşulu ile Δ ≤ 0.
3. **Ekstremum noktası ve değeri:** İki koşul (f′ = 0 ve f = verilen değer) ile parametre bulma.
4. **f′ ya da f″ grafiği yorumu:** Öncüllü sorular; işaret tablosu ve ok diyagramı ile çözülür.
5. **Mutlak ekstremum:** Kapalı aralıkta değer tablosu.
6. **Büküm noktası ve konkavlık:** İkinci türevin işaret tablosu; kübik polinomda simetri.
7. **Kök sayısı:** Ekstremum değerlerinin işaretleri, g(x) = k yöntemi.
8. **Optimizasyon:** Geometri (alan, hacim, uzaklık) ve ekonomi (kâr, maliyet) bağlamları.
9. **Hareket ve ilişkili oranlar:** Hız, ivme, toplam yol; genişleyen/dolan cisimler.

### Zaman kazandıran stratejiler

- **İşaret tablosu + ok diyagramı:** Tüm monotonluk ve ekstremum sorularının ortak aracıdır.
- **Kısa sonuçlar:** x + a/x ≥ 2√a; kübik büküm −b/(3a); ikinci derecede ODT'nin c'si aralığın orta noktası.
- **Kareli uzaklık:** Uzaklık sorularında karekökün türevini almak yerine d²'yi en küçükleyin.
- **Seçeneklerden geriye:** Optimizasyonda bulduğunuz değeri kısıtta yerine koyarak tutarlılık denetimi yapın.

### Çalışma önerisi

- Önce türev alma kurallarını hızlandırın; bu bölümdeki her soru birkaç türev hesabı içerir.
- f′ grafiği sorularını ayrı bir başlık olarak çalışın; aynı grafikten f için 5–6 farklı öncül üretmeyi deneyin.
- Optimizasyonda geometri formüllerini (silindir, koni, küre hacim ve alanları) tekrar edin.
- Bu konu, integral konusundaki "alan" ve "hız–yol" sorularıyla doğrudan bağlantılıdır.

**Sınav ipucu:** AYT'de türevin uygulamaları genellikle testin ikinci yarısında, orta-zor düzeyde yer alır; f′ grafiği sorusunu tablo yöntemiyle iki dakikanın altında çözebilecek düzeye gelmek, en verimli hazırlık hedefidir.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın 12. sınıf türevin uygulamaları kazanımları (artan-azalan fonksiyonlar, yerel ve mutlak ekstremum, optimizasyon problemleri) ile ÖSYM YKS AYT Matematik testinin kapsamı esas alınarak hazırlanmıştır. Rolle ve Ortalama Değer teoremleri ile ilişkili değişim oranları ÖABT Matematik (analiz) alan bilgisi için eklenmiştir; ikinci türev, konkavlık ve büküm noktası başlıklarının AYT'deki ağırlığı öğretim programı sürümüne göre değişebileceğinden ÖSYM'nin güncel kılavuzu takip edilmelidir. Konkav/konveks terimlerinin kullanımı kaynaklara göre farklılık gösterebilir. Örnek soruların tamamı özgündür ve her sonuç ikinci bir yöntemle kontrol edilmiştir.
:::
