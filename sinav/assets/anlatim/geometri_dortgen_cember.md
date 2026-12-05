:::bilgi Bu konuda neler öğreneceksiniz?
- Çokgen kavramı, dışbükey çokgen; iç açılar ve dış açılar toplamı, köşegen sayısı
- Düzgün çokgenlerde bir iç açı, bir dış açı, kenar sayısı ve düzgün altıgenin alanı
- Dörtgenlerin genel özellikleri: köşegenleri dik dörtgen, köşegenlerle alan, kenar orta noktaları
- Yamuk, ikizkenar yamuk ve dik yamuk; orta taban ve yamukta alan bağıntıları
- Paralelkenar, eşkenar dörtgen, dikdörtgen, kare ve deltoit; her birinin ayırt edici özellikleri
- Çemberde temel elemanlar; merkez açı, çevre açı, teğet-kiriş açı, iç açı ve dış açı
- Çemberde uzunluk bağıntıları: kiriş, teğet, kesen ve kuvvet bağıntıları; iki çemberin durumu
- Kirişler dörtgeni ve teğetler dörtgeni
- Daire: çevre, alan, yay uzunluğu, daire dilimi, daire parçası ve daire halkası
:::

## 1. Giriş: Şekilsiz Geometri Nasıl Çalışılır?

Geometri soruları çoğunlukla bir şekil üzerinden sorulur. Bu anlatımda şekil kullanılmadığı için her durum **sözle ve harf sırasıyla** tarif edilmiştir. Bir dörtgenin köşeleri "ABCD" diye verildiğinde köşeler bu sırayla, ardışık olarak dolaşılır: A'dan B'ye, B'den C'ye, C'den D'ye ve D'den yeniden A'ya. Buna göre [AB] ile [CD] **karşılıklı kenarlar**, [AC] ile [BD] ise **köşegenlerdir**. Okurken kâğıda kabaca çizim yapın; şekli doğru çizmek sorunun yarısını çözmektir.

Kullanılan gösterimler şunlardır:

- **|AB|**: A ile B arasındaki uzaklık (doğru parçasının uzunluğu).
- **m(ABC)** ya da **m(B)**: köşesi B olan açının ölçüsü.
- **[AB] ∥ [CD]**: iki doğru parçası paralel; **[AB] ⊥ [CD]**: dik.
- **A(ABCD)**: ABCD bölgesinin alanı. Çevre "Ç" ile gösterilir.
- **r**: yarıçap, **π**: pi sayısı (sonuç genellikle π cinsinden bırakılır).

Konu, üçgenlerdeki temel bilgilerin (Pisagor, özel dik üçgenler) üzerine kurulur. Özellikle 3-4-5, 5-12-13, 8-15-17 dik üçgenleri ile 30°-60°-90° (kenarlar a, a√3, 2a) ve 45°-45°-90° (kenarlar a, a, a√2) üçgenleri bu konuda sürekli karşınıza çıkar.

## 2. Çokgenler

### Tanım ve sınıflandırma

Düzlemde, herhangi üçü doğrusal olmayan en az üç noktanın ardışık olarak doğru parçalarıyla birleştirilmesiyle oluşan kapalı şekle **çokgen** denir. Noktalar çokgenin **köşeleri**, doğru parçaları **kenarlarıdır**. n kenarlı bir çokgenin n köşesi ve n iç açısı vardır.

Bir çokgenin her iç açısı 180°'den küçükse çokgen **dışbükey (konveks)** çokgendir. Dışbükey çokgende herhangi iki iç noktayı birleştiren doğru parçası tamamen çokgenin içinde kalır. En az bir iç açısı 180°'den büyük olan çokgene **içbükey (konkav)** çokgen denir. Aksi söylenmedikçe çokgenler dışbükey kabul edilir.

Tüm kenarları ve tüm iç açıları eşit olan çokgene **düzgün çokgen** denir. Eşkenar üçgen ve kare, düzgün çokgenlerin en bilinen örnekleridir. Burada iki koşulun birlikte aranması önemlidir: eşkenar dörtgenin bütün kenarları eşittir ama açıları eşit olmadığından düzgün çokgen değildir; dikdörtgenin bütün açıları eşittir ama kenarları eşit olmadığından o da düzgün çokgen değildir.

### Açı bağıntıları

n kenarlı dışbükey bir çokgenin bir köşesinden çizilen köşegenler, çokgeni **n − 2** tane üçgene ayırır. Her üçgenin iç açıları toplamı 180° olduğundan:

- **İç açılar toplamı = (n − 2) · 180°**
- **Dış açılar toplamı = 360°** (kenar sayısından bağımsızdır)
- Bir köşedeki iç açı ile dış açı **bütünlerdir**: iç açı + dış açı = 180°.

### Köşegen sayısı

Bir köşe kendisine ve iki komşu köşesine köşegen çizemez; bu nedenle bir köşeden **n − 3** köşegen çıkar. n köşenin her biri için n − 3 köşegen sayılınca her köşegen iki kez (iki ucundan) sayılmış olur:

- **Bir köşeden çizilebilen köşegen sayısı = n − 3**
- **Toplam köşegen sayısı = n(n − 3) / 2**
- Bir köşeden çizilen köşegenlerin oluşturduğu üçgen sayısı = n − 2

| Çokgen | İç açılar toplamı | Köşegen sayısı |
|---|---|---|
| Üçgen (n = 3) | 180° | 0 |
| Dörtgen (n = 4) | 360° | 2 |
| Beşgen (n = 5) | 540° | 5 |
| Altıgen (n = 6) | 720° | 9 |
| Sekizgen (n = 8) | 1080° | 20 |
| Onikigen (n = 12) | 1800° | 54 |

### Düzgün çokgenler

Düzgün çokgende bütün dış açılar eşit olduğundan:

- **Bir dış açı = 360° / n**, **bir iç açı = 180° − 360° / n = (n − 2) · 180° / n**
- Bir iç açı verildiğinde önce dış açı bulunur (180° − iç açı), sonra **n = 360° / dış açı** hesaplanır. Bu yol, (n − 2) · 180° / n denklemini çözmekten çok daha hızlıdır.

Düzgün çokgenin köşeleri bir çember üzerindedir (**çevrel çember**) ve kenarları başka bir çembere teğettir (**iç teğet çember**). Bu iki çemberin merkezi aynıdır.

**Düzgün altıgen** sınavlarda en sık kullanılan düzgün çokgendir. Merkezi köşelere birleştirildiğinde altıgen, kenarı altıgenin kenarına eşit **6 eşkenar üçgene** ayrılır. Buradan iki önemli sonuç çıkar: düzgün altıgenin kenar uzunluğu çevrel çemberin yarıçapına eşittir ve kenarı a olan düzgün altıgenin alanı **6 · a²√3 / 4 = 3a²√3 / 2** olur. Ayrıca düzgün altıgenin uzun köşegeni 2a, kısa köşegeni a√3'tür.

:::ornek Örnek 1 — Düzgün çokgende köşegen
Bir iç açısının ölçüsü 140° olan düzgün çokgenin köşegen sayısı kaçtır?

A) 18
B) 20
C) 27
D) 35
E) 54
---
**1. adım:** Bir dış açı = 180° − 140° = 40°.

**2. adım:** Kenar sayısı n = 360° / 40° = 9 (dokuzgen).

**3. adım:** Köşegen sayısı = 9 · (9 − 3) / 2 = 9 · 6 / 2 = 27.

**Kontrol:** Dokuzgenin iç açılar toplamı 7 · 180° = 1260°, bir iç açısı 1260° / 9 = 140° ✓. 20 sekizgenin, 35 ongenin köşegen sayısıdır; 54 ise n(n − 3) çarpımını ikiye bölmeyi unutmanın sonucudur. **Doğru cevap: C.**
:::

:::ornek Örnek 2 — İç açılar toplamından köşegen
İç açılarının ölçüleri toplamı 1440° olan dışbükey bir çokgenin bir köşesinden kaç köşegen çizilebilir?

A) 6
B) 7
C) 8
D) 10
E) 35
---
**1. adım:** (n − 2) · 180° = 1440° → n − 2 = 8 → n = 10.

**2. adım:** Bir köşeden çizilebilen köşegen sayısı n − 3 = 7.

**Kontrol:** 8, bir köşeden çizilen köşegenlerin oluşturduğu üçgen sayısıdır (n − 2); 35 ise onkenin **toplam** köşegen sayısıdır (10 · 7 / 2). Soru yalnızca bir köşeden çizilenleri sormaktadır. **Doğru cevap: B.**
:::

## 3. Dörtgenlerin Genel Özellikleri

Dört kenarlı çokgene **dörtgen** denir. ABCD dörtgeninde:

- İç açılar toplamı **360°**, dış açılar toplamı **360°**'dir.
- İki köşegeni vardır: [AC] ve [BD].

### Köşegenlerle alan

Dışbükey bir dörtgenin köşegen uzunlukları e ve f, köşegenler arasındaki açı θ ise:

**A(ABCD) = (e · f · sin θ) / 2**

Köşegenler birbirine dikse (θ = 90°, sin 90° = 1) bu formül **A = e · f / 2** biçimine dönüşür. Bu nedenle köşegenleri dik olan her dörtgende (eşkenar dörtgen, kare, deltoit ya da köşegenleri dik herhangi bir dörtgen) alan, köşegenlerin çarpımının yarısıdır.

### Köşegenleri dik dörtgen

ABCD dörtgeninde [AC] ⊥ [BD] ise köşegenlerin kesim noktası dört dik üçgen oluşturur. Pisagor bağıntısı bu dört üçgene uygulanınca karşılıklı kenarların karelerinin toplamlarının eşit olduğu görülür:

**|AB|² + |CD|² = |BC|² + |AD|²**

### Kenar orta noktaları dörtgeni

Herhangi bir dörtgenin kenar orta noktaları ardışık olarak birleştirilirse her zaman bir **paralelkenar** oluşur. Bu paralelkenarın kenarları köşegenlere paraleldir ve köşegenlerin yarısı uzunluğundadır (üçgende orta taban teoremi). Sonuç olarak:

- Oluşan paralelkenarın çevresi = **e + f** (köşegen uzunlukları toplamı),
- Oluşan paralelkenarın alanı = **dörtgenin alanının yarısı**.

Asıl dörtgenin köşegenleri dikse oluşan şekil dikdörtgen, köşegenleri eşitse eşkenar dörtgen, köşegenleri hem dik hem eşitse kare olur.

## 4. Yamuk

### Tanım ve temel elemanlar

En az iki kenarı paralel olan dörtgene **yamuk** denir. ABCD yamuğunda [AB] ∥ [DC] olsun. Paralel kenarlara **taban** (uzun olan alt taban, kısa olan üst taban), diğer iki kenara **yan kenar**, tabanlar arasındaki uzaklığa **yükseklik (h)** denir.

Paralel iki doğruyu bir kesen kestiğinden, aynı yan kenara komşu iki açının toplamı 180°'dir: **m(A) + m(D) = 180°** ve **m(B) + m(C) = 180°**.

### Orta taban ve alan

Yan kenarların orta noktalarını birleştiren doğru parçasına **orta taban** denir. Orta taban tabanlara paraleldir ve uzunluğu tabanların aritmetik ortalamasıdır. Alt taban a, üst taban c olmak üzere:

- **Orta taban = (a + c) / 2**
- **A(yamuk) = (a + c) / 2 · h** = orta taban · yükseklik
- Köşegenlerin orta noktalarını birleştiren doğru parçası (orta taban üzerinde yer alır) = **(a − c) / 2**
- Köşegenlerin kesim noktasından geçen ve tabanlara paralel olan doğru parçasının yan kenarlar arasında kalan kısmı = **2ac / (a + c)** (tabanların harmonik ortalaması)

### Köşegenlerin oluşturduğu üçgenler

ABCD yamuğunda köşegenler O noktasında kesişsin. Bu durumda dört üçgen oluşur:

- AOB (alt tabana bitişik) ve COD (üst tabana bitişik) üçgenleri **benzerdir**; benzerlik oranı a / c'dir.
- Yan kenarlara bitişik AOD ve BOC üçgenlerinin **alanları eşittir**.
- Yan üçgenlerden birinin alanının karesi, taban üçgenlerinin alanları çarpımına eşittir: **A(AOD)² = A(AOB) · A(COD)**.

### Özel yamuklar

- **İkizkenar yamuk:** Yan kenarları eşit olan yamuktur. Taban açıları eşittir (m(A) = m(B), m(C) = m(D)), köşegenleri eşit uzunluktadır ve bir çembere içten çizilebilir (kirişler dörtgenidir). Üst tabanın uçlarından alt tabana dikmeler indirildiğinde alt taban üç parçaya ayrılır; ortadaki parça üst tabana eşit, kenardaki iki parça ise **(a − c) / 2** uzunluğundadır.
- **Dik yamuk:** Bir yan kenarı tabanlara dik olan yamuktur; bu yan kenar aynı zamanda yüksekliktir.

:::ornek Örnek 3 — İkizkenar yamukta alan
**Şekil tarifi:** ABCD ikizkenar yamuğunda [AB] alt taban, [DC] üst tabandır ve [AB] ∥ [DC]. |AB| = 14 cm, |DC| = 6 cm, yan kenarlar |AD| = |BC| = 5 cm'dir.

Yamuğun alanı kaç cm²'dir?

A) 24
B) 30
C) 36
D) 50
E) 60
---
**1. adım:** D ve C'den [AB]'ye dikmeler indirilir; ayakları H ve K olsun. |HK| = |DC| = 6 cm. Kalan 14 − 6 = 8 cm iki kenara eşit bölünür: |AH| = |KB| = 4 cm.

**2. adım:** ADH dik üçgeninde hipotenüs 5, bir dik kenar 4 olduğundan (3-4-5 üçgeni) yükseklik h = 3 cm.

**3. adım:** Alan = (14 + 6) / 2 · 3 = 10 · 3 = 30 cm².

**Kontrol:** 60, ikiye bölmeyi unutan adayın bulduğu değerdir; 50 ise yan kenarı (5) yükseklik sanıp orta tabanla çarpmanın sonucudur (10 · 5). Yükseklik her zaman tabanlara **dik** uzaklıktır. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata: Yan kenarı yükseklik sanmak
Yamukta ve paralelkenarda yan kenar, ancak tabana dikse (dik yamuk, dikdörtgen) yükseklik olur. Diğer durumlarda yükseklik, yan kenarın oluşturduğu dik üçgenden Pisagor bağıntısı ya da özel açılı üçgenler yardımıyla bulunmalıdır. Ayrıca yamuk alanında tabanların **toplamının yarısı** kullanılır; tabanlardan yalnız birini yükseklikle çarpmak, yamuğu dikdörtgen gibi düşünmek demektir.
:::

## 5. Paralelkenar

### Tanım ve özellikler

Karşılıklı kenarları paralel olan dörtgene **paralelkenar** denir. ABCD paralelkenarında [AB] ∥ [DC] ve [AD] ∥ [BC]'dir. Bu tanımdan şu özellikler çıkar:

- Karşılıklı kenarların uzunlukları eşittir: |AB| = |DC| = a, |AD| = |BC| = b. Çevre = 2(a + b).
- Karşılıklı açılar eşittir: m(A) = m(C), m(B) = m(D).
- Ardışık (komşu) açıların toplamı 180°'dir.
- **Köşegenler birbirini ortalar** (kesim noktası her iki köşegenin de orta noktasıdır), fakat genel paralelkenarda köşegenler ne eşittir ne de diktir.
- Ardışık iki açının açıortayları dik kesişir; çünkü yarımlarının toplamı 90°'dir.
- Köşegen uzunlukları e ve f ise: **e² + f² = 2(a² + b²)**.

### Alan bağıntıları

- **A = taban · o tabana ait yükseklik = a · hₐ = b · h_b**
- **A = a · b · sin α** (α, iki komşu kenar arasındaki açı)
- Köşegenler paralelkenarı **alanları eşit dört üçgene** ayırır; her birinin alanı A / 4'tür.
- Bir köşegen paralelkenarı alanları eşit iki üçgene ayırır (A / 2).
- Bir kenar üzerindeki herhangi bir nokta, karşı kenarın uçlarıyla birleştirildiğinde oluşan üçgenin alanı A / 2'dir. Bunun nedeni üçgenin tabanının ve yüksekliğinin paralelkenarınkilerle aynı olmasıdır.
- Paralelkenarın içindeki herhangi bir P noktası dört köşeye birleştirildiğinde, karşılıklı iki üçgenin alanları toplamı A / 2'dir: A(PAB) + A(PCD) = A(PBC) + A(PDA).

:::ornek Örnek 4 — Paralelkenarda alan
**Şekil tarifi:** ABCD paralelkenarında |AB| = 8 cm, |AD| = 6 cm ve m(DAB) = 30°'dir.

Paralelkenarın alanı kaç cm²'dir?

A) 12
B) 24
C) 24√3
D) 48
E) 48√3
---
**1. yol:** A = |AB| · |AD| · sin 30° = 8 · 6 · 1/2 = 24 cm².

**2. yol:** D'den [AB]'ye dikme indirilirse 30°'nin karşısındaki dik kenar hipotenüsün yarısıdır: h = 6 / 2 = 3 cm. A = 8 · 3 = 24 cm².

**Kontrol:** 48 sinüs çarpanını unutmaktan, 24√3 ise sin 30° yerine cos 30° (√3/2) kullanmaktan kaynaklanır. **Doğru cevap: B.**
:::

:::ornek Örnek 5 — Paralelkenarda alan oranları
**Şekil tarifi:** ABCD paralelkenarının alanı 60 cm²'dir. E noktası [DC] kenarı üzerinde herhangi bir noktadır; E, A ve B köşelerine birleştirilerek ABE üçgeni oluşturuluyor.

ABE üçgeninin alanı kaç cm²'dir?

A) 15
B) 20
C) 30
D) 40
E) Belirlenemez
---
**1. adım:** ABE üçgeninin tabanı [AB], paralelkenarın tabanıyla aynıdır.

**2. adım:** E noktası [DC] üzerinde olduğundan, E'nin [AB]'ye uzaklığı paralelkenarın yüksekliğine eşittir. E, [DC] üzerinde nereye kayarsa kaysın bu uzaklık değişmez.

**3. adım:** A(ABE) = |AB| · h / 2 = A(ABCD) / 2 = 30 cm².

**Kontrol:** "E'nin yeri verilmemiş" diye "belirlenemez" demek tipik bir tuzaktır; alan, noktanın yerinden bağımsızdır. 15 ise köşegenlerin ayırdığı dört üçgenden birinin alanıdır. **Doğru cevap: C.**
:::

## 6. Eşkenar Dörtgen

Bütün kenarları eşit olan paralelkenara **eşkenar dörtgen** denir. Paralelkenarın bütün özelliklerini taşır; bunlara ek olarak:

- **Köşegenler birbirini dik ortalar.** Köşegenler e ve f ise kesim noktasında kenarı hipotenüs olan dört eş dik üçgen oluşur: **a² = (e/2)² + (f/2)²**.
- Köşegenler aynı zamanda köşe açılarının **açıortaylarıdır**.
- Alan: **A = e · f / 2 = a · h = a² · sin α**.
- Bütün kenarlar eşit olduğundan bütün kenarlara ait yükseklikler de eşittir. İçine bir çember çizilebilir; bu çemberin çapı yüksekliğe eşittir.
- Bir açısı 60° olan eşkenar dörtgen, kısa köşegeniyle iki eşkenar üçgene ayrılır; kısa köşegen kenara eşit, uzun köşegen a√3'tür.

:::ornek Örnek 6 — Eşkenar dörtgende çevre
Köşegen uzunlukları 12 cm ve 16 cm olan eşkenar dörtgenin çevresi kaç cm'dir?

A) 20
B) 28
C) 40
D) 48
E) 56
---
**1. adım:** Köşegenler birbirini dik ortaladığından kesim noktasında dik kenarları 6 ve 8 olan dik üçgenler oluşur.

**2. adım:** Kenar = √(6² + 8²) = √100 = 10 cm (6-8-10 üçgeni).

**3. adım:** Çevre = 4 · 10 = 40 cm. Bu arada alan = 12 · 16 / 2 = 96 cm²'dir.

**Kontrol:** 28, köşegenlerin toplamıdır ve kenar orta noktaları dörtgeninin çevresiyle karıştırılabilir; 56 ise köşegen yarıları yerine köşegenlerin tamamıyla hesap yapmanın sonucudur. **Doğru cevap: C.**
:::

## 7. Dikdörtgen ve Kare

### Dikdörtgen

Bütün açıları dik olan paralelkenara **dikdörtgen** denir. Kenarları a ve b ise:

- **Alan = a · b**, **Çevre = 2(a + b)**
- **Köşegen = √(a² + b²)**; iki köşegen **eşittir** ve birbirini ortalar, ancak genel olarak dik değildir.
- Köşegenlerin kesim noktası dört köşeye eşit uzaklıktadır; dolayısıyla dikdörtgen bir çembere içten çizilebilir ve bu çemberin çapı köşegene eşittir.

### Kare

Bütün kenarları eşit ve bütün açıları dik olan dörtgene **kare** denir. Kare hem eşkenar dörtgenin hem dikdörtgenin bütün özelliklerini taşır. Kenarı a olan karede:

- **Alan = a²**, **Çevre = 4a**
- **Köşegen = a√2**; köşegenler eşit, dik ve birbirini ortalar; köşe açılarını 45°'lik iki açıya ayırır.
- Köşegen d verildiğinde **alan = d² / 2** olur (köşegenleri dik dörtgen formülü: d · d / 2).
- İç teğet çemberin yarıçapı a / 2, çevrel çemberin yarıçapı a√2 / 2'dir.

### Dörtgenler arasındaki hiyerarşi

Özel dörtgenler iç içe kümeler gibi düşünülebilir: Her kare bir dikdörtgendir ve aynı zamanda bir eşkenar dörtgendir; her dikdörtgen ve her eşkenar dörtgen bir paralelkenardır; her paralelkenar bir yamuktur (en az iki kenarı paralel tanımına göre). Tersi doğru değildir: her dikdörtgen kare değildir.

:::ornek Örnek 7 — Dikdörtgende oran ve köşegen
Kenar uzunlukları oranı 3 / 4 olan bir dikdörtgenin köşegeni 20 cm'dir. Bu dikdörtgenin alanı kaç cm²'dir?

A) 96
B) 144
C) 192
D) 240
E) 280
---
**1. adım:** Kenarlar 3k ve 4k olsun. Köşegen = √(9k² + 16k²) = 5k = 20 → k = 4.

**2. adım:** Kenarlar 12 cm ve 16 cm'dir.

**3. adım:** Alan = 12 · 16 = 192 cm². (Çevre ise 2 · 28 = 56 cm'dir.)

**Kontrol:** 96, alanı yanlışlıkla ikiye bölmekten (köşegenleri dik dörtgen formülünü dikdörtgene uygulamaktan) kaynaklanır. Dikdörtgenin köşegenleri genel olarak dik değildir. **Doğru cevap: C.**
:::

## 8. Deltoit

Ardışık ikişer kenarı eşit olan dörtgene **deltoit** denir. ABCD deltoidinde |AB| = |AD| ve |CB| = |CD| olsun. Bu durumda A ve C, eşit kenarların birleştiği köşelerdir. Deltoidin özellikleri:

- **Köşegenler diktir:** [AC] ⊥ [BD].
- [AC] köşegeni **simetri eksenidir**; [BD] köşegenini ortalar ve A ile C köşelerindeki açıları ikiye böler. [BD] ise [AC]'yi genel olarak ortalamaz.
- Simetri nedeniyle **m(B) = m(D)**'dir.
- **Alan = e · f / 2** (köşegenler dik olduğu için).

Deltoit, kare ve eşkenar dörtgenle karıştırılmamalıdır: deltoitte karşılıklı kenarlar değil, **komşu** kenarlar eşittir; köşegenlerden yalnızca biri diğerini ortalar.

:::ornek Örnek 8 — Deltoitte köşegen ve alan
**Şekil tarifi:** ABCD deltoidinde |AB| = |AD| = 5 cm, |CB| = |CD| = 4√2 cm ve |BD| = 8 cm'dir. A ve C, [BD] köşegeninin farklı taraflarındadır.

Deltoidin alanı kaç cm²'dir?

A) 24
B) 28
C) 32
D) 35
E) 56
---
**1. adım:** [AC], [BD]'yi dik ortalar; kesim noktası H olsun. |BH| = |HD| = 4 cm.

**2. adım:** ABH dik üçgeninde |AH| = √(5² − 4²) = 3 cm. CBH dik üçgeninde |CH| = √((4√2)² − 4²) = √(32 − 16) = 4 cm.

**3. adım:** |AC| = 3 + 4 = 7 cm. Alan = 7 · 8 / 2 = 28 cm².

**Kontrol:** 56, ikiye bölmeyi unutmanın; 24 ise yalnızca |AH| ile ilgili yarıyı iki kez almanın (2 · 3 · 4) sonucudur. **Doğru cevap: B.**
:::

## 9. Çemberde Temel Kavramlar

### Elemanlar

Düzlemde sabit bir noktaya (**merkez**, genellikle O) eşit uzaklıktaki noktaların kümesine **çember** denir. Bu sabit uzaklık **yarıçaptır (r)**. Çember ile iç bölgesinin birleşimine ise **daire** denir. Çemberin **uzunluğu**, dairenin **alanı** hesaplanır.

- **Kiriş:** Çember üzerindeki iki noktayı birleştiren doğru parçası.
- **Çap:** Merkezden geçen kiriş; en uzun kiriştir ve uzunluğu 2r'dir.
- **Kesen:** Çemberi iki noktada kesen doğru.
- **Teğet:** Çemberle yalnızca bir ortak noktası olan doğru; bu noktaya **değme noktası** denir.
- **Yay:** Çemberin iki noktası arasındaki parçası. Bir kiriş çemberi bir küçük ve bir büyük yaya ayırır.

### Temel özellikler

- Merkezden bir kirişe indirilen dikme **kirişi ve kirişin gördüğü yayı ortalar**. Bu nedenle kiriş uzunluğu ℓ, merkezin kirişe uzaklığı d ise **(ℓ / 2)² + d² = r²**'dir.
- **Teğet, değme noktasındaki yarıçapa diktir.**
- Çemberin dışındaki bir noktadan çizilen iki teğet parçasının uzunlukları **eşittir**. Bu noktayı merkeze birleştiren doğru, iki teğet arasındaki açının açıortayıdır.
- Eş kirişler merkeze eşit uzaklıktadır; merkeze yakın olan kiriş daha uzundur.
- İki paralel kiriş arasında kalan yaylar eşittir.

### İki çemberin birbirine göre durumu

Yarıçapları R ve r (R > r), merkezleri arasındaki uzaklık d olan iki çember için:

| Durum | Koşul | Ortak nokta |
|---|---|---|
| Dıştan ayrık | d > R + r | 0 |
| Dıştan teğet | d = R + r | 1 |
| Kesişen | R − r < d < R + r | 2 |
| İçten teğet | d = R − r | 1 |
| İç içe (ayrık) | d < R − r | 0 |

Dıştan ayrık iki çemberin **ortak dış teğet** parçasının uzunluğu √(d² − (R − r)²), **ortak iç teğet** parçasının uzunluğu √(d² − (R + r)²)'dir. Bu bağıntılar, merkezlerden teğete inen yarıçapların oluşturduğu dik yamuktan Pisagor ile elde edilir.

:::ornek Örnek 9 — Kirişin merkeze uzaklığı
Yarıçapı 13 cm olan bir çemberde uzunluğu 24 cm olan bir kirişin merkeze uzaklığı kaç cm'dir?

A) 4
B) 5
C) 6
D) 8
E) 12
---
**1. adım:** Merkezden kirişe inen dikme kirişi ortalar: yarım kiriş 12 cm.

**2. adım:** Yarıçap, yarım kiriş ve uzaklık bir dik üçgen oluşturur: d = √(13² − 12²) = √25 = 5 cm (5-12-13 üçgeni).

**Kontrol:** 12, kirişin yarısıyla uzaklığı karıştırmanın sonucudur. Kirişin tamamı (24) Pisagor'a konursa negatif bir sayının kökü çıkar; bu da yarım kiriş kullanılması gerektiğini hatırlatır. **Doğru cevap: B.**
:::

## 10. Çemberde Açılar

Çemberdeki açı sorularının hepsi tek bir fikre dayanır: **açıların ölçüsü, gördükleri yayların ölçüsüyle ilişkilidir.** Yay ölçüsü derece cinsindendir ve tam çember 360°'dir.

| Açı türü | Köşesinin yeri | Ölçüsü |
|---|---|---|
| Merkez açı | Merkezde | Gördüğü yaya eşit |
| Çevre açı | Çember üzerinde, kenarları kiriş | Gördüğü yayın yarısı |
| Teğet-kiriş açı | Çember üzerinde, bir kenarı teğet | Gördüğü yayın yarısı |
| İç açı | Çemberin içinde (iki kiriş kesişir) | Gördüğü yayların toplamının yarısı |
| Dış açı | Çemberin dışında (kesen/teğet) | Gördüğü yayların farkının yarısı |

Bu tablodan çıkan önemli sonuçlar:

- **Aynı yayı gören çevre açılar eşittir.**
- **Aynı yayı gören merkez açı, çevre açının iki katıdır.**
- **Çapı gören çevre açı 90°'dir** (çap 180°'lik yayı görür). Bir üçgenin bir kenarı çevrel çemberin çapıysa o üçgen dik üçgendir; dik üçgenin hipotenüsünün orta noktası çevrel çemberin merkezidir.
- Dışarıdaki bir P noktasından çizilen iki teğet arasındaki açı ile küçük yayın ölçüsü toplamı **180°**'dir. Bunun nedeni teğetlerin yarıçaplara dik olmasıdır: P, iki değme noktası ve merkezden oluşan dörtgende iki açı 90° olduğundan kalan iki açının toplamı 180°'dir.

### Kirişler dörtgeni

Dört köşesi de aynı çember üzerinde olan dörtgene **kirişler dörtgeni** denir. Karşılıklı açılar, çemberin tamamını (360°) paylaşan iki yayı gördüğünden:

**Kirişler dörtgeninde karşılıklı açıların toplamı 180°'dir.** Tersi de doğrudur: karşılıklı açıları bütünler olan dörtgen bir çembere içten çizilebilir. Dikdörtgen, kare ve ikizkenar yamuk her zaman kirişler dörtgenidir; genel paralelkenar ve eşkenar dörtgen değildir.

İleri düzey **Batlamyus teoremi**: |AC| · |BD| = |AB| · |CD| + |AD| · |BC|.

### Teğetler dörtgeni

Dört kenarı da aynı çembere teğet olan dörtgene **teğetler dörtgeni** denir. Her köşeden çizilen iki teğet parçası eşit olduğundan:

**Teğetler dörtgeninde karşılıklı kenarların uzunlukları toplamı eşittir: |AB| + |CD| = |BC| + |AD|.**

:::ornek Örnek 10 — Kirişler dörtgeni
**Şekil tarifi:** ABCD dörtgeninin dört köşesi de bir çember üzerindedir. m(DAB) = 3x + 10° ve m(BCD) = 2x + 20°'dir.

m(DAB) kaç derecedir?

A) 80
B) 90
C) 100
D) 110
E) 120
---
**1. adım:** A ve C karşılıklı köşelerdir; kirişler dörtgeninde toplamları 180°'dir: (3x + 10) + (2x + 20) = 180.

**2. adım:** 5x + 30 = 180 → x = 30.

**3. adım:** m(DAB) = 3 · 30 + 10 = 100°. Kontrol için m(BCD) = 80° ve 100° + 80° = 180° ✓.

**Kontrol:** 80, sorulmayan açı olan m(BCD)'dir. Karşılıklı açıları eşit sanıp 3x + 10 = 2x + 20 yazan aday x = 10 bulur ve 40° gibi şıklarda olmayan bir değere ulaşır; bu yaklaşım paralelkenar için doğrudur, kirişler dörtgeni için yanlıştır. **Doğru cevap: C.**
:::

:::ornek Örnek 11 — Dış açı
**Şekil tarifi:** Bir çemberin dışındaki P noktasından çizilen iki kesen çemberi sırasıyla A, B ve C, D noktalarında kesiyor (P'ye yakın noktalar A ve C). Kesenlerin arasında kalan büyük yay BD'nin ölçüsü 130°, küçük yay AC'nin ölçüsü 40°'dir.

m(BPD) kaç derecedir?

A) 35
B) 45
C) 50
D) 85
E) 90
---
**1. adım:** Köşe çemberin dışında olduğundan açı, gördüğü yayların farkının yarısıdır.

**2. adım:** m(P) = (130° − 40°) / 2 = 90° / 2 = 45°.

**Kontrol:** 85 = (130 + 40) / 2, iç açı formülünü yanlışlıkla dış açıya uygulamanın sonucudur. 90 ise farkı ikiye bölmeyi unutmaktır. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata: İç açı ile dış açıyı karıştırmak
İki kiriş çemberin **içinde** kesişiyorsa yaylar **toplanıp** ikiye bölünür; kesenler ya da teğetler çemberin **dışında** kesişiyorsa yaylar **çıkarılıp** ikiye bölünür. Köşenin yerini belirlemeden formül seçmeyin. Ayrıca çevre açının gördüğü yayı belirlerken açının **kollarının arasında kalan** ve köşeyi içermeyen yayı aldığınızdan emin olun.
:::

## 11. Çemberde Uzunluk ve Kuvvet Bağıntıları

Bir P noktasının çembere göre "kuvveti" adıyla bilinen bağıntılar, kesişen kiriş ve kesen sorularının anahtarıdır.

- **Kesişen kirişler:** [AB] ve [CD] kirişleri çemberin içinde E noktasında kesişirse **|EA| · |EB| = |EC| · |ED|**.
- **İki kesen:** Dışarıdaki P noktasından çizilen iki kesen çemberi A, B ve C, D noktalarında keserse (A ve C, P'ye yakın) **|PA| · |PB| = |PC| · |PD|**. Burada |PB| ve |PD|, P'den uzak kesim noktasına kadar olan **tüm uzunluklardır**.
- **Teğet ve kesen:** P'den çizilen teğetin değme noktası T ise **|PT|² = |PA| · |PB|**.

Hepsi benzer üçgenlerden elde edilir: P'den iki kesim noktasına olan uzaklıkların çarpımı sabittir; teğette iki nokta çakıştığından çarpım |PT|² olur.

:::ornek Örnek 12 — Teğet ve kesen
**Şekil tarifi:** Çemberin dışındaki P noktasından çizilen teğet çembere T noktasında değiyor. P'den çizilen bir kesen ise çemberi önce A, sonra B noktasında kesiyor. |PA| = 4 cm ve |AB| = 5 cm'dir.

Buna göre |PT| kaç cm'dir?

A) 3
B) 5
C) 6
D) 8
E) 9
---
**1. adım:** |PB| = |PA| + |AB| = 4 + 5 = 9 cm.

**2. adım:** |PT|² = |PA| · |PB| = 4 · 9 = 36 → |PT| = 6 cm.

**Kontrol:** |PT|² = 4 · 5 = 20 yazan aday, |PB| yerine |AB|'yi kullanmış olur ve şıklarda bulunmayan √20'ye ulaşır. 9, |PB| uzunluğudur. **Doğru cevap: C.**
:::

:::ornek Örnek 13 — Kesişen kirişler
**Şekil tarifi:** Bir çemberde [AB] ve [CD] kirişleri çemberin içinde E noktasında kesişiyor. |AE| = 6 cm, |EB| = 4 cm ve |CE| = 3 cm'dir.

Buna göre |CD| kaç cm'dir?

A) 8
B) 9
C) 10
D) 11
E) 12
---
**1. adım:** |AE| · |EB| = |CE| · |ED| → 6 · 4 = 3 · |ED| → |ED| = 8 cm.

**2. adım:** |CD| = |CE| + |ED| = 3 + 8 = 11 cm.

**Kontrol:** 8, yalnızca |ED| parçasıdır; soru kirişin tamamını istemektedir. **Doğru cevap: D.**
:::

:::ornek Örnek 14 — Teğetler dörtgeni
**Şekil tarifi:** ABCD dörtgeninin dört kenarı da içindeki bir çembere teğettir. |AB| = 7 cm, |BC| = 9 cm ve |CD| = 8 cm'dir.

ABCD dörtgeninin çevresi kaç cm'dir?

A) 24
B) 28
C) 30
D) 32
E) 34
---
**1. adım:** Teğetler dörtgeninde |AB| + |CD| = |BC| + |DA| → 7 + 8 = 9 + |DA| → |DA| = 6 cm.

**2. adım:** Çevre = 7 + 9 + 8 + 6 = 30 cm. Kısa yol: çevre, karşılıklı kenarlar toplamının iki katıdır: 2 · (7 + 8) = 30.

**Kontrol:** 24, bilinmeyen kenarı eklemeyi unutmanın sonucudur. **Doğru cevap: C.**
:::

## 12. Daire: Çevre, Alan ve Parçaları

### Temel formüller

Yarıçapı r olan çember ve daire için:

- **Çemberin uzunluğu (çevre) = 2πr = πd** (d: çap)
- **Dairenin alanı = πr²**

Yarıçap k katına çıkarsa çevre k katına, alan k² katına çıkar. Örneğin yarıçap 2 katına çıkınca alan 4 katına çıkar; bu, benzer şekillerde alan oranının benzerlik oranının karesi olmasının özel bir hâlidir.

### Yay uzunluğu ve daire dilimi

Merkez açısı α (derece) olan bir yay, çemberin α / 360'ı kadardır. Aynı oran daire dilimi için de geçerlidir:

- **Yay uzunluğu ℓ = 2πr · α / 360°**
- **Daire diliminin alanı = πr² · α / 360°**
- Yay uzunluğu biliniyorsa **dilim alanı = ℓ · r / 2** (üçgen alanına benzeyen pratik formül).

### Daire parçası ve daire halkası

- **Daire parçası:** Bir kiriş ile onun gördüğü yay arasında kalan bölgedir. Alanı = daire dilimi alanı − merkez ile kirişin uçlarının oluşturduğu üçgenin alanı. Örneğin merkez açı 90° ise üçgenin alanı r² / 2 olur.
- **Daire halkası:** Merkezleri aynı, yarıçapları R ve r olan iki çember arasında kalan bölgedir. **Alan = π(R² − r²)**. Büyük çemberin küçük çembere teğet olan kirişinin uzunluğu ℓ ise yarım kiriş, r ve R bir dik üçgen oluşturduğundan R² − r² = (ℓ / 2)² ve halka alanı **π(ℓ / 2)²** olur. Yani bu durumda halkanın alanını bulmak için R ve r'yi ayrı ayrı bilmeye gerek yoktur.

:::ornek Örnek 15 — Daire dilimi
Yarıçapı 6 cm olan bir dairede merkez açısı 120° olan daire diliminin alanı kaç cm²'dir?

A) 4π
B) 6π
C) 12π
D) 18π
E) 36π
---
**1. adım:** Dilim, dairenin 120 / 360 = 1/3'üdür.

**2. adım:** Alan = π · 6² · 1/3 = 36π / 3 = 12π cm².

**Kontrol:** 4π, aynı dilimin **yay uzunluğudur** (2π · 6 / 3); alan ile yay uzunluğunu karıştırmak sık yapılan bir hatadır. 36π ise dairenin tamamının alanıdır. **Doğru cevap: C.**
:::

:::ornek Örnek 16 — Daire halkası
**Şekil tarifi:** Merkezleri aynı olan iki çember verilmiştir. Büyük çemberin bir kirişi küçük çembere teğettir ve bu kirişin uzunluğu 12 cm'dir.

İki çember arasında kalan halkanın alanı kaç cm²'dir?

A) 12π
B) 24π
C) 36π
D) 72π
E) 144π
---
**1. adım:** Küçük çemberin yarıçapı değme noktasında kirişe diktir ve kirişi ortalar. Büyük yarıçap R, küçük yarıçap r ve yarım kiriş 6 bir dik üçgen oluşturur: R² = r² + 6².

**2. adım:** R² − r² = 36.

**3. adım:** Halka alanı = π(R² − r²) = 36π cm².

**Kontrol:** 144π, yarım kiriş yerine kirişin tamamını (12² = 144) kullanmanın sonucudur. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata: Çevre-alan ve çap-yarıçap karışıklığı
Soruda **çap** verilmişse formüle koymadan önce ikiye bölün: çapı 10 olan dairenin alanı 100π değil, 25π'dir. "Çevre" uzunluk (cm), "alan" ise kare birim (cm²) gerektirir; şıkların birimini kontrol etmek hatayı yakalamanın en kolay yoludur. Ayrıca yay uzunluğu ile dilim alanında oranlama 360°'ye göre yapılır, 180°'ye göre değil.
:::

## 13. Özet Tablo

| Şekil | Ayırt edici özellik | Alan |
|---|---|---|
| n-gen | İç açılar (n − 2) · 180°, köşegen n(n − 3)/2 | Üçgenlere bölerek |
| Düzgün altıgen | 6 eşkenar üçgen, kenar = R | 3a²√3 / 2 |
| Yamuk | En az iki kenar paralel, orta taban (a + c)/2 | (a + c) / 2 · h |
| Paralelkenar | Köşegenler birbirini ortalar | a · h = a · b · sin α |
| Eşkenar dörtgen | Kenarlar eşit, köşegenler dik ortalar | e · f / 2 |
| Dikdörtgen | Açılar dik, köşegenler eşit | a · b |
| Kare | Kenarlar eşit, açılar dik, köşegen a√2 | a² = d² / 2 |
| Deltoit | Komşu kenarlar eşit, köşegenler dik | e · f / 2 |
| Kirişler dörtgeni | Karşı açılar toplamı 180° | — |
| Teğetler dörtgeni | Karşı kenarlar toplamı eşit | — |
| Daire | Çevre 2πr | πr² |
| Daire dilimi | Yay 2πr · α / 360 | πr² · α / 360 = ℓ · r / 2 |
| Daire halkası | Eş merkezli iki çember | π(R² − r²) |

| Çemberde açı | Ölçü |
|---|---|
| Merkez açı | Yay |
| Çevre açı ve teğet-kiriş açı | Yay / 2 |
| İç açı | (Yay₁ + Yay₂) / 2 |
| Dış açı | (Büyük yay − Küçük yay) / 2 |
| İki teğet arasındaki açı | 180° − küçük yay |

:::akilda Akılda kalsın
- **"Dış açıdan kenar sayısı"**: Düzgün çokgende n = 360° / dış açı.
- **"Dik köşegen → çarpımın yarısı"**: Köşegenleri dik her dörtgende alan e · f / 2.
- **"Merkez tam, çevre yarım"**: Merkez açı yayın kendisi, çevre açı yayın yarısıdır; çapı gören açı 90°'dir.
- **"İçeride topla, dışarıda çıkar"**: İç açıda yaylar toplanır, dış açıda çıkarılır; ikisinde de sonuç ikiye bölünür.
- **"Kirişlerde açı, teğetlerde kenar"**: Kirişler dörtgeninde karşı açılar toplamı 180°, teğetler dörtgeninde karşı kenarlar toplamı eşittir.
- **"Kuvvet sabittir"**: |PA| · |PB| her kesen için aynıdır; teğette |PT|².
:::

## 14. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Çokgende açı ve köşegen:** İç açı, dış açı ya da köşegen sayısından kenar sayısına geçiş. Strateji: her zaman dış açıya dönün; dış açılar toplamı sabit 360° olduğu için hesap kısalır.
2. **Dörtgende yükseklik bulma:** Yamuk ve paralelkenarda yükseklik çoğunlukla verilmez. Strateji: köşelerden dikme indirip 3-4-5, 5-12-13 ya da 30°-60°-90° üçgeni arayın.
3. **Alan oranı ve "nokta nerede olursa olsun" soruları:** Paralelkenarda kenar üzerindeki nokta ile oluşan üçgen her zaman alanın yarısıdır; yamukta yan üçgenlerin alanları eşittir. Strateji: taban ve yükseklik aynı kalıyorsa alan da aynı kalır.
4. **Özel dörtgen ayırt etme:** "Köşegenleri dik ama birbirini ortalamayan dörtgen hangisidir?" gibi sorular (cevap: deltoit). Strateji: her dörtgen için köşegenlerin eşit mi, dik mi, birbirini ortalıyor mu olduğunu gösteren küçük bir tablo ezberleyin.
5. **Çemberde açı:** Önce köşenin yerini (merkez, çember üzeri, iç, dış) belirleyin, sonra tablodaki formülü uygulayın. Çapı gören açıyı (90°) ve kirişler dörtgenini (karşı açılar 180°) hemen fark edin.
6. **Kuvvet bağıntıları:** Kesişen kirişler ve kesen-teğet soruları. Strateji: P'den kesim noktalarına olan **tüm** uzunlukları yazın; parçaları değil.
7. **Daire dilimi, halka ve taralı alan:** Taralı alanlar genellikle "büyük şekil − küçük şekil" ya da "parçaların toplamı" olarak hesaplanır. Strateji: alanı doğrudan bulmaya çalışmadan önce hangi bilinen şekillerden oluştuğunu belirleyin.

Son olarak her sonucu kontrol edin: kiriş çaptan, dik kenar hipotenüsten uzun olamaz; dörtgende açılar toplamı 360°'dir; uzunluk cm, alan cm² ile ifade edilir.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın çokgenler, dörtgenler ve çember-daire kazanımları ile ÖSYM'nin KPSS Genel Yetenek ve TYT Temel Matematik sınavlarındaki geometri kapsamı esas alınarak, alandaki genel kabul görmüş geometri bilgileri doğrultusunda özgün olarak hazırlanmıştır. Tüm örneklerin sayısal sonuçları hesaplanarak doğrulanmıştır. Bazı adlandırmalar (ör. "deltoit / deltoid", "kirişler dörtgeni / çembersel dörtgen") kaynaklara göre farklılık gösterebilir.
:::
