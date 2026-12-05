:::bilgi Bu konuda neler öğreneceksiniz?
- Basit makinenin ne olduğunu, hangi kolaylıkları sağladığını ve neden işten ya da enerjiden kazanç sağlamadığını
- Kaldıracın kısımlarını, denge bağıntısını ve üç kaldıraç türünü günlük hayattan örneklerle
- Sabit makara, hareketli makara ve palangada kuvvet ile ip çekme miktarını
- Eğik düzlem, vida ve kamanın aynı ilkeye nasıl dayandığını
- Çıkrık, dişli çark ve kasnak sistemlerinde kuvvet, yön ve tur sayısı ilişkilerini
- Bileşik makineleri çözümlemeyi ve basit bir mekanizma tasarlama sürecini
- LGS'de deney, tablo ve görsel yorumlamaya dayalı soruların çözüm stratejilerini
:::

## 1. Temel Kavramlar: Kuvvet, İş ve Basit Makine

Gündelik hayatta "iş" kelimesini her türlü çaba için kullanırız. Fen bilimlerinde ise **iş**, bir cisme uygulanan kuvvetin o cismi kuvvet doğrultusunda yer değiştirmesiyle yapılır. Kuvvet uygulanıyor ama cisim yer değiştirmiyorsa (örneğin duvarı ittiğimizde) fen bilimleri anlamında iş yapılmaz. Yapılan iş şu bağıntıyla hesaplanır:

**İş = Kuvvet × Yol** (kuvvet newton (N), yol metre (m) cinsinden alınırsa iş joule (J) cinsinden bulunur.)

Bu bağıntı, basit makinelerin "sihrini" anlamanın anahtarıdır. 100 N ağırlığındaki bir kutuyu 1 m yükseğe kaldırmak için yapılması gereken iş 100 N × 1 m = 100 J'dür. Bu işi ister doğrudan kaldırarak, ister bir rampadan iterek yapalım; kutunun kazandığı enerji değişmez. Değişen, **kuvvet ile yolun paylaşılma biçimidir**: Daha küçük kuvvet uygularsak daha uzun yol almamız gerekir.

### Basit makine nedir?

**Basit makineler**, kuvvetin büyüklüğünü, yönünü ya da uygulama noktasını değiştirerek iş yapmayı kolaylaştıran araçlardır. Tek parça ya da az sayıda parçadan oluşurlar. Bir basit makine dört farklı biçimde kolaylık sağlayabilir:

| Sağlanan kolaylık | Açıklama ve örnek |
|---|---|
| Kuvvetin büyüklüğünü değiştirme | Daha küçük kuvvetle büyük yükü dengeleme (el arabası, hareketli makara) |
| Kuvvetin yönünü değiştirme | İpi aşağı çekerek yükü yukarı kaldırma (bayrak direğindeki sabit makara) |
| Kuvvetin uygulama noktasını değiştirme | Kuvveti uzaktan ya da daha uygun bir noktadan uygulama (maşa ile kömür tutma) |
| Yoldan ve hızdan kazanç | Elin küçük hareketiyle uç noktanın büyük ve hızlı hareket etmesi (olta, cımbız) |

### Basit makinelerin "altın kuralı"

Basit makineler **işten ve enerjiden kazanç sağlamaz.** Sürtünmenin ve makine parçalarının ağırlığının önemsiz olduğu ideal bir sistemde, kuvvetin yaptığı iş yükün kazandığı enerjiye eşittir. Bu nedenle:

- **Kuvvetten kazanç sağlanıyorsa yoldan kayıp vardır.** (Kuvvet yarıya iniyorsa yol iki katına çıkar.)
- **Yoldan (ve hızdan) kazanç sağlanıyorsa kuvvetten kayıp vardır.**
- Hem kuvvetten hem yoldan aynı anda kazanç sağlayan bir basit makine **yoktur.**

Gerçek makinelerde sürtünme ve parçaların ağırlığı nedeniyle uygulanan kuvvetin yaptığı işin bir bölümü ısıya ve parçaları hareket ettirmeye harcanır. Bu yüzden gerçek bir makineyle yapılan iş, ideal duruma göre **biraz daha fazladır**; asla daha az değildir. Sınav sorularında aksi belirtilmedikçe sürtünme ve makara, kaldıraç, ip ağırlıkları **önemsiz** kabul edilir.

### Kuvvet kazancı

Bir basit makinenin kuvveti ne kadar büyüttüğünü gösteren sayıya **kuvvet kazancı** denir:

**Kuvvet kazancı = Yük / Uygulanan kuvvet**

| Kuvvet kazancı | Anlamı |
|---|---|
| 1'den büyük | Kuvvetten kazanç vardır (yük, kuvvetten büyüktür); yoldan kayıp vardır |
| 1'e eşit | Kuvvetten kazanç da kayıp da yoktur; genellikle yalnızca yön değişir |
| 1'den küçük | Kuvvetten kayıp vardır; buna karşılık yoldan ve hızdan kazanç sağlanır |

Kuvvet kazancı birimsiz bir sayıdır, çünkü newtonun newtona bölünmesiyle elde edilir. Örneğin 600 N'luk yükü 150 N kuvvetle dengeleyen makinenin kuvvet kazancı 600 / 150 = 4'tür.

:::dikkat Sık yapılan hata
"Basit makineler işi azaltır" ifadesi **yanlıştır.** Basit makineler işi **kolaylaştırır**, yani gereken kuvveti azaltabilir, yönünü değiştirebilir; ama yapılan iş aynı kalır (ideal durumda) ya da sürtünme nedeniyle artar. Sınavlarda "enerjiden kazanç sağlar", "yapılan işi azaltır", "yükün ağırlığını azaltır" ifadeleri içeren seçenekler hemen elenmelidir.
:::

## 2. Kaldıraçlar

**Kaldıraç**, sabit bir nokta etrafında dönebilen sert bir çubuktur. Bir kaldıraçta üç temel nokta vardır:

- **Destek noktası:** Çubuğun etrafında döndüğü sabit nokta.
- **Kuvvet:** Bizim uyguladığımız itme ya da çekme.
- **Yük (direnç):** Kaldırılan, kesilen ya da sıkıştırılan cismin oluşturduğu kuvvet.

Kuvvetin uygulandığı noktanın desteğe uzaklığına **kuvvet kolu**, yükün desteğe uzaklığına **yük kolu** denir. Ağırlığı önemsiz bir kaldıraç dengedeyken şu eşitlik geçerlidir:

**Kuvvet × Kuvvet kolu = Yük × Yük kolu**

Bu eşitlikten çıkan sonuç çok önemlidir: **Kuvvet kolu yük kolundan ne kadar uzunsa, yükü dengelemek için gereken kuvvet o kadar küçüktür.** Kuvvet kolu yük kolunun 4 katıysa kuvvet, yükün dörtte biri kadardır. Buna karşılık elimiz, yükün aldığı yolun 4 katı kadar yol alır. Kapıyı menteşeye yakın bir noktadan itmenin zor olması, uzun saplı bir levyeyle ağır taşları oynatabilmemiz bu ilkeyle açıklanır.

### Kaldıraç türleri

Kaldıraçlar, **destek, yük ve kuvvetten hangisinin ortada** bulunduğuna göre üçe ayrılır. Sınıflandırmayı yaparken aracın kendisine değil, **kullanılış biçimine** bakmak gerekir.

**1. Destek noktası ortada olan kaldıraçlar**

Destek, kuvvet ile yükün arasındadır. Kuvvet kolu ile yük kolunun uzunluğu, desteğin konumuna göre değişebilir. Bu yüzden bu kaldıraçlarda **kuvvetten kazanç sağlanabilir de sağlanmayabilir de.** Kuvvet kolu yük kolundan uzunsa kazanç vardır; eşitse kazanç da kayıp da yoktur (eşit kollu terazi); kısaysa kuvvetten kayıp, yoldan kazanç vardır.

Örnekler: tahterevalli, makas, pense, kerpeten, eşit kollu terazi, çekicin çivi sökmeye yarayan çatallı ucu.

Makas ve pensede kesilecek ya da sıkıştırılacak cisim desteğe (perçin noktasına) ne kadar yakın konursa iş o kadar kolaylaşır. Kalın bir kartonu makasın uç kısmıyla değil, perçine yakın kısmıyla kesmeye çalışmamızın nedeni budur: yük kolu kısalır, gereken kuvvet azalır.

**2. Yük ortada olan kaldıraçlar**

Yük, destek ile kuvvetin arasındadır. Kuvvet her zaman yükten daha uzakta uygulandığı için kuvvet kolu yük kolundan **daima uzundur.** Bu nedenle bu kaldıraçlar **her zaman kuvvetten kazanç** sağlar, yoldan kayıp verir.

Örnekler: el arabası (destek tekerlek, yük kasa, kuvvet kollar), ceviz kıracağı, gazoz açacağı (destek kapağın karşı kenarı), fındık kıracağı.

**3. Kuvvet ortada olan kaldıraçlar**

Kuvvet, destek ile yükün arasında uygulanır. Kuvvet kolu yük kolundan **daima kısadır.** Bu nedenle bu kaldıraçlar **hiçbir zaman kuvvetten kazanç sağlamaz**; buna karşılık **yoldan ve hızdan kazanç** sağlar. Elimiz biraz hareket ettiğinde aracın ucu çok daha fazla ve hızlı hareket eder. Ayrıca hassas işlerde kontrol kolaylığı sunar.

Örnekler: cımbız, maşa, olta, ön kolumuz (dirsek destek, kas kuvveti dirseğe yakın bir noktadan uygulanır, yük elde), süpürgeyle süpürme, kürekle toprak atma.

| Kaldıraç türü | Kuvvet kazancı | Örnekler |
|---|---|---|
| Destek ortada | Kol uzunluklarına bağlı: olabilir ya da olmayabilir | Tahterevalli, makas, pense, kerpeten |
| Yük ortada | Her zaman vardır | El arabası, ceviz kıracağı, gazoz açacağı |
| Kuvvet ortada | Hiçbir zaman yoktur (yoldan ve hızdan kazanç) | Cımbız, maşa, olta, ön kol |

:::bilgi Biliyor muydunuz?
İnsan vücudundaki kaldıraçların çoğu kuvvet ortada olan türdendir. Ön kolu büken kas, dirsek eklemine çok yakın bir yere tutunur. Bu yüzden elimizdeki yükü tutmak için kas, yükten kat kat büyük bir kuvvet uygular. Vücut kuvvetten kaybeder ama karşılığında hız ve hareket genişliği kazanır: Kasın birkaç santimetrelik kısalması, elin geniş bir yay çizmesini sağlar.
:::

### Eşit bölmeli kaldıraç problemleri

LGS'de kaldıraç soruları çoğunlukla **eşit bölmeli** bir çubuk görseliyle sorulur. Bu sorularda uzunluk birimi yerine **bölme sayısı** kullanılır. Desteğin bir tarafında birden fazla yük varsa her yük için "yük × bölme sayısı" çarpımı ayrı ayrı bulunur ve toplanır. Denge şartı:

**Sol taraftaki (yük × uzaklık) çarpımlarının toplamı = Sağ taraftaki (yük × uzaklık) çarpımlarının toplamı**

Desteğin tam üzerine asılan bir yükün uzaklığı sıfır olduğu için dengeye bir etkisi yoktur.

:::ornek Örnek 1 — Kaldıraç türlerini yorumlama
Bir öğrenci üç aracı inceleyip destek, yük ve kuvvetin konumlarını aşağıdaki gibi not ediyor:

| Araç | Konumların sırası (bir uçtan diğerine) |
|---|---|
| K | Destek – Yük – Kuvvet |
| L | Destek – Kuvvet – Yük |
| M | Kuvvet – Destek – Yük |

Buna göre;
I. K aracıyla her zaman kuvvetten kazanç sağlanır.
II. L aracıyla kuvvetten kazanç sağlanamaz, yoldan kazanç sağlanır.
III. M aracıyla kuvvetten kazanç sağlanıp sağlanmayacağı kol uzunluklarına bağlıdır.

yargılarından hangileri doğrudur?

A) Yalnız I
B) I ve II
C) I ve III
D) II ve III
E) I, II ve III
---
K'de yük ortadadır; kuvvet kolu her zaman yük kolundan uzun olduğundan kuvvetten kazanç kesindir (I doğru; el arabası gibi). L'de kuvvet ortadadır; kuvvet kolu her zaman kısa olduğundan kuvvetten kazanç yoktur, yoldan ve hızdan kazanç vardır (II doğru; cımbız gibi). M'de destek ortadadır; kuvvet kolu yük kolundan uzunsa kazanç, kısaysa kayıp vardır (III doğru; tahterevalli gibi). Üç yargı da doğrudur. A, B, C ve D seçenekleri doğru yargılardan en az birini dışarıda bıraktığı için eksiktir. **Doğru cevap: E.**
:::

:::ornek Örnek 2 — Eşit bölmeli kaldıraçta denge
Ağırlığı önemsiz, eşit bölmeli bir çubuk tam ortasından desteklenmiştir. Desteğin solunda 2. bölmeye 30 N, 4. bölmeye 15 N ağırlığında cisimler asılmıştır. Çubuğun yatay olarak dengede kalması için desteğin sağında 3. bölmeye kaç N ağırlığında bir cisim asılmalıdır?

A) 20
B) 30
C) 40
D) 45
E) 60
---
**1. adım:** Sol tarafın toplam etkisini bulalım: 30 N × 2 = 60 ve 15 N × 4 = 60. Toplam 60 + 60 = 120.

**2. adım:** Sağ taraf için Y × 3 = 120 eşitliğini yazalım. Buradan Y = 40 N bulunur.

Çeldiricilere bakalım: 45 N, sol taraftaki yüklerin uzaklık hesaba katılmadan toplanmasıyla (30 + 15) bulunur; kaldıraçta yalnız yükler değil uzaklıklar da önemlidir. 60 N, toplam etkinin 2. bölmeye göre hesaplanmasıyla, 20 N ise 6. bölmeye göre hesaplanmasıyla bulunur. **Doğru cevap: C.**
:::

:::ornek Örnek 3 — Deney verisi yorumlama
Bir öğrenci, desteğe 20 cm uzaklıktaki 60 N'luk yükü dengelemek için kuvveti desteğe farklı uzaklıklardan uyguluyor ve dinamometreyle ölçtüğü değerleri tabloya yazıyor:

| Kuvvet kolu (cm) | Ölçülen kuvvet (N) |
|---|---|
| 20 | 60 |
| 40 | 30 |
| 60 | 20 |
| 80 | 15 |

Bu deneyle ilgili;
I. Kuvvet kolu arttıkça yükü dengelemek için gereken kuvvet azalmaktadır.
II. Her ölçümde kuvvet ile kuvvet kolunun çarpımı aynıdır.
III. Kuvvet kolu 20 cm iken kuvvetten kazanç sağlanmıştır.

yargılarından hangileri doğrudur?

A) Yalnız I
B) Yalnız III
C) I ve II
D) II ve III
E) I, II ve III
---
Tablodaki değerler incelendiğinde kuvvet kolu arttıkça kuvvetin azaldığı görülür (I doğru). Çarpımlar: 20 × 60 = 1200, 40 × 30 = 1200, 60 × 20 = 1200, 80 × 15 = 1200. Hepsi yük × yük kolu değerine (60 × 20 = 1200) eşittir (II doğru). Kuvvet kolu 20 cm iken kuvvet (60 N) yüke eşittir; kuvvet kazancı 60 / 60 = 1 olduğundan kazanç yoktur (III yanlış).

Bu deneyde **bağımsız değişken** kuvvet kolunun uzunluğu, **bağımlı değişken** ölçülen kuvvet, **kontrol edilen değişkenler** ise yükün ağırlığı ve yük kolunun uzunluğudur. Grafiği çizilseydi kuvvet kolu arttıkça kuvvetin azaldığı, eğri biçiminde ters orantılı bir ilişki görülürdü. **Doğru cevap: C.**
:::

## 3. Makaralar

**Makara**, çevresinde ip ya da zincir geçmesi için oluk bulunan, bir eksen etrafında dönebilen tekerlektir. Makaralar sabit ve hareketli olmak üzere ikiye ayrılır; ikisinin birlikte kullanılmasıyla palanga elde edilir.

### Sabit makara

Sabit makara, tavana, direğe ya da duvara bağlıdır; yalnızca kendi ekseni etrafında döner, yükle birlikte yer değiştirmez. Sabit makaraya asılı yük ile ipin ucundaki kuvvet aynı ipin iki ucudur; bu nedenle ideal durumda:

**Kuvvet = Yük** (kuvvet kazancı 1)

Sabit makara **kuvvetten kazanç sağlamaz**, yalnızca **kuvvetin yönünü değiştirir.** İpi aşağı doğru çekerek yükü yukarı kaldırabiliriz; bu, vücut ağırlığımızdan yararlanmamızı sağladığı için işi kolaylaştırır. Yük 1 m yükselirken ipin ucu da 1 m çekilir. Bayrak direği, kuyu makarası ve perde sistemleri sabit makaraya örnektir.

### Hareketli makara

Hareketli makara yüke bağlıdır ve yükle birlikte hareket eder. İpin bir ucu sabit bir noktaya bağlanır, diğer ucundan çekilir. Bu durumda yük, makaranın iki yanındaki **iki ip parçası** tarafından taşınır ve her biri yükün yarısını taşır. Makara ağırlığı önemsizse:

**Kuvvet = Yük / 2** (kuvvet kazancı 2)

Bunun bedeli yoldan kayıptır: Yükün 1 m yükselmesi için makaranın iki yanındaki ip parçalarının her birinin 1 m kısalması gerekir; bu yüzden ipin ucu **2 m** çekilmelidir. Makaranın ağırlığı önemsiz değilse makara da yükle birlikte kaldırıldığı için kuvvet, (yük + makara ağırlığı) / 2 olur.

### Palanga

Sabit ve hareketli makaraların birlikte kullanıldığı sisteme **palanga** denir. Palangada sabit makaralar genellikle kuvvetin yönünü değiştirir, hareketli makaralar ise kuvvet kazancı sağlar. İdeal bir palangada:

**Kuvvet = Yük / Yükü taşıyan ip sayısı**

Yük h kadar yükseltilecekse ipin ucu (ip sayısı × h) kadar çekilmelidir. Vinçler, inşaat ve gemi yükleme düzenekleri, ağır motorları kaldıran atölye sistemleri palangaya örnektir.

| Makara düzeneği | Kuvvet (ideal) | Yük 1 m yükselince ip çekme |
|---|---|---|
| Sabit makara | F = Y | 1 m |
| Hareketli makara | F = Y / 2 | 2 m |
| Palanga (n ip yükü taşıyor) | F = Y / n | n m |

:::dikkat Sık yapılan hata: İp sayma
Palangada "yükü taşıyan ip sayısı", **hareketli makaraya (ya da doğrudan yüke) bağlanan ip parçalarının sayısıdır.** Sabit makaralar arasında kalan ya da yalnızca sabit makaradan sarkan ip parçaları yükü taşımaz. Bir ipucu: Hareketli makaranın çevresine hayalî bir çizgi çekin ve bu çizgiyi kesen ip parçalarını sayın. İpin serbest ucu **sabit makaradan çıkıp aşağı** çekiliyorsa sayılmaz; **hareketli makaradan çıkıp yukarı** çekiliyorsa sayılır. Ayrıca makara sayısı ile ip sayısını karıştırmayın: Dört makaralı bir palangada taşıyan ip sayısı 4 olabileceği gibi 5 de olabilir.
:::

:::ornek Örnek 4 — Palangada kuvvet ve yol
Ağırlıkları önemsiz iki sabit ve iki hareketli makaradan oluşan bir palangada 480 N ağırlığındaki yük, 4 ip parçası tarafından taşınmaktadır. İpin serbest ucu aşağı doğru çekilerek yük sabit hızla 2 m yükseltiliyor.

Buna göre uygulanan kuvvet ve ipin çekilmesi gereken uzunluk aşağıdakilerden hangisinde doğru verilmiştir?

A) 120 N – 8 m
B) 120 N – 2 m
C) 240 N – 4 m
D) 480 N – 2 m
E) 60 N – 16 m
---
**1. adım (kuvvet):** F = Y / n = 480 / 4 = 120 N.

**2. adım (yol):** Yük 2 m yükselecekse her taşıyıcı ip parçası 2 m kısalmalıdır; ipin ucu 4 × 2 = 8 m çekilir.

**Kontrol (iş):** Uygulanan kuvvetin işi 120 N × 8 m = 960 J; yükün kazandığı enerji 480 N × 2 m = 960 J. Eşit oldukları için sonuç tutarlıdır; palanga işten kazanç sağlamamıştır.

B seçeneği kuvvetten kazancı doğru hesaplayıp yoldan kaybı unutur. C, palangayı tek hareketli makara gibi düşünür. D, sabit makara durumudur. E ise kuvveti ve yolu yanlış sayıda iple hesaplar. **Doğru cevap: A.**
:::

## 4. Eğik Düzlem, Vida ve Kama

### Eğik düzlem

**Eğik düzlem**, yatayla belli bir açı yapan düz yüzeydir. Ağır bir yükü dikey olarak kaldırmak yerine eğimli bir yüzey boyunca iterek ya da çekerek aynı yüksekliğe çıkarmayı sağlar. Sürtünmesiz bir eğik düzlemde:

**Kuvvet × Eğik düzlemin boyu = Yük × Yükseklik** (F × L = Y × h)

Bu bağıntı doğrudan işin korunumundan gelir: Kuvvetin yaptığı iş (F × L), yükü h yüksekliğine doğrudan kaldırmak için gereken işe (Y × h) eşittir. Eğik düzlemin boyu yükseklikten her zaman büyük olduğu için eğik düzlem **her zaman kuvvetten kazanç** sağlar ve kuvvet kazancı L / h'dir.

Bağıntıdan çıkan sonuçlar:

- **Yükseklik sabitken boy uzadıkça** (eğim azaldıkça) gereken kuvvet azalır, alınan yol artar.
- **Boy sabitken yükseklik arttıkça** (eğim arttıkça) gereken kuvvet artar.
- Hangi eğik düzlem kullanılırsa kullanılsın, yükü aynı yüksekliğe çıkarmak için yapılan iş (ideal durumda) aynıdır.

Günlük hayattan örnekler: kamyonlara yük yüklemek için kullanılan rampalar, engelli rampaları, otopark ve köprü rampaları, dağlara zikzak (dolambaçlı) olarak yapılan yollar, merdivenler. Dağ yollarının zikzaklı yapılması yolu uzatır; araçlar daha küçük kuvvetle, yani daha az zorlanarak tırmanır. Engelli rampalarının eğimini azaltmaya yönelik düzenlemeler de aynı ilkeye dayanır.

### Vida

**Vida**, bir silindirin çevresine sarılmış eğik düzlemdir. Bir kâğıttan dik üçgen kesip bir kalemin etrafına sarınca üçgenin eğik kenarının kalem üzerinde bir sarmal oluşturduğunu görürüz; vidanın dişleri bu sarmaldır.

Vidanın iki komşu dişi arasındaki uzaklığa **vida adımı** denir. Vida bir tam tur döndüğünde bir adım kadar ilerler. Buna göre:

- **Vida adımı küçüldükçe** vidayı döndürmek için gereken kuvvet azalır; ancak vidanın aynı derinliğe girmesi için daha çok tur atmak gerekir (yoldan kayıp).
- Vidayı tornavidayla çevirdiğimizde tornavida sapı da bir **çıkrık** gibi kuvvet kazancı sağlar; bu nedenle "tornavida + vida" ikilisi basit bir bileşik makinedir.

Örnekler: cıvata ve somun, kavanoz kapağı ile ağzındaki diş, ampul duyu, mengene, vidalı kriko, şişe kapakları, matkap ucu.

### Kama

**Kama**, bir ya da iki yüzü eğik düzlem biçiminde olan ve **hareket ettirilerek** kullanılan basit makinedir. Kamaya uygulanan kuvvet, eğik yüzeyler sayesinde yan yönlere doğru büyütülerek aktarılır; böylece cisim yarılır, kesilir ya da delinir. Eğik düzlemde yük eğik yüzey üzerinde hareket ederken kamada **eğik düzlemin kendisi** hareket eder.

- Kamanın ağzı **ne kadar ince ve uzunsa** aynı işi yapmak için gereken kuvvet o kadar azdır. Bıçağın ve baltanın bilenmesinin nedeni budur.
- Örnekler: balta, bıçak, keski, çivi, iğne, makasın ağızları, ön dişlerimiz, kapı takozu, pulluk ucu.

:::ornek Örnek 5 — Eğik düzlem deneyi
Bir grup öğrenci, 40 N ağırlığındaki tahta bloğu yüksekliği 50 cm olan, boyları farklı üç sürtünmesiz eğik düzlem boyunca dinamometreyle sabit hızla çekiyor:

| Eğik düzlemin boyu | Dinamometrede okunan değer |
|---|---|
| 100 cm | 20 N |
| 200 cm | 10 N |
| 250 cm | 8 N |

Bu deneyle ilgili aşağıdaki çıkarımlardan hangisi **yanlıştır**?

A) Yükseklik sabitken eğik düzlemin boyu arttıkça gereken kuvvet azalır.
B) Üç durumda da bloğu tepeye çıkarmak için yapılan iş aynıdır.
C) Bloğu doğrudan 50 cm yükseğe kaldırmak için 40 N kuvvet gerekir.
D) Boyu 250 cm olan eğik düzlemin kuvvet kazancı 5'tir.
E) Boyu en uzun olan eğik düzlem enerjiden kazanç sağlamıştır.
---
İşleri metre ve newton cinsinden hesaplayalım: 20 N × 1 m = 20 J; 10 N × 2 m = 20 J; 8 N × 2,5 m = 20 J. Bloğu doğrudan kaldırmak için de 40 N × 0,5 m = 20 J gerekir. İşlerin eşit olması B ve C'yi doğrular. Kuvvet kazancı 40 / 8 = 5'tir (D doğru). Tablo A'yı da açıkça destekler.

E yanlıştır: Uzun eğik düzlem kuvvetten kazanç sağlamış, buna karşılık yoldan kaybettirmiştir; yapılan iş değişmediğine göre enerjiden kazanç söz konusu değildir. Bu deneyde bağımsız değişken eğik düzlemin boyu, bağımlı değişken ölçülen kuvvet; kontrol edilen değişkenler bloğun ağırlığı, yükseklik ve yüzeyin cinsidir. **Doğru cevap: E.**
:::

## 5. Çıkrık

**Çıkrık**, aynı eksen etrafında birlikte dönen, yarıçapları farklı iki silindirden (ya da bir silindir ile bir koldan) oluşan basit makinedir. Kuvvet genellikle büyük yarıçaplı kısma (kol, tekerlek, sap) uygulanır; yük ise küçük yarıçaplı silindire etki eder. İdeal bir çıkrıkta:

**Kuvvet × Kolun (büyük silindirin) yarıçapı = Yük × Silindirin yarıçapı** (F × R = Y × r)

Kuvvet kazancı R / r'dir. Kol uzadıkça (R büyüdükçe) gereken kuvvet azalır; silindir kalınlaştıkça (r büyüdükçe) gereken kuvvet artar. Kol bir tam tur döndüğünde yük, silindirin çevresi kadar (2πr) yükselir; elimiz ise kolun çizdiği çemberin çevresi kadar (2πR) yol alır. R, r'den ne kadar büyükse elin aldığı yol o kadar uzundur: Kuvvetten kazanç, yoldan kayıpla ödenir.

Çıkrık prensibiyle çalışan araçlar:

- **Kuyu çıkrığı:** Kol çevrilir, ip silindire sarılarak kova yükselir.
- **Kapı kolu:** Kol uzun, içindeki mil incedir; mili parmakla çevirmek zordur, kolla çevirmek kolaydır.
- **Tornavida:** Kalın sap büyük yarıçap, ince uç küçük yarıçaptır. Sapı kalın tornavidayla vida daha kolay sıkılır.
- **Direksiyon:** Büyük simit, küçük mili kolayca döndürür.
- **Kalemtıraş (kollu), el ile çevrilen kahve ya da kıyma değirmeni, musluk başı.**

Bazı makinelerde kuvvet küçük silindire, yük büyük silindire uygulanır. Bu durumda kuvvetten kayıp, **hız ve yoldan kazanç** sağlanır. Örneğin taşıtlarda motorun döndürdüğü dingil (küçük yarıçap), çevresi büyük olan tekerleği hızla döndürür.

:::ornek Örnek 6 — Çıkrıkta kuvveti azaltma
Ali'nin kullandığı kuyu çıkrığında silindirin yarıçapı 10 cm, kolun uzunluğu 40 cm'dir. Dolu kovanın ağırlığı 200 N'dur. Ali kovayı daha küçük bir kuvvetle çekmek istiyor.

Ali aşağıdaki değişikliklerden hangisini yaparsa amacına ulaşır? (Sürtünme ve ip ağırlığı önemsizdir.)

A) Silindirin yarıçapını 20 cm yapmak
B) Kolun uzunluğunu 30 cm'ye indirmek
C) Kolun uzunluğunu 50 cm yapmak
D) Kovayı daha uzun bir ipe bağlamak
E) Silindirin yarıçapını ve kolun uzunluğunu iki katına çıkarmak
---
Başlangıçta F × 40 = 200 × 10, yani F = 50 N'dur.

C'de F × 50 = 200 × 10, buradan F = 40 N bulunur; kuvvet azalmıştır. A'da F × 40 = 200 × 20, F = 100 N olur; kuvvet artar. B'de F × 30 = 2000, F yaklaşık 66,7 N olur; kuvvet artar. D'de ipin uzunluğu bağıntıda yer almaz; kuvvet değişmez. E'de oran R / r aynı kaldığından kuvvet yine 50 N'dur. **Doğru cevap: C.**
:::

## 6. Dişli Çarklar

**Dişli çarklar**, çevrelerinde eşit aralıklı dişler bulunan ve birbirine geçerek dönme hareketini aktaran tekerleklerdir. Dişliler hareketi ve kuvveti bir milden diğerine aktarır; bunu yaparken **dönme yönünü, dönme hızını (tur sayısını) ve kuvveti** değiştirebilir.

### Yön kuralları

| Bağlantı biçimi | Dönme yönü |
|---|---|
| Birbirine doğrudan temas eden (geçmeli) dişliler | Zıt yönde |
| Zincirle bağlanan dişliler (bisiklet) | Aynı yönde |
| Aynı mile (eksene) sabitlenmiş dişliler | Aynı yönde ve aynı tur sayısında |

Birbirine sırayla temas eden bir dişli dizisinde yön her temasla değişir. Buna göre ilk dişli ile **tek numaralı sıradaki** (1., 3., 5. …) dişliler aynı yönde, **çift numaralı sıradaki** dişliler ise ters yönde döner. Bu yön kuralı diş sayılarından bağımsızdır.

### Diş sayısı ve tur sayısı

Birbirine geçen iki dişlide, bir dişlinin bir sürede geçirdiği diş sayısı diğerininkine eşit olmak zorundadır. Bu nedenle:

**Diş sayısı × Tur sayısı (birinci dişli) = Diş sayısı × Tur sayısı (ikinci dişli)**

Bu bağıntı zincirle bağlanan dişliler için de geçerlidir. Sonuç: **Diş sayısı az olan (küçük) dişli daha çok tur atar, yani daha hızlı döner.** Küçük dişliden büyük dişliye aktarımda büyük dişli yavaş döner ama milini daha büyük bir kuvvetle döndürür (kuvvetten kazanç, hızdan kayıp). Büyük dişliden küçük dişliye aktarımda ise hızdan kazanç, kuvvetten kayıp vardır.

### Özel dişli türleri

- **Konik dişliler:** Dönme eksenini (genellikle 90°) değiştirir. El matkabında kolun dönme düzlemi ile matkap ucunun dönme ekseni farklıdır; bu, konik dişlilerle sağlanır.
- **Dişli ve kremayer (dişli çubuk):** Dönme hareketini doğrusal (ileri-geri) harekete dönüştürür; bazı taşıtların direksiyon sistemlerinde kullanılır.

Dişli çarklar saatlerde, el matkabında, mikserde, bisiklet vites sisteminde, taşıtların şanzımanında ve rüzgâr türbinlerinde kullanılır.

:::dikkat Sık yapılan hata
Dişli sorularında iki ayrı soru vardır: **yön** ve **tur sayısı.** Yönü belirlerken diş sayısına bakılmaz; yalnızca bağlantı biçimine bakılır (temas zıt, zincir aynı, aynı mil aynı). Tur sayısını belirlerken ise yön önemli değildir. Aynı mildeki dişlilerin diş sayıları farklı olsa bile tur sayıları **eşittir**; bu dişliler arasında "diş × tur" eşitliği kurulmaz. Öğrencilerin en sık yaptığı hata, aynı mile bağlı dişlilere de diş × tur bağıntısını uygulamaktır.
:::

:::ornek Örnek 7 — Dişli sisteminde yön ve tur
Bir düzenekte 10 dişli A dişlisi, 30 dişli B dişlisine temas etmektedir. B dişlisi ile 12 dişli C dişlisi aynı mile sabitlenmiştir. C dişlisi ise 36 dişli D dişlisine temas etmektedir. A dişlisi saat yönünde 9 tur döndürülüyor.

Buna göre D dişlisi kaç tur ve hangi yönde döner?

A) 1 tur, saat yönünde
B) 1 tur, saat yönünün tersine
C) 3 tur, saat yönünde
D) 9 tur, saat yönünün tersine
E) 27 tur, saat yönünde
---
**1. adım (A → B, temas):** 10 × 9 = 30 × n, n = 3 tur. Temas zıt yön verdiği için B saat yönünün tersine döner.

**2. adım (B → C, aynı mil):** C de 3 tur ve B ile aynı yönde, yani saat yönünün tersine döner.

**3. adım (C → D, temas):** 12 × 3 = 36 × n, n = 1 tur. Temas yine yönü değiştirir; D saat yönünde döner.

B seçeneği yönü yanlış belirler (aynı mili de yön değiştiren bağlantı sayar). C seçeneği C–D aktarımını atlar. D ve E seçenekleri oranı ters kurar. **Doğru cevap: A.**
:::

:::ornek Örnek 8 — Bisiklette vites seçimi
Bir bisikletin ön (pedal) dişlilerinde 48 ve 36, arka dişlilerinde 12 ve 24 diş bulunmaktadır. Arka dişli ile arka tekerlek aynı mile bağlıdır. Pedalın bir tam turunda arka tekerleğin kaç tur attığı, ön dişli diş sayısının arka dişli diş sayısına bölünmesiyle bulunur.

| Ön dişli – Arka dişli | Pedalın 1 turunda tekerlek turu |
|---|---|
| 48 – 12 | 4 |
| 48 – 24 | 2 |
| 36 – 12 | 3 |
| 36 – 24 | 1,5 |

Dik bir yokuşu pedala en az kuvvet uygulayarak çıkmak isteyen bisikletli hangi dişli ikilisini seçmelidir?

A) 48 – 12
B) 48 – 24
C) 36 – 12
D) 36 – 24
E) Hangisi seçilirse seçilsin kuvvet değişmez.
---
Pedalın bir turunda tekerlek ne kadar az tur atarsa bisiklet her pedal turunda o kadar az yol alır; buna karşılık pedala uygulanması gereken kuvvet o kadar azalır. Bu, "hızdan ve yoldan kayıp, kuvvetten kazanç" durumudur. En küçük oran (1,5) 36 – 24 ikilisindedir. 48 – 12 ise düz yolda hızlı gitmek için uygundur ama pedalı çevirmek en çok kuvveti gerektirir. E seçeneği yanlıştır, çünkü dişli oranı değiştikçe pedala uygulanması gereken kuvvet değişir. **Doğru cevap: D.**
:::

## 7. Kasnaklar

**Kasnaklar**, çevreleri dişsiz olan ve birbirine **kayışla** bağlanarak hareket aktaran tekerleklerdir. Dişlilerden farkı, hareketin dişlerle değil kayış ile kasnak yüzeyi arasındaki sürtünmeyle aktarılmasıdır. Bu nedenle kasnak sistemleri daha sessiz çalışır, uzak mesafelere hareket aktarabilir; ancak aşırı yükte kayış **kayabilir.**

### Yön ve tur kuralları

- **Düz kayışla** bağlanan kasnaklar **aynı yönde** döner.
- **Çapraz kayışla** bağlanan kasnaklar **zıt yönde** döner.
- **Aynı mile** bağlı kasnaklar aynı yönde ve aynı tur sayısında döner.

Kayış kaymadan hareket ediyorsa iki kasnağın çevresinden aynı uzunlukta kayış geçer. Bu nedenle:

**Yarıçap × Tur sayısı (birinci kasnak) = Yarıçap × Tur sayısı (ikinci kasnak)**

Küçük kasnak daha çok tur atar. Çamaşır makinesinde motor ile tambur, araç motorlarında motor mili ile yardımcı parçalar, eski tip dikiş makineleri ve değirmenler kasnak sistemlerine örnektir.

:::ornek Örnek 9 — Kasnak sistemi
K kasnağının yarıçapı 10 cm, L'ninki 20 cm, M'ninki 5 cm, N'ninki 15 cm'dir. K ile L düz kayışla bağlıdır; L ile M aynı mile sabitlenmiştir; M ile N ise çapraz kayışla bağlıdır. K kasnağı saat yönünde 6 tur döndürülüyor.

Buna göre N kasnağı kaç tur ve hangi yönde döner?

A) 1 tur, saat yönünün tersine
B) 1 tur, saat yönünde
C) 3 tur, saat yönünün tersine
D) 6 tur, saat yönünde
E) 18 tur, saat yönünün tersine
---
**K → L (düz kayış):** 10 × 6 = 20 × n, n = 3 tur; düz kayış aynı yön verir, L saat yönünde döner.

**L → M (aynı mil):** M de 3 tur, saat yönünde döner.

**M → N (çapraz kayış):** 5 × 3 = 15 × n, n = 1 tur; çapraz kayış zıt yön verir, N saat yönünün tersine döner.

B, çapraz kayışın yön değiştirdiğini gözden kaçırır. C, M → N aktarımında oranı hesaplamaz. E, oranı ters kurar (küçük kasnaktan büyüğe geçerken tur sayısı artmaz, azalır). **Doğru cevap: A.**
:::

## 8. Bileşik Makineler ve Mekanizma Tasarımı

İki ya da daha fazla basit makinenin bir araya gelerek oluşturduğu düzeneklere **bileşik makine** denir. Bileşik makineler de işten ve enerjiden kazanç sağlamaz; ancak farklı basit makinelerin avantajlarını birleştirerek büyük kuvvet kazancı, yön değişikliği ya da hız artışı sağlayabilir.

| Bileşik makine | İçerdiği basit makineler |
|---|---|
| Bisiklet | Pedal ve aynakol (çıkrık), zincirli dişliler (dişli çark), fren kolu (kaldıraç), tekerlek ve göbek (çıkrık), vidalar |
| El matkabı | Kol (çıkrık), konik dişliler (dişli çark), matkap ucu (vida ve kama) |
| Kıyma makinesi | Kol (çıkrık), helezon (vida), bıçaklar (kama) |
| Konserve açacağı | Kollar (kaldıraç), çevirme kolu (çıkrık), kesici tekerlek (kama), tırtıllı tekerlek (dişli) |
| Makas | Kollar (destek ortada kaldıraç), ağızlar (kama) |
| Vinç | Makaralar ve palanga, kancalı tambur (çıkrık), bom (kaldıraç) |

### Mekanizma tasarımı

Öğretim programı, öğrencilerin basit makinelerden yararlanarak günlük hayatta iş kolaylığı sağlayan basit bir mekanizma tasarlamasını hedefler. Tasarım sürecinde izlenecek adımlar şunlardır:

1. **Problemi tanımlama:** Hangi iş zorlaşıyor? (Örneğin balkona su kovası taşımak.)
2. **Ölçütleri ve kısıtlamaları belirleme:** Ne kadar kuvvet kazancı gerekir, maliyet, malzeme, güvenlik ve boyut sınırları nelerdir?
3. **Çözüm önerileri geliştirme:** Sabit makara mı, palanga mı, çıkrık mı? Her önerinin avantajını ve dezavantajını karşılaştırma.
4. **Model (prototip) yapma ve test etme:** Dinamometreyle kuvvet ölçme, verileri tabloya yazma.
5. **Değerlendirme ve iyileştirme:** Test sonuçlarına göre tasarımı geliştirme ve sunma.

:::ornek Örnek 10 — Bileşik makineyi çözümleme
Aşağıdaki eşleştirmelerden hangisi **yanlıştır**?

A) Bisikletin fren kolu — Kaldıraç
B) El matkabındaki konik dişliler — Dişli çark
C) Kıyma makinesinin bıçakları — Kama
D) Kıyma makinesinin helezonu — Sabit makara
E) Konserve açacağının çevirme kolu — Çıkrık
---
Kıyma makinesinin içindeki helezon (sarmal mil), bir silindir etrafına sarılmış eğik düzlem yani **vida** prensibiyle çalışır; döndükçe eti ileri doğru iter. Sabit makara, oluklu bir tekerlekten ve ipten oluşur, kuvvetin yönünü değiştirir; helezonla bir ilgisi yoktur. Diğer eşleştirmeler doğrudur: fren kolu bir kaldıraçtır, konik dişliler dönme eksenini değiştiren dişli çarklardır, bıçaklar kama, çevirme kolu ise çıkrıktır. **Doğru cevap: D.**
:::

:::dikkat Sık yapılan hata: Çıkrık mı, kaldıraç mı?
Kapı kolu, tornavida ve direksiyon **çıkrıktır**; çünkü bir eksen etrafında sürekli dönebilen, yarıçapları farklı iki kısımdan oluşur. Makas, pense, el arabası ise **kaldıraçtır.** Kuyu çıkrığında kova ipini taşıyan silindir küçük yarıçap, kol büyük yarıçaptır. Ayrıca "çıkrık her zaman kuvvetten kazanç sağlar" ifadesi genel olarak doğru değildir: Kuvvet küçük silindire uygulanırsa kuvvetten kayıp, hızdan kazanç olur.
:::

## 9. Özet Tablo

| Basit makine | Temel bağıntı (ideal) | Sağladığı avantaj |
|---|---|---|
| Kaldıraç | F × kuvvet kolu = Y × yük kolu | Türüne göre kuvvet ya da yol ve hız kazancı |
| Sabit makara | F = Y | Yalnızca yön değişikliği |
| Hareketli makara | F = Y / 2, ip 2 kat çekilir | Kuvvetten kazanç (2 kat) |
| Palanga | F = Y / n, ip n kat çekilir | Hem yön hem kuvvet kazancı |
| Eğik düzlem | F × L = Y × h | Kuvvetten kazanç (L / h) |
| Vida | Adım küçüldükçe kuvvet azalır | Büyük kuvvet kazancı, sıkıştırma |
| Kama | İnce ve uzun kama daha etkili | Kesme, yarma, delme |
| Çıkrık | F × R = Y × r | Kuvvetten kazanç (R / r) |
| Dişli çark | Diş × tur sabit | Yön, hız ve kuvvet değişimi |
| Kasnak | Yarıçap × tur sabit | Uzağa hareket aktarımı, yön ve hız değişimi |

:::akilda Akılda kalsın
**Kuvvetten kazanç = yoldan kayıp**; iş ve enerjiden kazanç **asla** yok. • Kaldıraçta **yük ortada → hep kazanç**, **kuvvet ortada → hiç kazanç yok**, **destek ortada → duruma bağlı.** • Sabit makara **yön**, hareketli makara **yarı kuvvet, iki kat ip.** • Vida ve kama, eğik düzlemin **akrabası.** • Dişli: **temas zıt, zincir aynı, aynı mil aynı.** Kasnak: **düz aynı, çapraz zıt.** • Küçük dişli ya da küçük kasnak **daha çok tur** atar.
:::

## 10. Sınava Hazırlık: Soru Tipleri ve Çözüm Stratejileri

### LGS'de karşılaşılan başlıca soru tipleri

1. **Görselden kaldıraç türü belirleme:** Görselde destek, yük ve kuvvetin yerini işaretleyin; ortadakini bulun. Aracın adına değil, görseldeki kullanımına bakın; aynı araç (örneğin levye) farklı biçimlerde kullanıldığında farklı türde olabilir.
2. **Eşit bölmeli çubuk ve makara düzenekleri:** Bölmeleri desteğe göre sayın; makara sorularında yalnızca hareketli makarayı taşıyan ipleri sayın. Sonucu "iş kontrolü" ile doğrulayın (kuvvet × ipin çekildiği yol = yük × yükseklik).
3. **Deney ve tablo yorumlama:** Bağımsız, bağımlı ve kontrol değişkenlerini belirleyin. Tablodaki çarpımları (kuvvet × kol, kuvvet × boy) kontrol edin; sabit bir çarpım ters orantıyı gösterir.
4. **Dişli ve kasnak zincirleri:** Yön ve tur sayısını ayrı ayrı izleyin. Her bağlantının altına "zıt", "aynı" ya da "aynı mil" yazmak hata riskini azaltır.
5. **"Hangisi doğru, hangisi yanlış" yargı soruları:** "Enerjiden kazanç", "işi azaltır", "yükü hafifletir" ifadeleri neredeyse her zaman yanlıştır.
6. **Tasarım ve günlük hayat soruları:** Bir sorunu en iyi hangi basit makinenin çözeceği sorulur. Yalnızca yön gerekiyorsa sabit makara, büyük kuvvet kazancı gerekiyorsa palanga ya da uzun eğik düzlem, hız gerekiyorsa kuvvet ortada kaldıraç ya da büyükten küçüğe dişli aktarımı düşünülür.

### Çalışma önerileri

- Her basit makine için bir "bağıntı kartı" hazırlayın: bağıntı, kazanç türü ve üç günlük hayat örneği.
- Evdeki araçları (makas, kapı kolu, kavanoz kapağı, bisiklet) inceleyip hangi basit makine olduklarını yazın; bu, görsel sorularda hızınızı artırır.
- Programda ağır hesaplamalara girilmediği için LGS soruları çoğunlukla oran-orantı ve bölme sayma düzeyindedir; bu yüzden işlem hızından çok kavram doğruluğuna odaklanın.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Fen Bilimleri Dersi Öğretim Programı'nın 8. sınıf "Basit Makineler" ünitesi kazanımları (basit makinelerin sağladığı avantajlar ve basit bir mekanizma tasarlama) ve LGS kapsamı esas alınarak, temel fizik bilgileri doğrultusunda özgün olarak hazırlanmıştır. Tüm bağıntılar sürtünmesiz ve parça ağırlıklarının önemsiz olduğu ideal sistemler için geçerlidir. Örnek sorular özgündür.
:::
