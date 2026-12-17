:::bilgi Bu konuda neler öğreneceksiniz?
- İki ve üç değişkenli fonksiyonların tanım kümesini, grafiğini ve seviye eğrilerini
- Çok değişkenli limit ve sürekliliği; limitin olmadığını gösterme yollarını
- Kısmi türevi, Clairaut teoremini, diferansiyellenebilmeyi ve doğrusal yaklaşımı
- Zincir kuralını (ağaç diyagramı) ve kapalı fonksiyonların türevini
- Gradyan, yönlü türev, teğet düzlem ve normal doğruyu
- Yerel ekstremumları Hessian (ikinci türev) testiyle sınıflandırmayı; mutlak ekstremumları ve Lagrange çarpanlarını
- Çift ve üç katlı integralleri, integrasyon sırasını değiştirmeyi
- Kutupsal, silindirik ve küresel koordinatları; Jacobian ile değişken dönüşümünü
:::

Çok değişkenli analiz, ÖABT İlköğretim Matematik testinde analiz sorularının ileri basamağını oluşturur. Bu sorular genellikle iki gruba ayrılır: Kısa hesap gerektiren **işlem soruları** (kısmi türev, yönlü türev, teğet düzlem, kutupsal koordinatta çift katlı integral) ve kavramlar arası ilişkileri sınayan **öncüllü sorular** (kısmi türevin varlığı ile süreklilik, Hessian testinin sonuç vermediği durumlar, limitin yol bağımlılığı). Bu anlatım tek değişkenli analizden bildiğiniz kavramların çok boyuta nasıl genişlediğini ve nerede farklılaştığını vurgular; farklılaşan noktalar sınavın en sevdiği tuzaklardır.

## 1. Çok Değişkenli Fonksiyonlar, Limit ve Süreklilik

### Tanım kümesi ve seviye eğrileri

z = f(x, y) fonksiyonu düzlemdeki bir D bölgesinden gerçel sayılara tanımlıdır. Tanım kümesi tek değişkenli fonksiyonlardaki gibi belirlenir; ancak sonuç bir aralık değil bir bölgedir:

- √(9 − x² − y²) için x² + y² ≤ 9 (kapalı disk),
- ln(y − x) için y > x (açık yarı düzlem),
- 1/(x² − y) için y ≠ x² (parabol hariç düzlem).

f(x, y) = c eşitliğini sağlayan noktaların oluşturduğu eğriye **seviye eğrisi** denir; harita üzerindeki eş yükselti eğrileri buna örnektir. Üç değişkenli w = f(x, y, z) fonksiyonlarında aynı kavram **seviye yüzeyi** adını alır.

| Fonksiyon | Seviye eğrileri | Grafik |
|---|---|---|
| x² + y² | Merkezli çemberler | Paraboloid |
| x² − y² | Hiperboller (c = 0'da y = ±x) | Eyer (semer) yüzeyi |
| ax + by | Paralel doğrular | Düzlem |
| √(x² + y²) | Çemberler (eşit aralıklı) | Koni |

### Limit

lim((x, y)→(a, b)) f(x, y) = L ifadesi, (x, y) noktası (a, b)'ye **hangi yoldan yaklaşırsa yaklaşsın** f(x, y)'nin L'ye yaklaştığı anlamına gelir. Tek değişkende yalnız sağdan ve soldan yaklaşma varken düzlemde sonsuz sayıda yol vardır. Bu durum iki pratik kural doğurur:

1. **Limit yoktur:** İki farklı yol boyunca farklı değerler bulunursa limit yoktur. Genellikle y = mx doğruları ya da y = mx² parabolleri denenir.
2. **Limit vardır:** Bunu göstermek için yolların denenmesi yetmez; **sıkıştırma teoremi** ya da **kutupsal koordinat** kullanılır. x = r cos θ, y = r sin θ yazılıp ifade θ'dan bağımsız olarak r → 0 iken L'ye gidiyorsa limit L'dir.

Pratik bir ölçüt: Payda x² + y² gibi ikinci dereceden ve pay toplam derecesi 2'den büyük bir polinom ise limit genellikle 0'dır; dereceler eşitse genellikle limit yoktur. Ancak bu yalnız bir ipucudur, kanıt değildir.

**Süreklilik:** f, (a, b)'de tanımlı, limit var ve limit f(a, b)'ye eşitse f orada süreklidir. Polinomlar ve tanım kümelerinde rasyonel fonksiyonlar süreklidir.

:::ornek Örnek 1 — limit (kutupsal koordinat)
lim((x, y)→(0, 0)) (x³ + y³)/(x² + y²) limiti için aşağıdakilerden hangisi doğrudur?
A) Limit 1'dir.
B) Limit yoktur.
C) Limit 0'dır.
D) Limit 1/2'dir.
E) Limit sonsuzdur.
---
Doğru cevap **C**. Kutupsal koordinatta ifade r³(cos³θ + sin³θ)/r² = r(cos³θ + sin³θ) olur. ∣cos³θ + sin³θ∣ ≤ 2 olduğundan ifade mutlak değerce 2r'den küçüktür ve r → 0 iken 0'a gider. Paydanın sıfıra gitmesi limitin sonsuz ya da yok olduğu anlamına gelmez; payın derecesi (3) paydanınkinden (2) büyüktür.
:::

:::ornek Örnek 2 — limit (yol bağımlılığı)
f(x, y) = xy²/(x² + y⁴) fonksiyonunun (0, 0) noktasındaki limiti için aşağıdakilerden hangisi doğrudur?
A) Her y = mx doğrusu boyunca limit 0 olduğundan limit 0'dır.
B) Eksenler boyunca limit 0 olduğundan limit 0'dır.
C) Limit 1'dir.
D) x = y² eğrisi boyunca limit 1/2 olduğundan limit yoktur.
E) Limit sonsuzdur.
---
Doğru cevap **D**. y = mx boyunca m²x³/(x² + m⁴x⁴) = m²x/(1 + m⁴x²) → 0 bulunur. Ancak x = y² eğrisi boyunca y⁴/(2y⁴) = 1/2 elde edilir. İki farklı yolda farklı değer çıktığından limit yoktur. A seçeneği, tüm doğrular boyunca aynı değerin limitin varlığını kanıtladığı yanılgısıdır; paydadaki y⁴ terimi, doğru yerine parabolik yol denenmesini gerektirir.
:::

**Sınav ipucu:** Limit sorularında önce dereceleri karşılaştırın. Pay derecesi paydadan büyükse kutupsal koordinatla 0 olduğunu gösterin; dereceler "dengeli" ise (paydada x² + y⁴ gibi) uygun eğriyi (y² = x, y = x²) deneyin.

## 2. Kısmi Türev, Diferansiyellenebilme ve Doğrusal Yaklaşım

### Kısmi türev

fₓ(a, b) = lim(h→0) [f(a + h, b) − f(a, b)]/h. Uygulamada **diğer değişken sabit tutularak** türev alınır. Geometrik olarak fₓ(a, b), yüzeyin y = b düzlemiyle kesişim eğrisinin x yönündeki eğimidir.

İkinci mertebe türevler fₓₓ, fᵧᵧ, fₓᵧ = (fₓ)ᵧ ve fᵧₓ = (fᵧ)ₓ'tir. **Clairaut (Schwarz) teoremi:** Karışık türevler bir komşulukta sürekli ise fₓᵧ = fᵧₓ olur. Bu yüzden sınav sorularında türev sırası çoğu zaman sonucu değiştirmez; hesaplaması kolay olan sıra seçilmelidir.

**Laplace denklemi** fₓₓ + fᵧᵧ = 0'ı sağlayan fonksiyonlar **harmonik**tir: x² − y², xy, eˣ cos y, eˣ sin y, ln(x² + y²) (orijin dışında) örnektir. Isı ve potansiyel problemlerinde karşılaşılır.

### Diferansiyellenebilme

Çok değişkenli analizin en önemli farkı burada ortaya çıkar: **Kısmi türevlerin var olması sürekliliği bile garanti etmez.** f(x, y) = xy/(x² + y²), f(0, 0) = 0 fonksiyonunun orijinde iki kısmi türevi de vardır (ikisi de 0), ama fonksiyon orijinde sürekli değildir; çünkü kısmi türevler yalnız eksenler boyunca bakar.

f'nin (a, b)'de **diferansiyellenebilir** olması, f(a + Δx, b + Δy) − f(a, b) farkının fₓΔx + fᵧΔy doğrusal ifadesiyle "birinci mertebeden daha iyi" yaklaşılabilmesi demektir. İlişkiler şöyledir:

- Kısmi türevler bir komşulukta var ve sürekli ⇒ diferansiyellenebilir ⇒ sürekli ve tüm yönlü türevler var.
- Kısmi türevlerin varlığı ⇏ süreklilik.

### Tam diferansiyel ve doğrusal yaklaşım

**dz = fₓ dx + fᵧ dy** tam diferansiyeldir. Küçük değişimlerde Δz ≈ dz kullanılarak hesap makinesiz yaklaşık değerler bulunur: f(a + Δx, b + Δy) ≈ f(a, b) + fₓ(a, b)Δx + fᵧ(a, b)Δy. Bu, tek değişkenli teğet doğrusu yaklaşımının teğet düzlem karşılığıdır.

:::ornek Örnek 3 — işlem (karışık türev)
f(x, y) = x²eʸ + y·sin x fonksiyonu için fₓᵧ(0, 0) değeri kaçtır?
A) 0
B) 1
C) 2
D) −1
E) e
---
Doğru cevap **B**. fₓ = 2xeʸ + y cos x; y'ye göre türev fₓᵧ = 2xeʸ + cos x. (0, 0)'da 0 + 1 = 1 bulunur. Clairaut teoremine göre fᵧₓ'i hesaplamak da aynı sonucu verir: fᵧ = x²eʸ + sin x, fᵧₓ = 2xeʸ + cos x. A seçeneği y sin x teriminin karışık türevini (cos x) unutmaktan doğar.
:::

:::dikkat Sık yapılan hata
"Kısmi türevleri olan fonksiyon süreklidir" düşüncesi tek değişkenli analizdeki "türevlenebilen fonksiyon süreklidir" sonucunun yanlış genellemesidir. Çok değişkende süreklilik için kısmi türevlerin varlığı değil, diferansiyellenebilirlik gerekir. Öncüllü sorularda bu ifade neredeyse her zaman yanlış öncüldür.
:::

**Sınav ipucu:** Karışık türev sorularında hangi değişkene önce türev almanın kolay olduğuna bakın; Clairaut teoremi sırayı serbest bırakır. Öncüllü sorularda "kısmi türev ⇒ süreklilik" yanlış, "diferansiyellenebilir ⇒ sürekli" doğrudur.

## 3. Zincir Kuralı ve Kapalı Fonksiyonların Türevi

### Zincir kuralı

z = f(x, y) ve x = x(t), y = y(t) ise **dz/dt = (∂f/∂x)(dx/dt) + (∂f/∂y)(dy/dt)**. Ara değişkenler iki bağımsız değişkene bağlıysa (x = x(s, t), y = y(s, t)):

- ∂z/∂s = fₓ·xₛ + fᵧ·yₛ
- ∂z/∂t = fₓ·xₜ + fᵧ·yₜ

**Ağaç diyagramı** yöntemi: z'den ara değişkenlere, onlardan bağımsız değişkenlere dallar çizilir; istenen türev için z'den ilgili bağımsız değişkene giden **her yol** boyunca türevler çarpılır ve yollar toplanır. En sık hata yollardan birini atlamaktır.

### Kapalı fonksiyonların türevi

F(x, y) = 0 eğrisinde dy/dx = −Fₓ/Fᵧ. F(x, y, z) = 0 yüzeyinde z = z(x, y) için:

- **∂z/∂x = −Fₓ/F_z**, **∂z/∂y = −Fᵧ/F_z** (F_z ≠ 0).

Bu formüller zincir kuralından çıkar: F(x, y, z(x, y)) = 0 eşitliğinin x'e göre türevi Fₓ + F_z·zₓ = 0 verir. Eksi işaretini unutmak en yaygın hatadır.

:::ornek Örnek 4 — işlem (zincir kuralı)
w = x² + y² + z², x = t, y = t², z = t³ olduğuna göre t = 1 için dw/dt kaçtır?
A) 6
B) 3
C) 12
D) 14
E) 18
---
Doğru cevap **C**. dw/dt = 2x·1 + 2y·2t + 2z·3t². t = 1'de x = y = z = 1 olduğundan 2 + 4 + 6 = 12 bulunur. Sağlama: w = t² + t⁴ + t⁶ ⇒ w' = 2t + 4t³ + 6t⁵ = 12. A seçeneği iç türevleri (1, 2t, 3t²) unutup yalnız 2x + 2y + 2z almaktır.
:::

:::ornek Örnek 5 — işlem (kapalı türev)
x² + y² + z² + xyz = 4 denklemi (1, 1, 1) noktası civarında z = z(x, y) fonksiyonunu tanımlamaktadır. Bu noktada ∂z/∂y kaçtır?
A) 1
B) −3/2
C) −1/3
D) 1/3
E) −1
---
Doğru cevap **E**. F = x² + y² + z² + xyz − 4 için Fᵧ = 2y + xz = 3, F_z = 2z + xy = 3. ∂z/∂y = −Fᵧ/F_z = −1. Nokta yüzey üzerindedir: 1 + 1 + 1 + 1 = 4. A seçeneği formüldeki eksi işaretini unutmaktır. B seçeneği, F_z hesabında xyz teriminin z'ye göre türevini (xy) unutup F_z = 2 almaktan doğar; xyz terimi hem Fᵧ'ye (xz) hem F_z'ye (xy) katkı verir.
:::

**Sınav ipucu:** Zincir kuralı sorularında ağaç diyagramını çizin ve yol sayısını sayın; kapalı türev sorularında önce noktanın yüzey üzerinde olduğunu doğrulayın, sonra −Fₓ/F_z formülünü işaretiyle uygulayın.

## 4. Gradyan, Yönlü Türev ve Teğet Düzlem

### Gradyan ve yönlü türev

**∇f = (fₓ, fᵧ)** (üç değişkende (fₓ, fᵧ, f_z)). u **birim** vektör olmak üzere u yönündeki yönlü türev **D_u f = ∇f · u = ∣∇f∣cos α**'dır (α, ∇f ile u arasındaki açı). Bundan üç sonuç çıkar:

- En büyük yönlü türev ∣∇f∣'dir ve ∇f yönünde elde edilir (en hızlı artış).
- En küçük yönlü türev −∣∇f∣'dir ve −∇f yönündedir (en hızlı azalış).
- ∇f'ye dik yönlerde yönlü türev sıfırdır; bu yönler seviye eğrisinin teğet yönleridir. Dolayısıyla **∇f seviye eğrisine (yüzeyine) diktir**.

Verilen yön vektörü birim değilse önce uzunluğuna bölünmelidir; bu adım unutulursa sonuç vektörün uzunluğu kadar büyür.

### Teğet düzlem ve normal doğru

- z = f(x, y) grafiğinde (a, b, f(a, b)) noktasında: **z − f(a, b) = fₓ(a, b)(x − a) + fᵧ(a, b)(y − b)**.
- F(x, y, z) = c seviye yüzeyinde P noktasında: **∇F(P) · (x − x₀, y − y₀, z − z₀) = 0**. Normal doğru P'den geçen ve ∇F(P) yönündeki doğrudur.

:::ornek Örnek 6 — işlem (yönlü türev)
f(x, y) = x² + 3xy² fonksiyonunun (1, 1) noktasında v = (1, −1) vektörü yönündeki yönlü türevi kaçtır?
A) −√2/2
B) −1
C) √2/2
D) 11/√2
E) −√2
---
Doğru cevap **A**. ∇f = (2x + 3y², 6xy) = (5, 6). Birim vektör u = (1, −1)/√2. D_u f = (5 − 6)/√2 = −1/√2 = −√2/2. B seçeneği v'yi birim yapmamaktır. D seçeneği ikinci bileşenin işaretini kaçırmaktan doğar. Negatif sonuç, bu yönde fonksiyonun azaldığını gösterir.
:::

:::ornek Örnek 7 — işlem (teğet düzlem)
z = xy yüzeyine (2, 3, 6) noktasında çizilen teğet düzlemin denklemi aşağıdakilerden hangisidir?
A) z = 2x + 3y − 6
B) z = 3x + 2y
C) z = 3x + 2y + 6
D) z = 3x + 2y − 6
E) 3x + 2y + z = 6
---
Doğru cevap **D**. fₓ = y = 3, fᵧ = x = 2 olduğundan z − 6 = 3(x − 2) + 2(y − 3) ⇒ z = 3x + 2y − 6. Sağlama: (2, 3) için z = 6 + 6 − 6 = 6. A seçeneği kısmi türevleri yer değiştirmektir (fₓ = y olduğu unutulmuştur). B ve C noktadan geçmez. Bu düzlemin normal vektörü (3, 2, −1)'dir.
:::

:::dikkat Sık yapılan hata
Yönlü türev sorularında iki hata baskındır: Yön vektörünü birim vektöre çevirmemek ve "A noktasından B noktasına doğru" ifadesinde yönü B − A yerine B'nin kendisi olarak almak. Ayrıca en büyük artış hızı ∣∇f∣'dir; ∣∇f∣² ya da gradyanın bileşenleri toplamı değildir.
:::

**Sınav ipucu:** Teğet düzlem seçeneklerinde ilk iş, noktanın düzlemi sağlayıp sağlamadığını kontrol etmektir; ikinci iş normal vektörün gradyanla orantılı olup olmadığına bakmaktır. Bu iki kontrol çoğu çeldiriciyi hesapsız eler.

## 5. Ekstremum Problemleri ve Lagrange Çarpanları

### Yerel ekstremumlar ve Hessian testi

f'nin yerel ekstremumu olan iç noktada (türev varsa) **fₓ = fᵧ = 0**; bu noktalara kritik nokta denir. Sınıflandırma için **Hessian determinantı** kullanılır:

D = fₓₓ·fᵧᵧ − (fₓᵧ)²

| Koşul | Sonuç |
|---|---|
| D > 0, fₓₓ > 0 | Yerel minimum |
| D > 0, fₓₓ < 0 | Yerel maksimum |
| D < 0 | Eyer noktası |
| D = 0 | Test sonuç vermez |

**Eyer noktası**, bir yönde minimum, başka bir yönde maksimum gibi davranan kritik noktadır (x² − y² yüzeyinin orijini). D = 0 olduğunda fonksiyon doğrudan incelenmelidir: x⁴ + y⁴ orijinde minimum, x⁴ − y⁴ eyer, x³ + y² ise ne ekstremum ne de klasik eyerdir.

### Mutlak ekstremumlar

Sürekli bir fonksiyon **kapalı ve sınırlı** bir bölgede mutlak en büyük ve en küçük değerini alır (uç değer teoremi). Bunları bulmak için:

1. Bölgenin içindeki kritik noktalarda f hesaplanır.
2. Sınırda f, tek değişkenli bir fonksiyona indirgenir (parametrelendirme ya da Lagrange) ve ekstremumları bulunur.
3. Bulunan tüm değerlerin en büyüğü ve en küçüğü seçilir.

### Lagrange çarpanları

g(x, y) = c kısıtı altında f'nin ekstremumları **∇f = λ∇g** ve **g = c** sistemini sağlayan noktalardadır. Geometrik anlamı: Ekstremum noktasında f'nin seviye eğrisi kısıt eğrisine teğettir; iki gradyan paraleldir. Klasik sonuçlar:

- Sabit çevreli dikdörtgenlerin en büyük alanlısı karedir; sabit yüzey alanlı kutuların en büyük hacimlisi küptür.
- Orijinden ax + by + cz = d düzlemine en yakın uzaklık ∣d∣/√(a² + b² + c²)'dir.
- x²/a² + y²/b² = 1 elipsi üzerinde xy'nin en büyük değeri ab/2'dir.

:::ornek Örnek 8 — sınıflandırma (Hessian)
f(x, y) = 2x³ + 6xy + 3y² fonksiyonunun kritik noktaları için aşağıdakilerden hangisi doğrudur?
A) (0, 0) yerel minimum, (1, −1) eyer noktasıdır.
B) (0, 0) eyer noktası, (1, −1) yerel minimum noktasıdır ve f(1, −1) = −1'dir.
C) Her iki nokta da yerel minimumdur.
D) (0, 0) eyer noktası, (1, −1) yerel maksimum noktasıdır.
E) Tek kritik nokta (0, 0)'dır.
---
Doğru cevap **B**. fₓ = 6x² + 6y = 0, fᵧ = 6x + 6y = 0 ⇒ y = −x ve x² − x = 0; kritik noktalar (0, 0) ve (1, −1). fₓₓ = 12x, fᵧᵧ = 6, fₓᵧ = 6; D = 72x − 36. (0, 0)'da D = −36 < 0, eyer. (1, −1)'de D = 36 > 0, fₓₓ = 12 > 0, yerel minimum; f(1, −1) = 2 − 6 + 3 = −1. E seçeneği ikinci denklemi yalnız y = −x ile bırakıp birinciye yerleştirmemekten doğar.
:::

:::ornek Örnek 9 — Lagrange çarpanları
x²/8 + y²/2 = 1 elipsi üzerinde f(x, y) = xy fonksiyonunun alabileceği en büyük değer kaçtır?
A) 1
B) 4
C) 2
D) √2
E) 2√2
---
Doğru cevap **C**. ∇f = (y, x), ∇g = (x/4, y). y = λx/4 ve x = λy eşitliklerinden x² = 4y² bulunur. Kısıtta yerine yazılınca 4y²/8 + y²/2 = y² = 1 ⇒ y = ±1, x = ±2. En büyük değer (2, 1) noktasında 2'dir. Genel sonuç ab/2 = √8·√2/2 = 2 ile uyumludur. B seçeneği x ve y'nin en büyük değerlerini (2√2 ve √2) ayrı ayrı alıp çarpmaktır; bu iki değer aynı noktada gerçekleşmez.
:::

:::dikkat Sık yapılan hata
"fₓ = fᵧ = 0 olan her nokta ekstremumdur" düşüncesi yanlıştır; kritik nokta eyer noktası olabilir. İkinci hata D = 0 durumunda "ekstremum yoktur" demektir; doğrusu testin sonuç vermediği ve fonksiyonun doğrudan incelenmesi gerektiğidir. Kapalı bölgelerde ise yalnız iç kritik noktalara bakıp sınırı unutmak mutlak ekstremumu kaçırır.
:::

**Sınav ipucu:** Ekstremum sorularında D'yi genel x, y cinsinden bir kez yazın, sonra her kritik noktaya yerleştirin. Lagrange sorularında simetrik problemlerin (kutu, dikdörtgen) cevabının simetrik nokta olduğunu bekleyin; seçenekleri buna göre ön eleme yapın.

## 6. Çift ve Üç Katlı İntegraller

### Fubini teoremi ve ardışık integral

f, R = [a, b] × [c, d] dikdörtgeninde sürekliyse **∬_R f dA = ∫ₐᵇ∫_c^d f dy dx = ∫_c^d∫ₐᵇ f dx dy**. f(x, y) = g(x)h(y) biçimindeyse integral iki tek değişkenli integralin çarpımıdır.

### Genel bölgeler

- **I. tip bölge:** a ≤ x ≤ b, g₁(x) ≤ y ≤ g₂(x) ⇒ ∫ₐᵇ∫_{g₁(x)}^{g₂(x)} f dy dx.
- **II. tip bölge:** c ≤ y ≤ d, h₁(y) ≤ x ≤ h₂(y) ⇒ ∫_c^d∫_{h₁(y)}^{h₂(y)} f dx dy.

İç integralin sınırları dış değişkene bağlı olabilir, dış integralin sınırları ise sabit olmalıdır. **İntegrasyon sırasını değiştirmek** için bölge çizilir ve diğer tipte yeniden betimlenir. Bu yöntem e^(x²), sin(x²), √(x³ + 1) gibi elemanter ters türevi olmayan integrandlarda zorunludur.

### Uygulamalar

- ∬_D 1 dA = D'nin alanı; ∬_D f dA (f ≥ 0) = grafik altındaki hacim.
- Kütle M = ∬ ρ dA; ağırlık merkezi x̄ = (1/M)∬ xρ dA.
- Üç katlı integral ∭_E 1 dV = E'nin hacmi. Köşeleri orijin ve (a, 0, 0), (0, b, 0), (0, 0, c) olan dörtyüzlünün hacmi abc/6'dır.

:::ornek Örnek 10 — sıra değiştirme
∫₀⁴ ∫_{√y}^{2} √(x³ + 1) dx dy integralinin değeri aşağıdakilerden hangisidir?
A) 52/9
B) 26/9
C) 52/3
D) 2
E) 104/9
---
Doğru cevap **A**. √(x³ + 1)'in x'e göre elemanter ters türevi yoktur; sıra değiştirilir. Bölge √y ≤ x ≤ 2, 0 ≤ y ≤ 4; aynı bölge 0 ≤ x ≤ 2, 0 ≤ y ≤ x² olarak yazılır. ∫₀² x²√(x³ + 1) dx = (2/9)(x³ + 1)^(3/2)∣₀² = (2/9)(27 − 1) = 52/9. B seçeneği 2/9 yerine 1/9 almaktır. Bölgenin doğru çizilmesi, y sınırlarının 0 ile x² olduğunu görmenin tek güvenli yoludur.
:::

:::ornek Örnek 11 — üç katlı integral
x, y, z ≥ 0 ve x + y + z ≤ 1 ile tanımlı dörtyüzlü üzerinde ∭ z dV integralinin değeri kaçtır?
A) 1/6
B) 1/12
C) 1/24
D) 1/8
E) 1/48
---
Doğru cevap **C**. ∫₀¹∫₀^{1−x}∫₀^{1−x−y} z dz dy dx = ∫₀¹∫₀^{1−x} (1 − x − y)²/2 dy dx = ∫₀¹ (1 − x)³/6 dx = 1/24. A seçeneği dörtyüzlünün hacmidir; integrand hesaba katılmamıştır. Sağlama: z'nin ortalama değeri (ağırlık merkezinin z koordinatı) 1/4 olduğundan sonuç hacim × 1/4 = 1/24'tür.
:::

**Sınav ipucu:** Çift katlı integral sorusunda iç integralin ters türevi bulunamıyorsa bu, sıra değiştirmenin istendiğinin açık işaretidir. Sıra değiştirmeden önce bölgeyi mutlaka çizin.

## 7. Kutupsal, Silindirik ve Küresel Koordinatlar

### Kutupsal koordinatlar

x = r cos θ, y = r sin θ, r² = x² + y², tan θ = y/x. θ belirlenirken noktanın bölgesine bakılmalıdır: (−1, √3) için tan θ = −√3, ama nokta ikinci bölgede olduğundan θ = 2π/3'tür. Sık görülen kutupsal eğriler:

| Kutupsal denklem | Kartezyen karşılık |
|---|---|
| r = a | x² + y² = a² |
| r = 2a cos θ | (x − a)² + y² = a² |
| r = 2a sin θ | x² + (y − a)² = a² |
| θ = α | Orijinden geçen doğru |

Çift katlı integralde **dA = r dr dθ**'dır. Daire, halka ve daire dilimi biçimindeki bölgelerde ve integrandda x² + y² bulunduğunda kutupsal dönüşüm kullanılır. Bu dönüşümle elde edilen ünlü sonuç: ∬_{R²} e^(−(x² + y²)) dA = π, dolayısıyla ∫ e^(−x²) dx (−∞'dan ∞'a) = √π.

### Silindirik ve küresel koordinatlar

| Sistem | Dönüşüm | Hacim elemanı |
|---|---|---|
| Silindirik | x = r cos θ, y = r sin θ, z = z | r dz dr dθ |
| Küresel | x = ρ sin φ cos θ, y = ρ sin φ sin θ, z = ρ cos φ | ρ² sin φ dρ dφ dθ |

Küresel koordinatta φ ∈ [0, π] z ekseniyle yapılan açı, θ ∈ [0, 2π] xy düzlemindeki açıdır. Silindir, koni ve paraboloid içeren bölgelerde silindirik; küre ve küre dilimlerinde küresel koordinatlar uygundur.

### Genel değişken dönüşümü ve Jacobian

x = x(u, v), y = y(u, v) dönüşümünde **dA = ∣∂(x, y)/∂(u, v)∣ du dv**. Jacobian determinant ∂(x, y)/∂(u, v) = xᵤyᵥ − xᵥyᵤ'dur. Dönüşüm u, v'yi x, y cinsinden veriyorsa ∂(x, y)/∂(u, v) = 1/[∂(u, v)/∂(x, y)] kullanılır. u = x + y, v = x − y için ∂(u, v)/∂(x, y) = −2, dolayısıyla ∣∂(x, y)/∂(u, v)∣ = 1/2'dir.

:::ornek Örnek 12 — kutupsal integral
x² + y² ≤ 9 diski üzerinde ∬ 1/(1 + x² + y²) dA integralinin değeri aşağıdakilerden hangisidir?
A) 2π ln 10
B) π ln 10
C) π ln 9
D) π/10
E) 2π arctan 3
---
Doğru cevap **B**. Kutupsal koordinatta ∫₀^{2π}∫₀³ r/(1 + r²) dr dθ = 2π·(1/2)ln(1 + r²)∣₀³ = π ln 10. A seçeneği u = 1 + r² dönüşümündeki 1/2 çarpanını unutmaktır. E seçeneği r çarpanını yazmayıp ∫dr/(1 + r²) hesaplamaktan doğar; Jacobian'ın unutulması bu soru tipinin en sık çeldiricisidir.
:::

:::ornek Örnek 13 — hacim (silindirik koordinat)
z = √(x² + y²) konisi ile z = 2 düzlemi arasında kalan cismin hacmi kaç birim küptür?
A) 8π
B) 16π/3
C) 4π/3
D) 8π/3
E) 4π
---
Doğru cevap **D**. Koni z = 2 düzlemini r = 2 çemberinde keser. Silindirik koordinatta V = ∫₀^{2π}∫₀² (2 − r) r dr dθ = 2π(4 − 8/3) = 8π/3. Sağlama: Taban yarıçapı 2, yüksekliği 2 olan koninin hacmi (1/3)π·4·2 = 8π/3'tür. A seçeneği aynı boyutlu silindirin hacmidir. B seçeneği silindirden koninin hacmini çıkarmaktır; yani koninin dışında, silindirin içinde kalan bölgenin hacmidir.
:::

:::ornek Örnek 14 — Jacobian
x + y = 1, x + y = 3, x − y = 0 ve x − y = 2 doğrularıyla sınırlı paralelkenar bölge R olsun. ∬_R (x + y) dA integralinin değeri kaçtır?
A) 2
B) 8
C) 16
D) 4
E) 6
---
Doğru cevap **D**. u = x + y ∈ [1, 3], v = x − y ∈ [0, 2] dönüşümüyle bölge dikdörtgene dönüşür; ∣∂(x, y)/∂(u, v)∣ = 1/2. İntegral ∫₁³∫₀² u·(1/2) dv du = (1/2)·2·(9 − 1)/2 = 4. B seçeneği Jacobian'ı unutmak, C seçeneği ∂(u, v)/∂(x, y) = −2'nin mutlak değerini çarpan olarak kullanmaktır. Hangi Jacobian'ın kullanılacağı, dA'nın hangi değişkenlere göre yazıldığına bağlıdır.
:::

**Sınav ipucu:** Çok katlı integral sorularında koordinat sistemini bölgenin biçimi belirler: daire/halka → kutupsal, silindir/koni/paraboloid → silindirik, küre → küresel. Seçeneklerde Jacobian'ın unutulmasıyla oluşan değeri baştan tahmin edip eleyin.

## 8. Öğretim Boyutu ve Kavram Yanılgıları

İlköğretim matematik öğretmeni adaylarının çok değişkenli analizde yaşadığı güçlükler, öğrencilerine aktarabilecekleri yanılgılar açısından da önemlidir. Matematik eğitimi literatüründe sık raporlanan güçlükler şunlardır:

- **Tek değişkenli sonuçları körü körüne genellemek:** Kısmi türevin varlığından süreklilik çıkarmak, kritik noktayı her zaman ekstremum sanmak.
- **Yol bağımlılığını kavrayamamak:** Birkaç yoldan aynı limiti bulup limitin var olduğuna karar vermek.
- **Üç boyutlu görselleştirme güçlüğü:** Seviye eğrisi ile grafiğin ilişkisini kuramamak, bölge çizmeden integral sınırı yazmak.
- **Jacobian'ı biçimsel ek sanmak:** dA = r dr dθ'daki r'nin geometrik anlamını (halka diliminin alanı) bilmemek.

Önerilen öğretim stratejileri: dinamik geometri ve üç boyutlu çizim yazılımlarıyla yüzey-seviye eğrisi ilişkisinin gösterilmesi, karşı örneklerin (xy/(x² + y²), x² − y²) öğrencinin kendi hesabıyla keşfettirilmesi, Jacobian'ın küçük bir dikdörtgenin dönüşüm altındaki alan değişimi olarak sezgisel biçimde tanıtılması.

:::ornek Örnek 15 — vaka (eyer noktası)
Bir öğrenci f(x, y) = x² − y² fonksiyonu için fₓ = fᵧ = 0 koşulundan (0, 0) noktasını bulup "fonksiyonun orijinde minimumu vardır, çünkü f(0, 0) = 0 ve x² ≥ 0'dır." diyor. Öğretmenin yanılgıyı gidermek için yapacağı en uygun yönlendirme aşağıdakilerden hangisidir?
A) Öğrenciye D = fₓₓfᵧᵧ − fₓᵧ² formülünü ezberletmek
B) Öğrencinin cevabını onaylayıp ikinci türev testine geçmek
C) Fonksiyonun x ekseni ve y ekseni boyunca aldığı değerleri ayrı ayrı inceletip üç boyutlu grafiğini çizdirerek orijinin bir yönde minimum, diğer yönde maksimum olduğunu fark ettirmek
D) Kritik nokta kavramını tamamen atlayıp yalnız Lagrange yöntemini öğretmek
E) Öğrenciye iki değişkenli fonksiyonların ekstremumu olmadığını söylemek
---
Doğru cevap **C**. Öğrenci kritik noktayı ekstremum sanmakta ve −y² terimini görmezden gelmektedir. x ekseni boyunca f = x² (orijinde minimum), y ekseni boyunca f = −y² (orijinde maksimum) olduğunu görmek ve eyer yüzeyini çizmek, eyer noktası kavramını anlamlı biçimde kurar. Formül ezberletmek nedene dokunmaz; cevabı onaylamak yanılgıyı pekiştirir; D ve E seçenekleri hem matematiksel hem pedagojik olarak yanlıştır.
:::

**Sınav ipucu:** Alan eğitimi vakalarında doğru seçenek genellikle öğrencinin yanılgısını kendi hesabıyla ve görsel bir temsil yardımıyla fark etmesini sağlayan seçenektir; "ezberletme", "onaylayıp geçme" ve "konuyu atlama" seçenekleri çeldiricidir.

## 9. Özet Tablo

| Konu | Kilit bilgi |
|---|---|
| Limit yoktur | İki yolda farklı değer (y = mx, y = mx², x = y²) |
| Limit vardır | Sıkıştırma ya da kutupsal koordinat, r → 0 |
| Clairaut | Sürekli karışık türevlerde fₓᵧ = fᵧₓ |
| Süreklilik ilişkisi | Diferansiyellenebilir ⇒ sürekli; kısmi türev ⇏ sürekli |
| Doğrusal yaklaşım | f(a + Δx, b + Δy) ≈ f + fₓΔx + fᵧΔy |
| Zincir kuralı | dz/dt = fₓx' + fᵧy'; ağaç diyagramındaki tüm yollar |
| Kapalı türev | ∂z/∂x = −Fₓ/F_z |
| Yönlü türev | D_u f = ∇f · u; en büyük ∣∇f∣ |
| Teğet düzlem | ∇F(P) · (X − P) = 0 |
| Hessian | D = fₓₓfᵧᵧ − fₓᵧ²; D < 0 eyer, D = 0 belirsiz |
| Lagrange | ∇f = λ∇g, g = c |
| Kutupsal | dA = r dr dθ |
| Silindirik / küresel | r dz dr dθ / ρ² sin φ dρ dφ dθ |
| Jacobian | dA = ∣∂(x, y)/∂(u, v)∣ du dv |
| Gauss integrali | ∫ e^(−x²) dx = √π |

:::akilda Akılda kalsın
- Limitin olmadığını göstermek için iki yol yeter; olduğunu göstermek için yollar yetmez.
- Kısmi türevin varlığı süreklilik getirmez; diferansiyellenebilirlik getirir.
- Yönlü türevde vektörü önce birim yapın.
- D < 0 eyer, D = 0 test sonuç vermez; kapalı bölgede sınırı unutmayın.
- Çift katlı integralde ters türev yoksa sırayı değiştirin; önce bölgeyi çizin.
- Kutupsal r, küresel ρ² sin φ: Jacobian'sız integral yanlıştır.
:::

**Sınav ipucu:** Tablodaki her satır en az bir ÖABT soru tipine karşılık gelir; özellikle Hessian tablosu ile kutupsal ve küresel Jacobian'lar sınav öncesi mutlaka tekrar edilmelidir.

## 10. Sınava hazırlık: soru tipleri ve stratejiler

1. **Kısmi türev ve karışık türev işlemleri:** Değişkeni sabit tutmayı unutmayın; Clairaut teoremiyle kolay sırayı seçin.
2. **Limit soruları:** Dereceleri karşılaştırın; limit varsa kutupsal koordinatla gösterin, yoksa uygun iki yolu bulun.
3. **Zincir kuralı ve kapalı türev:** Ağaç diyagramı çizin; kapalı türevde eksi işaretini ve noktanın yüzey üzerinde olduğunu kontrol edin.
4. **Gradyan ve yönlü türev:** Önce gradyanı noktada hesaplayın, yön vektörünü birim yapın; "en büyük artış" sorusunda ∣∇f∣'yi verin.
5. **Teğet düzlem:** Noktadan geçme ve normal vektör kontrolleriyle seçenekleri eleyin.
6. **Ekstremum:** Kritik noktaları eksiksiz bulun (denklem sistemini tam çözün), D'yi her noktada değerlendirin; D = 0'da fonksiyonu doğrudan inceleyin.
7. **Lagrange ve mutlak ekstremum:** Simetriyi kullanın; kapalı bölgede iç ve sınır adaylarını listeleyip karşılaştırın.
8. **Çok katlı integral:** Bölgeyi çizin, uygun koordinat sistemini seçin, Jacobian'ı ekleyin. Çarpanlarına ayrılan integrandda Fubini kısayolunu kullanın.
9. **Öncüllü kavram soruları:** "Kısmi türev ⇒ süreklilik", "kritik nokta ⇒ ekstremum", "tüm doğrularda aynı limit ⇒ limit var" ifadeleri tipik yanlış öncüllerdir.
10. **Alan eğitimi vakaları:** Yanılgının kaynağını (tek değişkenli genelleme, görselleştirme eksikliği) belirleyin ve öğrencinin karşı örneği kendisinin keşfettiği etkinliği seçin.

**Sınav ipucu:** Çok değişkenli işlem sorularında çeldiriciler çoğunlukla tek bir unutulmuş adımdan (birim vektör, Jacobian, eksi işareti, ikinci yol) üretilir; çözümünüzü bitirdikten sonra bu dört noktayı hızla kontrol etmek puan kaybını önler.

:::dayanak Kaynak ve dayanak
Bu anlatım; ÖSYM ÖABT İlköğretim Matematik Öğretmenliği testinin analiz alan bilgisi kapsamı esas alınarak lisans düzeyi çok değişkenli analiz ders kitaplarındaki standart tanım ve teoremler (G. B. Thomas, Thomas' Calculus; J. Stewart, Calculus; M. Balcı, Matematik Analiz II) ve matematik eğitimi literatüründe çok değişkenli kavramların öğrenilmesine ilişkin genel kabul görmüş bulgular doğrultusunda özgün olarak hazırlanmıştır. Çözümlü örneklerin tüm sayısal sonuçları sembolik hesapla doğrulanmıştır.
:::
