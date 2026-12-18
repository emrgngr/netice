:::bilgi Bu konuda neler öğreneceksiniz?
- Sayma, doğal, tam, rasyonel, irrasyonel ve reel sayı kümelerini ve aralarındaki ilişkileri
- Kümelerin işlemlere göre kapalılığını, rasyonel-irrasyonel sayı işlemlerini ve sayılabilirliği
- Ondalık gösterimleri: sonlu ve devirli ondalıkları kesre çevirmeyi
- Tarihsel sayı sistemlerini ve konumsal sistemin mantığını; taban dönüşümü ve taban aritmetiğini
- Bölünebilme kurallarını ve bileşik bölenlerle çalışmayı
- Asal sayıları, aritmetiğin temel teoremini, bölen sayısı ve bölenler toplamını
- EBOB-EKOK'u, Öklid algoritmasını ve günlük yaşam problemlerini
- Modüler aritmetiği, kalan problemlerini ve Fermat'nın küçük teoremini
- İlkokul öğrencilerinde sayılarla ilgili tipik kavram yanılgılarını
:::

Sınıf öğretmenliği ÖABT'sinde temel matematik soruları lisans düzeyindedir: Bir sınıf öğretmeninin yalnız "nasıl öğreteceğini" değil, öğrettiği konunun matematiksel temelini de bilmesi beklenir. Sayılar konusu bu temelin merkezindedir. İlkokulda basamak değeri, onluk bozma, kesirler ve ondalık gösterim öğretilirken öğretmenin arka planda taban aritmetiği, bölünebilme ve rasyonel sayı yapısını bilmesi; öğrencinin yanılgısını yakalamasını ve doğru açıklamayı seçmesini sağlar. Bu anlatım hem işlem becerisine hem de kavram yanılgılarına odaklanır.

## 1. Sayı Kümeleri ve Yapıları

### Kümeler ve kapsama ilişkisi

| Küme | Gösterim | Örnek elemanlar |
|---|---|---|
| Sayma sayıları | {1, 2, 3, …} | 1, 7, 250 |
| Doğal sayılar | N = {0, 1, 2, …} | 0, 15 |
| Tam sayılar | Z = {…, −2, −1, 0, 1, 2, …} | −8, 0, 12 |
| Rasyonel sayılar | Q = {a/b : a, b ∈ Z, b ≠ 0} | 3/4, −5, 0,2, 0,3̄ |
| İrrasyonel sayılar | R − Q | √2, √5, π, e |
| Reel sayılar | R = Q ∪ (R − Q) | Sayı doğrusundaki tüm noktalar |

Kapsama ilişkisi N ⊂ Z ⊂ Q ⊂ R biçimindedir. Rasyonel ve irrasyonel sayılar ayrık kümelerdir; birleşimleri reel sayıları verir. Türkiye'deki okul matematiğinde 0 doğal sayıdır; bazı yabancı kaynaklar doğal sayıları 1'den başlattığı için ÖABT sorularında verilen tanım esas alınmalıdır.

### İşlemlere göre kapalılık

Bir küme bir işleme göre kapalıysa kümenin herhangi iki elemanına işlem uygulandığında sonuç yine kümenin elemanıdır.

| Küme | Toplama | Çıkarma | Çarpma | Bölme (sıfır hariç) |
|---|---|---|---|---|
| N | Kapalı | Değil (2 − 5) | Kapalı | Değil (3 : 2) |
| Z | Kapalı | Kapalı | Kapalı | Değil |
| Q | Kapalı | Kapalı | Kapalı | Kapalı |
| İrrasyoneller | Değil | Değil | Değil | Değil |
| R | Kapalı | Kapalı | Kapalı | Kapalı |

İrrasyonel sayılarla ilgili üç kalıp sık sorulur:

- İki irrasyonelin toplamı ya da çarpımı rasyonel olabilir: √2 + (−√2) = 0, √2 · √8 = 4.
- Rasyonel + irrasyonel daima irrasyoneldir. Kanıt: r + x = s rasyonel olsaydı x = s − r rasyonel olurdu.
- Sıfırdan farklı rasyonel · irrasyonel daima irrasyoneldir; 0 · √2 = 0 ise rasyoneldir.

### İrrasyonelliğin kanıtı

√2'nin irrasyonel olduğu **olmayana ergi** (çelişki) yöntemiyle gösterilir: √2 = p/q ve p/q sadeleşmiş olsun. 2q² = p² olduğundan p² çifttir, dolayısıyla p çifttir: p = 2k. Yerine yazınca q² = 2k², yani q de çifttir. p ve q'nun ikisinin de çift olması kesrin sadeleşmiş olmasıyla çelişir. Aynı yöntem, tam kare olmayan her doğal sayının karekökü için kullanılabilir.

### Sayılabilirlik

Bir sonsuz küme doğal sayılarla birebir eşlenebiliyorsa **sayılabilir sonsuz**dur. Z (0, 1, −1, 2, −2, … sıralamasıyla) ve Q (Cantor'un kesir tablosunu köşegen boyunca tarama yöntemiyle) sayılabilirdir. Cantor'un **köşegen yöntemi** ise 0 ile 1 arasındaki reel sayıların bile sayılamadığını gösterir. Bu nedenle R ve irrasyonel sayılar sayılamaz kümelerdir; "rasyonel sayılar her yerde yoğun olduğu hâlde sayılabilir, irrasyoneller ise sayılamaz" sonucu lisans düzeyindeki klasik bir sorudur.

:::ornek Örnek 1 — öncüllü (kapalılık)
Aşağıdaki ifadelerden hangileri doğrudur?
I. Doğal sayılar kümesi çarpma işlemine göre kapalıdır.
II. Tam sayılar kümesi bölme işlemine göre kapalıdır.
III. İrrasyonel sayılar kümesi çarpma işlemine göre kapalı değildir.
A) Yalnız I
B) Yalnız II
C) I ve III
D) II ve III
E) I, II ve III
---
Doğru cevap **C**. İki doğal sayının çarpımı doğal sayıdır (I doğru). 1 : 2 = 0,5 tam sayı olmadığından Z bölmeye göre kapalı değildir (II yanlış). √3 · √3 = 3 rasyonel olduğu için irrasyoneller çarpmaya göre kapalı değildir (III doğru). Kapalılığı çürütmek için tek bir karşı örnek yeterlidir.
:::

**Sınav ipucu:** "Her zaman" içeren kapalılık ifadelerinde önce karşı örnek arayın: √2 ile −√2, √2 ile √8, 2 ile 5 (çıkarma) ve 1 ile 2 (bölme) en hızlı karşı örneklerdir.

## 2. Rasyonel Sayılar ve Ondalık Gösterim

### Sonlu ve devirli ondalıklar

Her rasyonel sayının ondalık açılımı ya **sonlu** ya da **devirli**dir. Bunun nedeni bölme sırasında kalanların paydadan küçük olması ve en çok payda kadar farklı kalanın oluşabilmesidir; bir kalan tekrar edince basamaklar da tekrar etmeye başlar.

**Sonluluk ölçütü:** Kesir **önce sadeleştirilir**; paydada yalnız 2 ve 5 asal çarpanları kalıyorsa ondalık açılım sonludur. 7/40 = 0,175 sonludur (40 = 2³ · 5). 21/56 ilk bakışta devirli görünebilir; ama sadeleşince 3/8 = 0,375 olur ve sonludur.

### Devirli ondalığı kesre çevirme

Kural: **(Virgülsüz tüm sayı − devretmeyen kısım) / (devreden basamak sayısı kadar 9, ardından devretmeyen ondalık basamak sayısı kadar 0).**

- 0,7̄ = 7/9
- 0,3̄6̄ = 36/99 = 4/11
- 0,13̄ = (13 − 1)/90 = 12/90 = 2/15
- 1,2̄ = (12 − 1)/9 = 11/9

Bu kuralın arkasında cebirsel bir işlem vardır: x = 0,13̄ ise 100x = 13,3̄ ve 10x = 1,3̄; farkları 90x = 12 verir.

### 0,9̄ = 1

Kurala göre 0,9̄ = 9/9 = 1'dir. İlkokul ve ortaokul öğrencileri bunu çoğu zaman kabul etmez; "dokuzlar hiç bitmediği için 1'e ulaşmaz" der. İki farklı reel sayı arasında daima başka bir reel sayı (örneğin ortalamaları) bulunur; 0,9̄ ile 1 arasına hiçbir sayı yerleştirilemediği için eşittirler. Öğrencinin kabul ettiği 1/3 = 0,3̄ eşitliğini 3 ile çarpmak sezgisel ve doğru bir açıklamadır.

:::ornek Örnek 2 — işlem (devirli ondalık)
2,31̄ (2,3111…) sayısının sadeleştirilmiş kesir gösterimi hangisidir?
A) 231/90
B) 104/45
C) 229/99
D) 208/99
E) 23/9
---
Doğru cevap **B**. Virgülsüz tüm sayı 231, devretmeyen kısım 23'tür. Bir basamak devrettiği ve virgülden sonra bir basamak devretmediği için payda 90 olur: (231 − 23)/90 = 208/90 = 104/45. A seçeneği devretmeyen kısmı çıkarmayı unutur; C ve D paydaya yanlış sayıda 9 yazar. Sağlama: 104 : 45 = 2,3111…
:::

:::ornek Örnek 3 — tuzaklı (sonlu ondalık)
Aşağıdaki kesirlerden hangisinin ondalık açılımı sonludur?
A) 5/6
B) 7/12
C) 21/56
D) 4/15
E) 9/22
---
Doğru cevap **C**. 21/56 sadeleştirilince 3/8 olur; payda yalnız 2 çarpanından oluşur ve 3/8 = 0,375'tir. Diğer kesirler sadeleşmiş durumdadır ve paydalarında 3 ya da 11 çarpanı vardır: 5/6 = 0,83̄, 7/12 = 0,583̄, 4/15 = 0,26̄, 9/22 = 0,409̄ devirlidir. Paydaya sadeleştirmeden bakmak (56 = 2³ · 7) yanlış sonuca götürür.
:::

**Sınav ipucu:** Sonlu-devirli sorularında **önce sadeleştir, sonra paydaya bak** kuralını uygulayın. Devirli ondalık sorularında seçenekler çoğunlukla "devretmeyeni çıkarmayı unutma" ve "9 ile 0 sayısını karıştırma" hatalarından üretilir.

## 3. Sayı Sistemleri ve Taban Aritmetiği

### Tarihsel sayı sistemleri

| Sistem | Taban / ilke | Özellik |
|---|---|---|
| Mısır | 10, toplamsal | Her basamak değeri için ayrı simge tekrar edilir; sıfır yok |
| Roma | Toplamsal + çıkarma ilkesi | IV = 4, IX = 9; konum yok, sıfır yok |
| Babil | 60, konumsal | Uzun süre sıfır simgesi yoktu; saat ve açı ölçüsünde mirası sürer |
| Maya | 20 (değiştirilmiş), konumsal | Sıfır simgesi vardı |
| Hint-Arap | 10, konumsal | Sıfır rakamı; bugün kullandığımız sistem |

**Toplamsal** sistemlerde simgelerin değerleri toplanır; **konumsal** sistemlerde aynı rakam bulunduğu basamağa göre farklı değer alır. Konumsal sistemin tam işlemesi için boş basamağı gösteren **sıfır** gerekir.

### Konumsal sistem ve basamak değeri

b tabanında yazılmış (aₙ…a₂a₁a₀)_b sayısının değeri aₙ·bⁿ + … + a₂·b² + a₁·b + a₀'dır. b tabanında kullanılabilecek rakamlar 0, 1, …, b − 1'dir. Örneğin 5 tabanında 5 rakamı yoktur; (152)₅ gösterimi geçersizdir.

Onluk sistemde **sayı değeri** rakamın kendisi, **basamak değeri** rakam ile basamağın değerinin çarpımıdır. 3507 sayısında 5'in sayı değeri 5, basamak değeri 500'dür. Bu ayrım ilkokulda basamak değeri öğretiminin özüdür.

### Taban dönüşümü

- **b tabanından 10 tabanına:** Basamak değerleriyle açılım yapılır. (243)₅ = 2·25 + 4·5 + 3 = 73.
- **10 tabanından b tabanına:** Sayı art arda b'ye bölünür; kalanlar **sondan başa** yazılır.
- **b tabanından c tabanına:** Önce 10 tabanına, sonra c tabanına geçilir.

İkilik ile sekizlik ve on altılık tabanlar arasında kısa yol vardır: 8 = 2³ olduğundan ikilik sayı sağdan üçerli gruplara ayrılıp her grup bir sekizlik rakama çevrilir.

### Taban aritmetiği

b tabanında toplama yapılırken bir basamağın toplamı b'ye ulaşınca b çıkarılır ve bir üst basamağa 1 elde aktarılır. Çıkarmada üst basamaktan alınan 1, alt basamağa b değerinde eklenir. Bu, ilkokuldaki "onluk bozma" işleminin genelleştirilmiş hâlidir; öğretmen adaylarının başka tabanlarda işlem yapması, öğrencinin onluk tabanda yaşadığı güçlüğü anlamalarına yardımcı olur.

:::ornek Örnek 4 — işlem (onluktan ikiliğe)
Onluk tabandaki 59 sayısının iki tabanındaki gösterimi hangisidir?
A) (110111)₂
B) (111011)₂
C) (101111)₂
D) (111101)₂
E) (110110)₂
---
Doğru cevap **B**. 59 = 2·29 + 1; 29 = 2·14 + 1; 14 = 2·7 + 0; 7 = 2·3 + 1; 3 = 2·1 + 1; 1 = 2·0 + 1. Kalanlar sondan başa: 111011. Sağlama: 32 + 16 + 8 + 0 + 2 + 1 = 59. A seçeneği kalanları baştan sona yazmaktan doğar (110111 = 55). Diğer seçenekler de 59'a eşit değildir.
:::

:::ornek Örnek 5 — işlem (tabanda çıkarma)
Beş tabanında (402)₅ − (134)₅ işleminin sonucu beş tabanında hangisidir?
A) (213)₅
B) (268)₅
C) (323)₅
D) (223)₅
E) (313)₅
---
Doğru cevap **A**. Onluk karşılıklar 4·25 + 2 = 102 ve 25 + 15 + 4 = 44; fark 58'dir. 58 = 2·25 + 1·5 + 3 olduğundan sonuç (213)₅ olur. Doğrudan çıkarmada birler basamağında 2'den 4 çıkmaz; onlar basamağı 0 olduğu için yüzler basamağından bozma yapılır ve 5 + 2 = 7, 7 − 4 = 3 bulunur. B seçeneği 5 tabanında olmayan 6 ve 8 rakamlarını içerir.
:::

:::ornek Örnek 6 — bilinmeyen taban
(35)_b = 23 olduğuna göre b kaçtır?
A) 5
B) 6
C) 7
D) 8
E) 9
---
Doğru cevap **B**. 3b + 5 = 23 denkleminden b = 6 bulunur. Ayrıca gösterimde 5 rakamı bulunduğu için b en az 6 olmalıdır; bu nedenle 5 tabanı baştan elenir. b = 7 için (35)₇ = 26, b = 8 için 29 olur. Taban sorularında "en büyük rakam < taban" koşulu seçenek elemenin en hızlı yoludur.
:::

:::dikkat Sık yapılan hata
Onluktan başka tabana çevirmede kalanları **baştan sona** yazmak en yaygın hatadır; doğru sıra son bölümden ilk kalana doğrudur. İkinci tipik hata, başka tabandaki toplamı onluk tabanda yapıp sonucu dönüştürmeden yazmaktır: (245)₆ + (153)₆ için "398" yazmak 6 tabanında bulunmayan 8 ve 9 rakamlarını kullanır.
:::

**Sınav ipucu:** Taban sorularında işlemi onluk tabana çevirip yapın, sonucu geri dönüştürün ve seçeneklerde tabana uymayan rakam içerenleri hemen eleyin.

## 4. Bölünebilme

### Temel kurallar

| Bölen | Kural |
|---|---|
| 2 | Son basamak çift |
| 3 | Rakamlar toplamı 3'ün katı |
| 4 | Son iki basamaktan oluşan sayı 4'ün katı |
| 5 | Son basamak 0 ya da 5 |
| 8 | Son üç basamaktan oluşan sayı 8'in katı |
| 9 | Rakamlar toplamı 9'un katı |
| 10 | Son basamak 0 |
| 11 | Sağdan başlayarak +, −, +, … işaretli rakamlar toplamı 11'in katı |

Bir sayının 3'e ya da 9'a bölümünden kalan, rakamlar toplamının 3'e ya da 9'a bölümünden kalana eşittir. Bunun nedeni 10 ≡ 1 (mod 9) olmasıdır. 11 kuralı ise 10 ≡ −1 (mod 11) olmasına dayanır.

### Bileşik bölenler

Bileşik bir sayıya bölünebilme, o sayının **aralarında asal** çarpanlarına bölünebilmeye ayrılarak denetlenir:

- 6 = 2 · 3, 12 = 3 · 4, 15 = 3 · 5, 18 = 2 · 9, 24 = 3 · 8, 36 = 4 · 9, 45 = 5 · 9, 72 = 8 · 9.

24 için "4 ve 6" kullanılamaz; çünkü 4 ve 6 aralarında asal değildir. 12, hem 4'e hem 6'ya bölünür ama 24'e bölünmez.

:::ornek Örnek 7 — rakam bulma (8 kuralı)
Beş basamaklı 61a32 sayısı 8 ile tam bölünebildiğine göre a yerine kaç farklı rakam yazılabilir?
A) 2
B) 3
C) 4
D) 5
E) 10
---
Doğru cevap **D**. 8 kuralı son üç basamağa bakar: a32 sayısı 8'in katı olmalıdır. 32 sayısı 8'in katıdır; 100 sayısı 8'e bölündüğünde 4 kalanı verdiği için a·100 terimi a çift olduğunda 8'in katı olur. Bu nedenle a ∈ {0, 2, 4, 6, 8}, yani 5 farklı rakam (ör. 232 = 8 · 29, 832 = 8 · 104). Tek rakamlarda 132, 332 gibi sayılar 8'e bölünmez.
:::

:::ornek Örnek 8 — iki bilinmeyen (12 kuralı)
Dört basamaklı 5a3b sayısı 12 ile tam bölünebildiğine göre kaç farklı (a, b) ikilisi vardır?
A) 4
B) 5
C) 6
D) 7
E) 8
---
Doğru cevap **C**. 12 = 3 · 4. 4 kuralı için 3b, 4'ün katı olmalı: b ∈ {2, 6}. 3 kuralı için 5 + a + 3 + b = 8 + a + b, 3'ün katı olmalı. b = 2 iken a + 10 → a ∈ {2, 5, 8}; b = 6 iken a + 14 → a ∈ {1, 4, 7}. Toplam 6 ikili vardır. 12'yi "2 ve 6" diye ayırmak hatalıdır, çünkü 2 ile 6 aralarında asal değildir.
:::

**Sınav ipucu:** İki bilinmeyenli sorularda önce son basamağa bakan kuralı (2, 4, 5, 8) uygulayın; bu, olasılıkları daraltır. Sonra rakamlar toplamı kuralını (3, 9) her durum için ayrı ayrı uygulayın.

## 5. Asal Sayılar ve Aritmetiğin Temel Teoremi

### Tanımlar

- **Asal sayı:** Tam iki pozitif böleni (1 ve kendisi) olan doğal sayı. 2, 3, 5, 7, 11, 13, …
- **Bileşik sayı:** İkiden fazla pozitif böleni olan, 1'den büyük doğal sayı.
- **1** ne asal ne bileşiktir.
- **Aralarında asal sayılar:** EBOB'u 1 olan sayılar. 8 ile 15 aralarında asaldır ama ikisi de bileşiktir.

Bir n sayısının asal olup olmadığını denetlemek için √n'ye kadar olan asallara bölmek yeterlidir. Eratosthenes kalburu belirli bir sınıra kadar asalları bulmanın klasik yöntemidir.

**Öklid'in teoremi:** Asal sayılar sonsuzdur. Kanıt olmayana ergidir: Asallar sonlu olsaydı p₁, p₂, …, pₖ olsun. N = p₁p₂…pₖ + 1 sayısı hiçbir pᵢ'ye bölünmez (her birine bölümünden kalan 1'dir); dolayısıyla ya kendisi asaldır ya da listede olmayan bir asal çarpanı vardır. Çelişki.

### Aritmetiğin temel teoremi

Birden büyük her doğal sayı, çarpanların sırası dışında **tek bir biçimde** asal sayıların çarpımı olarak yazılır. Bu teoremden şu sonuçlar çıkar: n = p^a · q^b · r^c ise

- Pozitif bölen sayısı: (a + 1)(b + 1)(c + 1)
- Pozitif bölenler toplamı: (1 + p + … + p^a)(1 + q + … + q^b)(1 + r + … + r^c)
- Tam sayı bölen sayısı: pozitif bölen sayısının iki katı
- Çift bölen sayısı: 2'nin üssünü en az 1 alarak hesaplanır: a · (b + 1)(c + 1) (p = 2 ise)

### Faktöriyel ve sondaki sıfırlar

n! sayısının sonundaki sıfırların sayısı, çarpımdaki 5 çarpanlarının sayısına eşittir: [n/5] + [n/25] + [n/125] + … 100! için 20 + 4 = 24 sıfır vardır.

:::ornek Örnek 9 — işlem (çift bölenler)
360 sayısının kaç tane pozitif çift böleni vardır?
A) 12
B) 16
C) 18
D) 20
E) 24
---
Doğru cevap **C**. 360 = 2³ · 3² · 5. Çift bölenlerde 2'nin üssü 1, 2 ya da 3 olabilir (3 seçenek); 3'ün üssü 0, 1, 2 (3 seçenek); 5'in üssü 0, 1 (2 seçenek): 3 · 3 · 2 = 18. 24 tüm pozitif bölenlerin sayısıdır; tek bölenler 24 − 18 = 6 tanedir (1, 3, 5, 9, 15, 45).
:::

:::ornek Örnek 10 — işlem (faktöriyel)
100! sayısının sonunda kaç tane sıfır vardır?
A) 20
B) 22
C) 24
D) 25
E) 30
---
Doğru cevap **C**. 2 çarpanları 5 çarpanlarından çok olduğu için sıfır sayısını 5 çarpanları belirler: [100/5] + [100/25] = 20 + 4 = 24. 20 yalnız 5'in katlarını sayar; 25, 50, 75 ve 100'ün ikinci 5 çarpanını unutur. 125 > 100 olduğu için üçüncü terim sıfırdır.
:::

:::dikkat Karıştırılan kavramlar
"Aralarında asal" ifadesi sayıların asal olduğunu söylemez: 8 ile 15 aralarında asaldır ama ikisi de bileşiktir. Tersine, iki asal sayı her zaman aralarında asaldır. Bölen sayısı formülünü uygularken sayının **asal** çarpanlarına ayrıldığından emin olun: 72 = 8 · 9 yazıp (1 + 1)(1 + 1) = 4 demek yanlıştır; doğrusu 72 = 2³ · 3² ve (3 + 1)(2 + 1) = 12'dir.
:::

**Sınav ipucu:** Bölen sorularında ilk adım daima asal çarpanlara ayırmadır. "1 asal mı?", "2 çift asal", "aralarında asal = ikisi de asal değil" tuzakları öncüllü sorularda sık görülür.

## 6. EBOB, EKOK ve Öklid Algoritması

### Tanım ve hesap

- **EBOB (en büyük ortak bölen):** Ortak asal çarpanların **en küçük** kuvvetlerinin çarpımı.
- **EKOK (en küçük ortak kat):** Bütün asal çarpanların **en büyük** kuvvetlerinin çarpımı.
- İki sayı için: EBOB(a, b) · EKOK(a, b) = a · b. Üç sayı için bu eşitlik genel olarak geçerli değildir.
- Aralarında asal sayıların EKOK'u çarpımlarına eşittir.

### Öklid algoritması

a > b için a = b·q + r yazılır ve EBOB(a, b) = EBOB(b, r) özelliği kullanılır. Kalan sıfır olana kadar bölme sürdürülür; son sıfırdan farklı kalan EBOB'dur. Büyük sayılarda asal çarpanlara ayırmaktan çok daha hızlıdır.

### Doğrusal Diofant denklemi

ax + by = c denkleminin tam sayı çözümü ancak EBOB(a, b) c'yi bölüyorsa vardır. Örneğin 4x + 6y = 9 çözümsüzdür, çünkü EBOB(4, 6) = 2 sayısı 9'u bölmez. Bu sonuç "4 ve 6 liralık pullarla tam 9 lira ödenebilir mi?" gibi problemlere matematiksel yanıt verir.

### Problem türleri

| Problem ifadesi | Araç |
|---|---|
| En büyük eşit parça, en az sayıda eşit parsel, eşit gruplara ayırma | EBOB |
| Birlikte tekrar etme, yeniden aynı anda olma, en küçük ortak süre | EKOK |
| Her bölende aynı kalan | EKOK · k + kalan |
| Bölen − kalan sabit | EKOK · k − sabit |

:::ornek Örnek 11 — problem (EBOB)
Kenar uzunlukları 84 m ve 120 m olan dikdörtgen bir bahçe, hiç boşluk kalmayacak biçimde birbirine eş ve mümkün olan en büyük kare parsellere ayrılacaktır. Kaç parsel elde edilir?
A) 35
B) 60
C) 70
D) 84
E) 140
---
Doğru cevap **C**. Karenin kenarı iki kenarı da tam bölmeli ve en büyük olmalıdır: EBOB(84, 120) = 12 m. Kısa kenar boyunca 84/12 = 7, uzun kenar boyunca 120/12 = 10 kare sığar; toplam 7 · 10 = 70 parsel. Kenar 6 m alınsa 140 parsel çıkar, ama bu en büyük kare değildir.
:::

:::ornek Örnek 12 — problem (EKOK ve hafta)
Ali kütüphaneye 6 günde bir, Ayşe 8 günde bir gitmektedir. İkisi bir pazartesi günü kütüphanede karşılaştığına göre bir sonraki karşılaşmaları haftanın hangi günüdür?
A) Pazartesi
B) Salı
C) Çarşamba
D) Perşembe
E) Cuma
---
Doğru cevap **D**. İki öğrenci EKOK(6, 8) = 24 gün sonra yeniden birlikte olur. 24 = 7 · 3 + 3 olduğundan gün, pazartesiden 3 gün sonrasıdır: perşembe. 48 günü (çarpımı) kullanmak ilk karşılaşmayı atlar; haftanın gününü bulmak için kalanın mod 7'de alınması gerekir.
:::

:::ornek Örnek 13 — işlem (Öklid algoritması)
Öklid algoritmasıyla EBOB(252, 198) hesaplanmaktadır. Sonuç kaçtır?
A) 6
B) 9
C) 12
D) 18
E) 54
---
Doğru cevap **D**. 252 = 1 · 198 + 54; 198 = 3 · 54 + 36; 54 = 1 · 36 + 18; 36 = 2 · 18 + 0. Son sıfırdan farklı kalan 18'dir. 54 ilk kalandır, EBOB değildir. Sağlama: 252 = 2² · 3² · 7, 198 = 2 · 3² · 11; ortak çarpanların en küçük kuvvetleri 2 · 3² = 18.
:::

**Sınav ipucu:** Problem metninde "en büyük" kelimesi görünce EKOK'u, "en küçük" kelimesini görünce EBOB'u seçmeyin; belirleyici olan "parçalama" mı yoksa "birlikte tekrar" mı olduğudur.

## 7. Modüler Aritmetik ve Kalan Problemleri

a ≡ b (mod n), a ile b'nin n'ye bölümünden kalanların eşit olması, yani n'nin a − b'yi bölmesidir. Denklik toplama, çıkarma ve çarpmayla korunur: a ≡ b ve c ≡ d ise a + c ≡ b + d, a·c ≡ b·d (mod n).

### Kuvvetlerin kalanları

Kuvvetlerin kalanları döngüseldir. 2'nin mod 7'de kalanları 2, 4, 1 diye üç adımda bir tekrar eder; bu nedenle 2⁵⁰ için 50'nin 3'e bölümünden kalan (2) alınır ve 2⁵⁰ ≡ 4 (mod 7) bulunur.

**Fermat'nın küçük teoremi:** p asal ve p, a'yı bölmüyorsa a^(p−1) ≡ 1 (mod p). Döngü uzunluğu p − 1'i böler; bu teorem büyük üslerde hesabı hızlandırır.

**Euler'in φ fonksiyonu:** φ(n), 1'den n'ye kadar n ile aralarında asal sayıların sayısıdır. n = p^a · q^b ise φ(n) = n(1 − 1/p)(1 − 1/q). φ(36) = 36 · 1/2 · 2/3 = 12.

### Günlük yaşam modelleri

Haftanın günleri mod 7, saat mod 12 ya da mod 24, ay içindeki dönemler gibi örnekler ilkokulda modüler düşünmenin sezgisel temelini oluşturur. "Bugün salı, 100 gün sonra hangi gün?" sorusu 100 ≡ 2 (mod 7) bilgisiyle çözülür.

:::ornek Örnek 14 — işlem (kuvvet kalanı)
2⁵⁰ sayısının 7 ile bölümünden kalan kaçtır?
A) 1
B) 2
C) 3
D) 4
E) 6
---
Doğru cevap **D**. 2¹ ≡ 2, 2² ≡ 4, 2³ = 8 ≡ 1 (mod 7); döngü uzunluğu 3'tür. 50 = 3 · 16 + 2 olduğundan 2⁵⁰ ≡ 2² = 4 (mod 7). Fermat teoremiyle 2⁶ ≡ 1 de doğrudur; 50 = 6 · 8 + 2 yine 2² = 4 verir. Kalanı 1 sanmak üssün döngü uzunluğunun katı olduğunu varsaymaktır.
:::

:::dikkat Kalan problemlerinde iki kalıp
"3'e, 4'e ve 5'e bölündüğünde hep 2 kalanını veren sayılar" EKOK · k + 2 biçimindedir (62, 122, …). "4'e bölündüğünde 1, 5'e bölündüğünde 2, 6'ya bölündüğünde 3 kalanını veren sayılar" ise farklı kalanlara sahiptir ama **bölen − kalan** her durumda 3'tür; bu sayılar EKOK · k − 3 biçimindedir (57, 117, …). İki kalıbı karıştırmak çeldiricilerin en sık kaynağıdır.
:::

**Sınav ipucu:** Kuvvet kalanı sorularında önce tabanı küçültün (7 ≡ 2 mod 5), sonra döngü uzunluğunu bulun ve üssü bu uzunluğa bölün; kalan 0 çıkarsa döngünün son terimini alın.

## 8. İlkokulda Sayıların Öğretimi ve Kavram Yanılgıları

Sınıf öğretmeninin sayılar bilgisi, öğrencinin hatasının altında yatan yanılgıyı fark etmek için gereklidir. ÖABT'de bu bilgi çoğunlukla "öğretmen ne yapmalı?" ya da "öğrencinin hatası hangi yanılgıdan kaynaklanır?" biçiminde sorulur.

| Yanılgı | Kaynağı | Uygun müdahale |
|---|---|---|
| 0,25 > 0,3 | Ondalık kısmı doğal sayı gibi okumak | Onda birlik ve yüzde birlik modellerle, 0,3 = 0,30 eşitliği |
| 1 asaldır | "Kendisine ve 1'e bölünür" tanımını eksik anlamak | "Tam iki farklı pozitif bölen" vurgusu, dikdörtgen dizilimler |
| Çarpma her zaman büyütür | Doğal sayı deneyimini genellemek | 6 · 1/2 gibi örnekler, alan modeli |
| 0,9̄ < 1 | Sonsuz süreci bitmemiş sayı sanmak | 1/3 = 0,3̄ eşitliğini 3 ile çarpmak |
| 5 : 0 = 0 | Sıfırın "hiçlik" olarak genellenmesi | Bölmeyi çarpmanın tersi olarak sorgulamak: ? · 0 = 5 |
| 3507'de 5'in değeri 5 | Sayı değeri-basamak değeri karışıklığı | Onluk taban blokları, abaküs, basamak tablosu |

Türkiye Yüzyılı Maarif Modeli matematik programı, sayılar ve işlemler alanını somut modellerle, akıl yürütme ve matematiksel iletişim becerileriyle birlikte ele alır; öğretmenden yanılgıları tanılayıcı sorularla ortaya çıkarması ve öğrencinin düşünme sürecini görünür kılması beklenir.

:::ornek Örnek 15 — vaka (ondalık sayı yanılgısı)
Dördüncü sınıf öğrencisi Ece, "0,25 sayısı 0,3'ten büyüktür, çünkü 25, 3'ten büyüktür." diyor. Öğretmenin bu yanılgıyı gidermek için yapacağı en uygun etkinlik hangisidir?
A) Ece'ye ondalık sayıları karşılaştırma kuralını ezberletmek
B) 10 × 10'luk kareli kâğıtta 0,25 ve 0,30'u boyatıp alanları karşılaştırmak
C) Ece'nin yanıtını düzeltip başka bir soruya geçmek
D) Ondalık sayılar yerine yalnız kesirlerle çalışmak
E) Yanılgının ortaokulda kendiliğinden düzeleceğini düşünmek
---
Doğru cevap **B**. Yanılgı, ondalık kısmın doğal sayı gibi okunmasından kaynaklanır. Yüzlük kareli modelde 0,25'in 25 kare, 0,3'ün 30 kare olduğunu görmek hem 0,3 = 0,30 eşitliğini hem de karşılaştırmanın basamak değeriyle yapıldığını somutlaştırır. Ezber, geçiştirme ve erteleme yanılgının nedenine dokunmaz.
:::

**Sınav ipucu:** Kavram yanılgısı vakalarında doğru seçenek genellikle yanılgının **nedenine** yönelen, somut model kullanan ve öğrencinin kendi fark etmesini sağlayan etkinliktir; "ezberletme", "doğrusunu söyleyip geçme" seçenekleri çeldiricidir.

## 9. Özet Tablo

| Konu | Kilit bilgi |
|---|---|
| Kümeler | N ⊂ Z ⊂ Q ⊂ R; 0 doğal sayıdır; Q sayılabilir, R sayılamaz |
| İrrasyonel işlemler | Rasyonel + irrasyonel = irrasyonel; irrasyonel + irrasyonel rasyonel olabilir |
| Sonlu ondalık | Sadeleşmiş paydada yalnız 2 ve 5 |
| Devirli ondalık | (tüm − devretmeyen)/(9…90…0); 0,9̄ = 1 |
| Taban | (abc)_b = a·b² + b·b + c; rakamlar 0 … b − 1 |
| Taban dönüşümü | Art arda bölme, kalanlar sondan başa |
| Bölünebilme | 4: son iki, 8: son üç, 3-9: rakam toplamı, 11: +/− toplam |
| Bileşik bölen | Aralarında asal çarpanlara ayır (24 = 3 · 8) |
| Bölen sayısı | (a + 1)(b + 1)(c + 1) |
| n! sıfırları | [n/5] + [n/25] + … |
| EBOB · EKOK | = a · b (iki sayı) |
| Diofant | ax + by = c çözümlü ⇔ EBOB(a, b) ∣ c |
| Fermat | a^(p−1) ≡ 1 (mod p) |

:::akilda Akılda kalsın
- 1 asal değildir; 2 tek çift asaldır; asallar sonsuzdur.
- Sonlu ondalık için önce sadeleştir, sonra paydaya bak.
- Taban dönüşümünde kalanlar sondan başa yazılır; tabana eşit ya da büyük rakam olmaz.
- Bileşik sayıya bölünebilmede çarpanlar aralarında asal olmalıdır.
- Parçalama EBOB, birlikte tekrar EKOK.
- Kuvvet kalanlarında döngü uzunluğunu bul, üssü ona böl.
- Yanılgılara somut modelle ve nedenine yönelerek müdahale et.
:::

**Sınav ipucu:** Bu tabloyu kısa bir formül kartına dönüştürün; sınavda bölen sayısı, devirli ondalık ve taban dönüşümü sorularını formülle iki adımda çözebilmek zaman kazandırır.

## 10. Sınava hazırlık: soru tipleri ve stratejiler

1. **İşlem soruları (taban, devirli ondalık, bölen sayısı, kalan):** Formülü yazın, sonucu sağlayın. Taban sonucunu onluğa çevirerek, devirli ondalığı bölme yaparak, kalanı küçük bir örnekle kontrol edin.
2. **Rakam bulma (bölünebilme):** Önce son basamak kurallarıyla olasılıkları daraltın, sonra rakamlar toplamı kuralını uygulayın; "en büyük değer" sorularında uygun bütün durumları listeleyin.
3. **Problem soruları (EBOB-EKOK):** Metni "parçalama mı, birlikte tekrar mı?" sorusuyla sınıflandırın; parça sayısı mı, parça uzunluğu mu istendiğine dikkat edin.
4. **Öncüllü kavram soruları (kümeler, kapalılık, asallık):** Her öncül için karşı örnek arayın; tek karşı örnek "her zaman" ifadesini çürütür.
5. **Kanıt yöntemi soruları:** √2'nin irrasyonelliği ve asalların sonsuzluğu olmayana ergi; Q'nun sayılabilirliği eşleme; R'nin sayılamazlığı köşegen yöntemiyle gösterilir.
6. **Alan eğitimi vakaları:** Öğrenci hatasının altındaki yanılgıyı adlandırın, sonra yanılgının nedenine yönelen somut etkinliği seçin.

**Sınav ipucu:** ÖABT'de işlem soruları çoğu zaman tek bir kavram hatasını yakalayacak biçimde kurulur; çözdükten sonra "hangi yanlış işlem hangi seçeneği verirdi?" diye bir kez düşünmek, özellikle taban ve devirli ondalık sorularında çeldiriciye düşmeyi önler.

:::dayanak Kaynak ve dayanak
Bu anlatım; ÖSYM ÖABT Sınıf Öğretmenliği testinin temel matematik alan bilgisi kapsamı esas alınarak, lisans düzeyi temel matematik ve sayılar kuramı bilgileri (aritmetiğin temel teoremi, Öklid algoritması, Fermat'nın küçük teoremi, Euler φ fonksiyonu, Cantor'un sayılabilirlik sonuçları; ör. Burton, Elementary Number Theory), matematik eğitiminde kavram yanılgılarına ilişkin genel kabul görmüş bulgular (ör. Van de Walle, İlkokul ve Ortaokul Matematiği) ve MEB Türkiye Yüzyılı Maarif Modeli Matematik Dersi Öğretim Programı'nın (2024) sayılar ve işlemler yaklaşımı doğrultusunda özgün olarak hazırlanmıştır. Doğal sayıların 0'ı içerip içermediği kaynaklara göre farklılık gösterir; bu anlatımda Türkiye'deki okul matematiği tanımı esas alınmıştır.
:::
