:::bilgi Bu konuda neler öğreneceksiniz?
- Skaler ve vektörel büyüklükleri ayırt etmeyi; bir vektörün büyüklük, doğrultu ve yön bileşenlerini
- Vektörleri uç uca ekleme ve paralelkenar yöntemleriyle toplamayı; bileşkenin büyüklüğünü kosinüs bağıntısıyla hesaplamayı
- Vektör çıkarma, skalerle çarpma ve bileşenlere ayırma işlemlerini; koordinat düzleminde hızlı vektör hesabını
- Kuvvetlerin dengesini kapalı çokgen kuralıyla yorumlamayı
- Bağıl hızı "gözlenen eksi gözlemci" kuralıyla bulmayı; tek ve iki boyutta bağıl hareket problemlerini
- Hareketli ortam (tren, yürüyen bant, rüzgâr, yağmur) problemlerini ve nehir problemlerinde süre, sürüklenme, en kısa yol hesaplarını
:::

AYT Fizik testinde mekanik soruların neredeyse tamamı vektör diliyle kurulur. Kuvvetlerin bileşkesi, eğik atışta hızın bileşenleri, momentum korunumunda iki boyutlu çarpışmalar ve manyetik alanda kuvvetin yönü, bu bölümde öğrenilen işlemlerin farklı bağlamlardaki tekrarıdır. Bağıl hareket ise tek başına da soru konusudur: iki ya da üç gözlemcinin birbirini nasıl gördüğü, yağmur damlalarının hareketli araçtan nasıl göründüğü ve nehirde karşıya geçen kayık problemleri AYT'nin klasik soru aileleridir. Bu konu, işlem kadar **yön okuma** becerisi ister; hataların büyük kısmı yanlış hesaptan değil, yanlış işaretten doğar.

## 1. Skaler ve Vektörel Büyüklükler

Fiziksel büyüklükler, tam olarak tanımlanmaları için gereken bilgiye göre ikiye ayrılır. **Skaler büyüklükler** yalnızca bir sayı ve birimle ifade edilir: kütle (5 kg), zaman (3 s), sıcaklık, enerji, iş, güç, sürat, yoğunluk ve elektrik yükü bunlardandır. **Vektörel büyüklükler** ise büyüklüğün yanında doğrultu ve yön bilgisi de ister: yer değiştirme, hız, ivme, kuvvet, ağırlık, momentum, itme, elektrik alan ve manyetik alan vektöreldir.

Bir vektör, başlangıç noktası, doğrultusu, yönü ve büyüklüğüyle tanımlanır. Doğrultu ile yön farklı kavramlardır: doğu ve batı aynı doğrultudadır (yatay doğu-batı doğrultusu) fakat zıt yönlüdür. Şekillerde vektör bir okla gösterilir; okun uzunluğu büyüklükle, ucu yönle orantılıdır.

| Skaler | Vektörel |
|---|---|
| Sürat, alınan yol | Hız, yer değiştirme |
| Kütle | Ağırlık |
| İş, enerji, güç | Kuvvet, momentum, itme |
| Zaman, sıcaklık | İvme, elektrik alan |

İki vektör, büyüklükleri ve yönleri aynıysa başlangıç noktaları farklı olsa bile eşittir. Bu nedenle bir vektörü kendine paralel olarak kaydırmak onu değiştirmez; toplama işlemlerinde vektörleri uç uca taşıyabilmemizin nedeni budur. Bir vektörün negatifi ise aynı büyüklükte ve ters yönde olan vektördür.

:::ornek Örnek 1 — Kavram ayrımı (öncüllü)
I. İş, kuvvet ve yer değiştirme vektörlerinden hesaplandığı için vektörel bir büyüklüktür.
II. Hız ve sürat aynı birimle ölçülse de hız vektörel, sürat skalerdir.
III. Kuvvet ve itme vektörel büyüklüklerdir.

ifadelerinden hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve II
D) II ve III
E) I, II ve III
---
İş, kuvvet ile yer değiştirmenin **skaler çarpımıdır** (W = F·d·cosθ); sonucu yönsüz bir sayıdır, bu yüzden I yanlıştır. Hız ile sürat aynı birime (m/s) sahiptir ama sürat yalnız hızın büyüklüğüdür; II doğrudur. Kuvvet ve itme (F·Δt) yön taşır; III doğrudur. "Vektörlerden hesaplanan her şey vektördür" düşüncesi, öğrencilerin en sık düştüğü tuzaktır. **Doğru cevap: D.**
:::

**Sınav ipucu:** Büyüklük sınıflandırması sorularında birim aynı diye büyüklüklerin aynı türden olduğunu düşünmeyin; "bu büyüklüğün yönü sorulabilir mi?" sorusunu kendinize sorun.

## 2. Vektörlerin Toplanması ve Bileşke

Birden fazla vektörün yerine geçebilen tek vektöre **bileşke** denir. Bileşke bulmanın iki geometrik yolu vardır.

**Uç uca ekleme:** Vektörler sırayla, birinin ucuna diğerinin başlangıcı gelecek biçimde taşınır. Bileşke, ilk vektörün başlangıcından son vektörün ucuna çizilen vektördür. Sıra değiştirilse de sonuç aynıdır (toplamada değişme özelliği). Vektörler uç uca eklendiğinde şekil kapanıyorsa bileşke sıfırdır.

**Paralelkenar yöntemi:** İki vektör aynı başlangıç noktasından çizilir, uçlarından diğerine paraleller çizilerek paralelkenar tamamlanır. Bileşke, ortak başlangıç noktasından çıkan köşegendir.

### Bileşkenin büyüklüğü

Aralarında θ açısı bulunan A ve B vektörleri için kosinüs bağıntısı kullanılır:

R² = A² + B² + 2AB·cosθ

Bu bağıntının özel durumları sınavda sık kullanılır:

- θ = 0° (aynı yön): R = A + B, bileşkenin en büyük değeri.
- θ = 180° (zıt yön): R = |A − B|, bileşkenin en küçük değeri.
- θ = 90°: R = √(A² + B²).
- Açı büyüdükçe bileşke küçülür. Bu nedenle her zaman |A − B| ≤ R ≤ A + B'dir.

Eşit büyüklükte iki vektörde paralelkenar eşkenar dörtgene dönüşür ve bileşke açıortay üzerindedir: R = 2A·cos(θ/2). Buradan 60° için A√3, 90° için A√2, 120° için A bulunur. **Aralarında 120° bulunan eşit üç vektörün toplamı sıfırdır**; bu bilgi pek çok soruyu tek satıra indirir.

:::ornek Örnek 2 — Eşit vektörlerin bileşkesi
Aynı noktaya etki eden ve büyüklükleri 10'ar N olan iki kuvvet arasındaki açı 60°'dir. Bileşke kuvvet kaç N'dur?

A) 10
B) 10√2
C) 10√3
D) 20
E) 5√3
---
Eşit vektörler için R = 2F·cos(θ/2) = 2·10·cos30° = 20·(√3/2) = 10√3 N. Kosinüs bağıntısıyla da kontrol edilebilir: R² = 100 + 100 + 2·100·0,5 = 300, R = 10√3 N.

20 N, kuvvetler aynı yönlü olsaydı elde edilirdi; 10 N ise açı 120° olduğunda geçerlidir. 10√2 dik kuvvetlerin bileşkesidir. **Doğru cevap: C.**
:::

### Üç ve daha fazla vektör

Üç vektörün bileşkesinde önce ikisinin bileşke aralığı bulunur, sonra üçüncüsü eklenir. Örneğin 3 N ve 4 N kuvvetlerin bileşkesi 1 N ile 7 N arasındadır. Buna 8 N eklenirse en küçük bileşke 8 − 7 = 1 N, en büyük bileşke 15 N olur. Eğer üçüncü kuvvet ilk ikisinin aralığına düşseydi (örneğin 5 N), bileşke sıfır yapılabilirdi.

:::ornek Örnek 3 — Üç kuvvetin en küçük bileşkesi
Aynı noktaya etki eden 3 N, 4 N ve 8 N büyüklüğündeki üç kuvvetin bileşkesinin alabileceği en küçük değer kaç N'dur?

A) 0
B) 1
C) 3
D) 4
E) 5
---
3 N ve 4 N'un bileşkesi en çok 7 N olabilir. 8 N'luk kuvveti dengelemek için 8 N gerekir; bu mümkün olmadığından bileşke sıfır olamaz. En küçük değer, ilk iki kuvvet aynı yönde ve 8 N'luk kuvvete zıt iken elde edilir: 8 − 7 = 1 N.

Sıfır seçeneği, üç kuvvetin her zaman dengelenebileceğini sanan öğrenciyi yakalar. Kural: en büyük kuvvet diğerlerinin toplamından büyükse en küçük bileşke aradaki farktır. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata: Vektörleri sayı gibi toplamak
6 N ve 8 N'luk iki kuvvetin bileşkesi "14 N" değildir; bu yalnızca kuvvetler aynı yönlüyken doğrudur. Dik kuvvetlerde 10 N, zıt yönlülerde 2 N olur. Seçeneklerde A + B ve |A − B| değerleri neredeyse her zaman çeldirici olarak bulunur. Önce açıyı, sonra formülü düşünün.
:::

**Sınav ipucu:** Birim kareli şekillerde bileşke soruluyorsa uç uca ekleme hızlıdır; açılı kuvvetlerde ise R = 2A·cos(θ/2) kısayolunu ve 120° kuralını hatırlayın.

## 3. Vektör Çıkarma ve Skalerle Çarpma

Çıkarma, tersini ekleme işlemidir: A − B = A + (−B). Geometrik olarak A ile B aynı noktadan çizildiğinde **A − B, B'nin ucundan A'nın ucuna** çizilen vektördür. Bu, paralelkenarın diğer köşegenine karşılık gelir.

Büyüklük için işaret değişir: |A − B|² = A² + B² − 2AB·cosθ.

Buradan önemli bir sonuç çıkar: |A + B| = |A − B| ise 2AB·cosθ terimi sıfır olmalıdır; yani **vektörler diktir**. Geometrik karşılığı, köşegenleri eşit olan paralelkenarın dikdörtgen olmasıdır.

A − B ile B − A birbirinin tersidir; büyüklükleri eşittir ama yönleri zıttır. Bu ayrım bağıl harekette kritik rol oynar.

**Skalerle çarpma:** k·A vektörünün büyüklüğü |k|·A'dır. k > 0 ise yön aynı kalır, k < 0 ise yön ters döner. Örneğin 2A, A ile aynı yönde ve iki kat büyük; −3A ise ters yönde ve üç kat büyüktür. Vektörün bir skalerle bölünmesi de aynı kurala uyar. **Birim vektör**, büyüklüğü 1 olan ve yalnız yön bilgisi taşıyan vektördür: A/|A|.

:::ornek Örnek 4 — Fark vektörünün büyüklüğü
|A| = 6 birim ve |B| = 8 birim olan iki vektör arasındaki açı 60°'dir. |A − B| kaç birimdir?

A) 2
B) 2√13
C) 10
D) 2√37
E) 14
---
|A − B|² = 36 + 64 − 2·6·8·cos60° = 100 − 48 = 52 → |A − B| = √52 = 2√13 birim.

2√37 değeri (√148) bileşke formülünü artı işaretiyle kullanmaktan, yani |A + B|'yi bulmaktan doğar. 10 birim, vektörler dik olsaydı geçerli olurdu; 2 ve 14 ise zıt ve aynı yönlü uç durumlardır. **Doğru cevap: B.**
:::

**Sınav ipucu:** Fark vektörü sorularında "sonuç, açı küçüldükçe küçülür" kontrolünü yapın: aynı yöndeki iki vektörün farkı en küçük, zıt yöndekilerin farkı en büyüktür; bu, toplamanın tam tersidir.

## 4. Bileşenlere Ayırma ve Koordinat Düzlemi

Bir vektör, birbirine dik iki vektörün toplamı olarak yazılabilir. Yatayla θ açısı yapan F vektörü için:

- Yatay bileşen: Fx = F·cosθ
- Düşey bileşen: Fy = F·sinθ
- Büyüklük: F = √(Fx² + Fy²); yön: tanθ = Fy/Fx

YKS'de en sık kullanılan değerler 37° ve 53° açılarıdır: sin37° = cos53° = 0,6 ve cos37° = sin53° = 0,8. Bu açılar 3-4-5 dik üçgenini verir; 50 N'luk bir kuvvetin bileşenleri 30 N ve 40 N olur.

### Koordinat düzleminde işlemler

Vektör A = (Ax, Ay) biçiminde yazıldığında toplama, çıkarma ve skalerle çarpma bileşen bileşen yapılır:

- A + B = (Ax + Bx, Ay + By)
- A − B = (Ax − Bx, Ay − By)
- k·A = (k·Ax, k·Ay)

Birim kareli şekillerde her vektörün kaç kare sağa-sola ve yukarı-aşağı gittiği sayılarak bileşenler okunur. Sonra işlemler yapılır ve en son büyüklük alınır. Bu yöntem açı ve kosinüs hesabına gerek bırakmaz.

:::ornek Örnek 5 — Koordinatlarla bileşke
Koordinat düzleminde A = (3, 1), B = (−1, 2) ve C = (1, −4) vektörleri veriliyor. A + 2B − C vektörünün büyüklüğü kaç birimdir?

A) 9
B) 5
C) √41
D) 7
E) √85
---
2B = (−2, 4); −C = (−1, 4). Toplam: x bileşeni 3 − 2 − 1 = 0; y bileşeni 1 + 4 + 4 = 9. Sonuç (0, 9) vektörüdür ve büyüklüğü 9 birimdir.

C'nin işaretini çevirmeyi unutmak (0 yerine 2, 9 yerine 1) büyük ölçüde farklı sonuçlar verir. Çıkarılan vektörün iki bileşeninin de işareti değişir. **Doğru cevap: A.**
:::

:::ornek Örnek 6 — Açılı iki kuvvetin bileşkesi
Bir sandığa yatayla 37° açı yapacak biçimde yukarı doğru 50 N'luk bir kuvvet ve ters yatay yönde 20 N'luk bir kuvvet uygulanıyor. Bu iki kuvvetin bileşkesinin büyüklüğü kaç N'dur? (sin37° = 0,6; cos37° = 0,8)

A) 30
B) 10√13
C) 50
D) 20√2
E) 70
---
50 N'luk kuvvetin bileşenleri: yatay 50·0,8 = 40 N, düşey 50·0,6 = 30 N. Yatayda 40 − 20 = 20 N, düşeyde 30 N kalır. Bileşke √(400 + 900) = √1300 = 10√13 N.

Kuvvetleri doğrudan 50 − 20 = 30 N olarak çıkarmak, açılı kuvveti yatay sanmaktır. Bileşenlere ayırmadan farklı doğrultulardaki kuvvetler toplanamaz. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata: Sinüs ile kosinüsü karıştırmak
"Yatay bileşen her zaman kosinüstür" kuralı yalnızca açı **yatayla** ölçülüyorsa doğrudur. Açı düşeyle verilmişse (örneğin sarkaç ipi, düşeyle 37°) yatay bileşen F·sinθ olur. Kural yerine şunu kullanın: **açıya komşu kenar kosinüs, karşı kenar sinüs** ile bulunur.
:::

**Sınav ipucu:** Bileşenler bulunduktan sonra 3-4-5, 5-12-13, 6-8-10 üçlülerini aramak işlemi hızlandırır; ÖSYM sayıları çoğunlukla bu üçlülere uygun seçer.

## 5. Kuvvetlerin Dengesi

Bir noktaya etki eden kuvvetlerin bileşkesi sıfırsa o nokta **dengededir**. Vektör dilinde ΣF = 0 demektir. Bileşenlerle yazıldığında iki ayrı denklem elde edilir: ΣFx = 0 ve ΣFy = 0.

Denge koşulunun geometrik karşılığı: kuvvetler uç uca eklendiğinde **kapalı bir çokgen** oluşur. Üç kuvvet dengedeyse kapalı bir üçgen oluştururlar ve herhangi biri, diğer ikisinin bileşkesine eşit büyüklükte ve zıt yöndedir.

Üç kuvvet dengesinde **Lami teoremi** de kullanılabilir: her kuvvetin büyüklüğü, diğer iki kuvvet arasındaki açının sinüsüyle orantılıdır: F₁/sinα = F₂/sinβ = F₃/sinγ. Ancak YKS düzeyinde bileşen yöntemi çoğu zaman yeterli ve güvenlidir.

:::ornek Örnek 7 — İplerle asılı cisim
Ağırlığı 50 N olan bir lamba, tavana iki iple asılıdır. İplerden biri yatayla 37°, diğeri yatayla 53° açı yapmaktadır ve sistem dengededir. Yatayla 53° açı yapan ipteki gerilme kuvveti kaç N'dur? (sin37° = 0,6; sin53° = 0,8)

A) 30
B) 25
C) 40
D) 50
E) 62,5
---
İp gerilmeleri T₁ (37°) ve T₂ (53°) olsun. Yatay denge: T₁·cos37° = T₂·cos53° → 0,8T₁ = 0,6T₂ → T₂ = (4/3)T₁.

Düşey denge: T₁·sin37° + T₂·sin53° = 50 → 0,6T₁ + 0,8·(4/3)T₁ = 50 → (5/3)T₁ = 50 → T₁ = 30 N, T₂ = 40 N.

Kısa yol: iki ip arasındaki açı 180° − 37° − 53° = 90°'dir; kuvvet üçgeni 3-4-5 dik üçgenidir ve hipotenüs ağırlıktır (50 N). Düşeye daha yakın olan ip (53°) yükün daha büyük kısmını taşır. 30 N diğer ipin gerilmesidir. **Doğru cevap: C.**
:::

**Sınav ipucu:** Asılı cisim sorularında düşeye daha yakın ip her zaman daha gergindir. Bu sezgi, hesaplamadan önce seçenekleri elemenize yardım eder.

## 6. Bağıl Hareket

Hareket, gözlemciye göre tanımlanır. Duran bir gözlemci ile hareketli bir gözlemci aynı cismin hızını farklı ölçer. Bir gözlemcinin bir cismi gördüğü hıza **bağıl hız** denir ve şu kuralla bulunur:

v(gözlenen, gözlemciye göre) = v(gözlenen) − v(gözlemci)

K'deki gözlemcinin L'yi görme hızı v(LK) = v(L) − v(K) şeklindedir. Mantık şudur: gözlemci kendini duruyor kabul eder; bunun için kendi hızının tersini evrendeki her şeye ekler.

### Tek boyutta bağıl hız

Bir doğrultuda bir yön pozitif seçilir ve hızlar işaretli yazılır.

- Aynı yönde giden araçlar: bağıl sürat hızların **farkıdır**.
- Zıt yönde giden araçlar: bağıl sürat hızların **toplamıdır**.
- Hızları eşit ve aynı yönlü iki araç birbirini **duruyor** görür.

Üç gözlemcili sorularda ortak terim sadeleşir: v(L) − v(K) ve v(L) − v(M) verilmişse v(K) − v(M) bu iki ifadenin farkından bulunur; L'nin yere göre hızını bilmeye gerek kalmaz.

:::ornek Örnek 8 — Üç araçlı bağıl hız
Düz bir yolda K aracı doğuya 25 m/s, L aracı doğuya 10 m/s, M aracı batıya 15 m/s sabit hızla gitmektedir. M'deki gözlemciye göre K'nin hızı nedir?

A) Doğuya 10 m/s
B) Doğuya 40 m/s
C) Batıya 40 m/s
D) Doğuya 15 m/s
E) Batıya 10 m/s
---
Doğu pozitif alınırsa v(K) = +25, v(M) = −15 m/s. v(KM) = v(K) − v(M) = 25 − (−15) = +40 m/s; K, M'ye göre doğuya 40 m/s ile gider.

Doğuya 10 m/s sonucu M'nin hızının işaretini ihmal etmekten doğar. Batıya 40 m/s ise K'deki gözlemcinin M'yi görüşüdür (gözlemci ile gözlenen yer değiştirmiş). L'nin hızı bu soruda kullanılmaz; fazladan verilen bilgi ÖSYM'nin sık kullandığı bir yöntemdir. **Doğru cevap: B.**
:::

### İki boyutta bağıl hız

Hızlar farklı doğrultulardaysa çıkarma vektörel yapılır: gözlemcinin hızının tersi gözlenenin hızına eklenir ve bileşke bulunur.

:::ornek Örnek 9 — Dik hareket eden araçlar
K aracı kuzeye 15 m/s, L aracı doğuya 20 m/s sabit hızla ilerlemektedir. L'deki gözlemci K'yi hangi hızla ve hangi yönde görür?

A) 25 m/s, kuzeydoğu
B) 35 m/s, kuzeybatı
C) 25 m/s, kuzeybatı
D) 5 m/s, kuzey
E) 25 m/s, güneydoğu
---
v(KL) = v(K) − v(L) = v(K) + (−v(L)). Kuzeye 15 m/s ile batıya 20 m/s toplanır: √(225 + 400) = 25 m/s, yön kuzeybatıdır.

Kuzeydoğu yönü hızların toplanmasından, güneydoğu ise K'deki gözlemcinin L'yi görüşünden (ters vektör) gelir. 35 ve 5 değerleri dik vektörleri cebirsel toplamaktır. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata: Gözlemci ile gözleneni karıştırmak
"K'ye göre L'nin hızı" ile "L'ye göre K'nin hızı" aynı büyüklükte fakat zıt yönlüdür. Soru kökünde **"…'deki gözlemciye göre"** ifadesinin altını çizin; o cisim çıkarılan terimdir. Seçeneklerde ters yönlü doğru büyüklük neredeyse her zaman yer alır.
:::

**Sınav ipucu:** Bağıl hız sorusuna başlarken bir pozitif yön belirleyip her hızı işaretiyle yazın; yalnızca büyüklüklerle çalışmak yön hatalarının ana kaynağıdır.

## 7. Hareketli Ortamlar: Tren, Bant, Yağmur ve Rüzgâr

Bir cisim hareketli bir ortamın (tren, yürüyen bant, akan su, esen hava) içinde hareket ediyorsa yere göre hızı:

v(yere göre) = v(ortama göre) + v(ortamın yere göre hızı)

Bu, bağıl hız kuralının yeniden düzenlenmiş hâlidir.

### Trenler ve uzunluk problemleri

Bir tren başka bir treni ya da tüneli geçerken uzunluklar devreye girer. Tren L₁, ikinci tren L₂ uzunluğundaysa "tamamen geçme" için alınması gereken bağıl yol L₁ + L₂'dir. Süre, bu yolun bağıl sürate bölümüdür.

:::ornek Örnek 10 — Zıt yönlü trenler
Paralel raylarda zıt yönde giden 120 m ve 180 m uzunluğundaki iki tren sırasıyla 18 m/s ve 12 m/s sabit hızla ilerlemektedir. Trenlerin ön uçlarının karşılaştığı andan arka uçlarının ayrıldığı ana kadar kaç saniye geçer?

A) 6
B) 10
C) 15
D) 30
E) 50
---
Zıt yönde bağıl sürat 18 + 12 = 30 m/s'dir. Tamamen ayrılmak için bağıl yol 120 + 180 = 300 m'dir. Süre 300/30 = 10 s.

Aynı yönde gitselerdi bağıl sürat 6 m/s ve süre 50 s olurdu; bu sonuç çeldirici olarak verilmiştir. Yalnız bir trenin boyunu alan öğrenci 4 ya da 6 s gibi sonuçlar bulur. **Doğru cevap: B.**
:::

### Yağmur problemleri

Rüzgârsız havada yağmur yere göre düşey düşer. Hareketli bir araçtaki yolcuya göre ise damlaların hızına, aracın hızının tersi kadar yatay bileşen eklenir. Bu yüzden yolcu damlaları **önden eğik** gelirken görür. Damlanın düşeyle yaptığı açı için:

tanα = v(araç)/v(damla) (rüzgârsız hâlde)

Rüzgâr varsa önce damlanın yere göre hızı bileşenleriyle (yatay rüzgâr bileşeni + düşey düşme bileşeni) yazılır, sonra aracın hızı çıkarılır.

:::ornek Örnek 11 — Damlaların görünme açısı
Rüzgârsız havada duran bir araçtaki yolcu yağmur damlalarını düşey olarak 10 m/s hızla düşüyor görmektedir. Araç 10√3 m/s hızla hareket etmeye başlarsa yolcu damlaları düşeyle kaç derecelik açı yapacak biçimde görür?

A) 30
B) 37
C) 45
D) 53
E) 60
---
Yolcuya göre damla hızının yatay bileşeni 10√3 m/s (aracın tersine), düşey bileşeni 10 m/s'dir. Düşeyle yapılan açı için tanα = yatay/düşey = 10√3/10 = √3 → α = 60°.

30° sonucu, oranı ters kurmaktan, yani açıyı yatayla ölçmekten doğar. Sorunun "düşeyle" ifadesi hangi kenarın karşı kenar olduğunu belirler. **Doğru cevap: E.**
:::

### Rüzgâr ve uçak

Uçak havaya göre belirli bir süratle uçar; rüzgâr havayı yere göre taşır. Uçak belirli bir yere gitmek istiyorsa, burnunu rüzgârı dengeleyecek biçimde çevirir. Bu durumda havaya göre hız bileşke değil, **hipotenüstür**; yere göre hız dik kenardır.

**Sınav ipucu:** Hareketli ortam sorularında "kime göre?" sorusunu her hız için yazın: havaya göre, suya göre, trene göre. Hangi hızın hipotenüs olduğunu bu etiketler belirler.

## 8. Nehir Problemleri

Nehir problemleri, bağıl hareketin en sistemli uygulamasıdır. Üç hız vardır:

- v(k): kayığın (yüzücünün) **suya göre** hızı; kayığın motor ya da kürek gücüyle kazandığı hız
- v(a): akıntı hızı; suyun **yere göre** hızı
- v(yer): kayığın **yere göre** hızı = v(k) + v(a) (vektörel)

### Hareketlerin bağımsızlığı

Kıyıya dik ve kıyıya paralel hareketler birbirinden bağımsızdır. Bu ilkeden iki temel bağıntı çıkar:

- Karşıya geçme süresi: t = d / v(dik). Yalnızca kayığın suya göre hızının **kıyıya dik bileşenine** bağlıdır; akıntı hızı süreyi değiştirmez.
- Kıyı boyunca sürüklenme: x = [v(a) + v(k, paralel)]·t. Kayık akıntıya karşı yönelmişse paralel bileşen akıntıdan çıkarılır.

### Üç temel senaryo

1. **En kısa süre:** Kayık kıyıya dik yönelir. t(min) = d/v(k). Sürüklenme x = v(a)·d/v(k).
2. **En kısa yol (tam karşıya çıkış):** v(k) > v(a) ise kayık akıntıya karşı eğik yönelir; paralel bileşen akıntıyı dengeler. Dik bileşen √(v(k)² − v(a)²) olur ve süre en kısa süreden uzundur.
3. **v(k) < v(a):** Kayık tam karşıya çıkamaz. Sürüklenmenin en az olması için kayığın suya göre hızı, yere göre hıza dik olmalıdır; bu durumda yere göre hızın kıyıyla yaptığı açı için sinφ = v(k)/v(a) olur.

:::ornek Örnek 12 — Süre ve sürüklenme
Genişliği 200 m olan bir nehirde akıntı hızı 4 m/s'dir. Suya göre 10 m/s hızla kıyıya dik yönelen bir motorbot karşı kıyıya, hareket noktasının tam karşısından kaç metre uzakta çıkar?

A) 40
B) 50
C) 80
D) 100
E) 200
---
Geçiş süresi yalnız dik bileşene bağlıdır: t = 200/10 = 20 s. Bu sürede akıntı motorbotu 4·20 = 80 m sürükler.

50 m sonucu, süreyi akıntı hızıyla bulup sürüklenmeyi motor hızıyla hesaplamaktan (200/4 = 50 s gibi karışık işlemlerden) doğar. Akıntı kıyıya paralel olduğundan geçiş süresine hiçbir katkısı yoktur. **Doğru cevap: C.**
:::

:::ornek Örnek 13 — Tam karşıya geçiş
Genişliği 240 m, akıntı hızı 5 m/s olan bir nehirde suya göre sürati 13 m/s olan bir kayık hareket noktasının tam karşısına çıkacak biçimde yönlendiriliyor. Geçiş kaç saniye sürer?

A) 12
B) 18
C) 20
D) 24
E) 48
---
Paralel bileşen akıntıyı dengelemeli: 5 m/s akıntıya karşı. Dik bileşen √(169 − 25) = 12 m/s. Süre 240/12 = 20 s.

240/13 ≈ 18,5 s, kayık kıyıya dik yönelseydi elde edilecek en kısa süredir; tam karşıya çıkış bundan daha uzun sürer. 240/18 ve 240/8 gibi hızları toplayıp çıkaran işlemler anlamsızdır. **Doğru cevap: C.**
:::

### Suya bağlı referans sistemi

Akıntıdaki iki cisim (iki kayık, kayık ve şişe, iki yüzücü) arasındaki ilişki soruluyorsa, gözlemciyi suya bağlamak akıntıyı tamamen yok eder. Suya göre şişe durur; kayıklar yalnız suya göre hızlarıyla hareket eder. Böylece karşılaşma süreleri, akıntı hızından bağımsız bulunur. Akıntı hızı yalnızca kıyıya göre konum sorulduğunda devreye girer.

:::ornek Örnek 14 — Suya bırakılan mantar
Akıntı hızının 2 m/s olduğu bir nehirde bir iskeleden ayrılan kayık, ayrıldığı anda suya bir mantar parçası düşürüyor. Kayık suya göre 5 m/s hızla 70 s boyunca akıntıya karşı gidiyor, sonra suya göre aynı süratle geri dönüyor. Kayık mantara ulaştığında mantar iskeleden kaç metre aşağıdadır?

A) 140
B) 210
C) 280
D) 350
E) 490
---
Suya bağlı gözlemciye göre mantar durur; kayık 70 s uzaklaşmış, aynı süratle dönerken de 70 s harcar. Toplam süre 140 s'dir. Bu sürede mantar akıntıyla 2·140 = 280 m sürüklenir.

140 m sonucu yalnız dönüş süresini, 350 ve 490 ise kayığın hızını işleme katan karmaşık hesaplardır. Kayığın sürati sonucu hiç etkilemez; bu, suya bağlı referans sisteminin gücünü gösterir. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata: En kısa süre ile en kısa yolu karıştırmak
Kıyıya dik yönelen kayık **en kısa sürede** geçer ama sürüklenir. Tam karşıya çıkan kayık **en kısa yoldan** gider ama daha uzun sürer. İki koşul aynı anda ancak akıntı yoksa sağlanır. Ayrıca "akıntı artınca geçiş uzar" düşüncesi yanlıştır; dik yönelmede süre akıntıdan bağımsızdır.
:::

**Sınav ipucu:** Nehir sorusunda önce kayığın suya göre hızını kıyıya dik ve paralel bileşenlere ayırın; süreyi dikten, sürüklenmeyi paralelden hesaplayın. Bu iki satır, soruların büyük çoğunluğunu çözer.

## 9. Özet Tablo

| Konu | Bağıntı / Kural |
|---|---|
| Bileşke | R² = A² + B² + 2AB·cosθ |
| Bileşke aralığı | ∣A − B∣ ≤ R ≤ A + B |
| Eşit iki vektör | R = 2A·cos(θ/2) |
| Fark | ∣A − B∣² = A² + B² − 2AB·cosθ |
| Diklik koşulu | ∣A + B∣ = ∣A − B∣ |
| Bileşenler | Fx = F·cosθ, Fy = F·sinθ |
| Denge | ΣFx = 0, ΣFy = 0 (kapalı çokgen) |
| Bağıl hız | v(LK) = v(L) − v(K) |
| Hareketli ortam | v(yer) = v(ortama göre) + v(ortam) |
| Nehirde süre | t = d / v(dik) |
| Sürüklenme | x = [v(a) ± v(k, paralel)]·t |
| Tam karşıya | v(dik) = √(v(k)² − v(a)²) |

:::akilda Akılda kalsın
Vektörler sayı gibi toplanmaz; açı küçüldükçe bileşke büyür. Eşit iki vektör 120° ile birinin kendisini, eşit üç vektör 120° ile sıfırı verir. Bağıl hızda **gözlenen eksi gözlemci** kuralı değişmez. Nehirde süre yalnız dik bileşene bağlıdır; akıntı süreyi değil, sürüklenmeyi değiştirir. Akıntıdaki iki cisim arasındaki ilişkiler suya bağlı gözlemciyle, akıntı yokmuş gibi çözülür.
:::

**Sınav ipucu:** Bu tabloyu kâğıda ezbere yazabilecek düzeye gelin; AYT'de bu bağıntılar genellikle sorunun yalnızca bir adımıdır ve hızlı hatırlanmaları gerekir.

## 10. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık karşılaşılan soru tipleri

1. **Birim kareli vektör şekilleri:** Birkaç vektör verilir; bileşke, fark ya da k₁A + k₂B gibi bir kombinasyon istenir. Bileşenleri kare sayarak okuyun.
2. **Bileşke aralığı ve açı yorumu:** "Hangisi olamaz?", "açı artırılırsa bileşke nasıl değişir?" türü sorular.
3. **Denge soruları:** İple asılı cisimler, üç kuvvetle dengedeki nokta; bileşen denklemleri ya da kuvvet üçgeni.
4. **Üç gözlemcili bağıl hareket:** Bağıl hızlar verilir, başka bir çift arasındaki bağıl hız istenir.
5. **Konum-zaman ya da hız-zaman grafikleriyle bağıl hareket:** Grafikten hızlar okunur, bağıl hız ya da bağıl hızın sıfır olduğu an sorulur.
6. **Yağmur ve rüzgâr:** Açı ile hız ilişkisi, damlanın görünen yönü.
7. **Nehir:** Süre, sürüklenme, iki kayığın karşılaşması, tam karşıya geçiş, akıntıdaki şişe.

### Strateji önerileri

- **Pozitif yön belirleyin:** Her soruda ilk iş bir yönü pozitif seçmek ve hızları işaretle yazmaktır.
- **"Kime göre?" etiketi:** Her hız değerinin yanına "yere göre", "suya göre" gibi bir not düşün; hipotenüsü yanlış seçme hatası ortadan kalkar.
- **Fazladan bilgiyi tanıyın:** Nehir karşılaşma sorularında akıntı hızı, üç araçlı sorularda üçüncü aracın hızı çoğu zaman gereksizdir.
- **Uç durum kontrolü:** Akıntı sıfır olsaydı ya da açı 0° olsaydı sonucun ne olacağını düşünmek, bulduğunuz cevabın mantıklı olup olmadığını gösterir.
- **Seçenek okuma:** ÖSYM seçeneklerinde doğru büyüklüğün ters yönlüsü, hızların cebirsel toplamı ve farkı sık bulunur; bunları hesaplamadan önce tanımak zaman kazandırır.

### Çalışma önerisi

Bu konuyu, iki boyutlu hareket (atışlar) ve momentum konularından önce tamamlayın. Bileşenlere ayırma becerisi eğik atışta, vektörel toplama ise iki boyutlu çarpışmalarda doğrudan kullanılır. Her gün birim kareli iki şekil sorusu ve bir nehir sorusu çözmek, işlem hızını kısa sürede artırır.

**Sınav ipucu:** Bu konu tek başına bir ya da iki soru getirse de AYT Fiziğin mekanik bölümünde neredeyse her sorunun içinde gizlidir; vektör işlemlerinde kazandığınız hız, tüm testteki zaman yönetiminizi belirler.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Fizik Dersi Öğretim Programı'nın kuvvet ve hareket ünitesindeki vektörler ve bağıl hareket kazanımları (ağırlıkla 11. sınıf) ile ÖSYM YKS AYT Fizik testinin kapsamı esas alınarak hazırlanmıştır. Türkiye Yüzyılı Maarif Modeli ile yenilenen programda ünite adları ve sınıf düzeyi dağılımı değişebileceğinden güncel öğretim programı ve ÖSYM kılavuzu izlenmelidir. Lami teoremi programın zorunlu içeriği olmayıp tamamlayıcı bilgi olarak verilmiştir. Örnek soruların tamamı özgündür; sayısal sonuçlar ayrıca hesaplanarak denetlenmiştir.
:::
