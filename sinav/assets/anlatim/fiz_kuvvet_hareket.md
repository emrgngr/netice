:::bilgi Bu konuda neler öğreneceksiniz?
- Temel ve türetilmiş büyüklükler; skaler ve vektörel büyüklükler; vektörlerin toplanması ve bileşenlere ayrılması
- Konum, yol, yer değiştirme, sürat, hız ve ivme kavramları; ortalama ve anlık değerler
- Düzgün doğrusal hareket ve düzgün değişen doğrusal hareketin bağıntıları ve grafikleri
- Kuvvet kavramı ve Newton'un üç hareket yasası; ağırlık, tepki (normal) kuvveti, ip gerilmesi
- Statik ve kinetik sürtünme; bağlı cisimler; asansörde görünür ağırlık
- Serbest düşme, aşağı ve yukarı düşey atış, hava direnci ve limit hız
- Yatay atış ve eğik atış; menzil, tepe yüksekliği, uçuş süresi
- Bağıl hareket ve nehir (akıntı) problemleri
:::

## 1. Fiziksel Büyüklükler ve Vektörler

### Temel ve türetilmiş büyüklükler

Fizikte ölçülebilen her nicelik bir **fiziksel büyüklüktür**. Uluslararası Birim Sistemi (SI) yedi **temel büyüklük** tanımlar; diğer bütün büyüklükler bunlardan türetilir.

| Temel büyüklük | SI birimi |
|---|---|
| Uzunluk | metre (m) |
| Kütle | kilogram (kg) |
| Zaman | saniye (s) |
| Elektrik akımı | amper (A) |
| Sıcaklık | kelvin (K) |
| Madde miktarı | mol |
| Işık şiddeti | kandela (cd) |

Hız (m/s), ivme (m/s²), kuvvet (N = kg·m/s²), enerji (J = N·m) gibi büyüklükler **türetilmiş** büyüklüklerdir.

### Skaler ve vektörel büyüklükler

- **Skaler büyüklük** yalnızca sayı ve birimle tam olarak tanımlanır: kütle, zaman, yol, sürat, hacim, özkütle, sıcaklık, enerji, iş, güç.
- **Vektörel büyüklük** ise sayı ve birimin yanında **yön** de gerektirir: yer değiştirme, hız, ivme, kuvvet, ağırlık, momentum.

Vektör; başlangıç noktası, doğrultusu, yönü ve büyüklüğü (şiddeti) olan bir okla gösterilir.

### Vektörlerin toplanması

İki vektörün toplamına **bileşke** denir. Büyüklükleri F₁ ve F₂ olan iki kuvvet için:

- Aynı yönlü iseler bileşke en büyüktür: R = F₁ + F₂.
- Zıt yönlü iseler bileşke en küçüktür: R = |F₁ − F₂|; yönü büyük olanın yönüdür.
- Aralarındaki açı 90° ise Pisagor bağıntısı kullanılır: R = √(F₁² + F₂²).
- Açı ne olursa olsun bileşke şu aralıktadır: **|F₁ − F₂| ≤ R ≤ F₁ + F₂**. Açı büyüdükçe bileşke küçülür.

### Bileşenlere ayırma

Yatayla α açısı yapan F vektörünün yatay bileşeni Fx = F·cosα, düşey bileşeni Fy = F·sinα'dır. Sınavlarda sık kullanılan değerler: sin37° = cos53° = 0,6; sin53° = cos37° = 0,8; sin30° = cos60° = 0,5; sin60° = cos30° = √3/2; sin45° = cos45° = √2/2.

:::ornek Örnek 1 — Bileşke aralığı
Büyüklükleri 6 N ve 8 N olan iki kuvvetin bileşkesinin büyüklüğü aşağıdakilerden hangisi **olamaz**?

A) 2 N
B) 7 N
C) 10 N
D) 14 N
E) 15 N
---
Bileşke |8 − 6| = 2 N ile 8 + 6 = 14 N arasında herhangi bir değer alabilir. 2 N (zıt yönlü), 14 N (aynı yönlü), 10 N (aradaki açı 90°: √(36 + 64) = 10) ve 7 N (geniş bir açı) mümkündür. 15 N ise en büyük değer olan 14 N'u aştığından mümkün değildir. **Doğru cevap: E.**
:::

## 2. Hareketin Temel Kavramları

### Referans noktası ve konum

Bir cismin hareketli olup olmadığı **referans noktasına (gözlem çerçevesine)** göre belirlenir. Trende oturan yolcu, trene göre durgun, yere göre hareketlidir. **Konum**, cismin seçilen referans noktasına göre yerini belirten vektördür.

### Yol ve yer değiştirme

- **Alınan yol**, cismin hareketi boyunca izlediği yörüngenin uzunluğudur; **skalerdir**, her zaman pozitiftir.
- **Yer değiştirme**, ilk konumdan son konuma çizilen vektördür: Δx = x_son − x_ilk. **Vektöreldir**; büyüklüğü alınan yoldan büyük olamaz.

Bir koşucu 400 m'lik pistte bir tur attığında 400 m yol alır, ancak başladığı noktaya döndüğü için yer değiştirmesi sıfırdır.

### Sürat ve hız

- **Ortalama sürat** = toplam yol / toplam zaman (skaler).
- **Ortalama hız** = yer değiştirme / toplam zaman (vektörel).
- **Anlık hız**, çok kısa bir zaman aralığındaki hızdır; araçların hız göstergesi anlık süratini gösterir.

Birim dönüşümü: 1 km/h = 1000 m / 3600 s = 1/3,6 m/s. Bu nedenle **km/h'den m/s'ye geçerken 3,6'ya bölünür**, m/s'den km/h'ye geçerken 3,6 ile çarpılır. Örneğin 72 km/h = 20 m/s, 15 m/s = 54 km/h.

:::ornek Örnek 2 — Yol ve yer değiştirme
Bir öğrenci önce 40 m doğuya, ardından 30 m kuzeye yürüyor ve bu hareketi toplam 25 s'de tamamlıyor. Öğrencinin ortalama sürati ve ortalama hızının büyüklüğü sırasıyla kaç m/s'dir?

A) 2,8 ve 2
B) 2 ve 2,8
C) 2,8 ve 2,8
D) 2 ve 2
E) 1,2 ve 2
---
Adım 1 — Alınan yol: 40 + 30 = 70 m.

Adım 2 — Yer değiştirme: Doğu ve kuzey birbirine dik olduğundan √(40² + 30²) = √(1600 + 900) = √2500 = 50 m.

Adım 3 — Ortalama sürat = 70 / 25 = 2,8 m/s; ortalama hız = 50 / 25 = 2 m/s.

Kontrol: Yer değiştirme (50 m) yoldan (70 m) küçüktür; beklendiği gibi ortalama hız ortalama sürattan küçüktür. B seçeneği iki kavramı yer değiştiren öğrencinin hatasıdır. **Doğru cevap: A.**
:::

:::ornek Örnek 3 — Ortalama sürat tuzağı
Bir araç iki şehir arasındaki yolun ilk yarısını 40 km/h, ikinci yarısını 60 km/h sabit süratle gidiyor. Aracın tüm yolculuktaki ortalama sürati kaç km/h'tir?

A) 45
B) 48
C) 50
D) 52
E) 100
---
Süratlerin aritmetik ortalaması (50) alınamaz; çünkü araç iki bölümde **eşit süre değil, eşit yol** gitmiştir ve yavaş bölümde daha uzun süre geçirir.

Adım 1 — Hesabı kolaylaştırmak için yolun yarısını 120 km seçelim (40 ve 60'ın ortak katı).

Adım 2 — Süreler: 120 / 40 = 3 h ve 120 / 60 = 2 h; toplam 5 h.

Adım 3 — Ortalama sürat = 240 / 5 = 48 km/h.

Kontrol: Eşit yollar için genel bağıntı 2·v₁·v₂ / (v₁ + v₂) = 2·40·60 / 100 = 48 km/h'dir. Sonuç, seçilen yol uzunluğundan bağımsızdır. **Doğru cevap: B.**
:::

## 3. Düzgün Doğrusal Hareket

Bir cisim doğrusal bir yolda **eşit zaman aralıklarında eşit yer değiştirmeler** yapıyorsa, yani hızı sabitse, düzgün doğrusal hareket yapıyordur. İvme sıfırdır ve dolayısıyla cisme etki eden net kuvvet sıfırdır.

**x = v·t** (x: yer değiştirme, m; v: hız, m/s; t: süre, s)

### Grafikler

- **Konum-zaman (x-t) grafiği** eğik bir doğrudur. **Eğim = hız**dır. Doğru ne kadar dikse hız o kadar büyüktür; eğim negatifse cisim negatif yönde gider.
- **Hız-zaman (v-t) grafiği** yatay bir doğrudur. **Grafik altındaki alan = yer değiştirme**dir. Zaman ekseninin altında kalan alan negatif yer değiştirmeyi gösterir.
- **İvme-zaman (a-t) grafiği** zaman ekseni üzerindedir (a = 0).

## 4. İvme ve Düzgün Değişen Doğrusal Hareket

### İvme

**İvme**, hızın birim zamandaki değişimidir:

**a = Δv / Δt** (birimi m/s²)

İvme vektöreldir. Fiziksel yorumu şudur: a = 3 m/s² demek, cismin hızının her saniyede 3 m/s değişmesi demektir. Hız ile ivme **aynı yönlüyse** cisim **hızlanır**, **zıt yönlüyse yavaşlar**. Negatif ivme her zaman yavaşlama anlamına gelmez; yön seçimine bağlıdır.

### Düzgün değişen hareketin bağıntıları

İvme sabitse aşağıdaki dört bağıntı geçerlidir (v₀ ilk hız, v son hız):

- **v = v₀ + a·t**
- **x = v₀·t + ½·a·t²**
- **v² = v₀² + 2·a·x**
- **x = ((v₀ + v) / 2)·t** (ortalama hız ile süre çarpımı)

Hangi bağıntının seçileceği, soruda **verilmeyen** büyüklüğe göre belirlenir: Süre verilmemiş ve sorulmuyorsa üçüncü bağıntı en hızlı yoldur.

Durgun hâlden başlayan düzgün hızlanan bir cismin ardışık eşit zaman aralıklarında aldığı yollar **1 : 3 : 5 : 7 …** oranındadır. Örneğin a = 10 m/s² ise birinci saniyede 5 m, ikinci saniyede 15 m, üçüncü saniyede 25 m yol alınır.

### Grafiklerin dili

| Grafik | Eğim neyi verir? | Alan neyi verir? |
|---|---|---|
| Konum-zaman (x-t) | Hız | Anlamlı değil |
| Hız-zaman (v-t) | İvme | Yer değiştirme |
| İvme-zaman (a-t) | Anlamlı değil | Hız değişimi |

Düzgün hızlanan harekette x-t grafiği bir **parabol**, v-t grafiği eğik bir **doğru**, a-t grafiği ise yatay bir doğrudur.

:::ornek Örnek 4 — Hız-zaman grafiği
Doğrusal yolda hareket eden bir aracın hızı 0–4 s aralığında 0'dan 20 m/s'ye düzgün olarak artıyor, 4–10 s aralığında 20 m/s'de sabit kalıyor, 10–14 s aralığında ise düzgün olarak azalarak sıfır oluyor. Aracın 0–14 s aralığındaki toplam yer değiştirmesi ve 10–14 s aralığındaki ivmesi nedir?

A) 200 m ve −5 m/s²
B) 280 m ve −5 m/s²
C) 200 m ve +5 m/s²
D) 160 m ve −4 m/s²
E) 240 m ve −5 m/s²
---
Adım 1 — Alanlar (v-t grafiği yamuk biçimlidir):

- 0–4 s: üçgen, ½ · 4 · 20 = 40 m
- 4–10 s: dikdörtgen, 6 · 20 = 120 m
- 10–14 s: üçgen, ½ · 4 · 20 = 40 m

Toplam = 200 m.

Adım 2 — İvme (10–14 s): a = (0 − 20) / 4 = −5 m/s². Eksi işaret, ivmenin hareket yönüne zıt olduğunu ve aracın yavaşladığını gösterir.

Kontrol: Yamuk alanı = ((14 + 6) / 2) · 20 = 200 m; aynı sonuç. B seçeneği 14 s · 20 m/s gibi tüm süre boyunca hızın 20 m/s olduğunu varsaymaktan doğar. **Doğru cevap: A.**
:::

:::ornek Örnek 5 — Durma mesafesi (açık uçlu)
30 m/s hızla giden bir sürücü yolda engel görüyor. Sürücünün tepki süresi 0,5 s'dir; bu sürede araç sabit hızla gider. Ardından frene basılıyor ve araç 6 m/s² sabit ivmeyle yavaşlayarak duruyor. Aracın engeli gördüğü andan durana kadar aldığı toplam yol kaç metredir?
---
Adım 1 — Tepki mesafesi (düzgün doğrusal hareket): x₁ = 30 · 0,5 = 15 m.

Adım 2 — Frenleme mesafesi (v² = v₀² − 2·a·x, son hız 0): 0 = 900 − 2·6·x₂ → x₂ = 900 / 12 = 75 m.

Adım 3 — Toplam: 15 + 75 = 90 m.

Kontrol: Frenleme süresi t = 30 / 6 = 5 s; ortalama hız (30 + 0)/2 = 15 m/s; 15 · 5 = 75 m ✓.

Yorum: Frenleme mesafesi hızın **karesiyle** orantılıdır. Hız iki katına çıkarsa frenleme mesafesi dört katına çıkar; trafik kurallarındaki hız sınırlarının fiziksel gerekçesi budur.
:::

## 5. Kuvvet ve Newton'un Hareket Yasaları

### Kuvvet kavramı

**Kuvvet**, bir cismin hareket durumunu ya da şeklini değiştirebilen etkidir. Vektörel bir büyüklüktür; birimi **newton (N)**'dur ve **dinamometre** ile ölçülür. 1 N, 1 kg kütleli bir cisme 1 m/s² ivme kazandıran net kuvvettir.

Kuvvetler **temas gerektiren** (itme, çekme, sürtünme, ip gerilmesi, tepki kuvveti) ve **temas gerektirmeyen** (kütle çekimi, elektriksel ve manyetik kuvvetler) olarak ikiye ayrılır. Doğadaki **temel kuvvetler** dört tanedir: kütle çekim kuvveti, elektromanyetik kuvvet, güçlü nükleer kuvvet ve zayıf nükleer kuvvet. Günlük hayatta karşılaştığımız sürtünme, tepki ve ip gerilmesi gibi kuvvetler aslında atomlar arası elektromanyetik etkileşimlerin sonucudur.

Bir cisme etki eden kuvvetlerin bileşkesi sıfırsa kuvvetler **dengelenmiştir**; sıfır değilse **dengelenmemiş** kuvvetler vardır ve cisim ivme kazanır.

### Newton'un birinci yasası (eylemsizlik)

**Bir cisme etki eden net kuvvet sıfırsa cisim durgunsa durgun kalır, hareketliyse sabit hızla doğrusal hareketine devam eder.** Cismin bu, hâlini koruma eğilimine **eylemsizlik** denir; kütlesi büyük olanın eylemsizliği büyüktür.

Örnekler: Otobüs aniden fren yapınca yolcuların öne savrulması, aniden kalkınca geriye savrulması; masa örtüsü hızla çekildiğinde üzerindeki tabakların yerinde kalması; halıyı silkeleyince tozun halıdan ayrılması; emniyet kemerinin önemi.

Bu yasadan çıkan önemli sonuç: **Hareket için kuvvet gerekmez; hızı değiştirmek için net kuvvet gerekir.** Sabit hızla giden bir araçta motorun kuvveti, sürtünme ve hava direncini dengeler.

### Newton'un ikinci yasası (temel yasa)

**F_net = m·a**

Net kuvvet, cismin kütlesi ile ivmesinin çarpımına eşittir. İvme, **her zaman net kuvvetle aynı yöndedir** (hızla aynı yönde olmak zorunda değildir). Aynı net kuvvet altında kütle iki katına çıkarsa ivme yarıya iner.

### Newton'un üçüncü yasası (etki-tepki)

**Bir A cismi B cismine kuvvet uyguluyorsa B de A'ya eşit büyüklükte ve zıt yönde bir kuvvet uygular.** Etki ve tepki kuvvetlerinin özellikleri:

- Büyüklükleri eşit, yönleri zıttır, aynı doğrultudadır.
- **Farklı cisimlere** etki ederler; bu yüzden **birbirini dengelemezler**.
- Aynı türdendirler (biri kütle çekimiyse diğeri de kütle çekimidir) ve aynı anda ortaya çıkarlar.

Örnekler: Roketin gazı geriye itmesi, gazın da roketi ileriye itmesi; yüzücünün suyu geriye itmesi; tüfeğin geri tepmesi; yürürken ayağımızın yeri geriye itmesi, yerin de bizi ileri itmesi.

### Ağırlık, tepki kuvveti ve ip gerilmesi

- **Ağırlık:** G = m·g. Dünya yüzeyinde g ≈ 9,8 m/s²'dir; sınavlarda **g = 10 m/s²** alınır. Kütle her yerde aynıdır, ağırlık bulunulan yere göre değişir.
- **Tepki (normal) kuvveti (N):** Yüzeyin cisme dik olarak uyguladığı kuvvettir. Yatay düzlemde, düşey ek kuvvet yoksa N = m·g'dir. Masadaki kitapta ağırlık ile tepki kuvveti **etki-tepki çifti değildir**; ikisi de kitaba etki eder ve birbirini dengeler. Ağırlığın tepkisi, kitabın Dünya'yı çekmesidir.
- **İp gerilmesi (T):** Gergin bir ipin bağlı olduğu cisme ip boyunca uyguladığı çekme kuvvetidir. Kütlesi önemsiz ipte gerilme ipin her noktasında aynıdır.

### Asansörde görünür ağırlık

Asansördeki bir kişinin bastığı tartı, kişiye uyguladığı tepki kuvvetini (N) gösterir. Yukarı yönü pozitif alıp ikinci yasayı yazarsak N − m·g = m·a, yani **N = m·(g + a)** olur. Burada a, ivmenin yukarı yönlü bileşenidir.

- İvme yukarı yönlüyse (yukarı çıkarken hızlanma veya aşağı inerken yavaşlama) tartı **daha fazla** gösterir.
- İvme aşağı yönlüyse (yukarı çıkarken yavaşlama veya aşağı inerken hızlanma) tartı **daha az** gösterir.
- Asansör sabit hızla hareket ediyorsa (a = 0) tartı gerçek ağırlığı gösterir. Hareketin yönü değil, **ivmenin yönü** önemlidir.
- Serbest düşen asansörde a = −g olduğundan N = 0 olur: ağırlıksızlık hissi.

:::ornek Örnek 6 — Asansör
Kütlesi 60 kg olan bir kişi asansördeki tartının üzerinde duruyor. Asansör önce 2 m/s² ivmeyle yukarı doğru hızlanıyor, daha sonra aşağı doğru inerken 2 m/s² ivmeyle hızlanıyor. Tartının bu iki durumda gösterdiği değerler sırasıyla kaç N'dur? (g = 10 m/s²)

A) 600 ve 600
B) 720 ve 480
C) 480 ve 720
D) 720 ve 720
E) 600 ve 480
---
Adım 1 — Yukarı hızlanma: İvme yukarı yönlüdür, a = +2 m/s². N = 60 · (10 + 2) = 720 N.

Adım 2 — Aşağı hızlanma: İvme aşağı yönlüdür, a = −2 m/s². N = 60 · (10 − 2) = 480 N.

Kontrol: Kişinin kütlesi değişmez (60 kg) ve gerçek ağırlığı 600 N'dur; tartı yalnızca tepki kuvvetini gösterdiği için bu değerden sapar. Fark her iki durumda da m·a = 60 · 2 = 120 N'dur. A ve E seçenekleri, tartının yukarı hızlanmada gerçek ağırlığı gösterdiğini sanan hatalı yaklaşımlardır; C ise ivmenin yönünü ters alır. **Doğru cevap: B.**
:::

:::ornek Örnek 7 — Etki-tepki
Bir at, yatay yolda bir arabayı çekerek hızlandırmaktadır. Buna göre;

I. Atın arabaya uyguladığı kuvvet, arabanın ata uyguladığı kuvvetle eşit büyüklüktedir.
II. Bu iki kuvvet aynı cisme etki ettiği için birbirini dengeler.
III. At-araba sistemini ileri doğru hızlandıran dış kuvvet, yerin atın ayaklarına uyguladığı ileri yönlü sürtünme kuvvetidir.

yargılarından hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve II
D) I ve III
E) I, II ve III
---
I doğrudur: Etki-tepki kuvvetleri her durumda eşit büyüklüktedir; sistem hızlanıyor olsa bile. II yanlıştır: Biri arabaya, diğeri ata etki eder; farklı cisimlere etki eden kuvvetler birbirini dengeleyemez. III doğrudur: At ayaklarıyla yeri geriye iter; yer de atı ileri iter. Bu dış kuvvet, arabanın tekerleklerindeki sürtünmeden büyük olduğunda sistem hızlanır. "Kuvvetler eşitse nasıl hareket olur?" paradoksunun çözümü budur: Her cismin hareketi, **yalnızca o cisme etki eden** kuvvetlerle belirlenir. **Doğru cevap: D.**
:::

## 6. Sürtünme Kuvveti

### Tanım ve özellikler

**Sürtünme kuvveti**, birbirine temas eden yüzeyler arasında **harekete ya da hareket eğilimine zıt yönde** ortaya çıkan kuvvettir. Yüzeylerdeki mikroskobik pürüzlerin ve tanecikler arası çekimin sonucudur.

- **Statik sürtünme:** Cisim henüz hareket etmiyorken ortaya çıkar. Değeri uygulanan kuvvete eşit olacak şekilde **değişir**, ancak bir **üst sınırı** vardır: f_s,max = k_s·N.
- **Kinetik sürtünme:** Cisim kayarken ortaya çıkar ve yaklaşık sabittir: **f_k = k·N**.

Burada k (ya da μ) **sürtünme katsayısıdır**; birimsizdir ve yüzeylerin cinsine ve pürüzlülüğüne bağlıdır. Genellikle statik sürtünme katsayısı kinetikten biraz büyüktür; bu yüzden bir dolabı harekete geçirmek, hareket ettirmeye devam etmekten daha zordur.

### Sürtünme neye bağlıdır?

- **Bağlıdır:** Yüzeylerin cinsi ve pürüzlülüğü (k), yüzeyin cisme uyguladığı tepki kuvveti (N).
- **Bağlı değildir:** Temas yüzeyinin alanı; (geniş bir aralıkta) cismin hızı.

Yatay düzlemde düşey ek kuvvet yoksa N = m·g'dir. Cisme eğik bir kuvvet uygulanırsa N değişir: Yukarı doğru eğik çekmede N = m·g − F·sinα (sürtünme azalır), aşağı doğru eğik itmede N = m·g + F·sinα (sürtünme artar).

Sürtünme her zaman zararlı değildir: Yürümek, aracın yol tutması, frenleme, kibrit yakmak, düğüm atmak sürtünme sayesinde mümkündür. Zararlı olduğu durumlarda (makine parçalarında aşınma ve ısınma) yağlama, rulman ve cilalama ile azaltılır.

:::ornek Örnek 8 — Statik ve kinetik sürtünme
Yatay düzlemde duran 10 kg kütleli bir sandık ile zemin arasındaki statik sürtünme katsayısı 0,4, kinetik sürtünme katsayısı 0,3'tür. Sandığa önce 30 N, ardından (ayrı bir denemede) 50 N büyüklüğünde yatay kuvvet uygulanıyor. Bu iki durumda sandığa etki eden sürtünme kuvvetlerinin büyüklükleri sırasıyla kaç N'dur? (g = 10 m/s²)

A) 30 ve 30
B) 40 ve 30
C) 30 ve 40
D) 0 ve 30
E) 40 ve 40
---
Adım 1 — Tepki kuvveti: N = m·g = 10 · 10 = 100 N.

Adım 2 — Sınırlar: f_s,max = 0,4 · 100 = 40 N; f_k = 0,3 · 100 = 30 N.

Adım 3 — 30 N uygulandığında: 30 N < 40 N olduğundan sandık **hareket etmez**. Statik sürtünme, uygulanan kuvveti dengeleyecek kadar oluşur: f = 30 N (40 N değil!).

Adım 4 — 50 N uygulandığında: 50 N > 40 N olduğundan sandık kayar; kinetik sürtünme etki eder: f = 30 N. Sandığın ivmesi a = (50 − 30) / 10 = 2 m/s² olur.

Her iki durumda da sürtünme 30 N çıkar ama nedenleri farklıdır. B seçeneği, statik sürtünmenin her zaman en büyük değerinde olduğunu sanan öğrencinin hatasıdır. **Doğru cevap: A.**
:::

## 7. Bağlı Cisimler ve Sistemler

Birbirine iple bağlı ya da birbirine dayanan cisimler birlikte hareket ediyorsa **aynı ivmeye** sahiptir. Çözüm iki aşamalıdır:

1. **Sistemin tamamı için:** a = (sistemi hareket ettiren kuvvetler − harekete karşı koyan kuvvetler) / toplam kütle. İp gerilmeleri ve cisimlerin birbirine uyguladığı kuvvetler iç kuvvettir; sistemin tamamına bakarken birbirini götürür.
2. **İç kuvvet için tek bir cisim seçilir:** O cisme etki eden net kuvvet = o cismin kütlesi · a.

:::ornek Örnek 9 — Makaralı sistem
Sürtünmesiz yatay masa üzerindeki 3 kg kütleli bir blok, masanın kenarındaki sürtünmesiz ve ağırlıksız makaradan geçen bir iple 2 kg kütleli sarkan bir cisme bağlıdır. Sistem serbest bırakıldığında ivmenin büyüklüğü ve ipteki gerilme kuvveti nedir? (g = 10 m/s²)

A) 4 m/s² ve 12 N
B) 4 m/s² ve 20 N
C) 10 m/s² ve 20 N
D) 6,7 m/s² ve 20 N
E) 2 m/s² ve 6 N
---
Adım 1 — Sistemi hareket ettiren kuvvet sarkan cismin ağırlığıdır: 2 · 10 = 20 N. Masa sürtünmesiz olduğundan karşı koyan kuvvet yoktur.

Adım 2 — İvme: a = 20 / (3 + 2) = 4 m/s².

Adım 3 — Gerilme (masadaki blok için): T = 3 · 4 = 12 N.

Kontrol (sarkan cisim için): 20 − T = 2 · 4 → T = 12 N ✓. İpteki gerilme sarkan cismin ağırlığına (20 N) eşit olamaz; eşit olsaydı sarkan cisim dengede kalır, ivmelenmezdi. B seçeneği bu yaygın hatayı yansıtır. **Doğru cevap: A.**
:::

## 8. Serbest Düşme ve Düşey Atışlar

### Serbest düşme

Hava direncinin ihmal edildiği ortamda durgun hâlden bırakılan cisim, yalnızca ağırlığın etkisiyle **g ivmesiyle** düşer. Bu harekete **serbest düşme** denir. Galileo'nun gösterdiği gibi, hava direnci yoksa **bütün cisimler kütlelerinden bağımsız olarak aynı ivmeyle düşer**; aynı yükseklikten aynı anda bırakılan tüy ve çekiç, havası alınmış bir tüpte ya da Ay yüzeyinde birlikte yere ulaşır.

Bağıntılar (aşağı yön pozitif, v₀ = 0):

- **v = g·t**
- **h = ½·g·t²**
- **v² = 2·g·h**

g = 10 m/s² alındığında art arda saniyelerde düşülen yollar 5 m, 15 m, 25 m, 35 m … olur (1 : 3 : 5 : 7 oranı).

### Aşağı doğru düşey atış

Cisim v₀ hızıyla aşağı atılırsa: v = v₀ + g·t, h = v₀·t + ½·g·t², v² = v₀² + 2·g·h. Örneğin 75 m yükseklikten 10 m/s hızla aşağı atılan cisim için 75 = 10t + 5t² → t² + 2t − 15 = 0 → (t + 5)(t − 3) = 0 → t = 3 s; yere çarpma hızı v = 10 + 30 = 40 m/s olur (kontrol: v² = 100 + 2·10·75 = 1600 ✓).

### Yukarı doğru düşey atış

Cisim yerden v₀ hızıyla yukarı atılırsa yerçekimi hareketine zıt yöndedir ve cisim düzgün yavaşlar. Yukarı yönü pozitif alırsak:

- v = v₀ − g·t
- h = v₀·t − ½·g·t²
- **Çıkış süresi:** t_çıkış = v₀ / g
- **En büyük yükseklik:** h_max = v₀² / (2g)
- **Toplam uçuş süresi** (aynı seviyeye dönüş): 2·v₀ / g

Hareketin simetrisi önemlidir: Cisim aynı yükseklikten çıkarken ve inerken **aynı büyüklükte hızla** geçer; çıkış süresi iniş süresine eşittir. **Tepe noktasında hız sıfırdır, ama ivme sıfır değildir; ivme hareketin her anında g'dir ve aşağı yönlüdür.**

### Hava direnci ve limit hız

Gerçekte hava direnci cismin hızıyla birlikte artar. Düşen cismin hızı arttıkça hava direnci büyür; bir süre sonra ağırlığa eşit olur. Bu andan itibaren net kuvvet sıfırdır ve cisim **sabit hızla** düşer. Bu sabit hıza **limit (son) hız** denir. Limit hız, cismin ağırlığı ve biçimi ile kesit alanına bağlıdır; paraşüt, kesit alanını büyütüp limit hızı güvenli bir değere indirir. Yağmur damlalarının yere zararsız biçimde düşmesi de limit hızla açıklanır.

:::ornek Örnek 10 — Yukarı atış
Yerden 30 m/s hızla düşey yukarı atılan bir cismin atıldıktan 4 s sonraki yerden yüksekliği ve hızı nedir? (g = 10 m/s², hava direnci yok)

A) 40 m; 10 m/s, aşağı yönde
B) 40 m; 10 m/s, yukarı yönde
C) 45 m; sıfır
D) 80 m; 10 m/s, aşağı yönde
E) 50 m; 10 m/s, aşağı yönde
---
Adım 1 — Tepe noktası: t_çıkış = 30 / 10 = 3 s; h_max = 900 / 20 = 45 m.

Adım 2 — Hız (t = 4 s): v = 30 − 10 · 4 = −10 m/s. Eksi işaret, cismin aşağı yönde hareket ettiğini gösterir.

Adım 3 — Yükseklik: h = 30 · 4 − ½ · 10 · 4² = 120 − 80 = 40 m.

Kontrol: Cisim 3. saniyede 45 m'ye çıkmış, sonraki 1 s'de serbest düşerek ½ · 10 · 1² = 5 m inmiştir: 45 − 5 = 40 m ✓; bu 1 s sonunda hızı 10 · 1 = 10 m/s'dir ✓. E seçeneğindeki 50 m, 4 s'de **alınan toplam yoldur** (45 + 5), yükseklik değildir. **Doğru cevap: A.**
:::

## 9. Yatay ve Eğik Atış

### Bağımsızlık ilkesi

İki boyutlu atışların çözüm anahtarı şudur: **Yatay ve düşey hareketler birbirinden bağımsızdır.** Hava direnci yoksa yatay doğrultuda kuvvet olmadığından yatay hız sabittir; düşey doğrultuda ise cisim g ivmeli hareket yapar. İki hareketi birbirine bağlayan tek ortak büyüklük **zamandır**.

### Yatay atış

h yüksekliğinden v₀ hızıyla yatay atılan cisim için:

- Yatay: x = v₀·t (düzgün doğrusal hareket)
- Düşey: h = ½·g·t² (serbest düşme)
- Uçuş süresi: t = √(2h / g) — **yalnızca yüksekliğe bağlıdır**, atış hızına ve kütleye bağlı değildir.
- Herhangi bir andaki hız: v = √(v₀² + (g·t)²)

Aynı yükseklikten aynı anda biri yatay atılan, diğeri serbest bırakılan iki cisim **yere aynı anda** düşer.

### Eğik atış

Yerden yatayla α açısı yaparak v hızıyla atılan cismin hızı bileşenlerine ayrılır: vx = v·cosα (sabit kalır), vy = v·sinα (düşey atış gibi değişir).

- Tepeye çıkış süresi: t_çıkış = v·sinα / g
- Uçuş süresi: t_uçuş = 2·v·sinα / g
- Tepe yüksekliği: h_max = (v·sinα)² / (2g)
- Menzil: R = vx · t_uçuş = v²·sin2α / g

Önemli sonuçlar:

- **Tepe noktasında hız sıfır değildir**, yatay bileşene (v·cosα) eşittir; düşey hız sıfırdır.
- Aynı süratle atışta menzil **α = 45°** için en büyüktür (sin 90° = 1).
- **Tümler açılar** (30° ile 60°, 37° ile 53°) aynı menzili verir; büyük açıyla atılan cisim daha yükseğe çıkar ve havada daha uzun kalır.
- Uçuş süresi ve tepe yüksekliği yalnızca **düşey bileşene** bağlıdır.

:::ornek Örnek 11 — Yatay atış
45 m yükseklikteki bir binanın tepesinden 40 m/s hızla yatay olarak atılan bir topun yere düştüğü nokta binanın dibinden kaç m uzaktadır ve top yere hangi hızla çarpar? (g = 10 m/s², hava direnci yok)

A) 120 m ve 50 m/s
B) 120 m ve 70 m/s
C) 180 m ve 50 m/s
D) 90 m ve 30 m/s
E) 120 m ve 40 m/s
---
Adım 1 — Uçuş süresi (düşey hareket): 45 = ½ · 10 · t² → t² = 9 → t = 3 s.

Adım 2 — Yatay uzaklık: x = 40 · 3 = 120 m.

Adım 3 — Yere çarparken düşey hız: vy = 10 · 3 = 30 m/s; yatay hız 40 m/s sabittir.

Adım 4 — Çarpma hızı: v = √(40² + 30²) = √(1600 + 900) = √2500 = 50 m/s.

Kontrol (enerji ile): v² = v₀² + 2·g·h = 1600 + 900 = 2500 → v = 50 m/s ✓. B seçeneği hız bileşenlerini skaler gibi toplamaktan (40 + 30), E ise düşey hızı unutmaktan kaynaklanır. **Doğru cevap: A.**
:::

:::ornek Örnek 12 — Eğik atışta tümler açılar
Aynı noktadan 20 m/s hızla biri yatayla 30°, diğeri 60° açı yapacak şekilde iki cisim atılıyor. Buna göre;

I. İki cismin menzilleri eşittir.
II. 60° ile atılan cismin çıktığı en büyük yükseklik, diğerininkinin 3 katıdır.
III. İki cismin havada kalma süreleri eşittir.

yargılarından hangileri doğrudur? (g = 10 m/s², hava direnci yok)

A) Yalnız I
B) Yalnız III
C) I ve II
D) I ve III
E) I, II ve III
---
30° atış: vx = 20 · (√3/2) = 10√3 m/s, vy = 20 · 0,5 = 10 m/s. Uçuş süresi 2 · 10 / 10 = 2 s; h_max = 10² / 20 = 5 m; menzil 10√3 · 2 = 20√3 ≈ 34,6 m.

60° atış: vx = 20 · 0,5 = 10 m/s, vy = 10√3 m/s. Uçuş süresi 2 · 10√3 / 10 = 2√3 ≈ 3,46 s; h_max = (10√3)² / 20 = 300 / 20 = 15 m; menzil 10 · 2√3 = 20√3 ≈ 34,6 m.

Kontrol: R = v²·sin2α / g = 400 · sin60° / 10 = 40 · (√3/2) = 20√3 m; her iki açı için aynı (sin60° = sin120°) ✓.

I doğrudur (menziller eşit). II doğrudur (15 / 5 = 3). III yanlıştır (2 s ile 2√3 s). **Doğru cevap: C.**
:::

## 10. Bağıl Hareket

Bir cismin hızı, gözlemciye (referans çerçevesine) göre farklı ölçülür. **A'nın B'ye göre hızı:** v_AB = v_A − v_B (vektörel çıkarma).

- Aynı yönde giden iki araç birbirini hızlarının **farkı** kadar hızla görür.
- Zıt yönde giden iki araç birbirini hızlarının **toplamı** kadar hızla görür.
- Bir araçtaki gözlemci, kendisinden yavaş giden aracın geriye doğru gittiğini görür.

### Nehir (akıntı) problemleri

Akıntılı suda yüzücü ya da kayığın **yere göre hızı**, suya göre hızı ile akıntı hızının vektörel toplamıdır. Temel ilkeler:

- **Karşı kıyıya geçiş süresi yalnızca akıntıya dik hız bileşenine bağlıdır:** t = nehir genişliği / dik bileşen. Akıntı hızı bu süreyi değiştirmez.
- Yüzücü kıyıya dik yüzerse en kısa sürede karşıya geçer, ancak akıntı yönünde sürüklenir: sürüklenme = v_akıntı · t.
- Tam karşı noktaya varmak için yüzücü akıntıya karşı eğik yüzmelidir; suya göre hızının akıntıya zıt bileşeni akıntı hızına eşit olmalıdır. Bu durumda süre uzar.

:::ornek Örnek 13 — Nehir problemi (açık uçlu)
Genişliği 120 m olan bir nehirde akıntı hızı 3 m/s'dir. Suya göre hızı 5 m/s olan bir yüzücü için:

a) Kıyıya dik doğrultuda yüzerse karşıya kaç saniyede geçer ve akıntı yönünde kaç metre sürüklenir?

b) Başladığı noktanın tam karşısına çıkmak isterse karşıya kaç saniyede geçer?
---
a) Dik bileşen 5 m/s'dir: t = 120 / 5 = 24 s. Bu sürede akıntı yönündeki sürüklenme 3 · 24 = 72 m olur.

b) Yüzücünün suya göre hızının akıntıya zıt bileşeni 3 m/s olmalıdır ki akıntıyı dengelesin. Kalan dik bileşen Pisagor ile bulunur: √(5² − 3²) = √(25 − 9) = √16 = 4 m/s. Süre: t = 120 / 4 = 30 s.

Kontrol ve yorum: Tam karşıya gitmek (30 s), en kısa sürede gitmekten (24 s) daha uzun sürer; çünkü hızın bir kısmı akıntıyı dengelemeye harcanır. Akıntı hızı yüzücünün suya göre hızından büyük olsaydı (örneğin 6 m/s), yüzücü hiçbir açıyla tam karşı noktaya ulaşamazdı.
:::

:::dikkat Sık yapılan hata: Tepe noktası ve ivme
"Yukarı atılan cisim tepe noktasında durur; o anda ivmesi de sıfırdır" düşüncesi yanlıştır. Tepe noktasında **anlık hız** sıfırdır, ama cisme yine ağırlığı etki ettiğinden ivme **g**'dir. İvme sıfır olsaydı cisim tepe noktasında asılı kalırdı. Eğik atışta ise tepe noktasında hız bile sıfır değildir; yatay bileşen hareket boyunca korunur.
:::

:::dikkat Sık yapılan hata: Etki-tepki ile dengeleyici kuvvetler
Masa üzerindeki kitabın ağırlığı ile masanın kitaba uyguladığı tepki kuvveti eşit ve zıttır, ama **etki-tepki çifti değildir**: İkisi de aynı cisme (kitaba) etki eder ve farklı türdendir (biri kütle çekimi, diğeri temas kuvveti). Etki-tepki çiftini bulmak için cümledeki cisimlerin yerini değiştirin: "Dünya kitabı çeker" → "Kitap Dünya'yı çeker"; "Masa kitabı iter" → "Kitap masayı iter".
:::

:::dikkat Sık yapılan hata: Ortalama sürat
Ortalama sürat, süratlerin aritmetik ortalaması değildir; **toplam yol / toplam zaman**dır. Eşit **sürelerde** gidildiyse aritmetik ortalama doğru sonuç verir; eşit **yollarda** gidildiyse sonuç 2·v₁·v₂ / (v₁ + v₂) olur ve her zaman aritmetik ortalamadan küçüktür.
:::

## 11. Özet Tablo

| Konu | Temel bağıntı ve kurallar |
|---|---|
| Bileşke | (F₁ − F₂ farkının büyüklüğü) ≤ R ≤ F₁ + F₂; dik ise √(F₁² + F₂²) |
| Düzgün doğrusal hareket | x = v·t; a = 0; F_net = 0 |
| Düzgün değişen hareket | v = v₀ + at; x = v₀t + ½at²; v² = v₀² + 2ax |
| Grafikler | x-t eğimi = hız; v-t eğimi = ivme; v-t alanı = yer değiştirme |
| Newton 1 | F_net = 0 → durgun ya da sabit hızlı |
| Newton 2 | F_net = m·a; ivme net kuvvet yönünde |
| Newton 3 | Eşit, zıt, farklı cisimlerde, dengelemez |
| Ağırlık | G = m·g (g = 10 m/s²) |
| Asansör | N = m·(g + a); ivmenin yönü belirleyici |
| Sürtünme | f_k = k·N; yüzey alanına bağlı değil; statik ≤ k_s·N |
| Serbest düşme | v = gt; h = ½gt²; v² = 2gh |
| Yukarı atış | t_çıkış = v₀/g; h_max = v₀²/2g |
| Yatay atış | t = √(2h/g); x = v₀·t |
| Eğik atış | R = v²·sin2α/g; 45°'de en büyük; tümler açılarda eşit |
| Nehir | Geçiş süresi = genişlik / dik bileşen |

:::akilda Akılda kalsın
- **Hareket için değil, hız değişimi için kuvvet gerekir** (Newton 1).
- İvme **net kuvvetin** yönündedir; hızın yönünde olmak zorunda değildir.
- v-t grafiğinde **eğim ivme, alan yol**; x-t grafiğinde eğim hızdır.
- Atışlarda **zaman köprüdür**: Yataydan ve düşeyden gelen iki denklem aynı t ile birleşir.
- Hava direnci yoksa **kütle düşme süresini etkilemez**.
- Tepe noktasında hız sıfır olabilir, **ivme asla sıfır değildir**.
:::

## 12. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık karşılaşılan soru tipleri

1. **Kavram ayırt etme:** Skaler-vektörel, yol-yer değiştirme, sürat-hız, kütle-ağırlık. Tanımlara sadık kalın; "yönü var mı?" sorusunu sorun.
2. **Grafik dönüşümü:** x-t grafiğinden v-t, v-t grafiğinden a-t grafiği çizme ya da yorumlama. Her aralığı ayrı ayrı inceleyin; eğim ve alan tablosunu uygulayın.
3. **Hareket denklemleri:** Verilen üç büyüklükten dördüncüsünü bulma. Hangi büyüklüğün verilmediğine bakarak doğru bağıntıyı seçin.
4. **Dinamik (Newton 2):** Önce cisme etki eden tüm kuvvetleri listeleyin (ağırlık, tepki, sürtünme, uygulanan kuvvet, ip gerilmesi), sonra hareket yönünde net kuvveti yazın.
5. **Statik-kinetik sürtünme:** Önce cismin hareket edip etmediğini kontrol edin (uygulanan kuvvet > k_s·N mi?).
6. **Atış problemleri:** Hareketi yatay ve düşey olarak ikiye ayırın; süreyi düşeyden bulun.
7. **Bağıl hareket:** "Kime göre?" sorusunu sorun; hızları vektörel olarak çıkarın.

### Çözüm stratejileri

- **Birimleri eşitleyin:** km/h ile verilen hızı m/s'ye çevirmeden ivme ya da kuvvet hesabı yapmayın.
- **Yön seçimini başta yapın** ve sonuna kadar koruyun; eksi işaretli sonuçlar yanlış değil, yön bilgisidir.
- **Sonucu enerji ya da ikinci bir bağıntıyla kontrol edin:** Örneğin düşme hızını hem v = g·t ile hem v² = 2·g·h ile bulun.
- **Uç durumları düşünün:** Sürtünme sıfır olsa, açı 90° olsa, kütle çok büyük olsa sonuç ne olurdu? Bu, seçenek elemede çok güçlü bir araçtır.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Fizik Dersi Öğretim Programı'nın 9. sınıf "Fizik Bilimine Giriş" ve "Hareket ve Kuvvet", 11. sınıf "Kuvvet ve Hareket" ünitelerinin kazanımları ile YKS (TYT ve AYT Fizik) kapsamı esas alınarak, alandaki genel kabul görmüş bilgiler doğrultusunda özgün olarak hazırlanmıştır. Hesaplarda yer çekimi ivmesi g = 10 m/s² olarak alınmıştır; gerçek değer Dünya yüzeyinde yaklaşık 9,8 m/s²'dir ve yere göre küçük farklar gösterir.
:::
