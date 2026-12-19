:::bilgi Bu konuda neler öğreneceksiniz?
- Sabit ve değişken kuvvetin işini, iş-enerji teoremini ve gücü
- Korunumlu ve korunumsuz kuvvet ayrımını, potansiyel enerji ile kuvvet arasındaki F = −dU/dx bağıntısını
- Potansiyel enerji eğrilerinden denge noktası, kararlılık ve dönüm noktası okumayı
- Mekanik enerjinin korunumunu ve sürtünme gibi korunumsuz kuvvetlerin etkisini
- İtme-momentum teoremini, kuvvet-zaman grafiklerini ve momentum korunumunu
- Esnek, esnek olmayan ve yapışmalı çarpışmaları; sekme katsayısını; iki boyutlu çarpışmaları
- Kütle merkezini, kütle merkezinin hareketini ve değişken kütleli sistemleri (roket)
- Enerji ve momentum öğretiminde kavram yanılgılarını ve etkili öğretim tekniklerini
:::

Enerji ve momentum, mekaniği Newton yasalarından daha güçlü kılan iki korunum ilkesidir. Kuvvetin her anını bilmeden, yalnız başlangıç ve son durumları karşılaştırarak sonuca ulaşmayı sağlarlar. ÖABT Fizik ve Fen Bilimleri testlerinde bu konudan gelen sorular çoğu zaman iki ilkenin birlikte kullanılmasını ister: balistik sarkaç, yaylı çarpışma ya da düşey çember gibi. Temel kinematik ve Newton yasaları ayrı konuda işlenmiştir; dönme hareketindeki enerji ve açısal momentum ise dönme dinamiği konusundadır. Aksi belirtilmedikçe g = 10 m/s² alınacaktır.

## 1. İş ve İş-Enerji Teoremi

Bir kuvvetin bir cisim üzerinde yaptığı **iş**, kuvvetin yer değiştirme doğrultusundaki bileşeni ile yer değiştirmenin çarpımıdır. Sabit kuvvet için:

W = F·d = F·d·cosθ

İş skaler bir büyüklüktür ve birimi joule'dür (1 J = 1 N·m). θ < 90° ise iş pozitif (kuvvet cisme enerji aktarır), θ > 90° ise negatif (kuvvet cisimden enerji çeker), θ = 90° ise sıfırdır. Bu nedenle düzgün çembersel harekette merkezcil kuvvet, yatay yolda giden araca etki eden normal kuvvet ve ağırlık iş yapmaz. Kuvvet ve yer değiştirme bileşenlerle verilmişse iş skaler çarpımla bulunur: W = FxΔx + FyΔy + FzΔz.

### Değişken kuvvetin işi

Kuvvet konuma göre değişiyorsa iş, küçük yer değiştirmelerdeki işlerin toplamıdır:

W = ∫F(x) dx

Geometrik olarak bu, **kuvvet-konum (F–x) grafiğinin altında kalan işaretli alandır**. Yay kuvveti bunun en tanıdık örneğidir: Hooke yasasına göre yayın uyguladığı kuvvet F = −kx'tir. Yayı doğal uzunluğundan x kadar germek ya da sıkıştırmak için dış kuvvetin yapması gereken iş, F–x grafiğindeki üçgenin alanı olan ½kx²'dir.

:::ornek Örnek 1 — F–x grafiğinden iş
Durgun hâldeki 2 kg kütleli bir cisme, hareket doğrultusunda bir kuvvet etki ediyor. Kuvvet x = 0 ile x = 2 m arasında sabit 10 N, x = 2 m ile x = 6 m arasında ise 10 N'dan sıfıra doğrusal olarak azalıyor. Kuvvetin 0–6 m aralığında yaptığı iş kaç J'dür?

A) 20
B) 30
C) 40
D) 60
E) 80
---
İş, F–x grafiğinin altındaki alandır. İlk bölüm dikdörtgen: 10·2 = 20 J. İkinci bölüm üçgen: ½·4·10 = 20 J. Toplam W = 40 J. Sürtünme yoksa bu iş kinetik enerjiye dönüşür: ½·2·v² = 40 ⇒ v ≈ 6,3 m/s.

60 J, ikinci bölümü dikdörtgen gibi (10·4) hesaplamak; 20 J ise yalnız ilk bölümü almaktır. Kuvvet azalsa da pozitif kaldığı sürece cisim hızlanmaya devam eder. **Doğru cevap: C.**
:::

### İş-enerji teoremi

Newton'un ikinci yasasının yol boyunca integrali alındığında **iş-enerji teoremi** elde edilir:

W_net = ΔK = ½mv² − ½mv₀²

Net kuvvetin (ya da tüm kuvvetlerin işlerinin toplamının) yaptığı iş, kinetik enerji değişimine eşittir. Teorem, kuvvet sabit olmasa da geçerlidir; bu yüzden kinematik denklemlerin kullanılamadığı pek çok problemde kısa yoldur. Problemde **yol** veriliyor ya da soruluyorsa iş-enerji teoremi, **süre** veriliyor ya da soruluyorsa itme-momentum teoremi düşünülmelidir.

:::ornek Örnek 2 — Durma mesafesi
1500 kg kütleli bir otomobil yatay yolda 20 m/s süratle giderken tekerlekleri kilitlenecek biçimde fren yapıyor. Lastik ile yol arasındaki kinetik sürtünme katsayısı 0,8 olduğuna göre otomobil kaç metrede durur?

A) 12,5
B) 20
C) 25
D) 40
E) 50
---
Sürtünme kuvvetinin işi kinetik enerjiyi sıfırlar: μmg·d = ½mv² ⇒ d = v²/(2μg) = 400/(2·0,8·10) = 25 m. Kütlenin sadeleştiğine dikkat edin: aynı yolda aynı lastiklerle ağır ve hafif araç aynı mesafede durur.

50 m, ½ çarpanını unutmaktır. Durma mesafesinin hızın karesiyle orantılı olması önemlidir: hız iki katına çıkarsa mesafe dört katına çıkar. **Doğru cevap: C.**
:::

### Güç

**Güç**, iş yapma hızıdır. Ortalama güç P = W/Δt, anlık güç ise P = dW/dt = F·v'dir. Birimi watt'tır (1 W = 1 J/s). Sabit süratle giden bir taşıtta motorun itici kuvveti direnç kuvvetlerine eşit olduğundan P = F_direnç·v yazılır. Verim η = P_çıkış/P_giriş tanımıyla motorun harcadığı gücün ne kadarının işe dönüştüğünü gösterir.

Sabit güçle hızlanan bir araçta F = P/v olduğundan hız arttıkça itici kuvvet azalır; ivme sabit değildir. Böyle bir soruda v = at kullanılamaz, P·t = ΔK yazılır.

:::ornek Örnek 3 — Asansör motoru
800 kg kütleli dolu bir asansör kabini 2 m/s sabit süratle yukarı çıkarılıyor. Motorun verimi %80 olduğuna göre motorun şebekeden çektiği güç kaç kW'tır? (Sürtünme ihmal.)

A) 12,8
B) 16
C) 20
D) 25
E) 32
---
Sabit süratte halat gerilmesi ağırlığa eşittir: T = mg = 8000 N. Kabine aktarılan (çıkış) güç P = T·v = 8000·2 = 16 000 W = 16 kW. Verim %80 olduğundan giriş gücü 16/0,8 = 20 kW'tır.

16 kW çıkış gücüdür; 12,8 kW ise verimi ters yönde (çarparak) uygulamaktır. Giriş gücü her zaman çıkış gücünden büyüktür. **Doğru cevap: C.**
:::

**Sınav ipucu:** "Sabit süratle" ifadesi görüldüğünde net iş sıfırdır ve motorun ya da kişinin işi diğer kuvvetlerin işinin negatifine eşittir; güç sorularında önce kuvvet dengesini, sonra P = F·v'yi yazın.

## 2. Korunumlu Kuvvetler ve Potansiyel Enerji

Bir kuvvetin iki nokta arasında yaptığı iş izlenen yoldan bağımsızsa, kuvvet **korunumludur**. Eşdeğer tanım: korunumlu kuvvetin kapalı bir yol boyunca yaptığı iş sıfırdır. Yer çekimi, ideal yay kuvveti, Coulomb (elektrostatik) kuvveti ve Newton'un evrensel kütle çekim kuvveti korunumludur. Kinetik sürtünme, hava direnci ve viskoz kuvvetler ise **korunumsuzdur**: harekete zıt yönlü olduklarından kapalı yolda da negatif iş yaparlar ve işleri yol uzadıkça büyür.

Yalnız korunumlu kuvvetler için bir **potansiyel enerji** fonksiyonu tanımlanabilir. Tanım gereği korunumlu kuvvetin işi potansiyel enerjideki azalmaya eşittir:

W_korunumlu = −ΔU

Sık kullanılan potansiyel enerjiler:

- Yer yüzeyine yakın yerçekimi: U = mgh (h, seçilen referans düzeyine göre yükseklik)
- İdeal yay: U = ½kx² (x, doğal uzunluktan sapma)
- Evrensel kütle çekimi: U = −GMm/r (sonsuzda sıfır)

Potansiyel enerjinin sıfır noktası keyfîdir; fiziksel olan yalnız potansiyel enerji farklarıdır. Bu yüzden mgh'deki h'yi zeminden, masadan ya da tavandan ölçmek sonucu değiştirmez.

### Kuvvet ile potansiyel enerji arasındaki ilişki

Bir boyutta korunumlu kuvvet, potansiyel enerjinin türevinin negatifidir:

F(x) = −dU/dx

Üç boyutta bu F = −∇U biçimini alır. Yay için U = ½kx² ⇒ F = −kx; yerçekimi için U = mgy ⇒ F = −mg (aşağı). Eksi işaret, kuvvetin daima potansiyel enerjinin **azaldığı** yönü gösterdiğini anlatır: top tepeden aşağı yuvarlanır.

:::ornek Örnek 4 — Potansiyel fonksiyonundan denge
Bir parçacığın potansiyel enerjisi U(x) = 4x² − x⁴ (SI) bağıntısıyla veriliyor. Aşağıdakilerden hangisi doğrudur?

A) Parçacığın tek denge noktası x = 0'dır.
B) x = 0 kararlı, x = ±√2 m kararsız denge noktalarıdır.
C) x = 0 kararsız, x = ±√2 m kararlı denge noktalarıdır.
D) Üç denge noktası da kararlıdır.
E) x = ±2 m denge noktalarıdır.
---
Denge noktalarında dU/dx = 8x − 4x³ = 4x(2 − x²) = 0 ⇒ x = 0 veya x = ±√2 m. İkinci türev d²U/dx² = 8 − 12x²'dir: x = 0'da +8 (yerel minimum, kararlı), x = ±√2'de 8 − 24 = −16 (yerel maksimum, kararsız).

x = ±2 m'de U = 0'dır ama kuvvet sıfır değildir; potansiyelin sıfır olduğu yer ile kuvvetin sıfır olduğu yer karıştırılmamalıdır. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata
"Potansiyel enerji sıfırsa kuvvet de sıfırdır" düşüncesi yanlıştır. Kuvveti potansiyelin değeri değil eğimi belirler. Aynı biçimde "Hız sıfırsa ivme de sıfırdır" yargısı da yanlıştır: potansiyel enerji eğrisinin dönüm noktalarında hız sıfırdır ama eğim, dolayısıyla kuvvet sıfırdan farklıdır ve parçacığı geri döndürür.
:::

**Sınav ipucu:** Bir kuvvetin korunumlu olup olmadığı sorulduğunda "yalnız konuma mı bağlı, yoksa hıza ya da yola mı bağlı?" diye sorun; hıza bağlı direnç kuvvetleri ve sürtünme her zaman korunumsuzdur.

## 3. Mekanik Enerjinin Korunumu

Kinetik ve potansiyel enerjinin toplamına **mekanik enerji** denir: E = K + U. Yalnız korunumlu kuvvetler iş yapıyorsa iş-enerji teoremi ile W_k = −ΔU birleşir ve ΔK + ΔU = 0 olur; mekanik enerji korunur:

K₁ + U₁ = K₂ + U₂

Korunumsuz kuvvetler de iş yapıyorsa genel bağıntı şudur:

W_korunumsuz = ΔK + ΔU = ΔE_mekanik

Kinetik sürtünmenin işi negatiftir ve mekanik enerjideki azalma, temas yüzeylerinde açığa çıkan iç (ısıl) enerjiye eşittir: ΔE_iç = f_k·d. Böylece toplam enerji (mekanik + iç + diğer biçimler) her zaman korunur; "mekanik enerji kayboldu" demek, enerjinin başka bir biçime dönüştüğünü söylemektir.

### Yay ve eğik düzlem birleşik problemleri

Yaylı sistemlerde iki tuzak vardır: (1) sıkışma sırasında cismin ek olarak alçalması (mg·x terimi) ve (2) x'in mutlaka metre cinsinden alınması. Ayrıca en büyük sıkışma, cismin anlık durduğu noktadır; denge konumu (mg = kx) ile karıştırılmamalıdır.

:::ornek Örnek 5 — Eğik düzlemde yay
Yatayla 30° açı yapan sürtünmesiz bir eğik düzlemin alt ucunda yay sabiti 100 N/m olan bir yay vardır. 0,5 kg kütleli bir blok, yayın serbest ucunun 0,3 m yukarısından (düzlem boyunca) durgun hâlde bırakılıyor. Yay en çok kaç cm sıkışır?

A) 5
B) 10
C) 12,2
D) 15
E) 30
---
Blok düzlem boyunca toplam (0,3 + x) kadar kayar; düşey alçalması (0,3 + x)·sin30°'dir. Enerji korunumu: mg·sin30°·(0,3 + x) = ½kx² ⇒ 2,5·(0,3 + x) = 50x² ⇒ 50x² − 2,5x − 0,75 = 0. Kökler x = [2,5 + √(6,25 + 150)]/100 = (2,5 + 12,5)/100 = 0,15 m. Yay 15 cm sıkışır.

12,2 cm, sıkışma sırasındaki ek alçalmayı ihmal edip 2,5·0,3 = 50x² çözmektir. Denge konumu ise mg·sin30°/k = 2,5 cm'dir; blok bunun ötesine geçer. **Doğru cevap: D.**
:::

### Düşey çember ve sarkaç

Sürtünmesiz düşey çemberde (ilmekte) cismin tepeden rayla temasını koruyarak geçmesi için tepedeki merkezcil ivme en az g olmalıdır: v²_tepe ≥ gR. Enerji korunumu bu koşulu h ≥ 2,5R başlangıç yüksekliğine çevirir. İpe bağlı cisimde de aynı koşul geçerlidir (ip gevşememeli); çubuğa bağlı cisimde ise çubuk itme de uygulayabildiğinden tepedeki hızın sıfırdan büyük olması yeterlidir. Yataydan bırakılan basit sarkaçta en alttaki ip gerilmesi T = mg + mv²/L = mg + 2mg = 3mg'dir.

**Sınav ipucu:** Enerji korunumunu yazarken önce "hangi kuvvetler iş yapıyor?" diye listeleyin; normal kuvvet ve ip gerilmesi (hareket doğrultusuna dik olduklarında) iş yapmaz, sürtünme varsa denkleme −f·d ekleyin.

## 4. Potansiyel Enerji Eğrileri

Bir boyutta hareket eden ve yalnız korunumlu kuvvet etkisindeki bir parçacığın hareketi, U(x) grafiği ile toplam enerji E'yi gösteren yatay çizgiden okunabilir:

- K = E − U(x) ≥ 0 olmalıdır; parçacık yalnız **U(x) ≤ E** olan bölgelerde bulunabilir (izinli bölge).
- E = U(x) olan noktalar **dönüm noktalarıdır**: hız sıfırdır, parçacık geri döner.
- Eğrinin eğimi kuvveti verir: F = −dU/dx. Eğim pozitifse kuvvet −x yönündedir.
- dU/dx = 0 olan noktalar **denge noktalarıdır**. U'nun minimumu kararlı (küçük sapmada geri çağıran kuvvet), maksimumu kararsız (küçük sapmada uzaklaştıran kuvvet), düz bölgesi nötr dengedir.
- İki dönüm noktası arasında hapsolmuş parçacık salınım yapar; kararlı dengenin çevresindeki küçük salınımlar yaklaşık basit harmoniktir ve etkin yay sabiti k_et = d²U/dx²'dir.

:::ornek Örnek 6 — Grafik yorumu
Bir potansiyel enerji eğrisinde x = 1 m'de U = 2 J olan bir çukur, x = 3 m'de U = 8 J olan bir tepe ve x > 4 m'de U = 5 J olan düz bir bölge vardır; x < 1 m'de ise eğri sürekli yükselerek x = 0'da 10 J'e çıkar. Toplam enerjisi 6 J olan bir parçacık x = 1 m'den +x yönünde harekete başlıyor. Parçacık için aşağıdakilerden hangisi doğrudur?

A) x = 3 m'deki tepeyi aşar ve düz bölgede 1 J kinetik enerjiyle gider.
B) x = 1 m'de kinetik enerjisi 6 J'dür.
C) Tepeye ulaşmadan, U = 6 J olan noktada geri döner ve çukur çevresinde salınır.
D) x = 1 m'de kuvvet en büyüktür.
E) Düz bölgeye tünelleme olmadan ulaşır ve orada durur.
---
Tepede U = 8 J > E = 6 J olduğundan parçacık tepeyi aşamaz; 1 < x < 3 arasında U = 6 J olan dönüm noktasında durup geri döner ve çukurun iki yanındaki dönüm noktaları arasında salınır. x = 1 m'de kinetik enerjisi 6 − 2 = 4 J'dür, kuvvet ise sıfırdır (çukurun dibi, eğim sıfır).

Kuantum mekaniğinde tünelleme olasılığı vardır; ama klasik mekanikte engel aşılamaz. **Doğru cevap: C.**
:::

**Sınav ipucu:** U(x) grafiği sorularında E çizgisini grafiğin üzerine zihninizde çizin; çizginin altında kalan aralıklar izinli bölgeyi, kesişim noktaları dönüm noktalarını verir. Kuvvet için eğimin işaretine bakın, değerine değil.

## 5. İtme ve Doğrusal Momentum

Bir cismin **doğrusal momentumu** p = mv'dir; vektördür ve birimi kg·m/s'dir. Newton ikinci yasasını aslında momentumla yazmıştır:

F_net = dp/dt

Bu biçim, kütlesi değişen sistemler (roket, kum dökülen vagon) için de geçerlidir. Her iki taraf zamana göre integre edildiğinde **itme-momentum teoremi** elde edilir:

J = ∫F dt = F_ort·Δt = Δp

**İtme** J, kuvvet-zaman grafiğinin altındaki alandır; birimi N·s'dir ve kg·m/s'ye eşittir. Aynı momentum değişimi daha uzun sürede gerçekleştirilirse ortalama kuvvet küçülür. Hava yastıkları, kask içindeki köpük, atlarken dizleri bükmek ve paraşütçünün yuvarlanarak inmesi bu ilkeyle açıklanır.

:::ornek Örnek 7 — Hava yastığı
Bir kazada 70 kg kütleli yolcunun sürati 15 m/s'den sıfıra iniyor. Hava yastığı durma süresini 0,15 s'ye çıkardığına göre yolcuya etki eden ortalama kuvvet kaç N'dur?

A) 700
B) 1050
C) 7000
D) 10 500
E) 70 000
---
∣Δp∣ = m·v = 70·15 = 1050 kg·m/s. Ortalama kuvvet F = Δp/Δt = 1050/0,15 = 7000 N'dur. Aynı yolcu sert bir yüzeye çarpıp 0,015 s'de dursaydı kuvvet 70 000 N olurdu.

1050, momentum değişiminin kendisidir; birimi N değil N·s'dir. Hava yastığı momentum değişimini azaltmaz, yalnızca süreyi uzatarak kuvveti küçültür. **Doğru cevap: C.**
:::

Momentum ile kinetik enerji arasında K = p²/(2m) ve p = √(2mK) bağıntıları vardır. Eşit momentumlu iki cisimden hafif olanın kinetik enerjisi daha büyüktür; eşit kinetik enerjili iki cisimden ağır olanın momentumu daha büyüktür. Bir cisme yön değiştiren bir itme uygulanırken momentumun vektör olduğu unutulmamalıdır: duvardan aynı süratle seken topun momentum değişimi sıfır değil 2mv⊥'dir.

### Momentumun korunumu

Bir sisteme etki eden dış kuvvetlerin toplamı sıfırsa sistemin toplam momentumu korunur:

Σpᵢ (önce) = Σpᵢ (sonra)

İç kuvvetler Newton'un üçüncü yasası gereği çiftler hâlinde birbirini götürür; bu yüzden iç kuvvetler toplam momentumu değiştiremez. Dış kuvvet sıfır olmasa bile etkileşim süresi çok kısaysa (çarpışma, patlama, ateşleme) dış kuvvetin itmesi ihmal edilebilir ve "çarpışmadan hemen önce ve hemen sonra" momentum korunur. Momentum her eksende ayrı ayrı korunabilir: yalnız düşey dış kuvvet varsa yatay momentum korunur.

:::ornek Örnek 8 — Üç parçalı patlama
Durgun hâldeki bir bomba üç eşit kütleli parçaya ayrılıyor. Parçalardan ikisi birbirine dik doğrultularda 30 m/s süratle gidiyor. Üçüncü parçanın sürati kaç m/s'dir?

A) 30
B) 42,4
C) 60
D) 15
E) 0
---
Başlangıç momentumu sıfır olduğundan üç momentum vektörünün toplamı sıfır olmalıdır. İlk iki parçanın momentumları dik ve eşit büyüklükte (30m); bileşkeleri 30√2·m'dir. Üçüncü parça bu bileşkeye zıt yönde, eşit büyüklükte momentumla gider: v₃ = 30√2 ≈ 42,4 m/s.

60 m/s momentumları skaler toplamaktır. Üçüncü parça, iki parçanın açıortayına zıt yönde, her birinden 135° açıyla gider. **Doğru cevap: B.**
:::

**Sınav ipucu:** "Patlama", "ateşleme", "atlama" ve "çarpışma" kelimeleri momentum korunumunu çağırır; ancak kinetik enerji bu olaylarda genellikle korunmaz. Önce sistemi ve dış kuvvetleri belirleyin, sonra hangi eksende momentumun korunduğuna karar verin.

## 6. Çarpışmalar

Çarpışmalar, kinetik enerjinin korunup korunmamasına göre sınıflandırılır. **Tüm çarpışmalarda (dış itme ihmal edilebildiğinde) momentum korunur.**

| Çarpışma türü | Sekme katsayısı | Korunan büyüklükler |
|---|---|---|
| Esnek | e = 1 | Momentum ve kinetik enerji |
| Esnek olmayan | 0 < e < 1 | Yalnız momentum |
| Tamamen esnek olmayan (yapışmalı) | e = 0 | Yalnız momentum; K kaybı en büyük |

**Sekme (geri dönüş) katsayısı**, ayrılma hızının yaklaşma hızına oranıdır: e = (v₂' − v₁')/(v₁ − v₂). Sabit bir zeminden seken top için e = √(h₂/h₁)'dir; çünkü hızlar yüksekliğin kareköküyle orantılıdır.

### Bir boyutta esnek çarpışma

Momentum ve kinetik enerji korunumu birlikte çözüldüğünde, bağıl hızın büyüklüğünün korunduğu ve işaret değiştirdiği görülür (v₁ − v₂ = −(v₁' − v₂')). Hedef durgunsa:

- v₁' = (m₁ − m₂)·v₁/(m₁ + m₂)
- v₂' = 2m₁·v₁/(m₁ + m₂)

Özel durumlar ezberlenmeye değerdir: eşit kütleler hızlarını takas eder (bilardo, Newton beşiği); çok ağır cisim hafif durgun cisme çarparsa hafif cisim yaklaşık 2v₁ ile fırlar; hafif cisim çok ağır durgun cisme çarparsa aynı süratle geri seker.

:::ornek Örnek 9 — Enerji aktarımı
Sürtünmesiz düzlemde 10 m/s süratle giden 1 kg kütleli bir küre, durgun 4 kg kütleli küreye merkezî ve esnek olarak çarpıyor. Gelen kürenin kinetik enerjisinin yüzde kaçı hedef küreye aktarılır?

A) 16
B) 36
C) 40
D) 64
E) 80
---
v₂' = 2·1·10/5 = 4 m/s ve v₁' = (1 − 4)·10/5 = −6 m/s. Hedefin kinetik enerjisi ½·4·16 = 32 J, ilk kinetik enerji ½·1·100 = 50 J'dür; oran 32/50 = 0,64, yani %64. Genel formül 4m₁m₂/(m₁ + m₂)² = 16/25'tir; kütleler eşitken aktarım %100 olur.

%36, geri dönen kürede kalan payın (18/50) kendisidir. **Doğru cevap: D.**
:::

### Tamamen esnek olmayan çarpışma

Cisimler yapışıp ortak hızla gider: m₁v₁ + m₂v₂ = (m₁ + m₂)v. Kaybolan kinetik enerji en kısa yoldan **kütle merkezi çerçevesinde** bulunur:

ΔK_kayıp = ½·μ·v²_bağıl, μ = m₁m₂/(m₁ + m₂) (indirgenmiş kütle)

Kütle merkezinin kinetik enerjisi (½Mv²_km) momentum korunumu nedeniyle hiçbir çarpışmada kaybedilemez; yalnız bağıl hareketin enerjisi ısıya, sese ve deformasyona dönüşebilir.

:::ornek Örnek 10 — İndirgenmiş kütle ile kayıp
Sürtünmesiz rayda 3 kg ve 2 kg kütleli iki araba, birbirlerine göre 5 m/s bağıl süratle yaklaşıp çarpışıyor ve yapışıyor. Çarpışmada kaybolan kinetik enerji kaç J'dür?

A) 6
B) 12,5
C) 15
D) 25
E) 37,5
---
μ = 3·2/(3 + 2) = 1,2 kg. ΔK = ½·1,2·5² = 15 J. Sonuç, arabaların yere göre süratlerinden bağımsızdır; yalnız bağıl sürate bağlıdır. Örneğin 2 kg'lık araba durgun, 3 kg'lık 5 m/s ile giderse: ilk K = 37,5 J, ortak hız 3 m/s, son K = 22,5 J, kayıp 15 J'dür.

37,5 J ilk kinetik enerjinin kendisidir; enerjinin tamamının kaybolması ancak kütle merkezi durgunsa olur. **Doğru cevap: C.**
:::

### Balistik sarkaç

Balistik sarkaç iki ayrı aşamalı bir problemdir. Saplanma çok kısa sürer ve yapışmalıdır: yalnız momentum korunur, mv = (m + M)V. Ardından blok-mermi sistemi yükselir: yalnız enerji korunur, ½(m + M)V² = (m + M)gh. Enerjiyi baştan sona korumak (½mv² = (m + M)gh) en yaygın hatadır ve hızı çok küçük bulur.

:::ornek Örnek 11 — Balistik sarkaç
200 m/s süratle giden 50 g kütleli bir mermi, iple asılı 950 g kütleli bir bloğa saplanıyor. Blok-mermi sistemi en çok kaç m yükselir? (g = 10 m/s²)

A) 0,5
B) 1
C) 5
D) 10
E) 100
---
Saplanmada momentum: 0,05·200 = 1·V ⇒ V = 10 m/s. Yükselmede enerji: h = V²/(2g) = 100/20 = 5 m. Merminin ilk kinetik enerjisi 1000 J, sistemin saplanma sonrası kinetik enerjisi 50 J'dür; enerjinin %95'i saplanmada ısıya ve deformasyona gider. Korunan kesir m/(m + M) = 0,05'tir.

100 m, enerjiyi baştan sona korumaktır: ½·0,05·200² = 1·10·h. 10 m ise h = V²/g yazıp ½ çarpanını unutmaktır. **Doğru cevap: C.**
:::

### İki boyutlu çarpışmalar

İki boyutta momentum x ve y eksenlerinde ayrı ayrı korunur. Kavşakta yapışan araçlar sorusunda toplam momentum, bileşenlerden Pisagor bağıntısıyla bulunur ve enkazın yönü tanθ = p_y/p_x ile verilir. Özdeş kütlelerden biri durgunken gerçekleşen **esnek ve merkezî olmayan** çarpışmada momentum vektör üçgeni (v₁ = v₁' + v₂') ile enerji eşitliği (v₁² = v₁'² + v₂'²) birlikte Pisagor teoremini verir; bu nedenle iki topun son hızları birbirine **diktir**.

:::ornek Örnek 12 — Bilardo kuralı
Sürtünmesiz düzlemde durgun bir bilyeye, özdeş bir bilye merkezî olmayan biçimde çarpıyor. Çarpışmadan sonra iki bilyenin hızları arasındaki açı 70° ölçülüyor. Bu durumla ilgili aşağıdakilerden hangisi kesinlikle doğrudur?

A) Çarpışma esnektir.
B) Momentum korunmamıştır.
C) Çarpışma esnek değildir; kinetik enerjinin bir kısmı kaybolmuştur.
D) Bilyelerin kütleleri farklı olmalıdır.
E) Kinetik enerji artmıştır.
---
Momentum korunumu v₁ = v₁' + v₂' vektör eşitliğini verir. Bunun karesi v₁² = v₁'² + v₂'² + 2v₁'v₂'cosθ'dır. θ = 70° iken cosθ > 0 olduğundan v₁'² + v₂'² < v₁², yani son kinetik enerji ilk kinetik enerjiden küçüktür: çarpışma esnek değildir. Esnek olsaydı açı tam 90° olurdu.

Kütlelerin özdeş olduğu soruda verilmiştir; momentumun korunmadığını söylemek ise çarpışmanın temel ilkesine aykırıdır. Açı 90°'den büyük olsaydı kinetik enerji artmış olurdu; bu ancak bir patlama gibi iç enerji kaynağıyla mümkündür. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata
"Momentum korunuyorsa kinetik enerji de korunur" ya da tersi yanlıştır. Momentum korunumu dış itmenin ihmal edilebilmesine, kinetik enerji korunumu ise çarpışmanın esnekliğine bağlıdır; iki koşul birbirinden bağımsızdır. Yapışmalı çarpışmada momentum tam korunurken kinetik enerjinin bir kısmı (kütle merkezi durgunsa tamamı) kaybolur.
:::

**Sınav ipucu:** Çarpışma sorusunda önce "yapışıyor mu, esnek mi, e verilmiş mi?" sorusunu yanıtlayın. Esnekse bağıl hızın işaret değiştirmesini (v₁ − v₂ = v₂' − v₁') ikinci denklem olarak kullanmak, kinetik enerjinin karelerle uğraşmasından çok daha hızlıdır.

## 7. Kütle Merkezi ve Parçacık Sistemleri

Bir parçacık sisteminin **kütle merkezi**, kütlelerle ağırlıklandırılmış ortalama konumdur:

r_km = Σmᵢrᵢ/M, M = Σmᵢ

Sürekli ve düzgün cisimlerde kütle merkezi simetri ekseni ya da merkez üzerindedir (çubuğun ortası, dikdörtgen levhanın köşegenlerinin kesişimi, üçgen levhanın ağırlık merkezi). Bileşik şekiller parçalara ayrılır; delik ya da kesilmiş parça negatif kütle gibi işlem görür. Kütle merkezi cismin içinde olmak zorunda değildir: halkanın ya da L biçimli bir çubuğun kütle merkezi boşluktadır.

### Kütle merkezinin hareketi

Kütle merkezinin hızı v_km = Σmᵢvᵢ/M = p_toplam/M'dir. Newton ikinci yasası sisteme uygulanınca:

M·a_km = ΣF_dış

İç kuvvetler kütle merkezinin hareketini değiştiremez. Sonuçları:

- Havada patlayan merminin parçalarının kütle merkezi, patlama olmamış gibi aynı parabolü izler (dış kuvvet yalnız yerçekimi).
- Dış kuvvet yoksa ve sistem başlangıçta durgunsa kütle merkezi yerinden oynamaz: kayıkta yürüyen kişi ileri giderken kayık geri gider.
- Kütle merkezi çerçevesinde toplam momentum sıfırdır; çarpışmaları bu çerçevede incelemek hesabı kolaylaştırır.

:::ornek Örnek 13 — Sal üstünde köpek
Durgun suda kıyıya dik duran 20 kg kütleli bir salın kıyıdan uzak ucunda 5 kg kütleli bir köpek vardır. Köpek sala göre 10 m yürüyerek kıyıya yakın uca geliyor. Su direnci ihmal edildiğine göre köpek kıyıya kaç m yaklaşmıştır?

A) 2
B) 2,5
C) 8
D) 10
E) 12
---
Kütle merkezi yerinde kalır. Köpek kıyıya doğru x kadar, sal kıyıdan uzaklaşarak (10 − x) kadar yer değiştirir: 5·x = 20·(10 − x) ⇒ 25x = 200 ⇒ x = 8 m. Sal 2 m geri gider.

10 m köpeğin sala göre yer değiştirmesidir; 2 m ise salın yer değiştirmesidir. Formül olarak d_köpek = M·L/(m + M) = 20·10/25 = 8 m. **Doğru cevap: C.**
:::

### Değişken kütleli sistemler: roket

Roket, arkaya doğru gaz püskürterek ileri itilir; gaz-roket sisteminin momentumu korunur. Egzozun rokete göre hızı u ve kütle akış hızı dm/dt ise **itme kuvveti** (thrust) F = u·∣dm/dt∣'dir. Dış kuvvet yokken roketin hız değişimi **Tsiolkovski denklemiyle** verilir:

Δv = u·ln(m₀/m_son)

Logaritmik bağıntı, kütle oranını artırmanın hızı yavaş artırdığını gösterir; boş yakıt tanklarını atan çok kademeli roketlerin nedeni budur. Yer yüzeyinden kalkışta roketin ivmesi a = (u·∣dm/dt∣ − Mg)/M'dir; kalkış için itme kuvveti ağırlıktan büyük olmalıdır.

:::ornek Örnek 14 — Kalkış ivmesi
Egzoz gazını rokete göre 3000 m/s hızla püskürten bir roket saniyede 20 kg yakıt yakıyor. Kalkış anında kütlesi 5000 kg olduğuna göre roketin kalkış anındaki ivmesi kaç m/s²'dir? (g = 10 m/s²)

A) 2
B) 4
C) 10
D) 12
E) 60
---
İtme kuvveti F = u·∣dm/dt∣ = 3000·20 = 60 000 N. Ağırlık Mg = 50 000 N. Net kuvvet 10 000 N olduğundan a = 10 000/5000 = 2 m/s². Yakıt yandıkça kütle azalır ve ivme artar.

12 m/s², ağırlığı hesaba katmadan F/M almaktır. **Doğru cevap: A.**
:::

**Sınav ipucu:** Kütle merkezi sorularında "dış kuvvet var mı?" sorusu belirleyicidir. Dış kuvvet yoksa kütle merkezinin konumu (başlangıçta durgunsa) ya da hızı değişmez; kayık, sal ve patlama soruları bu tek cümleyle çözülür.

## 8. Öğretimde Kavram Yanılgıları ve Yaklaşımlar

Fizik eğitimi alanyazını, enerji ve momentum konularında öğrencilerin derse güçlü ön kavramlarla geldiğini gösterir. ÖABT'nin alan eğitimi soruları bu yanılgıları, onları açığa çıkaran etkinlikleri ve kavramsal değişim modelini sorar.

Yaygın yanılgılar:

- **"Kuvvet uygulanıyorsa iş yapılıyordur."** Ağır bir çantayı hareketsiz tutmak yorucudur, ama çantaya yapılan iş sıfırdır; yorgunluk kaslarda kimyasal enerjinin ısıya dönüşmesidir.
- **"Enerji kullanıldıkça tükenir."** Enerji korunur; "tüketilen" şey yararlı biçimdeki enerjidir. Enerji kalitesi (kullanılabilirlik) ile enerji miktarı ayrılmalıdır.
- **"Momentum ile kinetik enerji aynı şeydir" ya da "biri korunursa diğeri de korunur."** Momentum vektör, kinetik enerji skalerdir; yapışmalı çarpışma bu ayrımı göstermek için idealdir.
- **"Hızın sıfır olduğu yerde kuvvet de sıfırdır."** Sarkacın uç noktası ve düşey atışın tepe noktası karşı örnektir.

Posner, Strike, Hewson ve Gertzog'un (1982) kavramsal değişim modeline göre öğrencinin yeni bir kavramı benimsemesi için mevcut kavramından **hoşnutsuz** olması, yeni kavramın **anlaşılır**, **akla yatkın** ve **verimli** (yeni durumları açıklayabilen) olması gerekir. Hava rayında çarpışma ölçümleri, Newton beşiği ve bowling topu sarkacı (topun öğretmenin yüzüne geri dönmemesi) gibi gösteriler bilişsel çatışma yaratır. **Tahmin-Gözlem-Açıklama (TGA)** tekniğinde öğrenci önce gerekçeli tahminde bulunur, sonra gözlem yapar, en son tahmin ile gözlem arasındaki farkı açıklar.

:::ornek Örnek 15 — Sınıf senaryosu
Bir öğretmen, tavana asılı ağır bir sarkacı burnunun ucuna değdirip itmeden bırakıyor ve sarkaç geri gelirken yüzüne çarpmadan duruyor. Gösteriden önce öğrencilerden ne olacağını tahmin etmelerini istemiş, sonra öğrencilere sarkacın neden yüze ulaşmadığını tartıştırmıştır. Öğretmenin bu gösteriyle temel olarak hangi kavramı vurguladığı söylenebilir?

A) Momentumun korunumu
B) Mekanik enerjinin korunumu ve sürtünmeyle azalması
C) Newton'un üçüncü yasası
D) Kütle merkezinin hareketi
E) Esnek çarpışma
---
Sarkaç bırakıldığı yükseklikten daha yükseğe çıkamaz, çünkü başlangıçta yalnız potansiyel enerjisi vardır ve ek enerji kaynağı yoktur; hava direnci ve askı sürtünmesi mekanik enerjiyi azalttığı için geri dönüşte başlangıç noktasının biraz gerisinde kalır. Gösteri, tahmin aşamasıyla birlikte TGA yapısındadır ve "sarkaç hızlanıp daha ileri gidebilir" yanılgısını hedefler.

Momentum sarkaç boyunca korunmaz; ip ve yerçekimi dış kuvvettir. Çarpışma da yoktur. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata
Alan eğitimi sorularında "doğru bilgiyi tekrar anlatmak", "formülü ezberletmek" ya da "yanılgıyı görmezden gelmek" seçenekleri genellikle yanlıştır. ÖABT, öğrencinin ön bilgisini açığa çıkaran ve onu kendi verisiyle sorgulamaya yönelten (bilişsel çatışma, TGA, laboratuvar ölçümü, kavram karikatürü) etkinlikleri doğru kabul eder.
:::

**Sınav ipucu:** Senaryo sorularında önce öğrencinin yanılgısını bir cümleyle adlandırın, sonra o yanılgıyı doğrudan sınayan bir deney ya da ölçüm içeren seçeneği arayın.

## 9. Özet Tablo

| Kavram | Temel bağıntı |
|---|---|
| İş | W = F·d·cosθ; W = ∫F dx (F–x alanı) |
| İş-enerji teoremi | W_net = ΔK |
| Güç | P = W/t = F·v; η = P_çıkış/P_giriş |
| Korunumlu kuvvet | W = −ΔU; F = −dU/dx |
| Potansiyel enerjiler | mgh; ½kx²; −GMm/r |
| Mekanik enerji | W_korunumsuz = ΔK + ΔU |
| Denge | dU/dx = 0; U min kararlı, U max kararsız |
| İtme | J = F_ort·Δt = Δp (F–t alanı) |
| K–p ilişkisi | K = p²/2m |
| Esnek çarpışma (durgun hedef) | v₂' = 2m₁v₁/(m₁ + m₂) |
| Sekme katsayısı | e = ayrılma/yaklaşma hızı = √(h₂/h₁) |
| Yapışmalı çarpışmada kayıp | ½μv²_bağıl, μ = m₁m₂/(m₁ + m₂) |
| Kütle merkezi | r_km = Σmr/M; Ma_km = ΣF_dış |
| Roket | Δv = u·ln(m₀/m); F = u·∣dm/dt∣ |

:::akilda Akılda kalsın
- Yol varsa iş-enerji, süre varsa itme-momentum.
- Kuvvet potansiyelin değerine değil eğimine bağlıdır: F = −dU/dx.
- Dönüm noktasında hız sıfır, kuvvet genellikle sıfır değildir.
- Her çarpışmada momentum korunur; kinetik enerji yalnız esnek çarpışmada.
- Eşit kütleli esnek çarpışmada hız takası; iki boyutta 90° kuralı.
- Balistik sarkaç: önce momentum, sonra enerji.
- Dış kuvvet yoksa kütle merkezi yerinde ya da sabit hızla.
- Düşey çember: h ≥ 2,5R; yataydan bırakılan sarkaçta en altta T = 3mg.
:::

**Sınav ipucu:** Özet tablodaki her bağıntının hangi koşulda geçerli olduğunu yanına not edin; ÖABT soruları çoğunlukla bağıntının geçerlilik koşulunu (sürtünme var mı, dış kuvvet var mı, esnek mi) sınar.

## 10. Sınava Hazırlık: Soru Tipleri ve Stratejiler

ÖABT Fizik ve Fen Bilimleri testlerinde bu konudan gelen sorular birkaç kalıpta toplanır:

1. **İşlem soruları:** İş-enerji teoremi, güç, yay sıkışması, çarpışma sonrası hızlar. Strateji: önce hangi korunum yasasının geçerli olduğunu belirleyin, birimleri (cm → m, g → kg) en başta çevirin, sonucun mantıklı olup olmadığını kontrol edin (kinetik enerji artmış mı, hız ışık hızını mı aştı?).
2. **Grafik yorumu:** F–x grafiğinin alanı iş, F–t grafiğinin alanı itme, U–x grafiğinin eğimi kuvvettir. Strateji: eksenleri okuyun ve "alan mı, eğim mi?" sorusunu yanıtlayın.
3. **Öncüllü (I-II-III) sorular:** Genellikle bir doğru korunum ifadesi, bir doğru sonuç ve bir yaygın yanılgı içerir. Strateji: her öncülü bağımsız değerlendirin; "korunur" kelimesi geçen öncülde hangi koşulun sağlanması gerektiğini sorgulayın.
4. **Çok aşamalı problemler:** Balistik sarkaç, yaylı çarpışma, sürtünmeli yol + yay. Strateji: süreci aşamalara bölün ve her aşamada yalnız geçerli olan korunum yasasını kullanın.
5. **Kavramsal karşılaştırmalar:** Eşit momentum/eşit enerji, ağır-hafif çarpışma, farklı yollarda iniş. Strateji: K = p²/2m gibi bağıntılarla oranlayın; sayıya gerek kalmadan sonuca gidin.
6. **Alan eğitimi senaryoları:** Kavram yanılgısını belirleme, uygun öğretim etkinliğini seçme, kavramsal değişim koşullarını tanıma. Strateji: öğrenciyi etkin kılan, ön bilgiyi açığa çıkaran ve deneysel kanıtla yüzleştiren seçeneği tercih edin.

Sekme katsayısı ya da yapışma verilmemişse ve "esnek" kelimesi geçmiyorsa kinetik enerjinin korunduğunu varsaymayın.

:::dikkat Sık yapılan hata
Kinetik enerji hesaplanırken momentum gibi vektörel toplama yapmak ya da momentum hesaplanırken süratleri skaler toplamak, iki boyutlu sorularda en çok puan kaybettiren hatadır. Enerji skalerdir, doğrudan toplanır; momentum vektördür, bileşen bileşen toplanır.
:::

**Sınav ipucu:** Bir sorunun çözümünde iki farklı yol (enerji ve momentum) aynı sonucu veriyorsa doğru yoldasınız; farklı sonuç veriyorsa, büyük olasılıkla enerjinin korunmadığı bir aşamayı korunuyormuş gibi almışsınızdır.

:::dayanak Kaynak ve dayanak
- Serway, R. A. ve Jewett, J. W. Fen ve Mühendislik için Fizik, Cilt 1 (iş ve kinetik enerji; sistemin potansiyel enerjisi; enerjinin korunumu; doğrusal momentum ve çarpışmalar).
- Halliday, D., Resnick, R. ve Walker, J. Fiziğin Temelleri, Cilt 1 (kinetik enerji ve iş; potansiyel enerji ve enerjinin korunumu; kütle merkezi ve doğrusal momentum).
- Young, H. D. ve Freedman, R. A. Üniversite Fiziği, Cilt 1 (momentum, itme ve çarpışmalar; roket hareketi).
- Posner, G. J., Strike, K. A., Hewson, P. W. ve Gertzog, W. A. (1982). Accommodation of a scientific conception: Toward a theory of conceptual change. Science Education, 66(2), 211–227.
- White, R. ve Gunstone, R. (1992). Probing Understanding. London: Falmer Press (Tahmin-Gözlem-Açıklama tekniği).
- ÖSYM KPSS ÖABT Fizik ve Fen Bilimleri testleri alan bilgisi kapsamı (mekanik). Örnekler bu anlatım için özgün olarak hazırlanmıştır.
:::
