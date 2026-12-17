:::bilgi Bu konuda neler öğreneceksiniz?
- Üçgenlerde benzerlik kavramı; AA, KAK ve KKK benzerlik kuralları
- Benzerlik oranının uzunluklara, çevreye ve alana etkisi
- Temel orantı (Tales) teoremi, paralel doğrular ve kelebek benzerliği
- Orta taban ve orta noktalar üçgeni
- Üçgenin alanı: taban–yükseklik, sinüslü alan, Heron formülü ve A = r·u
- Alan oranları: ortak yükseklik, ortak açı, paralel doğrular
- İç ve dış açıortay teoremleri, açıortay uzunluğu
- Kenarortay, ağırlık merkezi, kenarortay uzunluğu bağıntısı
- Oran bulma soruları için Menelaus teoremi ve kütle noktası yöntemi
:::

Benzerlik, geometrinin en verimli düşünme aracıdır. Bir şeklin içinde birbirine benzer iki üçgen bulduğunuz anda, bilinmeyen uzunlukların neredeyse tamamı tek bir orantıyla ortaya çıkar. Alan bağıntıları ise uzunluk bilmeden alan karşılaştırmayı sağlar. TYT'de paralel doğru–oran, alan oranı ve ağırlık merkezi soruları sık görülür; AYT'de bunlara açıortay ve kenarortay uzunlukları ile oran teoremleri eklenir. KPSS, ALES ve DGS'nin sayısal bölümlerinde de benzerlik ve alan oranı soruları bu konunun temel düzeyinde sorulur. Şekilleri sözle tarif ettiğimiz için her örneği okurken kâğıda çizmeniz önemlidir.

## 1. Benzerlik Kavramı ve Kuralları

### Tanım

Karşılıklı açılarının ölçüleri eşit ve karşılıklı kenarlarının uzunlukları orantılı olan iki üçgene **benzer üçgenler** denir ve ABC ∼ DEF biçiminde gösterilir. Bu yazımda köşelerin sırası önemlidir: A ↔ D, B ↔ E, C ↔ F eşleşir. Karşılıklı kenarların oranı **benzerlik oranı** (k) olarak adlandırılır:

|AB|/|DE| = |BC|/|EF| = |AC|/|DF| = k

Eş üçgenler, benzerlik oranı 1 olan benzer üçgenlerdir.

### Benzerlik kuralları

Benzerliği göstermek için altı koşulun hepsine gerek yoktur; aşağıdaki kurallardan biri yeterlidir:

| Kural | Koşul |
|---|---|
| AA (Açı–Açı) | İki açı karşılıklı eşittir (üçüncü açı kendiliğinden eşit olur) |
| KAK (Kenar–Açı–Kenar) | İki kenar orantılı ve bu kenarlar arasındaki açılar eşit |
| KKK (Kenar–Kenar–Kenar) | Üç kenar karşılıklı orantılı |

Kenarları karşılıklı paralel ya da karşılıklı dik olan üçgenler de benzerdir, çünkü açıları eşittir. Buna karşılık "iki kenar orantılı ve bunlardan birinin karşısındaki açı eşit" (KKA) koşulu benzerlik için yeterli değildir.

### Ortak açılı benzerlik

Sınavda en çok kullanılan benzerlik, bir açısı ortak olan iç içe üçgenlerdir. ABC üçgeninde D noktası [AC] üzerinde ve m(ABD) = m(ACB) ise ABD ile ACB üçgenleri A açısını ortak paylaşır ve AA kuralıyla benzerdir. Bu durumda karşılık gelen kenarlardan **|AB|² = |AD|·|AC|** bağıntısı çıkar. Öklit bağıntıları da bu tür bir benzerliğin özel hâlidir.

:::ornek Örnek 1 — Ortak açılı benzerlik
ABC üçgeninde D noktası [AC] üzerindedir ve m(ABD) = m(ACB)'dir. |AD| = 4 cm ve |AC| = 9 cm olduğuna göre |AB| kaç cm'dir?

A) 5
B) 6
C) 13/2
D) √13
E) 36/9
---
ABD ve ACB üçgenlerinde A açısı ortaktır ve m(ABD) = m(ACB) verilmiştir; AA kuralıyla ABD ∼ ACB. Köşe eşlemesi A ↔ A, B ↔ C, D ↔ B'dir. Buradan |AB|/|AC| = |AD|/|AB|, yani |AB|² = 4·9 = 36 ve |AB| = **6** cm, yanıt **B**.

13/2 seçeneği iki uzunluğun aritmetik ortalamasıdır; doğru sonuç geometrik ortalamadır. E seçeneğindeki 36/9 = 4 ise |AB|²'yi |AC|'ye bölmektir.
:::

:::dikkat Sık yapılan hata: köşe eşlemesini sıraya göre yapmak
Benzer üçgenlerde kenarlar, harflerin yazılış sırasına göre değil **eşit açılara göre** eşleştirilir. Ortak açılı ve ters yerleşmiş üçgenlerde (Örnek 1'deki gibi) küçük üçgenin bir kenarı büyük üçgenin "beklenmedik" bir kenarına karşılık gelir. Önce eşit açıları işaretleyin, sonra "eşit açıların karşısındaki kenarlar orantılıdır" kuralıyla kenarları eşleyin.
:::

**Sınav ipucu:** Soruda iki açının eşit olduğu söyleniyor ama paralellik yoksa, büyük olasılıkla ortak açılı ters benzerlik vardır. Eşit açıların karşısındaki kenarları eşleyip orantıyı tek satırda kurun.

## 2. Benzerlik Oranının Sonuçları

Benzerlik oranı k olan iki üçgende:

- Tüm **uzunluklar** k oranındadır: kenarlar, çevreler, yükseklikler, kenarortaylar, açıortaylar, iç ve çevrel çember yarıçapları.
- **Alanlar** k² oranındadır.
- Açılar eşittir; açıların oranı her zaman 1'dir.

Katı cisimlerde benzer cisimlerin hacimleri k³ oranındadır; bu bilgi üçgenlerde kullanılmaz ama şıklarda sık sık çeldirici olarak karşınıza çıkar.

:::ornek Örnek 2 — Alan oranından uzunluk oranına
İki benzer üçgenin alanları 12 cm² ve 75 cm²'dir. Büyük üçgenin bir kenarortayı 15 cm olduğuna göre küçük üçgende buna karşılık gelen kenarortay kaç cm'dir?

A) 6
B) 12/5
C) 5
D) 36/5
E) 3
---
Alanlar oranı 12/75 = 4/25'tir. Benzerlik oranı bunun kareköküdür: k = 2/5. Kenarortay bir uzunluk olduğundan küçük kenarortay 15·2/5 = **6** cm, yanıt **A**.

12/5 seçeneği alan oranını doğrudan uzunluğa uygulamaktır: 15·4/25. Alan oranından uzunluk oranına geçerken karekök almak bu sorunun tek kritik adımıdır.
:::

**Sınav ipucu:** "Alan" ve "uzunluk" sözcüklerinin altını çizin. Verilen alan, istenen uzunluksa karekök; verilen uzunluk, istenen alansa kare alınır. İki adımda karışıklık olmaması için oranı her zaman küçük/büyük biçiminde yazın.

## 3. Temel Orantı Teoremi, Paralel Doğrular ve Kelebek

### Temel orantı (Tales) teoremi

ABC üçgeninde D ∈ [AB], E ∈ [AC] ve [DE] ∥ [BC] ise ADE ∼ ABC'dir ve:

- |AD|/|AB| = |AE|/|AC| = |DE|/|BC| (parça–bütün oranı; taban buraya girer)
- |AD|/|DB| = |AE|/|EC| (parça–parça oranı; taban buraya **girmez**)

Teoremin karşıtı da doğrudur: |AD|/|DB| = |AE|/|EC| ise [DE] ∥ [BC]'dir.

Genel biçimiyle, **paralel doğrular** kendilerini kesen iki doğru üzerinde orantılı parçalar ayırır. d₁ ∥ d₂ ∥ d₃ doğruları iki keseni kesiyorsa birinci kesendeki parçaların oranı ikinci kesendekilerin oranına eşittir.

:::ornek Örnek 3 — Bilinmeyenli temel orantı
ABC üçgeninde D ∈ [AB], E ∈ [AC] ve [DE] ∥ [BC]'dir. |AD| = 4 cm, |DB| = x cm, |AE| = (x − 2) cm ve |EC| = 6 cm olduğuna göre |AB| kaç cm'dir?

A) 8
B) 9
C) 10
D) 12
E) 14
---
Parça–parça oranı: 4/x = (x − 2)/6 → x(x − 2) = 24 → x² − 2x − 24 = 0 → (x − 6)(x + 4) = 0. Uzunluk pozitif olduğundan x = 6. |AB| = 4 + 6 = **10** cm, yanıt **C**.

x = 6'yı bulup |DB|'yi yanıt sanmak sık görülen bir hatadır; soru |AB|'yi istemektedir. Denetim: |AE| = 4, |EC| = 6 ve 4/6 = 4/6.
:::

### Kelebek benzerliği

[AD] ve [BC] doğru parçaları E'de kesişiyor ve [AB] ∥ [CD] ise ABE ∼ DCE olur. İç ters açılar ve ters açılar eşittir. Bu şekil yamukta köşegenler çizildiğinde de oluşur: yamuğun paralel kenarları ve köşegenlerin kesişim noktası iki benzer üçgen verir; benzerlik oranı tabanların oranıdır. Yan taraftaki iki üçgenin alanları ise birbirine eşittir.

:::ornek Örnek 4 — Yamukta kelebek
ABCD yamuğunda [AB] ∥ [DC], |AB| = 12 cm, |DC| = 4 cm ve yamuğun yüksekliği 8 cm'dir. Köşegenler E noktasında kesiştiğine göre ABE üçgeninin alanı kaç cm²'dir?

A) 24
B) 32
C) 36
D) 48
E) 64
---
ABE ∼ CDE ve oran |AB|/|CD| = 3'tür. E'den iki tabana olan uzaklıklar da 3 : 1 oranındadır ve toplamları 8 cm'dir: E'nin [AB]'ye uzaklığı 6 cm. A(ABE) = 12·6/2 = **36** cm², yanıt **C**.

48 seçeneği yüksekliğin tamamını (8) kullanmaktan doğar; o değer ABC üçgeninin alanıdır. 24 ise yüksekliği ikiye bölmektir.
:::

### Orta taban

Üçgende iki kenarın orta noktalarını birleştiren doğru parçasına **orta taban** denir. Orta taban üçüncü kenara paraleldir ve onun **yarısıdır**. Üç orta taban çizildiğinde oluşan orta noktalar üçgeni, asıl üçgeni dört eş üçgene ayırır; çevresi asıl üçgenin yarısı, alanı dörtte biridir.

**Sınav ipucu:** Parça–bütün ve parça–parça oranlarını aynı denklemde karıştırmayın. Taban (|DE| ya da |BC|) işin içindeyse mutlaka parça–bütün oranı kullanılır.

## 4. Üçgenin Alanı ve Alan Bağıntıları

### Alan formülleri

| Bilinenler | Alan |
|---|---|
| Bir kenar ve ona ait yükseklik | a·h/2 |
| İki kenar ve aradaki açı | (1/2)·b·c·sin A |
| Üç kenar (u yarı çevre) | √(u(u − a)(u − b)(u − c)) |
| Yarı çevre ve iç teğet yarıçap | r·u |
| Dik üçgende dik kenarlar | b·c/2 |

Sinüslü alan formülünden önemli bir sonuç çıkar: iki kenarı sabit olan üçgenin alanı, aradaki açı 90° olduğunda **en büyük** olur. Ayrıca sin A = sin (180° − A) olduğundan 30° ve 150° açılar aynı alanı verir.

:::ornek Örnek 5 — Geniş açıyla alan
ABC üçgeninde |AB| = 6 cm, |AC| = 8 cm ve m(BAC) = 150°'dir. ABC üçgeninin alanı kaç cm²'dir?

A) 12
B) 12√3
C) 24
D) 24√3
E) 6
---
Alan = (1/2)·6·8·sin 150° = 24·(1/2) = **12** cm², yanıt **A**.

Trigonometri kullanmadan: [AC] doğrusu A'dan öteye uzatılır, B'den bu uzantıya dikme indirilir. Dış açı 30° olduğundan dikme 30°'nin karşısındadır ve |AB|/2 = 3 cm'dir. Alan 8·3/2 = 12. 12√3 seçeneği sin 150°'yi √3/2 almaktır.
:::

:::ornek Örnek 6 — Heron formülü
Kenar uzunlukları 7 cm, 8 cm ve 9 cm olan üçgenin alanı kaç cm²'dir?

A) 12√5
B) 24√5
C) 6√5
D) 28
E) 36
---
Yarı çevre u = (7 + 8 + 9)/2 = 12. A = √(12·5·4·3) = √720 = √(144·5) = **12√5** cm², yanıt **A**.

24√5 seçeneği yarı çevre yerine çevreyi kullanmaya benzer bir ölçek hatasıdır. Heron formülünde her çarpan "yarı çevre eksi bir kenar"dır; ilk çarpan u'nun kendisidir.
:::

### Alan oranları

Uzunluk bilmeden alan karşılaştırmanın üç temel aracı vardır:

1. **Ortak yükseklik:** Tabanları aynı doğru üzerinde, tepe noktası ortak üçgenlerin alanları tabanlarıyla orantılıdır. ABC'de D ∈ [BC] ise A(ABD)/A(ADC) = |BD|/|DC|.
2. **Ortak taban:** Tabanı ortak üçgenlerin alanları yükseklikleriyle orantılıdır. Tabana paralel bir doğru üzerindeki her nokta aynı yüksekliği verir; tepe noktası paralel doğru üzerinde kaydırılırsa alan değişmez.
3. **Ortak açı:** A açısı ortak olan ADE ve ABC üçgenlerinde A(ADE)/A(ABC) = (|AD|·|AE|)/(|AB|·|AC|).

:::ornek Örnek 7 — Ardışık alan oranı
ABC üçgeninde D noktası [BC] üzerinde ve |BD| : |DC| = 3 : 2'dir. E noktası [AD] üzerinde ve |AE| : |ED| = 1 : 2'dir. A(ABC) = 60 cm² olduğuna göre A(EBD) kaç cm²'dir?

A) 12
B) 18
C) 20
D) 24
E) 36
---
Önce ABD: ortak yükseklikten A(ABD) = 60·3/5 = 36 cm². ABD üçgeninde B tepe noktası, [AD] taban doğrusudur; ABE ve EBD'nin B'den yüksekliği ortaktır. A(EBD) = 36·2/3 = **24** cm², yanıt **D**.

12 seçeneği |AE| parçasının payını (1/3) almaktır; o değer A(ABE)'dir. 36 ise ikinci adımı yapmamaktır.
:::

:::dikkat Sık yapılan hata: paralellik olmadan k² kullanmak
Alanlar oranının benzerlik oranının karesi olması yalnız **benzer** üçgenler için geçerlidir. D ∈ [AB], E ∈ [AC] verilip [DE] ∥ [BC] söylenmemişse ADE ile ABC genellikle benzer değildir; bu durumda ortak açı kuralı (kenar çarpımlarının oranı) kullanılır. "Ortak açı" kuralı paralel durumda da geçerlidir ve k² sonucunu verir; bu yüzden şüphede kaldığınızda onu kullanmak güvenlidir.
:::

**Sınav ipucu:** Alan sorusunda önce "hangi iki üçgenin yüksekliği ortak?" diye sorun. Çoğu soru, bütün alanı parçalara bölüp her adımda bir oran uygulayarak iki üç satırda çözülür.

## 5. Açıortay Teoremleri

### İç açıortay

ABC üçgeninde A açısının iç açıortayı [BC]'yi D noktasında kessin. **İç açıortay teoremi:**

|BD|/|DC| = |AB|/|AC|

Yani karşı kenar, komşu kenarların oranında bölünür. Teorem, ABD ve ADC üçgenlerinin alanlarının hem tabanlarıyla (ortak yükseklik) hem de komşu kenarlarla (D'nin iki kenara uzaklığı eşit) orantılı olmasından elde edilir. Açıortay üzerindeki her nokta açının kollarına eşit uzaklıktadır.

**İç açıortay uzunluğu:** |AD|² = |AB|·|AC| − |BD|·|DC|.

Üç iç açıortay, **iç teğet çemberin merkezinde** kesişir. Bu nokta üç kenara eşit uzaklıktadır; uzaklık iç teğet yarıçap r'dir.

:::ornek Örnek 8 — İç açıortay teoremi
ABC üçgeninde |AB| = 10 cm, |AC| = 6 cm ve |BC| = 12 cm'dir. A açısının iç açıortayı [BC]'yi D'de kesiyor. |BD| kaç cm'dir?

A) 6
B) 36/5
C) 15/2
D) 9/2
E) 8
---
|BD|/|DC| = 10/6 = 5/3. |BC| = 12 cm, 8 eşit parçaya bölünür ve her parça 3/2 cm olur. |BD| = 5·3/2 = **15/2** cm, yanıt **C**.

9/2 seçeneği |DC|'dir; oranı ters eşleştirmekten doğar. 6 ise açıortayı kenarortay sanmaktır. B'ye bitişik parça, B'ye bitişik kenar olan [AB] ile orantılıdır.
:::

:::ornek Örnek 9 — İç açıortay uzunluğu
ABC üçgeninde |AB| = 6 cm, |AC| = 12 cm ve |BC| = 9 cm'dir. A köşesinin iç açıortayı [BC]'yi D noktasında kestiğine göre |AD| kaç cm'dir?

A) 3√6
B) 6√2
C) 3√2
D) 6
E) 2√6
---
Önce teorem: |BD|/|DC| = 6/12 = 1/2 → |BD| = 3, |DC| = 6. Uzunluk bağıntısı: |AD|² = 6·12 − 3·6 = 72 − 18 = 54. |AD| = √54 = **3√6** cm, yanıt **A**.

6√2 seçeneği yalnız |AB|·|AC| = 72'nin karekökünü almaktır; çıkarılacak terimi unutmaktır.
:::

### Dış açıortay

A köşesindeki dış açının açıortayı BC doğrusunu (uzantısında) E noktasında keserse **dış açıortay teoremi**:

|EB|/|EC| = |AB|/|AC|

E noktası, kısa kenar tarafındaki uzantıdadır. |AB| = |AC| ise dış açıortay [BC]'ye paraleldir ve BC doğrusunu kesmez. İç ve dış açıortaylar birbirine diktir.

:::ornek Örnek 10 — Dış açıortay
ABC üçgeninde |AB| = 8 cm, |AC| = 6 cm ve |BC| = 7 cm'dir. A köşesindeki dış açıortay BC doğrusunu E noktasında kestiğine göre |CE| kaç cm'dir?

A) 14
B) 18
C) 21
D) 24
E) 28
---
|AC| < |AB| olduğundan E, C tarafındaki uzantıdadır; |EB| = |CE| + 7. Teorem: (|CE| + 7)/|CE| = 8/6 = 4/3 → 3|CE| + 21 = 4|CE| → |CE| = **21** cm, yanıt **C**.

28 seçeneği |EB|'dir. Dış açıortay sorularında E'nin hangi tarafta olduğunu önce belirlemek gerekir; yanlış tarafta kurulan denklem negatif ya da anlamsız sonuç verir.
:::

**Sınav ipucu:** "Açıortay" görünce iki bilgiyi birlikte düşünün: karşı kenar komşu kenarlarla orantılı bölünür ve açıortay üzerindeki noktalar kollara eşit uzaklıktadır. Bu ikinci bilgi alan sorularını çözer.

## 6. Kenarortay ve Ağırlık Merkezi

### Kenarortay

Bir köşeyi karşı kenarın orta noktasına birleştiren doğru parçasına **kenarortay** denir. Kenarortay karşı kenarı iki eş parçaya ayırdığından üçgeni **alanları eşit iki üçgene** böler. Kenarortay uzunluğu için **kenarortay bağıntısı** (Apollonius) kullanılır:

b² + c² = 2·Va² + a²/2, yani Va² = (2b² + 2c² − a²)/4

Dik üçgende hipotenüse ait kenarortay hipotenüsün yarısıdır; bu, bağıntının özel durumudur.

:::ornek Örnek 11 — Kenarortay bağıntısı
ABC üçgeninde |AB| = 5 cm, |AC| = 7 cm ve |BC| = 6 cm'dir. [BC] kenarına ait kenarortayın uzunluğu kaç cm'dir?

A) 2√7
B) 6
C) 4√2
D) √37
E) 2√6
---
Va² = (2·25 + 2·49 − 36)/4 = (50 + 98 − 36)/4 = 112/4 = 28. Va = **2√7** cm, yanıt **A**.

6 seçeneği kenarortayı komşu kenarların aritmetik ortalaması sanmaktır. Denetim: kenarortay, komşu kenarların aritmetik ortalamasından (6) küçük olmalıdır; 2√7 ≈ 5,29 bu koşulu sağlar.
:::

### Ağırlık merkezi

Üç kenarortay tek bir noktada kesişir; bu nokta **ağırlık merkezi** (G) adını alır. Temel özellikleri:

- G her kenarortayı **köşeden itibaren 2 : 1** oranında böler: |AG| = 2|GD|, |AG| = (2/3)·Va.
- Üç kenarortay üçgeni **alanları eşit altı küçük üçgene** ayırır; her biri bütün alanın 1/6'sıdır.
- G köşelere birleştirildiğinde oluşan GAB, GBC, GCA üçgenlerinin her biri bütün alanın 1/3'üdür.
- G'den bir kenara paralel çizilen doğru, diğer iki kenarı köşeden itibaren 2 : 1 oranında keser; bu doğrunun üçgen içindeki parçası, paralel olduğu kenarın 2/3'üdür.
- Analitik düzlemde G'nin koordinatları köşe koordinatlarının aritmetik ortalamasıdır.

:::ornek Örnek 12 — Ağırlık merkezi ve alan
ABC üçgeninin alanı 72 cm², G ağırlık merkezi ve D, [BC]'nin orta noktasıdır. A(AGB) + A(GDC) toplamı kaç cm²'dir?

A) 24
B) 30
C) 36
D) 40
E) 48
---
AGB üçgeni altı parçadan ikisini içerir: 72/3 = 24 cm². GDC altı parçadan biridir: 72/6 = 12 cm². Toplam **36** cm², yanıt **C**.

24 seçeneği yalnız ilk alanı almaktır. 48 ise GDC'yi de üçte bir sanmaktır. Hangi üçgenin kaç "altıda bir" parça içerdiğini saymak bu soruların tek yöntemidir.
:::

:::dikkat Sık yapılan hata: 2 : 1 oranını ters kurmak
Ağırlık merkezi köşeye **uzak**, kenara **yakındır**: büyük parça köşe tarafında kalır. |GD| = 4 verildiğinde |AD| = 12'dir, 6 değildir. Bir başka hata, ağırlık merkezini (kenarortayların kesişimi) iç teğet çemberin merkezi (açıortayların kesişimi) ile karıştırmaktır; bu iki nokta yalnız eşkenar üçgende çakışır.
:::

**Sınav ipucu:** "Ağırlık merkezi" kelimesini görünce şekle hemen üç kenarortayı ve altı eş alanlı parçayı çizin. Uzunluk soruluyorsa 2 : 1 oranını, alan soruluyorsa altıda bir parçaları kullanın.

## 7. Oran Teoremleri: Menelaus ve Kütle Yöntemi

AYT'de iki kenarortay olmayan doğru parçasının (cevyan) kesişim noktasının oluşturduğu oranlar sorulabilir. Bunun için iki yol vardır.

**Menelaus teoremi:** Bir doğru, bir üçgenin kenarlarını (ya da uzantılarını) kesiyorsa köşeden kesişim noktasına ve kesişim noktasından sonraki köşeye giden parçaların oranlarının çarpımı 1'dir. ABC üçgeni ve doğru [AB]'yi P'de, [BC]'yi Q'da, CA doğrusunu R'de kesiyorsa: (AP/PB)·(BQ/QC)·(CR/RA) = 1.

**Kütle noktası yöntemi:** Köşelere, bir kenar üzerindeki nokta o kenarı "ters oranda" dengeleyecek biçimde kütleler verilir. D noktası [BC]'yi |BD| : |DC| = m : n bölüyorsa B'ye n, C'ye m kütlesi verilir; D'nin kütlesi m + n olur. Kesişim noktası iki doğru parçasını, uçlardaki kütlelerin ters oranında böler.

:::ornek Örnek 13 — Kütle noktası
ABC üçgeninde D noktası [BC] üzerinde ve |BD| : |DC| = 1 : 2'dir. E, [AB]'nin orta noktasıdır. [AD] ile [CE] F noktasında kesiştiğine göre |AF| / |FD| oranı kaçtır?

A) 1
B) 3/2
C) 2
D) 3
E) 4/3
---
|BD| : |DC| = 1 : 2 olduğundan B'ye 2, C'ye 1 kütlesi verilir; D'nin kütlesi 3'tür. E, [AB]'nin orta noktası olduğundan A ile B'nin kütleleri eşit olmalıdır: A'ya da 2 verilir. F, [AD] üzerinde A (2) ile D (3) kütlelerini dengeler: |AF| / |FD| = 3/2, yanıt **B**.

Menelaus ile denetim: ABD üçgeni ve C–F–E doğrusu için (AE/EB)·(BC/CD)·(DF/FA) = 1·(3/2)·(DF/FA) = 1, buradan |AF|/|FD| = 3/2. 2 seçeneği F'yi ağırlık merkezi sanmaktır; bunun için D de orta nokta olmalıydı.
:::

**Sınav ipucu:** Oran sorularında kütle yöntemi genellikle en hızlı yoldur; Menelaus'u ise denetim için kullanın. Köşelere verilen kütlelerin kenar parçalarıyla **ters** orantılı olduğunu unutmayın.

## 8. Özet Tablo ve Akılda Kalsın

| Konu | Kural |
|---|---|
| Benzerlik kuralları | AA, KAK, KKK (KKA yeterli değil) |
| Benzerlik oranı k | Uzunluklar k, alanlar k² |
| Temel orantı | ∣AD∣/∣DB∣ = ∣AE∣/∣EC∣; taban için parça–bütün |
| Orta taban | Paralel ve yarı; alan 1/4 |
| Alan | a·h/2; (1/2)bc·sin A; Heron; r·u |
| Ortak yükseklik | Alan oranı = taban oranı |
| Ortak açı | Alan oranı = kenar çarpımları oranı |
| İç açıortay | ∣BD∣/∣DC∣ = ∣AB∣/∣AC∣; ∣AD∣² = bc − ∣BD∣·∣DC∣ |
| Dış açıortay | ∣EB∣/∣EC∣ = ∣AB∣/∣AC∣ (kısa kenar tarafında) |
| Kenarortay | Va² = (2b² + 2c² − a²)/4 |
| Ağırlık merkezi | 2 : 1; altı eş alan; paralel parça 2/3 |
| Üçgene çizilen kare | Kenar = a·h/(a + h) |

:::akilda Akılda kalsın
- Benzerlikte köşeleri eşit açılara göre eşleyin, harf sırasına göre değil.
- Alan oranı verilip uzunluk soruluyorsa karekök alın.
- Taban işin içindeyse parça–bütün oranı, değilse parça–parça oranı kullanılabilir.
- Paralellik yoksa k² değil, ortak açı kuralı.
- Açıortay kenarı komşu kenarlar oranında, kenarortay eşit parçalara böler.
- Ağırlık merkezinde büyük parça köşe tarafındadır.
- Kesişen cevyanlarda kütle yöntemi, denetimde Menelaus.
:::

**Sınav ipucu:** Bu tablodaki her satırı bir örnek soruyla eşleştirerek tekrar edin. Özellikle iç açıortay uzunluğu ve kenarortay bağıntısını, AYT'den önce birer kez kendi başınıza türetmeniz kalıcılığı artırır.

## 9. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Paralel doğru–oran:** [DE] ∥ [BC] ile parça ya da taban istenir; bazen bilinmeyenli ikinci dereceden denklem kurulur.
2. **Ortak açılı benzerlik:** İki açının eşitliği verilir; |AB|² = |AD|·|AC| türü bağıntı çıkar.
3. **Alan oranı:** Ortak yükseklik, ortak açı ya da paralel doğrularla parçalanmış üçgenlerin alanları.
4. **Gerçek yaşam benzerliği:** Gölge, ayna, harita ve ölçek problemleri.
5. **Açıortay:** Kenar parçaları, açıortay uzunluğu, iç–dış açıortay birlikteliği.
6. **Kenarortay ve ağırlık merkezi:** Uzunluk (2 : 1, Apollonius) ve alan (altıda bir) soruları; kenarortayların dik kesişmesi.
7. **Üçgene çizilen kare ya da dikdörtgen:** Tepe noktasında oluşan küçük benzer üçgenle denklem kurulur.
8. **Oran teoremleri (AYT):** Menelaus, kütle yöntemi ile kesişim oranları.
9. **Öncüllü kavram soruları:** Benzerlik kuralları, alan–uzunluk oranları, yardımcı elemanların özellikleri.

### Zaman kazandıran stratejiler

- **Özel konum:** Bir nokta "herhangi" ise (örneğin tabandaki F noktası) onu köşeye ya da orta noktaya taşıyarak hesaplayın; sonuç değişmez.
- **Parça sayma:** Alan sorularında bütünü eşit küçük parçalara ayırıp sayın (ağırlık merkezinde 6, orta noktalarda 4).
- **Oranı tek değişkenle yazın:** |BD| : |DC| = 2 : 3 ise 2k ve 3k yazın.
- **Seçenek denetimi:** Açıortay parçalarında büyük parça büyük kenarın yanında olmalıdır; kenarortay ise komşu kenarların ortalamasından kısadır.

### Çalışma önerisi

- Önce paralel doğru–oran ve alan oranı sorularıyla akıcılık kazanın; bunlar TYT'nin temelidir.
- Ardından açıortay ve kenarortay uzunluk bağıntılarını AYT düzeyinde çalışın.
- Bu konuyu bitirdikten sonra Çokgenler ve Dörtgenler konusuna geçin; yamuk ve paralelkenardaki alan bağıntıları buradaki üçgen alan oranlarının devamıdır.

**Sınav ipucu:** Bir benzerlik sorusunda ilk 20 saniyede benzer üçgen çiftini bulamıyorsanız paralel kenarları ve ortak açıları işaretleyin; ÖSYM soruları hemen her zaman bir paralellik ya da bir ortak açı üzerine kurulur.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın üçgenler ünitesindeki benzerlik, temel orantı teoremi, üçgenin yardımcı elemanları (açıortay, kenarortay, ağırlık merkezi) ve üçgende alan içerikleri ile trigonometri ünitesindeki sinüslü alan bağıntısı ve ÖSYM'nin YKS TYT–AYT Matematik (geometri) kapsamı esas alınarak, yerleşik geometri bilgisi doğrultusunda özgün olarak hazırlanmıştır. Menelaus teoremi ve kütle noktası yöntemi, AYT düzeyindeki oran sorularına hazırlık amacıyla eklenmiştir. Program 2024'ten itibaren Türkiye Yüzyılı Maarif Modeli ile güncellendiğinden ünite adları ve sınıf düzeyleri farklılık gösterebilir; sınav kapsamı için güncel ÖSYM kılavuzu takip edilmelidir. Örnek soruların tamamı özgündür ve sayısal sonuçları hesapla denetlenmiştir.
:::
