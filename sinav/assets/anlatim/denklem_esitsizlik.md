:::bilgi Bu konuda neler öğreneceksiniz?
- Denklem, özdeşlik, çözüm kümesi kavramları ve eşitliğin korunması ilkesi
- Birinci dereceden bir bilinmeyenli denklemler; paydalı ve parametreli denklemler, tanımsızlık koşulu
- Birinci dereceden iki ve üç bilinmeyenli denklem sistemleri; yok etme, yerine koyma ve taraf tarafa işlem yöntemleri
- Bir denklem sisteminin tek çözümlü, sonsuz çözümlü ya da çözümsüz olma koşulları
- Eşitsizliklerin özellikleri, aralık gösterimi, birinci dereceden eşitsizlikler ve eşitsizlik sistemleri
- Değişkenlerin aralıkları verildiğinde toplam, fark, çarpım ve kare ifadelerinin aralığını bulma
- Mutlak değerin tanımı ve geometrik anlamı; mutlak değerli ifadeleri açma, mutlak değerli denklem ve eşitsizlikler
- Sayı basamakları ve rakam kısıtları ile kurulan denklemler; sayı tabanlarında çözümleme
:::

## 1. Temel Kavramlar

### Denklem ve özdeşlik

İçinde en az bir bilinmeyen bulunan ve bilinmeyenin yalnızca bazı değerleri için doğru olan eşitliğe **denklem** denir. 2x + 3 = 11 eşitliği yalnızca x = 4 için doğrudur; bu nedenle bir denklemdir. Bilinmeyenin **her** değeri için doğru olan eşitliğe ise **özdeşlik** denir: 2(x + 3) = 2x + 6 eşitliği x yerine hangi gerçek sayı yazılırsa yazılsın doğrudur.

Denklemi doğru kılan değerlere **kök**, köklerin kümesine **çözüm kümesi** (Ç.K.) denir; bu küme tek elemanlı, sonsuz (ör. ℝ) ya da boş (Ø) olabilir.

### Bir denklemin derecesi

Bilinmeyenin en büyük kuvveti denklemin **derecesini** belirler. 3x − 5 = 0 birinci dereceden, x² − 4 = 0 ikinci derecedendir. İkinci dereceden ifadelerin çarpanlarına ayrılması "Çarpanlara Ayırma" konusundadır.

### Eşitliğin korunması ilkesi

Bir eşitliğin iki tarafına aynı işlem uygulanırsa eşitlik bozulmaz:

- İki tarafa aynı sayı eklenebilir ya da iki taraftan aynı sayı çıkarılabilir.
- İki taraf **sıfırdan farklı** aynı sayıyla çarpılabilir ya da bölünebilir.
- Bir terim eşitliğin diğer tarafına **ters işaretle** geçer (bu, iki taraftan aynı terimi çıkarmanın kısa yoludur).

Bilinmeyen içeren bir ifadeye bölmek, o ifadenin sıfır olduğu kökleri kaybettirebilir. Örneğin x² = 3x denkleminde iki taraf x'e bölünürse yalnızca x = 3 bulunur; oysa x = 0 da köktür. Doğru yol x² − 3x = 0 → x(x − 3) = 0 → x ∈ {0, 3} yazmaktır.

## 2. Birinci Dereceden Bir Bilinmeyenli Denklemler

### Genel biçim ve çözüm sayısı

a ve b gerçek sayılar olmak üzere **ax + b = 0** biçimindeki denklemler birinci dereceden bir bilinmeyenli denklemlerdir. Çözüm sayısı katsayılara göre üç durumda incelenir:

| Durum | Çözüm kümesi | Örnek |
|---|---|---|
| a ≠ 0 | Tek çözüm: x = −b/a | 3x − 12 = 0 → x = 4 |
| a = 0 ve b = 0 | ℝ (sonsuz çözüm, özdeşlik) | 0 · x = 0 |
| a = 0 ve b ≠ 0 | Ø (çözüm yok) | 0 · x = 5 |

Bu tablo, **parametreli denklem** sorularının temelidir. Soruda "denklemin çözüm kümesi gerçek sayılardır" deniyorsa x'in katsayısı ve sabit terim ayrı ayrı sıfıra eşitlenir; "çözüm kümesi boş kümedir" deniyorsa x'in katsayısı sıfır, sabit terim sıfırdan farklı olmalıdır.

### Çözüm adımları

1. Parantezler açılır (dağılma özelliği).
2. Paydalı terimler varsa iki taraf paydaların EKOK'u ile çarpılarak paydalar yok edilir.
3. Bilinmeyenli terimler bir tarafa, sabit terimler diğer tarafa toplanır.
4. Bilinmeyenin katsayısına bölünür.
5. Bulunan değer ilk denklemde yerine konarak **sağlama** yapılır.

:::ornek Örnek 1 — Paydalı denklem
(x − 1)/3 − (x + 2)/4 = 1/6

denklemini sağlayan x değeri kaçtır?

A) 8
B) 10
C) 12
D) 14
E) 16
---
**1. adım (paydaları yok et):** Paydalar 3, 4 ve 6'dır; EKOK 12'dir. Her terim 12 ile çarpılır:

4(x − 1) − 3(x + 2) = 2

**2. adım (parantezleri aç):** 4x − 4 − 3x − 6 = 2. Burada eksi işaretinin parantezin **her** terimine dağıtıldığına dikkat edin: −3(x + 2) = −3x − 6.

**3. adım (düzenle):** x − 10 = 2 → x = 12.

**Sağlama:** (12 − 1)/3 − (12 + 2)/4 = 11/3 − 14/4 = 44/12 − 42/12 = 2/12 = 1/6 ✓

−3(x + 2) ifadesini −3x + 6 diye açan öğrenci x + 2 = 2 denklemine, yani x = 0 gibi yanlış bir sonuca ulaşır. **Doğru cevap: C.**
:::

### Paydada bilinmeyen bulunan denklemler ve tanımsızlık koşulu

Paydasında bilinmeyen bulunan bir denklemde önce **paydayı sıfır yapan değerler** belirlenir; bu değerler hiçbir koşulda çözüm olamaz. Paydalar yok edilerek bulunan sonuç bu değerlerden birine eşitse o kök atılır. Bu nedenle paydalı denklemlerde sağlama yalnızca bir kontrol değil, çözümün parçasıdır.

:::ornek Örnek 2 — Tanımsızlık koşulu
2x/(x − 3) = 6/(x − 3) + 1

denkleminin çözüm kümesi aşağıdakilerden hangisidir?

A) Ø
B) {3}
C) {−3}
D) {1}
E) ℝ − {3}
---
**1. adım (koşul):** Payda x − 3 olduğundan x ≠ 3 olmalıdır.

**2. adım (paydayı yok et):** İki taraf (x − 3) ile çarpılır: 2x = 6 + (x − 3) → 2x = x + 3 → x = 3.

**3. adım (koşulla karşılaştır):** Bulunan tek değer x = 3'tür; ancak bu değer paydayı sıfır yapar, dolayısıyla denklemin çözümü olamaz.

Çözüm kümesi **boş kümedir.** Koşulu kontrol etmeyen öğrenci {3} seçeneğini işaretler. **Doğru cevap: A.**
:::

:::ornek Örnek 3 — Parametreli denklem
a ve b birer gerçek sayıdır.

(a − 3)x + 6 = 2x + b

denkleminin çözüm kümesi gerçek sayılar kümesi olduğuna göre a + b toplamı kaçtır?

A) 5
B) 6
C) 9
D) 11
E) 14
---
**1. adım (genel biçim):** Tüm terimler sol tarafa alınır: (a − 3)x − 2x + 6 − b = 0 → (a − 5)x + (6 − b) = 0.

**2. adım (sonsuz çözüm koşulu):** Denklem her x için sağlanacaksa hem x'in katsayısı hem de sabit terim sıfır olmalıdır: a − 5 = 0 → a = 5 ve 6 − b = 0 → b = 6.

**3. adım:** a + b = 11.

Not: Soru "çözüm kümesi boş küme" deseydi a = 5 ve b ≠ 6 olurdu. **Doğru cevap: D.**
:::

## 3. Birinci Dereceden Denklem Sistemleri

### İki bilinmeyenli denklem ve denklem sistemi

a, b ve c gerçek sayılar, a ile b aynı anda sıfır olmamak üzere **ax + by = c** biçimindeki eşitliğe iki bilinmeyenli birinci dereceden denklem denir. Tek başına böyle bir denklemin sonsuz sayıda çözümü vardır (x + y = 5 için (0, 5), (1, 4), …). Grafiği bir **doğrudur.**

İki denklemin birlikte sağlanması istendiğinde **denklem sistemi** elde edilir. Sistemin çözümü, iki denklemi aynı anda sağlayan (x, y) sıralı ikilileridir; geometrik olarak iki doğrunun **ortak noktalarıdır.**

### Yok etme (eleme) yöntemi

Denklemler uygun sayılarla çarpılarak bir bilinmeyenin katsayıları **zıt** yapılır; denklemler taraf tarafa toplanınca o bilinmeyen yok olur.

### Yerine koyma yöntemi

Denklemlerden birinde bilinmeyenlerden biri yalnız bırakılır (ör. y = 7 − 2x) ve diğer denklemde yerine yazılır.

:::ornek Örnek 4 — Yok etme yöntemi
3x + 2y = 16
5x − 4y = 12

denklem sistemine göre x · y çarpımı kaçtır?

A) 4
B) 6
C) 8
D) 10
E) 12
---
**1. adım (y'yi yok et):** Birinci denklem 2 ile çarpılır: 6x + 4y = 32. Bu denklem ikinciyle taraf tarafa toplanır:

(6x + 4y) + (5x − 4y) = 32 + 12 → 11x = 44 → x = 4.

**2. adım (y'yi bul):** 3 · 4 + 2y = 16 → 2y = 4 → y = 2.

**3. adım:** x · y = 4 · 2 = 8.

**Sağlama (ikinci denklem):** 5 · 4 − 4 · 2 = 20 − 8 = 12 ✓ **Doğru cevap: C.**
:::

### Sistemin çözüm sayısı

a₁x + b₁y = c₁ ve a₂x + b₂y = c₂ sisteminde (a₂, b₂, c₂ sıfırdan farklı kabul edilerek) katsayı oranları karşılaştırılır:

| Koşul | Doğruların durumu | Çözüm |
|---|---|---|
| a₁/a₂ ≠ b₁/b₂ | Tek noktada kesişir | Tek çözüm |
| a₁/a₂ = b₁/b₂ ≠ c₁/c₂ | Paraleldir | Çözüm yok (Ø) |
| a₁/a₂ = b₁/b₂ = c₁/c₂ | Çakışıktır | Sonsuz çözüm |

Mantık şudur: x ve y katsayıları orantılıysa doğruların eğimi aynıdır; sabit terimler de aynı oranda ise iki denklem aslında **aynı denklemdir**, değilse doğrular paraleldir.

:::ornek Örnek 5 — Çözümsüz sistem
(m − 1)x + 3y = 5
4x + (m + 3)y = 10

denklem sisteminin çözüm kümesi boş küme olduğuna göre m kaçtır?

A) −5
B) −3
C) 1
D) 3
E) 5
---
**1. adım (katsayı oranları eşit):** (m − 1)/4 = 3/(m + 3) → (m − 1)(m + 3) = 12 → m² + 2m − 3 = 12 → m² + 2m − 15 = 0 → (m + 5)(m − 3) = 0. Buradan m = −5 ya da m = 3 bulunur.

**2. adım (sabit terim oranını kontrol et):** c₁/c₂ = 5/10 = 1/2.

- m = 3 için oranlar: 2/4 = 3/6 = 1/2. Sabit terimlerin oranı da 1/2'dir; doğrular **çakışıktır**, sistem sonsuz çözümlüdür. Bu değer istenmez.
- m = −5 için oranlar: −6/4 = 3/(−2) = −3/2. Bu oran 1/2'den farklıdır; doğrular **paraleldir**, sistem çözümsüzdür ✓

İkinci adımı atlayan öğrenci m = 3'ü de cevap sanabilir. **Doğru cevap: A.**
:::

### Üç bilinmeyenli sistemler ve taraf tarafa işlem

Üç bilinmeyenli sistemlerde genellikle bir bilinmeyen yok edilerek iki bilinmeyenli sisteme inilir. Ancak sınav sorularının önemli bir kısmında daha kısa bir yol vardır: denklemler **taraf tarafa toplanır** ya da çıkarılır. Özellikle denklemler "simetrik" görünüyorsa (her denklemde bilinmeyenlerden ikisi yer alıyorsa) önce hepsini toplamak, toplamı bulmayı sağlar.

:::ornek Örnek 6 — Taraf tarafa toplama
x + y = 7
y + z = 11
x + z = 12

olduğuna göre x · z çarpımı kaçtır?

A) 24
B) 28
C) 32
D) 36
E) 44
---
**1. adım (topla):** Üç denklem taraf tarafa toplanır: 2x + 2y + 2z = 30 → x + y + z = 15.

**2. adım (her bilinmeyeni çek):**
- z = (x + y + z) − (x + y) = 15 − 7 = 8
- x = 15 − (y + z) = 15 − 11 = 4
- y = 15 − (x + z) = 15 − 12 = 3

**3. adım:** x · z = 4 · 8 = 32.

**Sağlama:** 4 + 3 = 7, 3 + 8 = 11, 4 + 8 = 12 ✓ **Doğru cevap: C.**
:::

Aynı fikir çarpmada da işler: pozitif x, y, z için xy = 6, yz = 10, xz = 15 ise taraf tarafa çarpma (xyz)² = 900, yani xyz = 30 verir; buradan z = 5, x = 3, y = 2 bulunur.

:::dikkat Sık yapılan hata
- Paydalı denklemde EKOK ile çarparken **paydasız terimleri** de çarpmayı unutmak: x/2 + 3 = x/3 denkleminde 6 ile çarpınca 3x + 18 = 2x olur, 3x + 3 = 2x değil.
- Kesrin önündeki eksi işaretini yalnızca payın ilk terimine uygulamak: −(x − 4)/3 ifadesi (−x + 4)/3'tür.
- Paydada bilinmeyen varken paydayı sıfır yapan değeri çözüm olarak kabul etmek.
- Denklem sisteminde katsayı oranları eşit çıktığında hemen "çözüm yok" demek: sabit terimlerin oranı da eşitse sistem **sonsuz** çözümlüdür.
:::

## 4. Eşitsizlikler

### Sıralama bağıntısı ve aralık gösterimi

Gerçek sayılar arasında <, ≤, > ve ≥ sembolleriyle kurulan bağıntılara **eşitsizlik** denir. Eşitsizliğin çözüm kümesi genellikle bir **aralıktır** ve aşağıdaki biçimlerde gösterilir:

| Gösterim | Anlamı | Sayı doğrusunda uçlar |
|---|---|---|
| (a, b) | a < x < b (açık aralık) | İki uç da içi boş |
| [a, b] | a ≤ x ≤ b (kapalı aralık) | İki uç da içi dolu |
| [a, b) | a ≤ x < b (yarı açık) | a dolu, b boş |
| (a, ∞) | x > a | ∞ her zaman açık uçtur |
| (−∞, b] | x ≤ b | b dolu |

∞ bir sayı olmadığından köşeli parantezle kapatılmaz.

### Eşitsizliğin özellikleri

1. **Toplama ve çıkarma:** İki tarafa aynı sayı eklemek ya da çıkarmak yönü değiştirmez. a < b ise a + c < b + c.
2. **Pozitif sayıyla çarpma/bölme:** Yön korunur. a < b ve c > 0 ise ac < bc.
3. **Negatif sayıyla çarpma/bölme:** Yön **değişir.** a < b ve c < 0 ise ac > bc. Örneğin 2 < 5 iken −2 > −5'tir.
4. **Taraf tarafa toplama:** Aynı yönlü eşitsizlikler taraf tarafa **toplanabilir:** a < b ve c < d ise a + c < b + d. Taraf tarafa **çıkarma ise yapılmaz.**
5. **Ters alma (çarpmaya göre ters):** a ile b **aynı işaretli** ise 0 < a < b → 1/a > 1/b; yani ters alınca yön değişir. a < 0 < b ise 1/a < 0 < 1/b olduğundan yön korunur.
6. **Kuvvet alma:** 0 < a < b ise aⁿ < bⁿ (n pozitif). Negatif sayılarda çift kuvvet alınırken sıra bozulabilir: −3 < −2 ama 9 > 4.

### Birinci dereceden eşitsizliklerin çözümü

Denklem çözümündeki adımlar aynen uygulanır; tek fark, **negatif bir sayıyla çarpıldığında ya da bölündüğünde yönün çevrilmesidir.** Çift taraflı eşitsizliklerde (a < ... < b) yapılan her işlem üç tarafa birden uygulanır.

:::ornek Örnek 7 — Çift taraflı eşitsizlik
−3 < (5 − 2x)/3 ≤ 5

eşitsizliğini sağlayan kaç farklı x tam sayısı vardır?

A) 11
B) 12
C) 13
D) 14
E) 15
---
**1. adım (3 ile çarp, pozitif olduğu için yön aynı):** −9 < 5 − 2x ≤ 15.

**2. adım (5 çıkar):** −14 < −2x ≤ 10.

**3. adım (−2'ye böl, yön değişir):** 7 > x ≥ −5, yani −5 ≤ x < 7.

**4. adım (tam sayıları say):** −5, −4, …, 6. Sayı: 6 − (−5) + 1 = 12.

Bölme sırasında yönü çevirmeyen öğrenci −5 ≥ x > 7 gibi anlamsız bir sonuca ulaşır ya da uçları yanlış alır. 7'nin dahil olmadığına, −5'in dahil olduğuna dikkat edin. **Doğru cevap: B.**
:::

### Eşitsizlik sistemleri

Birden çok eşitsizliğin **aynı anda** sağlanması isteniyorsa her biri ayrı çözülür ve çözüm kümelerinin **kesişimi** alınır. Örneğin 2x − 1 > 3 ve 3x + 2 ≤ 20 sisteminde birinci eşitsizlikten x > 2, ikinciden x ≤ 6 bulunur; sistemin çözüm kümesi (2, 6] aralığıdır. "veya" bağlacıyla verilen eşitsizliklerde ise çözüm kümelerinin **birleşimi** alınır.

### Aralıkları verilen değişkenlerle kurulan ifadeler

Sık sorulan bir tür, değişkenlerin aralıkları verilip bir ifadenin aralığının istendiği sorulardır:

- **Toplam (x + y):** Aralıklar taraf tarafa toplanır.
- **Fark (x − y):** Doğrudan çıkarılmaz; önce −y'nin aralığı bulunur (y'nin aralığı −1 ile çarpılır, uçlar yer değiştirir), sonra x ile toplanır.
- **Katsayılı ifade (2x − 3y gibi):** Her terimin aralığı ayrı bulunur, sonra toplanır.
- **Çarpım (x · y):** Uç değerlerin dört çarpımı (sol·sol, sol·sağ, sağ·sol, sağ·sağ) hesaplanır; en küçüğü alt sınır, en büyüğü üst sınırdır. İşaretler karışıksa bu yöntem güvenlidir.
- **Kare (x²):** Aralık 0'ı içeriyorsa alt sınır **0** olur (ve 0 değeri alınabilir); üst sınır, uçların karelerinden büyük olanıdır. Aralık 0'ı içermiyorsa uçların kareleri sıralanır.

Örneğin −2 < x < 3 ve −4 < y < 1 için:

- x · y: uç çarpımlar (−2)(−4) = 8, (−2)(1) = −2, 3(−4) = −12, 3 · 1 = 3 → −12 < x · y < 8.
- x²: aralık 0'ı içerir; (−2)² = 4, 3² = 9 → 0 ≤ x² < 9.

:::ornek Örnek 8 — Farkın aralığı
−2 < x < 3 ve −4 < y < 1

olduğuna göre 2x − y ifadesinin alabileceği en büyük tam sayı değeri kaçtır?

A) 6
B) 7
C) 8
D) 9
E) 10
---
**1. adım (2x):** −4 < 2x < 6.

**2. adım (−y):** −4 < y < 1 eşitsizliği −1 ile çarpılır, yön değişir: 4 > −y > −1, yani −1 < −y < 4.

**3. adım (taraf tarafa topla):** −4 + (−1) < 2x − y < 6 + 4 → −5 < 2x − y < 10.

**4. adım:** 10 dahil olmadığından en büyük tam sayı değeri **9**'dur.

Aralıkları doğrudan çıkaran öğrenci (−4 − (−4) < 2x − y < 6 − 1) 0 < 2x − y < 5 gibi yanlış bir aralık bulur. Açık uç olan 10'u seçen öğrenci de yanılır. **Doğru cevap: D.**
:::

:::dikkat Sık yapılan hata
- Eşitsizliği negatif bir sayıyla çarparken ya da bölerken **yönü çevirmemek.**
- İki eşitsizliği taraf tarafa **çıkarmak.** Fark her zaman "ters işaretlinin toplamı" olarak bulunur.
- İşareti bilinmeyen bir ifadeyle (ör. x ile) eşitsizliğin iki tarafını çarpmak. x'in işareti bilinmiyorsa bu işlem yapılamaz; önce durumlara ayrılmalıdır.
- x² aralığında, aralık 0'ı içerdiği hâlde alt sınırı uçların karelerinden biri sanmak.
- Ters alırken işaret kontrolü yapmamak: −2 < x < 3 için 1/x'in aralığı "1/3 < 1/x < −1/2" değildir; x = 0 aralıkta olduğundan 1/x her iki yönde sınırsız büyür.
:::

## 5. Mutlak Değer

### Tanım ve geometrik anlam

Bir x gerçek sayısının mutlak değeri, x'in sayı doğrusunda **sıfıra olan uzaklığıdır** ve |x| ile gösterilir. Uzaklık negatif olamayacağından |x| ≥ 0'dır. Cebirsel tanım:

**|x| = x (x ≥ 0 ise), |x| = −x (x < 0 ise)**

x negatifken −x pozitiftir: |−7| = −(−7) = 7.

Mutlak değerin en güçlü yorumu şudur: **|x − a|, x ile a sayıları arasındaki uzaklıktır.** Buna göre |x − 3| = 5 denklemi "3'e uzaklığı 5 olan sayılar" anlamına gelir: x = 8 ya da x = −2. |x + 2| ise x'in −2'ye uzaklığıdır.

### Temel özellikler

- **|x| ≥ 0:** Eşitlik yalnızca x = 0 iken sağlanır.
- **|−x| = |x|:** Zıt sayıların mutlak değerleri eşittir.
- **|a − b| = |b − a|:** İki sayı arasındaki uzaklık yönden bağımsızdır.
- **|a · b| = |a| · |b| ve |a / b| = |a| / |b|** (b ≠ 0): Mutlak değer çarpma ve bölmeye dağılır.
- **|aⁿ| = |a|ⁿ;** özel olarak |x|² = x²'dir.
- **√(x²) = |x|:** Karekök her zaman negatif olmayan değeri verir.
- **|a + b| ≤ |a| + |b| (üçgen eşitsizliği):** Eşitlik, a ve b aynı işaretliyken (ya da biri sıfırken) sağlanır.

Mutlak değer toplamaya **dağılmaz:** |3 + (−5)| = 2 iken |3| + |−5| = 8'dir.

### Mutlak değerli ifadeleri açma

Mutlak değerin içindeki ifadenin **işareti biliniyorsa** mutlak değer kaldırılabilir: içerisi pozitif (ya da sıfır) ise ifade aynen, negatif ise başına eksi konarak dışarı çıkar. Bu nedenle soruda verilen aralık ya da sıralama bilgisiyle her mutlak değerin içinin işareti tek tek belirlenir.

İç içe mutlak değerlerde açma işlemi **içten dışa** doğru yapılır.

:::ornek Örnek 9 — Aralık bilgisiyle açma
−3 < x < 1

olduğuna göre |x − 1| + |x + 3| − |x − 5| ifadesinin eşiti aşağıdakilerden hangisidir?

A) x − 1
B) −x − 1
C) x + 9
D) 3x − 1
E) −3x + 9
---
**1. adım (işaret analizi):**
- x < 1 olduğundan x − 1 < 0 → |x − 1| = −(x − 1) = 1 − x
- x > −3 olduğundan x + 3 > 0 → |x + 3| = x + 3
- x < 5 olduğundan x − 5 < 0 → |x − 5| = 5 − x

**2. adım (yerine yaz):** (1 − x) + (x + 3) − (5 − x) = 1 − x + x + 3 − 5 + x = x − 1.

**Değer vererek kontrol (x = 0):** |−1| + |3| − |−5| = 1 + 3 − 5 = −1; x − 1 = −1 ✓

Son terimin önündeki eksiyi ihmal eden öğrenci −x + 9 ya da benzeri bir sonuca gider. **Doğru cevap: A.**
:::

### Mutlak değerli denklemler

- **|f(x)| = a** (a > 0): f(x) = a ya da f(x) = −a. a = 0 ise f(x) = 0. a < 0 ise çözüm yoktur.
- **|f(x)| = |g(x)|:** f(x) = g(x) ya da f(x) = −g(x).
- **|f(x)| = g(x)** (sağ taraf bilinmeyen içeriyor): f(x) = g(x) ya da f(x) = −g(x) çözülür; ancak bulunan köklerde **g(x) ≥ 0** olmalıdır. Bu koşulu sağlamayan kökler atılır.
- **|x − a| + |x − b| = k** türü denklemlerde sayı doğrusu a ve b noktalarıyla bölgelere ayrılır, her bölgede mutlak değerler açılarak ayrı ayrı çözülür.

Pratik bilgi: |x − a| = |x − b| denkleminin tek çözümü, a ile b'nin **orta noktası** x = (a + b)/2'dir; çünkü bu, iki noktaya eşit uzaklıktaki sayıdır.

:::ornek Örnek 10 — Sağ tarafı bilinmeyen içeren denklem
x bir gerçek sayı olmak üzere |x − 4| = 2x + 1

denkleminin çözüm kümesi aşağıdakilerden hangisidir?

A) {1}
B) {−5}
C) {−5, 1}
D) {5}
E) Ø
---
**Koşul:** Mutlak değer negatif olamayacağından 2x + 1 ≥ 0, yani x ≥ −1/2 olmalıdır.

**1. durum:** x − 4 = 2x + 1 → x = −5. Bu değer x ≥ −1/2 koşulunu sağlamaz (sağ taraf 2(−5) + 1 = −9 olur). Kök atılır.

**2. durum:** x − 4 = −(2x + 1) → x − 4 = −2x − 1 → 3x = 3 → x = 1. Koşul sağlanır.

**Sağlama:** |1 − 4| = 3 ve 2 · 1 + 1 = 3 ✓

Koşulu kontrol etmeyen öğrenci {−5, 1} seçeneğini işaretler. **Doğru cevap: A.**
:::

### Mutlak değerli eşitsizlikler

a > 0 olmak üzere:

- **|f(x)| < a ⇔ −a < f(x) < a.** Uzaklık a'dan küçükse sayı iki sınırın **arasındadır.**
- **|f(x)| > a ⇔ f(x) < −a ya da f(x) > a.** Uzaklık a'dan büyükse sayı iki sınırın **dışındadır.**
- **a < |f(x)| < b** (0 ≤ a < b) çift taraflı eşitsizliği iki parçalı bir çözüm verir: −b < f(x) < −a ya da a < f(x) < b.
- a ≤ 0 ise |f(x)| < a eşitsizliğinin çözümü yoktur; |f(x)| > a (a < 0) eşitsizliği ise her x için doğrudur (f tanımlı olduğu sürece).

:::ornek Örnek 11 — Çift taraflı mutlak değer eşitsizliği
2 < |x − 1| ≤ 5

eşitsizliğini sağlayan x tam sayılarının toplamı kaçtır?

A) 3
B) 6
C) 9
D) 12
E) 15
---
**1. adım (iki parçaya ayır):** x − 1'in 0'a uzaklığı 2'den büyük, 5'ten küçük ya da eşit olmalıdır:

−5 ≤ x − 1 < −2 ya da 2 < x − 1 ≤ 5

**2. adım (1 ekle):** −4 ≤ x < −1 ya da 3 < x ≤ 6.

**3. adım (tam sayılar):** Birinci parçadan −4, −3, −2; ikinci parçadan 4, 5, 6.

**4. adım (topla):** (−4 − 3 − 2) + (4 + 5 + 6) = −9 + 15 = 6.

**Geometrik kontrol:** 1'e uzaklığı 3, 4 ya da 5 olan tam sayılar aranmaktadır: 1 ± 3, 1 ± 4, 1 ± 5 → −2, 4, −3, 5, −4, 6 ✓ **Doğru cevap: B.**
:::

### Mutlak değerli ifadelerin en küçük değeri

Toplam biçimindeki |x − a| + |x − b| ifadesi, x'in a ve b noktalarına uzaklıklarının toplamıdır. x, a ile b **arasında** olduğunda bu toplam a ile b arasındaki uzaklığa eşittir ve en küçük değer budur: **en küçük değer |a − b|**, a ile b arasındaki her x için alınır.

Üç terimli |x − a| + |x − b| + |x − c| (a < b < c) ifadesinin en küçük değeri ise x = b, yani **ortanca nokta** için alınır ve c − a'ya eşittir. Genel olarak terim sayısı tek ise ortancada, çift ise ortadaki iki noktanın arasında en küçük değer elde edilir.

Fark ifadesi |x − a| − |x − b| için durum farklıdır: bu ifade −|a − b| ile |a − b| arasında değer alır.

:::ornek Örnek 12 — En küçük değer
f(x) = |x − 2| + |x + 4| + |x − 7|

ifadesinin alabileceği en küçük değer kaçtır?

A) 7
B) 9
C) 11
D) 13
E) 15
---
**1. adım (noktalar):** Mutlak değerlerin içini sıfır yapan noktalar sıralanır: −4 < 2 < 7.

**2. adım (ortanca):** Üç nokta olduğundan en küçük değer ortanca nokta x = 2'de alınır.

**3. adım (hesap):** f(2) = |0| + |6| + |−5| = 0 + 6 + 5 = 11. Bu değer, dıştaki iki nokta arasındaki uzaklığa eşittir: 7 − (−4) = 11 ✓

**Kontrol:** f(0) = 13 ve f(7) = 16, ikisi de 11'den büyüktür. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata
- |x| = −x eşitliğini "imkânsız" sanmak. Bu eşitlik x ≤ 0 olan her sayı için doğrudur.
- |f(x)| = g(x) denkleminde g(x) ≥ 0 koşulunu kontrol etmemek.
- |x − 3| > 2 eşitsizliğini −2 < x − 3 < 2 diye açmak. "Büyüktür" dışarıyı, "küçüktür" içeriyi verir.
:::

## 6. Sayı Basamakları ile Kurulan Denklemler

### Çözümleme ve rakam kısıtları

Rakam, sayı ve basamak değeri kavramları "Temel Kavramlar" konusunda; iki basamaklı sayılarla kurulan temel problemler "Problemler" konusunda ele alınmıştır. Burada odak, basamak bilgisiyle **denklem kurmak** ve rakam kısıtlarıyla çözümleri **saymaktır.** Temel yazımlar:

- İki basamaklı **ab** sayısı: 10a + b (a ≠ 0)
- Üç basamaklı **abc** sayısı: 100a + 10b + c (a ≠ 0)
- ab + ba = 11(a + b); ab − ba = 9(a − b)
- abc − cba = 99(a − c)
- abc = 10 · ab + c; abc = 100a + bc (sağdaki iki basamak birlikte)

Rakam kısıtları çözümün parçasıdır: her harf 0–9 arasında bir **tam sayıdır**, en soldaki basamak 0 olamaz, "rakamları farklı" deniyorsa harfler farklıdır. Bu kısıtlar sayesinde tek denklemin bile çözümleri sonlu sayıdadır ve tek tek sayılabilir.

:::ornek Örnek 13 — Rakamlar toplamının katı
İki basamaklı ab sayısı, rakamları toplamının 7 katına eşittir.

Bu koşulu sağlayan kaç farklı ab sayısı vardır?

A) 1
B) 2
C) 3
D) 4
E) 5
---
**1. adım (denklem):** 10a + b = 7(a + b) → 10a + b = 7a + 7b → 3a = 6b → **a = 2b.**

**2. adım (rakam kısıtı):** a ≠ 0 ve a ≤ 9 olmalıdır. b = 1, 2, 3, 4 için a = 2, 4, 6, 8 olur; b = 5 için a = 10 rakam değildir. b = 0 için a = 0 olur, bu da iki basamaklı sayı vermez.

**3. adım (sayılar):** 21, 42, 63, 84 → 4 sayı.

**Sağlama:** 63 = 7 · (6 + 3) = 7 · 9 ✓ **Doğru cevap: D.**
:::

:::ornek Örnek 14 — Üç basamaklı sayı ve ters çevrilmiş hâli
abc ve cba üç basamaklı sayılardır.

abc − cba = 396 ve a + b + c = 15

olduğuna göre bu koşulları sağlayan kaç farklı abc sayısı vardır?

A) 2
B) 3
C) 4
D) 5
E) 6
---
**1. adım (fark):** abc − cba = 99(a − c) = 396 → a − c = 4.

**2. adım (kısıtlar):** cba üç basamaklı olduğundan c ≥ 1, dolayısıyla a ≥ 5. Toplam koşulundan b = 15 − a − c = 15 − a − (a − 4) = 19 − 2a. b'nin 0 ile 9 arasında olması için 5 ≤ a ≤ 9 olmalıdır.

**3. adım (listele):**
| a | c | b |
|---|---|---|
| 5 | 1 | 9 |
| 6 | 2 | 7 |
| 7 | 3 | 5 |
| 8 | 4 | 3 |
| 9 | 5 | 1 |

Sayılar: 591, 672, 753, 834, 915 → 5 sayı. **Sağlama:** 915 − 519 = 396 ✓ **Doğru cevap: D.**
:::

### Sayı tabanları ve çözümleme

Günlük hayatta **onluk** taban kullanılır. Genel olarak k tabanında (k ≥ 2 tam sayı) yalnızca 0, 1, …, k − 1 rakamları kullanılır ve basamak değerleri k'nin kuvvetleridir:

**(abc)ₖ = a · k² + b · k + c** (her rakam k'den küçük, a ≠ 0)

- **k tabanından 10 tabanına:** Sayı çözümlenir. (213)₄ = 2 · 16 + 1 · 4 + 3 = 39.
- **10 tabanından k tabanına:** Sayı art arda k'ye bölünür; kalanlar **sondan başa** doğru yazılır. 39'u 4 tabanına çevirirken 39 = 4 · 9 + 3, 9 = 4 · 2 + 1, 2 = 4 · 0 + 2 → (213)₄.
- Bir tabanda yazılan sayının rakamları tabandan küçük olmalıdır; bu bilgi taban sorularında "tabanın en küçük değeri" gibi kısıtlar verir. (352)ₖ yazılabiliyorsa k ≥ 6'dır.

:::ornek Örnek 15 — Tabanda bilinmeyen rakam
(2a1)₅ = 66

olduğuna göre a rakamı kaçtır?

A) 0
B) 1
C) 2
D) 3
E) 4
---
**1. adım (çözümle):** (2a1)₅ = 2 · 5² + a · 5 + 1 = 50 + 5a + 1 = 51 + 5a.

**2. adım (denklem):** 51 + 5a = 66 → 5a = 15 → a = 3.

**3. adım (kısıt):** 5 tabanında rakamlar 0–4 arasındadır; a = 3 geçerlidir.

**Sağlama:** (231)₅ = 50 + 15 + 1 = 66 ✓ **Doğru cevap: D.**
:::

## 7. Özet Tablo

| Konu | Kural | Dikkat |
|---|---|---|
| ax + b = 0 | a ≠ 0 ise x = −b/a | a = b = 0 → ℝ; a = 0, b ≠ 0 → Ø |
| Paydalı denklem | EKOK ile çarp | Paydayı sıfır yapan kök atılır |
| Sistem (eleme) | Katsayıları zıt yap, topla | Sağlamayı ikinci denklemde yap |
| Çözüm sayısı | Katsayı oranlarını karşılaştır | Oranlar eşit: c oranı eşitse sonsuz, değilse Ø |
| Simetrik sistem | Hepsini taraf tarafa topla | Önce toplamı bul |
| Negatifle çarpma | Eşitsizlik yön değiştirir | Bölmede de aynı |
| Fark aralığı | x − y = x + (−y) | Taraf tarafa çıkarma yapılmaz |
| Çarpım aralığı | Dört uç çarpımı | En küçüğü ve en büyüğü al |
| x² aralığı | 0 aralıktaysa alt sınır 0 | Üst sınır büyük uçtan |
| Mutlak değer | x − a'nın mutlak değeri, x ile a arasındaki uzaklıktır | Mutlak değer hiçbir zaman negatif değildir |
| Mutlak değer = g(x) | f = g ya da f = −g | Bulunan köklerde g ≥ 0 olmalı |
| Mutlak değer < a | −a < f < a | Sınırların arası |
| Mutlak değer > a | f < −a ya da f > a | Sınırların dışı |
| Mutlak değerler toplamı | En küçük değer ortanca noktada | İki terimde en küçük değer a ile b arasındaki uzaklık |
| Basamak | abc = 100a + 10b + c | İlk rakam ≠ 0, rakam ≤ 9 |
| Taban | (abc)ₖ = ak² + bk + c | Rakamlar k'den küçük |

:::akilda Akılda kalsın
Denklemde ne yaparsanız iki tarafa birden yapın; paydalı denklemlerde **paydayı sıfır yapan değeri** baştan not edin. Sistemlerde katsayılara bakıp çözüm sayısını yorumlayın; simetrik görünen sistemlerde önce hepsini toplayın. Eşitsizlikte iki altın kural vardır: **negatifle çarpınca yön döner** ve **eşitsizlikler çıkarılmaz.** Mutlak değeri **uzaklık** olarak düşünün: |x − a| < r "a'ya r'den yakın", |x − a| > r "a'ya r'den uzak" demektir. Basamak sorularında denklemi kurduktan sonra işin yarısı bitmiştir; diğer yarısı **rakam kısıtlarıdır.**
:::

## 8. Sınava Hazırlık: Soru Tipleri ve Çözüm Stratejileri

### En sık karşılaşılan soru tipleri

1. **Denklem çözme:** Paydalı ve parantezli denklemlerde EKOK ile çarpın, sağlama yapın.
2. **Parametreli denklemler:** Denklemi ax + b = 0 biçimine getirip "ℝ" ya da "Ø" koşulunu katsayılarla yorumlayın.
3. **Denklem sistemleri:** Yok etme yöntemi çoğu soruda en hızlı yoldur. Soru yalnızca x + y ya da xy istiyorsa bilinmeyenleri tek tek bulmadan taraf tarafa işlemle sonuca gidilebilir.
4. **Çözüm sayısı yorumu:** "Sonsuz çözüm", "çözüm yok" ifadeleri katsayı oranlarıyla çözülür; bulunan değerlerin sabit terim oranıyla kontrolü unutulmaz.
5. **Eşitsizlik çözme ve tam sayı sayma:** Uçların dahil olup olmadığına dikkat edin. [a, b] aralığındaki tam sayı sayısı b − a + 1'dir (a, b tam sayıysa).
6. **Aralıkla verilen ifadeler:** Fark, çarpım ve kare ifadelerinde yukarıdaki kurallar uygulanır. "En büyük tam sayı değeri" sorularında açık uca dikkat edin.
7. **Mutlak değer açma:** Verilen sıralama ya da aralıkla her mutlak değerin içinin işaretini belirleyin. Emin olmadığınızda aralıktan bir değer verip seçenekleri test edin.
8. **Mutlak değerli denklem ve eşitsizlik:** Uzaklık yorumunu kullanın.
9. **Basamak ve taban denklemleri:** Çözümleyin, rakam kısıtlarıyla çözümleri sayın.

### Zaman kazandıran stratejiler

- **Değer verme:** Mutlak değer açma ve ifade sadeleştirme sorularında aralıktan uygun bir sayı seçip hem soruyu hem seçenekleri hesaplayın; tek uyan seçenek doğrudur.
- **Sayı doğrusu çizimi:** Kısa bir taslak, uçların açık/kapalı durumundaki hataları önler.
- **Geriye doğru kontrol:** Sonucu ilk denklemde yerine koymak, tanımsızlık ve işaret hatalarının çoğunu yakalar.

### Çalışma önerisi

- Mutlak değerde tanımı ezberlemek yerine uzaklık yorumunu içselleştirin; bu yorum denklem, eşitsizlik ve en küçük değer sorularının hepsinde işe yarar.
- Basamak sorularında "Temel Kavramlar" ve "Problemler" konularındaki çözümleme bilgilerini tekrar edin; taban sorularında 2, 3, 4 ve 5'in kuvvetlerini hazır bilin.
- Hap kartlarla kuralları tekrar edip karışık sorularla hız çalışması yapın. Bu konu; çarpanlara ayırma, fonksiyonlar ve problemlerin ortak altyapısıdır.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın sayılar ve cebir öğrenme alanında yer alan birinci dereceden denklem ve eşitsizlikler, mutlak değer ve sayı basamakları ile ilgili kazanımları ile ÖSYM'nin TYT Temel Matematik ve KPSS Genel Yetenek (matematik) kapsamı esas alınarak, yerleşik matematik bilgisi doğrultusunda özgün olarak hazırlanmıştır. Sınav kapsamlarının ve soru dağılımlarının yıldan yıla değişebileceği göz önünde bulundurularak güncel kılavuzlar takip edilmelidir. Örnek soruların tamamı özgündür ve her sonuç yerine koyma ya da ikinci bir yöntemle kontrol edilmiştir.
:::
