:::bilgi Bu konuda neler öğreneceksiniz?
- Dik koordinat sistemi, bölgeler ve bir noktanın eksenlere, orijine ve doğrulara göre simetriği
- İki nokta arasındaki uzaklık, orta nokta, bir doğru parçasını belirli oranda bölen nokta
- Üçgenin ağırlık merkezi, paralelkenarın dördüncü köşesi ve köşeleri bilinen üçgenin alanı
- Eğim ve eğim açısı; paralel ve dik doğruların eğimleri
- Doğru denklemleri: nokta-eğim, iki nokta, eksenleri kestiği noktalar, eksenlere paralel doğrular
- İki doğrunun kesişme, paralellik ve çakışıklık koşulları
- Bir noktanın doğruya ve paralel iki doğrunun birbirine uzaklığı
- Katı cisimler: prizma, küp, dikdörtgenler prizması, silindir, piramit, koni ve küre; alan ve hacim
- Açınımlar, dönel cisimler, benzer cisimlerde alan ve hacim oranları, Euler bağıntısı
:::

## 1. Giriş: Analitik Geometri ve Katı Cisimler

**Analitik geometri**, geometrik şekilleri sayılarla ve denklemlerle inceleyen daldır. Bir noktayı sıralı bir sayı ikilisiyle, bir doğruyu ise bir denklemle ifade ettiğimizde, uzunluk, açı ve alan gibi geometrik büyüklükleri cebirsel işlemlerle hesaplayabiliriz. Bu yaklaşımın en büyük avantajı, şekil üzerinde tahmin yürütmek yerine kesin hesap yapılabilmesidir.

**Katı cisimler (uzay geometrisi)** ise üç boyutlu şekillerin yüzey alanlarını ve hacimlerini inceler. Sınav sorularında bu iki konu çoğunlukla düzlem geometrisindeki temel bilgilerle (Pisagor bağıntısı, özel dik üçgenler, çokgen ve daire alanları) birlikte kullanılır. Bu nedenle 3-4-5, 5-12-13, 6-8-10 ve 8-15-17 dik üçgenlerini, karenin köşegeninin a√2 ve eşkenar üçgenin alanının a²√3 / 4 olduğunu hatırlamanız işinizi çok kolaylaştırır.

Bu anlatımda şekil kullanılmadığından her durum sözle tarif edilmiştir. Analitik geometri sorularında kâğıda kabaca bir koordinat sistemi çizip noktaları yerleştirmeniz, katı cisim sorularında ise cismi ve gerekiyorsa açınımını çizmeniz önerilir.

## 2. Koordinat Düzlemi ve Noktanın Analitiği

### Dik koordinat sistemi

Düzlemde birbirine dik iki sayı doğrusu alınır: yatay olan **x ekseni (apsisler ekseni)**, dikey olan **y ekseni (ordinatlar ekseni)**. Kesiştikleri nokta **başlangıç noktası (orijin)** O(0, 0)'dır. Düzlemdeki her P noktası sıralı bir (x, y) ikilisine karşılık gelir: x'e **apsis**, y'ye **ordinat** denir. Sıralı ikilide sıra önemlidir; (2, 5) ile (5, 2) farklı noktalardır.

Eksenler düzlemi dört **bölgeye** ayırır. Bölgeler saat yönünün tersine numaralanır:

| Bölge | Apsis | Ordinat |
|---|---|---|
| I. bölge | x > 0 | y > 0 |
| II. bölge | x < 0 | y > 0 |
| III. bölge | x < 0 | y < 0 |
| IV. bölge | x > 0 | y < 0 |

Eksenler üzerindeki noktalar hiçbir bölgeye ait değildir: x ekseni üzerindeki noktaların ordinatı 0'dır, (a, 0); y ekseni üzerindekilerin apsisi 0'dır, (0, b).

Bir noktanın eksenlere uzaklığı da sık sorulur: P(x, y) noktasının **x eksenine uzaklığı |y|**, **y eksenine uzaklığı |x|**'tir. Bu bilgi ters gibi görünse de mantıklıdır: x eksenine uzaklık dikey bir mesafedir ve dikey konumu y belirler.

### Simetri

P(x, y) noktasının simetrikleri şöyledir:

| Simetri | Görüntü |
|---|---|
| x eksenine göre | (x, −y) |
| y eksenine göre | (−x, y) |
| Orijine göre | (−x, −y) |
| y = x doğrusuna göre | (y, x) |
| y = −x doğrusuna göre | (−y, −x) |
| x = k doğrusuna göre | (2k − x, y) |
| y = k doğrusuna göre | (x, 2k − y) |
| A(a, b) noktasına göre | (2a − x, 2b − y) |

Bir noktaya göre simetri alırken o nokta, asıl nokta ile görüntüsünün **orta noktasıdır**; son satırdaki formül bu fikirden çıkar.

### İki nokta arasındaki uzaklık

A(x₁, y₁) ve B(x₂, y₂) noktaları arasındaki uzaklık, yatay farkı ve dikey farkı dik kenar kabul eden bir dik üçgenin hipotenüsüdür:

**|AB| = √((x₂ − x₁)² + (y₂ − y₁)²)**

Farkların karesi alındığı için hangi noktadan çıkardığınız önemli değildir. Orijine uzaklık özel olarak √(x² + y²)'dir.

### Orta nokta ve bölen nokta

- [AB]'nin **orta noktası**: **M((x₁ + x₂) / 2, (y₁ + y₂) / 2)**. Koordinatların aritmetik ortalamasıdır.
- [AB]'yi **|AP| / |PB| = k** oranında içten bölen P noktası: **P((x₁ + k · x₂) / (1 + k), (y₁ + k · y₂) / (1 + k))**. Örneğin A(1, 2), B(10, 8) ve |AP| = 2|PB| ise P = ((1 + 20) / 3, (2 + 16) / 3) = (7, 6) olur. Pratik düşünce: P, A'dan B'ye giden yolun 2/3'ündedir; x değişimi 9'un 2/3'ü olan 6, y değişimi 6'nın 2/3'ü olan 4'tür.

### Üçgen ve paralelkenarla ilgili bağıntılar

- Köşeleri A(x₁, y₁), B(x₂, y₂), C(x₃, y₃) olan üçgenin **ağırlık merkezi**: **G((x₁ + x₂ + x₃) / 3, (y₁ + y₂ + y₃) / 3)**.
- ABCD **paralelkenarında** köşegenler birbirini ortaladığından köşegenlerin orta noktaları aynıdır: **A + C = B + D** (koordinatlar ayrı ayrı toplanır). Üç köşesi bilinen paralelkenarın dördüncü köşesi bu eşitlikle bulunur. Burada köşelerin sırasına dikkat edilmelidir: A ve C karşılıklı köşelerdir.
- Köşeleri bilinen üçgenin alanı (**determinant ya da "ayakkabı bağı" yöntemi**):

**A = |x₁(y₂ − y₃) + x₂(y₃ − y₁) + x₃(y₁ − y₂)| / 2**

Uygulamada köşeler alt alta yazılır, ilk köşe en alta tekrar eklenir; çapraz çarpımların farkının mutlak değerinin yarısı alınır. Alan sıfır çıkarsa üç nokta **doğrusaldır** (aynı doğru üzerindedir).

:::ornek Örnek 1 — İki nokta arasındaki uzaklık
A(−2, 3) ve B(4, −5) noktaları arasındaki uzaklık kaç birimdir?

A) 6
B) 8
C) 10
D) 12
E) 14
---
**1. adım:** Yatay fark: 4 − (−2) = 6. Dikey fark: −5 − 3 = −8.

**2. adım:** |AB| = √(6² + (−8)²) = √(36 + 64) = √100 = 10 birim.

**Kontrol:** Dik kenarları 6 ve 8 olan dik üçgenin hipotenüsü 10'dur (6-8-10). 14, farkları toplamanın; 8 ise yalnız dikey farkı almanın sonucudur. Aynı noktaların orta noktası (1, −1)'dir. **Doğru cevap: C.**
:::

:::ornek Örnek 2 — Paralelkenarın dördüncü köşesi
ABCD bir paralelkenar olmak üzere A(1, 2), B(5, 3) ve C(7, 7)'dir. D köşesinin koordinatları nedir?

A) (3, 6)
B) (11, 8)
C) (−1, −2)
D) (4, 6)
E) (3, 5)
---
**1. adım:** A ve C karşılıklı köşeler olduğundan A + C = B + D.

**2. adım:** x için: 1 + 7 = 5 + x → x = 3. y için: 2 + 7 = 3 + y → y = 6.

**3. adım:** D(3, 6).

**Kontrol:** (11, 8) noktası B + C − A işlemiyle bulunur; bu, köşe sırasını A, B, D, C gibi yanlış alan adayın sonucudur. (−1, −2) ise A + B − C işleminin, yani B ile C'yi karşılıklı köşe sanmanın sonucudur. **Doğru cevap: A.**
:::

:::ornek Örnek 3 — Koordinatlarla üçgen alanı
Köşeleri A(1, 1), B(7, 3) ve C(3, 9) olan üçgenin alanı kaç birimkaredir?

A) 18
B) 20
C) 22
D) 24
E) 44
---
**1. adım:** Formül: x₁(y₂ − y₃) + x₂(y₃ − y₁) + x₃(y₁ − y₂).

**2. adım:** 1 · (3 − 9) + 7 · (9 − 1) + 3 · (1 − 3) = −6 + 56 − 6 = 44.

**3. adım:** Alan = |44| / 2 = 22 birimkare.

**Kontrol (dikdörtgene tamamlama):** Üçgeni çevreleyen dikdörtgen x'te 1'den 7'ye, y'de 1'den 9'a uzanır: alanı 6 · 8 = 48. Dışarıda kalan üç dik üçgenin alanları 6 · 2 / 2 = 6, 4 · 6 / 2 = 12 ve 2 · 8 / 2 = 8'dir. 48 − (6 + 12 + 8) = 22 ✓. 44, ikiye bölmeyi unutmanın sonucudur. **Doğru cevap: C.**
:::

## 3. Eğim ve Eğim Açısı

### Tanım

Bir doğrunun x ekseninin pozitif yönüyle saat yönünün tersine yaptığı açıya **eğim açısı (α)**, bu açının tanjantına **eğim (m)** denir: **m = tan α**. Eğim, doğrunun "ne kadar dik" olduğunu ve hangi yöne yattığını gösterir.

A(x₁, y₁) ve B(x₂, y₂) noktalarından geçen doğrunun eğimi:

**m = (y₂ − y₁) / (x₂ − x₁)** = dikey değişim / yatay değişim

### Eğimin işareti ve özel durumlar

| Eğim açısı | Eğim | Doğrunun görünümü |
|---|---|---|
| α = 0° | m = 0 | Yatay (x eksenine paralel) |
| 0° < α < 90° | m > 0 | Soldan sağa yükselen |
| α = 90° | Tanımsız | Dikey (y eksenine paralel) |
| 90° < α < 180° | m < 0 | Soldan sağa alçalan |

Özel açıların eğimleri: tan 30° = √3 / 3, tan 45° = 1, tan 60° = √3, tan 120° = −√3, tan 135° = −1, tan 150° = −√3 / 3. Örneğin y = x doğrusunun eğim açısı 45°, y = −x doğrusununki 135°'dir.

### Paralel ve dik doğrular

- **Paralel doğruların eğimleri eşittir:** m₁ = m₂.
- **Dik doğruların eğimleri çarpımı −1'dir:** m₁ · m₂ = −1 (eksenlere paralel doğrular hariç). Pratikte eğim "ters çevrilip işareti değiştirilir": 2/3'e dik doğrunun eğimi −3/2'dir.

### Denklemden eğim okumak

- **y = mx + n** biçimindeki doğrunun eğimi **m**, y eksenini kestiği nokta **(0, n)**'dir.
- **ax + by + c = 0** biçimindeki doğrunun eğimi **m = −a / b**'dir (b ≠ 0). Bu formülü ezberlemek yerine denklemi y'yi yalnız bırakacak biçimde düzenleyerek de eğimi bulabilirsiniz.

:::dikkat Sık yapılan hata: Eğim formülünde işaret ve sıra
ax + by + c = 0 doğrusunun eğimi a / b değil, **−a / b**'dir. Örneğin 2x − 3y + 6 = 0 doğrusunda a = 2, b = −3 olduğundan m = −2 / (−3) = 2/3'tür. İki noktadan eğim hesaplarken de pay ve paydada **aynı sırayı** koruyun: (y₂ − y₁) / (x₂ − x₁). Pay ile paydayı ters yazmak (x farkı / y farkı) eğimin tersini verir.
:::

## 4. Doğru Denklemleri

Bir doğru, bir noktası ve eğimiyle ya da iki noktasıyla tek olarak belirlenir. Sınavda kullanılan biçimler şunlardır:

| Bilinen | Denklem |
|---|---|
| Bir nokta (x₁, y₁) ve eğim m | y − y₁ = m(x − x₁) |
| İki nokta | (y − y₁) / (y₂ − y₁) = (x − x₁) / (x₂ − x₁) |
| Eğim m ve y eksenini kesim noktası (0, n) | y = mx + n |
| Eksenleri (a, 0) ve (0, b)'de kesen | x / a + y / b = 1 |
| Orijinden geçen | y = mx |
| x eksenine paralel (yatay) | y = b |
| y eksenine paralel (dikey) | x = a |

Bazı hatırlatmalar:

- x ekseninin denklemi **y = 0**, y ekseninin denklemi **x = 0**'dır.
- **y = x** doğrusu I. ve III. bölgelerin açıortayı, **y = −x** doğrusu II. ve IV. bölgelerin açıortayıdır.
- Bir doğrunun x eksenini kestiği noktayı bulmak için **y = 0**, y eksenini kestiği noktayı bulmak için **x = 0** yazılır.
- Bir nokta bir doğrunun üzerindeyse koordinatları doğru denklemini **sağlar**. Bu, bilinmeyen katsayı bulmada en çok kullanılan yöntemdir.
- Doğrunun eksenlerle oluşturduğu dik üçgenin alanı **|a| · |b| / 2**'dir (a ve b eksen kesimleri).

:::ornek Örnek 4 — İki noktadan geçen doğru
A(2, −1) ve B(5, 8) noktalarından geçen doğrunun y eksenini kestiği noktanın ordinatı kaçtır?

A) −7
B) −5
C) 3
D) 5
E) 7
---
**1. adım:** Eğim m = (8 − (−1)) / (5 − 2) = 9 / 3 = 3.

**2. adım:** Nokta-eğim biçimi: y − (−1) = 3(x − 2) → y + 1 = 3x − 6 → y = 3x − 7.

**3. adım:** x = 0 için y = −7. Doğru, y eksenini (0, −7) noktasında keser.

**Kontrol:** B noktası denklemi sağlar: 3 · 5 − 7 = 8 ✓. 7 işaret hatasının sonucudur. **Doğru cevap: A.**
:::

:::ornek Örnek 5 — Dik doğru denklemi
2x − 3y + 6 = 0 doğrusuna dik olan ve (4, 1) noktasından geçen doğrunun y eksenini kestiği noktanın ordinatı kaçtır?

A) 3
B) 5
C) 6
D) 7
E) 14
---
**1. adım:** Verilen doğrunun eğimi m₁ = −2 / (−3) = 2/3.

**2. adım:** Dik doğrunun eğimi m₂ = −3/2 (çünkü 2/3 · (−3/2) = −1).

**3. adım:** y − 1 = −3/2 · (x − 4). x = 0 yazılırsa y − 1 = −3/2 · (−4) = 6 → y = 7.

**Kontrol:** Denklem genel biçimde 3x + 2y − 14 = 0 olur; (4, 1) için 12 + 2 − 14 = 0 ✓. 14, genel denklemdeki sabit terimdir ve ordinat değildir; y eksenini kesim noktası için 2y = 14 → y = 7 yazılmalıdır. **Doğru cevap: D.**
:::

:::ornek Örnek 6 — Eksenlerle oluşan üçgen
3x + 4y − 24 = 0 doğrusunun koordinat eksenleriyle oluşturduğu üçgenin alanı kaç birimkaredir?

A) 12
B) 24
C) 36
D) 48
E) 96
---
**1. adım:** y = 0 için 3x = 24 → x = 8; doğru x eksenini (8, 0)'da keser.

**2. adım:** x = 0 için 4y = 24 → y = 6; doğru y eksenini (0, 6)'da keser.

**3. adım:** Dik kenarları 8 ve 6 olan dik üçgenin alanı 8 · 6 / 2 = 24 birimkare.

**Kontrol:** Bu üçgenin hipotenüsü 10'dur (6-8-10); çevresi 24'tür. Alan ile çevrenin aynı sayı çıkması tesadüftür, birimleri farklıdır. 48, ikiye bölmeyi unutmanın sonucudur. **Doğru cevap: B.**
:::

## 5. İki Doğrunun Birbirine Göre Durumu

d₁: a₁x + b₁y + c₁ = 0 ve d₂: a₂x + b₂y + c₂ = 0 doğruları için üç durum vardır:

| Durum | Koşul | Ortak nokta |
|---|---|---|
| Kesişen | a₁ / a₂ ≠ b₁ / b₂ | 1 (denklem sisteminin tek çözümü) |
| Paralel | a₁ / a₂ = b₁ / b₂ ≠ c₁ / c₂ | Yok (çözüm yok) |
| Çakışık | a₁ / a₂ = b₁ / b₂ = c₁ / c₂ | Sonsuz (aynı doğru) |

İki doğrunun **kesim noktası**, denklemlerinin ortak çözümüdür. Örneğin x + y = 7 ve x − y = 1 doğruları toplanırsa 2x = 8, x = 4 ve y = 3 bulunur; kesim noktası (4, 3)'tür.

Kesişen doğrular için **diklik koşulu** genel biçimde **a₁a₂ + b₁b₂ = 0**'dır. Bu, m₁ · m₂ = −1 koşulunun katsayılarla yazılmış hâlidir ve eksenlere paralel doğruları da kapsar.

:::ornek Örnek 7 — Paralellik koşulu
ax + 2y − 3 = 0 ve 3x + (a + 1)y + 5 = 0 doğruları paraleldir. a'nın alabileceği değerlerin toplamı kaçtır?

A) −3
B) −1
C) 0
D) 1
E) 2
---
**1. adım:** Paralellik için a / 3 = 2 / (a + 1) → a(a + 1) = 6 → a² + a − 6 = 0 → (a + 3)(a − 2) = 0.

**2. adım:** a = 2 ya da a = −3.

**3. adım (çakışıklık kontrolü):** a = 2 için oranlar 2/3, 2/3 ve −3/5'tir; üçüncü oran farklı olduğundan doğrular paraleldir. a = −3 için oranlar −1, −1 ve −3/5'tir; yine paraleldir. İki değer de geçerlidir.

**4. adım:** Toplam = 2 + (−3) = −1.

**Kontrol:** Kökler toplamı, a² + a − 6 denkleminde −b/a = −1 olarak da doğrudan görülebilir; ancak çakışıklık kontrolü yapılmadan bu kısa yola güvenilmemelidir. 2 ya da −3 yalnızca köklerden birini alan adayın cevabıdır. **Doğru cevap: B.**
:::

## 6. Uzaklık Formülleri

### Noktanın doğruya uzaklığı

P(x₀, y₀) noktasının ax + by + c = 0 doğrusuna uzaklığı (P'den doğruya indirilen dikmenin uzunluğu):

**d = |a · x₀ + b · y₀ + c| / √(a² + b²)**

Uygulamada noktanın koordinatları doğru denkleminin sol tarafına yazılır, mutlak değeri alınır ve katsayıların karelerinin toplamının kareköküne bölünür. Orijinin ax + by + c = 0 doğrusuna uzaklığı |c| / √(a² + b²)'dir.

### Paralel iki doğru arasındaki uzaklık

ax + by + c₁ = 0 ve ax + by + c₂ = 0 doğruları arasındaki uzaklık:

**d = |c₁ − c₂| / √(a² + b²)**

Bu formül yalnızca x ve y katsayıları **aynı** olduğunda uygulanır. Katsayılar orantılı ama farklıysa (ör. 3x − 4y ve 6x − 8y) önce denklemlerden biri uygun sayıyla çarpılarak katsayılar eşitlenmelidir.

:::ornek Örnek 8 — Noktanın doğruya uzaklığı
P(2, 3) noktasının 3x + 4y + 2 = 0 doğrusuna uzaklığı kaç birimdir?

A) 2
B) 3
C) 4
D) 5
E) 20
---
**1. adım:** Pay: |3 · 2 + 4 · 3 + 2| = |6 + 12 + 2| = 20.

**2. adım:** Payda: √(3² + 4²) = √25 = 5.

**3. adım:** d = 20 / 5 = 4 birim.

**Kontrol:** 20, paydaya bölmeyi unutmanın sonucudur. **Doğru cevap: C.**
:::

:::ornek Örnek 9 — Paralel doğrular arası uzaklık
6x − 8y + 5 = 0 ve 3x − 4y − 5 = 0 doğruları arasındaki uzaklık kaç birimdir?

A) 1/2
B) 1
C) 3/2
D) 2
E) 3
---
**1. adım:** Katsayıları eşitlemek için ikinci denklem 2 ile çarpılır: 6x − 8y − 10 = 0.

**2. adım:** d = |5 − (−10)| / √(6² + 8²) = 15 / 10 = 3/2 birim.

**Kontrol:** Katsayıları eşitlemeden |5 − (−5)| / 10 = 1 bulan aday hatalı sonuca ulaşır; 2 ise |5 − (−5)| / 5 işleminin sonucudur. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata: Eşitlenmemiş katsayılar ve eksik mutlak değer
Paralel doğrular arası uzaklık formülünde x ve y katsayıları birebir aynı olmalıdır; orantılı olmaları yetmez. Noktanın doğruya uzaklığında ise pay mutlak değer içindedir: uzaklık hiçbir zaman negatif olamaz. Ayrıca denklem "y = 2x + 3" gibi verilmişse formülü uygulamadan önce 2x − y + 3 = 0 biçimine getirin.
:::

## 7. Katı Cisimlerde Temel Kavramlar

Uzayda kapalı bir bölgeyi sınırlayan cisimlere **katı cisim** denir. Düzlemsel çokgenlerle sınırlanan cisimlere **çokyüzlü** denir. Çokyüzlülerde:

- **Yüz:** Cismi sınırlayan çokgen bölgeler,
- **Ayrıt:** İki yüzün kesiştiği doğru parçaları,
- **Köşe:** Ayrıtların birleştiği noktalardır.

Dışbükey çokyüzlülerde **Euler bağıntısı** geçerlidir: **Köşe − Ayrıt + Yüz = 2**. Örneğin küpte 8 − 12 + 6 = 2, kare piramitte 5 − 8 + 5 = 2, üçgen prizmada 6 − 9 + 5 = 2'dir.

Alan ve hacim kavramları:

- **Yanal alan:** Taban(lar) dışındaki yüzeylerin alanı.
- **Tüm (yüzey) alan:** Yanal alan + taban alan(lar)ı.
- **Hacim:** Cismin kapladığı uzay; birimi cm³, m³ gibi küp birimlerdir. 1 dm³ = 1 litre, 1 cm³ = 1 mL'dir.

Cisimleri iki ailede düşünmek işinizi kolaylaştırır: **dik prizma ve silindir** ailesinde hacim = taban alanı · yükseklik; **piramit ve koni** ailesinde hacim = taban alanı · yükseklik / 3'tür.

## 8. Prizmalar

### Dik prizma

Birbirine paralel ve eş iki çokgen taban ile tabanlara dik dikdörtgen yan yüzlerden oluşan cisme **dik prizma** denir. Tabanın biçimine göre adlandırılır: üçgen prizma, kare prizma, altıgen prizma gibi. Taban çevresi Ç, taban alanı T, yükseklik h ise:

- **Yanal alan = Ç · h** (yan yüzler açıldığında bir kenarı Ç, diğeri h olan dikdörtgen oluşur)
- **Tüm alan = 2T + Ç · h**
- **Hacim = T · h**

### Dikdörtgenler prizması

Bütün yüzleri dikdörtgen olan prizmadır; ayrıtları a, b, c ile gösterilir.

- **Tüm alan = 2(ab + bc + ac)**
- **Hacim = a · b · c**
- **Cisim köşegeni = √(a² + b² + c²)** (birbirine en uzak iki köşeyi birleştiren doğru parçası; önce taban köşegeni √(a² + b²) bulunur, sonra bu köşegen ve c ile yeniden Pisagor uygulanır.)

### Küp

Bütün ayrıtları eşit (a) olan dikdörtgenler prizmasıdır. 6 kare yüz, 12 ayrıt ve 8 köşesi vardır.

- **Tüm alan = 6a²**, **hacim = a³**
- **Yüz köşegeni = a√2**, **cisim köşegeni = a√3**

:::ornek Örnek 10 — Dikdörtgenler prizması
Ayrıtları 3 cm, 4 cm ve 12 cm olan dikdörtgenler prizmasının cisim köşegeni kaç cm'dir?

A) 5
B) 12
C) 13
D) 15
E) 19
---
**1. adım:** Taban köşegeni = √(3² + 4²) = 5 cm.

**2. adım:** Cisim köşegeni = √(5² + 12²) = √169 = 13 cm. Doğrudan formülle: √(9 + 16 + 144) = 13.

**Kontrol:** Aynı prizmanın tüm alanı 2(12 + 36 + 48) = 192 cm², hacmi 3 · 4 · 12 = 144 cm³'tür. 5, yalnızca taban köşegenidir; 19 ise ayrıtları toplamaktır. **Doğru cevap: C.**
:::

:::ornek Örnek 11 — Küpte köşegenden hacim
Cisim köşegeninin uzunluğu 6√3 cm olan bir küpün hacmi kaç cm³'tür?

A) 36
B) 108
C) 216
D) 324
E) 648
---
**1. adım:** Cisim köşegeni a√3 = 6√3 → a = 6 cm.

**2. adım:** Hacim = 6³ = 216 cm³.

**Kontrol:** İlginç bir rastlantı olarak bu küpün tüm alanı da 6 · 36 = 216 cm²'dir; birimleri farklıdır. 36, bir yüzün alanıdır. **Doğru cevap: C.**
:::

## 9. Silindir

Tabanları birbirine paralel ve eş iki daire olan, yan yüzeyi tabanlara dik olan cisme **dik dairesel silindir** denir. Bir dikdörtgenin bir kenarı etrafında 360° döndürülmesiyle elde edilir; döndürme ekseni olan kenar yükseklik, diğer kenar yarıçap olur.

Yarıçap r, yükseklik h ise:

- **Yanal alan = 2πr · h** (açınımı, kenarları 2πr ve h olan bir dikdörtgendir)
- **Tüm alan = 2πr² + 2πrh = 2πr(r + h)**
- **Hacim = πr² · h**

Silindir bir prizma gibi düşünülebilir: tabanı daire olan prizmadır. Bu nedenle prizma formülleri (Ç · h, T · h) silindir için de aynen geçerlidir.

:::ornek Örnek 12 — Silindirin alanı ve hacmi
Taban yarıçapı 3 cm, yüksekliği 8 cm olan dik dairesel silindirin tüm alanı kaç cm²'dir?

A) 48π
B) 57π
C) 66π
D) 72π
E) 96π
---
**1. adım:** Yanal alan = 2π · 3 · 8 = 48π cm².

**2. adım:** İki taban alanı = 2 · π · 3² = 18π cm².

**3. adım:** Tüm alan = 48π + 18π = 66π cm².

**Kontrol:** 48π yalnızca yanal alandır; 57π bir tabanı eksik saymaktır (üstü açık kap); 72π ise hacimdir (π · 9 · 8). **Doğru cevap: C.**
:::

## 10. Piramit

Bir çokgen taban ile bu tabanın dışındaki bir noktayı (**tepe noktası**) tabanın köşelerine birleştiren üçgen yan yüzlerden oluşan cisme **piramit** denir. Tepe noktasından tabana indirilen dikmenin uzunluğu **yüksekliktir (h)**.

- **Hacim = Taban alanı · h / 3**
- **Tüm alan = Taban alanı + yan yüzlerin alanları toplamı**

Tabanı düzgün çokgen olan ve yüksekliğinin ayağı tabanın merkezine düşen piramide **düzgün piramit** denir. Düzgün piramitte bütün yan yüzler eş ikizkenar üçgenlerdir. Bir yan yüz üçgeninin tepe noktasından taban kenarına inen yüksekliğine **yan yüz yüksekliği** (apotem, h') denir.

Düzgün kare piramitte (taban kenarı a) üç önemli dik üçgen vardır:

- Yükseklik h, tabanın merkezinden kenara uzaklık a / 2 ve yan yüz yüksekliği h' arasında: **h'² = h² + (a / 2)²**.
- Yükseklik h, merkezden köşeye uzaklık a√2 / 2 ve yan ayrıt arasında: **yan ayrıt² = h² + (a√2 / 2)²**.
- Yan ayrıt, a / 2 ve h' arasında (yan yüz üçgeninde).

Bütün ayrıtları eşit (a) olan üçgen piramide **düzgün dörtyüzlü** denir. Dört yüzü eşkenar üçgendir: **tüm alan = a²√3**, **hacim = a³√2 / 12**, **yükseklik = a√6 / 3**.

:::ornek Örnek 13 — Düzgün kare piramit
Taban kenarı 10 cm, yüksekliği 12 cm olan düzgün kare piramidin tüm alanı kaç cm²'dir?

A) 240
B) 260
C) 340
D) 360
E) 400
---
**1. adım:** Tabanın merkezinden bir kenara uzaklık 10 / 2 = 5 cm. Yan yüz yüksekliği h' = √(12² + 5²) = √169 = 13 cm (5-12-13).

**2. adım:** Bir yan yüzün alanı = 10 · 13 / 2 = 65 cm². Dört yan yüz: 260 cm².

**3. adım:** Tüm alan = 100 + 260 = 360 cm².

**Kontrol:** 260 yalnız yanal alandır; 400, bu piramidin hacmidir (100 · 12 / 3). Yan yüz alanında yükseklik olarak 12 kullanmak (240 yanal alan + 100 = 340) en sık yapılan hatadır: yan yüzün yüksekliği piramidin yüksekliği değildir. **Doğru cevap: D.**
:::

## 11. Koni

Tabanı daire olan ve tepe noktası tabanın merkezinin tam üstünde bulunan cisme **dik dairesel koni** denir. Bir dik üçgenin dik kenarlarından biri etrafında 360° döndürülmesiyle elde edilir; eksen olan dik kenar yükseklik (h), diğer dik kenar yarıçap (r), hipotenüs ise **ana doğru (l)** olur.

- **l² = r² + h²**
- **Yanal alan = π · r · l**
- **Tüm alan = πr² + πrl = πr(r + l)**
- **Hacim = πr² · h / 3**

Koninin yanal yüzeyi açıldığında yarıçapı l olan bir **daire dilimi** elde edilir. Bu dilimin yay uzunluğu taban çevresine (2πr) eşit olduğundan merkez açısı:

**α = 360° · r / l**

Yanal alan formülü de buradan çıkar: dilim alanı = yay · yarıçap / 2 = 2πr · l / 2 = πrl.

**Kesik koni:** Bir koninin tabana paralel bir düzlemle kesilmesinden sonra alt kısımda kalan cisimdir. Taban yarıçapları R ve r, yüksekliği h ise hacmi **πh(R² + Rr + r²) / 3**'tür. Pratik yol, büyük koninin hacminden kesilen küçük koninin hacmini çıkarmaktır.

:::ornek Örnek 14 — Koni ve açınımı
Taban yarıçapı 6 cm, yüksekliği 8 cm olan dik dairesel koninin yanal yüzeyi açıldığında elde edilen daire diliminin merkez açısı kaç derecedir?

A) 120
B) 180
C) 216
D) 240
E) 270
---
**1. adım:** Ana doğru l = √(6² + 8²) = 10 cm.

**2. adım:** α = 360° · 6 / 10 = 216°.

**Kontrol:** Bu koninin yanal alanı π · 6 · 10 = 60π cm², tüm alanı 60π + 36π = 96π cm², hacmi π · 36 · 8 / 3 = 96π cm³'tür. Oranda l yerine h (8) kullanan aday 360 · 6 / 8 = 270° bulur; dilimin yarıçapı yükseklik değil, ana doğrudur. **Doğru cevap: C.**
:::

## 12. Küre

Uzayda sabit bir noktaya (merkez) eşit uzaklıktaki noktaların kümesine **küre yüzeyi**, bu yüzey ile iç bölgesinin birleşimine **küre** denir. Bir yarım dairenin çapı etrafında 360° döndürülmesiyle elde edilir. Yarıçapı r olan kürede:

- **Yüzey alanı = 4πr²** (aynı yarıçaplı dairenin alanının 4 katı)
- **Hacim = 4πr³ / 3**
- Yarım kürenin **tüm alanı = 2πr² + πr² = 3πr²** (eğri yüzey + düz daire yüzeyi), hacmi 2πr³ / 3'tür.
- Küre bir düzlemle kesildiğinde kesit **dairedir**. Düzlemin merkeze uzaklığı d ise kesit dairesinin yarıçapı **√(r² − d²)**'dir; en büyük kesit merkezden geçen düzlemle oluşur (büyük daire).

**Arşimet'in sonucu:** Bir küre, yarıçapı küreninkine ve yüksekliği çapa (2r) eşit bir silindirin içine tam yerleştirildiğinde kürenin hacmi silindir hacminin **2/3**'üdür; kürenin yüzey alanı da silindirin yanal alanına (2πr · 2r = 4πr²) eşittir.

:::ornek Örnek 15 — Taşırma (su yükselmesi)
Taban yarıçapı 6 cm olan dik silindir biçimindeki bir kapta bir miktar su vardır. Yarıçapı 3 cm olan demir bir bilye suya atılıyor ve tamamen batıyor; su taşmıyor. Su seviyesi kaç cm yükselir?

A) 1/2
B) 1
C) 3/2
D) 2
E) 3
---
**1. adım:** Bilyenin hacmi = 4π · 3³ / 3 = 36π cm³.

**2. adım:** Suyun yükselmesiyle oluşan silindir dilimi bu hacme eşittir: π · 6² · x = 36π → 36πx = 36π → x = 1 cm.

**Kontrol:** Batan cismin hacmi kadar su yer değiştirir (yükselen su hacmi = cismin hacmi). 3, bilyenin yarıçapıdır; 1/2 ise hacmi 2πr³ / 3 (yarım küre) alan adayın sonucudur. **Doğru cevap: B.**
:::

## 13. Benzer Cisimler, Dönel Cisimler ve Açınımlar

### Benzerlik oranı

Benzer iki cisimde karşılıklı uzunluklar oranı (benzerlik oranı) **k** ise:

- **Alanlar oranı = k²**
- **Hacimler oranı = k³**

Örneğin yarıçapı 2 katına çıkan kürenin yüzey alanı 4, hacmi 8 katına çıkar. Tersinden düşünülürse hacimleri oranı 8 / 27 olan iki benzer cismin benzerlik oranı 2/3, alanları oranı 4/9'dur. Bir koni tepe noktasından itibaren yüksekliğin yarısında tabana paralel kesilirse üstteki küçük koninin hacmi büyük koninin (1/2)³ = 1/8'i olur; alttaki kesik koni ise 7/8'idir.

### Dönel cisimler

Düzlemsel bir bölgenin bir eksen etrafında 360° döndürülmesiyle oluşan cisimlere **dönel cisimler** denir:

| Döndürülen bölge | Eksen | Oluşan cisim |
|---|---|---|
| Dikdörtgen | Bir kenarı | Silindir |
| Dik üçgen | Bir dik kenarı | Koni |
| Dik üçgen | Hipotenüs | Tabanları ortak iki koni |
| Yarım daire | Çapı | Küre |
| Dik yamuk | Tabanlara dik yan kenarı | Kesik koni |

Örneğin dik kenarları 3 ve 4 olan bir dik üçgen 4 birimlik kenar etrafında döndürülürse yarıçapı 3, yüksekliği 4 olan bir koni (hacmi 12π), 3 birimlik kenar etrafında döndürülürse yarıçapı 4, yüksekliği 3 olan bir koni (hacmi 16π) oluşur. Eksen seçimi sonucu değiştirir.

### Açınımlar

Bir cismin yüzeyinin düzleme açılmış hâline **açınım** denir. Küpün açınımı 6 kareden oluşur (11 farklı açınım biçimi vardır); silindirin açınımı iki daire ve bir dikdörtgenden, koninin açınımı bir daire ve bir daire diliminden oluşur. Küre yüzeyinin düzlemde tam bir açınımı yoktur.

:::dikkat Sık yapılan hata: Yükseklik, yan yüz yüksekliği ve ana doğru
Piramitte **cismin yüksekliği** (tepe noktasından tabana dikme) ile **yan yüz yüksekliği** (yan üçgenin yüksekliği) farklıdır: hacimde birincisi, yanal alanda ikincisi kullanılır. Konide de hacimde **h**, yanal alanda **l** kullanılır. Ayrıca piramit ve koni hacimlerinde **1/3** çarpanını, kürede **4/3** çarpanını unutmayın; prizma ve silindirde böyle bir çarpan yoktur.
:::

## 14. Özet Tablo

| Konu | Formül |
|---|---|
| İki nokta arası uzaklık | √((x₂ − x₁)² + (y₂ − y₁)²) |
| Orta nokta | ((x₁ + x₂)/2, (y₁ + y₂)/2) |
| Ağırlık merkezi | Koordinatların toplamı / 3 |
| Paralelkenar | A + C = B + D |
| Eğim | m = tan α = (y₂ − y₁)/(x₂ − x₁); ax + by + c = 0 için −a/b |
| Paralel / dik | m₁ = m₂ / m₁ · m₂ = −1 |
| Nokta-eğim denklemi | y − y₁ = m(x − x₁) |
| Eksen kesimleri | x/a + y/b = 1 |
| Noktanın doğruya uzaklığı | Mutlak değer(ax₀ + by₀ + c) / √(a² + b²) |
| Paralel doğrular arası | Mutlak değer(c₁ − c₂) / √(a² + b²) |

| Cisim | Alan | Hacim |
|---|---|---|
| Dik prizma | 2T + Ç · h | T · h |
| Dikdörtgenler prizması | 2(ab + bc + ac) | abc |
| Küp | 6a² | a³ |
| Silindir | 2πr(r + h) | πr²h |
| Piramit | T + yan yüzler | T · h / 3 |
| Koni | πr(r + l) | πr²h / 3 |
| Küre | 4πr² | 4πr³ / 3 |

:::akilda Akılda kalsın
- **"Fark, kare, topla, kök"**: İki nokta arası uzaklığın dört adımı.
- **"Karşı köşeler toplamı eşit"**: Paralelkenarda A + C = B + D.
- **"Dikse ters çevir, işareti değiştir"**: 2/3'e dik eğim −3/2'dir.
- **"Eğim eksi a bölü b"**: ax + by + c = 0 için m = −a/b.
- **"Sivri cisimde üçte bir"**: Piramit ve koninin hacmi, aynı taban ve yükseklikteki prizma ve silindirin üçte biridir.
- **"Küre dört"**: Yüzey 4πr², hacim 4πr³/3.
- **"Uzunluk k, alan k², hacim k³"**: Benzer cisimlerde oranlar.
:::

## 15. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Analitik geometri

1. **Nokta soruları:** Uzaklık, orta nokta, simetri, ağırlık merkezi, paralelkenarın dördüncü köşesi. Strateji: noktaları kabaca yerleştirin; cevabın hangi bölgede olacağını önceden tahmin etmek yanlış şıkları hızla eler.
2. **Eğim ve denklem:** İki noktadan, bir nokta ve eğimden ya da paralel/dik koşuldan doğru denklemi yazma. Strateji: önce eğimi bulun, sonra y − y₁ = m(x − x₁) yazın; sonucu verilen noktayla kontrol edin.
3. **Bilinmeyen katsayı:** "Doğru (a, 3) noktasından geçiyorsa a kaçtır?" ya da "Doğrular paralelse k kaçtır?" Strateji: noktayı denklemde yerine koyun ya da oranları eşitleyin; paralellikte çakışıklığı kontrol edin.
4. **Alan:** Doğrunun eksenlerle oluşturduğu üçgen ya da köşeleri verilen üçgen. Strateji: eksen kesimleri için x = 0 ve y = 0 yazın; genel üçgende determinant formülünü ya da dikdörtgene tamamlamayı kullanın.
5. **Uzaklık:** Noktanın doğruya, paralel doğruların birbirine uzaklığı. Strateji: denklemi genel biçime getirin, katsayıları eşitleyin.

### Katı cisimler

1. **Doğrudan formül soruları:** Hacim, yanal alan, tüm alan. Strateji: "yanal", "tüm" ve "üstü açık" ifadelerine dikkat edin; her biri farklı yüzeyleri kapsar.
2. **Köşegen ve yükseklik bulma:** Cisim köşegeni, yan yüz yüksekliği, ana doğru. Strateji: cismin içinde bir dik üçgen arayın ve Pisagor uygulayın.
3. **Taşırma ve doldurma:** Batan cismin hacmi kadar su yükselir; bir kaptan diğerine aktarılan sıvının hacmi korunur. Strateji: hacimleri eşitleyip bilinmeyen yüksekliği çözün.
4. **Benzerlik ve oran:** "Boyutlar 2 katına çıkarsa hacim kaç katına çıkar?" Strateji: k, k², k³ kuralını uygulayın.
5. **Dönel cisim ve açınım:** Hangi kenar etrafında döndürüldüğünü belirleyip r ve h'yi doğru yerleştirin; koni açınımında α = 360° · r / l bağıntısını kullanın.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın analitik geometri (noktanın ve doğrunun analitiği) ile katı cisimler kazanımları ve ÖSYM'nin KPSS Genel Yetenek ve TYT Temel Matematik sınavlarındaki geometri kapsamı esas alınarak, alandaki genel kabul görmüş bilgiler doğrultusunda özgün olarak hazırlanmıştır. Tüm örneklerin sayısal sonuçları hesaplanarak doğrulanmıştır. Bazı terimler (ör. "ana doğru / doğuran", "yan yüz yüksekliği / apotem") kaynaklara göre farklı adlandırılabilir.
:::
