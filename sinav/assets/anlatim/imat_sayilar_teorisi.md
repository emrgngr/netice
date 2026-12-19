:::bilgi Bu konuda neler öğreneceksiniz?
- Bölme algoritması, Öklid algoritması, Bézout eşitliği ve EBOB-EKOK'un ileri özellikleri
- Bölünebilme kurallarının modüler gerekçesi, asal sayılar, Mersenne ve Fermat sayıları
- Aritmetik fonksiyonlar: d(n), σ(n), φ(n); mükemmel ve dost sayılar; Legendre formülü
- Kongrüanslar, doğrusal kongrüanslar, Fermat, Euler ve Wilson teoremleri, Çin kalan teoremi
- Mertebe, ilkel kök, kuadratik kalanlar ve Legendre sembolü
- Doğrusal Diophantus denklemleri, Frobenius (bozuk para) problemi ve Pisagor üçlüleri
- Polinomlar: bölme ve kalan teoremi, rasyonel kök teoremi, Eisenstein ölçütü, Zₚ üzerinde indirgenemezlik, Vieta bağıntıları
- Öğrencilerin bu konudaki tipik kavram yanılgıları ve alan eğitimi soruları
:::

## 1. Bölünebilme, Bölme Algoritması ve EBOB

Sayılar teorisinin ileri matematik açısından değeri, ilköğretimde kural olarak öğretilen pek çok bilginin (bölünebilme kuralları, EBOB-EKOK, asal çarpanlara ayırma) arkasındaki gerekçeyi lisans düzeyinde kurmasıdır. Sınavda da sık sık "bu kural neden çalışır?" sorusu sorulur.

### Bölme algoritması

a herhangi bir tam sayı ve b > 0 olmak üzere a = bq + r ve 0 ≤ r < b koşulunu sağlayan q (bölüm) ve r (kalan) tam sayıları vardır ve bunlar tektir. Koşuldaki 0 ≤ r kısmı özellikle negatif sayılarda önem taşır: −47'nin 6 ile bölümünde kalan −5 değil 1'dir, çünkü −47 = 6·(−8) + 1 yazılır.

### Öklid algoritması ve Bézout eşitliği

a = bq + r ise a ile b'nin ortak bölenleri, b ile r'nin ortak bölenleriyle aynıdır; dolayısıyla EBOB(a, b) = EBOB(b, r)'dir. Ardışık bölmeler yapıldığında son sıfırdan farklı kalan EBOB'u verir. Algoritma geriye doğru izlendiğinde **Bézout eşitliği** elde edilir: ax + by = EBOB(a, b) eşitliğini sağlayan x ve y tam sayıları vardır. Bunun güçlü bir sonucu şudur: ax + by biçiminde yazılabilen sayılar tam olarak EBOB(a, b)'nin katlarıdır.

EBOB ile ilgili sık kullanılan ileri özellikler:

- EBOB(a, b)·EKOK(a, b) = a·b (yalnız iki pozitif sayı için).
- EBOB(a, b) = d ise EBOB(a/d, b/d) = 1.
- a | bc ve EBOB(a, b) = 1 ise a | c (Öklid lemması).
- EBOB(n, n + k) = EBOB(n, k); dolayısıyla ardışık iki sayı her zaman aralarında asaldır.
- EBOB(aᵐ − 1, aⁿ − 1) = a^EBOB(m, n) − 1 (a > 1).

Son özellik, Öklid algoritmasının üslerde aynen işlemesinden gelir: m > n ise aᵐ − 1 = a^(m − n)(aⁿ − 1) + (a^(m − n) − 1) olduğundan EBOB(aᵐ − 1, aⁿ − 1) = EBOB(aⁿ − 1, a^(m − n) − 1) olur ve üsler üzerinde Öklid algoritması sürer.

:::ornek Örnek 1 — EBOB'un üslü biçimi
EBOB(3²⁰ − 1, 3¹² − 1) değeri kaçtır?
A) 8
B) 26
C) 80
D) 242
E) 728
---
**Cevap: C.** EBOB(20, 12) = 4 olduğundan EBOB(3²⁰ − 1, 3¹² − 1) = 3⁴ − 1 = 80'dir. 8 = 3² − 1 ve 26 = 3³ − 1 ortak bölenlerdir ama en büyükleri değildir. 728 = 3⁶ − 1 sayısı 3¹² − 1'i böler ama 6 ∤ 20 olduğundan 3²⁰ − 1'i bölmez; 242 = 3⁵ − 1 ise iki sayıyı da bölmez.
:::

### Bölünebilme kurallarının gerekçesi

Ondalık gösterimde n = aₖ·10ᵏ + … + a₁·10 + a₀ yazılır. Bölünebilme kurallarının hepsi 10'un ilgili modüldeki kalanına dayanır:

| Bölen | Kullanılan denklik | Kural |
|---|---|---|
| 2, 5, 10 | 10 ≡ 0 | Son rakam |
| 4, 25 | 100 ≡ 0 | Son iki rakam |
| 8, 125 | 1000 ≡ 0 | Son üç rakam |
| 3, 9 | 10 ≡ 1 | Rakamlar toplamı |
| 11 | 10 ≡ −1 | Rakamların dönüşümlü toplamı |
| 7, 11, 13 | 1000 ≡ −1 | Üçlü grupların dönüşümlü toplamı (7·11·13 = 1001) |

Bileşik bölenler için aralarında asal çarpanlara ayrılır: 72 = 8·9, 88 = 8·11, 36 = 4·9. 6 ile bölünebilme için 2 ve 3'e ayrı ayrı bakılır; ancak 12 = 2·6 gibi aralarında asal olmayan bir ayrışım kullanılamaz.

:::ornek Örnek 2 — Bileşik sayıya bölünebilme
Beş basamaklı 4a68b sayısı 88 ile tam bölündüğüne göre a + b toplamı kaçtır?
A) 1
B) 2
C) 4
D) 7
E) 9
---
**Cevap: B.** 88 = 8·11 ve EBOB(8, 11) = 1. Önce 8 kuralı: son üç basamak 68b, 8'e bölünmelidir; 680 = 8·85 ve 688 = 8·86 olduğundan b = 0 ya da b = 8'dir. 11 kuralı (sağdan dönüşümlü): b − 8 + 6 − a + 4 = b − a + 2 sayısı 11'in katı olmalıdır. b = 0 için 2 − a ≡ 0 ⇒ a = 2; b = 8 için 10 − a ≡ 0 ⇒ a = 10 olamaz. Sayı 42680 = 88·485 olup a + b = 2'dir.
:::

:::dikkat Sık yapılan hata
"12 ile bölünebilme için 2 ve 6'ya bölünmesi yeter." düşüncesi yanlıştır: 18 hem 2'ye hem 6'ya bölünür ama 12'ye bölünmez. Bir bileşik bölen için kural birleştirilirken çarpanlar **aralarında asal** seçilmelidir (12 = 4·3). Benzer biçimde EBOB·EKOK = çarpım eşitliği üç sayıya genişletilemez: (2, 2, 2) için EBOB·EKOK = 4, çarpım ise 8'dir.
:::

**Sınav ipucu:** Bölünebilme sorularında bileşik böleni aralarında asal çarpanlara ayırın; önce seçenek sayısını en çok azaltan kuralı (genellikle son basamaklara bakan kuralı) uygulayın.

## 2. Asal Sayılar ve Aritmetik Fonksiyonlar

### Asallar

1'den büyük olup yalnız 1'e ve kendisine bölünen sayıya asal denir. **Aritmetiğin temel teoremi**, her n > 1 sayısının asal çarpanlarına sıralama dışında tek türlü ayrıldığını söyler. 1'in asal sayılmamasının nedeni de budur: 1 asal olsaydı 6 = 2·3 = 1·2·3 gibi sonsuz farklı ayrışım olurdu. **Öklid teoremi** asalların sonsuz olduğunu gösterir: p₁p₂…pₖ + 1 sayısı listedeki hiçbir asala bölünmez.

Asallık sınamasında √n'yi aşmayan asallara bakmak yeterlidir. 391 = 17·23, 437 = 19·23 ve 667 = 23·29 gibi sayılar küçük asallara bölünmediği için sık sık "asal" sanılır; sınama √n'ye kadar sürdürülmelidir.

### Özel sayı aileleri

- **Mersenne sayıları:** Mₙ = 2ⁿ − 1. Mₙ asal ise n asaldır (n = ab ise 2ᵃ − 1 | 2ⁿ − 1). Tersi yanlıştır: 2¹¹ − 1 = 2047 = 23·89.
- **Fermat sayıları:** Fₙ = 2^(2ⁿ) + 1. F₀–F₄ (3, 5, 17, 257, 65537) asaldır; Euler, F₅ = 2³² + 1 = 641·6700417 olduğunu göstermiştir.
- **Mükemmel sayılar:** σ(n) = 2n. Öklid-Euler teoremi: 2ᵖ − 1 asal ise 2ᵖ⁻¹(2ᵖ − 1) mükemmeldir ve her çift mükemmel sayı bu biçimdedir (6, 28, 496, 8128). Tek mükemmel sayı bilinmemektedir.
- **Dost sayılar:** Birinin öz bölenleri toplamı ötekine eşit olan çift; en küçüğü 220 ve 284'tür.

### Bölen fonksiyonları ve φ

n = p₁^a₁·…·pₖ^aₖ olsun.

| Fonksiyon | Formül | n = 2³·3·5 = 120 için |
|---|---|---|
| Bölen sayısı d(n) | Π(aᵢ + 1) | 4·2·2 = 16 |
| Bölen toplamı σ(n) | Π (pᵢ^(aᵢ + 1) − 1)/(pᵢ − 1) | 15·4·6 = 360 |
| Euler φ(n) | n·Π(1 − 1/pᵢ) | 120·(1/2)(2/3)(4/5) = 32 |

Üç fonksiyon da çarpımsaldır: EBOB(m, n) = 1 ise f(mn) = f(m)f(n). φ(pᵏ) = pᵏ − pᵏ⁻¹ ve Σ_{d | n} φ(d) = n özdeşlikleri sık kullanılır. φ birebir değildir: φ(13) = φ(21) = φ(28) = φ(36) = 12.

"Çift bölen sayısı" gibi koşullu sayımlarda ilgili asalın üssü sınırlandırılır: 2⁴·3·7²'nin çift bölenlerinde 2'nin üssü 1–4 arasında olduğundan 4·2·3 = 24 çift bölen vardır.

:::ornek Örnek 3 — Bölen sayısından sayıya
Tam olarak 10 pozitif böleni olan en küçük pozitif tam sayı kaçtır?
A) 30
B) 48
C) 80
D) 162
E) 512
---
**Cevap: B.** d(n) = 10 için üs yapısı ya (9) ya da (4, 1) olmalıdır: n = p⁹ ya da n = p⁴q. En küçük değerler 2⁹ = 512 ve 2⁴·3 = 48'dir. Büyük üs küçük asala verilir; 3⁴·2 = 162 daha büyüktür. 30 = 2·3·5'in 8, 80 = 2⁴·5'in de 10 böleni vardır ama 80 > 48'dir.
:::

### Legendre formülü

n! içindeki p asalının üssü vₚ(n!) = ⌊n/p⌋ + ⌊n/p²⌋ + ⌊n/p³⌋ + … biçimindedir. Her terim, p'nin bir kuvvetinin katlarının katkısını sayar. Sondaki sıfır sayısı 10 = 2·5 çarpanlarına bağlıdır; 5'ler 2'lerden az olduğundan v₅(n!) yeterlidir.

:::ornek Örnek 4 — Faktöriyelde asal üssü
50! sayısını bölen en büyük 2 kuvveti 2ᵏ olduğuna göre k kaçtır?
A) 25
B) 31
C) 44
D) 47
E) 49
---
**Cevap: D.** v₂(50!) = ⌊50/2⌋ + ⌊50/4⌋ + ⌊50/8⌋ + ⌊50/16⌋ + ⌊50/32⌋ = 25 + 12 + 6 + 3 + 1 = 47. 25 yalnız ilk terimdir; 44 son iki terimi atlamaktır.
:::

**Sınav ipucu:** Aritmetik fonksiyon sorularında ilk iş asal çarpanlara ayırmaktır; Legendre sorularında ise pᵏ ≤ n olan tüm kuvvetleri yazdığınızdan emin olun.

## 3. Kongrüanslar ve Büyük Teoremler

### Kongrüans aritmetiği

a ≡ b (mod n) ⇔ n | (a − b). Kongrüans bir denklik bağıntısıdır; toplama, çıkarma, çarpma ve kuvvet almayla uyumludur. **Bölme ise koşulludur:** ac ≡ bc (mod n) ise a ≡ b (mod n/EBOB(c, n)). Örneğin 2x ≡ 2 (mod 6)'dan x ≡ 1 (mod 3) çıkar; mod 6'da 1 ve 4 iki çözümdür.

**Doğrusal kongrüans:** ax ≡ b (mod n) çözümlüdür ⇔ d = EBOB(a, n) | b. Çözümlüyse mod n'de tam d tane çözüm vardır ve bunlar n/d aralıklarla dizilir.

:::ornek Örnek 5 — Doğrusal kongrüans
9x ≡ 12 (mod 21) kongrüansının 0 ≤ x < 21 aralığındaki çözümleri aşağıdakilerden hangisidir?
A) Yalnız 6
B) 6, 13, 20
C) 4, 11, 18
D) 2, 9, 16
E) Çözümü yoktur.
---
**Cevap: B.** d = EBOB(9, 21) = 3 ve 3 | 12 olduğundan 3 çözüm vardır. Kongrüans 3'e bölünür: 3x ≡ 4 (mod 7). 3'ün mod 7'deki tersi 5'tir (3·5 = 15 ≡ 1), x ≡ 20 ≡ 6 (mod 7). Mod 21'de çözümler 6, 13, 20'dir. Kontrol: 9·13 = 117 = 5·21 + 12. "Yalnız 6" yanıtı modülü bölmeyi unutup tek çözüm aramaktır.
:::

### Fermat, Euler ve Wilson

| Teorem | İfade | Koşul / not |
|---|---|---|
| Fermat'nın küçük teoremi | a^(p − 1) ≡ 1 (mod p) | p asal, p ∤ a; tersi yanlış |
| Fermat (genel) | aᵖ ≡ a (mod p) | Her a için |
| Euler | a^φ(n) ≡ 1 (mod n) | EBOB(a, n) = 1 şart |
| Wilson | (p − 1)! ≡ −1 (mod p) | p asal ⇔; tersi de doğru |

Fermat'nın tersinin yanlış olduğunu gösteren sayılara **Carmichael sayıları** denir; en küçüğü 561 = 3·11·17'dir. Wilson teoreminin tersi ise doğrudur: bileşik n > 4 için (n − 1)! ≡ 0 (mod n) olur.

Büyük üslü kalanlarda üs, modüle göre değil **p − 1'e, φ(n)'ye ya da tabanın mertebesine** göre indirgenir.

:::ornek Örnek 6 — Mertebe ile hızlı indirgeme
4²⁰²⁷ sayısının 9 ile bölümünden kalan kaçtır?
A) 1
B) 4
C) 5
D) 7
E) 8
---
**Cevap: D.** φ(9) = 6'dır; ancak daha kısa yol 4'ün mertebesidir: 4¹ = 4, 4² = 16 ≡ 7, 4³ ≡ 28 ≡ 1 (mod 9). Mertebe 3 ve 2027 = 3·675 + 2 olduğundan 4²⁰²⁷ ≡ 4² ≡ 7 bulunur. φ(9) = 6 ile de 2027 ≡ 5 (mod 6) ve 4⁵ = 4³·4² ≡ 7 aynı sonucu verir. 4 seçeneği üssün 3'e göre kalanını 1 almaktır.
:::

:::ornek Örnek 7 — Wilson teoreminin kullanımı
16! sayısının 19 ile bölümünden kalan kaçtır?
A) 1
B) 9
C) 10
D) 17
E) 18
---
**Cevap: B.** Wilson: 18! ≡ −1 (mod 19). 18! = 18·17·16! ≡ (−1)(−2)·16! = 2·16!. Buradan 2·16! ≡ −1 ≡ 18, yani 16! ≡ 9 (mod 19). Kontrol: 2·9 = 18 ≡ −1. 18 seçeneği 16!'i 18! ile karıştırmaktır; 10 ise 2'nin tersini (10) bulup işareti unutmaktır.
:::

### Çin kalan teoremi

m₁, …, mₖ ikişer ikişer aralarında asal ise x ≡ aᵢ (mod mᵢ) sisteminin mod M = m₁…mₖ'de tek çözümü vardır.

:::ornek Örnek 8 — Kalan sistemi
x ≡ 1 (mod 4), x ≡ 2 (mod 5) ve x ≡ 3 (mod 7) koşullarını sağlayan en küçük pozitif x kaçtır?
A) 17
B) 37
C) 57
D) 77
E) 97
---
**Cevap: A.** x = 7k + 3. Mod 5'te 7k + 3 ≡ 2k + 3 ≡ 2 ⇒ 2k ≡ 4 ⇒ k ≡ 2 (mod 5) ⇒ x = 35m + 17. Mod 4'te 35m + 17 ≡ 3m + 1 ≡ 1 ⇒ m ≡ 0 ⇒ x = 17 (mod 140). Kontrol: 17 = 4·4 + 1 = 5·3 + 2 = 7·2 + 3. 37 ve 57 mod 4 ve mod 5'i sağlar ama mod 7'de sırasıyla 2 ve 1 kalanı verir.
:::

:::dikkat Sık yapılan hata
Üssü modüle göre indirgemek (3¹⁰⁰ mod 7 için 100 ≡ 2 alıp 3² hesaplamak) en yaygın hatadır. Üs her zaman **p − 1, φ(n) ya da mertebe** ile indirgenir; taban ise modüle göre indirgenir. Ayrıca Euler teoremini EBOB(a, n) ≠ 1 iken kullanmak yanlıştır: 2⁴ ≡ 0 (mod 8) iken φ(8) = 4 olduğundan "2⁴ ≡ 1" sonucu çıkarılamaz.
:::

**Sınav ipucu:** Kalan sorularında önce tabanın küçük kuvvetlerini yazıp devri (mertebeyi) bulun; devir φ(n)'den kısa olabilir ve hesabı kısaltır.

## 4. Mertebe, İlkel Kök ve Kuadratik Kalanlar

### Mertebe ve ilkel kök

EBOB(a, n) = 1 iken aᵏ ≡ 1 (mod n) koşulunu sağlayan en küçük k'ye a'nın **mertebesi** denir. Mertebe φ(n)'yi böler (Lagrange teoreminin Zₙ* grubundaki karşılığı). Mertebesi φ(n) olan eleman **ilkel köktür**; ilkel kök, Zₙ* grubunun devirli olması ve onu üretmesi demektir. Her asal p için ilkel kök vardır ve sayısı φ(p − 1)'dir.

:::ornek Örnek 9 — İlkel kök sınaması
2 sayısının mod 11'deki mertebesi kaçtır ve 2 mod 11'de ilkel kök müdür?
A) 2; ilkel kök değildir.
B) 5; ilkel kök değildir.
C) 10; ilkel köktür.
D) 10; ilkel kök değildir.
E) 11; ilkel köktür.
---
**Cevap: C.** Mertebe φ(11) = 10'un bir böleni (1, 2, 5, 10) olmalıdır. 2² = 4 ≢ 1 ve 2⁵ = 32 ≡ 10 ≡ −1 ≢ 1 olduğundan mertebe 10'dur; 2 mod 11'de ilkel köktür. Mertebe 11 olamaz, çünkü φ(11) = 10'u bölmez. Kısa yol: φ(n)'nin her asal böleni q için a^(φ(n)/q) ≢ 1 ise a ilkel köktür.
:::

### Kuadratik kalanlar

x² ≡ a (mod p) çözümlüyse a'ya (p ∤ a) **kuadratik kalan** denir. Tek asal p için sıfırdan farklı kalanların tam yarısı, (p − 1)/2 tanesi kuadratik kalandır. **Legendre sembolü** (a/p), a kalan ise 1, değilse −1'dir. **Euler ölçütü:** (a/p) ≡ a^((p − 1)/2) (mod p).

Önemli sonuçlar:
- (−1/p) = 1 ⇔ p ≡ 1 (mod 4). Bu yüzden x² + 1, Zₚ'de p ≡ 3 (mod 4) iken indirgenemezdir.
- (2/p) = 1 ⇔ p ≡ ±1 (mod 8).
- Kuadratik karşılıklılık yasası (Gauss): p, q tek asallar için (p/q)(q/p) = (−1)^(((p − 1)/2)((q − 1)/2)).

:::ornek Örnek 10 — Kare kök bulma
x² ≡ 5 (mod 11) kongrüansının 0 ≤ x < 11 aralığındaki çözümleri aşağıdakilerden hangisidir?
A) Çözümü yoktur.
B) 4 ve 7
C) 3 ve 8
D) Yalnız 4
E) 5 ve 6
---
**Cevap: B.** Euler ölçütü: 5⁵ = 3125 = 11·284 + 1 ≡ 1 olduğundan 5 kuadratik kalandır. Deneme: 4² = 16 ≡ 5; diğer kök −4 ≡ 7'dir (49 = 44 + 5). Asal modülde ikinci dereceden kongrüansın en çok iki kökü vardır ve kökler x ile −x biçiminde çift gelir; bu nedenle "yalnız 4" eksiktir. 3² ≡ 9 ve 5² ≡ 3 olduğundan diğer seçenekler sağlamaz.
:::

**Sınav ipucu:** "Hangisi ilkel köktür?" sorusunda yalnız φ(n)/q üslerini sınayın; "kuadratik kalan mı?" sorusunda ise Euler ölçütünü ya da küçük karelerin listesini kullanın.

## 5. Diophantus Denklemleri

### Doğrusal Diophantus denklemi

ax + by = c denkleminin tam sayılarda çözümü olması için gerek ve yeter koşul d = EBOB(a, b) | c'dir. (x₀, y₀) bir özel çözüm ise tüm çözümler

x = x₀ + (b/d)t, y = y₀ − (a/d)t, t ∈ ℤ

biçimindedir. Adımları b ve a almak (d'ye bölmemek) çözümlerin bir kısmını kaybettirir. Pozitif çözüm sayısı için x > 0 ve y > 0 koşulları t için iki eşitsizliğe dönüştürülür.

:::ornek Örnek 11 — Pozitif çözüm sayısı
Bir kırtasiyeci 9 TL'lik defterlerden ve 15 TL'lik kalem kutularından en az birer tane alarak tam 120 TL ödemiştir. Kaç farklı alışveriş biçimi mümkündür?
A) 0
B) 1
C) 2
D) 3
E) 4
---
**Cevap: C.** 9x + 15y = 120 ⇒ 3x + 5y = 40 (d = 3 | 120). Özel çözüm x = 5, y = 5. Genel çözüm x = 5 + 5t, y = 5 − 3t. x > 0 ⇒ t ≥ 0 (t > −1); y > 0 ⇒ t ≤ 1. t = 0, 1 ile (5, 5) ve (10, 2) bulunur; 2 biçim vardır. Adımı 15 ve 9 alan biri yalnız (5, 5)'i bulur ve "1" der.
:::

### Frobenius (bozuk para) problemi

EBOB(a, b) = 1 olan a, b pozitif tam sayıları için ax + by (x, y ≥ 0) biçiminde yazılamayan en büyük tam sayı ab − a − b'dir; yazılamayan sayıların adedi (a − 1)(b − 1)/2'dir (Sylvester).

:::ornek Örnek 12 — Bozuk para problemi
Yalnız 5 TL ve 8 TL'lik kuponların kullanılabildiği bir kantinde, kuponlarla tam olarak ödenemeyen en büyük tutar kaç TL'dir?
A) 19
B) 22
C) 27
D) 32
E) 39
---
**Cevap: C.** EBOB(5, 8) = 1 olduğundan Frobenius sayısı 5·8 − 5 − 8 = 27'dir. 28 = 4·5 + 1·8, 29 = 1·5 + 3·8, 30 = 6·5, 31 = 3·5 + 2·8, 32 = 4·8 ardışık beş tutarın hepsi ödenebildiğinden 27'den büyük her tutar ödenebilir. 39 = 5·8 − 1 sık karıştırılan yanlış formüldür.
:::

### Pisagor üçlüleri

x² + y² = z² denkleminin ilkel (EBOB = 1) çözümleri m > n > 0, EBOB(m, n) = 1 ve m, n farklı paritede olmak üzere x = m² − n², y = 2mn, z = m² + n² ile üretilir. m = 2, n = 1 → (3, 4, 5); m = 3, n = 2 → (5, 12, 13); m = 4, n = 1 → (15, 8, 17).

:::dikkat Sık yapılan hata
Diophantus denkleminin genel çözümünde adımları EBOB'a bölmeden yazmak (21x + 15y = 9 için 15t ve 21t adımları) çözümlerin üçte ikisini kaybettirir. Bir de "özel çözüm tektir" yanılgısı vardır: (−6, 9) ve (4, −5) aynı denklemin iki farklı özel çözümüdür; doğru genel çözümler parametre kaydırmasıyla birbirine dönüşür.
:::

**Sınav ipucu:** Senaryolu Diophantus sorularında önce denklemi EBOB'a bölerek sadeleştirin; pozitiflik koşullarını t için yazıp tam sayı t değerlerini sayın.

## 6. Polinomlar

### Bölme ve kalan teoremi

F bir cisim (ℚ, ℝ, ℂ ya da Zₚ) olmak üzere F[x]'te bölme algoritması geçerlidir: P(x) = B(x)Q(x) + K(x) ve der K < der B. **Kalan teoremi:** P(x)'in x − a ile bölümünden kalan P(a)'dır; **çarpan teoremi:** P(a) = 0 ⇔ (x − a) | P(x).

Bölen ikinci dereceden ve çarpanlarına ayrılıyorsa kalan ax + b biçiminde aranır ve köklerde kalan teoremi uygulanır. Bölen indirgenemez ise "bölen modülünde indirgeme" yapılır: x² + 1 için x² ≡ −1, x² + x + 1 için x³ ≡ 1.

:::ornek Örnek 13 — İkinci dereceden bölende kalan
P(x)'in x − 2 ile bölümünden kalan 5, x + 1 ile bölümünden kalan −1'dir. P(x)'in x² − x − 2 ile bölümünden kalan aşağıdakilerden hangisidir?
A) x + 3
B) 2x + 1
C) 2x − 1
D) 3x − 1
E) 4
---
**Cevap: B.** x² − x − 2 = (x − 2)(x + 1). Kalan ax + b: P(2) = 2a + b = 5, P(−1) = −a + b = −1. Çıkarınca 3a = 6 ⇒ a = 2, b = 1; kalan 2x + 1'dir. x + 3, x = 2'de 5 verir ama x = −1'de 2 verir. 3x − 1 ise x = −1'de −4 verir. Sabit kalan (4) ancak iki kalan eşit olsaydı mümkün olurdu.
:::

### Rasyonel kök teoremi ve çarpanlara ayırma

P(x) = aₙxⁿ + … + a₀ tam katsayılı ve p/q (sadeleşmiş) bir kök ise p | a₀ ve q | aₙ'dir. Başkatsayı 1 ise rasyonel kökler tam sayıdır. Bu teorem aday listesi verir; adaylar kalan teoremi ya da Horner yöntemiyle denenir.

:::ornek Örnek 14 — Kökleri bulma
x⁴ − 2x³ − 7x² + 8x + 12 polinomunun kökleri aşağıdakilerin hangisinde verilmiştir?
A) −3, −2, 1, 2
B) −2, −1, 2, 3
C) −1, 1, 2, 6
D) −3, −1, 2, 4
E) −2, 1, 3, 4
---
**Cevap: B.** Başkatsayı 1 olduğundan adaylar 12'nin bölenleridir. P(−1) = 1 + 2 − 7 − 8 + 12 = 0, P(2) = 16 − 16 − 28 + 16 + 12 = 0. Kalan çarpan x² − x − 6 = (x − 3)(x + 2)'dir. Kökler −2, −1, 2, 3'tür. Vieta denetimi: kökler toplamı 2 = −(−2) ve çarpımı 12 = a₀'dır. A seçeneğinde kökler toplamı −2 olur; işaret kontrolü yanlış seçenekleri hemen eler.
:::

### İndirgenemezlik

- **Eisenstein ölçütü:** p asalı a₀, …, aₙ₋₁'i böler, aₙ'yi bölmez ve p² a₀'ı bölmezse P(x) ℚ üzerinde indirgenemezdir. Örnek: x³ − 2 (p = 2), x⁴ + 6x² + 9x + 3 (p = 3). Ölçüt yeterlidir, gerekli değildir: x² + 1 ölçütü doğrudan sağlamaz ama indirgenemezdir.
- **Derece 2 ve 3:** Bir cisim üzerinde ancak kökü yoksa indirgenemezdir (derece 4 için bu yetmez: x⁴ + 4 = (x² + 2x + 2)(x² − 2x + 2) kökü olmadığı hâlde ℚ'da ayrılır).
- **Zₚ üzerinde:** Kök denemesi sonlu sayıda yapılır; F[x]/(P) bölüm halkası ancak P indirgenemezse cisimdir.

:::ornek Örnek 15 — Sonlu cisimde indirgenemezlik
Aşağıdaki polinomlardan hangisi Z₃[x]'te indirgenemezdir?
A) x² + 2
B) x² + x + 2
C) x² + 2x + 1
D) x² + x + 1
E) x² − 1
---
**Cevap: B.** İkinci dereceden polinom için Z₃'te 0, 1, 2 denenir. x² + x + 2: 0 → 2, 1 → 4 ≡ 1, 2 → 8 ≡ 2; kök yoktur, indirgenemez. x² + 2 = x² − 1 için x = 1 köktür; x² + 2x + 1 = (x + 1)²; x² + x + 1'de x = 1 için 3 ≡ 0 olduğundan (x − 1)² = (x + 2)² biçimindedir. Bu nedenle Z₃[x]/(x² + x + 2) dokuz elemanlı bir cisimdir.
:::

### Vieta bağıntıları ve simetrik ifadeler

ax³ + bx² + cx + d = 0'ın kökleri r₁, r₂, r₃ ise Σrᵢ = −b/a, Σrᵢrⱼ = c/a, r₁r₂r₃ = −d/a'dır. Simetrik ifadeler bu temel toplamlarla yazılır: Σrᵢ² = (Σrᵢ)² − 2Σrᵢrⱼ; Σ1/rᵢ = Σrᵢrⱼ / r₁r₂r₃.

:::ornek Örnek 16 — Newton özdeşlikleri
x³ − 3x + 1 = 0 denkleminin kökleri a, b, c olduğuna göre a³ + b³ + c³ kaçtır?
A) −3
B) −1
C) 0
D) 3
E) 9
---
**Cevap: A.** Her kök denklemi sağladığı için a³ = 3a − 1 yazılır. Toplanınca a³ + b³ + c³ = 3(a + b + c) − 3. Vieta'ya göre a + b + c = 0 (x² terimi yok) olduğundan sonuç −3'tür. Özdeşlikle kontrol: a³ + b³ + c³ − 3abc = (a + b + c)(…) = 0 ⇒ a³ + b³ + c³ = 3abc = 3·(−1) = −3. 0 seçeneği yalnız kök toplamına bakmaktır.
:::

:::dikkat Sık yapılan hata
"İkinci dereceden bir polinomun en çok iki kökü vardır" bilgisi **yalnız cisimler (ve tamlık bölgeleri)** üzerinde geçerlidir. Z₈'de x² − 1'in 1, 3, 5, 7 olmak üzere dört kökü vardır; çünkü (x − 1)(x + 1) ≡ 0 iken iki çarpan da sıfırdan farklı olabilir. Aynı nedenle der(P·Q) = der P + der Q kuralı Z₆[x]'te bozulur: (2x)(3x) = 6x² = 0.
:::

**Sınav ipucu:** Polinom kalan sorularında bölenin köklerini ya da bölen modülündeki indirgemeyi (x² ≡ −1, x³ ≡ 1) kullanın; uzun bölme yapmayın.

## 7. Alan Eğitimi: Kavram Yanılgıları ve Öğretim

ÖABT'nin alan eğitimi bölümünde sayılar teorisi, ilköğretim ve lise öğretim programlarındaki bölünebilme, asal sayılar, EBOB-EKOK, modüler aritmetik ve polinom konularıyla ilişkilendirilerek sorulur.

| Öğrenci ifadesi | Yanılgının kaynağı | Etkili müdahale |
|---|---|---|
| "1 asal sayıdır, yalnız kendine bölünür." | Tanımı "iki farklı böleni" yerine "kendine bölünme" olarak kodlama | Tek türlü çarpanlara ayırmanın bozulduğunu göstermek |
| "Büyük sayılar asaldır, çünkü küçük asallara bölünmüyor." | Sınamayı √n'ye kadar sürdürmeme | 391 = 17·23 gibi örnekler |
| "EBOB·EKOK = çarpım her zaman doğrudur." | İki sayı kuralını genelleme | (2, 2, 2) aksine örneği |
| "Kongrüansta iki taraf sadeleşir." | Gerçek sayılardaki bölmeyi aktarma | 2x ≡ 2 (mod 6) örneği |
| "n asal ise 2ⁿ − 1 asaldır." | Koşullu önermenin karşıtını denk sanma | 2¹¹ − 1 = 23·89 |
| "Örüntü 40 kez doğru çıktıysa her zaman doğrudur." | Tümevarımsal (deneysel) akıl yürütmeyi ispat sanma | n² + n + 41 polinomu |

:::ornek Örnek 17 — Sınıf içi vaka
Öğretmen, "n² + n + 41 her doğal sayı n için asal mıdır?" sorusunu sormuş; öğrenciler n = 0'dan 10'a kadar denemiş ve "Evet, her zaman asal." sonucuna varmıştır. Öğretmenin bu noktada izleyeceği en uygun yol hangisidir?
A) Sonucu onaylayıp kuralı formül olarak deftere yazdırmak
B) Öğrencilerden n = 40 ve n = 41 değerlerini denemelerini isteyip aksine örnekle genellemenin sınırını tartıştırmak
C) Asal sayıların sonsuz olduğunu söyleyip konuyu kapatmak
D) Deneme sayısını 20'ye çıkarıp sonucu kesinleştirmek
E) Soruyu ileri düzey olduğu için müfredat dışı ilan etmek
---
**Cevap: B.** n = 40 için 40·41 + 41 = 41² bileşiktir. Öğretmen öğrencinin kendi keşfiyle aksine örneğe ulaşmasını sağlayarak deneysel gözlem ile matematiksel ispat arasındaki farkı öğretir. Deneme sayısını 20'ye çıkarmak (D) yanılgıyı güçlendirir, çünkü 39'a kadar tüm değerler asaldır. A ve C yanlış genellemeyi pekiştirir; E ise öğrenme fırsatını kaçırır.
:::

**Sınav ipucu:** Alan eğitimi sorularında doğru seçenek genellikle öğrencinin **kendi akıl yürütmesini sınayacağı** bir aksine örnek ya da gerekçelendirme etkinliği içerir; kuralı yeniden söylemek ya da ezberletmek çeldiricidir.

## 8. Özet Tablo

| Konu | Temel sonuç | Tipik soru |
|---|---|---|
| Bölme algoritması | 0 ≤ r < b | Negatif sayının kalanı |
| EBOB | EBOB(aᵐ − 1, aⁿ − 1) = a^EBOB(m, n) − 1 | Üslü EBOB |
| Legendre | vₚ(n!) = Σ⌊n/pᵏ⌋ | Sondaki sıfır sayısı |
| φ fonksiyonu | n·Π(1 − 1/p) | φ(n) = k çözümleri |
| Doğrusal kongrüans | d = EBOB(a, n) çözüm | Çözümlerin toplamı |
| Fermat / Euler | a^(p − 1) ≡ 1; a^φ(n) ≡ 1 | Büyük üslü kalan |
| Wilson | (p − 1)! ≡ −1 | k! mod p |
| Çin kalan teoremi | Tek çözüm mod Πmᵢ | Kalan senaryosu |
| İlkel kök | Sayısı φ(p − 1) | "Hangisi ilkel kök?" |
| Kuadratik kalan | (a/p) ≡ a^((p − 1)/2) | x² ≡ a çözümlü mü? |
| Diophantus | x₀ + (b/d)t, y₀ − (a/d)t | Pozitif çözüm sayısı |
| Frobenius | ab − a − b | Ödenemeyen en büyük tutar |
| Polinom kalanı | P(a); bölen modülünde indirgeme | xⁿ'nin kalanı |
| İndirgenemezlik | Eisenstein; Zₚ'de kök denemesi | Hangi polinom indirgenemez? |
| Vieta | Kök toplamları ↔ katsayılar | Σr², Σ1/r, Σr³ |

:::akilda Akılda kalsın
- Kalan hiçbir zaman negatif değildir: −47 = 6·(−8) + 1.
- Bileşik bölende kural birleştirirken çarpanlar aralarında asal olmalıdır.
- Üs p − 1'e, φ(n)'ye ya da mertebeye; taban modüle göre indirgenir.
- ax ≡ b (mod n): d = EBOB(a, n) | b ise tam d çözüm.
- Wilson'un tersi doğru, Fermat'nınki yanlış (561).
- Asal p'de ilkel kök sayısı φ(p − 1), kuadratik kalan sayısı (p − 1)/2.
- −1 kuadratik kalan ⇔ p ≡ 1 (mod 4).
- Diophantus genel çözümünde adımlar b/d ve a/d'dir.
- Frobenius sayısı ab − a − b.
- Cisim olmayan Zₙ'de polinomun kök sayısı dereceyi aşabilir.
:::

**Sınav ipucu:** Tablodaki her satır için bir örnek soru çözebiliyorsanız konunun sınavda karşınıza çıkacak çekirdeğine hâkimsiniz demektir.

## 9. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık karşılaşılan soru tipleri

1. **İşlem soruları:** Büyük üslü kalan, faktöriyel kalanı, EBOB, φ, bölen sayısı, Legendre üssü. Strateji: önce asal çarpanlara ayırma ya da devri bulma; sonucu küçük bir kontrol hesabıyla doğrulama.
2. **Senaryolu Çin kalan teoremi ve Diophantus soruları:** Gruplama, para üstü, kupon, takvim problemleri. Strateji: denklemi kurup EBOB'a göre sadeleştirme; çözümü bütün koşullarda sınama.
3. **Öncüllü kuram soruları:** Fermat'nın tersi, Wilson'un tersi, Euler teoreminin koşulu, Lagrange polinom teoremi. Strateji: her öncül için bildiğiniz bir aksine örneği (561, Z₈, (2, 2, 2)) hatırlayın.
4. **"Hangisi … değildir / olamaz?" soruları:** φ(n) = 12 olmayan sayı, EBOB(n, n + 6)'nın alamayacağı değer, rasyonel kök adayı olmayan sayı. Strateji: kuralın ürettiği tüm değerleri listeleyip seçeneklerle karşılaştırın.
5. **Polinom soruları:** Kalan teoremi, rasyonel kök, Eisenstein, Zₚ'de indirgenemezlik, Vieta. Strateji: bölenin köklerini kullanın; indirgenemezlikte önce kök denemesi yapın.
6. **Alan eğitimi soruları:** Öğrenci yanıtına dönüt, aksine örnek seçimi, bir kuralın gerekçesi (10 ≡ 1 mod 3). Strateji: öğrencinin düşünmesini sağlayan ve yanılgının kaynağını hedefleyen seçeneği seçin.

### Çözüm stratejileri

- **Ters işlemle kontrol:** Kongrüans çözümünü yerine koyun; Wilson ve ters eleman sorularında çarpımı yapıp −1 ya da 1 elde ettiğinizi görün.
- **Seçenekleri bölünebilirlikle eleme:** Sonuç bir bölen ya da mertebe ise φ(n)'yi bölmeyen seçenekleri hemen eleyin.
- **Vieta denetimi:** Kök bulma sorularında seçeneklerin toplam ve çarpımını katsayılarla karşılaştırarak çoğu seçeneği hesap yapmadan eleyin.

**Sınav ipucu:** Her soruda kendinize "Hangi teorem?" diye sorun: kalan → Fermat/Euler/mertebe; faktöriyel → Wilson ya da Legendre; sistem → Çin kalan; denklem → Bézout; polinom → kalan teoremi ya da Vieta.

:::dayanak Kaynak ve dayanak
Bu anlatım, ÖSYM'nin ÖABT İlköğretim ve Lise Matematik Öğretmenliği testlerinin alan bilgisi kapsamındaki sayılar teorisi ve cebir konuları ile lisans düzeyinde yaygın olarak okutulan kaynaklardaki genel kabul görmüş tanım ve teoremler (Öklid, Bézout, Fermat, Euler, Wilson, Legendre, Lagrange, Gauss, Eisenstein, Vieta, Frobenius-Sylvester) esas alınarak özgün olarak hazırlanmıştır: D. M. Burton, Elementary Number Theory; I. Niven, H. S. Zuckerman ve H. L. Montgomery, An Introduction to the Theory of Numbers; J. B. Fraleigh, A First Course in Abstract Algebra; J. A. Gallian, Contemporary Abstract Algebra. Alan eğitimi bölümü MEB Matematik Dersi Öğretim Programlarındaki bölünebilme, asal sayılar, EBOB-EKOK ve polinom konularıyla ilişkilendirilmiştir. Örneklerdeki ve testteki tüm sayısal sonuçlar bilgisayarla denetlenmiştir. Sınav kapsamı için güncel ÖSYM kılavuzu esas alınmalıdır.
:::
