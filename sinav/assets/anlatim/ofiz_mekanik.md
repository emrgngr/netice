:::bilgi Bu konuda neler öğreneceksiniz?
- Vektör cebirini (bileşenler, skaler ve vektörel çarpım) fizik problemlerinde kullanmayı
- Bir boyutta sabit ivmeli hareketin denklemlerini ve konum, hız, ivme grafiklerinin yorumunu
- Serbest düşme, düşey, yatay ve eğik atışı hareketlerin bağımsızlığı ilkesiyle çözmeyi
- Bağıl hareketi (Galileo dönüşümü) nehir, yürüyen merdiven ve rüzgâr problemlerinde uygulamayı
- Newton'un üç yasasını, serbest cisim diyagramını, asansör ve makara sistemlerini
- Statik ve kinetik sürtünmeyi, eğik düzlemi ve hızla orantılı direnç kuvvetini
- Düzgün çembersel hareketi, virajları ve düşey çemberi
- İş-enerji ve itme-momentum teoremlerine girişi, statik dengeyi
- Mekanik öğretiminde kavram yanılgılarını ve bunları gidermeye yönelik yöntemleri
:::

Mekanik, ÖABT Fizik ve Fen Bilimleri testlerinde alan bilgisinin omurgasıdır: elektrik, dalgalar ve modern fizik soruları bile çoğu zaman bir kuvvet, enerji ya da hareket analizine dayanır. Bu anlatım, lisans Genel Fizik I derslerinin (Serway, Halliday-Resnick, Young-Freedman düzeyi) mekanik bölümünü cebir tabanlı ele alır; kalkülüs gerektiren türetmeler yerine grafik yorumuna ve sınavda hızlı çözüme odaklanır. Dönme dinamiği ile enerji-momentum korunumunun ayrıntıları ayrı konularda işlenir. Aksi belirtilmedikçe g = 10 m/s², sin37° = 0,6 ve cos37° = 0,8 alınacaktır.

## 1. Fiziksel Büyüklükler, Birimler ve Vektörler

Fiziksel büyüklükler **skaler** (yalnız büyüklükle tanımlanan: kütle, zaman, sürat, enerji, iş) ve **vektörel** (büyüklük ve yönle tanımlanan: yer değiştirme, hız, ivme, kuvvet, momentum) olarak ikiye ayrılır. SI sisteminde mekaniğin temel birimleri metre, kilogram ve saniyedir; newton (kg·m/s²) ve joule (kg·m²/s²) türetilmiş birimlerdir.

**Boyut analizi**, bir bağıntının iki tarafının aynı boyutta olması gerektiği ilkesine dayanır. Örneğin sarkaç periyodu yalnız ip boyu L ve g'ye bağlıysa T ∝ √(L/g) olmalıdır; çünkü √(m / (m/s²)) = s'dir. Direnç kuvveti F = b·v ise b'nin birimi kg/s, F = c·v² ise c'nin birimi kg/m'dir.

### Vektörlerin bileşenleri ve toplanması

Bir A vektörü birim vektörlerle A = Ax·i + Ay·j + Az·k biçiminde yazılır. Düzlemde Ax = A·cosθ, Ay = A·sinθ ve A = √(Ax² + Ay²)'dir. Vektörler **bileşen bileşen** toplanır; büyüklükler doğrudan toplanmaz. İki vektörün bileşkesinin büyüklüğü ∣A − B∣ ile A + B arasındadır.

### Skaler (nokta) çarpım

A·B = A·B·cosθ = AxBx + AyBy + AzBz

Sonuç bir sayıdır. İki vektörün skaler çarpımı sıfırsa vektörler diktir. Skaler çarpım; işin tanımında (W = F·d), bir vektörün başka bir doğrultudaki izdüşümünü bulmada (A·û) ve iki vektör arasındaki açıyı hesaplamada kullanılır.

### Vektörel (çapraz) çarpım

A × B vektörünün büyüklüğü A·B·sinθ, yönü sağ el kuralıyla bulunan ve iki vektörün düzlemine dik olan doğrultudur. Bileşenlerle:

A × B = (AyBz − AzBy)i + (AzBx − AxBz)j + (AxBy − AyBx)k

Vektörel çarpım değişme özelliği taşımaz: A × B = −B × A. Paralel vektörlerin vektörel çarpımı sıfırdır. i × j = k, j × k = i, k × i = j döngüsü ezberlenmelidir. Tork (τ = r × F) ve açısal momentum (L = r × p) vektörel çarpımla tanımlanır.

:::ornek Örnek 1 — Skaler çarpım
A = 3i − 2j + k ve B = i + 4j + 2k vektörlerinin skaler çarpımı A·B kaçtır?

A) −3
B) 0
C) 3
D) 5
E) 11
---
Bileşenler karşılıklı çarpılıp toplanır: 3·1 + (−2)·4 + 1·2 = 3 − 8 + 2 = −3. Sonuç negatif olduğuna göre iki vektör arasındaki açı 90°'den büyüktür.

11 sonucu −8'in işaretini pozitif almaktan doğar. 0, vektörlerin dik olduğunu varsaymaktır. Vektörel çarpım ise A × B = −8i − 5j + 14k olur; bu bir vektördür ve hem A'ya hem B'ye diktir. **Doğru cevap: A.**
:::

:::dikkat Sık yapılan hata
Skaler çarpım bir sayı, vektörel çarpım bir vektördür. "A·B = 0 ise vektörlerden biri sıfırdır" düşüncesi yanlıştır: sıfırdan farklı iki dik vektörün skaler çarpımı da sıfırdır. Benzer biçimde A × B = 0 ise vektörler paraleldir. İşaretler bileşen bileşen yazılmadan sonuca gidilmemelidir.
:::

**Sınav ipucu:** Açı sorusunda önce skaler çarpımı hesaplayın; sonuç 0 ise doğrudan 90° işaretleyin, negatifse geniş açı seçeneklerine odaklanın.

## 2. Bir Boyutta Hareket

**Konum** x, **yer değiştirme** Δx = x(son) − x(ilk), **alınan yol** ise hareket boyunca kat edilen toplam uzunluktur. Ortalama hız Δx/Δt, ortalama sürat toplam yol/Δt'dir. Geri dönen bir cisimde yer değiştirme yoldan küçüktür; kapalı bir turda ortalama hız sıfır ama ortalama sürat sıfırdan büyüktür.

### Sabit ivmeli hareketin denklemleri

İvme sabitse dört bağıntı kullanılır:

- v = v₀ + a·t
- x = v₀·t + ½·a·t²
- v² = v₀² + 2·a·Δx
- Δx = (v₀ + v)·t/2

Hangi büyüklüğün verilmediğine bakarak denklem seçilir: süre yoksa üçüncü, ivme yoksa dördüncü bağıntı en kısa yoldur. Yönler işaretle gösterilir; hız ile ivme aynı işaretliyse cisim hızlanır, zıt işaretliyse yavaşlar.

:::ornek Örnek 2 — Durma mesafesi
20 m/s hızla giden bir sürücü önündeki engeli görüyor; tepki süresi 0,5 s'dir. Fren yapıldığında araç 5 m/s² sabit ivmeyle yavaşlıyor. Engeli gördüğü andan durana kadar araç kaç metre yol alır?

A) 10
B) 40
C) 45
D) 50
E) 60
---
Tepki süresince araç sabit hızla gider: 20·0,5 = 10 m. Fren mesafesi v² = v₀² − 2ad bağıntısından 0 = 400 − 10·d → d = 40 m. Toplam 10 + 40 = 50 m.

40 m, tepki süresini unutmaktır; 45 m ise tepki süresini 0,25 s almaktır. Hız iki katına çıkarsa fren mesafesi dört katına, tepki mesafesi iki katına çıkar; trafik güvenliği öğretiminde bu ayrım vurgulanır. **Doğru cevap: D.**
:::

### Grafiklerin dili

| Grafik | Eğim | Alan |
|---|---|---|
| Konum-zaman | Hız | Anlamlı değil |
| Hız-zaman | İvme | Yer değiştirme |
| İvme-zaman | Anlamlı değil | Hız değişimi |

Konum-zaman grafiğinde eğri bir çizgi ivmeli hareketi gösterir; teğetin eğimi o anki hızdır. Hız-zaman grafiğinde eksenin altındaki alan negatif yer değiştirmedir; alınan yol için alanların mutlak değerleri toplanır.

:::ornek Örnek 3 — Grafik yorumu (öncüllü)
Doğrusal yolda hareket eden bir cismin hız-zaman grafiği, 0–4 s arasında 8 m/s'den 0'a doğrusal olarak azalan, 4–6 s arasında 0'dan −4 m/s'ye doğrusal olarak inen bir doğrudan oluşmaktadır. Buna göre

I. Cisim 4. saniyede yön değiştirmiştir.
II. Cismin ivmesi 0–6 s aralığında sabittir.
III. 0–6 s aralığında yer değiştirme 12 m'dir.

yargılarından hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve II
D) I ve III
E) I, II ve III
---
Hız 4. saniyede işaret değiştirdiğinden cisim yön değiştirir; I doğrudur. Her iki parçada eğim −2 m/s²'dir (−8/4 ve −4/2); grafik tek bir doğrudur, ivme sabittir; II doğrudur. Yer değiştirme: pozitif alan ½·4·8 = 16 m, negatif alan ½·2·4 = 4 m; toplam 12 m; III de doğrudur. Alınan yol ise 20 m'dir.

Öğrencilerin çoğu "hız sıfır oldu, demek ki ivme değişti" diye düşünerek II'yi eler; oysa tepe noktasındaki top gibi cisim, hız sıfırken de aynı ivmeyle hareket eder. **Doğru cevap: E.**
:::

### Serbest düşme ve düşey atış

Hava direnci ihmal edilirse tüm cisimler, kütlelerinden bağımsız olarak aynı g ivmesiyle düşer (Galileo). Durgun hâlden düşen cisim için h = ½gt², v = gt, v² = 2gh'dir. Ardışık eşit sürelerde alınan yollar 1 : 3 : 5 : 7 oranında artar; n. saniyedeki yol g(n − ½)'dir.

Düşey yukarı atışta çıkış süresi v₀/g, en büyük yükseklik v₀²/2g'dir. Hareket simetriktir: cisim aynı seviyeden aynı süratle ve zıt yönde geçer. Tepe noktasında hız sıfırdır, ivme yine g'dir.

:::ornek Örnek 4 — İki kez aynı yükseklik
Yerden düşey yukarı 30 m/s hızla atılan bir top, 25 m yükseklikten iki kez geçiyor. Bu iki geçiş arasında kaç saniye vardır? (Hava direnci yok)

A) 1
B) 2
C) 3
D) 4
E) 5
---
25 = 30t − 5t² → t² − 6t + 5 = 0 → t = 1 s (çıkarken) ve t = 5 s (inerken). Aradaki süre 4 s'dir.

Kısa yol: Topun 25 m'deki sürati v² = 900 − 500 = 400, yani 20 m/s'dir. 20 m/s ile yukarı çıkan cisim 2 s çıkar ve 2 s iner; toplam 4 s. 5 s, ikinci geçiş anının kendisidir, aralık değildir. **Doğru cevap: D.**
:::

**Sınav ipucu:** Bir boyutlu harekette önce pozitif yönü yazın; ikinci dereceden denklemden çıkan negatif kökü fiziksel olarak yorumlayıp atın. Grafik sorularında "eğim mi, alan mı?" sorusunu her seferinde açıkça sorun.

## 3. İki Boyutta Hareket ve Atışlar

İki boyutta hareketin temel ilkesi, **dik doğrultulardaki hareketlerin birbirinden bağımsız** olmasıdır. Sabit ivmeli iki boyutlu hareket, her eksende ayrı bir bir boyutlu hareket olarak çözülür; zaman iki ekseni birbirine bağlayan ortak değişkendir.

### Yatay atış

Yükseklik h'den yatay v₀ hızıyla atılan cisim için düşme süresi t = √(2h/g)'dir ve yatay hızdan bağımsızdır. Yatay uzaklık x = v₀·t, çarpma sürati √(v₀² + 2gh)'dir. Aynı yükseklikten aynı anda yatay atılan ve serbest bırakılan iki cisim yere aynı anda düşer.

:::ornek Örnek 5 — Uçaktan yardım paketi
Yerden 500 m yükseklikte yatay olarak 100 m/s hızla uçan bir uçaktan bir yardım paketi bırakılıyor. Paket, bırakıldığı noktanın yatayda kaç metre ilerisine düşer? (Hava direnci yok)

A) 500
B) 707
C) 1000
D) 1500
E) 5000
---
Düşme süresi t = √(2·500/10) = √100 = 10 s. Paket, uçağın yatay hızını korur: x = 100·10 = 1000 m.

Paket düşerken uçağın tam altında kalır (uçak hızını koruyorsa); yere göre gözlemci parabol, uçaktaki gözlemci düşey bir çizgi görür. 5000 m, süreyi 2h/g = 100 s gibi karekök almadan hesaplamaktır. **Doğru cevap: C.**
:::

### Eğik atış

Yatay zeminden v₀ hızı ve θ açısıyla atılan cisimde vx = v₀cosθ sabit, vy = v₀sinθ − gt'dir.

- Uçuş süresi: T = 2v₀sinθ/g
- En büyük yükseklik: H = v₀²sin²θ/(2g)
- Menzil: R = v₀²·sin2θ/g; en büyük menzil 45°'de v₀²/g
- θ ve 90° − θ açıları aynı menzili verir.
- Tepe noktasında hız v₀cosθ'dır (sıfır değildir); ivme her noktada g'dir.

Atış ile iniş noktası farklı yükseklikteyse menzil formülü kullanılamaz; düşey denklem ikinci dereceden çözülür.

:::ornek Örnek 6 — Uçuş süresi
Yatay zeminden yatayla 60° açıyla 20 m/s hızla atılan bir cismin uçuş süresi kaç saniyedir? (sin60° = √3/2; hava direnci yok)

A) 2
B) √3
C) 2√3
D) 4
E) 4√3
---
Düşey ilk hız 20·(√3/2) = 10√3 m/s'dir. Uçuş süresi T = 2·10√3/10 = 2√3 ≈ 3,46 s'dir.

4 s, açıyı 90° kabul etmektir. √3 s ise yalnız çıkış süresidir. Aynı hızla 30° açıyla atılsaydı uçuş süresi 2 s, menzil ise yine aynı (20√3 m) olurdu; tümler açılar menzili korur, süreyi korumaz. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata
"Eğik atışta tepe noktasında cismin hızı sıfırdır" yanlıştır; yalnız düşey bileşen sıfırdır. "Hızlı atılan mermi daha geç düşer" de yanlıştır: yatay atışta düşme süresi yalnız yüksekliğe bağlıdır. Kütle de hiçbir atış bağıntısında yer almaz (hava direnci yoksa).
:::

**Sınav ipucu:** Atış sorularında her zaman önce süreyi düşey hareketten bulun; yatay uzaklık süre bulunduktan sonra tek çarpımla gelir.

## 4. Bağıl Hareket

Bir cismin hızı, ölçüldüğü gözlemciye göre değişir. A'nın B'ye göre hızı v(A/B) = v(A) − v(B)'dir. Eylemsiz çerçeveler arasındaki bu dönüşüme **Galileo dönüşümü** denir; ivme her iki eylemsiz çerçevede aynıdır (ışık hızına yakın hızlarda yerini Lorentz dönüşümüne bırakır).

### Nehir problemleri

Kayığın yere göre hızı = kayığın suya göre hızı + akıntı hızı (vektörel).

- **En kısa sürede geçiş:** Burun kıyıya dik tutulur; t = d/v(kayık). Kayık akıntı yönünde u·t kadar sürüklenir.
- **Tam karşıya geçiş:** Burun akıntıya karşı, sinα = u/v olacak biçimde çevrilir; yere göre hız √(v² − u²)'dir. Bu yalnız v > u ise mümkündür.

### Rüzgâr, yağmur ve yürüyen merdiven

Uçağın yere göre hızı = havaya göre hız + rüzgâr hızı. Düşey yağan yağmur, koşan kişiye eğik gelir; kişi şemsiyesini bağıl hız doğrultusunda eğer. Yürüyen merdivende hızlar aynı doğrultuda toplanır.

:::ornek Örnek 7 — Yürüyen merdiven
Bir kişi, çalışmayan bir yürüyen merdivende yürüyerek üst kata 60 s'de çıkıyor. Merdiven çalışırken üzerinde hareketsiz duran kişi 40 s'de çıkıyor. Kişi çalışan merdivende aynı biçimde yürürse üst kata kaç saniyede çıkar?

A) 20
B) 24
C) 30
D) 50
E) 100
---
Merdiven boyu L olsun. Kişinin hızı L/60, merdivenin hızı L/40'tır. Hızlar aynı yönde toplanır: L/60 + L/40 = 5L/120 = L/24. Süre 24 s'dir.

50 s, sürelerin ortalamasını almaktır; 100 s süreleri toplamaktır. Süreler değil hızlar toplanır; bu "iş problemleri" mantığıyla aynıdır. **Doğru cevap: B.**
:::

**Sınav ipucu:** Bağıl hız sorularında "kime göre?" sorusunu yazın ve gözlemcinin hızını vektörel olarak çıkarın; dik hızlarda Pisagor, aynı doğrultudakilerde cebirsel işlem yapın.

## 5. Newton'un Hareket Yasaları

**Birinci yasa (eylemsizlik):** Bir cisme etki eden net kuvvet sıfırsa cisim duruyorsa durmaya, hareket ediyorsa sabit hızla doğrusal hareketine devam eder. Bu yasa aynı zamanda **eylemsiz çerçeveyi** tanımlar. Eylemsizliğin ölçüsü kütledir.

**İkinci yasa:** ΣF = m·a. Net kuvvet ile ivme aynı yöndedir; hız ise farklı yönde olabilir. Kuvvet hareketin değil, hareketteki **değişimin** nedenidir.

**Üçüncü yasa (etki-tepki):** A, B'ye bir kuvvet uyguluyorsa B de A'ya eşit büyüklükte ve zıt yönlü bir kuvvet uygular. Bu kuvvetler aynı türdendir ve **farklı cisimlere** etki eder; bu yüzden birbirini dengelemez.

### Serbest cisim diyagramı

Her problemde önce incelenen cisim yalıtılır ve üzerine etki eden **gerçek** kuvvetler çizilir: ağırlık (mg), normal kuvvet (N), ip gerilmesi (T), sürtünme (f), yay kuvveti (kx), uygulanan kuvvet. "Hareket kuvveti", "merkezcil kuvvet" ya da "atma kuvveti" ayrı kuvvetler olarak çizilmez.

### Birbirine bağlı cisimler

İple bağlı cisimlerde (gergin ip) ivmeler eşittir. Önce sistemin tamamına ΣF = (Σm)·a uygulanarak ivme, sonra tek bir cisme uygulanarak ip gerilmesi bulunur.

- Atwood makinesi: a = (m₁ − m₂)g/(m₁ + m₂), T = 2m₁m₂g/(m₁ + m₂)
- Masa + asılı cisim (sürtünmesiz): a = m₂g/(m₁ + m₂)

:::ornek Örnek 8 — İple bağlı bloklar
Sürtünmesiz yatay düzlemde 6 kg ve 2 kg kütleli iki blok hafif bir iple birbirine bağlıdır. 6 kg'lık bloğa ipten uzaklaşan yönde yatay 24 N'luk kuvvet uygulanıyor. İpteki gerilme kuvveti kaç newtondur?

A) 3
B) 6
C) 8
D) 12
E) 18
---
Sistemin ivmesi a = 24/8 = 3 m/s²'dir. İp yalnız arkadaki 2 kg'lık bloğu çeker: T = 2·3 = 6 N.

18 N, gerilmeyi önde çekilen bloğun kütlesiyle hesaplamaktır; kuvvet aynı kalıp bağlantı ters çevrilseydi (kuvvet 2 kg'lık bloğa uygulansaydı) gerilme 18 N olurdu. Gerilme, ipin arkasında kalan kütlenin ivmelenmesi için gereken kuvvettir. **Doğru cevap: B.**
:::

### Asansör ve görünür ağırlık

Baskül ya da dinamometre, cisme uygulanan normal kuvveti ya da ip gerilmesini ölçer. Yukarı ivmede (yukarı hızlanma ya da aşağı inerken yavaşlama) N = m(g + a), aşağı ivmede N = m(g − a)'dır. Sabit hızda N = mg'dir; serbest düşmede N = 0 (ağırlıksızlık hissi).

:::ornek Örnek 9 — Asansör halatı
800 kg kütleli bir asansör kabini, yukarı doğru 1,5 m/s² ivmeyle hızlanıyor. Kabini taşıyan halattaki gerilme kuvveti kaç newtondur?

A) 6800
B) 8000
C) 8800
D) 9200
E) 12000
---
Yukarı yönü pozitif alırsak T − mg = ma, T = m(g + a) = 800·11,5 = 9200 N.

6800 N, ivmeyi ağırlıktan çıkarmaktır ve aşağı yönlü ivmeye karşılık gelir. 8000 N, sabit hızla hareket ya da durma durumudur. Asansörün yukarı gitmesi değil, ivmenin yönü belirleyicidir: yukarı giderken yavaşlayan kabinde halat gerilmesi ağırlıktan küçüktür. **Doğru cevap: D.**
:::

:::dikkat Sık yapılan hata
Ağırlık ile normal kuvvet etki-tepki çifti değildir; ikisi de aynı cisme etki eder. Ağırlığın tepkisi cismin Dünya'yı çekmesidir; normal kuvvetin tepkisi cismin zemine uyguladığı baskıdır. Asansör ivmelenince ağırlık ile normal kuvvet eşit olmaz, ama etki-tepki çiftleri her zaman eşittir.
:::

**Sınav ipucu:** Bağlı cisim sorularında "önce sistem, sonra parça" sırasını izleyin; ip gerilmesi her zaman iki cismin ağırlığı ya da uygulanan kuvvetler arasında bir değer olmalıdır, bu kontrol çeldiricileri eler.

## 6. Sürtünme ve Eğik Düzlem

Sürtünme kuvveti temas yüzeyine paraleldir ve yüzeylerin birbirine göre kaymasına ya da kayma eğilimine karşı koyar.

- **Statik sürtünme:** 0 ≤ fs ≤ μs·N. Değeri sabit değildir; cismi dengede tutacak kadardır. μs·N yalnız kaymanın eşiğindeki en büyük değerdir.
- **Kinetik sürtünme:** fk = μk·N; genellikle μk < μs. Bu yüzden ağır bir dolabı harekete geçirmek, hareketini sürdürmekten zordur.
- Sürtünme katsayısı yüzey alanına (yaklaşık olarak) ve hıza bağlı değildir; yüzeylerin cinsine bağlıdır.

### Eğik düzlem

Eğimi θ olan düzlemde ağırlık, düzleme paralel mg·sinθ ve dik mg·cosθ bileşenlerine ayrılır. N = mg·cosθ'dır (başka dik kuvvet yoksa).

- Sürtünmesiz kayma: a = g·sinθ
- Sürtünmeli aşağı kayma: a = g(sinθ − μk·cosθ)
- Yukarı fırlatılan cismin yavaşlaması: a = g(sinθ + μk·cosθ)
- Kayma eşiği: μs = tanθ

### Hızla değişen direnç kuvveti

Akışkan içinde hareket eden cisme etki eden direnç düşük hızlarda F = b·v, yüksek hızlarda F = c·v² ile modellenir. Düşen cismin hızı arttıkça direnç büyür ve sonunda ağırlığa eşitlenir; cisim **limit (terminal) hıza** ulaşır: v(L) = mg/b ya da √(mg/c). Paraşütçü bu yüzden belli bir hızdan sonra hızlanmaz.

:::ornek Örnek 10 — Eğik düzlemde yukarı fırlatma
Yatayla 37° açı yapan bir eğik düzlemin alt ucundan bir blok düzlem boyunca yukarı 10 m/s hızla fırlatılıyor. Blok ile düzlem arasında kinetik ve statik sürtünme katsayıları 0,5'tir. Blok düzlem boyunca kaç metre çıkar ve sonra ne olur?

A) 5 m çıkar, sonra aşağı kayar.
B) 5 m çıkar, sonra orada durur.
C) 8,3 m çıkar, sonra aşağı kayar.
D) 10 m çıkar, sonra orada durur.
E) 2,5 m çıkar, sonra aşağı kayar.
---
Yukarı çıkarken sürtünme ve ağırlık bileşeni aynı yönde (aşağı) etki eder: a = 10(0,6 + 0,5·0,8) = 10 m/s². Durma mesafesi v²/2a = 100/20 = 5 m'dir.

Durduktan sonra kalıp kalmayacağı μs ile tanθ karşılaştırılarak bulunur: tan37° = 0,75 > 0,5 olduğu için statik sürtünme bloğu tutamaz, blok aşağı kayar. 8,3 m, yalnız ağırlık bileşenini (a = 6 m/s²) kullanmaktır. "Durdu, demek ki orada kalır" çıkarımı ise kayma koşulunu denetlememektir. **Doğru cevap: A.**
:::

:::dikkat Sık yapılan hata
"Sürtünme kuvveti her zaman μ·N'dir" ve "sürtünme her zaman hareketi zorlaştırır" düşünceleri yanlıştır. Duran cisimde statik sürtünme uygulanan kuvvete eşittir. Yürürken ayağımıza ve hızlanan aracın tekerine etki eden statik sürtünme hareket yönündedir; insanı ve aracı ileri iten kuvvet budur.
:::

**Sınav ipucu:** Sürtünmeli sorularda ilk adım "cisim kayıyor mu?" sorusudur: uygulanan kuvveti (ya da mg·sinθ'yı) μs·N ile karşılaştırmadan kinetik sürtünme yazmayın.

## 7. Düzgün Çembersel Hareket

Sabit süratle çember üzerinde dönen cismin hızının büyüklüğü sabit, yönü sürekli değişir. Bu nedenle cismin merkeze yönelik bir ivmesi vardır:

a(merkezcil) = v²/r = ω²·r, v = ω·r, ω = 2π/T = 2πf

Bu ivmeyi oluşturan net kuvvete **merkezcil kuvvet** denir: F = m·v²/r. Merkezcil kuvvet yeni bir kuvvet türü değil, mevcut kuvvetlerin (ip gerilmesi, sürtünme, normal kuvvet, kütle çekimi) merkez yönündeki bileşkesidir.

### Tipik durumlar

| Durum | Merkezcil kuvveti sağlayan | Sonuç |
|---|---|---|
| Düz viraj | Statik sürtünme | v(max) = √(μs·g·r) |
| Sürtünmesiz eğimli viraj | Normal kuvvetin yatay bileşeni | tanθ = v²/(r·g) |
| Konik sarkaç | Gerilmenin yatay bileşeni | tanθ = v²/(r·g), T·cosθ = mg |
| Düşey çemberin tepesi (iç yüzey) | Ağırlık + normal kuvvet | v(min) = √(g·r) |
| Tümsek tepesi | Ağırlık − normal kuvvet | N = m(g − v²/r) |

:::ornek Örnek 11 — Tümsekten geçen otomobil
1000 kg kütleli bir otomobil, eğrilik yarıçapı 40 m olan bir tümseğin tepesinden 10 m/s süratle geçiyor. Yolun otomobile uyguladığı normal kuvvet kaç newtondur?

A) 2500
B) 7500
C) 10000
D) 12500
E) 17500
---
Tepe noktasında merkez aşağıdadır: mg − N = mv²/r → N = 1000(10 − 100/40) = 1000·7,5 = 7500 N.

12500 N, çukurdan geçiş durumudur (N = m(g + v²/r)); tümsekte yolcular "hafiflediğini", çukurda "ağırlaştığını" hisseder. Sürat √(gr) = 20 m/s'ye ulaşırsa N sıfır olur ve araç yolla temasını kaybeder. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata
Serbest cisim diyagramına "merkezkaç kuvveti" çizmek, eylemsiz bir gözlemcinin bakışıyla çelişir. Virajda savrulan yolcunun yaşadığı şey, eylemsizliği nedeniyle düz gitme eğilimidir; aracın kapısı ona merkeze doğru kuvvet uygular. Merkezkaç kuvveti yalnız dönen (eylemsiz olmayan) çerçevede kullanılan hayalî bir kuvvettir.
:::

**Sınav ipucu:** Çembersel hareket sorusunda önce merkezin nerede olduğunu belirleyin; merkeze doğru kuvvetleri pozitif, dışa doğru olanları negatif yazıp toplamı mv²/r'ye eşitleyin.

## 8. İş-Enerji ve İtme-Momentum Teoremlerine Giriş

Newton'un ikinci yasası, zamana ve yola göre "toplanarak" iki güçlü teorem verir. Bu teoremler kuvvetin ayrıntısını bilmeden başlangıç ve son durumu ilişkilendirir.

**İş:** W = F·d·cosθ. Harekete dik kuvvetler (normal kuvvet yatay harekette, çembersel harekette ip gerilmesi) iş yapmaz; sürtünme negatif iş yapar.

**İş-enerji teoremi:** W(net) = ΔEk = ½mv² − ½mv₀².

**İtme-momentum teoremi:** F(ort)·Δt = Δp = m·v − m·v₀. Momentum vektörel olduğundan geri sekmede hız değişimi iki hızın toplamıdır. Hava yastığı ve kask, çarpışma süresini uzatarak ortalama kuvveti azaltır.

:::ornek Örnek 12 — Fren mesafesi ve hız
72 km/h hızla giden bir otomobil kilitlenen tekerleklerle fren yapıyor. Lastik ile yol arasındaki kinetik sürtünme katsayısı 0,8 olduğuna göre otomobil kaç metrede durur?

A) 12,5
B) 20
C) 25
D) 32
E) 50
---
72 km/h = 20 m/s. Sürtünmenin işi kinetik enerjiyi sıfırlar: μ·m·g·d = ½mv² → d = v²/(2μg) = 400/16 = 25 m.

50 m, ½ çarpanını unutmaktır; 12,5 m ise 2μg yerine 4μg kullanmak gibi bir işlem hatasıdır. Kütle sadeleşir: dolu ve boş kamyon aynı hızda aynı mesafede durur (aynı μ ile). Hız iki katına çıkarsa fren mesafesi dört katına çıkar. **Doğru cevap: C.**
:::

**Sınav ipucu:** Soru zaman veriyorsa itme-momentumu, yol veriyorsa iş-enerjiyi düşünün; enerji skaler, momentum vektöreldir.

## 9. Statik Denge

Bir katı cismin dengede olması için iki koşul gerekir:

1. Öteleme dengesi: ΣF = 0 (her eksende)
2. Dönme dengesi: Στ = 0 (herhangi bir noktaya göre)

Tork τ = r·F·sinθ, yani kuvvet ile moment kolunun (dönme ekseninin kuvvet doğrultusuna dik uzaklığı) çarpımıdır. Düzgün bir cismin ağırlığı geometrik merkezine (kütle merkezine) etki eder. Tork ekseni, bilinmeyen kuvvetlerden birinin geçtiği noktada seçilirse o kuvvet denklemden düşer.

Üç kuvvetin etkisindeki dengede Lami teoremi kullanılabilir: her kuvvet, diğer ikisi arasındaki açının sinüsüyle orantılıdır. Ayrıca üç kuvvet dengedeyse doğrultuları aynı noktada kesişir.

:::ornek Örnek 13 — Asılı tabela
2 m uzunluğunda, 40 N ağırlığındaki düzgün yatay bir çubuğun sol ucu duvara menteşelidir. Çubuğun sağ ucuna 100 N ağırlığında bir tabela asılmıştır ve aynı uç, yatayla 37° açı yapan bir kabloyla duvara bağlanmıştır. Kablodaki gerilme kuvveti kaç newtondur?

A) 120
B) 150
C) 175
D) 200
E) 240
---
Menteşeye göre tork alınırsa menteşe kuvveti denklemden düşer. Kablonun düşey bileşeni T·sin37° ve moment kolu 2 m'dir: T·0,6·2 = 40·1 + 100·2 = 240 → T = 200 N.

240 N, toplam torku kuvvet sanmaktır. 150 N ise kablonun düşey bileşeninde sinüs yerine kosinüs kullanmaktan (T·0,8·2 = 240) doğar. Kablonun yatay bileşeni (160 N) duvara doğrudur ve menteşenin yatay tepkisiyle dengelenir. **Doğru cevap: D.**
:::

**Sınav ipucu:** Tork sorularında ekseni, en çok bilinmeyen kuvvetin geçtiği noktaya koyun; düzgün cisimlerin ağırlığını mutlaka orta noktaya yerleştirin.

## 10. Mekanik Öğretimi: Kavram Yanılgıları ve Öğretim Yöntemleri

ÖABT'nin alan eğitimi soruları, öğrencilerin mekanikteki ön kavramlarını tanımayı ve uygun öğretim stratejisini seçmeyi ölçer. Alanyazında mekanik en çok kavram yanılgısı araştırılan konudur.

### Yaygın kavram yanılgıları

- **Hareket kuvvet gerektirir (impetus):** Atılan cismin üzerinde hareket yönünde bir "atma kuvveti" kaldığı düşüncesi. Doğrusu: hareket değil, hareketteki değişim kuvvet gerektirir.
- **Ağır cisim daha hızlı düşer:** Aristotelesçi düşünce; hava direnci ihmal edildiğinde yanlıştır.
- **Etki-tepki birbirini dengeler:** Kuvvetlerin farklı cisimlere etki ettiği gözden kaçırılır.
- **Büyük cisim çarpışmada daha büyük kuvvet uygular:** Üçüncü yasaya aykırıdır; kuvvetler eşittir, ivmeler farklıdır.
- **Hız sıfırsa ivme sıfırdır:** Tepe noktasındaki cisim bunun karşı örneğidir.
- **Merkezkaç kuvveti cismi dışarı iter:** Eylemsiz çerçevede böyle bir kuvvet yoktur.

### Ölçme ve öğretim yaklaşımları

**Kuvvet Kavram Envanteri** (Force Concept Inventory; Hestenes, Wells ve Swackhamer, 1992), çeldiricileri yaygın yanılgılardan oluşan bir testtir ve etkileşimli öğretimin etkisini ölçmede yaygın kullanılır. **Kavramsal değişim modeli** (Posner, Strike, Hewson ve Gertzog, 1982), yeni kavramın benimsenmesi için hoşnutsuzluk, anlaşılırlık, akla yatkınlık ve verimlilik koşullarını öne sürer. **Tahmin-gözlem-açıklama** (TGA) tekniği bilişsel çatışma yaratır; **5E modeli** (girme, keşfetme, açıklama, derinleştirme, değerlendirme) yapılandırmacı ders planı sunar. Kavramsal değişim metinleri, analojiler ve bilgisayar benzetimleri de yanılgıları gidermede kullanılır.

:::ornek Örnek 14 — Sınıf içi vaka
Bir öğretmen, öğrencilerinin "kamyon ile otomobil çarpışırsa kamyon otomobile daha büyük kuvvet uygular" düşüncesinde olduğunu fark ediyor. Öğretmen, iki dinamometreyi birbirine takıp öğrencilere farklı kuvvetlerle çektiriyor ve iki dinamometrenin her zaman aynı değeri gösterdiğini gözletiyor. Öğretmenin bu uygulamasının temel amacı aşağıdakilerden hangisidir?

A) Öğrencilerin mevcut kavramından hoşnutsuzluk duymasını sağlayarak kavramsal değişimi başlatmak
B) Öğrencilere Newton'un ikinci yasasını formül olarak ezberletmek
C) Öğrencilerin ölçme hatalarını hesaplamasını sağlamak
D) Öğrencilerin dinamometre okuma becerisini değerlendirmek
E) Öğrencilerin kütle ile ağırlık arasındaki farkı keşfetmesini sağlamak
---
Öğrencinin beklentisiyle çelişen bir gözlem (eşit okumalar), mevcut kavramdan hoşnutsuzluk yaratır; bu, Posner ve arkadaşlarının kavramsal değişim modelinin ilk koşuludur. Ardından üçüncü yasa anlaşılır ve akla yatkın biçimde sunulur; "eşit kuvvet, farklı ivme" ayrımı yapılır.

Formül ezberi ve beceri ölçümü bu etkinliğin amacı değildir; kütle-ağırlık farkı ise farklı bir kavramdır. **Doğru cevap: A.**
:::

**Sınav ipucu:** Alan eğitimi sorularında önce öğrencinin yanılgısını adlandırın, sonra bu yanılgıyla çelişen bir deneyim sunan seçeneği arayın; yalnız doğru bilgiyi tekrar eden seçenekler genellikle çeldiricidir.

## 11. Özet Tablo

| Konu | Temel bağıntı |
|---|---|
| Skaler çarpım | A·B = AB·cosθ = AxBx + AyBy + AzBz |
| Vektörel çarpım | ∣A × B∣ = AB·sinθ; A × B = −B × A |
| Sabit ivme | v = v₀ + at; x = v₀t + ½at²; v² = v₀² + 2aΔx |
| Serbest düşme | h = ½gt²; n. saniyede g(n − ½) |
| Eğik atış | R = v₀²sin2θ/g; H = v₀²sin²θ/2g; T = 2v₀sinθ/g |
| Bağıl hız | v(A/B) = v(A) − v(B) |
| Newton II | ΣF = m·a |
| Asansör | N = m(g ± a) |
| Atwood | a = (m₁ − m₂)g/(m₁ + m₂) |
| Sürtünme | fs ≤ μs·N; fk = μk·N; eşik μs = tanθ |
| Eğik düzlem | a = g(sinθ ∓ μcosθ) |
| Limit hız | v = mg/b (F = bv) |
| Çembersel | a = v²/r; düz viraj v = √(μgr); tepe v = √(gr) |
| İş-enerji | W(net) = ΔEk |
| İtme | F·Δt = Δp |
| Denge | ΣF = 0; Στ = 0 |

:::akilda Akılda kalsın
- Kuvvet hareketin değil, hareketteki değişimin nedenidir.
- Etki-tepki: aynı tür, farklı cisim, eşit büyüklük; birbirini dengelemez.
- Statik sürtünme "gerektiği kadar"dır; μs·N yalnız sınırdır.
- Atışlarda süre düşeyden, uzaklık yataydan bulunur; kütle hiçbir bağıntıda yoktur.
- Tümler açılar aynı menzil; tepe noktasında hız yatay bileşene eşittir.
- Merkezcil kuvvet yeni bir kuvvet değil, merkeze doğru net kuvvettir.
- Hız sıfır olabilir, ivme sıfır olmayabilir.
:::

**Sınav ipucu:** Özet tablodaki bağıntıları ezberlemekten çok hangi koşulda geçerli olduklarını bilin; ÖABT çeldiricileri genellikle bir bağıntıyı geçerlilik koşulu dışında kullanmaktan üretilir.

## 12. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık karşılaşılan soru tipleri

1. **Vektör işlemleri:** Skaler çarpımla açı, vektörel çarpımla dik vektör ya da alan; izdüşüm.
2. **Grafik yorumu:** Konum, hız ve ivme grafiklerinden eğim-alan çıkarımı; öncüllü yargılar.
3. **İki aşamalı kinematik:** Hızlanma + sabit hız + yavaşlama; tepki süresi + fren; yetişme problemleri.
4. **Atışlar:** Yükseklik farkı olan eğik atış, duvara çarpma, tümler açı karşılaştırması.
5. **Bağıl hareket:** Nehir (en kısa süre ve tam karşı), rüzgâr, yürüyen merdiven.
6. **Dinamik:** Serbest cisim diyagramı, bağlı cisimler, asansör, üst üste bloklar.
7. **Sürtünme:** Statik-kinetik ayrımı, eğik düzlemde kayma koşulu, eğik çekiş.
8. **Çembersel hareket:** Viraj, konik sarkaç, düşey çember, tümsek-çukur.
9. **Denge:** Kalas, merdiven, asılı tabela, iki iple asılı cisim.
10. **Alan eğitimi:** Kavram yanılgısını adlandırma, uygun öğretim etkinliğini seçme, ölçme aracını tanıma.

### Strateji önerileri

- **Diyagram çizin:** Kuvvet sorularının tamamında serbest cisim diyagramı çizmek, gözden kaçan normal kuvvet ve sürtünme hatalarını önler.
- **Koşulu denetleyin:** Sürtünmede kayma, virajda kayma, düşey çemberde temas, nehirde v > u gibi koşulları sonuca geçmeden kontrol edin.
- **Sınır değer testi:** Sonucu bir uç durumda deneyin (μ = 0, θ = 90°, m₂ = 0); formül anlamlı sonuç vermiyorsa yanlıştır.
- **Birim ve boyut:** Seçenekler arasında boyutça tutarsız olanları ilk bakışta eleyin.
- **Sıralı seçenekler:** Sayısal seçenekler genellikle küçükten büyüğe dizilir; çeldiriciler çoğu zaman ½ çarpanını unutmak, açıyı ters almak ya da bir terimi ihmal etmekten üretilir.

### Çalışma önerisi

Önce vektörler ve bir boyutlu kinematiği, ardından atışları çalışın; Newton yasalarına geçmeden önce serbest cisim diyagramı alışkanlığı kazanın. Sürtünme ve çembersel hareket Newton yasalarının uygulamasıdır. Son olarak iş-enerji, momentum ve dönme konularına geçerek mekaniği bütünleyin. Alan eğitimi için her alt konunun yanına o konudaki tipik bir kavram yanılgısını not etmek, vaka sorularında büyük kolaylık sağlar.

**Sınav ipucu:** ÖABT'de mekanik soruları uzun işlem gerektirmez; zorluk, doğru modeli (sabit ivme mi, denge mi, çembersel mi?) seçmektedir. Soruyu okuduktan sonra modeli bir kelimeyle not etmek, en çok yapılan hatayı önler.

:::dayanak Kaynak ve dayanak
Bu anlatım, lisans düzeyi Genel Fizik I (mekanik) ders kitaplarının (Serway ve Jewett, Fen ve Mühendislik için Fizik; Halliday, Resnick ve Walker, Fiziğin Temelleri; Young ve Freedman, Üniversite Fiziği) vektörler, bir ve iki boyutta hareket, Newton yasaları, sürtünme, çembersel hareket, iş-enerji, momentum ve statik denge bölümleri esas alınarak hazırlanmıştır. Alan eğitimi bölümü Posner, Strike, Hewson ve Gertzog (1982) kavramsal değişim modeline ve Hestenes, Wells ve Swackhamer (1992) Kuvvet Kavram Envanterine dayanır. Kapsam, ÖSYM ÖABT Fizik ve Fen Bilimleri testlerinin alan bilgisi ve alan eğitimi bölümlerine göre belirlenmiştir; güncel konu dağılımı için ilgili yılın ÖSYM kılavuzu izlenmelidir. Örnek soruların tamamı özgündür; sayısal sonuçlar ayrıca hesaplanarak denetlenmiştir.
:::
