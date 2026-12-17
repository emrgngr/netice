:::bilgi Bu konuda neler öğreneceksiniz?
- Periyodik hareket, salınım ve basit harmonik hareketin (BHH) tanımı; geri getirici kuvvet
- Uzanım, genlik, periyot, frekans ve açısal frekans kavramları
- BHH ile düzgün çembersel hareket arasındaki ilişki; zaman–konum hesapları
- Hız, ivme ve kuvvetin konuma göre değişimi; x–t, v–t, a–t grafikleri
- BHH'de enerji dönüşümleri
- Yay-kütle sisteminin periyodu; yayların seri ve paralel bağlanması, yayın kesilmesi
- Basit sarkacın periyodu; etkin yer çekimi ivmesi, asansör ve gezegen problemleri, sarkaçlı saatler
- Deney verilerinden T²–L ve T²–m grafikleriyle g ve k bulunması
:::

Salıncakta sallanan çocuk, gitarın titreşen teli, arabanın amortisörü, kristal saatlerdeki kuvars ve atomların kristal örgüdeki titreşimleri aynı matematiksel modelle açıklanır: **basit harmonik hareket**. 12. sınıf programında ayrı bir ünite olarak yer alan bu konu, AYT Fizikte hemen her yıl en az bir soruyla temsil edilir. Sorular çoğunlukla periyot bağıntılarının oranlanması, ivmeli ortamda sarkaç, yay bağlama ve hız–ivme–enerji değişiminin yorumu üzerine kuruludur. BHH ayrıca dalgalar konusunun temelidir; dalga kaynağı bir BHH yapar.

## 1. Periyodik Hareket ve Basit Harmonik Hareketin Tanımı

### Temel kavramlar

Eşit zaman aralıklarında kendini tekrar eden harekete **periyodik hareket**, bir denge noktası etrafında gidip gelme biçimindeki periyodik harekete **salınım** denir. Salınım hareketini tanımlamak için şu kavramlar kullanılır:

- **Denge noktası (O):** Cisme etki eden net kuvvetin sıfır olduğu konum.
- **Uzanım (x):** Cismin herhangi bir anda denge noktasına göre konumu; işaretlidir.
- **Genlik (A):** Uzanımın en büyük değeri; denge noktasından uç noktaya uzaklık.
- **Periyot (T):** Bir tam salınımın süresi.
- **Frekans (f):** Birim zamandaki salınım sayısı; f = 1/T.
- **Açısal frekans (ω):** ω = 2π/T = 2πf.

Bir tam salınımda cisim bir uçtan öbür uca gidip döner; aldığı yol **4A**, yer değiştirmesi sıfırdır.

### Geri getirici kuvvet

Bir salınımın **basit harmonik** olabilmesi için cisme etki eden net kuvvetin uzanımla doğru orantılı ve uzanıma zıt yönlü olması gerekir:

F = −k·x.

Eksi işaret, kuvvetin her zaman denge noktasına doğru yöneldiğini gösterir. Bu kuvvete **geri getirici kuvvet** denir. Newton'un ikinci yasasından ivme a = −(k/m)·x = −ω²·x olur.

Sürtünmeli yüzeyde sönen salınım, yere çarpıp zıplayan top, büyük açılarla salınan sarkaç BHH değildir: ilkinde enerji azalır, ikincisinde kuvvet uzanımdan bağımsızdır, üçüncüsünde kuvvet uzanımla orantılı değildir.

:::ornek Örnek 1 — Tanımlardan frekansa
Sürtünmesiz düzlemde yaya bağlı bir cisim, iki uç noktası arasındaki 8 cm'lik yolu 0,5 saniyede alıyor. Hareketin genliği ve frekansı aşağıdakilerin hangisinde doğru verilmiştir?

A) 8 cm, 2 Hz
B) 4 cm, 2 Hz
C) 4 cm, 0,5 Hz
D) 4 cm, 1 Hz
E) 8 cm, 1 Hz
---
Uç noktalar arası 2A = 8 cm → A = 4 cm. Bir uçtan diğer uca gitme süresi yarım periyottur: T/2 = 0,5 s → T = 1 s, f = 1 Hz.

B seçeneği 0,5 s'yi tam periyot sanmaktır. A ve E seçenekleri uç noktalar arası uzaklığı genlik kabul eder. **Doğru cevap: D.**
:::

**Sınav ipucu:** "Uçtan uca" yarım periyot, "uçtan dengeye" çeyrek periyot, "dengeden geçip tekrar aynı yönde geçme" tam periyottur. Soru kökündeki bu ifadeler yanlış okunursa bütün sonuç iki ya da dört kat sapar.

## 2. Basit Harmonik Hareket ve Düzgün Çembersel Hareket

Yarıçapı A olan çemberde ω açısal hızıyla düzgün çembersel hareket yapan bir cismin bir çap üzerindeki izdüşümü (gölgesi) BHH yapar. Bu ilişki, BHH'nin matematiksel tanımını verir:

x = A·sin(ωt) (cisim t = 0'da denge noktasındaysa), x = A·cos(ωt) (t = 0'da uç noktadaysa).

İzdüşüm yaklaşımı, zaman hesaplarını çember üzerindeki açıya dönüştürür. Çember üzerinde 30°'lik (π/6) açı taramak T/12 sürer. Bu sayede şu süreler kolayca bulunur:

| Hareket | Süre |
|---|---|
| Dengeden A/2'ye | T/12 |
| A/2'den A'ya | T/6 |
| Dengeden A'ya | T/4 |
| −A/2'den +A/2'ye | T/6 |
| Dengeden A/√2'ye | T/8 |

Dikkat edilirse cisim aynı uzaklığı denge noktasına yakınken daha kısa sürede alır, çünkü orada daha hızlıdır.

:::ornek Örnek 2 — İki konum arasındaki süre
Periyodu 1,2 s olan basit harmonik hareket yapan cisim, x = +A/2 konumundan x = −A/2 konumuna en kısa kaç saniyede gider?

A) 0,6
B) 0,3
C) 0,2
D) 0,1
E) 0,4
---
+A/2'den dengeye T/12, dengeden −A/2'ye T/12 sürer; toplam T/6 = 1,2/6 = 0,2 s.

B seçeneği hareketi düzgün sayıp A kadarlık yolu yarım periyodun yarısı kabul etmektir. Oysa 2A'lık uçtan uca yol T/2 sürse de denge çevresindeki A'lık yol çok daha kısa sürer. **Doğru cevap: C.**
:::

**Sınav ipucu:** BHH'de konum–zaman soruları geldiğinde hareketi çember üzerinde çizin: A/2 konumu 30°'ye, A/√2 konumu 45°'ye, A√3/2 konumu 60°'ye karşılık gelir. Her 30° T/12'dir.

## 3. Hız, İvme ve Kuvvetin Değişimi

### Bağıntılar

- Hız: v = ω·√(A² − x²); en büyük değer v_max = A·ω (denge noktasında).
- İvme: a = −ω²·x; en büyük değer a_max = A·ω² (uç noktalarda).
- Kuvvet: F = −k·x = m·a; en büyük değer k·A (uç noktalarda).

| Konum | Uzanım | Hız | İvme ve kuvvet |
|---|---|---|---|
| Denge noktası | 0 | En büyük (Aω) | Sıfır |
| x = A/2 | A/2 | (√3/2)·Aω | Aω²/2 |
| Uç nokta | ±A | Sıfır | En büyük (Aω²), dengeye doğru |

### Yön ilişkileri

- İvme ve kuvvet **her an** uzanıma zıt yöndedir, yani denge noktasına bakar.
- Cisim dengeye yaklaşırken hız ve ivme aynı yöndedir; cisim hızlanır.
- Dengeden uzaklaşırken hız ve ivme zıt yöndedir; cisim yavaşlar.

### Grafikler

x–t, v–t ve a–t grafiklerinin üçü de sinüs biçimlidir. Uzanım en büyükken hız sıfırdır; hız grafiği uzanım grafiğinden çeyrek periyot kaymıştır. İvme grafiği uzanım grafiğinin ters işaretlisidir (a = −ω²x). a–x grafiği ise eğimi −ω² olan bir doğrudur.

:::ornek Örnek 3 — Frekanstan en büyük hız ve ivme
Genliği 5 cm ve frekansı 2 Hz olan basit harmonik harekette cismin en büyük hızı ve en büyük ivmesi sırasıyla nedir? (π = 3)

A) 0,6 m/s ve 7,2 m/s²
B) 0,1 m/s ve 0,2 m/s²
C) 0,6 m/s ve 0,72 m/s²
D) 7,2 m/s ve 0,6 m/s²
E) 0,3 m/s ve 3,6 m/s²
---
ω = 2πf = 2 · 3 · 2 = 12 rad/s. v_max = A·ω = 0,05 · 12 = 0,6 m/s. a_max = A·ω² = 0,05 · 144 = 7,2 m/s².

D seçeneği iki büyüklüğü yer değiştirmiştir; birimler bu hatayı hemen ortaya çıkarır. E seçeneği ω yerine π·f kullanmaktan doğar. **Doğru cevap: A.**
:::

:::ornek Örnek 4 — Yön ilişkileri
Basit harmonik hareket yapan bir cisim pozitif uç noktadan denge noktasına doğru hareket etmektedir. Bu aralıkta;

I. Hız ve ivme aynı yöndedir.
II. İvmenin büyüklüğü artmaktadır.
III. Geri getirici kuvvet negatif yöndedir.

yargılarından hangileri doğrudur?

A) Yalnız I
B) I ve III
C) Yalnız III
D) II ve III
E) I, II ve III
---
Cisim +A'dan 0'a giderken hız negatif yönde, uzanım pozitif olduğundan ivme ve kuvvet de negatif yöndedir; I ve III doğrudur. Uzanım azaldıkça ivmenin büyüklüğü azalır; II yanlıştır.

D seçeneğini işaretleyen öğrenci hızlanan cismin ivmesinin de arttığını sanmıştır; hızlanmak için ivmenin büyümesi değil, hızla aynı yönde olması yeterlidir. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata: "hız sıfırsa ivme de sıfırdır"
Uç noktalarda cisim anlık durur, ama geri getirici kuvvet burada en büyüktür; dolayısıyla ivme de en büyüktür. Benzer biçimde denge noktasında ivme sıfırdır ama hız en büyüktür. İvme hıza değil, uzanıma bağlıdır: a = −ω²x.
:::

**Sınav ipucu:** Öncüllü sorularda "hızlanıyor/yavaşlıyor" sorulursa hız ile ivmenin yönlerini karşılaştırın; "ivme artıyor/azalıyor" sorulursa yalnız uzanımın büyüklüğüne bakın.

## 4. Basit Harmonik Harekette Enerji

Sürtünmesiz bir BHH'de mekanik enerji korunur ve kinetik ile potansiyel enerji arasında sürekli dönüşür:

E = ½k·x² + ½m·v² = ½k·A² = ½m·v_max².

- Potansiyel enerji Ep = ½kx², uzanımın karesiyle artar (yukarı açılan parabol).
- Kinetik enerji Ek = ½k(A² − x²), aşağı açılan parabol.
- x = A/√2'de Ek = Ep = E/2; x = A/2'de Ep = E/4, Ek = 3E/4.
- Genlik iki katına çıkarsa enerji dört katına çıkar; periyot değişmez.

Enerjinin zamana göre değişiminde dikkat: kinetik ve potansiyel enerjinin periyodu, hareketin periyodunun yarısıdır, çünkü bir salınımda her biri iki kez en büyük değere ulaşır.

:::ornek Örnek 5 — Ara konumda kinetik enerji
Yay sabiti 400 N/m olan yaya bağlı cisim 5 cm genlikle sürtünmesiz salınmaktadır. Uzanım 3 cm olduğu anda cismin kinetik enerjisi kaç J'dür?

A) 0,5
B) 0,18
C) 0,32
D) 0,08
E) 0,2
---
Toplam enerji E = ½ · 400 · 0,05² = 0,5 J. Bu anda potansiyel enerji ½ · 400 · 0,03² = 0,18 J. Kinetik enerji 0,5 − 0,18 = 0,32 J.

B seçeneği potansiyel enerjinin kendisidir. A seçeneği toplam enerjidir; yalnız denge noktasında kinetik enerji bu değere eşittir. D seçeneği ½k(A − x)² kullanmaktan doğar. **Doğru cevap: C.**
:::

**Sınav ipucu:** Enerji sorularında önce toplam enerjiyi genlikten bulun (½kA²), sonra istenen konumdaki potansiyel enerjiyi çıkarın. Bu yol, hız formülünü ezberlemekten daha az hataya açıktır.

## 5. Yay-Kütle Sistemi

### Periyot

Yay sabiti k olan yaya bağlı m kütleli cisim için ω² = k/m ve

T = 2π√(m/k).

Periyot **kütleye ve yay sabitine** bağlıdır; **genliğe ve yer çekimi ivmesine bağlı değildir**. Bu nedenle aynı sistem yatay düzlemde, düşey asılıyken, eğik düzlemde, ivmeli asansörde ya da Ay'da aynı periyotla salınır. Yer çekimi yalnız denge konumunu kaydırır.

### Düşey yay

Cisim düşey yaya asılınca yay Δx kadar uzayıp dengeye gelir: k·Δx = m·g. Buradan m/k = Δx/g ve

T = 2π√(Δx/g).

Bu bağıntı, kütle ve yay sabiti ayrı ayrı verilmeden periyodu bulmayı sağlar. Salınım yeni denge noktası etrafında olur; genlik, cismin bu denge noktasından ne kadar uzaklaştırıldığıdır.

:::ornek Örnek 6 — Periyottan yay sabitine
Kütlesi 0,9 kg olan cisim bağlandığı yayla 0,6 s periyotla salınmaktadır. Yayın yay sabiti kaç N/m'dir? (π = 3)

A) 9
B) 90
C) 900
D) 54
E) 15
---
T = 6·√(m/k) = 0,6 → √(m/k) = 0,1 → m/k = 0,01 → k = 0,9/0,01 = 90 N/m.

A seçeneği karekökten kurtulurken kare almayı unutmaktır. C seçeneği oranı ters kurmaktan doğar. **Doğru cevap: B.**
:::

:::ornek Örnek 7 — Statik uzamadan hız
Düşey bir yaya asılan cisim yayı 2,5 cm uzatarak dengeye geliyor. Cisim denge konumundan 4 cm aşağı çekilip bırakılırsa en büyük hızı kaç m/s olur? (g = 10 m/s², π = 3)

A) 0,8
B) 0,4
C) 1,6
D) 0,5
E) 8
---
ω² = k/m = g/Δx = 10/0,025 = 400 → ω = 20 rad/s (periyot 6/20 = 0,3 s). Genlik 4 cm'dir: v_max = 0,04 · 20 = 0,8 m/s.

C seçeneği genliği uçtan uca uzaklık olan 8 cm almaktan doğar; genlik yalnız denge konumundan uzaklaştırma miktarıdır ve statik uzama genliğe eklenmez. E seçeneği genliği santimetre olarak kullanmaktır. **Doğru cevap: A.**
:::

### Yayların bağlanması

| Bağlantı | Eşdeğer yay sabiti | Özdeş iki yay | Periyot |
|---|---|---|---|
| Paralel | k₁ + k₂ | 2k | T/√2 |
| Seri | k₁k₂/(k₁ + k₂) | k/2 | T√2 |

Paralel bağlantıda yaylar aynı miktar uzar, kuvvetler toplanır; sistem sertleşir. Seri bağlantıda yaylar aynı kuvvetle gerilir, uzamalar toplanır; sistem yumuşar. Bir cisim iki yay arasına yatay olarak yerleştirilmişse (bir yay sola, öteki sağa bağlı) iki yay da cisme aynı yönde geri getirici kuvvet uyguladığından bağlantı **paraleldir**.

### Yayın kesilmesi

Bir yay n eşit parçaya kesilirse her parça aynı kuvvetle n kat daha az uzar; her parçanın yay sabiti **n·k** olur. Yay kısaldıkça sertleşir.

:::ornek Örnek 8 — Karma bağlantı
Yay sabiti k olan üç özdeş yaydan ikisi paralel bağlanıyor, üçüncüsü bu ikiliye seri ekleniyor ve sistemin ucuna m kütleli cisim takılıyor. Bu sistemin periyodu, aynı cisim tek bir yaya bağlandığındaki periyodun kaç katıdır?

A) √(2/3)
B) √3
C) 3/2
D) √(3/2)
E) 2/3
---
Paralel ikili: 2k. Bu, k ile seri: (2k · k)/(2k + k) = 2k/3. T ∝ 1/√k → oran √(k/(2k/3)) = √(3/2) ≈ 1,22.

A seçeneği oranı ters kurar; eşdeğer yay tek yaydan yumuşak olduğundan periyot artmalıdır. C seçeneği karekökü unutmaktır. **Doğru cevap: D.**
:::

:::dikkat Sık yapılan hata: yay-kütle periyodunu g'ye bağlamak
Asansör, eğik düzlem ya da farklı gezegen sorularında öğrenciler sarkaç için doğru olan "g değişirse periyot değişir" kuralını yay-kütle sistemine de uygular. Yay-kütle periyodunda g yoktur. g yalnız düşey yayın denge uzamasını değiştirir; periyot T = 2π√(m/k) olarak kalır.
:::

**Sınav ipucu:** Yay sorularında önce eşdeğer yay sabitini bulun, sonra periyodu oranlayın. Yatayda iki yay arasına sıkıştırılmış cisim paralel, uç uca eklenmiş yaylar seri bağlantıdır.

## 6. Basit Sarkaç

### Periyodun türetilmesi

Uzunluğu L olan hafif bir ipin ucuna asılı küçük kütleli cisim θ açısıyla saptırıldığında ağırlığın yörüngeye teğet bileşeni mg·sin θ cismi geri çeker. Küçük açılarda sin θ ≈ θ ≈ x/L yazılabilir (x yay boyunca uzanım):

F ≈ −(mg/L)·x.

Bu, k yerine mg/L konmuş bir BHH'dir. Buradan

T = 2π√(L/g).

Periyot ip uzunluğuna ve yer çekimi ivmesine bağlıdır; **kütleye bağlı değildir** ve küçük açılarda **genliğe bağlı değildir** (eş zamanlılık). Yaklaşıklık genellikle 10°'den küçük açılar için yeterince doğrudur.

:::ornek Örnek 9 — Sarkaç periyodu
İp uzunluğu 1,6 m olan basit sarkacın g = 10 m/s² olan bir yerde periyodu kaç saniyedir? (π = 3)

A) 1,2
B) 0,4
C) 4,8
D) 2,4
E) 9,6
---
T = 2π√(L/g) = 6 · √0,16 = 6 · 0,4 = 2,4 s.

B seçeneği yalnız kök ifadesidir. A seçeneği 2π yerine π kullanmaktır (yarım periyot). E seçeneği karekök almadan 6 · 1,6 hesaplamaktan doğar. **Doğru cevap: D.**
:::

### Etkin yer çekimi ivmesi

Sarkacın bulunduğu sistem ivmeli hareket ediyorsa periyotta g yerine **etkin yer çekimi ivmesi** kullanılır:

| Durum | g_et | Sarkacın periyodu |
|---|---|---|
| Asansör yukarı hızlanıyor / aşağı yavaşlıyor | g + a | Azalır |
| Asansör aşağı hızlanıyor / yukarı yavaşlıyor | g − a | Artar |
| Asansör sabit hızla hareket ediyor | g | Değişmez |
| Serbest düşme (a = g) | 0 | Salınım olmaz |
| Yatay a ivmeli araç | √(g² + a²) | Azalır |

:::ornek Örnek 10 — Aşağı hızlanan asansör
İp uzunluğu 0,16 m olan basit sarkaç, aşağı doğru 6 m/s² ivmeyle hızlanan bir asansörde küçük açılarla salınmaktadır. Sarkacın periyodu kaç saniyedir? (g = 10 m/s², π = 3)

A) 0,6
B) 0,75
C) 1,2
D) 0,48
E) 2,4
---
g_et = g − a = 10 − 6 = 4 m/s². T = 6 · √(0,16/4) = 6 · 0,2 = 1,2 s.

B seçeneği asansörün ivmesini eklemekten (g + a = 16) doğar. D seçeneği ivmeyi yok sayıp g = 10 ile hesaplamaktır. **Doğru cevap: C.**
:::

### Gezegenler ve saatler

- Ay'da g yaklaşık Dünya'dakinin altıda biri olduğundan sarkaç periyodu yaklaşık √6 katına çıkar.
- Sarkaçlı saat sıcakta (çubuk uzar) **geri kalır**, soğukta **ileri gider**.
- Kutuplara götürülen saat (g büyük) ileri gider; yüksek bir dağa çıkarılan saat (g küçük) geri kalır.
- Saatin doğru çalışması için periyot değişikliği ip uzunluğu ayarlanarak giderilir: g artınca L de aynı oranda artırılmalıdır.

:::ornek Örnek 11 — Gezegenlerde sarkaç grafiği
K ve L gezegenlerinde aynı öğrenci farklı uzunluklarda sarkaçlarla deney yapıyor. T²–L grafiğinde K gezegenine ait doğrunun eğimi, L gezegenine ait doğrunun eğiminin 4 katıdır. Buna göre;

I. K'deki yer çekimi ivmesi L'dekinin 1/4'üdür.
II. Aynı uzunluktaki sarkacın K'deki periyodu L'dekinin 2 katıdır.
III. Aynı yay-kütle sisteminin K'deki periyodu L'dekinin 2 katıdır.

yargılarından hangileri doğrudur?

A) Yalnız I
B) Yalnız III
C) I ve II
D) II ve III
E) I, II ve III
---
Eğim 4π²/g olduğundan eğimin 4 katı olması g'nin 1/4'ü olması demektir; I doğrudur. T ∝ 1/√g ile sarkaç periyodu 2 kattır; II doğrudur. Yay-kütle periyodu g'ye bağlı değildir; III yanlıştır.

E seçeneği yay-kütle sistemini sarkaç gibi düşünmektir. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata: sarkaç kütlesini periyoda katmak
"Ağır sarkaç daha yavaş salınır" ya da "ağır sarkaç daha hızlı salınır" düşünceleri yanlıştır. Ağırlık arttıkça geri getirici kuvvet de aynı oranda artar; ivme kütleden bağımsız kalır. Sarkaç periyodunda yalnız L ve g vardır. Aynı şekilde küçük açılarda genliği iki katına çıkarmak periyodu değiştirmez.
:::

**Sınav ipucu:** Sarkaç sorusunda önce "g değişiyor mu?" diye bakın: asansör, araç, gezegen, dağ, kutup hep g_et'i değiştirir. Sonra "L değişiyor mu?" diye bakın: ısınma, çivi, ipin kısaltılması L'yi değiştirir. Kütle ve genlik ise tuzak bilgidir.

## 7. Deney ve Grafik Yorumu

AYT'de deney temelli sorular sıklıkla grafik doğrusallaştırmaya dayanır. Periyot bağıntılarının kareleri alınırsa doğrusal ilişkiler elde edilir:

- Sarkaç: T² = (4π²/g)·L. T²–L grafiği orijinden geçen doğrudur; eğim 4π²/g.
- Yay-kütle: T² = (4π²/k)·m. T²–m grafiği orijinden geçen doğrudur; eğim 4π²/k.
- Yay: F = k·x. F–x grafiğinin eğimi k; grafiğin altındaki alan yayda depolanan enerjidir.
- İvme: a = −ω²x. a–x grafiğinin eğimi −ω².

Deney tasarımı sorularında bağımsız değişken (değiştirilen), bağımlı değişken (ölçülen) ve kontrol değişkenleri (sabit tutulanlar) ayırt edilmelidir. Örneğin "periyodun ip uzunluğuna bağlılığı" incelenirken kütle ve genlik sabit tutulmalı, g zaten sabittir. Periyot ölçümünde tek salınım yerine 10 ya da 20 salınımın süresi ölçülüp salınım sayısına bölünürse ölçüm hatası azalır.

:::ornek Örnek 12 — Deney tasarımı
Bir öğrenci basit sarkacın periyodunun ip uzunluğuna bağlı olup olmadığını araştırmak istiyor. Öğrencinin bu deneyde yapması gerekenler için;

I. Farklı uzunlukta ipler kullanmalı, kütleyi ve küçük genliği sabit tutmalıdır.
II. Her ölçümde 20 salınımın süresini ölçüp 20'ye bölmelidir.
III. Kütleyi de her denemede değiştirerek sonucun kütleden bağımsızlığını aynı anda göstermelidir.

yargılarından hangileri doğrudur?

A) I ve II
B) Yalnız I
C) Yalnız II
D) II ve III
E) I, II ve III
---
Bağımsız değişken ip uzunluğudur; diğer değişkenler sabit tutulmalıdır (I doğru). Çok sayıda salınımın süresini ölçmek tepki süresinden kaynaklanan hatayı küçültür (II doğru). Aynı deneyde iki değişkeni birden değiştirmek, gözlenen etkinin hangisinden geldiğini belirsizleştirir (III yanlış).

E seçeneği deney tasarımındaki kontrol değişkeni ilkesini gözden kaçırır. **Doğru cevap: A.**
:::

**Sınav ipucu:** Grafik eğimi sorulduğunda bağıntıyı y = (eğim) · x biçimine getirin: hangi büyüklüğün karesinin alındığına dikkat edin. T–L grafiği doğru değil, eğridir; doğru çıkması için T² kullanılır.

## 8. Özet Tablo

| Kavram | Bağıntı |
|---|---|
| Geri getirici kuvvet | F = −kx |
| Açısal frekans | ω = 2π/T = √(k/m) |
| Konum | x = A sin(ωt) |
| Hız | v = ω√(A² − x²), v_max = Aω |
| İvme | a = −ω²x, a_max = Aω² |
| Enerji | E = ½kA² = ½mv_max² |
| Yay-kütle | T = 2π√(m/k) |
| Düşey yay | T = 2π√(Δx/g) |
| Paralel / seri yay | k₁ + k₂ / k₁k₂/(k₁ + k₂) |
| Basit sarkaç | T = 2π√(L/g) |
| Etkin ivme | g_et = g ± a |
| Grafik eğimleri | T²–L: 4π²/g; T²–m: 4π²/k |

**Sınav ipucu:** Tablodaki iki periyot bağıntısını yan yana yazın ve farklarını ezberleyin: yay-kütlede m ve k, sarkaçta L ve g. Hangisinde ne yoksa, o değişken tuzak olarak sorulur.

:::akilda Akılda kalsın
- BHH şartı: F = −kx; ivme hep dengeye bakar.
- Dengede hız en büyük, ivme sıfır; uçta hız sıfır, ivme en büyük.
- Yay-kütle: g'den bağımsız. Sarkaç: kütleden bağımsız. İkisi de genlikten bağımsız.
- Paralel yay sertleşir (T azalır), seri yay yumuşar (T artar), kesilen yay sertleşir.
- Asansör yukarı hızlanırken sarkaç hızlanır; serbest düşmede salınmaz.
- Sıcakta sarkaçlı saat geri kalır.
:::

## 9. Sınava Hazırlık: Soru Tipleri ve Stratejiler

1. **Periyot oranlama:** Kütle, yay sabiti, uzunluk ya da g değiştiğinde periyot nasıl değişir? Strateji: bağıntıyı orantı olarak yazıp karekökü unutmamak.
2. **Yay bağlama ve kesme:** Seri, paralel, karma bağlantı, yay kesme. Strateji: önce eşdeğer k, sonra periyot.
3. **Etkin ivme:** Asansör, ivmeli araç, gezegen, sarkaçlı saat. Strateji: g_et tablosunu uygulamak; yay-kütleyi etkilenmez bırakmak.
4. **Kinematik:** v_max, a_max, ara konumda hız, iki konum arası süre. Strateji: çember izdüşümü ve açısal frekans.
5. **Enerji:** Toplam enerji, ara konumda kinetik enerji, Ek = Ep konumu. Strateji: ½kA² ile başlayıp çıkarma.
6. **Grafik ve deney:** x–t grafiğinden T ve A okuma, T²–L ve T²–m eğimleri, deney tasarımı. Strateji: doğrusallaştırma ve değişken kontrolü.
7. **Öncüllü kavram soruları:** Hız–ivme yön ilişkisi, periyodun bağlı olduğu nicelikler, BHH örnekleri.

AYT'de π = 3 verildiğinde 2π = 6 alınması işlemleri büyük ölçüde kolaylaştırır; seçeneklerde sıkça 0,2, 0,3, 0,6, 1,2 gibi değerler görürsünüz. Kök içindeki oranı (m/k ya da L/g) önce sadeleştirip tam kare yapmaya çalışın.

**Sınav ipucu:** Bir sarkaç ya da yay sorusunda verilen tüm bilgileri kullanmak zorunda değilsiniz. ÖSYM bazen kütle, genlik ya da g gibi periyodu etkilemeyen bilgileri bilerek verir; gereksiz bilgiyi fark etmek sorunun kendisidir.

:::dayanak Kaynak ve dayanak
MEB Ortaöğretim Fizik Dersi Öğretim Programı, 12. sınıf Basit Harmonik Hareket ünitesi (BHH'nin özellikleri, yay-kütle sistemi ve basit sarkaçta periyot) ve ÖSYM YKS Alan Yeterlilik Testi (AYT) Fizik kapsamı. Konu listesi ve soru dağılımı ikincil eğitim kaynaklarındaki güncel AYT Fizik konu listeleriyle karşılaştırılmıştır; resmî sitelere bu çalışma sırasında erişilemediğinden kazanım numarası verilmemiştir. Ay'daki yer çekimi ivmesinin Dünya'dakinin yaklaşık altıda biri olması yaygın kabul gören yaklaşık bir değerdir. Örnekler bu metin için özgün olarak yazılmıştır.
:::
