:::bilgi Bu konuda neler öğreneceksiniz?
- Polinomun tanımı; terim, katsayı, derece, baş katsayı ve sabit terim kavramları
- Bir ifadenin polinom olup olmadığına karar verme (kuvvet koşulu)
- Katsayılar toplamı, sabit terim, çift ve tek dereceli terimlerin katsayıları toplamı
- Polinom eşitliği, sıfır polinomu ve sabit polinom
- Polinomlarda toplama, çıkarma, çarpma ve derece kuralları; P(xᵏ), P(Q(x)) ve Pⁿ'nin derecesi
- Polinom bölmesi, bölme özdeşliği ve Horner yöntemi
- Kalan teoremi: x − a, ax + b ve ikinci dereceden bölenlerle kalan bulma
- P(ax + b) dönüşümleriyle çalışma
- Çarpan teoremi, kökler ve polinomu köklerinden yazma; kökler ile katsayılar arasındaki bağıntılar
:::

Polinomlar, AYT Matematiğin cebir omurgasıdır. İkinci dereceden denklemler, parabol, limit ve türev sorularının önemli bir bölümü polinom bilgisi üzerine kurulur. Bu konuda başarının sırrı uzun hesap değil, doğru x değerini doğru yere koymaktır. Bu anlatımda her kuralı sınavda nasıl sorulduğuyla birlikte ele alacağız.

## 1. Polinom Kavramı

### Tanım

a₀, a₁, a₂, …, aₙ gerçek sayılar ve n bir doğal sayı olmak üzere

P(x) = aₙxⁿ + aₙ₋₁xⁿ⁻¹ + … + a₂x² + a₁x + a₀

biçimindeki ifadeye **x değişkenine bağlı, gerçek katsayılı polinom** denir. Bu ifadede:

- aₙxⁿ, aₙ₋₁xⁿ⁻¹, …, a₀ ifadelerinin her biri bir **terim**dir.
- aₙ, aₙ₋₁, …, a₀ sayıları **katsayı**lardır.
- aₙ ≠ 0 ise n sayısı polinomun **derece**sidir ve der P(x) = n biçiminde gösterilir.
- aₙ **baş katsayı**, a₀ **sabit terim**dir.
- Baş katsayısı 1 olan polinoma **monik** (birincil) polinom denir.

### Polinom olma koşulu

Bir ifadenin polinom olması için x'in bütün kuvvetleri **doğal sayı** (0, 1, 2, …) olmalıdır. Katsayılar ise herhangi bir gerçek sayı olabilir. Bu ayrım sınavın en sevdiği kavram tuzağıdır:

| İfade | Polinom mu? | Neden |
|---|---|---|
| 3x⁴ − √5·x + π | Evet | Kuvvetler 4, 1, 0; √5 ve π yalnızca katsayıdır |
| x³ + 2/x | Hayır | 2/x = 2x⁻¹, kuvvet negatif |
| √x + 1 | Hayır | √x = x^(1/2), kuvvet kesirli |
| ∛(x⁶) − 4 | Evet | ∛(x⁶) = x², kuvvet doğal sayı |
| Mutlak değer x + 2 | Hayır | Parçalı tanımlı, tek bir polinom ifadesi değil |

Kuvvet bir parametreye bağlıysa her kuvvet için "doğal sayı olma" koşulu ayrı ayrı yazılır ve koşullar kesiştirilir.

:::ornek Örnek 1 — Polinom olma koşulu
n bir doğal sayı olmak üzere

P(x) = 2x^(n − 3) + x^(15/n) − 7

ifadesi bir polinom olduğuna göre n'nin alabileceği değerlerin toplamı kaçtır?

A) 15
B) 18
C) 20
D) 23
E) 24
---
İki koşul vardır:

- n − 3 bir doğal sayı olmalı: n ≥ 3.
- 15/n bir doğal sayı olmalı: n, 15'in pozitif bölenidir; n ∈ {1, 3, 5, 15}.

Kesişim {3, 5, 15}'tir; toplam 3 + 5 + 15 = **23**, yanıt **D**. n = 1'i de sayan öğrenci 24'e ulaşır; oysa n = 1 iken x'in kuvveti −2 olur. n = 3 için x⁰ = 1 terimi oluşur, bu bir sorun değildir: 2x⁰ = 2 sabit terime eklenir.
:::

### Sıfır polinomu ve sabit polinom

- Bütün katsayıları sıfır olan polinoma **sıfır polinomu** denir: P(x) = 0. Sıfır polinomunun derecesi **tanımsızdır**.
- P(x) = c (c ≠ 0) biçimindeki polinoma **sabit polinom** denir; derecesi **0**'dır. Sabit polinomun değeri x'ten bağımsızdır: P(5) = P(−100) = c.

Sınavda "P(x) = (a − 2)x² + (b + 1)x + a + b sabit polinomdur" gibi bir bilgi verilirse x'li terimlerin katsayıları sıfıra eşitlenir; geriye kalan sabit, polinomun her noktadaki değeridir.

### Polinom eşitliği

İki polinomun eşit olması için **aynı dereceli terimlerin katsayıları birbirine eşit** olmalıdır. Bir tarafta bulunmayan bir terimin katsayısı sıfır kabul edilir.

:::ornek Örnek 2 — Polinom eşitliği
(a + 1)x³ + (b − 2)x² + 5x − c = 4x² + (d + 1)x + 3

eşitliği her x gerçek sayısı için sağlandığına göre a + b + c + d toplamı kaçtır?

A) 1
B) 3
C) 4
D) 6
E) 9
---
Aynı dereceli terimler eşleştirilir:

- x³: a + 1 = 0 → a = −1 (sağ tarafta x³ yok)
- x²: b − 2 = 4 → b = 6
- x: 5 = d + 1 → d = 4
- sabit: −c = 3 → c = −3

Toplam −1 + 6 − 3 + 4 = **6**, yanıt **D**. En sık hata, sağ tarafta görünmeyen x³ teriminin katsayısını sıfır almayı unutmaktır.
:::

**Sınav ipucu:** "Polinom belirtir" ifadesini görünce aklınıza tek soru gelsin: x'in her kuvveti doğal sayı mı? Katsayıdaki kök ve π'ye takılmayın; kuvvetteki kesir ve negatif sayılara takılın.

## 2. Katsayılar Toplamı ve Sabit Terim

### Temel kurallar

P(x) = aₙxⁿ + … + a₁x + a₀ polinomunda x = 1 yazılırsa her terimin x'li kısmı 1 olur, geriye katsayılar kalır:

- **Katsayılar toplamı = P(1)**
- **Sabit terim = P(0)**

x = −1 yazıldığında ise çift dereceli terimler aynı işaretle, tek dereceli terimler ters işaretle gelir. Bu yüzden:

- Çift dereceli terimlerin katsayıları toplamı = [P(1) + P(−1)] / 2
- Tek dereceli terimlerin katsayıları toplamı = [P(1) − P(−1)] / 2

Sabit terim (x⁰) çift dereceli terimler arasında sayılır.

### Dönüşümlü polinomlarda

Soru çoğu zaman P(x)'i değil, P(x + 2) ya da P(2x − 1) gibi bir dönüşümü verir. Bu durumda sorulan değere ulaşmak için **parantez içini istenen sayıya eşitleyen x** bulunur:

- P(x + 2) verilmişse P(x)'in katsayılar toplamı P(1)'dir; x + 2 = 1 → x = −1 yazılır.
- P(x + 2)'nin katsayılar toplamı ise x = 1 yazılarak bulunur, bu P(3)'e eşittir.

Bu iki durumu karıştırmak, konunun en sık hatasıdır.

:::ornek Örnek 3 — Dönüşümde katsayılar toplamı ve sabit terim
P(2x − 1) = 4x³ − 6x + k

polinomu veriliyor. P(x) polinomunun katsayılar toplamı 10 olduğuna göre P(x)'in sabit terimi kaçtır?

A) 12
B) 19/2
C) 8
D) 15/2
E) 6
---
**Katsayılar toplamı:** P(1) gerekir; 2x − 1 = 1 → x = 1. 4 − 6 + k = 10 → k = 12.

**Sabit terim:** P(0) gerekir; 2x − 1 = 0 → x = 1/2. 4·(1/2)³ − 6·(1/2) + 12 = 1/2 − 3 + 12 = **19/2**, yanıt **B**.

12 seçeneği (A) tipik tuzaktır: k, P(2x − 1) ifadesinin sabit terimidir; x = 0 yazıldığında P(−1)'e eşittir. P(x)'in sabit terimi ise P(0)'dır ve bunun için parantez içi sıfır yapılmalıdır.
:::

Yukarıdaki örnekte gördüğünüz gibi, dönüşümlü sorularda **P(x)'in sabit terimi ile dönüşümün sabit terimi aynı şey değildir.** Aynı dikkat, çift ve tek dereceli terimlerin ayrımında da gerekir.

:::ornek Örnek 4 — Tek dereceli terimlerin katsayıları toplamı
P(x) = (x² − 2x + 3)³ + (x − 2)⁴

polinomunda tek dereceli terimlerin katsayıları toplamı kaçtır?

A) −144
B) −153
C) 144
D) 153
E) −135
---
P(1) = (1 − 2 + 3)³ + (−1)⁴ = 8 + 1 = 9.

P(−1) = (1 + 2 + 3)³ + (−3)⁴ = 216 + 81 = 297.

Tek dereceli terimlerin katsayıları toplamı [P(1) − P(−1)]/2 = (9 − 297)/2 = **−144**, yanıt **A**.

153 seçeneği (D) [P(1) + P(−1)]/2 ile bulunan çift dereceli terimlerin toplamıdır. Denetim olarak iki toplamın toplamı −144 + 153 = 9 = P(1) olmalıdır ✓. Formüldeki işareti hatırlamanın yolu: x = −1'de tek dereceli terimler ters işaret alır, bu yüzden onları ayırmak için **çıkarma** yapılır.
:::

:::dikkat Sık yapılan hata: dönüşümün katsayılarını polinomun katsayıları sanmak
P(x + 3) = x² + x + 5 verildiğinde 1 + 1 + 5 = 7 sayısı P(x)'in değil, P(x + 3)'ün katsayılar toplamıdır ve P(4)'e eşittir. P(x)'in katsayılar toplamı için x + 3 = 1, yani x = −2 yazılır: 4 − 2 + 5 = 7. Burada iki sonuç tesadüfen eşit çıktı; genelde farklıdır. Her zaman "parantezin içi kaç olmalı?" sorusunu sorun.
:::

**Sınav ipucu:** Katsayılar toplamı ya da sabit terim sorulduğunda hiçbir zaman açılım yapmayın. P(1), P(0) ve gerekiyorsa P(−1) üç satırda biter; zaman açılımda değil, parantez içini doğru eşitlemededir.

## 3. Polinomlarda İşlemler ve Derece

### Toplama ve çıkarma

Aynı dereceli terimlerin katsayıları toplanır ya da çıkarılır. Derece kuralı:

- der P ≠ der Q ise der(P ± Q) = büyük olan derece.
- der P = der Q ise der(P ± Q) ≤ bu derece; baş katsayılar birbirini yok edebilir.

### Çarpma

Her terim diğer polinomun her terimiyle çarpılır. Derece ve baş katsayı kuralları:

- der(P·Q) = der P + der Q
- Baş katsayı(P·Q) = baş katsayı(P) · baş katsayı(Q)
- der[Pⁿ] = n · der P

### Bileşke ve dönüşüm

- der[P(xᵏ)] = k · der P
- der[P(Q(x))] = der P · der Q
- der[P(ax + b)] = der P (a ≠ 0). Doğrusal bir dönüşüm dereceyi değiştirmez.
- der[xᵐ·P(x)] = m + der P

### Belirli bir terimin katsayısı

Bir çarpımda yalnız bir terimin katsayısı soruluyorsa tüm açılımı yapmak gereksizdir. O dereceyi oluşturan çarpımlar listelenip toplanır.

:::ornek Örnek 5 — Derece hesabı
P(x) ve Q(x) polinomları için der[P(x)·Q(x)] = 11 ve der[P(x)/Q(x)] (bölüm) = 5 olduğuna göre der[P(Q(x)) + Q(x²)] kaçtır?

A) 14
B) 16
C) 18
D) 24
E) 30
---
der P = p, der Q = q olsun: p + q = 11, p − q = 5 → p = 8, q = 3.

- der P(Q(x)) = p·q = 24
- der Q(x²) = 2q = 6

Toplamın derecesi büyük olan derecedir: **24**, yanıt **D**. 30 seçeneği iki dereceyi toplayan öğrencinin sonucudur; toplamada dereceler toplanmaz.
:::

:::ornek Örnek 6 — Öncüllü derece sorusu
der P(x) = 4 ve der Q(x) = 4 olduğuna göre;

I. der[P(x) + Q(x)] = 4
II. der[P(x)·Q(x)] = 8
III. der[P(x³)] = 12

ifadelerinden hangileri kesinlikle doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve II
D) II ve III
E) I, II ve III
---
I: Dereceler eşit olduğu için baş katsayılar birbirini yok edebilir. Örneğin P(x) = x⁴ + x, Q(x) = −x⁴ + 1 ise toplam x + 1, derecesi 1'dir. "Kesinlikle" doğru değildir.

II: Çarpımda dereceler toplanır: 8. Doğru.

III: x yerine x³ yazınca derece 3 katına çıkar: 12. Doğru.

Yanıt **D**. "Kesinlikle" sözcüğü I'deki gibi özel durumları yakalamak için konur; eşit dereceli polinomların toplamında daima bir karşı örnek arayın.
:::

**Sınav ipucu:** Derece sorularında p ve q'yu bilinmeyen alıp kuralları denklem olarak yazın. Toplama ve çıkarmada "büyük olan", çarpmada "toplam", bileşkede "çarpım" kuralını ezberleyin.

## 4. Polinom Bölmesi ve Horner Yöntemi

### Bölme özdeşliği

P(x) polinomu B(x) polinomuna bölündüğünde bölüm Q(x), kalan K(x) ise

**P(x) = B(x) · Q(x) + K(x)**, der K(x) < der B(x)

eşitliği sağlanır. Buradan iki sonuç çıkar:

- der Q = der P − der B.
- Kalanın derecesi bölenin derecesinden en az bir eksiktir: birinci dereceden bölende kalan sabit, ikinci dereceden bölende kalan en çok birinci derecedendir.
- K(x) = 0 ise P(x), B(x) ile **tam bölünür**.

### Uzun bölme

Uzun bölmede her adımda bölünenin baş terimi bölenin baş terimine bölünür, çarpılıp çıkarılır. Bölünende eksik dereceli terimler varsa **sıfır katsayıyla** yazılmalıdır; aksi hâlde terimler kayar.

### Horner yöntemi

Bölen x − a biçimindeyse uzun bölme yerine Horner tablosu kullanılır:

1. Bölünenin katsayıları büyük dereceden küçüğe sıralanır; eksik terimler için 0 yazılır.
2. Köşeye a (bölenin kökü) yazılır. Bölen x + 3 ise köşeye −3 yazılır.
3. İlk katsayı aşağı indirilir. Her adımda aşağıdaki sayı a ile çarpılıp bir sonraki katsayıya eklenir.
4. Alt satırın son sayısı **kalan**, diğer sayılar **bölümün katsayıları**dır.

Bölen ax + b ise Horner'de köşeye −b/a yazılır; bulunan bölüm a'ya bölünür, kalan değişmez.

:::ornek Örnek 7 — Horner yöntemi
P(x) = 3x⁴ − 2x³ + 5x − 6 polinomunun x − 2 ile bölümünden elde edilen bölüm Q(x) ve kalan K'dır. Buna göre Q(1) + K toplamı kaçtır?

A) 36
B) 54
C) 64
D) 72
E) 78
---
Katsayılar: 3, −2, 0, 5, −6 (x² için 0). Köşe: 2.

- 3 aşağı iner.
- 3·2 = 6; −2 + 6 = 4
- 4·2 = 8; 0 + 8 = 8
- 8·2 = 16; 5 + 16 = 21
- 21·2 = 42; −6 + 42 = 36

Bölüm Q(x) = 3x³ + 4x² + 8x + 21, kalan K = 36. Q(1) = 3 + 4 + 8 + 21 = 36. Toplam 36 + 36 = **72**, yanıt **D**.

36 seçeneği (A) yalnız Q(1)'i ya da yalnız K'yı bulan öğrencinin cevabıdır. Denetim: P(2) = 48 − 16 + 10 − 6 = 36 = K ✓; P(1) = 3 − 2 + 5 − 6 = 0 = (1 − 2)·Q(1) + 36 → Q(1) = 36 ✓. x² için 0 yazılmasaydı tablo kayar ve bütün sonuçlar bozulurdu.
:::

**Sınav ipucu:** Horner'de bütün bölümü bulmak yerine sorulanı hedefleyin. Bölümün katsayılar toplamı soruluyorsa P(1) = (1 − a)·Q(1) + K eşitliğinden Q(1) tek adımda çıkar.

## 5. Kalan Teoremi

### Birinci dereceden bölen

P(x) = (x − a)·Q(x) + K eşitliğinde x = a yazılırsa bölen sıfırlanır ve **K = P(a)** bulunur. Genel olarak:

- P(x)'in x − a ile bölümünden kalan P(a)'dır.
- P(x)'in ax + b ile bölümünden kalan P(−b/a)'dır.

Bölenin baş katsayısı 1 değilse bile kalan, bölenin kökünde polinomun değeridir; ayrıca bir düzeltme yapılmaz.

### İkinci ve daha yüksek dereceden bölen

Bölen ikinci derecedense kalan **K(x) = mx + n** biçiminde yazılır. İki yol vardır:

1. **Kökleri yerine koyma:** Bölenin kökleri r₁ ve r₂ ise P(r₁) = mr₁ + n ve P(r₂) = mr₂ + n denklemleri çözülür.
2. **Kuvvet indirme:** Bölen x² + k ise x² = −k yazılır; bölen x² − px − q ise x² = px + q yazılarak bütün yüksek kuvvetler indirgenir.

Bölen (x − a)(x − b)(x − c) gibi üçüncü dereceden olduğunda kalan en çok ikinci derecedendir: K(x) = mx² + nx + t.

:::ornek Örnek 8 — x² + k biçimli bölen
P(x) = x⁶ − 2x⁵ + 3x² + x − 1 polinomunun x² + 1 ile bölümünden kalan aşağıdakilerden hangisidir?

A) −x − 5
B) −x − 3
C) x − 5
D) 3x − 5
E) −3x − 3
---
x² = −1 yazılır:

- x⁶ = (x²)³ = −1
- x⁵ = x·(x²)² = x, dolayısıyla −2x⁵ = −2x
- 3x² = −3

Toplam: −1 − 2x − 3 + x − 1 = −x − 5. Yanıt **A**. x⁶'yı +1 sanan öğrenci −x − 3'e (B) ulaşır; (−1)³ = −1'dir.
:::

:::ornek Örnek 9 — İki kalandan ikinci dereceden bölene
P(x) polinomunun x + 1 ile bölümünden kalan 5, x − 3 ile bölümünden kalan −3'tür. Buna göre P(x)'in x² − 2x − 3 ile bölümünden kalan aşağıdakilerden hangisidir?

A) 2x + 3
B) −2x + 3
C) −2x + 7
D) 2x − 9
E) −x + 4
---
x² − 2x − 3 = (x + 1)(x − 3). Kalan K(x) = mx + n.

- P(−1) = 5 → −m + n = 5
- P(3) = −3 → 3m + n = −3

Çıkarma: 4m = −8 → m = −2, n = 3. Kalan **−2x + 3**, yanıt **B**. Denetim: K(−1) = 2 + 3 = 5 ✓, K(3) = −6 + 3 = −3 ✓. Seçenek denetimi bu tür sorularda en güvenli kontrol yoludur.
:::

### Bölme özdeşliğini kullanma

Bazen soru bölümü de bir polinom olarak verir: P(x) = (x − 2)·Q(x) + 5 ve Q(x) hakkında bilgi. Böyle sorularda yapılacak iş, istenen x değerini eşitlikte yerine koymaktır; bölme yapılmaz.

:::dikkat Sık yapılan hata: bölen x + a iken kalan P(a) sanmak
Kalan, bölenin **kökünde** hesaplanır. x + 2 ile bölümde kalan P(−2), 3x − 1 ile bölümde kalan P(1/3)'tür. Horner tablosunda da köşeye bölenin kökü yazılır; x + 2 için köşeye 2 yazmak, aslında x − 2 ile bölmektir.
:::

**Sınav ipucu:** İkinci dereceden bölen gördüğünüzde hemen "kalan mx + n" yazın ve bölenin köklerini bulun. Bölen x² + k biçimindeyse kök aramayın; x² yerine −k koyun, kalan doğrudan çıkar.

## 6. P(ax + b) Dönüşümleri

### Dönüşüm sorularının mantığı

P(ax + b) ifadesi, P'nin içine ax + b konmuş hâlidir. Bu ifadeyle ilgili her soru, "parantezin içini hangi sayıya eşitlemeliyim?" sorusuna indirgenir.

| İstenen | P(x) verilmişse | P(2x − 1) verilmişse |
|---|---|---|
| P(x)'in katsayılar toplamı | x = 1 | 2x − 1 = 1 → x = 1 |
| P(x)'in sabit terimi | x = 0 | 2x − 1 = 0 → x = 1/2 |
| P(x)'in x − 3 ile kalanı | x = 3 | 2x − 1 = 3 → x = 2 |
| P(2x − 1)'in x − 3 ile kalanı | P(5) | x = 3 yazılır |

### P(x)'i dönüşümden elde etme

P(2x + 1) verilmiş ve P(x) isteniyorsa t = 2x + 1 dönüşümü yapılır, x = (t − 1)/2 yazılarak ifade t cinsinden düzenlenir. Seçenekli sorularda daha hızlı yol, seçeneklerdeki polinomda bir değer denemektir.

:::ornek Örnek 10 — Dönüşümden polinomu bulma
P(x − 1) = x² + 3x − 2 olduğuna göre P(x + 1) polinomunun x − 1 ile bölümünden kalan kaçtır?

A) 6
B) 8
C) 12
D) 16
E) 18
---
İstenen kalan, P(x + 1)'de x = 1 yazılarak bulunur: P(2). P(x − 1)'de x − 1 = 2 → x = 3: P(2) = 9 + 9 − 2 = **16**, yanıt **D**.

İstenirse P(x) de bulunabilir: t = x − 1 → x = t + 1; (t + 1)² + 3(t + 1) − 2 = t² + 5t + 2. P(2) = 4 + 10 + 2 = 16 ✓. 8 seçeneği x = 2 yazıp P(1)'i bulan öğrenciyi yakalar.
:::

:::dikkat Sık yapılan hata: P(x − 2)'nin sabit terimini P(x)'in sabit terimi sanmak
P(x − 2) = x³ − 3x + 4 verildiğinde 4, P(x − 2)'nin sabit terimidir ve P(−2)'ye eşittir. P(x)'in sabit terimi P(0)'dır; x − 2 = 0 → x = 2 yazılır: 8 − 6 + 4 = 6. Görünen sabit sayıyı doğrudan cevap yapmak bu konunun en sık puan kaybıdır.
:::

**Sınav ipucu:** Dönüşüm sorularında karalama kâğıdına "P(?) lazım" yazın; sonra verilen ifadede parantez içini o sayıya eşitleyin. Bu iki satırlık alışkanlık işaret ve kayma hatalarının hemen hepsini önler.

## 7. Çarpanlar, Kökler ve Kökler–Katsayılar Bağıntıları

### Çarpan teoremi

P(a) = 0 ise x − a, P(x)'in bir çarpanıdır; tersine x − a çarpansa P(a) = 0'dır. a sayısına P(x) = 0 denkleminin **kökü** denir.

- P(x), (x − a)(x − b) ile tam bölünüyorsa P(a) = 0 ve P(b) = 0'dır.
- (x − a)² çarpansa a **çift katlı** köktür; grafikte x eksenine teğet olunur.

### Polinomu köklerinden yazma

Kökleri r₁, r₂, …, rₙ ve baş katsayısı c olan n. dereceden polinom

P(x) = c(x − r₁)(x − r₂)…(x − rₙ)

biçiminde yazılır. Baş katsayıyı bulmak için ek bir bilgi (P(0), P(1) gibi) kullanılır.

**Aynı değeri alan noktalar kurgusu:** P(1) = P(2) = P(3) = k ise P(x) − k polinomunun kökleri 1, 2, 3'tür. Bu, sınavın çok sevdiği bir yapıdır.

:::ornek Örnek 11 — Aynı değeri alan noktalar
Baş katsayısı 2 olan üçüncü dereceden P(x) polinomu için P(−1) = P(0) = P(2) = 3'tür. Buna göre P(1) kaçtır?

A) −1
B) 1
C) −5
D) 5
E) 7
---
P(x) − 3 polinomunun kökleri −1, 0, 2 ve baş katsayısı 2'dir:

P(x) − 3 = 2(x + 1)·x·(x − 2)

P(1) − 3 = 2·2·1·(−1) = −4 → P(1) = **−1**, yanıt **A**. 3 eklemeyi unutan öğrenci −4'ü arar; seçeneklerde olmadığında hatasını fark edebilir. Baş katsayıyı unutan öğrenci ise 3 − 2 = 1'e (B) ulaşır.
:::

### Kökler ile katsayılar arasındaki bağıntılar

ax² + bx + c = 0 için kökler toplamı −b/a, çarpımı c/a'dır (ayrıntısı "İkinci Dereceden Denklemler" konusunda). Üçüncü dereceden ax³ + bx² + cx + d = 0 denkleminin kökleri x₁, x₂, x₃ ise:

- x₁ + x₂ + x₃ = −b/a
- x₁x₂ + x₁x₃ + x₂x₃ = c/a
- x₁x₂x₃ = −d/a

Bu bağıntılardan türetilen ifadeler:

- x₁² + x₂² + x₃² = (x₁ + x₂ + x₃)² − 2(x₁x₂ + x₁x₃ + x₂x₃)
- 1/x₁ + 1/x₂ + 1/x₃ = (x₁x₂ + x₁x₃ + x₂x₃)/(x₁x₂x₃)

### Rasyonel kök adayları

Tam katsayılı aₙxⁿ + … + a₀ = 0 denkleminin rasyonel kökleri ±(a₀'ın bölenleri)/(aₙ'nin bölenleri) arasındadır. Sınavda kökler genellikle küçük tam sayılardır: önce ±1, ±2, ±3 denenir; bir kök bulununca Horner ile derece düşürülür.

:::ornek Örnek 12 — Kübik denklemde kökler
x³ − 2x² − 5x + 6 = 0 denkleminin kökleri x₁ < x₂ < x₃ olduğuna göre x₃ − x₁ farkı kaçtır?

A) 1
B) 3
C) 4
D) 5
E) 6
---
x = 1 denenir: 1 − 2 − 5 + 6 = 0, demek ki 1 köktür. Horner ile 1'e bölünür: katsayılar 1, −2, −5, 6 → 1; −1; −6; 0. Bölüm x² − x − 6 = (x − 3)(x + 2).

Kökler −2, 1, 3; x₃ − x₁ = 3 − (−2) = **5**, yanıt **D**. Denetim: kökler toplamı 2 = −(−2)/1 ✓, kökler çarpımı −6 = −6/1 ✓.
:::

:::ornek Örnek 13 — Tam bölünme ve parametre
P(x) = x³ + mx² + nx + 8 polinomu x² − 4 ile tam bölünebildiğine göre m + n toplamı kaçtır?

A) −6
B) −4
C) −2
D) 2
E) 4
---
x² − 4 = (x − 2)(x + 2); P(2) = 0 ve P(−2) = 0 olmalıdır.

- P(2) = 8 + 4m + 2n + 8 = 0 → 2m + n = −8
- P(−2) = −8 + 4m − 2n + 8 = 0 → 4m − 2n = 0 → n = 2m

2m + 2m = −8 → m = −2, n = −4; m + n = **−6**, yanıt **A**. Denetim: x³ − 2x² − 4x + 8 = x²(x − 2) − 4(x − 2) = (x − 2)(x² − 4) ✓. Üçüncü kök 2'dir; 2 çift katlı köktür.
:::

:::dikkat Sık yapılan hata: kökler çarpımında işaret
Üçüncü dereceden denklemde kökler çarpımı −d/a'dır; ikinci dereceden denklemdeki c/a'ya benzetilip işaret atlanır. Genel kural: n. dereceden denklemde kökler çarpımı (−1)ⁿ·a₀/aₙ'dir. Çift derecede işaret değişmez, tek derecede değişir.
:::

**Sınav ipucu:** "Tam bölünür", "çarpanıdır", "köküdür" ifadelerinin üçü de aynı şeyi söyler: polinom o noktada sıfırdır. İki kök biliniyor ve üçüncü kök isteniyorsa önce kökler toplamı ya da çarpımı bağıntısını deneyin; çoğu zaman bölme gereksizdir.

## 8. Özet Tablo

| Kavram | Kural |
|---|---|
| Polinom olma | x'in kuvvetleri doğal sayı |
| Katsayılar toplamı | P(1) |
| Sabit terim | P(0) |
| Çift dereceli katsayılar toplamı | [P(1) + P(−1)]/2 |
| Tek dereceli katsayılar toplamı | [P(1) − P(−1)]/2 |
| Sıfır polinomu | Derece tanımsız |
| Sabit polinom (≠ 0) | Derece 0 |
| der(P·Q) | der P + der Q |
| der P(Q(x)) | der P · der Q |
| der P(xᵏ) | k · der P |
| Bölme özdeşliği | P = B·Q + K, der K < der B |
| x − a ile kalan | P(a) |
| ax + b ile kalan | P(−b/a) |
| İkinci dereceden bölen | Kalan mx + n |
| Kübik: kökler toplamı / çarpımı | −b/a ve −d/a |

:::akilda Akılda kalsın
Polinom sorularının neredeyse tamamı tek bir hamleye dayanır: **doğru x değerini yerine koymak.** Katsayılar toplamı için 1, sabit terim için 0, kalan için bölenin kökü, dönüşümde ise parantez içini istenen sayıya eşitleyen x. Derece sorularında "toplamada büyük olan, çarpmada toplam, bileşkede çarpım" kuralı yeter. Kalan teoreminde bölenin derecesi kalanın biçimini belirler: birinci derecede sabit, ikinci derecede mx + n.
:::

**Sınav ipucu:** Bu tabloyu sınavdan önceki son tekrarda kullanın; tablodaki her satır en az bir soru tipinin anahtarıdır. Özellikle çift–tek dereceli toplam formüllerindeki işareti ve kübik denklemde −d/a kuralını yüksek sesle tekrar edin.

## 9. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Polinom olma koşulu:** Kuvvetleri parametreye bağlı ifadelerde her kuvvet için doğal sayı koşulu yazılır ve kesiştirilir.
2. **Katsayılar toplamı / sabit terim:** Çoğu zaman dönüşümlü verilir; parantez içini 1 ya da 0 yapan x bulunur.
3. **Polinom eşitliği:** Aynı dereceli katsayılar eşitlenir; eksik terimin katsayısı 0'dır.
4. **Derece hesabı:** Bilinmeyen derecelerle denklem kurulur; öncüllü sorularda "kesinlikle" sözcüğüne dikkat edilir.
5. **Kalan teoremi:** Birinci dereceden bölende tek değer, ikinci dereceden bölende iki değer hesaplanır.
6. **Bölme özdeşliği:** P = B·Q + K verilir, bölenin kökü yazılarak Q'nun etkisi yok edilir.
7. **Çarpan–kök:** Tam bölünme koşulundan parametre bulunur; köklerden polinom yazılır.
8. **Kökler–katsayılar:** Kübik denklemde simetrik ifadeler istenir.

### Zaman kazandıran stratejiler

- **Seçenek denetimi:** Kalanı ya da polinomu soran sorularda seçenekleri bir iki değerde deneyin; yalnız bir seçenek tutar.
- **Uzun bölmeden kaçının:** Kalan soruluyorsa bölme yapmayın; x² + k bölende kuvvet indirin, diğer bölenlerde kök yazın.
- **Değer atama:** Derece öncüllerinde karşı örnek üretmek için basit polinomlar seçin (x⁴ + x ve −x⁴ + 1 gibi).
- **Denetim alışkanlığı:** Bulduğunuz polinomda verilen bir koşulu yeniden sınayın; tek satırlık denetim çoğu işaret hatasını yakalar.

### Çalışma önerisi

- Önce P(1), P(0), P(−1) ve kalan teoremini otomatikleştirin; bu dört araç soruların yarısını çözer.
- Dönüşümlü sorulardan (P(2x − 1), P(x + 3)) bol miktarda çözün; hata buradan çıkar.
- Bu konuyu bitirdikten sonra İkinci Dereceden Denklemler ve Parabol konusuna geçin; kökler–katsayılar bağıntıları orada genişletilir. Limit ve türevde polinomların sürekliliği ve türev alma kuralları bu temele dayanır.

**Sınav ipucu:** AYT'de bir polinom sorusu genellikle bir dakikadan kısa sürede çözülecek biçimde tasarlanır. Bir dakikayı geçtiyseniz büyük olasılıkla açılım ya da uzun bölme yapıyorsunuzdur; durup "hangi x değerini yazmalıyım?" sorusuna dönün.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın 10. sınıf "Polinomlar" ünitesindeki polinom kavramı, polinomlarla işlemler, bölme ve kalan, çarpanlara ayırma ve polinom denklemleri ile ilgili kazanımları ve ÖSYM'nin YKS AYT Matematik kapsamı (ortaöğretim matematik programına dayalı) esas alınarak, yerleşik matematik bilgisi doğrultusunda özgün olarak hazırlanmıştır. ÖABT Matematik adayları için kökler–katsayılar ve rasyonel kök bilgisi genişletilmiştir. Sınav kapsamları ve soru dağılımları yıldan yıla değişebileceğinden güncel ÖSYM kılavuzu takip edilmelidir. Örnek soruların tamamı özgündür.
:::
