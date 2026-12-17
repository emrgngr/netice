:::bilgi Bu konuda neler öğreneceksiniz?
- İş kavramını, değişken kuvvetin işini kuvvet-yol grafiğinden bulmayı ve iş-enerji teoremini
- Yer çekimi ve esneklik potansiyel enerjisini; mekanik enerjinin korunumu koşullarını
- Sürtünmeli ve dirençli sistemlerde enerji muhasebesi yapmayı
- İtme ve çizgisel momentum kavramlarını; kuvvet-zaman ve momentum-zaman grafiklerinin yorumunu
- Momentumun korunumunu patlama, geri tepme ve kayık problemlerinde uygulamayı
- Esnek, esnek olmayan ve tamamen esnek olmayan çarpışmaları; iki boyutlu çarpışmaları ve kütle merkezinin hareketini
:::

Enerji ve momentum, mekaniğin iki büyük korunum yasasıdır. Newton yasalarıyla kuvvetleri adım adım izlemek çoğu zaman zahmetlidir; korunum yasaları ise hareketin başı ile sonu arasında doğrudan köprü kurar. Enerji skaler, momentum vektöreldir; bu fark, hangi yasanın hangi durumda kullanılacağını belirler. AYT Fizikte bu konudan gelen sorular genellikle **iki aşamalıdır**: bir aşamada momentum, diğerinde enerji korunur. Başarının anahtarı, her aşamada neyin korunduğunu doğru belirlemektir. Aksi belirtilmedikçe g = 10 m/s² alınacaktır.

## 1. İş ve İş-Enerji Teoremi

Bir kuvvet, etki ettiği cismi kendi doğrultusunda yer değiştirdiğinde **iş** yapar:

W = F·d·cosθ

Burada θ, kuvvet ile yer değiştirme arasındaki açıdır. İş skaler bir büyüklüktür ve birimi joule'dür (J = N·m).

- θ = 0° ise iş en büyük ve pozitiftir.
- θ = 90° ise iş sıfırdır: normal kuvvet yatay harekette, yükü yatay taşırken uygulanan düşey kuvvet iş yapmaz.
- θ = 180° ise iş negatiftir: sürtünme kuvveti hareket yönüne zıt olduğundan negatif iş yapar.

**Değişken kuvvetin işi:** Kuvvet yol boyunca değişiyorsa iş, kuvvet-yol grafiğinin altındaki alandır. Eksenin altındaki alan negatif iştir.

**İş-enerji teoremi:** Bir cisme etki eden net kuvvetin yaptığı iş, cismin kinetik enerjisindeki değişime eşittir:

W(net) = ΔEk = ½mv² − ½mv₀²

Bu teorem, kuvvetin zamanla nasıl değiştiğini bilmeden hız hesaplamayı sağlar.

:::ornek Örnek 1 — Net iş
Yatay zeminde 5 kg kütleli bir sandık, yatayla 37° açı yapan 50 N'luk kuvvetle 10 m çekiliyor. Sandığa etki eden sürtünme kuvveti 10 N olduğuna göre sandığa yapılan net iş kaç J'dür? (sin37° = 0,6; cos37° = 0,8)

A) 100
B) 300
C) 400
D) 500
E) 600
---
Çekme kuvvetinin işi: 50·10·cos37° = 400 J. Sürtünmenin işi: −10·10 = −100 J. Ağırlık ve normal kuvvet harekete dik olduğundan iş yapmaz. Net iş 400 − 100 = 300 J.

500 J, açıyı ihmal etmektir; 400 J yalnız çekme kuvvetinin işidir. Net iş, sandığın kinetik enerjisindeki artışa eşittir. **Doğru cevap: B.**
:::

:::ornek Örnek 2 — Kuvvet-yol grafiğinden hız
Sürtünmesiz yatay düzlemde durgun hâldeki 2 kg kütleli bir cisme hareket doğrultusunda uygulanan kuvvet, ilk 2 m'de 10 N'da sabit kalıyor; 2 m ile 6 m arasında 10 N'dan −10 N'a düzgün olarak değişiyor. Cismin 6 m'nin sonundaki hızı kaç m/s'dir?

A) √10
B) 2√5
C) 2√10
D) 6
E) 0
---
İlk bölümün alanı 10·2 = 20 J. İkinci bölümde kuvvet 4 m'nin tam ortasında (4 m'de) sıfırdan geçer; pozitif üçgen ½·2·10 = 10 J, negatif üçgen −10 J'dür; toplam 0. Net iş 20 J'dür: ½·2·v² = 20 → v = √20 = 2√5 m/s.

2√10 m/s, negatif alanı pozitif saymaktır (40 J). Alanlar işaretleriyle toplanmalıdır. **Doğru cevap: B.**
:::

**Sınav ipucu:** İş sorusunda önce kuvvet ile hareket arasındaki açıyı belirleyin: dik kuvvetleri hemen eleyin, zıt yönlü kuvvetleri eksi işaretle yazın.

## 2. Potansiyel Enerji: Yer Çekimi ve Esneklik

**Yer çekimi potansiyel enerjisi:** Ep = m·g·h. h, seçilen referans seviyeye göre yüksekliktir; referans seviye keyfidir, ancak enerji **değişimi** referanstan bağımsızdır. Cisim yükseldiğinde yer çekimi negatif iş yapar ve potansiyel enerji artar.

**Esneklik potansiyel enerjisi:** Yay sabiti k olan bir yay, denge konumundan x kadar uzatıldığında ya da sıkıştırıldığında:

F(yay) = k·x ve Ep = ½·k·x²

Yay kuvveti uzamayla doğrusal, enerji ise karesel artar. Yay kuvveti-uzama grafiği orijinden geçen bir doğrudur; eğimi yay sabitini, altındaki üçgenin alanı depolanan enerjiyi verir. Uzama iki katına çıkarsa kuvvet iki, enerji dört katına çıkar.

:::ornek Örnek 3 — Yaydan rampaya
Yay sabiti 800 N/m olan bir yay 0,1 m sıkıştırılarak önüne 0,2 kg kütleli bir bilye konuyor. Yay serbest bırakıldığında bilye sürtünmesiz yatay yolda ilerleyip sürtünmesiz bir rampaya çıkıyor. Bilye rampada en fazla kaç metre yükselir?

A) 0,5
B) 1
C) 2
D) 4
E) 8
---
Yaydaki enerji ½·800·0,01 = 4 J. Bu enerji önce kinetik, sonra potansiyel enerjiye dönüşür: 0,2·10·h = 4 → h = 2 m.

4 m, ½ katsayısını unutup kx² = 8 J almaktan doğar. Yatay yolun uzunluğu sürtünme olmadığı için sonucu etkilemez. **Doğru cevap: C.**
:::

**Sınav ipucu:** Yay sorularında kuvvet (kx) ile enerjiyi (½kx²) karıştırmayın; oran sorularında "doğrusal mı, karesel mi?" diye sorun.

## 3. Mekanik Enerjinin Korunumu

Kinetik ve potansiyel enerjinin toplamına **mekanik enerji** denir. Bir sistemde yalnız **korunumlu kuvvetler** (yer çekimi, yay kuvveti) iş yapıyorsa mekanik enerji korunur:

Ek₁ + Ep₁ = Ek₂ + Ep₂

Normal kuvvet ve ip gerilmesi gibi harekete dik kuvvetler iş yapmadığı için korunumu bozmaz. Bu nedenle sürtünmesiz eğik düzlem, sarkaç ve sürtünmesiz eğri yollar korunum sorularıdır.

### Önemli sonuçlar

- Bir yükseklikten atılan cismin çarpma sürati v = √(v₀² + 2gh) ile bulunur ve **atış açısından bağımsızdır**.
- Sürtünmesiz yolda hız yalnız yükseklik farkına bağlıdır; yolun biçimine bağlı değildir.
- Sarkaçta düşeyle θ açısından bırakılan cismin en alt noktaya göre yüksekliği L(1 − cosθ)'dır.
- Serbest düşmede kinetik enerji **düşme yüksekliğiyle** doğrusal, **zamanla** karesel artar.

:::ornek Örnek 4 — Lunapark treni
Sürtünmesiz bir rayda 20 m yükseklikteki bir noktadan 5 m/s hızla geçen bir vagon, 5 m yükseklikteki bir noktadan geçerken hızı kaç m/s olur?

A) 5√13
B) 10√3
C) 20
D) 15
E) 5√5
---
Enerji korunumu: ½v₀² + g·h₁ = ½v² + g·h₂ → v² = 25 + 2·10·(20 − 5) = 25 + 300 = 325 → v = 5√13 m/s (yaklaşık 18 m/s).

10√3 m/s (√300), ilk hızı ihmal etmektir. 20 m/s gibi hızları toplayan sonuçlar ise enerjinin skaler olduğunu ve karelerle çalışıldığını unutmaktır. Kütle hesapta sadeleşir. **Doğru cevap: A.**
:::

:::ornek Örnek 5 — Enerji grafikleri (öncüllü)
Hava direncinin önemsiz olduğu ortamda serbest bırakılan bir cisim için

I. Kinetik enerjisi, düşme yüksekliğiyle doğrusal olarak artar.
II. Kinetik enerjisi, zamanla doğrusal olarak artar.
III. Kinetik ve potansiyel enerjilerinin toplamı sabittir.

yargılarından hangileri doğrudur?

A) Yalnız I
B) Yalnız III
C) I ve II
D) I ve III
E) I, II ve III
---
Ek = mg·(düşme yüksekliği) olduğundan doğrusal ilişki vardır, I doğrudur. Zaman cinsinden Ek = ½m(gt)² = ½mg²t², karesel ilişkidir; II yanlıştır. Hava direnci yoksa mekanik enerji korunur, III doğrudur. Grafik sorularında yatay eksenin yükseklik mi zaman mı olduğu dikkatle okunmalıdır. **Doğru cevap: D.**
:::

**Sınav ipucu:** Korunum sorusunda iki nokta seçin, her birinde Ek ve Ep'yi yazın ve eşitleyin; ara noktalarda ne olduğu sürtünme yoksa önemsizdir.

## 4. Sürtünmeli Sistemlerde Enerji

Sürtünme ya da hava direnci varsa mekanik enerji azalır. Kaybolan mekanik enerji, sürtünmeye karşı yapılan iş kadardır ve ısıya dönüşür:

E(ilk) = E(son) + f·d

Toplam enerji (ısı dâhil) yine korunur; korunmayan yalnız **mekanik** enerjidir. Enerji muhasebesinde her bölge ayrı ele alınır: pürüzlü bölgeden geçen cisim her geçişinde f·d kadar enerji kaybeder.

:::ornek Örnek 6 — Durma yolu
Yatay pürüzlü zeminde 10 m/s hızla kaymaya başlayan 4 kg kütleli bir kutu ile zemin arasındaki kinetik sürtünme katsayısı 0,25'tir. Kutu duruncaya kadar kaç metre yol alır?

A) 5
B) 10
C) 20
D) 40
E) 50
---
Kinetik enerji ½·4·100 = 200 J. Sürtünme 0,25·40 = 10 N. Durma yolu 200/10 = 20 m.

Kütle sonuçta sadeleşir: d = v²/(2μg) = 100/5 = 20 m. Bu bağıntı, aynı yüzeyde aynı hızla kayan ağır ve hafif kutuların aynı yolda duracağını gösterir. 40 m, ½ katsayısını unutmaktır. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata: Toplam enerji ile mekanik enerjiyi karıştırmak
"Sürtünmeli ortamda enerji korunmaz" ifadesi eksiktir. Toplam enerji her zaman korunur; sürtünmeli ortamda korunmayan yalnızca mekanik enerjidir. Kaybolan mekanik enerji ısı olarak sistemde ya da çevrede kalır. Öncüllü sorularda bu ayrım sık sınanır.
:::

**Sınav ipucu:** Sürtünmeli enerji sorularında denklemi "başlangıç enerjisi = son enerji + kayıp" biçiminde yazın; kayıp terimini unutmamak için onu en başta ayrı bir satıra not edin.

## 5. İtme ve Çizgisel Momentum

**Çizgisel momentum** bir cismin kütlesi ile hızının çarpımıdır: p = m·v. Vektöreldir ve yönü hızın yönüdür; birimi kg·m/s'dir.

**İtme**, bir kuvvetin etki süresiyle çarpımıdır: I = F·Δt. Vektöreldir; birimi N·s'dir ve kg·m/s'ye eşdeğerdir.

**İtme-momentum teoremi:** Bir cisme uygulanan net itme, momentumundaki değişime eşittir:

F(net)·Δt = Δp = m·v₂ − m·v₁

Bu, Newton'un ikinci yasasının genel biçimidir: F(net) = Δp/Δt.

### Grafik yorumları

| Grafik | Eğim | Alan |
|---|---|---|
| Kuvvet-zaman | — | İtme (Δp) |
| Momentum-zaman | Net kuvvet | — |
| Kuvvet-yol | — | İş (ΔEk) |

### Yön değişimi

Momentum vektörel olduğundan geri sekmelerde işaret çok önemlidir. Duvara v hızıyla çarpıp aynı süratle geri dönen cismin momentum değişimi 2mv'dir; durması hâlindeki değişimin iki katı. Eğik çarpmada yalnız duvara dik bileşen değişir.

:::ornek Örnek 7 — Kuvvet-zaman grafiğinden hız
Sürtünmesiz yatay düzlemde 2 m/s hızla hareket eden 3 kg kütleli cisme hareket yönünde bir kuvvet uygulanıyor. Kuvvet 0–0,1 s'de 0'dan 100 N'a düzgün artıyor, 0,1–0,3 s'de 100 N'da sabit kalıyor, 0,3–0,4 s'de düzgün olarak sıfıra iniyor. Cismin son hızı kaç m/s'dir?

A) 10
B) 12
C) 14
D) 8
E) 15
---
Alan (itme): ½·0,1·100 + 0,2·100 + ½·0,1·100 = 5 + 20 + 5 = 30 N·s. Δv = 30/3 = 10 m/s. Son hız 2 + 10 = 12 m/s.

10 m/s, ilk hızı eklemeyi unutmaktır; 15 m/s civarındaki bir sonuç ise trapezin tamamını dikdörtgen sayıp (0,4·100 = 40 N·s) Δv ≈ 13,3 m/s bulmaktan doğar. **Doğru cevap: B.**
:::

:::ornek Örnek 8 — Dizleri bükerek inme
Kütlesi 60 kg olan bir atlet 5 m yükseklikten atlıyor ve yere değdikten sonra dizlerini bükerek 0,5 s içinde duruyor. Yerin atlete uyguladığı ortalama kuvvet kaç N'dur? (Hava direnci önemsizdir.)

A) 600
B) 1200
C) 1800
D) 6000
E) 12 000
---
Yere çarpma hızı √(2·10·5) = 10 m/s. Momentum değişimi 60·10 = 600 kg·m/s. Net kuvvet 600/0,5 = 1200 N (yukarı). Yer kuvveti N − 600 = 1200 → N = 1800 N.

1200 N net kuvvettir; yer kuvveti ağırlığı da dengelemelidir. Atlet dizlerini bükmeden 0,05 s'de dursaydı net kuvvet 12 000 N olurdu; temas süresini uzatmak kuvveti büyük ölçüde azaltır. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata: Geri sekmede işareti unutmak
10 m/s ile çarpıp 6 m/s ile geri dönen topun hız değişimi 4 m/s değil 16 m/s'dir. Momentum değişimi hesaplanırken bir yön pozitif seçilmeli ve geri dönüş hızı eksi işaretle yazılmalıdır. Seçeneklerde süratlerin farkı neredeyse her zaman çeldirici olarak yer alır.
:::

**Sınav ipucu:** Darbe sorusunda "ortalama kuvvet" isteniyorsa ağırlığın ihmal edilip edilmediğine bakın; "yerin uyguladığı kuvvet" ifadesi ağırlığın da eklenmesi gerektiğini gösterir.

## 6. Momentumun Korunumu: Patlama, Geri Tepme ve Kayık

Bir sisteme etki eden **dış kuvvetlerin bileşkesi sıfırsa** sistemin toplam momentumu korunur:

Σp(önce) = Σp(sonra)

İç kuvvetler (çarpışma kuvvetleri, patlama kuvvetleri, yay kuvveti) Newton'un üçüncü yasası gereği çiftler hâlinde ve zıt yönlü olduğundan toplam momentumu değiştirmez. Çarpışma ve patlama gibi çok kısa süreli olaylarda dış kuvvetlerin (ağırlık, sürtünme) etkisi ihmal edilebilir; momentum olayın hemen öncesi ve hemen sonrası arasında korunur.

### Patlama ve geri tepme

Durgun bir sistem iki parçaya ayrılırsa parçaların momentumları eşit büyüklükte ve zıt yönlüdür: m₁v₁ = m₂v₂. Hızlar kütlelerle ters orantılıdır; kinetik enerjiler de (Ek = p²/2m) kütlelerle ters orantılıdır. Tüfek-mermi, roket ve buz üzerinde birbirini iten patenciler bu türdendir.

### Kayık problemi

Durgun kayıkta yürüyen kişi için kütle merkezi yer değiştirmez: m·x(kişi) = M·x(kayık) ve iki yer değiştirmenin toplamı kayığa göre yürünen yola eşittir.

:::ornek Örnek 9 — Patlamada açığa çıkan enerji
Sürtünmesiz yatay düzlemde durgun hâldeki 3 kg kütleli bir cisim iç patlamayla iki parçaya ayrılıyor. 1 kg'lık parça 12 m/s hızla hareket ettiğine göre patlamada parçalara aktarılan toplam kinetik enerji kaç J'dür?

A) 36
B) 72
C) 108
D) 144
E) 216
---
Momentum: 1·12 = 2·v → v = 6 m/s (zıt yönde). Kinetik enerjiler: ½·1·144 = 72 J ve ½·2·36 = 36 J. Toplam 108 J.

72 J yalnız hafif parçanın enerjisidir. Enerji oranı 72 : 36 = 2 : 1, kütle oranının (1 : 2) tersidir; patlamada hafif parça daha fazla enerji alır. **Doğru cevap: C.**
:::

**Sınav ipucu:** Patlama sorusunda ilk satıra "başlangıç momentumu = ?" yazın. Sıfırsa parçaların momentumları zıt ve eşittir; sıfır değilse (hareketli cisim patlıyorsa) toplam momentum eski değerini korur.

## 7. Çarpışmalar

Her çarpışmada (dış kuvvet yoksa) momentum korunur. Kinetik enerjinin durumuna göre çarpışmalar üçe ayrılır:

| Tür | Momentum | Kinetik enerji |
|---|---|---|
| Esnek | Korunur | Korunur |
| Esnek olmayan | Korunur | Azalır |
| Tamamen esnek olmayan (yapışma) | Korunur | En fazla azalır |

### Merkezî esnek çarpışma (durgun hedef)

m₁ kütleli cisim v hızıyla durgun m₂'ye esnek çarparsa:

- v₁' = (m₁ − m₂)·v/(m₁ + m₂)
- v₂' = 2m₁·v/(m₁ + m₂)

Özel durumlar: m₁ = m₂ ise hızlar değiş tokuş edilir; m₁ < m₂ ise gelen cisim geri döner; m₁ ≫ m₂ ise hedef yaklaşık 2v ile fırlar.

### Tamamen esnek olmayan çarpışma

Cisimler yapışır ve ortak hız v = (m₁v₁ + m₂v₂)/(m₁ + m₂) olur. Kaybolan kinetik enerji ısıya, sese ve kalıcı şekil değişimine gider.

:::ornek Örnek 10 — Yapışmalı çarpışmada enerji kaybı
Sürtünmesiz yatay düzlemde 8 m/s hızla giden 1 kg kütleli cisim, durgun hâldeki 3 kg kütleli cisme çarpıp yapışıyor. Çarpışmada ilk kinetik enerjinin yüzde kaçı kaybolur?

A) 25
B) 50
C) 67
D) 75
E) 100
---
Ortak hız 8/4 = 2 m/s. Önceki Ek = ½·1·64 = 32 J, sonraki ½·4·4 = 8 J. Kayıp 24 J, oranı 24/32 = %75.

Genel sonuç: durgun hedefe yapışmada kalan oran m₁/(m₁ + m₂) = 1/4'tür; kayıp m₂/(m₁ + m₂) = 3/4'tür. Yüzde 25 kalan enerjinin oranıdır. **Doğru cevap: D.**
:::

:::ornek Örnek 11 — Esnek çarpışma
Sürtünmesiz yatay düzlemde 4 m/s hızla giden 3 kg kütleli K cismi, durgun hâldeki 1 kg kütleli L cismine merkezî ve esnek olarak çarpıyor. Çarpışmadan sonra K ve L'nin hızları sırasıyla kaç m/s olur?

A) 3 ve 3
B) 2 ve 6
C) 1 ve 9
D) 0 ve 12
E) 2 ve 4
---
v(K)' = (3 − 1)·4/4 = 2 m/s; v(L)' = 2·3·4/4 = 6 m/s. Kontrol: momentum 3·2 + 1·6 = 12 ✓ (önce 12); enerji ½·3·4 + ½·1·36 = 6 + 18 = 24 J ✓ (önce ½·3·16 = 24 J).

3 ve 3, yapışmalı çarpışmanın ortak hızıdır; 0 ve 12 ise hız değiş tokuşunu eşit olmayan kütlelere uygulamaktır, bu durumda enerji korunmaz (72 J). **Doğru cevap: B.**
:::

:::ornek Örnek 12 — İki aşamalı problem: rampa, çarpışma, yay
1 kg kütleli bir bilye 0,8 m yükseklikten sürtünmesiz bir rampadan kayarak yatay düzleme iniyor ve orada durgun duran 3 kg kütleli bir bloğa çarpıp yapışıyor. Ortak cisim, yay sabiti 400 N/m olan bir yayı sıkıştırıyor. Yay en fazla kaç metre sıkışır?

A) 0,05
B) 0,1
C) 0,2
D) 0,4
E) 0,8
---
1. aşama (rampa, enerji): v = √(2·10·0,8) = 4 m/s.
2. aşama (yapışma, momentum): 1·4 = 4·V → V = 1 m/s.
3. aşama (yay, enerji): ½·4·1² = ½·400·x² → x² = 0,01 → x = 0,1 m.

0,2 m, çarpışmada enerjinin korunduğunu varsayıp bilyenin 8 J'lük enerjisini doğrudan yaya aktarmaktır. Yapışma aşamasında enerji korunmaz; yalnız momentum korunur. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata: Momentum korunuyor diye enerjiyi de korunmuş saymak
Çarpışma anlarında yalnız momentum güvenle korunur; kinetik enerji ancak çarpışma esnekse korunur. Balistik sarkaç ve "yapışarak birlikte hareket eder" ifadeli sorularda çarpışma aşamasına enerji korunumu uygulamak, en yaygın ve en pahalı hatadır.
:::

**Sınav ipucu:** Çarpışma sorusunun kökünde "yapışır", "birlikte hareket eder" ifadesi varsa kinetik enerji kaybı vardır; "esnek" ifadesi yoksa enerjiyi korunmuş saymayın.

## 8. İki Boyutta Momentum ve Kütle Merkezi

Momentum vektörel olduğundan iki boyutlu olaylarda **her bileşen ayrı ayrı korunur**:

Σpx(önce) = Σpx(sonra) ve Σpy(önce) = Σpy(sonra)

Dik doğrultularda gelen iki cisim yapışırsa ortak momentum, iki momentumun vektörel toplamıdır. Durgun cismin üç parçaya ayrılmasında herhangi bir parçanın momentumu, diğer ikisinin momentumlarının bileşkesine eşit ve zıt yönlüdür.

**Kütle merkezi:** Sistemin kütle merkezinin hızı v(km) = Σp/Σm'dir. Dış kuvvet yoksa toplam momentum sabit olduğundan kütle merkezinin hızı da sabittir; çarpışma ya da patlama bunu değiştirmez. Havada patlayan bir merminin parçalarının kütle merkezi, patlama olmasaydı merminin izleyeceği parabolik yörüngeyi izlemeye devam eder.

:::ornek Örnek 13 — İki boyutlu patlama
Sürtünmesiz yatay düzlemde doğuya 4 m/s hızla giden 4 kg kütleli bir cisim, iki eşit parçaya ayrılıyor. Parçalardan biri kuzeye 6 m/s hızla hareket ettiğine göre diğer parçanın hızının büyüklüğü kaç m/s'dir?

A) 6
B) 8
C) 10
D) 12
E) 14
---
Önce: px = 4·4 = 16 kg·m/s, py = 0. Birinci parça: px = 0, py = 2·6 = 12. İkinci parça: px = 16, py = −12. Momentum büyüklüğü √(256 + 144) = 20 kg·m/s; hız 20/2 = 10 m/s (güneydoğu yönünde).

8 m/s, yalnız doğu bileşenini almaktır. Kuzeye giden parçanın düşey momentumunu dengelemek için diğer parçanın güney bileşeni olmalıdır. **Doğru cevap: C.**
:::

**Sınav ipucu:** İki boyutlu momentum sorularında küçük bir tablo yapın: her cisim için px ve py sütunları. Tablo, vektörel toplama hatalarını neredeyse sıfıra indirir.

## 9. Özet Tablo

| Kavram | Bağıntı |
|---|---|
| İş | W = F·d·cosθ; F-x grafiğinin alanı |
| İş-enerji teoremi | W(net) = ΔEk |
| Kinetik enerji | Ek = ½mv² = p²/2m |
| Yer çekimi potansiyel enerjisi | Ep = mgh |
| Esneklik potansiyel enerjisi | Ep = ½kx² |
| Mekanik enerji korunumu | Ek + Ep = sabit (sürtünmesiz) |
| Sürtünmeli enerji | E(ilk) = E(son) + f·d |
| Momentum | p = mv |
| İtme-momentum | F·Δt = Δp; F-t grafiğinin alanı |
| Momentum korunumu | Σp(önce) = Σp(sonra) |
| Esnek (durgun hedef) | v₂' = 2m₁v/(m₁ + m₂) |
| Yapışma | v = Σp/Σm |
| Kütle merkezi hızı | v(km) = Σp/Σm |

:::akilda Akılda kalsın
Enerji skaler, momentum vektöreldir. Mekanik enerji yalnız korunumlu kuvvetler iş yaptığında korunur; momentum ise dış kuvvet yoksa **her çarpışmada** korunur. Kinetik enerji yalnız esnek çarpışmalarda korunur. Kuvvet-yol alanı iştir, kuvvet-zaman alanı itmedir. Geri sekmede momentum değişimi süratlerin toplamıyla hesaplanır. Çok aşamalı problemlerde her aşamada neyin korunduğunu ayrı ayrı belirleyin.
:::

**Sınav ipucu:** Tablodaki "alan" ve "eğim" satırlarını birbirine karıştırmamak için şunu hatırlayın: yolla çarpan kuvvet enerjiyi, zamanla çarpan kuvvet momentumu değiştirir.

## 10. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık karşılaşılan soru tipleri

1. **Grafikten iş ya da itme:** Kuvvet-yol grafiğinden hız, kuvvet-zaman grafiğinden momentum değişimi; işaretli alanlar.
2. **Yay soruları:** Yaydan fırlatma, yaya düşen cisim, sürtünmeli bölge ve yay birleşimi.
3. **Enerji muhasebesi:** Sürtünmeli rampa, hava dirençli atış, ısıya dönüşen enerji.
4. **Darbe soruları:** Ortalama kuvvet, geri sekme, güvenlik uygulamaları (hava yastığı, kask).
5. **Patlama ve geri tepme:** Hız ve enerji oranları, iki ve üç parçalı patlamalar.
6. **Çarpışma türü yorumu:** Esnek ve esnek olmayan çarpışmalarda neyin korunduğu; enerji kaybı yüzdesi.
7. **İki aşamalı problemler:** Balistik sarkaç; rampa + çarpışma + yay; tepe noktasında patlayan mermi.
8. **Oran soruları:** Ek = p²/2m bağıntısıyla eşit momentum ya da eşit enerji karşılaştırmaları; durma yolu ve durma süresi.

### Strateji önerileri

- **Aşamalara bölün:** Her aşamanın başına "enerji mi, momentum mu?" sorusunun cevabını yazın.
- **Yön seçin:** Momentum sorularında bir yönü pozitif kabul edip her hızı işaretiyle yazın.
- **Kontrol edin:** Çarpışma sonrası kinetik enerji, çarpışma öncesinden büyük çıkamaz (patlama hariç). Bu basit kontrol birçok yanlış seçeneği eler.
- **Kısa yolları bilin:** Eşit kütle esnek çarpışmada hız değişimi; durgun hedefe yapışmada kalan enerji oranı m₁/(m₁ + m₂).
- **Birimleri dönüştürün:** Gram ve santimetre ile verilen değerleri işlemden önce kilogram ve metreye çevirin.

### Çalışma önerisi

Önce iş-enerji teoremi ve enerji korunumunu Newton yasaları ve atışlar konusuyla birlikte tekrar edin; ardından itme ve momentum bölümüne geçin. Son olarak karma problemleri (balistik sarkaç, rampa-çarpışma-yay) çözerek aşama ayırma becerisini geliştirin. Çembersel hareket ve basit harmonik hareket konularında da enerji korunumu sık kullanılacağından bu konuyu sağlam bitirmek, sonraki konuları hızlandırır.

**Sınav ipucu:** AYT'de bu konudan gelen sorularda işlem çoğu zaman kısadır; zorluk, doğru korunum yasasını seçmektedir. Soruyu okuduktan sonra on saniyenizi "neyin korunduğu" kararına ayırmak, en sık yapılan hatayı önler.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Fizik Dersi Öğretim Programı'nın kuvvet ve hareket ünitesindeki enerji ve hareket (iş-enerji teoremi, mekanik enerjinin korunumu, esneklik potansiyel enerjisi) ile itme ve çizgisel momentum (momentumun korunumu, çarpışmalar) kazanımları (ağırlıkla 11. sınıf; iş ve enerjinin temel kavramları 9. sınıfta) ve ÖSYM YKS AYT Fizik testinin kapsamı esas alınarak hazırlanmıştır. Esnek çarpışma hız formülleri ve kütle merkezi hızı, kazanımları tamamlayıcı bilgi olarak verilmiştir. Türkiye Yüzyılı Maarif Modeli ile yenilenen programda ünite adları ve sınıf dağılımı değişebileceğinden güncel öğretim programı ve ÖSYM kılavuzu izlenmelidir. Örnek soruların tamamı özgündür; sayısal sonuçlar ayrıca hesaplanarak denetlenmiştir.
:::
