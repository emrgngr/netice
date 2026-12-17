:::bilgi Bu konuda neler öğreneceksiniz?
- Rakamın sayı değeri ile basamak değerini ayırt etmeyi
- İki, üç ve dört basamaklı sayıları çözümlemeyi ve çözümlemeyle denklem kurmayı
- Rakamları yer değiştirmiş sayıların toplam ve fark kurallarını (11, 9, 99, 111 katsayıları)
- Blok çözümlemeyi ve ABAB, ABCABC gibi özel sayıların bölünebilme özelliklerini
- Bir sayının sağına ya da soluna rakam yazıldığında oluşan yeni sayıyı ifade etmeyi
- Rakam değişikliği ve yanlış okuma problemlerini basamak değeriyle çözmeyi
- Sayfa numaralandırma, rakam sayımı ve bir sayının basamak sayısını bulmayı
:::

Sayı basamakları, TYT Temel Matematik testinde çoğu yıl bir soruyla doğrudan, bölünebilme, problemler ve sayısal mantık sorularında ise dolaylı olarak karşınıza çıkar. KPSS, ALES ve DGS'de de "iki basamaklı AB sayısı" kalıbıyla başlayan sorular sık görülür. Konunun bütün gücü tek bir araçtan gelir: **çözümleme**. Bir sayıyı basamak değerleriyle yazmayı öğrendiğinizde rakam problemleri birinci dereceden denklemlere dönüşür. Bu anlatımda her kuralı çözümlemeyle türetecek, ardından sınavdaki soru kalıplarıyla pekiştireceğiz.

## 1. Rakam, Basamak ve Sayı Değeri

### Basamak kavramı

Onluk sayma sisteminde her basamak, sağındaki basamağın 10 katı değerindedir. Sağdan sola basamaklar birler (1), onlar (10), yüzler (100), binler (1.000), on binler (10.000) diye adlandırılır. Bir sayının en solundaki basamağa 0 yazılamaz; yazılırsa sayının basamak sayısı azalır (0573 aslında üç basamaklı 573'tür).

### Sayı değeri ve basamak değeri

- **Sayı değeri:** Rakamın kendi değeridir; konumdan bağımsızdır.
- **Basamak değeri:** Rakamın sayı değeri ile bulunduğu basamağın değerinin çarpımıdır.

| Rakam (52.907 sayısında) | Sayı değeri | Basamak değeri |
|---|---|---|
| 5 | 5 | 50.000 |
| 2 | 2 | 2.000 |
| 9 | 9 | 900 |
| 0 | 0 | 0 |
| 7 | 7 | 7 |

Tablodan iki önemli gözlem çıkar: Birler basamağındaki rakamın basamak değeri sayı değerine eşittir. 0 rakamının basamak değeri, bulunduğu yer neresi olursa olsun 0'dır.

:::ornek Örnek 1 — Basamak değeri oranı
37.452 sayısında 3 rakamının basamak değeri, 5 rakamının basamak değerinin kaç katıdır?

A) 6
B) 60
C) 600
D) 6000
E) 3/5
---
3 on binler basamağındadır, basamak değeri 30.000'dir. 5 onlar basamağındadır, basamak değeri 50'dir. Oran 30.000/50 = 600'dür. Doğru cevap **C**.

3/5 seçeneği sayı değerlerini oranlayan öğrenciyi yakalar; soru açıkça basamak değeri istemektedir.
:::

### Rakamları farklı en büyük ve en küçük sayılar

En büyük sayı için büyük rakamlar soldan sırayla yazılır. En küçük sayı için ilk basamağa 0 yazılamayacağından 1 yazılır, ardından 0 ve küçük rakamlar gelir. Tek ya da çift olma koşulu varsa önce birler basamağı belirlenir, sonra kalan basamaklar doldurulur.

:::ornek Örnek 2 — Koşullu en büyük ve en küçük sayı
Rakamları birbirinden farklı beş basamaklı en büyük tek sayı ile rakamları birbirinden farklı beş basamaklı en küçük çift sayının farkı kaçtır?

A) 88531
B) 88533
C) 88641
D) 88529
E) 87531
---
En büyük tek sayı: soldan 9, 8, 7, 6 yazılır; birler basamağına kalan en büyük tek rakam 5 gelir: 98.765. En küçük çift sayı: soldan 1, 0, 2, 3 yazılır; birler basamağına kalan en küçük çift rakam 4 gelir: 10.234. Fark 98.765 − 10.234 = 88.531'dir. Doğru cevap **A**.

Birler basamağını en sonda düşünmek yerine önce belirlemek, koşullu sorularda hatayı önler: 10.234 yerine 10.243 (tek) yazmak tipik bir dikkatsizliktir.
:::

**Sınav ipucu:** Basamak değeri sorularında rakamın konumunu sağdan sayarak belirleyin ve noktalarla ayrılmış binlik gruplara dikkat edin. "Farklı rakamlar" koşulu varsa en büyük-en küçük sayıyı yazdıktan sonra rakam tekrarı olup olmadığını bir kez daha denetleyin.

## 2. Çözümleme ve Denklem Kurma

### Çözümleme kalıpları

A, B, C, D rakamları ve ilk rakam 0'dan farklı olmak üzere:

- AB = 10A + B
- ABC = 100A + 10B + C
- ABCD = 1000A + 100B + 10C + D
- ABC = 10 · AB + C (AB iki basamaklı sayı olarak)
- ABCD = 100 · AB + CD

Harfler yan yana yazıldığında çarpım değil sayı anlamına gelir. Çarpım kastediliyorsa A · B biçiminde yazılır.

### Denklem kurma ve rakam sınırı

Çözümleme sonrası elde edilen denklem genellikle birden fazla bilinmeyen içerir; çözümü daraltan şey **rakam sınırı**dır: 0 ≤ rakam ≤ 9 ve ilk basamak ≥ 1. Bu nedenle denklemi bir rakamı diğerinin cinsinden yazacak biçimde düzenleyip olası değerleri taramak en güvenli yoldur.

:::ornek Örnek 3 — Rakamlar çarpımı ve toplamı
İki basamaklı AB sayısı, rakamlarının çarpımı ile rakamlarının toplamının toplamına eşittir. Buna göre B kaçtır?

A) 1
B) 3
C) 5
D) 7
E) 9
---
10A + B = A · B + A + B yazılır. B iki tarafta da sadeleşir: 9A = A · B. A ≠ 0 olduğundan iki taraf A'ya bölünür ve B = 9 bulunur. Doğru cevap **E**.

Bu sonuç ilginçtir: 19, 29, …, 99 sayılarının hepsi koşulu sağlar. Örneğin 39 = 3 · 9 + 3 + 9 = 27 + 12. Soru A'yı değil B'yi sorduğu için tek cevap vardır.
:::

:::ornek Örnek 4 — Bir rakamın yok olduğu denklem
ABC üç basamaklı; AB ve BC iki basamaklı sayılardır.

ABC − AB − BC = 443

olduğuna göre A + B toplamı kaçtır?

A) 10
B) 11
C) 12
D) 13
E) 14
---
Çözümleme: (100A + 10B + C) − (10A + B) − (10B + C) = 90A − B. Denklem 90A − B = 443 olur. B bir rakam olduğundan 90A, 443 ile 452 arasında olmalıdır; bu aralıktaki tek 90'ın katı 450'dir. A = 5 ve B = 450 − 443 = 7 bulunur. A + B = 12'dir. Doğru cevap **C**.

C rakamı denklemde yok olmuştur; yani C'nin değeri sonucu etkilemez. Sınavda C'yi bulmaya çalışarak zaman harcamayın.
:::

:::dikkat Sık yapılan hata: ilk basamağın sıfır olabileceğini sanmak
"AB ve BA iki basamaklı sayılardır" ifadesi hem A ≠ 0 hem B ≠ 0 koşulunu içerir. Yalnız "AB iki basamaklıdır" deniyorsa B = 0 olabilir. Sayma sorularında bu ayrım sonucu değiştirir: AB − BA = 45 koşulunda B = 0 alınırsa 50 sayısı da sayılır; oysa 05 iki basamaklı değildir. Soruyu okurken hangi sayıların "iki basamaklı" olarak tanımlandığını işaretleyin.
:::

**Sınav ipucu:** Çözümleme yaptıktan sonra aynı rakamın terimlerini toplayın; çoğu soruda bir rakam yok olur ya da katsayılar ortak bir sayıya (9, 11, 99) bölünür. Denklemi bir rakam cinsinden yazıp 0–9 aralığında tarayın.

## 3. Rakamları Yer Değiştirmiş Sayılar

### İki basamaklı sayılar

AB ve BA sayıları için çözümleme yapılırsa:

- AB + BA = (10A + B) + (10B + A) = 11(A + B)
- AB − BA = (10A + B) − (10B + A) = 9(A − B)

Buradan iki sonuç çıkar: Rakamları yer değiştirmiş iki basamaklı iki sayının toplamı her zaman 11'in, farkı her zaman 9'un katıdır. Ayrıca AB = k(A + B) biçimindeki sorularda BA = (11 − k)(A + B) kısa yolu kullanılabilir.

### Üç basamaklı sayılar

- ABC − CBA = 99(A − C); ortadaki B farkta yok olur.
- ABC + CBA = 101(A + C) + 20B.
- Döngüsel toplamlar: AB + BC + CA = 11(A + B + C) ve ABC + BCA + CAB = 111(A + B + C).

ABC − CBA farkında B'nin yok olması, "kaç farklı ABC sayısı" sorularında B'nin 10 değer alabileceği (rakamların farklı olması istenmiyorsa) anlamına gelir.

:::ornek Örnek 5 — Toplam ve fark birlikte
AB ve BA iki basamaklı sayılardır. AB − BA = 63 ve A + B = 11 olduğuna göre AB kaçtır?

A) 29
B) 74
C) 83
D) 92
E) 81
---
AB − BA = 9(A − B) = 63 olduğundan A − B = 7'dir. A + B = 11 ile birlikte çözülürse 2A = 18, A = 9 ve B = 2 bulunur. AB = 92'dir. Doğru cevap **D**.

Denetim: 92 − 29 = 63 ve 9 + 2 = 11. 29 seçeneği AB ile BA'yı karıştıran öğrenciyi yakalar.
:::

:::ornek Örnek 6 — Üç basamaklı farkta en büyük sayı
A, B ve C birbirinden farklı rakamlardır. ABC ve CBA üç basamaklı sayılar olmak üzere ABC − CBA = 396 olduğuna göre ABC'nin alabileceği en büyük değer kaçtır?

A) 995
B) 985
C) 975
D) 951
E) 891
---
99(A − C) = 396 olduğundan A − C = 4'tür. ABC'nin en büyük olması için A = 9 seçilir; bu durumda C = 5 olur. B, 9 ve 5'ten farklı en büyük rakam olarak 8 alınır. ABC = 985'tir. Doğru cevap **B**.

995 seçeneği rakamların farklı olma koşulunu unutan öğrenciyi yakalar: B = 9 alınırsa A ile B aynı rakam olur.
:::

:::ornek Örnek 7 — Döngüsel toplam
A, B ve C sıfırdan ve birbirinden farklı rakamlar, A > B > C olmak üzere

ABC + BCA + CAB = 2.109

olduğuna göre ABC'nin alabileceği en büyük değer kaçtır?

A) 982
B) 973
C) 964
D) 991
E) 928
---
Döngüsel toplam 111(A + B + C) olduğundan A + B + C = 2.109/111 = 19'dur. ABC'nin en büyük olması için A = 9 seçilir; B + C = 10 olmalı ve B < 9, B > C koşulları sağlanmalıdır. B'nin en büyük değeri 8, bu durumda C = 2'dir. ABC = 982 bulunur. Doğru cevap **A**.

991 seçeneği B ile C'yi aynı alan ve A > B > C sıralamasını bozan bir değerdir; 973 ve 964 ise koşulu sağlayan ama en büyük olmayan sayılardır.
:::

**Sınav ipucu:** "Rakamları yer değiştirince" ifadesini gördüğünüzde çözümleme yapmadan doğrudan 9, 11, 99 veya 111 katsayısını yazın. Sonra soruda istenen koşula (en büyük, kaç farklı, rakamlar farklı) göre rakam taraması yapın.

## 4. Blok Çözümleme ve Özel Sayılar

### Blok çözümleme

Sayıyı tek tek rakamlara değil, iki ya da üç basamaklı bloklara ayırmak birçok soruyu kısaltır:

- ABCD = 100 · AB + CD
- ABCD − CDAB = 99(AB − CD)
- ABAB = 100 · AB + AB = 101 · AB
- ABCABC = 1000 · ABC + ABC = 1001 · ABC = 7 · 11 · 13 · ABC
- AAA = 111 · A = 3 · 37 · A

Bu kalıplar özellikle bölünebilme sorularında işe yarar: ABAB her zaman 101'e, ABCABC her zaman 7, 11 ve 13'e, AAA her zaman 37'ye bölünür.

:::ornek Örnek 8 — Blok çözümleme ve bölünebilme
A ve B rakam, A ≠ 0 olmak üzere dört basamaklı ABAB sayılarından kaç tanesi 7 ile tam bölünür?

A) 12
B) 13
C) 14
D) 7
E) 9
---
ABAB = 101 · AB'dir. 101 asal sayıdır ve 7'ye bölünmez; bu nedenle ABAB'nin 7'ye bölünmesi için AB'nin 7'ye bölünmesi gerekir. İki basamaklı 7'nin katları 14, 21, …, 98'dir ve (98 − 14)/7 + 1 = 13 tanedir. Doğru cevap **B**.
:::

:::ornek Örnek 9 — Öncüllü yer değiştirme sorusu
AB ve BA iki basamaklı sayılardır.

I. AB + BA toplamı 11 ile tam bölünür.
II. AB − BA farkı 9 ile tam bölünür.
III. AB · BA çarpımı 99 ile tam bölünür.

ifadelerinden hangileri her zaman doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve II
D) I ve III
E) I, II ve III
---
I: AB + BA = 11(A + B) olduğundan her zaman 11'e bölünür. II: AB − BA = 9(A − B) olduğundan her zaman 9'a bölünür (A = B ise fark 0'dır, 0 da 9'a bölünür). III: 12 · 21 = 252 sayısı 99'a bölünmez; karşı örnek yeterlidir. Doğru cevap **C**.
:::

**Sınav ipucu:** Dört ya da altı basamaklı sayılarda tekrar eden bir blok görürseniz (ABAB, ABCABC) önce sayıyı blokla ifade edin. Bölünebilme sorularında 101, 1001 ve 111 çarpanları cevabı hemen verir.

## 5. Sayının Sağına ve Soluna Rakam Yazma

### Sağına yazma

Bir x sayısının sağına a rakamı yazılırsa x'in bütün rakamları bir basamak sola kayar, yani x 10 ile çarpılır; a ise birler basamağına yerleşir:

yeni sayı = 10x + a

Sağına iki basamaklı bir blok (ör. 25) yazılırsa yeni sayı 100x + 25 olur.

### Soluna yazma

n basamaklı bir x sayısının soluna a rakamı yazılırsa x'in rakamları yerinde kalır; a, (n + 1). basamağa yerleşir:

yeni sayı = a · 10ⁿ + x

İki basamaklı sayının soluna yazılan rakam yüzler basamağına, üç basamaklı sayının soluna yazılan rakam binler basamağına geçer.

:::ornek Örnek 10 — İki yana rakam yazma
İki basamaklı bir x sayısının hem soluna hem sağına 1 rakamı yazılarak dört basamaklı bir sayı elde ediliyor. Elde edilen sayı x'in 21 katına eşit olduğuna göre x kaçtır?

A) 81
B) 91
C) 71
D) 61
E) 51
---
Sağına 1 yazmak sayıyı 10x + 1 yapar; bu üç basamaklı sayının soluna 1 yazmak ise 1.000 ekler. Yeni sayı 1.000 + 10x + 1 = 1.001 + 10x'tir. Koşul 1.001 + 10x = 21x, yani 11x = 1.001 denklemini verir; x = 91 bulunur. Doğru cevap **B**.

Denetim: 1.911 = 21 · 91. Soluna yazılan rakamın basamak değerini x'in değil, sağına yazıldıktan sonraki üç basamaklı sayının basamak sayısı belirler.
:::

:::dikkat Sık yapılan hata: soluna yazmayı 10x + a sanmak
Sağına yazma ile soluna yazma sık karıştırılır. 47'nin sağına 3 yazmak 473 = 10 · 47 + 3 verir; soluna 3 yazmak ise 347 = 300 + 47 verir. Soluna yazmada x çarpılmaz, yalnızca a · 10ⁿ eklenir. Basamak sayısını yanlış sayıp 30 + 47 ya da 3.000 + 47 yazmak da yaygın bir hatadır: iki basamaklı sayının soluna yazılan rakam yüzler basamağına gelir.
:::

**Sınav ipucu:** Sağına ve soluna yazma sorularında yeni sayıyı küçük bir örnekle denetleyin: 47'nin sağına 3 → 473, soluna 3 → 347. Formülü bu örnekle doğruladıktan sonra denklemi kurun.

## 6. Rakam Değişimi ve Hata Problemleri

### Rakam değişiminin sayıya etkisi

Bir basamaktaki rakam k artarsa sayı k · (basamak değeri) kadar artar; k azalırsa o kadar azalır. Birden fazla basamak değiştiğinde değişimler ayrı ayrı hesaplanıp işaretleriyle toplanır.

| Değişim | Sayıya etkisi |
|---|---|
| Birler basamağı +4 | +4 |
| Onlar basamağı −3 | −30 |
| Yüzler basamağı +2 | +200 |
| Binler basamağı −1 | −1.000 |

### Yanlış okuma ve yanlış yazma

Bir öğrencinin işlem sırasında bir rakamı yanlış gördüğü sorularda **hata = (görülen rakam − gerçek rakam) × basamak değeri** formülü kullanılır. Hata pozitifse bulunan sonuç gerçekten büyüktür ve hata çıkarılarak doğru sonuca ulaşılır; negatifse eklenir. Çarpma işlemindeki hatalarda hata miktarı çarpanla birlikte büyür.

:::ornek Örnek 11 — Yer değiştirme ile azalma
Üç basamaklı bir sayının yüzler ve birler basamaklarındaki rakamlar yer değiştirildiğinde sayı 198 azalıyor. Bu sayının onlar basamağındaki rakam 5 ve rakamları toplamı 13 olduğuna göre sayı kaçtır?

A) 553
B) 355
C) 454
D) 652
E) 751
---
Sayı A5C olsun. Yer değiştirince C5A olur ve 99(A − C) = 198, yani A − C = 2'dir. Rakamlar toplamı A + 5 + C = 13 olduğundan A + C = 8'dir. İki denklem çözülürse A = 5, C = 3 bulunur; sayı 553'tür. Doğru cevap **A**.

Denetim: 553 − 355 = 198. 355 seçeneği sayının kendisi yerine yer değiştirmiş hâlini işaretleyen öğrenciyi yakalar.
:::

:::ornek Örnek 12 — Yanlış yazma
Bir öğrenci dört basamaklı bir sayıyı deftere yazarken binler basamağındaki 3 rakamını 5, birler basamağındaki 7 rakamını 1 olarak yazmıştır. Deftere yazılan sayı, gerçek sayıya göre nasıldır?

A) 1994 fazla
B) 2006 fazla
C) 1994 eksik
D) 2006 eksik
E) 206 fazla
---
Binler basamağında hata (5 − 3) · 1.000 = +2.000, birler basamağında hata (1 − 7) · 1 = −6'dır. Toplam hata 2.000 − 6 = +1.994'tür; yazılan sayı gerçek sayıdan 1.994 fazladır. Doğru cevap **A**.

2.006 seçenekleri birler basamağındaki hatanın yönünü ters alan öğrenciyi yakalar. Her basamak için "görülen − gerçek" farkını ayrı yazmak işaret hatasını önler.
:::

:::dikkat Sık yapılan hata: hatanın yönünü ters almak
"Öğrenci 4'ü 7 okuyarak toplamı 1.532 buldu" bilgisinde öğrenci sayıyı büyük görmüştür; bulduğu toplam gerçek toplamdan fazladır ve doğru toplam için fark çıkarılmalıdır. Aceleyle fark eklenirse sonuç iki kat hatalı olur. Hatayı her zaman "görülen − gerçek" biçiminde hesaplayıp işaretine göre düzeltin.
:::

**Sınav ipucu:** Hata problemlerinde önce hangi basamağın etkilendiğini, sonra hatanın yönünü belirleyin. Birden çok hata varsa basamak basamak bir tablo yapmak, işaret karışıklığını tamamen ortadan kaldırır.

## 7. Rakam Sayımı ve Basamak Sayısı

### Sayfa numaralandırma

1'den başlayarak ardışık sayılar yazıldığında kullanılan rakam sayısı basamak gruplarına göre hesaplanır:

| Aralık | Sayı adedi | Rakam sayısı |
|---|---|---|
| 1–9 | 9 | 9 |
| 10–99 | 90 | 180 |
| 100–999 | 900 | 2.700 |
| 1–99 toplam | 99 | 189 |
| 1–999 toplam | 999 | 2.889 |

Toplam rakam sayısı verilip sayfa sayısı istenirse önce tamamlanan gruplar çıkarılır, kalan rakam sayısı bir sonraki grubun basamak sayısına bölünür.

### Belirli bir rakamın kaç kez yazıldığı

Bir rakamın kaç kez kullanıldığı her basamak için ayrı ayrı sayılır. 55 gibi sayılarda rakam iki kez yazıldığından iki kez sayılır; basamak basamak sayım bunu kendiliğinden sağlar.

### Bir sayının basamak sayısı

a · 10ⁿ (1 ≤ a < 10) biçimindeki bir sayı n + 1 basamaklıdır. 2 ve 5'in kuvvetlerinin çarpımında eşit kuvvetler 10'un kuvvetini oluşturur; artan kuvvet katsayı olarak kalır.

:::ornek Örnek 13 — Sayfa sayısını bulma
Bir kitabın sayfaları 1'den başlanarak numaralandırılmış ve toplam 1.989 rakam kullanılmıştır. Kitap kaç sayfadır?

A) 600
B) 689
C) 700
D) 699
E) 599
---
1–99 arası sayfalar 189 rakam kullanır. Kalan 1.989 − 189 = 1.800 rakam üç basamaklı sayfalara aittir: 1.800/3 = 600 sayfa. Üç basamaklı sayfalar 100'den başladığından son sayfa 100 + 600 − 1 = 699'dur. Doğru cevap **D**.

600 seçeneği üç basamaklı sayfa adedini toplam sayfa sayısı sanan, 700 ise "−1" düzeltmesini unutan öğrenciyi yakalar.
:::

:::ornek Örnek 14 — Basamak sayısı
4¹⁵ · 5²⁸ sayısı kaç basamaklıdır?

A) 28
B) 29
C) 30
D) 43
E) 58
---
4¹⁵ = 2³⁰ olduğundan sayı 2³⁰ · 5²⁸ = 2² · (2²⁸ · 5²⁸) = 4 · 10²⁸'dir. Bu sayı 4'ün ardından 28 sıfırdan oluşur ve 29 basamaklıdır. Doğru cevap **B**.

43 seçeneği üsleri toplayan (15 + 28), 30 ise 2'nin üssünü basamak sayısı sanan öğrencinin değeridir.
:::

**Sınav ipucu:** Sayfa ve rakam sayımı sorularında 9, 189 ve 2.889 sayılarını ezbere bilmek büyük zaman kazandırır. Son adımda "ilk sayfa + adet − 1" düzeltmesini unutmayın.

## 8. Özet Tablo

| Kalıp | Sonuç |
|---|---|
| AB | 10A + B |
| ABC | 100A + 10B + C |
| AB + BA | 11(A + B) |
| AB − BA | 9(A − B) |
| ABC − CBA | 99(A − C) |
| AB + BC + CA | 11(A + B + C) |
| ABC + BCA + CAB | 111(A + B + C) |
| ABCD | 100 · AB + CD |
| ABAB | 101 · AB |
| ABCABC | 1001 · ABC |
| x'in sağına a | 10x + a |
| n basamaklı x'in soluna a | a · 10ⁿ + x |
| Rakam hatası | (görülen − gerçek) × basamak değeri |
| 1–99 arası rakam | 189 |

:::akilda Akılda kalsın
Basamak sorularının anahtarı çözümlemedir: harfleri basamak değerleriyle yazın, aynı harfleri toplayın ve rakam sınırıyla çözümü daraltın. Yer değiştirme sorularında 9, 11, 99 ve 111 katsayılarını doğrudan kullanın. "İki basamaklı" ifadesinin ilk rakamı sıfırdan farklı yaptığını, ortadaki rakamın ABC − CBA farkında yok olduğunu ve hata problemlerinde hatanın yönünü "görülen − gerçek" ile bulduğunuzu unutmayın.
:::

**Sınav ipucu:** Özet tablodaki kalıpları ezbere bilmek, çözümleme adımını atlamanızı sağlar. Sınavdan önce her satır için kendi örneğinizi yazarak kalıpları sınayın.

## 9. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Basamak değeri-sayı değeri:** Bir rakamın basamak değeri, iki rakamın basamak değerleri farkı ya da oranı sorulur.
2. **Çözümleme ile denklem:** "AB sayısı rakamları toplamının k katıdır" gibi koşullardan rakamlar bulunur.
3. **Yer değiştirme:** AB ± BA, ABC − CBA, döngüsel toplamlar; "kaç farklı sayı" ve "en büyük değer" biçiminde.
4. **Blok çözümleme:** Dört basamaklı yer değiştirme ve ABAB, ABCABC bölünebilmesi.
5. **Sağına-soluna yazma:** Yeni sayı ile eski sayı arasındaki ilişkiden sayı bulunur.
6. **Rakam değişimi ve hata:** Rakamı değişen sayının değişimi, yanlış okuma/yazma ile düzeltme.
7. **Rakam sayımı:** Sayfa numaralandırma, belirli bir rakamın kaç kez yazıldığı, basamak sayısı.
8. **Rakam koşullu en büyük-en küçük:** Farklı, tek, çift, sıralı rakam koşullarıyla.

### Zaman kazandıran stratejiler

- **Katsayıyı doğrudan yazma:** Yer değiştirme sorularında çözümleme yapmadan 9, 11, 99, 111 katsayısını kullanın.
- **Seçenek denemesi:** "AB sayısı kaçtır?" sorularında seçenekleri koşula yerleştirmek çoğu zaman denklem kurmaktan hızlıdır.
- **Bölme algoritması:** 9 · AB + C = 446 gibi denklemlerde 446'yı 9'a bölüp bölümü ve kalanı okuyun.
- **Tarama düzeni:** Bir rakamı diğerinin cinsinden yazıp küçükten büyüğe tarayın; rakam sınırına ulaşınca durun.

### Çalışma önerisi

- Önce çözümleme kalıplarını ve özet tablodaki katsayıları otomatikleştirin.
- Ardından "kaç farklı sayı" sorularına odaklanın; hata çoğunlukla sıfır koşulunda ve serbest kalan ortanca rakamda yapılır.
- Bu konuyu bitirdikten sonra Bölünebilme kurallarına geçin; rakamlar toplamı ve basamak değerleri o konunun da temelidir.

**Sınav ipucu:** Sayı basamakları sorusu TYT'de genellikle kısa bir çözümleme ve bir rakam taramasıyla biter. Çözümünüz uzun bir denklem sistemine dönüşüyorsa yer değiştirme katsayılarını ya da blok çözümlemeyi gözden kaçırıyor olabilirsiniz.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın sayılar öğrenme alanındaki doğal sayılar, basamak ve sayı değeri ile çözümleme içerikleri ve ÖSYM'nin YKS TYT Temel Matematik kapsamı (sayı basamakları) esas alınarak, yerleşik matematik bilgisi doğrultusunda özgün olarak hazırlanmıştır. Aynı içerik KPSS, ALES ve DGS sayısal bölümlerindeki rakam ve basamak problemleri için de geçerlidir. Sınav kapsamları ve soru dağılımları yıldan yıla değişebileceğinden güncel ÖSYM kılavuzu takip edilmelidir. Örnek soruların tamamı özgündür.
:::
