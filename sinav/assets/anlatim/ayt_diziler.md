:::bilgi Bu konuda neler öğreneceksiniz?
- Gerçek sayı dizisinin tanımı, genel terim, sonlu dizi, sabit dizi ve dizilerin eşitliği
- Genel terimi verilen dizide terim bulma, "kaçıncı terim" ve "kaç terim" soruları
- İndirgemeli (rekürsif) tanımlı diziler
- Artan, azalan ve monoton olmayan diziler; monotonluğun fark ve oran yöntemiyle incelenmesi
- Aritmetik dizi: genel terim, iki terim arasındaki ilişki, ortanca terim, ilk n terim toplamı
- Geometrik dizi: genel terim, ortak çarpan, geometrik ortalama, ilk n terim toplamı
- Sonsuz geometrik seri, yakınsaklık koşulu ve devirli ondalık sayılar
- Toplam (Σ) sembolü, özellikleri, temel toplam formülleri ve teleskopik toplam
- Faiz, değer kaybı, nüfus, sekerek yükselen top gibi gerçek hayat problemleri
:::

## 1. Dizi Kavramı ve Genel Terim

### Tanım

Pozitif tam sayılar kümesinden (ℤ⁺) gerçek sayılar kümesine tanımlı her fonksiyona **gerçek sayı dizisi** denir. f: ℤ⁺ → ℝ fonksiyonunda f(n) yerine **aₙ** yazılır ve dizi (aₙ) ile gösterilir. aₙ ifadesine dizinin **genel terimi**, n'ye terimin **sıra numarası (indis)** denir.

Örneğin aₙ = 2n + 1 dizisinin terimleri 3, 5, 7, 9, ... şeklindedir. Burada a₁ = 3 birinci terim, a₄ = 9 dördüncü terimdir.

Bir ifadenin dizi belirtmesi için **her** pozitif tam sayı n için tanımlı bir gerçek sayı vermesi gerekir. Bu koşul sınavda sıkça "hangisi bir dizinin genel terimi olamaz?" biçiminde sorulur. Kontrol edilecek durumlar:

- Paydayı sıfır yapan pozitif tam sayı var mı? (ör. 1/(n − 4) ifadesinde n = 4)
- Çift dereceli kökün içi negatif olabiliyor mu? (ör. √(3 − n) ifadesinde n = 4 için √(−1))
- Logaritmanın içi pozitif ve tabanı uygun mu? (ör. log(n − 2) ifadesinde n = 1 ve n = 2)

Terimin **sıfır** olması sorun değildir; tanımsız olması sorundur. aₙ = (n − 3)² dizisinin üçüncü terimi 0'dır ve bu ifade bir dizidir.

### Sonlu dizi, sabit dizi, eşit diziler

Tanım kümesi {1, 2, 3, ..., k} olan diziye **sonlu dizi** denir. Örneğin "aₙ = 2n − 1, n ≤ 30" 30 terimli sonlu bir dizidir.

Bütün terimleri birbirine eşit olan diziye **sabit dizi** denir. aₙ = (6n + 9)/(2n + 3) dizisinde her terim 3'tür; dizi sabittir. Parametreli sorularda "dizi sabit dizi ise" ifadesi, genel terimin n'ye bağlı olmaması, yani pay ile paydanın orantılı olması demektir: (an + b)/(cn + d) ifadesi sabitse a/c = b/d olur.

Her n için aₙ = bₙ ise (aₙ) ve (bₙ) dizileri **eşittir**.

:::ornek Örnek 1 — Kaçıncı terim
Genel terimi aₙ = (3n + 5)/(n + 1) olan dizinin kaçıncı terimi 17/5'tir?

A) 2
B) 3
C) 4
D) 5
E) 6
---
(3n + 5)/(n + 1) = 17/5 eşitliğinde içler-dışlar çarpımı yapılır: 5(3n + 5) = 17(n + 1) → 15n + 25 = 17n + 17 → 2n = 8 → n = 4.

Kontrol: a₄ = (12 + 5)/(4 + 1) = 17/5 ✓.

Bu dizi aₙ = 3 + 2/(n + 1) biçiminde de yazılabilir; bütün terimleri 3'ten büyüktür. Bu yüzden örneğin 13/5 = 2,6 değeri dizinin terimi olamaz; aynı işlem yapılırsa n = −6 bulunur. Kural şudur: **bulunan n pozitif tam sayı olmalıdır.** Negatif ya da kesirli çıkan n, o değerin dizinin terimi olmadığını gösterir. **Doğru cevap: C.**
:::

### Kaç terim soruları

"Dizinin kaç terimi şu koşulu sağlar?" sorularında koşul n cinsinden bir eşitsizliğe çevrilir, sonra uygun **pozitif tam sayıların** sayısı bulunur. aₙ = (n + 12)/n gibi kesirli terimlerde önce bölme yapılır: aₙ = 1 + 12/n. Terimin tam sayı olması için n, 12'nin pozitif böleni olmalıdır; 12'nin 6 pozitif böleni olduğundan 6 terim tam sayıdır.

:::ornek Örnek 2 — Hangisi dizi değildir (öncüllü)
Aşağıdaki ifadelerden hangileri bir dizinin genel terimi olabilir?

I. aₙ = √(n − 1)
II. bₙ = 1/(n² − 5n + 6)
III. cₙ = log₂(n + 1)

A) Yalnız I
B) Yalnız III
C) I ve III
D) II ve III
E) I, II ve III
---
**I:** n = 1 için √0 = 0; n ≥ 1 için kökün içi negatif olmaz. Dizi belirtir.

**II:** n² − 5n + 6 = (n − 2)(n − 3) olduğundan n = 2 ve n = 3 için payda sıfırdır. b₂ ve b₃ tanımsızdır; dizi belirtmez.

**III:** n + 1 ≥ 2 > 0 olduğundan logaritma her n için tanımlıdır. Dizi belirtir.

II'yi doğru sanan öğrenci paydanın köklerinin pozitif tam sayı olup olmadığını kontrol etmemiştir. **Doğru cevap: C.**
:::

**Sınav ipucu:** "Dizi belirtir mi?" sorularında payda, çift kök ve logaritma için yalnızca pozitif tam sayıları kontrol edin; paydanın kökü kesirli ya da negatifse (ör. 2n − 3 = 0 → n = 1,5) sorun yoktur.

## 2. İndirgemeli Diziler ve Monotonluk

### İndirgemeli (rekürsif) tanım

Bir dizi, ilk terimi (veya ilk birkaç terimi) ve bir terimin önceki terimlerle bağıntısı verilerek de tanımlanabilir. Bu tanıma **indirgemeli tanım** denir. Örneğin a₁ = 2 ve aₙ₊₁ = aₙ + 2n bağıntısıyla terimler sırayla bulunur: a₂ = 4, a₃ = 8, a₄ = 14, a₅ = 22.

Çok ilerideki bir terim istendiğinde bağıntı n = 1, 2, ..., k − 1 için alt alta yazılır ve **taraf tarafa toplanır** (fark bağıntısında) ya da **taraf tarafa çarpılır** (oran bağıntısında). Ara terimler sadeleşir.

- aₙ₊₁ − aₙ = f(n) ise aₖ = a₁ + f(1) + f(2) + ... + f(k − 1).
- aₙ₊₁ / aₙ = g(n) ise aₖ = a₁ · g(1) · g(2) · ... · g(k − 1).

:::ornek Örnek 3 — İndirgemeli dizide uzak terim
a₁ = 3 ve her n pozitif tam sayısı için aₙ₊₁ = aₙ + 2n + 1 olduğuna göre a₂₀ kaçtır?

A) 400
B) 402
C) 399
D) 420
E) 380
---
Bağıntı n = 1'den 19'a kadar yazılıp taraf tarafa toplanır:

a₂₀ − a₁ = Σ (n = 1'den 19'a) (2n + 1) = 2 · (19 · 20/2) + 19 = 380 + 19 = 399.

a₂₀ = 3 + 399 = 402.

Kontrol: Genel terim aₙ = n² + 2 olarak tahmin edilebilir; a₁ = 3 ✓ ve aₙ₊₁ − aₙ = (n + 1)² − n² = 2n + 1 ✓. a₂₀ = 400 + 2 = 402.

399 seçeneği yalnızca farkların toplamını, 400 ise n² kısmını alıp başlangıcı yanlış hesaplayan öğrenciyi hedefler. **Doğru cevap: B.**
:::

### Monotonluk

Her n ∈ ℤ⁺ için:

| Koşul | Dizinin adı |
|---|---|
| aₙ₊₁ > aₙ | Artan |
| aₙ₊₁ < aₙ | Azalan |
| aₙ₊₁ ≥ aₙ | Azalmayan |
| aₙ₊₁ ≤ aₙ | Artmayan |
| aₙ₊₁ = aₙ | Sabit |

Artan, azalan, azalmayan ya da artmayan dizilere **monoton dizi** denir. İnceleme için iki yol vardır:

1. **Fark yöntemi:** aₙ₊₁ − aₙ ifadesinin işaretine bakılır. aₙ = 5 − 2n için fark −2'dir; dizi azalandır.
2. **Oran yöntemi:** Terimleri pozitif dizilerde aₙ₊₁/aₙ oranı 1 ile karşılaştırılır. aₙ = 3ⁿ/n! için oran 3/(n + 1)'dir; n ≥ 3 için 1'den küçüktür.

(an + b)/(cn + d) biçimindeki diziler için hızlı yol, ifadeyi **tam kısım + kalan** şeklinde yazmaktır: aₙ = (kn + 3)/(n + 1) = k + (3 − k)/(n + 1). n büyüdükçe 1/(n + 1) azalır; 3 − k pozitifse dizi azalan, negatifse artan, sıfırsa sabittir. Daha genel bir kural olarak, n'nin alabildiği değerlerde payda pozitif kaldıkça işaret ad − bc ifadesine bağlıdır: ad − bc > 0 ise artan, < 0 ise azalan.

:::dikkat Sık yapılan hata
aₙ = (−1)ⁿ · n dizisinde terimlerin mutlak değeri sürekli artar (1, 2, 3, ...), ancak terimler −1, 2, −3, 4, ... biçiminde işaret değiştirir. Bu dizi **monoton değildir.** Benzer biçimde ortak çarpanı negatif olan her geometrik dizi monoton değildir. "Mutlak değerler artıyor" gözlemi monotonluk için yeterli değildir.
:::

:::ornek Örnek 4 — Parametreli monotonluk
m bir gerçek sayı olmak üzere aₙ = (mn − 4)/(2n + 1) dizisi azalan bir dizidir. Buna göre m'nin alabileceği en büyük tam sayı değeri kaçtır?

A) −9
B) −8
C) −7
D) 0
E) 8
---
(an + b)/(cn + d) kalıbında a = m, b = −4, c = 2, d = 1'dir. ad − bc = m · 1 − (−4) · 2 = m + 8.

Dizi azalan olacaksa m + 8 < 0 → m < −8. En büyük tam sayı m = −9'dur.

m = −8 için ifade (−8n − 4)/(2n + 1) = −4 olur; dizi sabittir, azalan değildir. Bu nedenle −8 seçeneği yanlıştır. **Doğru cevap: A.**
:::

**Sınav ipucu:** Kesirli genel terimlerde önce "tam kısım + kalan" yazımını deneyin; hem monotonluk hem "kaç terimi tam sayıdır" hem de sabit dizi soruları bu tek dönüşümle çözülür.

## 3. Aritmetik Dizi

### Tanım ve genel terim

Ardışık iki teriminin farkı sabit olan diziye **aritmetik dizi**, bu sabit farka **ortak fark** (d) denir: aₙ₊₁ − aₙ = d.

Genel terim: **aₙ = a₁ + (n − 1)d.** Birinci terimden n. terime gitmek için d farkı (n − 1) kez eklenir.

İki terim arasındaki ilişki: **aₘ − aₖ = (m − k)d.** Bu ilişki sayesinde ilk terimi bulmadan doğrudan işlem yapılabilir: a₃ = 11 ve a₈ = 26 ise 5d = 15, d = 3 ve a₁₅ = a₈ + 7d = 47.

d > 0 ise dizi artan, d < 0 ise azalan, d = 0 ise sabittir. Aritmetik dizinin genel terimi n'ye göre **birinci dereceden** bir ifadedir (aₙ = dn + (a₁ − d)); bu nedenle aₙ = 7 − 3n bir aritmetik dizidir ve d = −3'tür.

### Ortanca terim ve simetri özelliği

- Ardışık üç terim a, b, c ise **2b = a + c** (b, a ile c'nin aritmetik ortalamasıdır).
- İndis toplamları eşit olan terimlerin toplamları eşittir: p + q = r + s ise aₚ + a_q = aᵣ + aₛ. Örneğin a₂ + a₁₂ = a₅ + a₉ = 2a₇.
- Sonlu bir aritmetik dizide baştan ve sondan eşit uzaklıktaki terimlerin toplamı sabittir: a₁ + aₙ = a₂ + aₙ₋₁ = ...

:::ornek Örnek 5 — Ortanca terim
Bir aritmetik dizide a₄ + a₆ + a₁₄ = 45 olduğuna göre a₈ kaçtır?

A) 9
B) 12
C) 15
D) 18
E) 22,5
---
Her terim a₁ ve d cinsinden yazılır: (a₁ + 3d) + (a₁ + 5d) + (a₁ + 13d) = 3a₁ + 21d = 3(a₁ + 7d) = 3a₈.

3a₈ = 45 → a₈ = 15.

Kısa yol: Üç terimin indisleri toplamı 4 + 6 + 14 = 24'tür; bu, üç tane 8 indisli terimin indis toplamına eşittir (8 + 8 + 8). Bu yüzden toplam 3a₈'dir. 22,5 seçeneği 45'i 2'ye bölen, yani yalnızca iki terim varmış gibi davranan öğrencinin hatasıdır. **Doğru cevap: C.**
:::

### İlk n terimin toplamı

Aritmetik dizide ilk n terim toplamı, terimlerin ortalaması ile terim sayısının çarpımıdır:

**Sₙ = n · (a₁ + aₙ)/2 = n/2 · [2a₁ + (n − 1)d]**

Bu formül, toplamı baştan ve sondan eşleştirme fikrine dayanır: 1 + 2 + ... + 100 toplamında 1 + 100 = 2 + 99 = ... = 101 olan 50 çift vardır; toplam 5050'dir.

Terim sayısı tek ise **Sₙ = n · (ortanca terim)** olur. 15 terimin ortancası 8. terimdir: S₁₅ = 15 · a₈.

Sₙ verildiğinde genel terim **aₙ = Sₙ − Sₙ₋₁** ile bulunur. Aritmetik dizide Sₙ = An² + Bn biçimindedir (sabit terim yoktur) ve ortak fark d = 2A'dır. Sₙ = n² + 3n ise d = 2, a₁ = S₁ = 4 ve aₙ = 2n + 2'dir.

:::ornek Örnek 6 — Toplamdan terime
Bir aritmetik dizinin ilk n teriminin toplamı Sₙ = 2n² − n'dir. Bu dizinin ortak farkı ve 6. terimi sırasıyla aşağıdakilerden hangisidir?

A) 2 ve 11
B) 4 ve 21
C) 4 ve 66
D) 3 ve 21
E) 2 ve 21
---
a₆ = S₆ − S₅ = (72 − 6) − (50 − 5) = 66 − 45 = 21.

Ortak fark: Sₙ = An² + Bn kalıbında A = 2 olduğundan d = 2A = 4. Kontrol: a₁ = S₁ = 1, a₂ = S₂ − S₁ = 6 − 1 = 5; fark 4 ✓. a₆ = 1 + 5 · 4 = 21 ✓.

66 değeri S₆'dır; toplamı terimle karıştıran öğrenci C'yi seçer. d = A (yani 2) alan öğrenci E'ye yönelir. **Doğru cevap: B.**
:::

### Toplamın en büyük ya da en küçük olduğu n

İlk terimi pozitif, ortak farkı negatif bir dizide terimler bir noktadan sonra negatife döner. Pozitif terimler eklendikçe toplam artar, ilk negatif terim eklenince azalmaya başlar. Dolayısıyla **toplam, son pozitif terimde en büyüktür.** a₁ = 50, d = −4 için a₁₃ = 2 > 0, a₁₄ = −2 olduğundan en büyük toplam S₁₃ = 338'dir. Bir terim tam sıfırsa o terim ve bir önceki terimde toplam aynıdır (iki n değeri de en büyük toplamı verir).

:::ornek Örnek 7 — Gerçek hayat (aritmetik toplam)
Bir amfi tiyatronun en ön sırasında 24 koltuk bulunmaktadır ve arkaya doğru her sırada bir önceki sıradan 2 koltuk fazladır. Toplam 18 sıra olduğuna göre amfide kaç koltuk vardır?

A) 696
B) 738
C) 720
D) 774
E) 756
---
Sıralardaki koltuk sayıları a₁ = 24, d = 2 olan aritmetik dizidir.

a₁₈ = 24 + 17 · 2 = 58.

S₁₈ = 18 · (24 + 58)/2 = 9 · 82 = 738.

d'yi 18 kez ekleyen öğrenci a₁₈ = 60 ve S₁₈ = 9 · 84 = 756 bulur; bu, en sık yapılan hatadır. 24 · 18 + 18 · 2 = 468 gibi "her sıraya 2 ekle" yaklaşımları da yanlıştır. **Doğru cevap: B.**
:::

**Sınav ipucu:** Aritmetik dizide birden fazla terim veriliyorsa indis toplamlarına bakın; çoğu soruda a₁ ve d'yi tek tek bulmaya gerek kalmadan ortanca terim üzerinden sonuca gidilir.

## 4. Geometrik Dizi

### Tanım ve genel terim

Ardışık iki teriminin oranı sabit olan (ve terimleri sıfırdan farklı olan) diziye **geometrik dizi**, bu orana **ortak çarpan** (r) denir: aₙ₊₁/aₙ = r.

Genel terim: **aₙ = a₁ · rⁿ⁻¹.** İki terim arasında: **aₘ/aₖ = rᵐ⁻ᵏ**, yani aₘ = aₖ · rᵐ⁻ᵏ.

Ortak çarpana göre davranış:

| Ortak çarpan | Dizinin davranışı (a₁ > 0 için) |
|---|---|
| r > 1 | Artan, terimler büyür |
| 0 < r < 1 | Azalan, terimler sıfıra yaklaşır |
| r = 1 | Sabit dizi |
| −1 < r < 0 | İşaret değiştirir, mutlak değer küçülür |
| r < −1 | İşaret değiştirir, mutlak değer büyür |

### Geometrik ortalama

Ardışık üç terim a, b, c ise **b² = a · c**'dir; b'ye a ile c'nin **geometrik ortalaması** denir. Pozitif terimli dizide b = √(ac) alınır. 4, x, 25 pozitif geometrik dizi ise x = 10'dur. Genel olarak indis toplamları eşit terimlerin **çarpımları** eşittir: a₂ · a₉ = a₄ · a₇ = a₁ · a₁₀.

:::dikkat Aritmetik mi, geometrik mi?
Aritmetik dizide **toplamlar** (2b = a + c), geometrik dizide **çarpımlar** (b² = ac) simetriktir. "Ardışık üç terim" sorusunda dizinin türünü okumadan formül uygulayan öğrenci, ötekinin cevabını bulur; seçeneklerde iki değer de mutlaka vardır. Ayrıca terimleri pozitif denmemişse b² = ac eşitliğinden iki değer (±) çıkabileceği unutulmamalıdır.
:::

:::ornek Örnek 8 — İki terimden genel terim
Terimleri gerçek sayı olan bir geometrik dizide a₃ = 12 ve a₆ = −96'dır. Buna göre a₁ + a₂ toplamı kaçtır?

A) −3
B) 3
C) 9
D) −9
E) 6
---
a₆/a₃ = r³ → r³ = −96/12 = −8 → r = −2.

a₂ = a₃/r = 12/(−2) = −6, a₁ = a₂/r = −6/(−2) = 3.

a₁ + a₂ = 3 + (−6) = −3.

r'yi 2 alan (işareti göz ardı eden) öğrenci a₁ = 3, a₂ = 6 bulur ve 9'u işaretler. Tek dereceli kökte işaret korunur: ∛(−8) = −2. **Doğru cevap: A.**
:::

### İlk n terimin toplamı

r ≠ 1 için:

**Sₙ = a₁ · (rⁿ − 1)/(r − 1)**

(0 < r < 1 için aynı formül a₁(1 − rⁿ)/(1 − r) biçiminde yazılırsa işaretlerle uğraşılmaz.) r = 1 ise dizi sabittir ve Sₙ = n · a₁'dir.

Sₙ = A · Bⁿ − A biçiminde verilen bir toplam, ortak çarpanı B olan geometrik dizinin toplamıdır. Sₙ = 3ⁿ − 1 için aₙ = 2 · 3ⁿ⁻¹ bulunur.

:::ornek Örnek 9 — Geometrik toplam
1 + 2 + 4 + 8 + ... + 2¹⁰ toplamı kaçtır?

A) 1023
B) 1024
C) 2047
D) 2048
E) 4095
---
Terimler 2⁰, 2¹, ..., 2¹⁰'dur; terim sayısı 11'dir (0'dan 10'a kadar 11 üs vardır).

S = 1 · (2¹¹ − 1)/(2 − 1) = 2048 − 1 = 2047.

Terim sayısını 10 alan öğrenci 2¹⁰ − 1 = 1023 bulur. Bu, sınavın en sık kurduğu tuzaktır: **terim sayısı = son üs − ilk üs + 1.** **Doğru cevap: C.**
:::

**Sınav ipucu:** Geometrik dizide iki terim verildiğinde oranlarını alın, aritmetik dizideki gibi farklarını değil; tek dereceli kök alırken işareti koruyun, çift dereceli kökte terimlerin işaretine dair bilgiyi sorudan arayın.

## 5. Sonsuz Geometrik Seri

### Yakınsaklık koşulu

a₁ + a₁r + a₁r² + ... biçimindeki sonsuz toplama **sonsuz geometrik seri** denir. Kısmi toplamlar Sₙ = a₁(1 − rⁿ)/(1 − r)'dir. |r| < 1 iken n büyüdükçe rⁿ sıfıra yaklaşır ve kısmi toplamlar sabit bir değere yaklaşır:

**|r| < 1 ise S = a₁/(1 − r)**

|r| ≥ 1 ise kısmi toplamlar sınırlı bir değere yaklaşmaz; seri **ıraksaktır** ve toplamı bir gerçek sayı değildir. Bu koşul, ÖABT düzeyinde dizilerin limiti ve serilerin yakınsaklığı konusunun en temel örneğidir.

:::dikkat Formülü koşulsuz uygulamak
3 − 6 + 12 − 24 + ... serisinde r = −2'dir. a₁/(1 − r) = 3/3 = 1 formülü "1" sonucunu verir; ancak |r| > 1 olduğundan seri yakınsamaz ve bu sonuç anlamsızdır. Sonsuz seri sorusunda önce |r| < 1 koşulunu kontrol edin; sınav bu tuzağı "hangisi yanlıştır" köklerinde sıkça kullanır.
:::

### Devirli ondalık sayılar

Devirli sayılar sonsuz geometrik seri olarak yazılabilir:

0,777... = 7/10 + 7/100 + ... = (7/10)/(1 − 1/10) = 7/9

0,474747... = 47/100 + 47/10000 + ... = (47/100)/(99/100) = 47/99

Bu, rasyonel sayılar konusundaki "devreden kısım / 9'lar" kuralının gerekçesidir.

:::ornek Örnek 10 — Sekerek yükselen top
Yerden 10 metre yükseklikten bırakılan bir top, yere her çarpışında bir önceki düşüş yüksekliğinin 2/3'ü kadar yükselmektedir. Top duruncaya kadar düşey doğrultuda toplam kaç metre yol alır?

A) 30
B) 40
C) 50
D) 60
E) 20
---
İlk hareket 10 m'lik düşüştür. Sonra top 10 · 2/3 = 20/3 m yükselir ve aynı mesafeyi düşer; ardından 40/9 m yükselip düşer...

Yükselişlerin toplamı: (20/3)/(1 − 2/3) = (20/3)/(1/3) = 20 m. Düşüşler (ilk düşüş hariç) de 20 m'dir.

Toplam yol = 10 + 2 · 20 = 50 m.

30 seçeneği 10/(1 − 2/3) hesabıyla her mesafeyi bir kez sayar; 60 ise ilk düşüşü de iki kez sayar (2 · 30). **Doğru cevap: C.**
:::

:::ornek Örnek 11 — Seriden bilinmeyen
1 + x + x² + x³ + ... = 4 olduğuna göre x kaçtır?

A) 1/4
B) 1/2
C) 3/4
D) 4/3
E) −3/4
---
Seri a₁ = 1, r = x olan geometrik seridir. Toplamın sonlu olması için |x| < 1 olmalıdır.

1/(1 − x) = 4 → 1 − x = 1/4 → x = 3/4. |3/4| < 1 koşulu sağlanır.

4/3 değeri 1 − x = 1/4 yerine x − 1 = 1/3 gibi bir işlem hatasından doğar ve koşulu da sağlamaz. **Doğru cevap: C.**
:::

**Sınav ipucu:** Sonsuz seri sorularında çözümü bulduktan sonra |r| < 1 koşulunu kontrol edin; parametreli sorularda bu koşul çoğu zaman bir kökü eler.

## 6. Toplam (Σ) Sembolü

### Gösterim

Σ (k = 1'den n'ye) aₖ = a₁ + a₂ + ... + aₙ

Burada k **indis değişkeni**, 1 alt sınır, n üst sınırdır. Terim sayısı **üst − alt + 1**'dir. İndis değişkeninin adı önemli değildir: Σ (k = 1'den 5'e) k² = Σ (i = 1'den 5'e) i².

### Özellikler

| Özellik | Kural |
|---|---|
| Sabitin toplamı | Σ (k = 1'den n'ye) c = n · c |
| Sabit çarpan | Σ c · aₖ = c · Σ aₖ |
| Toplama/çıkarma | Σ (aₖ ± bₖ) = Σ aₖ ± Σ bₖ |
| Parçalama | Σ (1'den n'ye) = Σ (1'den m'ye) + Σ (m + 1'den n'ye) |
| İndis kaydırma | Σ (k = 1'den n'ye) aₖ₊₁ = Σ (k = 2'den n + 1'e) aₖ |

Dikkat: Σ aₖ · bₖ ≠ (Σ aₖ) · (Σ bₖ); çarpım toplamın içine dağılmaz.

### Temel toplam formülleri

- Σk = 1 + 2 + ... + n = **n(n + 1)/2**
- Σk² = **n(n + 1)(2n + 1)/6**
- Σk³ = **[n(n + 1)/2]²**
- Σ(2k − 1) = 1 + 3 + ... + (2n − 1) = **n²**
- Σ2k = 2 + 4 + ... + 2n = **n(n + 1)**

### Teleskopik toplam

Genel terim, ardışık iki ifadenin farkı olarak yazılabiliyorsa toplamda ara terimler sadeleşir:

1/(k(k + 1)) = 1/k − 1/(k + 1) → Σ (k = 1'den n'ye) = 1 − 1/(n + 1) = n/(n + 1).

Benzer biçimde 1/((2k − 1)(2k + 1)) = (1/2)·[1/(2k − 1) − 1/(2k + 1)] ve log((k + 1)/k) = log(k + 1) − log k ifadeleri teleskopik toplam verir.

:::ornek Örnek 12 — Sigma özellikleri
Σ (k = 1'den 20'ye) aₖ = 50 ve Σ (k = 1'den 20'ye) bₖ = 30 olduğuna göre Σ (k = 1'den 20'ye) (3aₖ − 2bₖ + 1) toplamı kaçtır?

A) 89
B) 90
C) 91
D) 110
E) 111
---
Doğrusallık özelliğiyle ayrılır: 3 · Σaₖ − 2 · Σbₖ + Σ1 = 3 · 50 − 2 · 30 + 20 = 150 − 60 + 20 = 110.

Σ1 ifadesini 1 alan öğrenci 91'i işaretler. Sabit sayının toplamı, terim sayısıyla çarpılır: Σ (k = 1'den 20'ye) 1 = 20. **Doğru cevap: D.**
:::

:::ornek Örnek 13 — Teleskopik toplam
Σ (k = 1'den 24'e) log₅((k + 1)/k) toplamının değeri kaçtır?

A) 1
B) 2
C) 3
D) 24
E) 25
---
Logaritmanın bölme özelliği: log₅((k + 1)/k) = log₅(k + 1) − log₅k.

Toplam: (log₅2 − log₅1) + (log₅3 − log₅2) + ... + (log₅25 − log₅24) = log₅25 − log₅1 = 2 − 0 = 2.

Alternatif: Toplamların logaritması çarpımın logaritmasıdır: log₅(2/1 · 3/2 · ... · 25/24) = log₅25 = 2. 25 seçeneği logaritma almayı unutan, 24 ise terim sayısını cevap sanan öğrenciyi hedefler. **Doğru cevap: B.**
:::

:::dikkat Üst sınır son terim değildir
3 + 6 + ... + 60 toplamı Σ (k = 1'den 20'ye) 3k ile gösterilir; üst sınır 60 değil, son terimin sıra numarası olan 20'dir. Σ (k = 3'ten 60'a) k ifadesi 3'ten 60'a kadar bütün tam sayıları toplar ve çok farklı bir değerdir. Alt sınır 0'dan başlıyorsa terim sayısı bir artar.
:::

**Sınav ipucu:** Σ sorularında önce toplamı doğrusallıkla parçalara ayırın, sonra Σ1 = terim sayısı kuralını uygulayın; kesirli genel terim görürseniz teleskopik ayrışımı deneyin.

## 7. Gerçek Hayat Problemleri

Dizi problemlerinde iki karar belirleyicidir: **(1) Değişim sabit miktar mı, sabit oran mı? (2) Başlangıç anı birinci terim mi, sıfırıncı terim mi?**

| Durum | Dizi türü | Model |
|---|---|---|
| Her ay 500 TL artan birikim | Aritmetik | aₙ = a₁ + (n − 1) · 500 |
| Her yıl %10 artan nüfus | Geometrik | Pₙ = P₀ · 1,1ⁿ |
| Her yıl %20 değer kaybı | Geometrik | Vₙ = V₀ · 0,8ⁿ |
| Bileşik faiz | Geometrik | A = A₀ · (1 + i)ⁿ |
| Yarılanma (radyoaktif madde) | Geometrik | m = m₀ · (1/2)^(t/T) |
| Merdiven, koltuk sıraları | Aritmetik | Sₙ = n(a₁ + aₙ)/2 |

Başlangıç değeri P₀ ile gösterilirse n yıl sonraki değer P₀ · rⁿ'dir (n çarpma). Başlangıç a₁ alınırsa n yıl sonrası aₙ₊₁ = a₁ · rⁿ'dir. İki gösterim aynı sonucu verir; hata, başlangıcı a₁ alıp aₙ = a₁ · rⁿ⁻¹ yazmaktan doğar.

:::ornek Örnek 14 — Bileşik büyüme
Bir şehrin nüfusu her yıl bir önceki yıla göre %10 artmaktadır. Bugünkü nüfus 200 000 olduğuna göre 3 yıl sonraki nüfus kaçtır?

A) 260 000
B) 264 000
C) 266 200
D) 242 000
E) 292 820
---
Her yıl 1,1 ile çarpılır: 200 000 · 1,1³ = 200 000 · 1,331 = 266 200.

260 000 seçeneği her yıl başlangıç nüfusunun %10'unu ekleyen (aritmetik) yaklaşımdır: 200 000 + 3 · 20 000. 242 000 iki yıl sonrasıdır; 292 820 ise dört yıl sonrasıdır. **Doğru cevap: C.**
:::

:::ornek Örnek 15 — Karışık model (açık uçlu)
Bir koşucu antrenman programında ilk hafta günde 2 km koşuyor; her hafta günlük mesafeyi 0,5 km artırıyor. Haftada 6 gün koşan bu sporcu ilk 8 haftada toplam kaç km koşar?
---
Haftalık günlük mesafeler a₁ = 2, d = 0,5 olan aritmetik dizidir: a₈ = 2 + 7 · 0,5 = 5,5 km.

Sekiz haftanın günlük mesafeleri toplamı: S₈ = 8 · (2 + 5,5)/2 = 30 km.

Her hafta 6 gün koşulduğundan toplam 6 · 30 = **180 km** olur.

Bu örnek, dizi toplamının bir başka sabitle (gün sayısıyla) ölçeklenebileceğini gösterir: Σ 6aₖ = 6 · Σaₖ.
:::

**Sınav ipucu:** Problemi okurken "her seferinde şu kadar" ifadesini aritmetik, "her seferinde yüzde şu kadar / şu katı" ifadesini geometrik diziye çevirin; ardından istenen değerin bir terim mi yoksa bir toplam mı olduğunu kesinleştirin.

## 8. Özet Tablo

| Kavram | Aritmetik dizi | Geometrik dizi |
|---|---|---|
| Tanım | aₙ₊₁ − aₙ = d | aₙ₊₁ / aₙ = r |
| Genel terim | a₁ + (n − 1)d | a₁ · rⁿ⁻¹ |
| İki terim | aₘ − aₖ = (m − k)d | aₘ / aₖ = rᵐ⁻ᵏ |
| Ardışık üç terim | 2b = a + c | b² = ac |
| İndis simetrisi | aₚ + a_q = aᵣ + aₛ | aₚ · a_q = aᵣ · aₛ |
| İlk n terim toplamı | n(a₁ + aₙ)/2 | a₁(rⁿ − 1)/(r − 1) |
| Sonsuz toplam | Yok (d ≠ 0) | −1 < r < 1 ise a₁/(1 − r) |

:::akilda Akılda kalsın
Dizi bir fonksiyondur ve indis daima pozitif tam sayıdır. Aritmetikte **fark ve toplam**, geometrikte **oran ve çarpım** düşünülür. Birinci terimden n. terime (n − 1) adım vardır. Toplamdan terime geçiş daima aₙ = Sₙ − Sₙ₋₁'dir. Sonsuz geometrik seri yalnızca |r| < 1 iken toplanır. Σ sembolünde terim sayısı üst − alt + 1'dir ve sabitlerin toplamı terim sayısıyla çarpılır.
:::

**Sınav ipucu:** Bu tabloyu boş kâğıda ezberden yazabiliyorsanız formül tarafı tamamdır; sınavda zaman kaybı formülden değil, terim sayısı ve işaret hatalarından gelir.

## 9. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Genel terimde yerine koyma:** aₙ verilir, belirli bir terim, "kaçıncı terim" ya da "kaç terim" sorulur. Bulunan n'nin pozitif tam sayı olduğunu kontrol edin.
2. **Dizi belirtme:** Payda, kök ve logaritma koşullarını yalnızca pozitif tam sayılarda inceleyin.
3. **Monotonluk:** aₙ₊₁ − aₙ farkının işareti; kesirli ifadelerde ad − bc kuralı.
4. **İki terimden üçüncüye:** Aritmetikte aₘ − aₖ = (m − k)d, geometrikte aₘ/aₖ = rᵐ⁻ᵏ.
5. **İndis simetrisi:** a₅ + a₁₁ gibi toplamlar 2a₈'e, a₂ · a₉ gibi çarpımlar a₁ · a₁₀'a dönüştürülür.
6. **Toplam formülü / Sₙ'den terim:** aₙ = Sₙ − Sₙ₋₁.
7. **Sonsuz seri ve devirli sayı:** |r| < 1 koşulunu kontrol edin.
8. **Σ işlemleri:** Doğrusallık, temel toplamlar ve teleskopik ayrışım.
9. **Gerçek hayat problemleri:** Faiz, değer kaybı, nüfus, top, merdiven, koltuk dizilişi.
10. **Öncüllü (I-II-III) ve "hangisi yanlıştır" soruları:** Her ifadeyi ayrı ayrı hesapla doğrulayın; en sık tuzak |r| ≥ 1 iken sonsuz toplam yazmak ve işaret değiştiren diziyi monoton saymaktır.

### Zaman kazandıran stratejiler

- **Küçük n ile deneme:** Genel kural emin değilseniz n = 1, 2, 3 için terimleri yazıp seçenekleri test edin.
- **Ortanca terim:** Tek sayıda terimli aritmetik toplamda Sₙ = n · (ortanca terim) hesabı çoğu zaman tek satırdır.
- **Terim sayısı kontrolü:** 2⁰'dan 2¹⁰'a 11 terim vardır; 3'ten 60'a 3'er artan dizide (60 − 3)/3 + 1 = 20 terim vardır.
- **Seçeneklerden geri gitme:** "x kaçtır" sorularında seçenekteki değeri yerine koyup dizinin türünü kontrol etmek hızlıdır.

### Çalışma önerisi

Dizi konusu, logaritma (teleskopik toplamlar), limit (sonsuz seri, dizinin limiti) ve problemler konularıyla iç içedir. Önce hap kartlarla formülleri sağlamlaştırın, ardından karışık sorularda "aritmetik mi geometrik mi" kararını ilk 10 saniyede vermeye çalışın. ÖABT adayları için yakınsak/ıraksak dizi ve seri kavramlarının analiz derslerindeki tanımlarını da tekrar etmek yararlıdır.

**Sınav ipucu:** AYT'de dizi soruları genellikle kısa sürede çözülebilecek türdendir; burada kazandığınız zamanı türev ve integral sorularına aktarın, ancak terim sayısını mutlaka ikinci kez sayın.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın 12. sınıf "Diziler" ünitesindeki gerçek sayı dizileri, aritmetik ve geometrik diziler ve seriler ile ilgili kazanımları ve ÖSYM'nin YKS AYT Matematik testi kapsamı esas alınarak, yerleşik matematik bilgisi doğrultusunda özgün olarak hazırlanmıştır. Sonsuz seri ve yakınsaklık bölümü ÖABT Matematik adaylarının analiz temelini de destekler. Program ve sınav kapsamları zaman içinde güncellenebileceğinden güncel kılavuzların takip edilmesi önerilir. Örneklerin tamamı özgündür; her sonuç ikinci bir yolla kontrol edilmiştir.
:::
