:::bilgi Bu konuda neler öğreneceksiniz?
- Rakam, sayı, basamak değeri ve sayı değeri kavramları; sayıların çözümlenmesi
- Sayı kümeleri (doğal, tam, rasyonel, irrasyonel, gerçek sayılar) ve aralarındaki ilişkiler
- Tek-çift sayılarla ve pozitif-negatif sayılarla işlem kuralları; nedenleriyle birlikte
- Asal sayılar, aralarında asal sayılar ve bir sayının asal olup olmadığını hızlı test etme yöntemi
- Ardışık sayılar, terim sayısı ve toplam formülleri; özel toplamlar
- Faktöriyel kavramı ve sondaki sıfırları sayma
- İşlem önceliği, en büyük–en küçük değer (ekstremum) soruları ve rakam problemleri
:::

## 1. Giriş: Temel Kavramlar Neden Önemlidir?

Temel kavramlar, matematiğin "alfabesi" gibidir. Bölünebilme, EBOB-EKOK, rasyonel sayılar, problemler ve hatta olasılık sorularının büyük bölümü, bu bölümde öğreneceğiniz tanımların doğru kullanılmasına dayanır. Sınavlarda bu konudan gelen sorular çoğu zaman tek başına zor değildir; zorluk, **tanımların sınırlarının** (ör. "doğal sayı", "pozitif tam sayı", "rakam" ifadelerinin farkı) gözden kaçırılmasından doğar. Bu nedenle bu anlatımda her kuralı önce tanımıyla, ardından neden böyle olduğunu gösteren gerekçesiyle ve en sonunda çözümlü örneklerle ele alacağız.

Bir soruyu okurken kendinize şu üç soruyu sormayı alışkanlık hâline getirin:

1. Bilinmeyenler **hangi kümeden**? (Rakam mı, doğal sayı mı, tam sayı mı, gerçek sayı mı?)
2. Bilinmeyenlerin **farklı** olması isteniyor mu?
3. Sıfır ve negatif değerler **dahil mi**?

Bu üç soru, temel kavramlar sorularında yapılan hataların büyük kısmını önler.

## 2. Rakam, Sayı ve Basamak Kavramları

### Rakam ve sayı

**Rakam**, sayıları yazmak için kullanılan sembollerdir. Onluk sayma sisteminde 10 rakam vardır: 0, 1, 2, 3, 4, 5, 6, 7, 8, 9. Bu nedenle bir rakam en az 0, en çok 9 olabilir.

**Sayı**, rakamların bir çokluğu ifade edecek biçimde bir araya getirilmesiyle oluşur. Her rakam aynı zamanda bir sayıdır (ör. 7 hem rakam hem sayıdır), ancak her sayı rakam değildir (ör. 15 bir sayıdır, rakam değildir).

### Basamak değeri ve sayı değeri

Bir rakamın **sayı değeri**, rakamın kendisidir. **Basamak değeri** ise rakamın bulunduğu basamağa göre aldığı değerdir. Örneğin 4 735 sayısında:

| Rakam | Sayı değeri | Basamak değeri |
|---|---|---|
| 4 (binler) | 4 | 4 000 |
| 7 (yüzler) | 7 | 700 |
| 3 (onlar) | 3 | 30 |
| 5 (birler) | 5 | 5 |

Bir sayının basamak değerlerinin toplamı sayının kendisini verir: 4 000 + 700 + 30 + 5 = 4 735.

### Sayıların çözümlenmesi

Rakamları harflerle verilen sayılarda (ör. "ab", "abc") harflerin yan yana yazılması **çarpma anlamına gelmez**; bu gösterim basamakları ifade eder. Çözümleme şu biçimdedir:

- ab = 10a + b
- abc = 100a + 10b + c
- abcd = 1000a + 100b + 10c + d

Buradan sınavlarda çok kullanılan iki özdeşlik elde edilir:

- ab + ba = (10a + b) + (10b + a) = 11a + 11b = **11(a + b)**
- ab − ba = (10a + b) − (10b + a) = 9a − 9b = **9(a − b)**

Üç basamaklı sayılarda da benzer biçimde abc − cba = 99(a − c) olur. Bu özdeşlikler, iki basamaklı bir sayıyla rakamlarının yer değiştirmesiyle oluşan sayının toplamının her zaman 11'in, farkının ise her zaman 9'un katı olduğunu gösterir.

**Önemli kısıt:** Bir sayının en soldaki (en büyük basamaktaki) rakamı 0 olamaz. "ab iki basamaklı bir sayıdır" dendiğinde a ≠ 0'dır; "ba" da iki basamaklı bir sayı olarak verilmişse b ≠ 0 olmalıdır.

:::ornek Örnek 1 — Sayı çözümleme
ab ve ba iki basamaklı doğal sayılardır.

ab + ba = 132

olduğuna göre, ab sayısı kaç farklı değer alabilir?

A) 5
B) 6
C) 7
D) 8
E) 9
---
**1. adım (çözümleme):** ab + ba = 11(a + b) olduğundan 11(a + b) = 132, buradan a + b = 12 bulunur.

**2. adım (kısıtlar):** ab ve ba iki basamaklı olduğundan a ≠ 0 ve b ≠ 0'dır; a ve b birer rakam olduğundan en çok 9 olabilirler.

**3. adım (sayma):** a + b = 12 koşulunu sağlayan (a, b) ikilileri: (3, 9), (4, 8), (5, 7), (6, 6), (7, 5), (8, 4), (9, 3). a = 2 için b = 10 olur ki bu bir rakam değildir; bu nedenle a en az 3'tür.

**Kontrol:** 39 + 93 = 132 ✓, 66 + 66 = 132 ✓.

Toplam 7 farklı ab sayısı vardır. Soruda rakamların farklı olması istenmediği için 66 da sayılır; "rakamları farklı" denseydi cevap 6 olurdu (B seçeneği bu tuzağa yöneliktir). **Doğru cevap: C.**
:::

## 3. Sayı Kümeleri

Sayılar, sahip oldukları özelliklere göre iç içe geçmiş kümeler hâlinde sınıflandırılır. Her kümenin bir öncekini kapsadığını görmek, "hangisi her zaman doğrudur?" türündeki soruları çözmenin anahtarıdır.

### Doğal sayılar (ℕ)

ℕ = {0, 1, 2, 3, …}. MEB programında doğal sayılar **0'dan başlar**. 0'ı dışarıda bırakan küme **sayma sayıları** ya da **pozitif tam sayılar** (ℤ⁺) olarak adlandırılır: {1, 2, 3, …}.

### Tam sayılar (ℤ)

ℤ = {…, −3, −2, −1, 0, 1, 2, 3, …}. Tam sayılar üç parçadan oluşur: negatif tam sayılar (ℤ⁻), sıfır ve pozitif tam sayılar (ℤ⁺). **Sıfır ne pozitif ne negatiftir.** Bu nedenle "pozitif tam sayı" denildiğinde 0 dahil değildir, "negatif olmayan tam sayı" denildiğinde ise 0 dahildir.

### Rasyonel sayılar (ℚ)

a ve b tam sayı ve b ≠ 0 olmak üzere a/b biçiminde yazılabilen sayılardır. Her tam sayı rasyoneldir, çünkü örneğin 5 = 5/1 biçiminde yazılabilir. Sonlu ondalık sayılar (0,75 = 3/4) ve devirli ondalık sayılar (0,333… = 1/3) da rasyoneldir.

### İrrasyonel sayılar (ℚ′)

a/b biçiminde yazılamayan, ondalık açılımı **sonsuz ve devirsiz** olan sayılardır: √2, √3, π, e gibi. Tam kare olmayan bir doğal sayının karekökü irrasyoneldir (√4 = 2 rasyonel, √5 irrasyonel).

### Gerçek (reel) sayılar (ℝ)

Rasyonel ve irrasyonel sayıların birleşimidir: ℝ = ℚ ∪ ℚ′. Sayı doğrusu üzerindeki her nokta bir gerçek sayıya karşılık gelir.

Kümeler arasındaki kapsama ilişkisi şöyledir: **ℕ ⊂ ℤ ⊂ ℚ ⊂ ℝ** ve ℚ′ ⊂ ℝ. Rasyonel ve irrasyonel sayıların ortak elemanı yoktur.

| Küme | Gösterim | Örnek eleman | Örnek olmayan |
|---|---|---|---|
| Doğal sayılar | ℕ | 0, 7 | −1, 1/2 |
| Tam sayılar | ℤ | −4, 0 | 0,5 |
| Rasyonel sayılar | ℚ | −3/4, 2, 0,1̅ | √2 |
| İrrasyonel sayılar | ℚ′ | √3, π | 9/3 |
| Gerçek sayılar | ℝ | hepsi | (sınav düzeyinde yok) |

:::dikkat Sık yapılan hata
"Rakam", "doğal sayı" ve "pozitif tam sayı" birbirine karıştırılır. **Rakam** 0–9 arasındadır; **doğal sayı** 0'dan başlar ve sınırsızdır; **pozitif tam sayı** 1'den başlar. "x bir doğal sayıdır, x + y = 10 ise x · y en az kaçtır?" sorusunda x = 0 alınabildiği için cevap 0'dır; "pozitif tam sayı" denseydi cevap 1 · 9 = 9 olurdu. Bir soruda bilinmeyenlerin kümesini görmeden işleme başlamayın.
:::

## 4. Tek ve Çift Sayılar

### Tanım

2 ile tam bölünebilen tam sayılara **çift sayı**, 2 ile bölündüğünde 1 kalanını veren tam sayılara **tek sayı** denir. Çift sayılar genel olarak 2k, tek sayılar 2k + 1 (k ∈ ℤ) biçiminde gösterilir.

- **0 çift sayıdır**, çünkü 0 = 2 · 0'dır.
- Negatif sayılar da tek ya da çift olabilir: −6 çift, −7 tektir.

### İşlem kuralları ve gerekçeleri

Kuralları ezberlemek yerine 2k ve 2k + 1 gösterimiyle gerekçelendirmek, kuralı unuttuğunuzda yeniden üretmenizi sağlar.

| İşlem | Sonuç | Gerekçe |
|---|---|---|
| Tek ± tek | Çift | (2a + 1) + (2b + 1) = 2(a + b + 1) |
| Çift ± çift | Çift | 2a + 2b = 2(a + b) |
| Tek ± çift | Tek | (2a + 1) + 2b = 2(a + b) + 1 |
| Tek × tek | Tek | (2a + 1)(2b + 1) = 2(2ab + a + b) + 1 |
| Çift × herhangi | Çift | 2a · b = 2(ab) |

Bu tablodan çıkan pratik sonuçlar:

- Bir çarpımda **en az bir çarpan çiftse** çarpım çifttir. Çarpımın tek olması için **bütün çarpanlar tek** olmalıdır.
- Bir toplamda tek sayıların **adedi** önemlidir: tek sayıda tek terim varsa toplam tek, çift sayıda tek terim varsa toplam çifttir.
- Kuvvet alma teklik-çiftliği değiştirmez: n pozitif tam sayı ise tekⁿ = tek, çiftⁿ = çift. (Dikkat: a⁰ = 1 olduğundan çift bir tabanın 0. kuvveti tektir.)
- Bölme işleminin teklik-çiftlik kuralı **yoktur**: 12/4 = 3 tek, 12/2 = 6 çifttir. Bölme içeren ifadelerde mutlaka örnek değer deneyin.

### Ardışık iki sayının çarpımı

n ve n + 1 ardışık iki tam sayıdan biri mutlaka çifttir; bu nedenle **n(n + 1) her zaman çifttir.** Aynı mantıkla n² + n = n(n + 1) de her zaman çifttir. Bu bilgi, "n bir tam sayı olmak üzere hangisi her zaman çifttir?" türündeki soruların sık kullanılan cevabıdır.

:::ornek Örnek 2 — Tek-çift analizi
a, b ve c birer tam sayıdır.

a + b tek ve b · c tek

olduğuna göre aşağıdakilerden hangisi **kesinlikle tektir**?

A) a + b + c
B) a · c
C) b · c + a
D) a² + b² + c²
E) a · b · c
---
**1. adım:** b · c tek olduğundan b ve c'nin ikisi de tektir (çarpanlardan biri çift olsaydı çarpım çift olurdu).

**2. adım:** a + b tek ve b tek olduğundan a çifttir (tek + çift = tek).

**3. adım (seçenekler):**
- A) çift + tek + tek = çift + çift = **çift**
- B) çift × tek = **çift**
- C) b · c tek, a çift → tek + çift = **tek** ✓
- D) a² çift, b² tek, c² tek → çift + tek + tek = **çift**
- E) içinde çift çarpan (a) olduğundan **çift**

**Sağlama (örnek değerle):** a = 2, b = 1, c = 3 alalım: b · c + a = 3 + 2 = 5 (tek) ✓. **Doğru cevap: C.**
:::

## 5. Pozitif ve Negatif Sayılar

Sıfırdan büyük sayılar pozitif, sıfırdan küçük sayılar negatiftir. İşaret kuralları şöyledir:

- Çarpma ve bölmede **aynı işaretli** iki sayının sonucu pozitif, **farklı işaretli** iki sayının sonucu negatiftir.
- Bir çarpımda negatif çarpanların **sayısı çiftse** sonuç pozitif, **tekse** negatiftir (çarpanlardan hiçbiri 0 değilse).
- Negatif bir sayının **çift kuvveti pozitif**, **tek kuvveti negatiftir**: (−2)⁴ = 16, (−2)³ = −8.
- Toplamada işaretler farklıysa mutlak değerce büyük olanın işareti alınır: −7 + 3 = −4.

İşaret sorularında en güvenli yöntem, verilen koşulu sağlayan **somut sayılar** seçip seçenekleri tek tek denemektir. "Kesinlikle" ifadesi geçen sorularda bir seçeneği elemek için **tek bir karşı örnek** yeterlidir.

:::ornek Örnek 3 — İşaret analizi
a < 0 < b olduğuna göre aşağıdakilerden hangisi **kesinlikle pozitiftir**?

A) a · b
B) a − b
C) b − a
D) a + b
E) a³ · b
---
- A) Negatif × pozitif = **negatif**.
- B) a − b: negatif bir sayıdan pozitif bir sayı çıkarılıyor; sonuç **negatif**.
- C) b − a = b + (−a); a negatif olduğundan −a pozitiftir. Pozitif + pozitif = **pozitif** ✓
- D) a + b'nin işareti sayıların büyüklüğüne bağlıdır: a = −5, b = 2 ise −3 (negatif); a = −1, b = 4 ise 3 (pozitif). **Kesin değildir.**
- E) a³ negatiftir (negatifin tek kuvveti), b pozitiftir; çarpım **negatiftir**.

**Doğru cevap: C.**
:::

## 6. Asal Sayılar

### Tanım

1'den büyük olup yalnızca 1'e ve kendisine bölünebilen doğal sayılara **asal sayı** denir. 1'den büyük olup asal olmayan doğal sayılara **bileşik sayı** denir.

- **1 asal değildir**, çünkü yalnızca bir pozitif böleni vardır; asal sayıların ise tam olarak iki pozitif böleni (1 ve kendisi) vardır.
- **0 ve negatif sayılar asal değildir.**
- **En küçük asal sayı 2'dir** ve **çift olan tek asal sayıdır.** 2'den büyük her çift sayı 2'ye bölünebildiği için asal olamaz.
- Asal sayılar sonsuz tanedir.

### 100'den küçük asal sayılar

100'den küçük 25 asal sayı vardır. Bunları bilmek pek çok sorunun hızlı çözülmesini sağlar:

2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97.

İki basamaklı en küçük asal sayı 11, en büyük asal sayı 97'dir.

### Bir sayının asal olup olmadığını test etme

n sayısının asal olup olmadığını anlamak için n'yi, **karekökü √n'den küçük ya da ona eşit olan asal sayılara** bölmeyi denemek yeterlidir. Hiçbirine bölünmüyorsa n asaldır.

**Gerekçe:** n bileşik ise n = a · b biçiminde yazılabilir (1 < a ≤ b). a ve b'nin ikisi de √n'den büyük olsaydı a · b > n olurdu; bu nedenle çarpanlardan en az biri √n'den büyük olamaz. Dolayısıyla n'nin √n'yi aşmayan bir asal böleni mutlaka vardır.

Örneğin 221'in asal olup olmadığını inceleyelim: √221 yaklaşık 14,9'dur. 2, 3, 5, 7, 11 ve 13'e bölmeyi deneriz: 221 = 13 · 17 olduğu için 221 **asal değildir.** Buna karşın 211 için aynı asallar denendiğinde hiçbirine tam bölünmediği görülür; 211 asaldır.

### Aralarında asal sayılar

1'den başka ortak pozitif böleni olmayan sayılara **aralarında asal** sayılar denir. Sayıların kendilerinin asal olması gerekmez: 8 ve 15 asal değildir, ama aralarında asaldır.

- Ardışık iki doğal sayı her zaman aralarında asaldır (n ve n + 1).
- 1, her doğal sayı ile aralarında asaldır.
- Farklı iki asal sayı her zaman aralarında asaldır.

Bu kavram, kesirlerin sadeleşmesi ve EBOB-EKOK konusunda doğrudan kullanılır: a/b kesri ancak a ve b aralarında asal ise sadeleşmez.

:::ornek Örnek 4 — Asal sayılarla denklem
a ve b birer asal sayıdır.

3a + 5b = 31

olduğuna göre a + b toplamının alabileceği değerlerin toplamı kaçtır?

A) 7
B) 9
C) 14
D) 16
E) 18
---
**1. adım (tek-çift analizi):** 31 tektir. 3a + 5b toplamının tek olması için 3a ve 5b'den biri çift, diğeri tek olmalıdır. Bu da a ile b'den birinin çift olması demektir. Çift olan tek asal 2 olduğundan **a = 2 ya da b = 2** olmalıdır.

**2. adım (a = 2):** 6 + 5b = 31 → 5b = 25 → b = 5. 5 asal olduğu için uygundur. a + b = 7.

**3. adım (b = 2):** 3a + 10 = 31 → 3a = 21 → a = 7. 7 asal olduğu için uygundur. a + b = 9.

**Kontrol:** 3 · 2 + 5 · 5 = 6 + 25 = 31 ✓; 3 · 7 + 5 · 2 = 21 + 10 = 31 ✓.

a + b'nin alabileceği değerler 7 ve 9'dur; toplamları 16'dır. A ve B seçenekleri tek bir çözümü bulup duranları, C seçeneği ise yanlış toplamı hedefler. **Doğru cevap: D.**
:::

:::dikkat Sık yapılan hata
"Asal sayılar tektir" genellemesi yanlıştır; **2 hem asal hem çifttir.** Asal sayılarla verilen toplam ya da fark sorularında sonucun tek mi çift mi olduğu, bilinmeyenlerden birinin 2 olmasını zorunlu kılabilir. Örneğin iki asal sayının toplamı tek ise bu asallardan biri kesinlikle 2'dir. Ayrıca 1'i asal saymak, "1 ile 20 arasındaki asal sayılar" türündeki sorularda en sık yapılan hatadır.
:::

## 7. Ardışık Sayılar

### Tanım ve gösterim

Belirli bir kurala göre, aralarındaki fark sabit olacak biçimde sıralanan sayılara **ardışık sayılar** denir.

| Tür | Genel gösterim | Artış miktarı |
|---|---|---|
| Ardışık tam sayılar | n, n + 1, n + 2, … | 1 |
| Ardışık çift sayılar | 2n, 2n + 2, 2n + 4, … | 2 |
| Ardışık tek sayılar | 2n + 1, 2n + 3, 2n + 5, … | 2 |
| k'nın ardışık katları | kn, k(n + 1), k(n + 2), … | k |

Ardışık sayılarla ilgili problemlerde, sayı adedi tekse **ortanca sayıyı x** almak hesapları kolaylaştırır. Örneğin ardışık üç çift sayı x − 2, x, x + 2 biçiminde yazılırsa toplamları doğrudan 3x olur.

### Terim sayısı

İlk terimi, son terimi ve artış miktarı bilinen ardışık bir dizide terim sayısı şu formülle bulunur:

**Terim sayısı = (Son terim − İlk terim) / Artış miktarı + 1**

Sondaki "+1" sık unutulur. Gerekçesi şudur: 3'ten 7'ye kadar sayılar 3, 4, 5, 6, 7'dir; aradaki fark 4 olduğu hâlde 5 terim vardır, çünkü ilk terim de sayılmalıdır. Yani fark "aralık" sayısını, +1 ise "nokta" sayısını verir.

### Ardışık sayıların toplamı

Aralarındaki fark sabit olan sayıların toplamı, terim sayısı ile ilk ve son terimin ortalamasının çarpımıdır:

**Toplam = Terim sayısı × (İlk terim + Son terim) / 2**

Gerekçe: Dizi baştan ve sondan eşleştirildiğinde (ilk + son), (ikinci + sondan ikinci), … her çiftin toplamı aynıdır. Dolayısıyla toplam, terimlerin ortalaması ile terim sayısının çarpımına eşittir.

Bu genel formülden özel toplamlar elde edilir:

- 1 + 2 + 3 + … + n = **n(n + 1)/2**
- 2 + 4 + 6 + … + 2n = **n(n + 1)** (ilk n çift sayı)
- 1 + 3 + 5 + … + (2n − 1) = **n²** (ilk n tek sayı)
- 1² + 2² + 3² + … + n² = **n(n + 1)(2n + 1)/6**
- 1³ + 2³ + … + n³ = **[n(n + 1)/2]²**

Örneğin 1'den 20'ye kadar sayıların toplamı 20 · 21 / 2 = 210'dur. İlk 10 tek sayının toplamı (1 + 3 + … + 19) 10² = 100'dür.

:::ornek Örnek 5 — Ardışık tek sayıların toplamı
17 + 19 + 21 + … + 83

toplamının sonucu kaçtır?

A) 1 650
B) 1 683
C) 1 700
D) 1 750
E) 1 800
---
**1. adım (terim sayısı):** Ardışık tek sayılarda artış 2'dir. Terim sayısı = (83 − 17)/2 + 1 = 66/2 + 1 = 33 + 1 = 34.

**2. adım (toplam):** Toplam = 34 · (17 + 83)/2 = 34 · 100/2 = 34 · 50 = 1 700.

**İkinci yol (kontrol):** 1'den 83'e kadar tek sayılar 42 tanedir ((83 − 1)/2 + 1 = 42), toplamları 42² = 1 764. 1'den 15'e kadar tek sayılar 8 tanedir, toplamları 8² = 64. Fark: 1 764 − 64 = 1 700 ✓.

**Doğru cevap: C.**
:::

:::ornek Örnek 6 — Ardışık sayılarda ortanca yöntemi
Ardışık beş tek sayının toplamı 135'tir. Bu sayıların en küçüğü kaçtır?

A) 21
B) 23
C) 25
D) 27
E) 31
---
**1. adım:** Sayıları ortancaya göre x − 4, x − 2, x, x + 2, x + 4 biçiminde yazarız.

**2. adım:** Toplam: 5x = 135 → x = 27. (Terim sayısı tek olan ardışık dizilerde ortanca terim, toplamın terim sayısına bölümüdür.)

**3. adım:** En küçük sayı x − 4 = 23'tür. Sayılar 23, 25, 27, 29, 31'dir.

**Kontrol:** 23 + 25 + 27 + 29 + 31 = 135 ✓. D seçeneği ortanca terimi, E seçeneği en büyük terimi cevap sanan öğrenciler içindir. **Doğru cevap: B.**
:::

## 8. Faktöriyel

### Tanım

1'den n'ye kadar olan pozitif tam sayıların çarpımına **n faktöriyel** denir ve **n!** ile gösterilir:

n! = 1 · 2 · 3 · … · n

Özel olarak **0! = 1** ve **1! = 1** kabul edilir. (0! = 1 tanımı, n! = n · (n − 1)! bağıntısının n = 1 için de geçerli olmasını sağlar: 1! = 1 · 0! → 0! = 1.)

İlk değerler: 2! = 2, 3! = 6, 4! = 24, 5! = 120, 6! = 720, 7! = 5 040.

### Faktöriyelli ifadelerde sadeleştirme

En önemli özellik **n! = n · (n − 1)!** bağıntısıdır. Büyük faktöriyeller, küçük olanın cinsinden açılarak sadeleştirilir:

- 10!/8! = 10 · 9 · 8!/8! = 90
- (n + 1)!/(n − 1)! = (n + 1) · n

Faktöriyel toplamada ve çıkarmada dağılmaz: 3! + 4! ≠ 7!. Bu tür ifadelerde küçük faktöriyel ortak paranteze alınır: 5! + 6! = 5!(1 + 6) = 7 · 5! = 840.

### Sondaki sıfırları sayma

Bir sayının sonundaki her sıfır, sayının bir 10 = 2 · 5 çarpanı içerdiğini gösterir. n! içinde 2 çarpanları her zaman 5 çarpanlarından fazla olduğundan, **sondaki sıfır sayısı n! içindeki 5 çarpanı sayısına eşittir.** Bunu bulmak için n art arda 5'e bölünür ve bölümler toplanır (kalanlar atılır):

Örneğin 100! için: 100/5 = 20, 20/5 = 4, 4/5 → 0. Toplam 20 + 4 = 24 sıfır.

Gerekçe: 5'in her katı en az bir 5 verir; 25'in katları ikinci bir 5, 125'in katları üçüncü bir 5 verir. Art arda bölme bu katmanları sırayla sayar.

:::ornek Örnek 7 — Faktöriyel
30! sayısının sonunda kaç tane sıfır vardır? Ayrıca (n + 1)!/(n − 1)! = 56 ise n kaçtır?

A) 6 sıfır, n = 6
B) 6 sıfır, n = 7
C) 7 sıfır, n = 7
D) 7 sıfır, n = 8
E) 8 sıfır, n = 7
---
**Birinci kısım:** 30/5 = 6, 6/5 → bölüm 1 (kalan atılır), 1/5 → 0. Toplam 6 + 1 = 7. Yani 30! sonunda 7 sıfır vardır. (25 sayısı iki tane 5 içerdiği için yalnızca 30/5 = 6 deyip bırakmak hatalıdır.)

**İkinci kısım:** (n + 1)! = (n + 1) · n · (n − 1)! olduğundan ifade (n + 1) · n'ye eşittir. n(n + 1) = 56 = 7 · 8 → n = 7.

**Kontrol:** 8!/6! = 8 · 7 = 56 ✓. **Doğru cevap: C.**
:::

## 9. İşlem Önceliği

Birden fazla işlem içeren ifadelerde işlemler şu sırayla yapılır:

1. Parantez içi (iç içe parantezlerde en içteki)
2. Üslü ve köklü ifadeler
3. Çarpma ve bölme (soldan sağa, hangisi önce geliyorsa)
4. Toplama ve çıkarma (soldan sağa)

Çarpma ile bölme arasında öncelik yoktur; soldan sağa yapılır. Örneğin 24 ÷ 4 · 2 = 6 · 2 = 12'dir (48 ÷ 4 değil, 24 ÷ 8 = 3 de değil).

En kritik ayrım şudur: **−3² ile (−3)² farklıdır.** −3² ifadesinde üs yalnızca 3'e aittir; önce 3² = 9 hesaplanır, sonra eksi işareti uygulanır: −3² = −9. (−3)² ifadesinde ise parantezin tamamının karesi alınır: (−3)² = 9.

:::ornek Örnek 8 — İşlem önceliği
−3² + (−2)³ − (−1)¹⁰ · 4 ÷ 2

işleminin sonucu kaçtır?

A) −21
B) −19
C) −15
D) −1
E) 3
---
**1. adım (üsler):** −3² = −9; (−2)³ = −8; (−1)¹⁰ = 1.

**2. adım (çarpma-bölme soldan sağa):** 1 · 4 ÷ 2 = 4 ÷ 2 = 2.

**3. adım (toplama-çıkarma):** −9 + (−8) − 2 = −17 − 2 = −19.

**Kontrol:** −3²'yi yanlışlıkla +9 alan öğrenci 9 − 8 − 2 = −1 bulur (D seçeneği). **Doğru cevap: B.**
:::

## 10. En Büyük – En Küçük Değer Problemleri ve Rakam Problemleri

### Toplamı sabit sayıların çarpımı

Toplamı sabit olan pozitif sayıların çarpımı, sayılar **birbirine en yakın** olduğunda en büyük, **birbirinden en uzak** olduğunda en küçük olur. Örneğin a + b = 12 (a, b pozitif tam sayı) ise a · b en çok 6 · 6 = 36, en az 1 · 11 = 11'dir.

Gerekçe: a + b = S sabitken a = S/2 + d, b = S/2 − d yazılırsa a · b = S²/4 − d² olur. d (sayıların ortalamadan uzaklığı) arttıkça çarpım azalır.

Sayıların **farklı** olması istenirse eşit değerler kullanılamaz; ortalamaya en yakın farklı değerler seçilir.

### Çarpımı sabit sayıların toplamı

Çarpımı sabit pozitif sayıların toplamı, sayılar birbirine en yakın olduğunda en küçük, en uzak olduğunda en büyüktür. Örneğin a · b = 36 (pozitif tam sayılar) ise a + b en az 6 + 6 = 12, en çok 1 + 36 = 37'dir.

### Toplam ve farkta en büyük–en küçük

- a + b'yi en büyük yapmak için her ikisi de en büyük seçilir.
- a − b'yi en büyük yapmak için a en büyük, b en küçük seçilir.
- Negatif sayılar söz konusuysa çarpımda işarete dikkat edilir: x ∈ {−5, …, 3} için x² en büyük değerini x = −5'te alır (25).

### Rakam problemleri

"Rakamları farklı en büyük/en küçük sayı" sorularında basamaklar **en büyük basamaktan başlanarak** doldurulur. En küçük sayı istenirken ilk basamağa 0 yazılamayacağı unutulmamalıdır. Örneğin rakamları farklı üç basamaklı en küçük sayı 102'dir; rakamları farklı üç basamaklı en büyük sayı 987'dir.

:::ornek Örnek 9 — En büyük çarpım
x, y ve z birbirinden farklı pozitif tam sayılardır.

x + y + z = 20

olduğuna göre x · y · z çarpımının en büyük değeri kaçtır?

A) 252
B) 270
C) 280
D) 294
E) 336
---
**1. adım:** Çarpımın en büyük olması için sayılar birbirine en yakın seçilmelidir. 20/3 yaklaşık 6,67'dir; sayılar 6 ve 7 civarında olmalıdır.

**2. adım:** 6, 7, 7 seçimi en yakın seçimdir ama sayılar farklı olmalıdır; bu nedenle geçersizdir (D seçeneği, 6 · 7 · 7 = 294, bu tuzaktır).

**3. adım (aday karşılaştırma):**
- 5, 7, 8 → 5 · 7 · 8 = 280
- 5, 6, 9 → 270
- 4, 7, 9 → 252
- 4, 6, 10 → 240

**4. adım:** En büyük değer 280'dir. 5 + 7 + 8 = 20 ✓. **Doğru cevap: C.**
:::

:::ornek Örnek 10 — Rakam problemi
Rakamları birbirinden farklı dört basamaklı en büyük çift sayı ile rakamları birbirinden farklı dört basamaklı en küçük tek sayının farkı kaçtır?

A) 8 753
B) 8 853
C) 8 863
D) 8 873
E) 8 975
---
**1. adım (en büyük çift sayı):** Binler basamağına 9, yüzlere 8, onlara 7 yazılır. Birler basamağı çift olmalı ve 9, 8, 7'den farklı olmalıdır: en büyük seçenek 6'dır. Sayı **9 876**'dır.

**2. adım (en küçük tek sayı):** Binler basamağına 0 yazılamaz, en küçük 1 yazılır. Yüzlere 0, onlara 2 yazılır. Birler basamağı tek olmalı ve 1'den farklı olmalıdır: en küçük seçenek 3'tür. Sayı **1 023**'tür.

**3. adım:** 9 876 − 1 023 = 8 853.

**Kontrol:** 1 023 + 8 853 = 9 876 ✓. **Doğru cevap: B.**
:::

## 11. Özet Tablo

| Kavram | Temel kural | Akılda tutulacak ayrıntı |
|---|---|---|
| Rakam | 0–9 arası 10 sembol | En soldaki basamak 0 olamaz |
| Çözümleme | ab = 10a + b | ab + ba = 11(a + b), ab − ba = 9(a − b) |
| Doğal sayı | {0, 1, 2, …} | 0 doğal sayıdır |
| Pozitif tam sayı | {1, 2, 3, …} | 0 pozitif değildir |
| Rasyonel sayı | a/b, b ≠ 0 | Devirli ondalıklar da rasyoneldir |
| İrrasyonel sayı | Sonsuz, devirsiz ondalık | √2, π |
| Tek-çift | Çarpımda bir çift çarpan yeter | 0 çifttir; bölmenin kuralı yoktur |
| İşaret | Negatifin çift kuvveti pozitif | −3² = −9, (−3)² = 9 |
| Asal sayı | 1'den büyük, iki pozitif böleni var | 1 asal değil; 2 tek çift asal |
| Asallık testi | √n'ye kadar asallara böl | 100'den küçük 25 asal var |
| Aralarında asal | Ortak böleni yalnız 1 | Ardışık sayılar aralarında asaldır |
| Terim sayısı | (son − ilk)/artış + 1 | +1'i unutmayın |
| Ardışık toplam | terim sayısı × (ilk + son)/2 | 1 + … + n = n(n + 1)/2 |
| Faktöriyel | n! = n · (n − 1)! | 0! = 1; sondaki sıfır = 5 çarpanı sayısı |
| Ekstremum | Toplam sabitse çarpım, sayılar yakınken en büyük | "Farklı" koşuluna dikkat |

:::akilda Akılda kalsın
**Önce küme, sonra işlem.** Bilinmeyenin rakam mı, doğal sayı mı, tam sayı mı olduğunu belirlemeden çözüme başlamayın. **1 asal değil, 0 çift, 2 tek çift asal.** Ardışık sayılarda **ortanca x** yöntemi ve **+1'li terim sayısı** formülü, toplamda ise "ortalama × terim sayısı" fikri soruların büyük bölümünü çözer. Tek-çift ve işaret sorularında kuralı hatırlamadığınızda **küçük sayılarla deneyin**.
:::

## 12. Sınava Hazırlık: Soru Tipleri ve Çözüm Stratejileri

### En sık karşılaşılan soru tipleri

1. **"Kesinlikle doğrudur / kesinlikle tektir" soruları:** Verilen koşullardan bilinmeyenlerin özelliklerini (tek-çift, işaret) belirleyin; seçenekleri tek tek değerlendirin. Bir seçeneği elemek için tek karşı örnek yeterlidir.
2. **Sayı kümesi tanımı soruları:** "Aşağıdakilerden hangisi rasyonel değildir?" gibi. Kökün içindeki sayı tam kare mi, ondalık açılım devirli mi, kontrol edin.
3. **Asal sayı denklemleri:** Tek-çift analiziyle bilinmeyenlerden birinin 2 olup olmadığını araştırın.
4. **Ardışık sayı toplamları:** Terim sayısını doğru bulmak kritik adımdır. Sonucu ikinci bir yöntemle (ör. tek sayılar için n² formülü) kontrol edin.
5. **Çözümleme soruları:** ab + ba ve ab − ba özdeşliklerini doğrudan kullanın; rakam kısıtlarını (0–9, ilk basamak 0 olamaz) unutmayın.
6. **En büyük–en küçük soruları:** Sayıları ortalamaya yaklaştırın ya da uzaklaştırın; "farklı" koşulu ve küme kısıtı sonucun değişmesine yol açar.
7. **Faktöriyel soruları:** Büyük faktöriyeli küçüğünün cinsinden açın; sondaki sıfırlar için art arda 5'e bölün.

### Zaman kazandıran stratejiler

- **Seçeneklerden yararlanma:** Özellikle tek-çift ve işaret sorularında seçenekleri tek tek denemek, cebirsel genellemeden çoğu zaman daha hızlıdır.
- **Sağlama yapma:** Bulduğunuz değeri soru koşuluna geri yerleştirin. Bu, işlem hatalarını yakalamanın en ucuz yoludur.
- **Tuzak seçenekleri tanıma:** Sınav sorularında çoğu zaman "ortanca terim yerine en küçük terim", "+1 unutulmuş terim sayısı", "−3² yerine (−3)²" gibi tipik hataların sonuçları seçeneklerde yer alır. Bulduğunuz sonuç bir seçenekte var diye doğru olduğunu varsaymayın; işlemi gözden geçirin.

### Çalışma önerisi

- 100'den küçük asal sayıları ve 1'den 20'ye kadar sayıların karelerini ezberleyin; bunlar bütün sayı konularında hız kazandırır.
- Tek-çift ve işaret tablolarını 2k ve 2k + 1 gösterimiyle kendiniz yeniden üretin; ezber yerine gerekçe kalıcıdır.
- Bu uygulamadaki hap bilgi kartlarıyla formülleri (n(n + 1)/2, n², terim sayısı) aralıklı tekrar yapın; ardından konu testlerinde süre tutarak çözün.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın sayılar ve cebir öğrenme alanındaki ilgili kazanımları ile ÖSYM'nin TYT ve KPSS Temel Matematik kapsamı esas alınarak, yerleşik matematik bilgisi doğrultusunda özgün olarak hazırlanmıştır. Doğal sayılar kümesinin 0'dan başladığı kabulü MEB programındaki tanıma dayanır; bazı yabancı kaynaklarda doğal sayılar 1'den başlatılabilir. Örnek sorular özgündür ve sonuçları iki farklı yolla kontrol edilmiştir.
:::
