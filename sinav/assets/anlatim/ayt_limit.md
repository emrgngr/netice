:::bilgi Bu konuda neler öğreneceksiniz?
- Limit kavramının sezgisel anlamı: bir fonksiyonun bir noktanın çevresindeki davranışı
- Sağdan ve soldan limit, limitin varlık koşulu ve grafikten limit okuma
- Limit özellikleri; toplam, çarpım, bölüm ve bileşke fonksiyonların limiti
- 0/0, ∞/∞, ∞ − ∞ ve 0 · ∞ belirsizliklerini giderme yöntemleri (çarpanlara ayırma, eşlenik, derece karşılaştırma)
- Sonsuzda limit, köklü ve üstel ifadelerde baskın terim yaklaşımı
- Parçalı tanımlı ve mutlak değerli fonksiyonlarda limit
- Trigonometrik limitler: sin x/x, tan x/x ve 1 − cos x kalıpları
- Süreklilik tanımı, parametreli süreklilik soruları ve süreksizlik türleri
:::

Limit, analizin (türev ve integralin) temel taşıdır. AYT Matematikte limit ve süreklilik soruları hem doğrudan (bir limit hesaplatma, grafikten okuma) hem de türev ve integral sorularının içinde dolaylı olarak karşınıza çıkar. Bu bölümü iyi kavrayan öğrenci, türevin tanımını ve türevlenebilirlik koşullarını da çok daha rahat anlar. ÖABT Matematik adayları için ise limit, analiz alan bilgisinin ilk durağıdır ve tanım düzeyinde kavranması beklenir.

## 1. Limit Kavramı

### Yaklaşma fikri

f(x) = (x² − 4)/(x − 2) fonksiyonunu düşünelim. x = 2'de payda sıfır olduğundan f(2) tanımsızdır. Peki x, 2'ye çok yakın değerler aldığında f(x) ne yapar?

| x | f(x) |
|---|---|
| 1,9 | 3,9 |
| 1,99 | 3,99 |
| 2,01 | 4,01 |
| 2,1 | 4,1 |

x, 2'ye hangi taraftan yaklaşırsa yaklaşsın f(x) değerleri 4'e yaklaşmaktadır. Bu durumu **lim x→2 f(x) = 4** biçiminde yazar, "x ikiye giderken f(x)'in limiti dörttür" diye okuruz.

Tanımın özü şudur: x, a'ya (a'ya **eşit olmadan**) yeterince yaklaştırıldığında f(x) değerleri tek bir L sayısına istenildiği kadar yaklaşıyorsa limit L'dir. Bu tanımdan iki önemli sonuç çıkar:

- Limit, fonksiyonun **a noktasındaki değeriyle değil**, a'nın çevresindeki davranışıyla ilgilidir.
- f(a) tanımsız olsa bile limit var olabilir; f(a) tanımlı olsa bile limit olmayabilir.

ÖABT düzeyinde bu sezgi ε–δ diliyle ifade edilir: her ε > 0 için öyle bir δ > 0 bulunur ki 0 < |x − a| < δ olduğunda |f(x) − L| < ε olur. AYT'de bu biçimsel tanım sorulmaz; ama "0 < |x − a|" kısmı, x'in a'ya eşit alınmadığını açıkça gösterdiği için kavram sorularında işe yarar.

:::ornek Örnek 1 — Değer tablosundan limit yorumu
Bir g fonksiyonu için x = 2,9; 2,99; 2,999 değerlerinde g(x) sırasıyla 7,8; 7,98; 7,998 ve x = 3,1; 3,01; 3,001 değerlerinde g(x) sırasıyla 8,2; 8,02; 8,002 bulunmuştur. g(3) = 5'tir.

Tablodaki eğilim sürdüğüne göre aşağıdakilerden hangisi doğrudur?

A) lim x→3 g(x) = 5'tir.
B) lim x→3 g(x) = 8'dir ve g, x = 3'te süreklidir.
C) lim x→3 g(x) = 8'dir ve g, x = 3'te süreksizdir.
D) g'nin x = 3'te limiti yoktur.
E) lim x→3⁻ g(x) = 7,8'dir.
---
Soldan yaklaşan değerler 7,8 → 7,98 → 7,998 biçiminde 8'e, sağdan yaklaşan değerler 8,2 → 8,02 → 8,002 biçiminde yine 8'e yaklaşmaktadır. İki yan limit eşit olduğundan **lim x→3 g(x) = 8**'dir.

g(3) = 5 ≠ 8 olduğu için fonksiyon bu noktada süreksizdir. A seçeneği limiti fonksiyon değeriyle karıştırır; E seçeneği ise tablodaki ilk değeri limit sanar. Limit, tablodaki herhangi bir değer değil, değerlerin **yaklaştığı** sayıdır. **Doğru cevap: C.**
:::

**Sınav ipucu:** "f(a) tanımsız, o hâlde limit yoktur" ya da "f(a) = 5, o hâlde limit 5'tir" düşünceleri ÖSYM'nin en sevdiği kavram tuzaklarıdır. Limit sorusunu okurken önce "a'nın çevresinde ne oluyor?" diye sorun.

## 2. Sağdan ve Soldan Limit; Grafikten Limit Okuma

### Yan limitler

x, a'ya a'dan büyük değerlerle yaklaşıyorsa (x → a⁺) **sağdan limit**, a'dan küçük değerlerle yaklaşıyorsa (x → a⁻) **soldan limit** hesaplanır.

**Limitin varlık koşulu:** lim x→a f(x) = L olması için

lim x→a⁻ f(x) = lim x→a⁺ f(x) = L

olmalı ve L bir gerçek sayı olmalıdır. Yan limitlerden biri yoksa, ikisi farklıysa ya da sonsuz çıkıyorsa limit (gerçek sayı olarak) yoktur.

Yan limitlere özellikle şu durumlarda bakılır:

- **Parçalı tanımlı fonksiyonlar:** Kuralın değiştiği noktada solda bir kural, sağda başka bir kural geçerlidir.
- **Mutlak değerli ifadeler:** Mutlak değerin içini sıfır yapan noktada ifade iki farklı biçimde açılır.
- **Rasyonel ifadelerde paydayı sıfır yapan nokta:** Payda iki yanda farklı işaret alabilir; sonuç +∞ ya da −∞ olur.
- **Tanım kümesinin ucu:** √x fonksiyonu için x → 0 noktasında yalnız sağdan limit anlamlıdır.

### Grafikten limit okuma

Grafik sorularında şu kuralları uygulayın:

- **Boş (içi boş) nokta:** Fonksiyonun o noktadaki değeri bu değildir; ama grafik oraya yaklaşıyorsa limit o yüksekliktir.
- **Dolu nokta:** Fonksiyonun o noktadaki değerini gösterir; limiti belirlemez.
- **Sıçrama:** Grafik bir noktada iki farklı yüksekliğe yaklaşıyorsa yan limitler farklıdır, limit yoktur.
- **Düşey asimptot:** Grafik yukarı ya da aşağı sınırsız gidiyorsa yan limit ±∞'dur.

:::ornek Örnek 2 — Grafik betimlemesiyle öncüllü soru
Bir f fonksiyonunun grafiği için şu bilgiler veriliyor:
- x = 1'de grafik soldan 2 yüksekliğine, sağdan 2 yüksekliğine yaklaşır; (1, 2) noktası boş, (1, 0) noktası doludur.
- x = 4'te grafik soldan 3 yüksekliğine, sağdan −1 yüksekliğine yaklaşır; (4, −1) noktası doludur.

Buna göre
I. lim x→1 f(x) = 2
II. lim x→4⁺ f(x) = f(4)
III. lim x→1 f(x) + lim x→4⁻ f(x) = 5

ifadelerinden hangileri doğrudur?

A) Yalnız I
B) I ve II
C) I ve III
D) II ve III
E) I, II ve III
---
**I:** x = 1'de iki yan limit de 2'dir; limit 2'dir. Dolu noktanın 0 olması limiti değiştirmez. Doğru.

**II:** x = 4'te sağdan limit −1'dir ve dolu nokta f(4) = −1'i gösterir. Eşitlik sağlanır; f, x = 4'te sağdan süreklidir. Doğru.

**III:** lim x→1 f(x) = 2 ve lim x→4⁻ f(x) = 3; toplam 5'tir. Doğru.

Üç ifade de doğrudur. x = 4'te limit olmaması, yan limitlerin tek tek kullanılmasına engel değildir. **Doğru cevap: E.**
:::

:::ornek Örnek 3 — Parçalı fonksiyonda parametre
f(x) = 2x + m (x < 3 için) ve f(x) = x² − m (x ≥ 3 için) biçiminde tanımlanan f fonksiyonunun x = 3'te limiti olduğuna göre lim x→3 f(x) kaçtır?

A) 6
B) 7,5
C) 8
D) 9
E) 1,5
---
Soldan limit: x < 3 kuralı kullanılır, 2 · 3 + m = 6 + m.

Sağdan limit: x ≥ 3 kuralı kullanılır, 9 − m.

Limit var olduğuna göre 6 + m = 9 − m → 2m = 3 → m = 1,5. Limit 6 + 1,5 = 7,5 bulunur.

E seçeneği m'nin kendisidir; soru m'yi değil limiti istemektedir. Parametreli sorularda bulunan değeri sorunun istediği ifadeye taşımayı unutmayın. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata: dolu noktayı limit sanmak
Grafikte x = a'da hem boş hem dolu nokta varsa limit **boş noktanın** yüksekliğidir (grafik oraya yaklaşıyorsa); dolu nokta yalnız f(a)'yı verir. Ayrıca f(a) tanımsız diye limitin olmadığı sonucuna varmayın. Limit için sorulacak tek soru şudur: "Sol ve sağ kollar aynı yüksekliğe mi yaklaşıyor?"
:::

**Sınav ipucu:** Grafik sorularında her kritik nokta için küçük bir üçlü yazın: (soldan limit, sağdan limit, f(a)). Öncüllerin çoğu bu üç değerden biri ya da ikisinin karşılaştırılmasıyla yanıtlanır.

## 3. Limit Özellikleri ve Bileşke Fonksiyonda Limit

lim x→a f(x) = L ve lim x→a g(x) = M (L, M gerçek sayılar) olsun. Bu durumda:

| Özellik | Sonuç |
|---|---|
| Toplam / fark | lim (f ± g) = L ± M |
| Sabitle çarpım | lim (c · f) = c · L |
| Çarpım | lim (f · g) = L · M |
| Bölüm (M ≠ 0) | lim (f/g) = L/M |
| Kuvvet ve kök | lim fⁿ = Lⁿ; lim ⁿ√f = ⁿ√L (çift n için L ≥ 0) |

Bu özellikler polinom ve rasyonel fonksiyonların neden "yerine koyarak" limitinin bulunduğunu açıklar: polinomlar her noktada süreklidir; rasyonel fonksiyonlar paydayı sıfır yapmayan her noktada süreklidir.

**Uyarı:** Özellikler yalnız limitler **var olduğunda** geçerlidir. lim f ve lim g tek tek olmasa bile lim (f + g) var olabilir. Örneğin f(x) = |x|/x ve g(x) = −|x|/x için x → 0'da iki fonksiyonun da limiti yoktur ama f + g = 0 olduğundan toplamın limiti 0'dır.

### Bileşke fonksiyonun limiti

lim x→a f(g(x)) hesaplanırken önce **t = g(x)** değişkeninin nereye ve hangi yönden gittiği belirlenir; sonra f'nin o noktadaki ilgili (sağdan ya da soldan) limitine bakılır. Dış fonksiyon f, t'nin yaklaştığı noktada sürekliyse sonuç doğrudan f(lim g(x))'tir.

:::ornek Örnek 4 — Limit özelliklerinin uygulanması
lim x→2 f(x) = 4 ve lim x→2 [f(x) + 3g(x)] = −5 olduğuna göre lim x→2 [f(x) · g(x) − g(x)²] kaçtır?

A) −9
B) −12
C) −15
D) −21
E) 21
---
Önce lim g(x) bulunur: 4 + 3 · lim g(x) = −5 → lim g(x) = −3.

İstenen limit: 4 · (−3) − (−3)² = −12 − 9 = −21.

E seçeneği (−3)² terimini −9 yerine +9 olarak almaktan ve işaretleri karıştırmaktan doğar. Limit özellikleri sayesinde fonksiyonların açık kuralını bilmeden yalnız limit değerleriyle işlem yapılabilir. **Doğru cevap: D.**
:::

:::ornek Örnek 5 — Bileşke fonksiyonda yön
g(x) = 2 − x² ve f(t) = t + 1 (t < 2 için), f(t) = 3t (t ≥ 2 için) olsun. lim x→0 f(g(x)) kaçtır?

A) 1
B) 3
C) 6
D) 2
E) Limit yoktur
---
x → 0 iken g(x) = 2 − x² değerleri 2'ye yaklaşır. x ≠ 0 için x² > 0 olduğundan g(x) < 2'dir; yani t = g(x), 2'ye **soldan** yaklaşır.

Bu nedenle lim x→0 f(g(x)) = lim t→2⁻ f(t) = 2 + 1 = 3 bulunur.

C seçeneği (6) f(2) = 3 · 2 değeridir; g(x) hiçbir zaman 2'ye eşit olmadığı için bu değer kullanılmaz. E seçeneği ise f'nin t = 2'de limiti olmadığı için bileşkenin de limiti olmadığını sanmaktır; oysa içteki fonksiyon tek yönden yaklaştığı için tek yan limit yeterlidir. **Doğru cevap: B.**
:::

**Sınav ipucu:** Bileşke limit sorularında içteki fonksiyonun yaklaşma yönünü küçük bir okla (2⁻ ya da 2⁺) not edin. ÖSYM bu tür sorularda genellikle dış fonksiyonun tam o noktada sıçradığı bir grafik verir.

## 4. Belirsizlikler I: 0/0 Biçimi

Yerine koyma 0/0 sonucunu veriyorsa limit "bilinmiyor" demektir; yok demek değildir. 0/0, pay ile paydada ortak bir (x − a) çarpanı bulunduğunun işaretidir.

### Yöntem 1: Çarpanlara ayırma

Pay ve payda çarpanlarına ayrılır, ortak (x − a) çarpanı sadeleştirilir, sonra yerine koyulur. Sık kullanılan özdeşlikler: a² − b² = (a − b)(a + b), a³ − b³ = (a − b)(a² + ab + b²), a³ + b³ = (a + b)(a² − ab + b²).

### Yöntem 2: Eşlenikle çarpma

Köklü ifadelerde (√A − B) ifadesi eşleniği (√A + B) ile çarpılıp bölünür; böylece kök ortadan kalkar ve ortak çarpan görünür hâle gelir.

### Parametreli 0/0 soruları

lim x→a P(x)/(x − a) = L ve L bir gerçek sayıysa **P(a) = 0** olmak zorundadır; aksi hâlde sıfırdan farklı bir sayı sıfıra bölünür ve limit sonsuz olur. Bu gözlem parametreli soruların ilk denklemini verir.

:::ornek Örnek 6 — Küp farkı ile sadeleştirme
lim x→2 (x³ − 8)/(x² + x − 6) limitinin değeri kaçtır?

A) 12/5
B) 5/12
C) 2
D) 12
E) 0
---
x = 2 için pay 8 − 8 = 0, payda 4 + 2 − 6 = 0'dır.

Pay: x³ − 8 = (x − 2)(x² + 2x + 4). Payda: x² + x − 6 = (x − 2)(x + 3).

Sadeleştirince (x² + 2x + 4)/(x + 3) → (4 + 4 + 4)/5 = 12/5.

B seçeneği oranı ters yazmaktır. Aynı sonucu "pay ve paydanın türevlerinin oranı" ile de denetleyebilirsiniz: 3x²/(2x + 1) → 12/5. **Doğru cevap: A.**
:::

:::ornek Örnek 7 — Eşlenik ile çözüm
lim x→5 (x − 5)/(√(x + 4) − 3) limitinin değeri kaçtır?

A) 1/6
B) 3
C) 6
D) 0
E) 9
---
Payda eşleniği (√(x + 4) + 3) ile çarpılıp bölünür:

(x − 5)(√(x + 4) + 3) / (x + 4 − 9) = (x − 5)(√(x + 4) + 3)/(x − 5) = √(x + 4) + 3.

x → 5 iken limit √9 + 3 = 6'dır.

A seçeneği, kökün paydada değil payda olduğu benzer bir sorunun sonucudur (1/6); kökün yeri oranı tersine çevirir. **Doğru cevap: C.**
:::

:::ornek Örnek 8 — Parametre bulma
a ve b gerçek sayılar olmak üzere lim x→−1 (2x² + ax + b)/(x + 1) = −7 olduğuna göre b kaçtır?

A) −3
B) 3
C) 5
D) −5
E) 2
---
Payda x = −1'de sıfırdır; limit gerçek sayı olduğundan pay da sıfır olmalı: 2 − a + b = 0.

Pay (x + 1) çarpanını içerdiğinden 2x² + ax + b = (x + 1)(2x + k) yazılabilir. Limit: 2 · (−1) + k = −7 → k = −5.

(x + 1)(2x − 5) = 2x² − 3x − 5; buradan a = −3, b = −5. Sağlama: 2 − (−3) + (−5) = 0 ✓.

C seçeneği b'nin işaretini, A seçeneği ise a ile b'yi karıştırmaktan kaynaklanır. **Doğru cevap: D.**
:::

**Sınav ipucu:** 0/0 sorularında çarpanlara ayırmadan önce payı ve paydayı x = a'da sıfır yapan çarpanın (x − a) olduğunu bilin; polinom bölmesi yapmadan "(x − a)(…)" kalıbını katsayı karşılaştırarak hızla bulabilirsiniz.

## 5. Sonsuzda Limit, ∞/∞ ve ∞ − ∞ Belirsizlikleri

### Temel sonuçlar

x → ±∞ iken c/xⁿ → 0'dır (n > 0). Polinomda baş terim baskındır: x → ∞ iken 3x³ − 100x² + 5 ifadesi 3x³ gibi davranır.

### Rasyonel fonksiyonlarda derece kuralı

P(x)/Q(x) için x → ±∞:

| Derece karşılaştırması | Limit |
|---|---|
| der P < der Q | 0 |
| der P = der Q | Baş katsayılar oranı |
| der P > der Q | ±∞ (işaret baş terimlerin oranından ve x'in yönünden) |

### Köklü ifadeler ve |x| tuzağı

√(x²) = |x|'tir. x → +∞ iken |x| = x, x → −∞ iken |x| = −x alınır. √(9x² + 1) ifadesi x → −∞ iken −3x gibi davranır.

### Üstel ifadeler

Farklı tabanlı üstel ifadelerde x → +∞ iken **en büyük taban**, x → −∞ iken **en küçük taban** (1'den büyük tabanlar için tüm terimler sıfıra gider, sabit terim baskın olur) belirleyicidir. Pratik yol: baskın terim parantezine almak ya da pay ve paydayı ona bölmek.

### ∞ − ∞

- **Kesirli farklar:** Payda eşitlenir, ifade 0/0 ya da sonlu biçime gelir.
- **Köklü farklar:** Eşlenikle çarpılır; ifade ∞/∞ biçimine gelir ve derece kuralı uygulanır.
- **Hızlı sonuç:** a > 0 için lim x→∞ (√(a²x² + bx + c) − ax) = b/(2a).

:::ornek Örnek 9 — x → −∞ ve kök
lim x→−∞ (√(9x² + 2) + x)/(2x − 1) limitinin değeri kaçtır?

A) 2
B) −2
C) −1
D) 1
E) 1/2
---
x → −∞ iken √(9x² + 2) = |x|·√(9 + 2/x²) ≈ −3x olur (çünkü |x| = −x).

Pay ≈ −3x + x = −2x, payda ≈ 2x; limit −2x/2x = −1.

A seçeneği √(x²) = x alınarak bulunan (3x + x)/(2x) = 2 sonucudur; x → −∞ durumunda bu yanlıştır. **Doğru cevap: C.**
:::

:::ornek Örnek 10 — Üstel ifadede baskın terim
lim x→∞ (5ˣ⁺¹ − 2ˣ)/(5ˣ + 4ˣ) limitinin değeri kaçtır?

A) 1
B) 0
C) 5
D) 5/4
E) +∞
---
x → ∞ iken en hızlı büyüyen terim 5ˣ'tir. Pay ve payda 5ˣ'e bölünür:

(5 − (2/5)ˣ)/(1 + (4/5)ˣ).

(2/5)ˣ ve (4/5)ˣ sıfıra gider (taban 1'den küçük). Limit 5/1 = 5'tir.

D seçeneği 4ˣ'i 5ˣ ile aynı hızda büyüyor sanmaktan doğar; tabanlar farklı olduğu sürece küçük taban baskın tabana göre ihmal edilir. **Doğru cevap: C.**
:::

:::ornek Örnek 11 — Köklü fark (∞ − ∞)
lim x→∞ (√(x² − 8x + 3) − x + 1) limitinin değeri kaçtır?

A) −4
B) −3
C) 1
D) −5
E) 0
---
İfade (√(x² − 8x + 3) − x) + 1 biçiminde ayrılır. Hızlı kural: lim (√(x² + bx + c) − x) = b/2 = −8/2 = −4.

Limit −4 + 1 = −3 olur.

Eşlenikle kontrol: (x² − 8x + 3 − x²)/(√(x² − 8x + 3) + x) = (−8x + 3)/(√(…) + x) → −8/2 = −4. A seçeneği sondaki +1'i unutmaktır. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata: "∞ − ∞ = 0" ve "∞/∞ = 1"
Bu ifadeler sayı değildir; **belirsizlik** bildirir. √(x² + 6x) − x ifadesi ∞ − ∞ biçimindedir ama limiti 3'tür. Aynı şekilde (2x² + 1)/(x² − 3) ∞/∞ biçimindedir ama limiti 2'dir. Belirsizlik gördüğünüzde sonucu tahmin etmeyin; dönüştürme yöntemini uygulayın.
:::

**Sınav ipucu:** Sonsuzda limit sorularında işlem yapmadan önce baskın terimleri yazmak (pay ≈ …, payda ≈ …) sonucun büyük kısmını verir. x → −∞ gördüğünüz anda √(x²) = −x kuralını kâğıdın kenarına not edin.

## 6. Mutlak Değerli ve Parçalı Fonksiyonlarda Limit

Mutlak değerli bir ifadenin limiti, içini sıfır yapan **kritik noktada** yan limitlerle incelenir; diğer noktalarda mutlak değer işaretine göre doğrudan açılır.

- x → a⁺ iken (x − a) > 0 olduğundan |x − a| = x − a.
- x → a⁻ iken (x − a) < 0 olduğundan |x − a| = −(x − a).

Parçalı fonksiyonlarda her kural yalnız kendi aralığında kullanılır. Kuralın değiştiği noktada soldan limit soldaki kuraldan, sağdan limit sağdaki kuraldan hesaplanır; f(a) ise eşitliğin (≤ ya da ≥) bulunduğu kuraldan bulunur.

:::ornek Örnek 12 — Mutlak değer ve yan limitler
f(x) = (x² − x − 2)/|x − 2| olduğuna göre lim x→2⁺ f(x) · lim x→2⁻ f(x) çarpımı kaçtır?

A) 9
B) 0
C) −3
D) 3
E) −9
---
Pay: x² − x − 2 = (x − 2)(x + 1).

x → 2⁺: |x − 2| = x − 2; f(x) = x + 1 → 3.

x → 2⁻: |x − 2| = −(x − 2); f(x) = −(x + 1) → −3.

Çarpım 3 · (−3) = −9. A seçeneği mutlak değeri iki yanda da aynı biçimde açmaktan kaynaklanır. x = 2'de f'nin limiti yoktur ama yan limitlerin çarpımı tanımlıdır. **Doğru cevap: E.**
:::

**Sınav ipucu:** Mutlak değerli limitte "kritik noktaya mı gidiyorum?" sorusunu sorun. Gitmiyorsanız (örneğin x → 5 iken |x − 2|) mutlak değeri işaretine göre açıp doğrudan yerine koyun; gereksiz yan limit hesabı zaman kaybettirir.

## 7. Trigonometrik Limitler

### Temel limit

x radyan cinsinden olmak üzere

lim x→0 sin x / x = 1 ve lim x→0 tan x / x = 1.

Bu iki limit, sıfır yakınında sin x ≈ x ve tan x ≈ x davranışını ifade eder. Bunlardan şu kalıplar elde edilir:

| İfade (x → 0) | Limit |
|---|---|
| sin(ax)/(bx) | a/b |
| tan(ax)/(bx) | a/b |
| sin(ax)/sin(bx) | a/b |
| sin(ax)/tan(bx) | a/b |
| (1 − cos x)/x² | 1/2 |
| (1 − cos(ax))/x² | a²/2 |

Son iki satır 1 − cos x = 2 sin²(x/2) özdeşliğinden ya da pay ve paydayı (1 + cos x) ile çarpmaktan elde edilir.

### Sıfırdan farklı noktaya giden limitler

x → a iken t = x − a dönüşümü yapılır; böylece t → 0 olur ve temel kalıplar kullanılabilir. Bu dönüşümde sin(t + π) = −sin t, cos(t + π/2) = −sin t gibi indirgeme formülleri gerekir.

### Sonsuzda trigonometrik ifade

lim x→∞ sin x yoktur (−1 ile 1 arasında salınır). Ancak sin x/x gibi sınırlı bir ifadenin sonsuza giden bir ifadeye bölümü sıfıra gider: |sin x/x| ≤ 1/|x| → 0. Bu, ÖABT'de sıkıştırma (sandviç) teoremi ile gerekçelendirilir.

:::ornek Örnek 13 — Kalıpların birleştirilmesi
lim x→0 (sin 4x + tan 2x)/(3x) limitinin değeri kaçtır? (x radyan cinsindendir.)

A) 1
B) 2
C) 4/3
D) 8/3
E) 6
---
İfade iki kesre ayrılır: sin(4x)/(3x) + tan(2x)/(3x) → 4/3 + 2/3 = 6/3 = 2.

E seçeneği paydaki katsayıları toplayıp paydadaki 3'ü unutmaktan doğar. **Doğru cevap: B.**
:::

:::ornek Örnek 14 — Dönüşümle trigonometrik limit
lim x→π sin x/(x − π) limitinin değeri kaçtır?

A) 1
B) 0
C) −1
D) π
E) Limit yoktur
---
t = x − π alınırsa x → π iken t → 0 ve sin x = sin(t + π) = −sin t olur.

Limit: lim t→0 (−sin t)/t = −1.

A seçeneği sin(t + π) = sin t sanmaktan gelir. Kontrol: x biraz büyük, π'yi geçtiğinde sin x negatif, x − π pozitiftir; bölüm negatiftir, sonuç −1 ile uyumludur. **Doğru cevap: C.**
:::

**Sınav ipucu:** Trigonometrik limitlerde açının radyan olduğunu varsayın ve "sıfıra giden açının sinüsü ve tanjantı açının kendisi gibidir" düşüncesiyle katsayıları okuyun. Sıfırdan farklı noktada önce dönüşüm yapın, sonra kalıbı uygulayın.

## 8. Süreklilik

### Tanım

f fonksiyonunun x = a'da **sürekli** olması için üç koşulun birlikte sağlanması gerekir:

1. f(a) tanımlıdır.
2. lim x→a f(x) vardır.
3. lim x→a f(x) = f(a)'dır.

Grafik dilinde süreklilik, kalemi kaldırmadan çizebilmek demektir. Yalnız lim x→a⁻ f(x) = f(a) ise **soldan**, yalnız lim x→a⁺ f(x) = f(a) ise **sağdan** süreklilikten söz edilir. Kapalı bir [a, b] aralığında süreklilik, iç noktalarda süreklilik, a'da sağdan ve b'de soldan süreklilik demektir.

### Her yerde sürekli fonksiyonlar

- Polinom fonksiyonlar, sin x, cos x, aˣ (a > 0): tüm gerçek sayılarda sürekli.
- Rasyonel fonksiyonlar: paydayı sıfır yapmayan her noktada sürekli.
- log x: x > 0 için sürekli; tan x: cos x ≠ 0 olan noktalarda sürekli.
- Sürekli fonksiyonların toplamı, farkı, çarpımı, bileşkesi ve (payda sıfır değilken) bölümü süreklidir.

### Ara değer teoremi (ÖABT için)

f, [a, b] aralığında sürekli ve f(a) · f(b) < 0 ise (a, b) aralığında f(c) = 0 olan en az bir c vardır. Bu teorem, bir denklemin kökünün bulunduğu aralığı belirlemekte kullanılır.

:::ornek Örnek 15 — İki parametreli süreklilik
f(x) = x² + a (x < 1), f(x) = bx + 3 (1 ≤ x ≤ 3), f(x) = x² − a (x > 3) biçiminde tanımlı f fonksiyonu gerçek sayılarda sürekli olduğuna göre a · b kaçtır?

A) 2
B) −3
C) 3
D) 6
E) 9
---
Her kural değişim noktası bir denklem verir.

**x = 1'de:** soldan limit 1 + a, f(1) = b + 3. Süreklilik için 1 + a = b + 3 → a − b = 2.

**x = 3'te:** f(3) = 3b + 3, sağdan limit 9 − a. Süreklilik için 3b + 3 = 9 − a → a + 3b = 6.

İkinci denklemden birinci çıkarılır: 4b = 4 → b = 1, a = 3. Çarpım a · b = 3.

Sağlama: x = 1'de 1 + 3 = 4 ve 1 + 3 = 4 ✓; x = 3'te 3 + 3 = 6 ve 9 − 3 = 6 ✓. E seçeneği a'nın karesidir (9); soru a · b'yi istemektedir. B seçeneği ise a − b = 2 denkleminde işaret hatası yapılarak bulunur. **Doğru cevap: C.**
:::

:::ornek Örnek 16 — Her yerde süreklilik ve diskriminant
f(x) = (3x − 1)/(x² + 2x + k) fonksiyonu tüm gerçek sayılarda sürekli olduğuna göre k'nin alabileceği en küçük tam sayı değeri kaçtır?

A) 1
B) 2
C) 0
D) 3
E) 4
---
Rasyonel fonksiyonun her yerde sürekli olması için payda hiçbir gerçek x için sıfır olmamalıdır. x² + 2x + k = 0 denkleminin gerçek kökü olmamalı: Δ = 4 − 4k < 0 → k > 1.

En küçük tam sayı k = 2'dir. A seçeneği (k = 1) Δ = 0 durumudur: payda (x + 1)² olur ve x = −1'de sıfırlanır; fonksiyon orada süreksizdir. **Doğru cevap: B.**
:::

**Sınav ipucu:** Parametreli süreklilik sorularında her kural değişim noktası bir denklem verir; bilinmeyen sayısı kadar kritik nokta olduğundan emin olun. "Her yerde sürekli" ifadesi rasyonel fonksiyonda "paydanın gerçek kökü yok" (Δ < 0) demektir.

## 9. Süreksizlik Türleri

Bir fonksiyon x = a'da sürekli değilse süreksizliğin nedenine göre sınıflandırma yapılır:

| Tür | Durum | Örnek |
|---|---|---|
| Kaldırılabilir | Limit var; f(a) tanımsız ya da limitten farklı | (x² − 1)/(x − 1), x = 1 |
| Sıçramalı | Yan limitler sonlu ama farklı | x/√(x²), x = 0 (soldan −1, sağdan 1) |
| Sonsuz | Yan limitlerden en az biri ±∞ | 1/(x − 3), x = 3 |
| Salınımlı (ÖABT) | Yan limit yok, fonksiyon sınırlı aralıkta salınır | sin(1/x), x = 0 |

**Kaldırılabilir süreksizlik** adını, f(a) değerinin limite eşit olacak biçimde yeniden tanımlanmasıyla süreksizliğin giderilebilmesinden alır. Sıçramalı ve sonsuz süreksizlikte böyle bir düzeltme mümkün değildir.

Rasyonel bir fonksiyonda paydayı sıfır yapan bir a değeri için:

- Pay da a'da sıfırsa ve sadeleştirme sonrası payda artık sıfır değilse: **kaldırılabilir** süreksizlik (grafikte boşluk).
- Pay a'da sıfır değilse: **sonsuz** süreksizlik (düşey asimptot).

:::ornek Örnek 17 — Süreksizliği sınıflandırma
f(x) = (x² + x − 6)/(x² − 4) fonksiyonu için

I. f, x = 2'de kaldırılabilir süreksizliğe sahiptir.
II. f, x = −2'de sonsuz süreksizliğe sahiptir.
III. f(2) = 5/4 olarak tanımlanırsa f, x = 2'de sürekli olur.

ifadelerinden hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve II
D) II ve III
E) I, II ve III
---
Çarpanlara ayırma: f(x) = (x + 3)(x − 2)/((x − 2)(x + 2)).

**x = 2:** Ortak çarpan sadeleşir, f(x) = (x + 3)/(x + 2) → 5/4. Limit var ama f(2) tanımsız: kaldırılabilir. I doğru.

**x = −2:** Pay (−2 + 3)(−2 − 2) = −4 ≠ 0, payda sıfır: yan limitler sonsuz. II doğru.

**III:** f(2) limite eşit tanımlanırsa üç süreklilik koşulu sağlanır. III doğru.

C seçeneğini işaretleyen öğrenci, kaldırılabilir süreksizliğin "giderilebilir" olduğunu gözden kaçırmıştır. **Doğru cevap: E.**
:::

:::dikkat Sık yapılan hata: sadeleştirince süreksizlik kaybolur sanmak
(x² − 1)/(x − 1) ifadesini x + 1'e sadeleştirmek **limit hesabında** serbesttir; ama fonksiyonun kendisi x = 1'de hâlâ tanımsızdır. "Fonksiyon kaç noktada süreksizdir?" sorusunda sadeleşen çarpanın kökü de süreksizlik noktası sayılır. Sadeleştirme yalnızca süreksizliğin **türünü** (kaldırılabilir) belirler.
:::

:::dikkat Sık yapılan hata: sürekliliği limitle eş tutmak
"Limit varsa fonksiyon süreklidir" ifadesi yanlıştır. Süreklilik, limitin var olmasının yanında fonksiyon değerinin tanımlı ve limite eşit olmasını da ister. Tersi ise doğrudur: sürekli bir fonksiyonun o noktada limiti mutlaka vardır.
:::

**Sınav ipucu:** "Kaç noktada süreksizdir?" sorusunda paydanın tüm köklerini sayın, parçalı fonksiyonlarda ise her kural değişim noktasını ayrıca kontrol edin. "Süreksizlik türü" sorusunda yan limitleri yazmak sınıflandırmanın kendisidir.

## 10. Özet Tablo

| Durum | Yöntem | Not |
|---|---|---|
| Polinom, sürekli fonksiyon | Yerine koy | Belirsizlik yok |
| 0/0 (polinom) | Çarpanlara ayır, sadeleştir | Ortak çarpan (x − a) |
| 0/0 (köklü) | Eşlenikle çarp | Kök kaybolur |
| Sabit/0 | Paydanın işaretine bak | Sonuç ±∞ |
| ∞/∞ (rasyonel) | Derece karşılaştır | Eşitse baş katsayılar oranı |
| x → −∞ ve √(x²) | √(x²) = −x | En sık işaret tuzağı |
| Üstel ifade | Baskın tabana böl | x → ∞'da büyük taban |
| ∞ − ∞ (kesir) | Payda eşitle | 0/0'a dönüşür |
| ∞ − ∞ (kök) | Eşlenik | √(x² + bx) − x → b/2 |
| Trigonometrik | sin x/x → 1, tan x/x → 1 | (1 − cos x)/x² → 1/2 |
| Mutlak değer, parçalı | Yan limitler | Kritik noktada iki ayrı hesap |
| Süreklilik | f(a) = lim f | Üç koşul birlikte |

:::akilda Akılda kalsın
Limit, fonksiyonun **noktadaki değeri değil, noktaya yaklaşırkenki davranışıdır**. Belirsizlik (0/0, ∞/∞, ∞ − ∞, 0 · ∞) bir sonuç değil, "dönüştür" uyarısıdır: çarpanlara ayır, eşlenikle çarp, baskın terimi parantezine al ya da t = x − a dönüşümü yap. Süreklilik üç koşuldur: **tanımlı, limit var, ikisi eşit**. x → −∞ gördüğünüzde √(x²) = −x kuralını, trigonometrik limitlerde radyanı unutmayın.
:::

**Sınav ipucu:** Bu tablodaki her satır için bir örnek çözebiliyorsanız AYT'deki limit sorularının neredeyse tamamına hazırsınız demektir; tabloyu deneme sınavlarından önce bir kez gözden geçirin.

## 11. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Grafikten limit ve süreklilik okuma:** Kritik noktalar için (soldan limit, sağdan limit, f(a)) üçlüsünü yazın; öncülleri bu üçlüyle yanıtlayın.
2. **Doğrudan hesap (0/0):** Çarpanlara ayırma ve eşlenik yöntemi. Pay ve payda türevlerinin oranı (ÖABT'de L'Hospital kuralı) yalnız sağlama amacıyla kullanılabilir.
3. **Parametreli limit:** "Limit gerçek sayıdır" bilgisi payın kritik noktada sıfır olması gerektiğini söyler.
4. **Sonsuzda limit:** Derece kuralı, √(x²) = |x| ve üstel ifadelerde baskın taban.
5. **Parçalı ve mutlak değerli fonksiyonlar:** Yan limitlerin eşitliğinden parametre bulma.
6. **Trigonometrik limitler:** Katsayı oranı kalıpları ve t = x − a dönüşümü.
7. **Süreklilik ve süreksizlik:** Parametre bulma, süreksiz nokta sayma, tür belirleme.
8. **Bileşke fonksiyonun limiti:** İçteki fonksiyonun yaklaşma yönü.

### Zaman kazandıran stratejiler

- **Önce yerine koy:** Belirsizlik yoksa sonuç hemen çıkar; çoğu öğrenci gereksiz yere çarpanlara ayırır.
- **Baskın terim:** Sonsuzda limitte yalnız baş terimleri yazmak işlemi saniyelere indirir.
- **Hazır sonuçlar:** √(x² + bx + c) − x → b/2; sin(ax)/(bx) → a/b; (1 − cos ax)/x² → a²/2.
- **Seçenek eleme:** İşaret kontrolü (sonuç pozitif mi, negatif mi?) birçok çeldiriciyi tek hamlede eler.

### Çalışma önerisi

- Çarpanlara ayırma özdeşliklerini (iki kare farkı, küp farkı ve toplamı, ikinci derece ifadeler) tekrar edin; 0/0 sorularının hızı buna bağlıdır.
- Trigonometride birim çember ve indirgeme formüllerini gözden geçirin.
- Limit konusunu bitirdikten sonra türevin tanımına geçin; lim h→0 [f(a + h) − f(a)]/h ifadesi bu konunun doğrudan devamıdır.

**Sınav ipucu:** AYT'de limit soruları genellikle testin başında ve orta zorluktadır; burada kazandığınız zamanı türev ve integral sorularına aktarın.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın 12. sınıf limit ve süreklilik kazanımları ile ÖSYM YKS AYT Matematik testinin kapsamı esas alınarak; ÖABT Matematik adayları için analiz alan bilgisi (ε–δ tanımı, ara değer teoremi, salınımlı süreksizlik) eklenerek yerleşik matematik bilgisi doğrultusunda özgün olarak hazırlanmıştır. Öğretim programlarının yenilenme sürecinde (Türkiye Yüzyılı Maarif Modeli) kapsamın değişebileceği göz önünde bulundurularak ÖSYM'nin güncel kılavuzu takip edilmelidir. Örnek soruların tamamı özgündür; her sonuç ikinci bir yöntemle ya da yerine koyma ile kontrol edilmiştir.
:::
