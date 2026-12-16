:::bilgi Bu konuda neler öğreneceksiniz?
- Çarpan (bölen) ve kat kavramları; bir sayının bütün pozitif çarpanlarını eksiksiz bulma
- Asal sayılar ve asal çarpanlara ayırma (bölen listesi ve çarpan ağacı); sonucu üslü ifadelerle yazma
- En büyük ortak bölen (EBOB) ve en küçük ortak kat (EKOK): listeleme ve asal çarpan yöntemleri
- Aralarında asal sayılar ve EBOB · EKOK = a · b ilişkisi
- LGS'de en çok sorulan EBOB-EKOK günlük yaşam problemleri: kumaş, fayans, ağaç dikme, otobüs, ilaç, gruplama ve kalan problemleri
- Hangi problemde EBOB, hangisinde EKOK kullanılacağını hızla ayırt etme
:::

Bu ünite, 8. sınıf matematiğinin ilk ünitesidir ve LGS'de her yıl doğrudan ya da başka konuların içine gizlenmiş biçimde karşınıza çıkar. Kesir sadeleştirme, kareköklü ifadeyi a√b biçimine getirme ve üslü ifadelerde tabanları eşitleme gibi pek çok işlem, bir sayıyı asal çarpanlarına ayırabilmeye dayanır. Bu yüzden bu konuyu sağlam öğrenmek, sonraki ünitelerin de anahtarıdır.

## 1. Çarpan ve Kat Kavramları

a ve b pozitif tam sayılar olsun. **a sayısı b'yi kalansız bölüyorsa** a'ya b'nin **çarpanı** (böleni), b'ye de a'nın **katı** denir. Örneğin 24 ÷ 6 = 4 kalansız olduğu için 6, 24'ün bir çarpanıdır; 24 de 6'nın bir katıdır.

Bu iki kavram aynı ilişkiye iki ayrı yönden bakmaktır:

| İfade | Anlamı |
|---|---|
| 6, 24'ün çarpanıdır | 24 ÷ 6 kalansızdır |
| 24, 6'nın katıdır | 24 = 6 · k biçiminde yazılır (k = 4) |
| 1 her sayının çarpanıdır | n = 1 · n |
| Her sayı kendisinin hem çarpanı hem katıdır | n = n · 1 |

Bir sayının **çarpanları sınırlıdır**, **katları ise sonsuz çoktur**. 12'nin çarpanları 1, 2, 3, 4, 6, 12'dir (6 tane); katları ise 12, 24, 36, 48, ... diye sonsuza kadar sürer.

### Çarpanları eksiksiz bulma: eşleme yöntemi

Bir sayının bütün çarpanlarını kaçırmadan bulmanın en güvenli yolu, çarpımı o sayıyı veren **çarpan eşlerini** 1'den başlayarak yazmaktır. Eşler birbirine yaklaştığında liste biter.

36 için: 1 · 36, 2 · 18, 3 · 12, 4 · 9, 6 · 6. Çarpanlar: 1, 2, 3, 4, 6, 9, 12, 18, 36 (9 tane).

40 için: 1 · 40, 2 · 20, 4 · 10, 5 · 8. Çarpanlar: 1, 2, 4, 5, 8, 10, 20, 40 (8 tane).

36'da 6 kendisiyle eşlendiği için bir kez sayılır ve çarpan sayısı **tek** çıkar. Bu durum yalnız **tam kare** sayılarda (1, 4, 9, 16, 25, 36, 49, ...) görülür. Tam kare olmayan sayıların çarpanları hep ikişer ikişer eşlendiğinden çarpan sayıları **çifttir**.

:::ornek Örnek 1 — Çarpanları eşleme
Bir okul bahçesinde 48 öğrenci, her sırada eşit sayıda öğrenci olacak biçimde sıralara dizilecektir. Her sırada en az 2, en çok 20 öğrenci bulunacağına göre öğrenciler kaç farklı biçimde dizilebilir?

A) 5
B) 6
C) 7
D) 8
E) 10
---
Her sıradaki öğrenci sayısı 48'in bir çarpanı olmalıdır. Eşleme: 1 · 48, 2 · 24, 3 · 16, 4 · 12, 6 · 8. Çarpanlar: 1, 2, 3, 4, 6, 8, 12, 16, 24, 48.

2 ile 20 arasında olanlar: 2, 3, 4, 6, 8, 12, 16 → **7 farklı dizilim.** 1 ve 24 ile 48 koşulu sağlamaz. Bütün çarpanları (10 tane) sayan öğrenci E'yi işaretler. **Doğru cevap: C.**
:::

**Sınav ipucu:** "Eşit gruplara ayırma", "sıralara dizme", "paketleme" ifadeleri gördüğünüzde aslında sizden bir sayının çarpanları isteniyordur; koşulları (en az, en çok) listeye en sonda uygulayın.

## 2. Asal Sayılar ve Asal Çarpanlara Ayırma

**1'den büyük olup yalnız 1'e ve kendisine bölünen doğal sayılara asal sayı denir.** 50'ye kadar olan asal sayılar şunlardır:

2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47

Asal olmayan ve 1'den büyük sayılara **bileşik sayı** denir (4, 6, 8, 9, 10, ...).

- **1 asal sayı değildir;** yalnız bir pozitif böleni vardır.
- **2, tek çift asal sayıdır;** 2'den büyük her çift sayı 2'ye bölündüğü için bileşiktir.
- Bir sayının asal olup olmadığını anlamak için, sayının karekökünden küçük ya da eşit asal sayılara bölünüp bölünmediğine bakmak yeterlidir. 97 için √97 ≈ 9,8 olduğundan 2, 3, 5, 7'ye bakılır; hiçbirine bölünmediği için 97 asaldır.

:::dikkat Asal gibi görünen bileşik sayılar
51 = 3 · 17, 57 = 3 · 19, 87 = 3 · 29, 91 = 7 · 13, 119 = 7 · 17 sayıları tek ve "garip" göründükleri için asal sanılır. Rakamlar toplamı 3'ün katıysa sayı 3'e bölünür; 7, 11 ve 13 ile bölünebilmeyi de mutlaka deneyin. LGS'de "aşağıdakilerden hangisi asaldır?" sorularında çeldiriciler genellikle bu sayılardan seçilir.
:::

### Asal çarpanlara ayırma

Bir sayıyı, yalnız asal sayıların çarpımı olarak yazmaya **asal çarpanlara ayırma** denir. Bu yazılış, çarpanların sırası dışında **her sayı için tektir.** İki yöntem kullanılır:

**Bölen listesi yöntemi:** Sayı, bölünebildiği en küçük asal sayıya art arda bölünür; sol sütunda 1 elde edilince durulur. 360 için:

| Sol sütun | Asal bölen |
|---|---|
| 360 | 2 |
| 180 | 2 |
| 90 | 2 |
| 45 | 3 |
| 15 | 3 |
| 5 | 5 |
| 1 | |

Sağ sütundaki bölenlerin çarpımı sayıyı verir: **360 = 2³ · 3² · 5.**

**Çarpan ağacı yöntemi:** Sayı herhangi iki çarpana ayrılır (360 = 36 · 10), bileşik olan dallar asal sayılara ulaşana kadar ayrılmaya devam eder (36 = 4 · 9 = 2 · 2 · 3 · 3; 10 = 2 · 5). Hangi ayrışmayla başlarsanız başlayın sonuç aynıdır.

Bir sayının **asal çarpanları**, ayrıştırmada görünen farklı asal sayılardır. 360'ın asal çarpanları 2, 3 ve 5'tir; üsler asal çarpan sayısını değiştirmez.

:::ornek Örnek 2 — Asal çarpanlara ayrılmış biçim
504 = 2ᵃ · 3ᵇ · 7ᶜ olduğuna göre a + b + c toplamı kaçtır?

A) 4
B) 5
C) 6
D) 7
E) 8
---
504 ÷ 2 = 252, 252 ÷ 2 = 126, 126 ÷ 2 = 63, 63 ÷ 3 = 21, 21 ÷ 3 = 7, 7 ÷ 7 = 1.

Bölenler: 2, 2, 2, 3, 3, 7 → 504 = 2³ · 3² · 7¹. a = 3, b = 2, c = 1 ve a + b + c = 6.

c'yi yazılmadığı için 0 sanan öğrenci 5 bulur (B). Tabanı yazılı olup üssü yazılmayan sayının üssü 1'dir. **Doğru cevap: C.**
:::

### Asal çarpanlardan çarpanlara

Bir sayının çarpanları, asal çarpanlarının **üsleri aşılmadan** oluşturulan çarpımlardır. 72 = 2³ · 3² ise 72'nin her çarpanı 2ˣ · 3ʸ biçimindedir ve x ∈ {0, 1, 2, 3}, y ∈ {0, 1, 2} olur. Bu yüzden 2 · 3³ = 54, 72'nin çarpanı olamaz (3'ün üssü 2'yi aşar).

Bu fikirden kısa bir sayma yolu çıkar: x için 4, y için 3 seçenek vardır; 72'nin pozitif çarpan sayısı 4 · 3 = 12'dir. Genel olarak **n = aᵖ · bᵠ ise pozitif çarpan sayısı (p + 1) · (q + 1)'dir.** Bu kısayol programda ayrı bir kazanım olarak geçmez ama listeleme sonucunuzu kontrol etmek için çok kullanışlıdır.

:::ornek Örnek 3 — Çarpan olma (öncüllü)
A = 2⁴ · 3 · 5² sayısı veriliyor. Aşağıdakilerden hangileri A'nın bir çarpanıdır?

I. 2³ · 5²
II. 2 · 3²
III. 2⁴ · 3 · 5

A) Yalnız I
B) Yalnız II
C) I ve III
D) II ve III
E) I, II ve III
---
Bir sayının A'nın çarpanı olması için her asalın üssü A'daki üssü aşmamalıdır. A'da 2'nin üssü 4, 3'ün üssü 1, 5'in üssü 2'dir.

- I: 2³ (3 ≤ 4), 5² (2 ≤ 2) → çarpandır.
- II: 3² (2 > 1) → çarpan **değildir.**
- III: 2⁴, 3¹, 5¹ → hepsi sınırın içinde, çarpandır.

**Doğru cevap: C.**
:::

**Sınav ipucu:** LGS'de sayılar çoğu zaman doğrudan değil, üslü çarpım biçiminde verilir. Hesap makinesi gibi çarpmaya kalkmayın; üsleri karşılaştırarak çarpan, EBOB ve EKOK sorularını birkaç saniyede çözebilirsiniz.

## 3. En Büyük Ortak Bölen (EBOB)

İki ya da daha fazla sayının **ortak bölenlerinin en büyüğüne** bu sayıların **en büyük ortak böleni (EBOB)** denir.

### Listeleme yöntemi

24'ün bölenleri: 1, 2, 3, 4, 6, 8, 12, 24
36'nın bölenleri: 1, 2, 3, 4, 6, 9, 12, 18, 36
Ortak bölenler: 1, 2, 3, 4, 6, 12 → **EBOB(24, 36) = 12.**

Dikkat ederseniz bütün ortak bölenler 12'nin bölenleridir. Bu her zaman böyledir: **ortak bölenler, EBOB'un bölenleridir.**

### Asal çarpan yöntemi

Sayılar asal çarpanlarına ayrılır; **ortak asal çarpanların en küçük üslüleri** çarpılır.

24 = 2³ · 3 ve 36 = 2² · 3² → ortak asallar 2 ve 3; en küçük üsler 2² ve 3¹ → EBOB = 4 · 3 = 12.

### Ortak bölen listesi yöntemi

Sayılar yan yana yazılır ve **hepsini birden bölen** asal sayılarla bölünür; hepsini bölen asal kalmayınca durulur. Bölenlerin çarpımı EBOB'u verir.

| 24 | 36 | Ortak bölen |
|---|---|---|
| 24 | 36 | 2 |
| 12 | 18 | 2 |
| 6 | 9 | 3 |
| 2 | 3 | (ortak bölen yok) |

EBOB = 2 · 2 · 3 = 12. Son satırda kalan 2 ve 3 aralarında asaldır.

### EBOB'un özellikleri

- EBOB, sayıların en küçüğünden büyük olamaz.
- Bir sayı diğerini bölüyorsa EBOB küçük olan sayıdır: EBOB(9, 27) = 9.
- Sayılar EBOB'a bölündüğünde elde edilen bölümler aralarında asaldır (24 ÷ 12 = 2, 36 ÷ 12 = 3).
- **Kesir sadeleştirme:** Pay ve paydayı EBOB'a bölmek kesri tek adımda en sade hâle getirir: 84/126 için EBOB = 42 → 2/3.

:::ornek Örnek 4 — Ortak bölen sayısı
Nesrin'in elinde 90 adet kırmızı ve 120 adet beyaz gül vardır. Nesrin güllerin tamamını kullanarak, her birinde eşit sayıda kırmızı ve eşit sayıda beyaz gül bulunan buketler hazırlayacaktır. Buket sayısı 1'den büyük olduğuna göre Nesrin kaç farklı sayıda buket hazırlayabilir?

A) 6
B) 7
C) 8
D) 12
E) 30
---
Buket sayısı hem 90'ı hem 120'yi bölmelidir; yani ortak bölendir. Ortak bölenler EBOB'un bölenleridir.

90 = 2 · 3² · 5, 120 = 2³ · 3 · 5 → EBOB = 2 · 3 · 5 = 30.

30'un bölenleri: 1, 2, 3, 5, 6, 10, 15, 30 (8 tane). Buket sayısı 1'den büyük olacağından 1 çıkarılır: **7 farklı sayı.**

8 seçeneği "1'den büyük" koşulunu atlayan öğrencinin cevabıdır; 30 ise yalnız en fazla buket sayısıdır. **Doğru cevap: B.**
:::

**Sınav ipucu:** Soruda "en fazla kaç" yerine "kaç farklı" ifadesi varsa EBOB'u bulmakla iş bitmez; EBOB'un bütün bölenlerini sayıp ek koşulları uygulamanız gerekir.

## 4. En Küçük Ortak Kat (EKOK)

İki ya da daha fazla sayının **ortak katlarının en küçüğüne** (sıfır hariç) **en küçük ortak kat (EKOK)** denir.

### Listeleme yöntemi

12'nin katları: 12, 24, 36, 48, 60, 72, ...
18'in katları: 18, 36, 54, 72, ...
Ortak katlar: 36, 72, 108, ... → **EKOK(12, 18) = 36.**

Bütün ortak katlar EKOK'un katlarıdır: **ortak katlar = EKOK, 2 · EKOK, 3 · EKOK, ...**

### Asal çarpan yöntemi

**Ortak olan ve olmayan bütün asal çarpanların en büyük üslüleri** çarpılır.

12 = 2² · 3, 18 = 2 · 3² → EKOK = 2² · 3² = 36.

### Bölen listesi yöntemi (birlikte bölme)

Sayılar yan yana yazılır ve **en az birini bölen** asal sayılarla bölünür; bölünemeyen sayı aynen aşağı indirilir. Bütün sayılar 1 olunca durulur; bölenlerin çarpımı EKOK'tur.

| 12 | 18 | Bölen |
|---|---|---|
| 12 | 18 | 2 |
| 6 | 9 | 2 |
| 3 | 9 | 3 |
| 1 | 3 | 3 |
| 1 | 1 | |

EKOK = 2 · 2 · 3 · 3 = 36. Aynı tabloda **iki sayıyı birlikte bölen** satırların bölenleri (2 ve 3) çarpılırsa EBOB = 6 bulunur; böylece tek tabloyla ikisi birden elde edilir.

### EKOK'un özellikleri

- EKOK, sayıların en büyüğünden küçük olamaz.
- Bir sayı diğerini bölüyorsa EKOK büyük olan sayıdır: EKOK(9, 27) = 27.
- EKOK her zaman sayıların çarpımına eşit değildir; yalnız sayılar aralarında asalsa çarpıma eşittir.

:::dikkat EBOB'da küçük, EKOK'ta büyük üs
En sık yapılan hata, üsleri ters seçmektir. Hatırlatıcı: EBOB "ortak bölen" olduğu için her iki sayıya da sığmalıdır, bu yüzden **küçük üs** alınır ve **yalnız ortak** asallar yazılır. EKOK "ortak kat" olduğu için iki sayıyı da içinde barındırmalıdır, bu yüzden **büyük üs** alınır ve **bütün** asallar yazılır. Sonucunuzu kontrol etmek için EBOB'un iki sayıyı da böldüğünü, EKOK'un da iki sayıya bölündüğünü sınayın.
:::

:::ornek Örnek 5 — Üslü biçimde EBOB ve EKOK
A = 2³ · 3² · 5 ve B = 2² · 3³ · 7 olduğuna göre EKOK(A, B) / EBOB(A, B) oranı kaçtır?

A) 35
B) 70
C) 105
D) 210
E) 315
---
**EBOB:** Ortak asallar 2 ve 3'tür; küçük üsler alınır → 2² · 3².

**EKOK:** Bütün asallar (2, 3, 5, 7) büyük üsleriyle alınır → 2³ · 3³ · 5 · 7.

**Oran:** (2³ · 3³ · 5 · 7) / (2² · 3²) = 2¹ · 3¹ · 5 · 7 = **210.**

Sayıları hiç hesaplamadan üslerden sonuca ulaştık. EBOB'da büyük üsleri alan öğrenci 2³ · 3³ bulur ve oranı 35 hesaplar (A); 2'yi sadeleştirmede unutan öğrenci 105'e (C) ulaşır. **Doğru cevap: D.**
:::

**Sınav ipucu:** Üslü biçimde verilen sayılarda EKOK ÷ EBOB, EBOB · EKOK gibi bileşik sorular, sayıları hiç hesaplamadan üsler üzerinden çözülür. Önce üsleri sadeleştirin, en sonda çarpın.

## 5. Aralarında Asal Sayılar ve EBOB · EKOK İlişkisi

**1'den başka ortak pozitif böleni olmayan iki sayıya aralarında asal sayılar denir.** Başka bir deyişle EBOB'ları 1'dir.

- 8 ve 15: 8 = 2³, 15 = 3 · 5 → ortak asal yok → aralarında asal.
- 14 ve 21: ikisi de 7'ye bölünür → aralarında asal değil.

Önemli sonuçlar:

- **Ardışık iki pozitif tam sayı** her zaman aralarında asaldır (20 ve 21, 99 ve 100).
- **1** her pozitif tam sayıyla aralarında asaldır.
- **Farklı iki asal sayı** aralarında asaldır.
- **İki çift sayı** hiçbir zaman aralarında asal olamaz (ikisi de 2'ye bölünür).
- Aralarında asal sayıların kendilerinin asal olması gerekmez: 8 ve 9 bunun en bilinen örneğidir.

:::dikkat "Aralarında asal" ile "asal" farklıdır
"Aralarında asal" iki sayı arasındaki bir **ilişkiyi**, "asal" ise tek bir sayının **özelliğini** anlatır. 25 ve 36 asal değildir ama aralarında asaldır. 3 ve 3 asaldır ama aralarında asal değildir (EBOB = 3). Seçeneklerde "aralarında asal sayılardan biri mutlaka asaldır" gibi bir ifade görürseniz karşı örnek arayın: 8 ve 9.
:::

### EBOB · EKOK = a · b

İki pozitif tam sayı için şu eşitlik **her zaman** doğrudur:

**a · b = EBOB(a, b) · EKOK(a, b)**

Örnek: 12 · 18 = 216; EBOB = 6, EKOK = 36 → 6 · 36 = 216. ✓

Nedeni: EBOB ortak asal çarpanları birer kez (küçük üsle), EKOK ise bütün asal çarpanları büyük üsle içerir; ikisinin çarpımında her asal, iki sayıdaki üslerinin toplamı kadar bulunur.

Aralarında asal sayılarda EBOB = 1 olduğundan **EKOK = a · b** olur. Bu eşitlik **üç sayı için geçerli değildir**: EBOB(2, 4, 6) · EKOK(2, 4, 6) = 2 · 12 = 24, oysa 2 · 4 · 6 = 48.

:::ornek Örnek 6 — EBOB ve EKOK'tan sayıları bulma
a ve b birer pozitif tam sayıdır. EBOB(a, b) = 4 ve EKOK(a, b) = 48 olduğuna göre a + b toplamının alabileceği en küçük değer kaçtır?

A) 28
B) 32
C) 44
D) 52
E) 64
---
a = 4x ve b = 4y yazalım. a ile b'nin EBOB'u 4 olduğuna göre x ile y aralarında asal olmalıdır. EKOK = 4 · x · y = 48 → x · y = 12.

Çarpımı 12 olan aralarında asal çiftler: (1, 12) ve (3, 4). (2, 6) olamaz; EBOB(2, 6) = 2 olur ve EBOB(a, b) 8'e çıkar.

- (1, 12) → a = 4, b = 48 → toplam 52
- (3, 4) → a = 12, b = 16 → toplam 28

En küçük toplam **28.** (2, 6) çiftinden gelen 8 + 24 = 32 en güçlü çeldiricidir. **Doğru cevap: A.**
:::

**Sınav ipucu:** EBOB'u verilen iki sayıyı her zaman "EBOB · aralarında asal sayı" biçiminde yazın. Bu yazılış, hem EKOK sorularını hem toplam/fark sorularını tek satırda çözdürür.

## 6. EBOB Problemleri: Bölmek, Paylaştırmak, Kaplamak

EBOB problemlerinin ortak noktası, **büyük bir bütünün (veya birkaç bütünün) artmadan, eşit ve olabildiğince büyük parçalara bölünmesidir.** Soruda şu ifadeler EBOB'u işaret eder: "eşit uzunlukta en uzun parçalar", "en büyük kare fayans", "en fazla kişiye eşit paylaştırma", "en az sayıda bidon/parça", "eşit aralıklarla en az ağaç".

| Problem türü | Ne aranır? | Nasıl çözülür? |
|---|---|---|
| Kumaş, tel, ip kesme | En uzun parça, en az parça | Parça = EBOB; parça sayısı = toplam ÷ EBOB |
| Kesim sayısı | Kaç kesim yapılır? | Her parça için (parça sayısı − 1) |
| Kare fayansla kaplama | En büyük fayans, en az fayans | Kenar = EBOB; sayı = (a ÷ EBOB) · (b ÷ EBOB) |
| Dikdörtgen çevresine ağaç | En az ağaç | Aralık = EBOB; ağaç = çevre ÷ aralık |
| Eşit paylaştırma | En fazla kişi | Kişi sayısı = EBOB (artan varsa önce çıkar) |
| Sıvıları bidonlara doldurma | En az bidon | Bidon = EBOB; sayı = toplam ÷ EBOB |

Neden EBOB? Parçanın uzunluğu bütünü bölmek zorunda olduğu için ortak bölen; "en büyük" istendiği için en büyük ortak bölendir. Parça büyüdükçe parça sayısı azaldığından "en az parça" da EBOB ile bulunur.

:::ornek Örnek 7 — Ağaç dikme (açık ve kapalı çizgi)
Bir belediye, 60 m uzunluğundaki düz bir yolun bir kenarına ve kenar uzunlukları 48 m ile 72 m olan dikdörtgen biçimindeki bir parkın çevresine fidan dikecektir. Hem yolda hem parkta fidanlar arası uzaklık aynı ve olabildiğince büyük bir doğal sayı olacaktır. Yolun iki ucuna ve parkın köşelerine de fidan dikileceğine göre toplam kaç fidan gerekir?

A) 24
B) 25
C) 26
D) 27
E) 28
---
**Aralık:** 60, 48 ve 72'yi bölmeli ve en büyük olmalıdır. 60 = 2² · 3 · 5, 48 = 2⁴ · 3, 72 = 2³ · 3² → EBOB = 2² · 3 = 12 m.

**Yol (açık çizgi):** 60 ÷ 12 = 5 aralık. İki uca da fidan dikildiği için fidan sayısı = aralık + 1 = 6.

**Park (kapalı çizgi):** Çevre = 2 · (48 + 72) = 240 m; 240 ÷ 12 = 20 aralık. Kapalı çizgide başlangıç ve bitiş noktası aynı olduğundan fidan sayısı = aralık sayısı = 20 (köşeler bu 20 fidanın içindedir).

**Toplam:** 6 + 20 = **26.**

Yolda da "fidan = aralık" kuralını kullanan öğrenci 5 + 20 = 25 (B), parkta da "+1" ekleyen öğrenci 6 + 21 = 27 (D) bulur. **Doğru cevap: C.**
:::

:::ornek Örnek 8 — Artanlı paylaştırma
Bir öğretmen 100 kalemi ve 75 defteri, en fazla sayıda öğrenciye eşit olarak dağıtmak istiyor. Dağıtım sonunda 4 kalem ve 3 defter artıyor. Buna göre her öğrenci toplam kaç ürün almıştır?

A) 7
B) 8
C) 12
D) 14
E) 24
---
Dağıtılan kalem: 100 − 4 = 96; dağıtılan defter: 75 − 3 = 72. Öğrenci sayısı en fazla olacağından EBOB(96, 72) alınır.

96 = 2⁵ · 3, 72 = 2³ · 3² → EBOB = 2³ · 3 = 24 öğrenci. (Artanlar 24'ten küçük olduğu için tutarlıdır.)

Her öğrenci 96 ÷ 24 = 4 kalem ve 72 ÷ 24 = 3 defter alır; toplam **7 ürün.** 24 seçeneği öğrenci sayısıdır, sorulan ürün sayısı değildir. **Doğru cevap: A.**
:::

**Sınav ipucu:** Artan varsa önce artanları toplamdan çıkarın, sonra EBOB alın; bulduğunuz öğrenci (grup) sayısının artandan büyük olduğunu kontrol edin. Sorunun son cümlesinde neyin sorulduğunu (parça mı, kesim mi, kişi mi, kişi başına ürün mü) mutlaka iki kez okuyun.

## 7. EKOK Problemleri: Birleştirmek ve Yeniden Buluşmak

EKOK problemlerinin ortak noktası, **küçük parçaları ya da tekrar eden olayları birleştirerek ilk ortak noktayı bulmaktır.** Soruda şu ifadeler EKOK'u işaret eder: "ilk kez birlikte", "yeniden aynı anda", "en az kaç tane kullanarak kare/küp oluşturma", "her gruplamada aynı sayıda artıyor".

### Periyodik olaylar

Otobüs seferleri, yanıp sönen lambalar, ilaç saatleri, nöbet günleri gibi düzenli aralıklarla tekrar eden olaylar EKOK aralıklarla yeniden çakışır. Gün sorularında haftanın 7 günde bir tekrar ettiğini unutmayın.

:::ornek Örnek 9 — Gün hesabı
Bir hastanede Ayşe Hemşire 4 günde bir, Burak Hemşire 6 günde bir gece nöbeti tutmaktadır. İkisi birlikte salı günü nöbet tuttuğuna göre bundan sonra ikinci kez birlikte hangi gün nöbet tutarlar?

A) Pazartesi
B) Salı
C) Çarşamba
D) Perşembe
E) Cuma
---
Birlikte nöbet aralığı EKOK(4, 6) = 12 gün. İkinci kez birlikte nöbet 2 · 12 = 24 gün sonradır.

24 = 3 · 7 + 3 olduğundan, salıdan 3 gün sonraki gün bulunur: çarşamba, perşembe, **cuma.**

İlk buluşmayı (12 gün = 7 + 5 → pazar) soran soruyla karıştırmayın; "ikinci kez" ifadesi 24 günü gerektirir. 24'ü 7'ye bölmeden 24 gün saymaya çalışmak hata yaptırır. **Doğru cevap: E.**
:::

### Parçalardan kare ve küp oluşturma

Kenarları a ve b olan dikdörtgen parçalarla en küçük kare: kare kenarı EKOK(a, b); parça sayısı (EKOK ÷ a) · (EKOK ÷ b). Kutularla küp oluştururken üç boyut için aynı düşünce kullanılır ve üç bölüm çarpılır.

:::ornek Örnek 10 — Kutulardan küp
Boyutları 3 cm, 4 cm ve 6 cm olan özdeş tuğlalar aynı yönde dizilerek içi dolu bir küp oluşturulacaktır. En az kaç tuğla gerekir?

A) 8
B) 12
C) 16
D) 18
E) 24
---
Küpün kenarı 3, 4 ve 6'nın en küçük ortak katıdır: EKOK(3, 4, 6) = 12 cm.

Her doğrultudaki tuğla sayısı: 12 ÷ 3 = 4, 12 ÷ 4 = 3, 12 ÷ 6 = 2. Toplam: 4 · 3 · 2 = **24 tuğla.**

Hacimle kontrol: küp hacmi 12³ = 1 728 cm³, tuğla hacmi 3 · 4 · 6 = 72 cm³, 1 728 ÷ 72 = 24. Bölümleri toplayan öğrenci 9 bulur; EKOK yerine 3 · 4 · 6 = 72 cm'lik küp alan çok büyük bir sayı bulur. **Doğru cevap: E.**
:::

### Gruplama ve kalan problemleri

LGS'nin en sevdiği EKOK sorularından biri "bir sayı 4'erli, 6'şarlı sayılınca ..." biçimindedir. Üç durum vardır:

| Durum | Örnek | Çözüm |
|---|---|---|
| Hepsinde aynı sayı artıyor | 4'erli ve 6'şarlı sayınca 1 artıyor | n = EKOK · k + 1 |
| Hepsinde aynı sayı eksik | 4'erli sayınca 3, 6'şarlı sayınca 5 artıyor (hep 1 eksik) | n = EKOK · k − 1 |
| Bölen ile kalan farkı aynı | 5'erli sayınca 3, 6'şarlı sayınca 4 artıyor (fark 2) | n + 2 = EKOK · k |

:::ornek Örnek 11 — Kalan problemi
Bir çiftçinin yumurtaları 6'şarlı kolilere konduğunda 5, 8'erli kolilere konduğunda 7, 10'arlı kolilere konduğunda 9 yumurta artmaktadır. Yumurta sayısı 200'den az olduğuna göre en fazla kaçtır?

A) 119
B) 120
C) 121
D) 179
E) 239
---
Her durumda artan sayı, koli büyüklüğünden 1 eksiktir. Yumurta sayısına 1 eklenirse 6'ya, 8'e ve 10'a tam bölünür.

EKOK(6, 8, 10) = 2³ · 3 · 5 = 120. Yumurta sayısı 120k − 1: 119, 239, ... 200'den az olan en büyük değer **119.**

Sağlama: 119 = 6 · 19 + 5 = 8 · 14 + 7 = 10 · 11 + 9. 121 seçeneği 1 eklemek yerine çıkaran öğrencinin cevabıdır; 239 ise sınırı aşar. **Doğru cevap: A.**
:::

:::dikkat Çarpmak EKOK değildir
6 ve 8 için EKOK 24'tür, 6 · 8 = 48 değildir. Sayıların çarpımı yalnız sayılar aralarında asalsa EKOK'a eşittir. "Otobüsler 6 ve 8 dakikada bir kalkıyor" sorusunda 48 dakika sonrasını işaretlemek, bulmanız gereken ilk buluşmayı atlamak demektir; 48 ancak ikinci buluşmadır.
:::

**Sınav ipucu:** "İlk kez", "en erken", "en az" ifadeleri EKOK'un kendisini; "ikinci kez", "üçüncü kez" ifadeleri EKOK'un katlarını ister. Gün ve saat sorularında sonucu takvim döngüsüne (7 gün, 24 saat, 60 dakika) çevirmeyi unutmayın.

## 8. EBOB mu, EKOK mu? Karar Vermek

LGS soruları uzun metinlerle verilir ve hangi işlemin kullanılacağı açıkça yazılmaz. Karar vermek için şu soruyu kendinize sorun: **"Elimdeki büyük bir şeyi mi parçalıyorum, yoksa küçük şeyleri mi birleştiriyorum?"**

| Soru cümlesindeki ipucu | İşlem |
|---|---|
| Kesmek, bölmek, ayırmak, paylaştırmak, kaplamak | EBOB |
| "En büyük", "en uzun", "en fazla kişi", "en az parça" | EBOB |
| Birleştirmek, dizmek, kare/küp oluşturmak | EKOK |
| "İlk kez birlikte", "yeniden aynı anda", "her seferinde aynı kalan" | EKOK |
| "Kaç farklı" sayıda grup/parça | EBOB'un bölen sayısı |

:::ornek Örnek 12 — İki aşamalı problem
Bir kırtasiye, 12'li paketlerdeki kalemleri ve 20'li paketlerdeki silgileri paketleri açmadan, eşit sayıda kalem ve silgi olacak biçimde en az sayıda satın alacaktır. Ardından aldığı kalem ve silgileri, her birinde eşit sayıda kalem ve eşit sayıda silgi olan en fazla sayıda hediye kutusuna yerleştirecektir. Her kutuda kaç ürün bulunur?

A) 2
B) 4
C) 6
D) 8
E) 10
---
**1. aşama (birleştirme → EKOK):** Kalem ve silgi sayısı eşit ve en az olacak: EKOK(12, 20) = 60. Kırtasiye 60 kalem (5 paket) ve 60 silgi (3 paket) alır.

**2. aşama (paylaştırma → EBOB):** 60 kalem ve 60 silgi en fazla kutuya eşit dağıtılacak: EBOB(60, 60) = 60 kutu. Her kutuda 1 kalem ve 1 silgi, yani **2 ürün** vardır.

Bu soru, iki aşamanın farklı işlem istediğini gösterir. İkinci aşamada da EKOK kullanan ya da 12 ile 20'nin EBOB'unu (4) doğrudan kutu içeriği sanan öğrenci B'yi seçer. **Doğru cevap: A.**
:::

**Sınav ipucu:** Çok aşamalı sorularda her aşamayı ayrı yazın ve aşama başına "parçalama mı, birleştirme mi?" kararını yeniden verin. Bir aşamanın sonucu, sonraki aşamanın verisidir.

## 9. Özet Tablo

| Kavram | Tanım ve kural | Örnek |
|---|---|---|
| Çarpan (bölen) | b'yi kalansız bölen sayı | 6, 24'ün çarpanı |
| Kat | Bir sayının doğal sayı katları | 24, 6'nın katı |
| Asal sayı | 1'den büyük, yalnız 1'e ve kendisine bölünen | 2, 3, 5, 7, 11 |
| Asal çarpanlara ayırma | Sayıyı asalların üslü çarpımı olarak yazma | 360 = 2³ · 3² · 5 |
| EBOB | Ortak asallar, küçük üs | EBOB(24, 36) = 12 |
| EKOK | Bütün asallar, büyük üs | EKOK(24, 36) = 72 |
| Aralarında asal | EBOB = 1 | 8 ve 15 |
| Temel eşitlik | a · b = EBOB · EKOK | 12 · 18 = 6 · 36 |
| Tam kare | Çarpan sayısı tek | 36 → 9 çarpan |
| Kapalı çizgiye ağaç | Ağaç = çevre ÷ aralık | 288 ÷ 12 = 24 |
| Açık çizgiye ağaç | Ağaç = uzunluk ÷ aralık + 1 | 60 ÷ 12 + 1 = 6 |
| Kesim sayısı | Parça − 1 | 4 parça → 3 kesim |

:::akilda Akılda kalsın
**Parçalıyorsan EBOB, birleştiriyorsan EKOK.** EBOB'da yalnız ortak asalları küçük üsle, EKOK'ta bütün asalları büyük üsle al. İki sayının çarpımı EBOB ile EKOK'un çarpımına eşittir. Aralarında asal sayıların asal olması gerekmez (8 ve 9). Her gruplamada aynı kalan varsa kalanı çıkar, hep 1 eksik varsa 1 ekle, sonra EKOK al. Cevabı işaretlemeden önce sorunun neyi sorduğunu (parça uzunluğu mu, parça sayısı mı, kesim mi) yeniden oku.
:::

**Sınav ipucu:** Bu tabloyu sınavdan önceki gün bir kez yüksek sesle okuyun; özellikle ağaç ve kesim kuralları, bilinip de dikkatsizlikle kaybedilen puanların başında gelir.

## 10. Sınava Hazırlık: Soru Tipleri ve Stratejiler

LGS'de matematik soruları beceri temellidir: uzun bir senaryo, tablo ya da şekil verilir ve sizden önce matematiksel modeli kurmanız, sonra işlemi yapmanız beklenir. Bu ünite için en sık karşılaşılan soru tipleri şunlardır:

1. **Doğrudan işlem:** Asal çarpanlara ayırma, EBOB-EKOK hesaplama, çarpan sayma. Üslü biçimle verilen sayılarda hesap yapmadan üsleri karşılaştırın.
2. **Öncüllü (I-II-III) sorular:** "Aşağıdakilerden hangileri doğrudur?" Her öncülü bağımsız değerlendirin; bir öncülü çürütmek için tek karşı örnek yeter (8 ve 9 gibi).
3. **Kavram yanılgısı soruları:** 1'in asallığı, "aralarında asal" ile "asal" farkı, EKOK'un çarpım sanılması.
4. **Senaryolu EBOB problemleri:** Kumaş, tel, fayans, bahçe, bidon, paylaştırma. Artanları çıkarın; sorunun son cümlesine dikkat edin.
5. **Senaryolu EKOK problemleri:** Otobüs, lamba, ilaç, nöbet, gün hesabı; parçalardan kare/küp; kalanlı gruplama.
6. **Tablo/şekil verisi:** Sefer saatleri tablosu, dikdörtgen bahçe krokisi, bölen listesi tablosu. Tablodaki sayıları kâğıda düzgünce aktarın.
7. **Çok aşamalı sorular:** Önce EKOK sonra EBOB (ya da tersi) gerektiren sorular.

### Strateji önerileri

- **Seçeneklerden sağlama:** Kalan problemlerinde seçenekleri tek tek koşullara uygulamak çoğu zaman en hızlı yoldur.
- **Birim kontrolü:** Dakika-saniye, metre-santimetre dönüşümlerini işleme başlamadan yapın.
- **Çizim:** Ağaç ve kesim sorularında küçük bir şema (3 parça → 2 kesim) hatayı önler.
- **Zaman yönetimi:** LGS'de matematik soruları, ikinci oturumda fen bilimleri sorularıyla aynı sürede çözülür. Bu ünitenin soruları genellikle kısa sürede çözülebilir; burada kazandığınız zamanı uzun geometri ve olasılık sorularına ayırın.

**Sınav ipucu:** Bursluluk sınavında (İOKBS) da aynı kazanımlar sorulur; soru dili LGS'ye benzer ama genellikle daha kısadır. Her iki sınav için de en iyi hazırlık, farklı bağlamlarda (alışveriş, spor, ulaşım, tarım) kurgulanmış problemleri çözmek ve her soruda "parçalama mı, birleştirme mi?" sorusunu sormaktır.

:::dayanak Kaynak ve dayanak
Bu anlatım, Talim ve Terbiye Kurulu tarafından kabul edilen Ortaokul Matematik Dersi Öğretim Programı'nın (2018) 8. sınıf "Çarpanlar ve Katlar" kazanımları (pozitif tam sayıların çarpanlarını bulma ve üslü ifadelerin çarpımı biçiminde yazma; EBOB ve EKOK hesaplama ve ilgili problemleri çözme; iki doğal sayının aralarında asal olup olmadığını belirleme) ile MEB'in Liselere Geçiş Sistemi (LGS) merkezî sınavı ve İlköğretim ve Ortaöğretim Kurumları Bursluluk Sınavı (İOKBS) kapsamı esas alınarak özgün olarak hazırlanmıştır. 2026-2027 öğretim yılında 8. sınıflarda bu program uygulanmaktadır; Türkiye Yüzyılı Maarif Modeli'nin 8. sınıfa geçişi ve buna bağlı sınav kapsamı için MEB'in güncel duyuruları izlenmelidir. Örneklerdeki bütün sayısal sonuçlar adım adım hesaplanarak kontrol edilmiştir.
:::
