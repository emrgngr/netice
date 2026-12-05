:::bilgi Bu konuda neler öğreneceksiniz?
- Fizikte iş kavramı: W = F·x·cosθ; işin pozitif, negatif ve sıfır olduğu durumlar
- Kuvvet-yol grafiği ile iş hesabı; yay kuvveti (Hooke yasası) ve yayda yapılan iş
- Enerji kavramı; kinetik enerji ve momentumla ilişkisi
- Yer çekimi ve esneklik potansiyel enerjisi; referans düzeyi
- İş-enerji teoremi ve mekanik enerjinin korunumu; sürtünmeli sistemlerde enerji
- Güç: P = W / t ve P = F·v; watt, kilowattsaat, beygir gücü
- Verim; enerji dönüşümleri; yenilenebilir ve yenilenemez enerji kaynakları
:::

## 1. Fizikte İş

### Günlük dil ile fizik dilinin farkı

Günlük hayatta yorulduğumuz her etkinliğe "iş" deriz. Fizikte ise iş çok daha dar ve kesin bir anlam taşır: **Bir kuvvet, uygulandığı cismi kendi doğrultusunda yer değiştirdiğinde iş yapar.** Hareket etmeyen bir duvarı saatlerce itmek insanı yorar, ama duvar yer değiştirmediği için fiziksel anlamda iş yapılmaz. Yorgunluğun nedeni, kaslarımızın içinde kimyasal enerjinin ısıya dönüşmesidir.

### İşin bağıntısı

Sabit bir F kuvveti, cismin x kadar yer değiştirdiği doğrultuyla θ açısı yapıyorsa kuvvetin yaptığı iş:

**W = F·x·cosθ**

- W: iş, birimi **joule (J)**; 1 J = 1 N·m
- F: kuvvet (N); x: yer değiştirme (m); θ: kuvvet ile yer değiştirme arasındaki açı

Fiziksel yorum: Yalnızca kuvvetin **hareket doğrultusundaki bileşeni** (F·cosθ) iş yapar; dik bileşen iş yapmaz. 1 J, 1 N'luk kuvvetin cismi kendi doğrultusunda 1 m yer değiştirmesiyle yapılan iştir. İş **skaler** bir büyüklüktür, ama işareti vardır.

### İşin işareti

| Açı | cosθ | İş | Örnek |
|---|---|---|---|
| θ = 0° | 1 | Pozitif ve en büyük (F·x) | Arabayı hareket yönünde itmek |
| 0° < θ < 90° | Pozitif | Pozitif | Valizi eğik tutulan sapından çekmek |
| θ = 90° | 0 | Sıfır | Çantayı yatay yolda sabit yükseklikte taşımak |
| 90° < θ ≤ 180° | Negatif | Negatif | Kayan cisme etki eden sürtünme |

**Pozitif iş** cisme enerji aktarır; **negatif iş** cisimden enerji alır.

### İş yapılmayan durumlar

1. **Yer değiştirme yoksa:** Duvarı itmek, ağır bir yükü yerinde tutmak.
2. **Kuvvet yer değiştirmeye dikse:** Yatay yolda giden aracın ağırlığı ve yolun tepki kuvveti; çantayı yatay yolda sabit yükseklikte taşıyan kişinin düşey kuvveti; düzgün çembersel harekette merkezcil kuvvet (Ay'a Dünya'nın uyguladığı çekim kuvveti, çember çizen cismi tutan ipin gerilmesi).
3. **Kuvvet yoksa:** Sürtünmesiz ortamda sabit hızla kayan cisme hareket yönünde kuvvet etki etmez; hareket kendiliğinden sürer, iş yapılmaz.

### Birden fazla kuvvet: net iş

Cisme birden fazla kuvvet etki ediyorsa her kuvvetin işi ayrı ayrı hesaplanabilir. **Net iş**, bu işlerin cebirsel toplamına ya da net kuvvetin yaptığı işe eşittir: W_net = W₁ + W₂ + … = F_net·x.

:::ornek Örnek 1 — İşin sıfır olduğu durum
Aşağıdakilerin hangisinde belirtilen kuvvetin yaptığı iş **sıfırdır**?

A) Merdivenden yukarı çıkan bir kişinin ağırlığı
B) Yatay zeminde kayarak yavaşlayan bir kutuya etki eden sürtünme kuvveti
C) Yatay yolda hızlanan bir otomobilin ağırlığı
D) Bir yükü düşey olarak yukarı kaldıran halatın gerilme kuvveti
E) Serbest düşen bir elmanın ağırlığı
---
Ağırlık düşey, otomobilin yer değiştirmesi yataydır; aralarındaki açı 90° olduğundan W = 0'dır (C). A'da kişi yukarı çıkarken ağırlık aşağı yönlüdür; açı 180° olduğundan iş **negatiftir**. B'de sürtünme harekete zıttır; iş negatiftir. D'de gerilme ve hareket aynı yönlüdür; iş pozitiftir. E'de ağırlık ile düşme yönü aynıdır; iş pozitiftir. Bu soru, "iş sıfır" ile "iş negatif" ayrımını sınar. **Doğru cevap: C.**
:::

:::ornek Örnek 2 — Eğik kuvvet ve sürtünme
Yatay zeminde durmakta olan 10 kg kütleli bir sandık, yatayla yukarı doğru 37° açı yapan 50 N'luk kuvvetle 8 m çekiliyor. Sandık ile zemin arasındaki kinetik sürtünme katsayısı 0,2'dir. Sandığa yapılan net iş kaç J'dür? (g = 10 m/s², sin37° = 0,6, cos37° = 0,8)

A) 112
B) 160
C) 208
D) 320
E) 400
---
Adım 1 — Kuvvetin bileşenleri: Fx = 50 · 0,8 = 40 N; Fy = 50 · 0,6 = 30 N (yukarı).

Adım 2 — Tepki kuvveti: Kuvvetin düşey bileşeni sandığı yukarı çektiği için N = m·g − Fy = 100 − 30 = 70 N.

Adım 3 — Sürtünme: f = 0,2 · 70 = 14 N.

Adım 4 — İşler: W_F = 40 · 8 = 320 J; W_f = −14 · 8 = −112 J; ağırlık ve tepki kuvveti harekete dik olduğundan işleri sıfırdır.

Adım 5 — Net iş: 320 − 112 = 208 J.

Kontrol: Net kuvvet 40 − 14 = 26 N; 26 · 8 = 208 J ✓. B seçeneği N'yi m·g = 100 N alıp sürtünmeyi 20 N hesaplamaktan (320 − 160), E seçeneği cosθ'yı unutmaktan (50 · 8), D ise sürtünmeyi hesaba katmamaktan doğar. **Doğru cevap: C.**
:::

## 2. Kuvvet-Yol Grafiği ve Yay Kuvveti

### Grafikten iş

Kuvvet sabit değilse W = F·x doğrudan kullanılamaz. Bu durumda **kuvvet-yer değiştirme (F-x) grafiğinin altındaki alan, yapılan işi verir.** Yatay eksenin altında kalan alan negatif işe karşılık gelir.

### Hooke yasası ve yayda iş

Esnek bir yay, uzatıldığı ya da sıkıştırıldığı miktarla orantılı bir geri çağırıcı kuvvet uygular:

**F = k·x** (k: yay sabiti, N/m; x: uzama ya da sıkışma miktarı, m)

Bu kuvvet x ile doğrusal arttığından F-x grafiği orijinden geçen bir doğrudur ve altındaki alan bir üçgendir. Yayı serbest hâlinden x kadar germek için yapılan iş ve yayda depolanan enerji:

**W = ½·k·x²**

Yay x₁ uzamasından x₂ uzamasına getirilirse yapılan iş **½·k·(x₂² − x₁²)** olur; **½·k·(x₂ − x₁)²** değildir.

:::ornek Örnek 3 — Kuvvet-yol grafiği
Doğrusal bir yolda hareket eden cisme etki eden kuvvet, ilk 4 m boyunca 20 N'da sabit kalıyor; 4 m ile 8 m arasında ise düzgün olarak azalarak sıfır oluyor. Bu kuvvetin 0–8 m aralığında yaptığı iş kaç J'dür?

A) 40
B) 80
C) 100
D) 120
E) 160
---
Adım 1 — 0–4 m (dikdörtgen): 20 · 4 = 80 J.

Adım 2 — 4–8 m (üçgen): ½ · 4 · 20 = 40 J.

Adım 3 — Toplam: 80 + 40 = 120 J.

Kontrol: Grafik bir yamuktur; yamuk alanı = ((8 + 4) / 2) · 20 = 120 J ✓. E seçeneği kuvvetin tüm yol boyunca 20 N kaldığını varsaymaktan doğar. **Doğru cevap: D.**
:::

:::ornek Örnek 4 — Yayda iş
Yay sabiti 400 N/m olan bir yay, 0,1 m uzamış hâldeyken 0,3 m uzayıncaya kadar yavaşça geriliyor. Bu işlem için yapılması gereken iş kaç J'dür?

A) 8
B) 16
C) 18
D) 2
E) 32
---
Adım 1 — Son durumdaki enerji: ½ · 400 · (0,3)² = 200 · 0,09 = 18 J.

Adım 2 — İlk durumdaki enerji: ½ · 400 · (0,1)² = 200 · 0,01 = 2 J.

Adım 3 — Yapılan iş = enerji farkı: 18 − 2 = 16 J.

Kontrol: Grafikte 0,1 m ile 0,3 m arasındaki yamuk alanı: kuvvetler 40 N ve 120 N; ((40 + 120) / 2) · 0,2 = 80 · 0,2 = 16 J ✓. A seçeneği uzama farkının karesini alma (½ · 400 · 0,2² = 8 J) hatasıdır; C ve D tek bir durumun enerjisidir. **Doğru cevap: B.**
:::

## 3. Enerji ve Kinetik Enerji

### Enerji kavramı

**Enerji**, bir sistemin iş yapabilme kapasitesidir. Birimi işle aynıdır: **joule (J)**. Günlük hayatta ve farklı alanlarda başka enerji birimleri de kullanılır: kalori (1 cal ≈ 4,18 J), kilowattsaat (1 kWh = 3,6·10⁶ J), elektronvolt (1 eV ≈ 1,6·10⁻¹⁹ J). Enerjinin pek çok biçimi vardır: kinetik, potansiyel (yer çekimi, esneklik), ısı (iç enerji), kimyasal, elektrik, ışık, ses, nükleer. Yapılan iş, enerjinin bir biçimden başka bir biçime ya da bir cisimden başka bir cisme **aktarılması** demektir.

### Kinetik enerji

Hareket eden bir cismin hareketinden dolayı sahip olduğu enerjiye **kinetik enerji** denir:

**Ek = ½·m·v²**

- Kütleyle doğru orantılıdır: Kütle 2 kat → Ek 2 kat.
- **Hızın karesiyle** orantılıdır: Hız 2 kat → Ek 4 kat; hız 3 kat → Ek 9 kat.
- Her zaman pozitiftir ya da sıfırdır; skalerdir, yönü yoktur.

Kinetik enerji ile momentum (p = m·v) arasındaki ilişki sık sorulur: **Ek = p² / (2m)**. Momentumları eşit iki cisimden kütlesi küçük olanın kinetik enerjisi büyüktür.

:::ornek Örnek 5 — Kinetik enerji ve momentum oranları
X cisminin kütlesi m, hızı 2v; Y cisminin kütlesi 2m, hızı v'dir. Kinetik enerjilerin oranı Ek_X / Ek_Y ve momentumların büyüklüklerinin oranı p_X / p_Y sırasıyla nedir?

A) 2 ve 1
B) 1 ve 2
C) 4 ve 1
D) 2 ve 2
E) 1 ve 1
---
Adım 1 — Ek_X = ½ · m · (2v)² = 2mv²; Ek_Y = ½ · 2m · v² = mv². Oran = 2.

Adım 2 — p_X = m · 2v = 2mv; p_Y = 2m · v = 2mv. Oran = 1.

Kontrol: Ek = p²/(2m) ile: momentumlar eşitken kinetik enerji kütleyle ters orantılıdır; X'in kütlesi yarı olduğundan kinetik enerjisi 2 katıdır ✓. E seçeneği "kütle ve hız yer değiştirmiş, sonuç aynıdır" diye düşünen öğrencinin hatasıdır; kinetik enerjide hızın karesi kütleden daha etkilidir. **Doğru cevap: A.**
:::

## 4. İş-Enerji Teoremi

Bir cisme etki eden **net kuvvetin yaptığı iş, cismin kinetik enerjisindeki değişime eşittir:**

**W_net = ΔEk = ½·m·v_son² − ½·m·v_ilk²**

Fiziksel yorum: Net iş pozitifse cisim hızlanır, negatifse yavaşlar, sıfırsa hızının büyüklüğü değişmez. Bu teorem, ivmeyi ve süreyi hiç hesaplamadan hız ile yol arasında doğrudan bağlantı kurmayı sağlar. Frenleme mesafesinin hızın karesiyle orantılı olmasının nedeni de budur: f·x = ½·m·v² olduğundan x ∝ v².

:::ornek Örnek 6 — Frenleme (açık uçlu)
Kütlesi 1200 kg olan bir otomobil 20 m/s hızla giderken frene basılıyor ve otomobile 6000 N büyüklüğünde sabit frenleme kuvveti etki ediyor.

a) Otomobilin hızı 10 m/s'ye düşene kadar kaç metre yol alır?

b) Otomobil tamamen durana kadar toplam kaç metre yol alır?
---
a) Kinetik enerji değişimi: ΔEk = ½ · 1200 · (10² − 20²) = 600 · (100 − 400) = −180 000 J. Frenleme kuvvetinin işi −6000·x'tir. −6000·x = −180 000 → x = 30 m.

b) Durana kadar: ΔEk = 0 − ½ · 1200 · 400 = −240 000 J. x = 240 000 / 6000 = 40 m.

Kontrol (kinematikle): a = 6000 / 1200 = 5 m/s². v² = v₀² − 2·a·x → 100 = 400 − 10·x → x = 30 m ✓; 0 = 400 − 10·x → x = 40 m ✓.

Yorum: Hızın yarısını kaybetmek 30 m sürerken kalan yarısını kaybetmek yalnızca 10 m sürmüştür. Çünkü kinetik enerji hızın karesiyle orantılıdır: 20 m/s'den 10 m/s'ye inerken enerjinin dörtte üçü harcanır.
:::

## 5. Potansiyel Enerji

### Yer çekimi potansiyel enerjisi

Bir cismin konumundan dolayı depoladığı enerjiye **potansiyel enerji** denir. Yerden h yüksekliğindeki m kütleli cismin yer çekimi potansiyel enerjisi:

**Ep = m·g·h**

Burada h, **seçilen referans düzeyine** göre ölçülür. Referans düzeyi değiştirilirse Ep değeri değişir, ama iki nokta arasındaki **potansiyel enerji farkı** değişmez. Referansın altındaki bir cismin potansiyel enerjisi negatif olabilir.

Ağırlığa karşı yapılan iş **yoldan bağımsızdır**: 60 kg'lık bir kişi 3 m yüksekliğe ister dik merdivenle, ister uzun bir rampayla çıksın, yer çekimine karşı yaptığı iş m·g·h = 60 · 10 · 3 = 1800 J'dür. Yükseklik farkı belirleyicidir. Bu özelliğe sahip kuvvetlere **korunumlu kuvvet** denir; yer çekimi ve yay kuvveti korunumludur, sürtünme ise korunumlu değildir.

### Esneklik potansiyel enerjisi

Gerilmiş ya da sıkıştırılmış bir yayda depolanan enerji:

**Ep = ½·k·x²**

Okçunun gerdiği yay, kurmalı saatin yayı, trambolin ve araç amortisörleri esneklik potansiyel enerjisi depolar. Örneğin yay sabiti 200 N/m olan bir yaya 4 m/s hızla çarpan 0,5 kg'lık cisim (sürtünmesiz yüzeyde) yayı x kadar sıkıştırırsa, ½ · 0,5 · 4² = 4 J kinetik enerji tamamen yayda depolanır: ½ · 200 · x² = 4 → x² = 0,04 → x = 0,2 m.

## 6. Mekanik Enerjinin Korunumu

### İlke

Kinetik ve potansiyel enerjinin toplamına **mekanik enerji** denir: E_mek = Ek + Ep. Bir sistemde yalnızca korunumlu kuvvetler (yer çekimi, yay kuvveti) iş yapıyorsa, yani **sürtünme ve hava direnci yoksa**, mekanik enerji korunur:

**Ek₁ + Ep₁ = Ek₂ + Ep₂**

Bu ilke çok güçlüdür; çünkü yolun biçimi (rampa, eğri, sarkaç) ne olursa olsun yalnızca başlangıç ve bitiş noktalarının yükseklik ve hızlarına bakılır.

Önemli sonuçlar:

- h yüksekliğinden serbest bırakılan cismin yere çarpma hızı: m·g·h = ½·m·v² → **v = √(2·g·h)**. Kütle sadeleştiği için sonuç **kütleden bağımsızdır**.
- Düşen cisimde potansiyel enerji azalırken kinetik enerji aynı miktarda artar; yukarı atılan cisimde tersi olur.
- Sarkaçta en alt noktada kinetik enerji en büyük, uç noktalarda potansiyel enerji en büyüktür.

### Sürtünmeli sistemler ve enerjinin korunumu

Sürtünme varsa mekanik enerjinin bir kısmı **ısıya (iç enerjiye)** dönüşür; mekanik enerji azalır. Ancak **toplam enerji korunur**: Enerji yoktan var edilemez, vardan yok edilemez; yalnızca biçim değiştirir. Hesapta şu bağıntı kullanılır:

**E_mek,ilk − E_mek,son = sürtünmenin harcadığı enerji = f·x** (sabit sürtünme kuvveti için)

:::ornek Örnek 7 — Sürtünmesiz rampa
Sürtünmesiz bir rampanın yerden 5 m yükseklikteki A noktasından 2 kg kütleli bir cisim serbest bırakılıyor. Cisim önce yer seviyesindeki B noktasından, ardından yerden 3,2 m yükseklikteki C noktasından geçiyor. Cismin C noktasındaki hızı kaç m/s'dir? (g = 10 m/s²)

A) 4
B) 6
C) 8
D) 10
E) 12
---
Adım 1 — A'daki mekanik enerji: Ep = 2 · 10 · 5 = 100 J; Ek = 0. Toplam 100 J.

Adım 2 — C'deki potansiyel enerji: 2 · 10 · 3,2 = 64 J.

Adım 3 — C'deki kinetik enerji: 100 − 64 = 36 J → ½ · 2 · v² = 36 → v² = 36 → v = 6 m/s.

Kontrol: Kütleden bağımsız formülle: v = √(2 · g · Δh) = √(2 · 10 · 1,8) = √36 = 6 m/s ✓. B noktasındaki hız √(2 · 10 · 5) = 10 m/s'dir (D seçeneği bu ara değerdir). C seçeneği (8 m/s), cismin 3,2 m düştüğünü sanmaktan doğar; oysa 3,2 m C'nin yerden yüksekliğidir, inilen yükseklik 5 − 3,2 = 1,8 m'dir. **Doğru cevap: B.**
:::

:::ornek Örnek 8 — Sürtünmeli rampa ve yatay yol
2 kg kütleli bir cisim, yerden 5 m yükseklikteki bir rampanın tepesinden serbest bırakılıyor ve rampanın dibine 8 m/s hızla ulaşıyor. Cisim daha sonra yatay ve pürüzlü bir yolda 8 N büyüklüğündeki sabit sürtünme kuvveti etkisiyle yavaşlayarak duruyor. Rampada ısıya dönüşen enerji ve cismin yatay yolda aldığı yol sırasıyla nedir? (g = 10 m/s²)

A) 36 J ve 8 m
B) 36 J ve 12,5 m
C) 64 J ve 8 m
D) 36 J ve 4,5 m
E) 100 J ve 12,5 m
---
Adım 1 — Başlangıç mekanik enerjisi: 2 · 10 · 5 = 100 J.

Adım 2 — Rampanın dibindeki kinetik enerji: ½ · 2 · 8² = 64 J.

Adım 3 — Rampada ısıya dönüşen enerji: 100 − 64 = 36 J.

Adım 4 — Yatay yolda 64 J'lük kinetik enerjinin tamamı sürtünmeyle harcanır: 8 · x = 64 → x = 8 m.

Kontrol: Toplam ısı 36 + 64 = 100 J, başlangıç enerjisine eşittir; enerji korunmuştur ✓. B seçeneği yatay yolda 100 J'ün harcandığını sanmaktan doğar; rampada kaybedilen enerji yatay yola taşınamaz. **Doğru cevap: A.**
:::

:::ornek Örnek 9 — Enerjilerin oranı
Hava direncinin önemsiz olduğu bir ortamda 20 m yükseklikten serbest bırakılan bir cismin kinetik enerjisinin, yere göre potansiyel enerjisinin 3 katı olduğu an cisim yerden kaç metre yüksekliktedir?

A) 4
B) 5
C) 6,67
D) 10
E) 15
---
Adım 1 — Toplam mekanik enerji: E = m · g · 20.

Adım 2 — h yüksekliğinde: Ep = m·g·h; Ek = E − Ep = m·g·(20 − h).

Adım 3 — Koşul Ek = 3·Ep: m·g·(20 − h) = 3·m·g·h → 20 − h = 3h → h = 5 m.

Kontrol: h = 5 m'de Ep = 5mg, Ek = 15mg; oran 3 ✓. Pratik kural: Ek = n·Ep ise h = H / (n + 1). E seçeneği (15 m) oranı ters kurmaktan, D seçeneği (10 m) Ek = Ep durumunu cevap sanmaktan doğar. **Doğru cevap: B.**
:::

## 7. Güç

### Tanım

**Güç**, birim zamanda yapılan iş ya da aktarılan enerjidir. İşin ne kadar **hızlı** yapıldığının ölçüsüdür:

**P = W / t**

Birimi **watt (W)**'tır: 1 W = 1 J/s. Daha büyük birimler: 1 kW = 1000 W, 1 MW = 10⁶ W. Araç motorlarında kullanılan beygir gücü yaklaşık 746 W'tır (metrik beygir gücü ise yaklaşık 735 W).

Aynı yüke aynı yükseklikte iş yapan iki vinçten işi daha kısa sürede bitiren **daha güçlüdür**; yapılan iş ise ikisinde de aynıdır.

### Güç ve hız

Sabit F kuvveti cismi kendi doğrultusunda sabit v hızıyla hareket ettiriyorsa:

**P = F·v**

Bu bağıntı, motor gücü sabitken aracın hızı arttıkça çekiş kuvvetinin azaldığını gösterir. Araç, çekiş kuvvetinin direnç kuvvetlerine eşit olduğu hızda artık hızlanamaz; bu hız aracın o koşullardaki **en büyük hızıdır**.

### Kilowattsaat: bir enerji birimi

Elektrik faturalarında kullanılan **kilowattsaat (kWh)** bir güç değil, **enerji** birimidir: 1 kW gücündeki bir cihazın 1 saatte harcadığı enerjidir.

1 kWh = 1000 W · 3600 s = **3,6·10⁶ J**

Örnek: 2000 W gücündeki bir fırın günde 1,5 saat çalıştırılırsa 30 günde 2 kW · 1,5 h · 30 = 90 kWh enerji harcar; bu, 90 · 3,6·10⁶ = 3,24·10⁸ J'e eşittir.

:::ornek Örnek 10 — Motor gücü ve en büyük hız (açık uçlu)
Kütlesi 1000 kg olan bir aracın motoru tekerleklere sürekli 30 kW güç aktarmaktadır. Araca hareket boyunca toplam 1200 N'luk sabit direnç kuvveti (sürtünme ve hava direnci) etki ettiği kabul ediliyor.

a) Araç yatay yolda en fazla hangi hıza ulaşabilir?

b) Aracın hızı 10 m/s iken ivmesi kaç m/s²'dir?
---
a) En büyük hızda araç artık hızlanmaz; çekiş kuvveti direnç kuvvetine eşittir: F = 1200 N. P = F·v → v = 30 000 / 1200 = 25 m/s.

b) 10 m/s hızda çekiş kuvveti F = P / v = 30 000 / 10 = 3000 N'dur. Net kuvvet 3000 − 1200 = 1800 N; ivme a = 1800 / 1000 = 1,8 m/s².

Kontrol ve yorum: Hız arttıkça çekiş kuvveti azalır (10 m/s'de 3000 N, 25 m/s'de 1200 N); dolayısıyla güç sabit olsa bile ivme giderek küçülür ve araç 25 m/s'yi aşamaz. Bu, araçların kalkışta hızlı, yüksek hızda ise yavaş hızlanmasının fiziksel açıklamasıdır.
:::

## 8. Verim

Hiçbir gerçek makine kendisine verilen enerjinin tamamını istenen işe dönüştüremez; bir kısmı sürtünme, ısınma, ses ve titreşim yoluyla **istenmeyen** biçimlere dönüşür. **Verim**, yararlı enerjinin harcanan (alınan) toplam enerjiye oranıdır:

**Verim = (yararlı iş veya enerji / harcanan toplam enerji) · 100**

Güç cinsinden de yazılabilir: Verim = (yararlı güç / harcanan güç) · 100.

- Verim birimsizdir ve gerçek makinelerde her zaman **%100'den küçüktür**.
- Kayıp enerji yok olmaz; çoğunlukla ısıya dönüşür (enerjinin korunumu).
- Akkor ampuller elektrik enerjisinin büyük kısmını ısıya dönüştürdüğü için ışık üretmede verimsizdir; LED lambalar aynı aydınlatmayı çok daha az enerjiyle sağlar. Enerji tasarrufu büyük ölçüde verimi artırmak demektir.

:::ornek Örnek 11 — Güç ve verim
Bir yük asansörünün motoru, 800 kg kütleli yükü sabit hızla 15 m yükseğe 30 s'de çıkarıyor. Motorun verimi %80 ise motorun elektrik şebekesinden çektiği güç kaç W'tır? (g = 10 m/s²)

A) 3200
B) 4000
C) 5000
D) 6000
E) 120 000
---
Adım 1 — Yararlı iş: Yük sabit hızla çıktığından kinetik enerjisi değişmez; iş potansiyel enerji artışına eşittir: W = 800 · 10 · 15 = 120 000 J.

Adım 2 — Yararlı güç: P = 120 000 / 30 = 4000 W.

Adım 3 — Harcanan güç: Verim = yararlı / harcanan → 0,8 = 4000 / P_harcanan → P_harcanan = 5000 W.

Kontrol: 5000 W'ın %80'i 4000 W eder ✓; aradaki 1000 W ısı ve sürtünme kaybıdır. B seçeneği yararlı güçtür (soru şebekeden çekilen gücü soruyor); A seçeneği verimle bölmek yerine çarpmaktan (4000 · 0,8); E ise işi güç sanmaktan doğar. **Doğru cevap: C.**
:::

## 9. Enerji Dönüşümleri ve Enerji Kaynakları

### Dönüşüm örnekleri

| Sistem | Enerji dönüşümü |
|---|---|
| Hidroelektrik santral | Suyun potansiyel enerjisi → kinetik enerji → (türbin, jeneratör) elektrik |
| Termik santral | Yakıtın kimyasal enerjisi → ısı → buharın kinetik enerjisi → elektrik |
| Nükleer santral | Nükleer enerji → ısı → buharın kinetik enerjisi → elektrik |
| Rüzgâr türbini | Rüzgârın kinetik enerjisi → elektrik |
| Güneş paneli (fotovoltaik) | Işık enerjisi → elektrik |
| Pil | Kimyasal enerji → elektrik |
| Elektrik motoru | Elektrik → kinetik (mekanik) enerji |
| Fotosentez | Işık enerjisi → kimyasal enerji |

### Yenilenebilir ve yenilenemez kaynaklar

**Yenilenebilir** kaynaklar, insan ömrü ölçeğinde kendini yenileyen ve tükenmeyen kaynaklardır: güneş, rüzgâr, hidroelektrik (akarsu), jeotermal, biyokütle, dalga ve gel-git enerjisi. **Yenilenemez** kaynaklar ise oluşumu milyonlarca yıl süren ve kullanıldıkça tükenen kaynaklardır: kömür, petrol, doğal gaz (fosil yakıtlar) ve uranyum gibi nükleer yakıtlar.

| Kaynak türü | Avantajlar | Dezavantajlar |
|---|---|---|
| Fosil yakıtlar | Depolanabilir, sürekli üretim, yerleşik altyapı | Tükenir; sera gazı ve hava kirliliği |
| Nükleer | Az yakıtla çok enerji; sera gazı salımı düşük | Radyoaktif atık, kaza riski, yüksek kuruluş maliyeti |
| Güneş, rüzgâr | Temiz ve tükenmez; işletme maliyeti düşük | Hava koşullarına bağlı, kesintili; depolama gerekir |
| Hidroelektrik | Temiz, depolanabilir (baraj), hızlı devreye girer | Ekosistemi ve yerleşimi etkiler; yağışa bağlı |
| Jeotermal | Sürekli üretim; ısıtmada doğrudan kullanılabilir | Yalnızca uygun bölgelerde; bazı gaz salımları |

:::ornek Örnek 12 — Enerji dönüşümleri
Aşağıdaki eşleştirmelerden hangisi **yanlıştır**?

A) Hidroelektrik santral — potansiyel → kinetik → elektrik enerjisi
B) Güneş paneli — ışık → elektrik enerjisi
C) Rüzgâr türbini — kinetik → elektrik enerjisi
D) Termik santral — kimyasal → ısı → kinetik → elektrik enerjisi
E) Nükleer santral — kimyasal → elektrik enerjisi
---
Nükleer santralde enerji, atom çekirdeklerinin bölünmesiyle (fisyon) açığa çıkan **nükleer enerjiden** elde edilir; bu enerji önce ısıya dönüşür, ısı suyu buharlaştırır, buhar türbini döndürür ve jeneratör elektrik üretir. "Kimyasal enerji" ifadesi termik santrallerdeki yakıt yanmasına aittir. Diğer eşleştirmeler doğrudur. **Doğru cevap: E.**
:::

:::dikkat Sık yapılan hata: Güç ve enerji birimleri
**kWh bir güç birimi değil, enerji birimidir** (güç · zaman). Watt ise güç birimidir. "Bir ısıtıcı 2 kWh güçtedir" ifadesi yanlıştır; doğrusu "2 kW gücündeki ısıtıcı 1 saatte 2 kWh enerji harcar" olmalıdır. Benzer biçimde "beygir gücü" bir güç birimidir, kuvvet birimi değildir.
:::

:::dikkat Sık yapılan hata: Yorgunluk ve iş
Ağır bir çantayı yerinde tutmak ya da yatay yolda sabit yükseklikte taşımak kişiyi yorar, ama çantanın ağırlığına karşı **fiziksel iş yapılmaz**. Yorgunluk kasların içindeki enerji dönüşümlerinden kaynaklanır. Sorularda "kişi iş yapar mı?" diye değil, "**şu kuvvet** iş yapar mı?" diye düşünün: Kuvvet ile yer değiştirme arasındaki açıya bakın.
:::

:::dikkat Sık yapılan hata: Kinetik enerjide oranlar
Kinetik enerji hızla değil, **hızın karesiyle** orantılıdır. Hızı %10 artan bir aracın kinetik enerjisi yaklaşık %21 artar (1,1² = 1,21). Hızı yarıya inen bir cismin kinetik enerjisi dörtte birine iner; yani enerjinin dörtte üçünü kaybetmiştir.
:::

## 10. Özet Tablo

| Kavram | Bağıntı | Birim |
|---|---|---|
| İş | W = F·x·cosθ (F-x grafiğinde alan) | J = N·m |
| Yayda iş / esneklik enerjisi | ½·k·x² | J |
| Kinetik enerji | Ek = ½·m·v² = p²/(2m) | J |
| Yer çekimi potansiyel enerjisi | Ep = m·g·h | J |
| İş-enerji teoremi | W_net = ΔEk | J |
| Mekanik enerjinin korunumu | Ek + Ep = sabit (sürtünmesiz) | J |
| Düşme hızı | v = √(2·g·h) | m/s |
| Sürtünme kaybı | E_ilk − E_son = f·x | J |
| Güç | P = W/t = F·v | W = J/s |
| Elektrik enerjisi | E = P·t; 1 kWh = 3,6·10⁶ J | kWh, J |
| Verim | (yararlı / harcanan) · 100 | % |

:::akilda Akılda kalsın
- **İş = kuvvet · kuvvet yönündeki yol.** Dik kuvvet iş yapmaz; zıt kuvvet negatif iş yapar.
- Grafikte iş **alandır**; yayda iş **½kx²**'dir ve fark alınırken kareler çıkarılır.
- **Net iş = kinetik enerji değişimi.** Hız yarıya inerse enerjinin dörtte üçü gider.
- Sürtünme yoksa **mekanik enerji korunur**; sürtünme varsa kayıp **ısıdır**, toplam enerji yine korunur.
- **Güç hızdır:** Aynı işi kısa sürede yapan daha güçlüdür. P = F·v.
- **kWh enerjidir**, watt güçtür.
:::

## 11. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık karşılaşılan soru tipleri

1. **İş yapılır mı?** Günlük hayat durumlarında belirtilen kuvvetin iş yapıp yapmadığı, yapıyorsa işaretinin ne olduğu sorulur. Kuvvet ile yer değiştirme arasındaki açıyı belirleyin.
2. **Eğik kuvvet ve sürtünme:** Eğik kuvvetin dik bileşeni tepki kuvvetini, dolayısıyla sürtünmeyi değiştirir. Bu adımı atlamak en yaygın hatadır.
3. **Grafik soruları:** F-x grafiğinde alan iştir; Ek-v grafiği parabol, Ek-v² grafiği doğrudur.
4. **Oran soruları:** Kütle ve hız değiştiğinde kinetik enerji, potansiyel enerji ya da güç oranları sorulur. Formülü yazıp oranları yerine koyun.
5. **Enerjinin korunumu:** Rampa, sarkaç, yay ve atış sorularında başlangıç ve bitiş noktalarının enerjilerini eşitleyin; yolun şekli önemsizdir.
6. **Sürtünmeli sistemler:** Kayıp enerji = f·x; enerji tablosu kurun (ilk, son, ısı).
7. **Güç ve verim:** Yararlı güç mü, harcanan güç mü sorulduğunu dikkatle okuyun.
8. **Enerji kaynakları ve dönüşümler:** Santrallerdeki dönüşüm sırası ve kaynakların yenilenebilir olup olmadığı.

### Çözüm stratejileri

- **Önce enerjiyi deneyin:** Hız ile yükseklik ya da hız ile yol arasında ilişki soruluyorsa, süre gerekmiyorsa enerji yöntemi kinematik denklemlerden çok daha hızlıdır.
- **Her sayısal sonucu ikinci bir yolla doğrulayın:** Örneğin iş-enerji teoremiyle bulduğunuz yolu v² = v₀² − 2·a·x ile kontrol edin.
- **Birimlere dikkat edin:** kW ile W, saat ile saniye, kWh ile J dönüşümleri seçeneklerde çeldirici olarak sık kullanılır.
- **"Sabit hızla" ifadesini yakalayın:** Sabit hızla kaldırılan yükte kinetik enerji değişmez; yapılan iş tamamen potansiyel enerjiye gider ve net kuvvet sıfırdır.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Fizik Dersi Öğretim Programı'nın 9. sınıf "Enerji" ünitesi (iş, güç, enerji, enerjinin korunumu, verim, enerji kaynakları) ve 11. sınıf "Kuvvet ve Hareket" ünitesindeki iş-enerji ilişkisi kazanımları ile YKS (TYT ve AYT Fizik) kapsamı esas alınarak, alandaki genel kabul görmüş bilgiler doğrultusunda özgün olarak hazırlanmıştır. Hesaplarda g = 10 m/s² alınmıştır; birim dönüşümlerindeki kalori ve beygir gücü değerleri yaklaşık değerlerdir.
:::
