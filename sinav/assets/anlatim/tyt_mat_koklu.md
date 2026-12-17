:::bilgi Bu konuda neler öğreneceksiniz?
- Kök kavramını, çift ve tek dereceli köklerin tanım koşullarını ve kökü kesirli üs olarak yazmayı
- √(a²) = |a| ve ∛(a³) = a kurallarını, köklü ifadelerde işaret kararını
- Kök dışına çıkarma, kök içine alma ve köklü sayıları sadeleştirmeyi
- Köklü sayılarla dört işlemi; farklı dereceli kökleri çarpmayı
- Paydayı rasyonel yapmayı, eşlenik kavramını ve teleskopik toplamları
- İç içe kökleri √(a + b ± 2√(ab)) kalıbıyla açmayı; sonsuz iç içe kökleri
- Köklü sayıları sıralamayı, iki tam sayı arasındaki yerini bulmayı ve köklü denklemlerde yabancı kök denetimini
:::

Köklü sayılar, TYT Temel Matematik testinde her yıl düzenli olarak yer alan konulardan biridir; geometri sorularında (köşegen, yükseklik, Pisagor bağıntısı) ve ikinci dereceden denklemlerde de sürekli kullanılır. KPSS, ALES ve DGS'de ise sadeleştirme ve sıralama soruları biçiminde karşınıza çıkar. Konunun kuralları üslü sayılarla aynı temele dayanır: bir kök, kesirli bir üstür. Bu bakış açısını kazanan öğrenci ezberlemesi gereken kural sayısını yarıya indirir. Bu anlatımda her kuralı gerekçesiyle, en sık yapılan hatalarla ve sınav kalıplarıyla birlikte ele alacağız.

## 1. Kök Kavramı ve Tanım Koşulları

### Tanım

n ≥ 2 bir doğal sayı olmak üzere n. kuvveti a olan sayıya a'nın n. dereceden kökü denir ve ⁿ√a ile gösterilir. İkinci dereceden kök kısaca √a (karekök), üçüncü dereceden kök ∛a (küpkök) diye yazılır.

Kök, kesirli bir üstür:

ⁿ√a = a^(1/n) ve ⁿ√(aᵐ) = a^(m/n)

Bu eşitlik sayesinde üslü sayılardaki bütün çarpma, bölme ve kuvvet kuralları köklere de uygulanır.

### Çift ve tek dereceli kökler

| Kök derecesi | Kök içi koşulu | Sonucun işareti |
|---|---|---|
| Çift (√, ⁴√, ⁶√ …) | a ≥ 0 olmalı | Her zaman ≥ 0 |
| Tek (∛, ⁵√ …) | Her gerçek sayı | a ile aynı işaret |

Çift dereceli kökün içi negatif olamaz, çünkü hiçbir gerçek sayının çift kuvveti negatif değildir. Ayrıca çift dereceli kökün sonucu tanım gereği negatif olmayan sayıdır: √16 = 4'tür, ±4 değildir. x² = 16 denkleminin iki kökü (±4) vardır; ama √16 tek bir sayıdır.

### √(a²) = |a| kuralı

Çift dereceli kökte kuvvet ile kök birbirini götürürken mutlak değer oluşur: √(a²) = |a|, ⁴√(a⁴) = |a|. Tek dereceli kökte işaret korunur: ∛(a³) = a, ⁵√(a⁵) = a.

:::ornek Örnek 1 — Tanım ve işaret öncülleri
I. ∛(−27) = −3
II. √(−9) = −3
III. ⁴√16 = ±2

ifadelerinden hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve III
D) II ve III
E) I, II ve III
---
I doğrudur: tek dereceli kök negatif sayılarda tanımlıdır ve (−3)³ = −27'dir.

II yanlıştır: çift dereceli kökün içi negatif olamaz; √(−9) gerçek sayılarda tanımsızdır.

III yanlıştır: ⁴√16 = 2'dir. ±2, x⁴ = 16 denkleminin çözümleridir; kök sembolü yalnız negatif olmayan değeri gösterir.

Doğru cevap **A**.
:::

:::ornek Örnek 2 — Aralığa göre mutlak değer açma
1 < x < 3 olduğuna göre √((x − 1)²) + √((x − 3)²) ifadesinin eşiti aşağıdakilerden hangisidir?

A) 2x − 4
B) 2
C) 4 − 2x
D) −2
E) 2x
---
√((x − 1)²) = |x − 1| ve x > 1 olduğundan bu x − 1'dir. √((x − 3)²) = |x − 3| ve x < 3 olduğundan bu 3 − x'tir. Toplam (x − 1) + (3 − x) = 2 olur. Doğru cevap **B**.

İki kökü de x − 1 ve x − 3 diye açan öğrenci 2x − 4 sonucuna ulaşır; bu, √(a²) = a yanılgısının tipik sonucudur.
:::

:::dikkat Sık yapılan hata: √(a²) = a yazmak
√(a²) = a eşitliği yalnız a ≥ 0 iken doğrudur. a negatifse √(a²) = −a olur; örneğin √((−5)²) = √25 = 5. Bu hata özellikle √((3 − π)²), √((√2 − 2)²) gibi işareti ilk bakışta belli olmayan ifadelerde yapılır. Her zaman önce mutlak değer yazın, sonra içindeki ifadenin işaretine göre açın.
:::

**Sınav ipucu:** Köklü bir ifadede kök derecesini ilk iş olarak belirleyin: çiftse kök içi negatif olamaz ve kuvvet sadeleşince mutlak değer gelir; tekse işaret korunur. Bu tek ayrım, tanım ve işaret sorularının çoğunu çözer.

## 2. Kök Dışına Çıkarma, Kök İçine Alma ve Sadeleştirme

### Kök dışına çıkarma

Kök içindeki sayı, kök derecesine uygun tam kuvvet çarpanlarına ayrılır; tam kuvvet kök dışına çıkar:

- √72 = √(36 · 2) = 6√2
- √200 = √(100 · 2) = 10√2
- ∛54 = ∛(27 · 2) = 3∛2
- √(a⁵) = a²√a (a ≥ 0)

Kök içindeki sayıyı en büyük tam kare çarpanına göre ayırmak işlemi tek adımda bitirir. √72'yi √(4 · 18) diye ayırırsanız 2√18 elde edersiniz ve yeniden sadeleştirmeniz gerekir.

### Kök içine alma

Kök dışındaki pozitif katsayı, kök derecesi kadar kuvveti alınarak içeri girer: 3√2 = √(9 · 2) = √18 ve 2∛5 = ∛(8 · 5) = ∛40. Karşılaştırma sorularında bütün sayıları tek bir kök hâline getirmek için bu işlem kullanılır.

### Ondalık sayıların karekökü

Ondalık sayının karekökünde virgülden sonraki basamak sayısı yarıya iner: √0,09 = 0,3, √0,0049 = 0,07, √1,44 = 1,2. Basamak sayısı tekse (√0,4, √0,009) sonuç irrasyoneldir.

:::ornek Örnek 3 — Sadeleştirme
√200 − √98 + √8 işleminin sonucu kaçtır?

A) √110
B) 3√2
C) 5√2
D) 7√2
E) 19√2
---
Her terim en büyük tam kare çarpanına göre ayrılır: √200 = 10√2, √98 = 7√2, √8 = 2√2. Benzer terimler katsayılarıyla toplanır: 10√2 − 7√2 + 2√2 = 5√2. Doğru cevap **C**.

√110 seçeneği kök içlerini doğrudan toplayıp çıkaran (200 − 98 + 8) öğrencinin değeridir; köklerde bu işlem geçersizdir.
:::

:::ornek Örnek 4 — Kök içine alarak sıralama
a = 2√15, b = 3√7, c = 5√2 ve d = 4√3 sayılarının küçükten büyüğe doğru sıralanışı aşağıdakilerden hangisidir?

A) d < c < a < b
B) c < d < a < b
C) d < a < c < b
D) c < d < b < a
E) d < c < b < a
---
Katsayılar kök içine alınır: a = √60, b = √63, c = √50, d = √48. Kök içleri 48 < 50 < 60 < 63 olduğundan sıralama d < c < a < b'dir. Doğru cevap **A**.

Katsayılara bakarak c'yi (5) en büyük sanmak bu sorunun tuzağıdır; katsayı ile kök içi birlikte değerlendirilmelidir.
:::

**Sınav ipucu:** Sadeleştirmede 4, 9, 16, 25, 36, 49, 64, 81, 100, 121, 144 tam karelerini ve 8, 27, 64, 125 tam küplerini ezbere bilin. Kök içindeki sayıyı bu listedeki en büyük çarpana göre ayırın.

## 3. Köklü Sayılarla Dört İşlem

### Toplama ve çıkarma

Yalnızca kök derecesi ve kök içi aynı olan terimler toplanıp çıkarılabilir; bu terimler "benzer köklü terimler"dir: 4√5 + 2√5 = 6√5. Kök içleri farklıysa önce sadeleştirme denenir; yine farklı kalırsa toplam o hâliyle bırakılır (√2 + √3 sadeleşmez).

En kritik kural: **√a + √b ≠ √(a + b)** ve **√(a + b) ≠ √a + √b**. Örneğin √9 + √16 = 7 iken √25 = 5'tir.

### Çarpma ve bölme

Aynı dereceli köklerde (a, b ≥ 0):

- √a · √b = √(ab)
- √a / √b = √(a/b) (b > 0)
- (√a)² = a

Farklı dereceli köklerde kesirli üs kullanılır ya da kök dereceleri EKOK'a eşitlenir: √2 · ∛2 = 2^(1/2 + 1/3) = 2^(5/6) = ⁶√32.

:::ornek Örnek 5 — Tam kare ve çarpım
(√18 − √8)² + √32 · √2 işleminin sonucu kaçtır?

A) 8
B) 2
C) 12
D) 10
E) 18
---
Parantez içi sadeleştirilir: √18 − √8 = 3√2 − 2√2 = √2. Karesi (√2)² = 2'dir. √32 · √2 = √64 = 8'dir. Toplam 2 + 8 = 10'dur. Doğru cevap **D**.

Parantezi açarak (a − b)² = a² − 2ab + b² ile de çözülebilir: 18 − 2√144 + 8 = 26 − 24 = 2. Önce sadeleştirmek işlemi kısaltır.
:::

:::ornek Örnek 6 — Farklı dereceli köklerin çarpımı
√2 · ∛4 · ⁶√2 çarpımının eşiti aşağıdakilerden hangisidir?

A) 2
B) 2∛2
C) ∛4
D) 4
E) 2√2
---
Kesirli üslerle yazılır: √2 = 2^(1/2), ∛4 = 2^(2/3), ⁶√2 = 2^(1/6). Üsler toplanır: 1/2 + 2/3 + 1/6 = 3/6 + 4/6 + 1/6 = 8/6 = 4/3. Sonuç 2^(4/3) = 2 · 2^(1/3) = 2∛2'dir. Doğru cevap **B**.
:::

:::dikkat Sık yapılan hata: kökü toplama dağıtmak
√(a + b) = √a + √b ya da √a + √b = √(a + b) yazmak, köklü sayılardaki en yaygın hatadır. Kök çarpma ve bölmeye dağılır, toplama ve çıkarmaya dağılmaz. √(2 + 7/9) gibi ifadelerde önce kök içi tek bir kesre çevrilir: √(25/9) = 5/3. √(13² − 12²) ifadesi de 13 − 12 = 1 değil, √25 = 5'tir.
:::

**Sınav ipucu:** Köklü ifadelerle işlemde önce her terimi sadeleştirin, sonra benzer terimleri toplayın. Farklı dereceli kökleri gördüğünüzde hemen kesirli üse geçin; üslü sayı kuralları işi bitirir.

## 4. Paydayı Rasyonel Yapma ve Eşlenik

### Tek terimli payda

a/√b ifadesinde pay ve payda √b ile çarpılır: a/√b = a√b/b. Örnek: 10/√5 = 10√5/5 = 2√5. Payda ⁿ√(bᵏ) ise ⁿ√(bⁿ⁻ᵏ) ile genişletilir: 1/∛2 = ∛4/2.

### İki terimli payda ve eşlenik

√a + √b ifadesinin eşleniği √a − √b'dir (ve tersi). Eşlenik çarpımı iki kare farkı özdeşliğinden kökleri yok eder:

(√a + √b)(√a − √b) = a − b

Bu nedenle c/(√a + √b) ifadesi eşlenikle genişletilir: c(√a − √b)/(a − b). Payda sayısı a − b, payla sadeleşecek biçimde seçildiğinde sonuç çok temiz çıkar.

### Teleskopik toplam

1/(√(k + 1) + √k) = √(k + 1) − √k'dir, çünkü eşlenik çarpımının değeri (k + 1) − k = 1'dir. Böyle terimlerin toplamında ara terimler birbirini götürür ve yalnız ilk ve son terimler kalır.

:::ornek Örnek 7 — Eşlenikle iki kesir
2/(√5 − √3) − 3/(√5 + √2) işleminin sonucu aşağıdakilerden hangisidir?

A) √3 − √2
B) 2√5
C) √3 + √2
D) √5
E) √2
---
İlk kesir √5 + √3 ile genişletilir: payda 5 − 3 = 2 olur ve 2(√5 + √3)/2 = √5 + √3 bulunur. İkinci kesir √5 − √2 ile genişletilir: payda 5 − 2 = 3 olur ve 3(√5 − √2)/3 = √5 − √2 bulunur. Fark (√5 + √3) − (√5 − √2) = √3 + √2'dir. Doğru cevap **C**.

İkinci kesri çıkarırken parantezin işaretini dağıtmayı unutan öğrenci √3 − √2 sonucuna ulaşır.
:::

:::ornek Örnek 8 — Teleskopik toplam
1/(√3 + √1) + 1/(√5 + √3) + 1/(√7 + √5) + … + 1/(√49 + √47) toplamı kaçtır?

A) 3
B) 6
C) 7
D) 24
E) √47
---
Kök içleri arasındaki fark 2'dir; eşlenikle genişletilen her terim (√(k + 2) − √k)/2 olur. Toplam [(√3 − √1) + (√5 − √3) + … + (√49 − √47)]/2 biçimine gelir ve ara terimler birbirini götürür: (√49 − √1)/2 = (7 − 1)/2 = 3. Doğru cevap **A**.

6 seçeneği eşlenik çarpımının 2 olduğunu unutup paydayı 1 alan öğrencinin değeridir. Teleskopik toplamlarda kök içleri arasındaki farkı mutlaka kontrol edin.
:::

**Sınav ipucu:** Paydada iki terimli köklü ifade gördüğünüzde eşleniği yazın ve payda değerini (a − b) önceden hesaplayın. Bu değer genellikle paydaki katsayıyla aynıdır ve sonuç tek adımda sadeleşir.

## 5. İç İçe Kökler ve Sonsuz Kökler

### √(a + b ± 2√(ab)) kalıbı

(√a ± √b)² = a + b ± 2√(ab) özdeşliğinden şu kural çıkar (a > b ≥ 0):

√(a + b + 2√(ab)) = √a + √b
√(a + b − 2√(ab)) = √a − √b

Uygulama adımları: iç kökün önünde 2 katsayısını oluştur (√24 = 2√6, 4√5 = 2√20), toplamı dıştaki sayıya, çarpımı iç kökün içine eşit olan iki sayıyı bul, eksi durumunda büyük sayının kökünü önce yaz.

:::ornek Örnek 9 — 2 katsayısını oluşturma
√(9 + 4√5) ifadesinin eşiti aşağıdakilerden hangisidir?

A) √5 − 2
B) √5 + 4
C) 3 + √5
D) 2√5 + 1
E) 2 + √5
---
4√5 = 2 · 2√5 = 2√20 yazılır. Toplamı 9, çarpımı 20 olan sayılar 5 ve 4'tür. √(9 + 2√20) = √5 + √4 = √5 + 2'dir. Doğru cevap **E**.

Denetim: (2 + √5)² = 4 + 5 + 4√5 = 9 + 4√5. 4'ü kök içinde bırakıp √4 yerine 4 yazan öğrenci √5 + 4 seçeneğine yönelir.
:::

:::ornek Örnek 10 — Artı ve eksi birlikte
√(5 − √24) + √(5 + √24) işleminin sonucu aşağıdakilerden hangisidir?

A) 2√2
B) 2√3
C) √10
D) 2√6
E) 4
---
√24 = 2√6 yazılır. Toplamı 5, çarpımı 6 olan sayılar 3 ve 2'dir. √(5 − 2√6) = √3 − √2 ve √(5 + 2√6) = √3 + √2 olur. Toplam (√3 − √2) + (√3 + √2) = 2√3'tür. Doğru cevap **B**.

√10 seçeneği kök içlerini toplayıp (5 + 5 = 10) tek kök yazan öğrenciyi yakalar.
:::

### Sonsuz iç içe kökler

Sonsuz tekrar eden bir kökte ifadenin değerine x denir ve tekrar eden kısım yine x ile yazılır:

- x = √(a + x) ise x² − x − a = 0. a ardışık iki sayının çarpımı ise (a = n(n + 1)) sonuç n + 1'dir.
- x = √(a − x) ise x² + x − a = 0. a = n(n + 1) ise sonuç n'dir.
- x = √(a · x) ise x = a'dır.

Karekök negatif olamayacağından ikinci dereceden denklemin negatif kökü atılır.

:::ornek Örnek 11 — Eksi işaretli sonsuz kök
√(20 − √(20 − √(20 − …))) ifadesinin değeri kaçtır?

A) 5
B) 2√5
C) −5
D) 4
E) √19
---
Değer x olsun: x = √(20 − x). Kare alınırsa x² + x − 20 = 0, (x + 5)(x − 4) = 0 bulunur. Kök pozitif olmalı; x = 4'tür. Doğru cevap **D**.

Kısa yol: 20 = 4 · 5 ve işaret eksi olduğundan küçük olan 4 cevaptır. Artı işaretli olsaydı cevap 5 olurdu; 5 seçeneği iki kalıbı karıştıran öğrenciyi yakalar.
:::

:::dikkat Sık yapılan hata: eksi işaretli iç içe kökte sırayı ters yazmak
√(8 − 2√15) ifadesini √3 − √5 diye yazmak negatif bir sayı verir; oysa karekökün sonucu negatif olamaz. Doğrusu √5 − √3'tür. Benzer biçimde sonsuz köklerde ikinci dereceden denklemin negatif kökünü cevap olarak almak (−5 gibi) aynı ilkeyi ihlal eder. Kök sonucu her zaman sıfır ya da pozitiftir.
:::

**Sınav ipucu:** İç içe kökte ilk hamle iç kökün önüne 2 getirmektir. Sonsuz kökte ise önce işarete bakın: artıda ardışık çarpanların büyüğü, eksi işaretinde küçüğü, çarpımlı yapıda kök içindeki sayı cevaptır.

## 6. Köklü Sayılarda Sıralama ve Yaklaşık Değer

### Sıralama yöntemleri

1. **Kök içine alma:** Aynı dereceli köklerde katsayıyı içeri alıp kök içlerini karşılaştırın.
2. **Dereceleri eşitleme:** Farklı dereceli köklerde dereceleri EKOK'a eşitleyin: √2 = ⁶√8, ∛3 = ⁶√9.
3. **Eşlenikle kesre çevirme:** √a − √b farklarında, kök içleri arasındaki fark eşitse eşlenikle kesre çevirin; payı eşit kesirlerde paydası büyük olan küçüktür. Bu yüzden √(n + 1) − √n farkı n büyüdükçe küçülür.

### Tam sayılar arasında yer

√n'nin hangi iki ardışık tam sayı arasında olduğunu bulmak için n'nin arasında kaldığı ardışık iki tam kare bulunur: 25 < 30 < 36 olduğundan 5 < √30 < 6. Katsayılı köklerde önce katsayı içeri alınır: 3√7 = √63 ve 7 < √63 < 8.

:::ornek Örnek 12 — Köklü farkları sıralama
a = √11 − √10, b = √10 − 3 ve c = √12 − √11 sayılarının küçükten büyüğe doğru sıralanışı aşağıdakilerden hangisidir?

A) a < b < c
B) c < a < b
C) b < a < c
D) c < b < a
E) a < c < b
---
3 = √9 olduğundan üç farkta da kök içleri arasındaki fark 1'dir. Eşlenikle a = 1/(√11 + √10), b = 1/(√10 + √9), c = 1/(√12 + √11) olur. Paydalar √10 + √9 < √11 + √10 < √12 + √11 sıralamasındadır. Paydası büyük olan kesir küçük olduğundan c < a < b'dir. Doğru cevap **B**.
:::

:::ornek Örnek 13 — Aradaki tam sayılar
√30 ile √300 arasında kaç tam sayı vardır?

A) 11
B) 13
C) 12
D) 270
E) 10
---
25 < 30 < 36 olduğundan 5 < √30 < 6; 289 < 300 < 324 olduğundan 17 < √300 < 18'dir. Aradaki tam sayılar 6, 7, …, 17'dir ve 17 − 6 + 1 = 12 tanedir. Doğru cevap **C**.

270 seçeneği kök içlerinin farkını alan öğrenciyi yakalar. Terim sayısında "+1"i unutan öğrenci 11 bulur.
:::

**Sınav ipucu:** Sıralama sorularında ilk bakışta hangi yöntemin uygun olduğuna karar verin: katsayılı kökler için kök içine alma, farklı dereceler için EKOK, farklar için eşlenik. Yöntem seçildiğinde soru birkaç saniyede biter.

## 7. Tanım Kümesi ve Köklü Denklemler

### Tanım koşulları

Bir ifadenin gerçek sayı olması için:

- Çift dereceli kökün içi ≥ 0 olmalıdır.
- Paydadaki çift dereceli kökün içi > 0 olmalıdır (payda sıfır olamaz).
- Tek dereceli kök hiçbir koşul getirmez; ama paydadaysa kök içi 0 olamaz.

Birden fazla koşul varsa koşullar kesiştirilir.

### Köklü denklemler ve yabancı kök

√(f(x)) = g(x) denkleminde iki tarafın karesi alınır. Kare alma işlemi yeni çözümler üretebilir; bu yüzden bulunan her kök ilk denklemde denenir. g(x) < 0 yapan kökler geçersizdir, çünkü karekök negatif olamaz. Bu geçersiz köklere **yabancı kök** denir.

:::ornek Örnek 14 — Yabancı kök
√(2x + 3) = x denkleminin çözüm kümesi aşağıdakilerden hangisidir?

A) {−1}
B) {1}
C) {−1, 3}
D) {3}
E) {9}
---
Kare alınırsa 2x + 3 = x², yani x² − 2x − 3 = 0 ve (x − 3)(x + 1) = 0 bulunur. Adaylar 3 ve −1'dir. x = −1 için sol taraf √1 = 1, sağ taraf −1'dir; eşitlik sağlanmaz. x = 3 için √9 = 3 sağlanır. Çözüm kümesi {3}'tür. Doğru cevap **D**.

{−1, 3} seçeneği kare almadan sonra denetim yapmayan öğrenciyi yakalar.
:::

:::ornek Örnek 15 — Tanım kümesi
√(x − 4) / ⁴√(10 − x) ifadesini gerçek sayı yapan kaç farklı x tam sayısı vardır?

A) 5
B) 6
C) 7
D) 4
E) 3
---
Paydaki karekök için x − 4 ≥ 0, yani x ≥ 4. Paydadaki dördüncü dereceden kök çift derecelidir ve paydadadır: 10 − x > 0, yani x < 10. Tam sayılar 4, 5, 6, 7, 8, 9'dur; 6 tanedir. Doğru cevap **B**.

10'u da sayan öğrenci 7 bulur; ama x = 10 için payda ⁴√0 = 0 olur ve ifade tanımsızdır.
:::

**Sınav ipucu:** Köklü denklemde cevabı işaretlemeden önce bulduğunuz her kökü ilk denklemde deneyin; seçeneklerde yabancı kökü de içeren bir küme mutlaka bulunur. Tanım kümesi sorularında paydadaki kök için eşitliğin kalktığını unutmayın.

## 8. Özet Tablo

| Kural | İfade |
|---|---|
| Kesirli üs | ⁿ√(aᵐ) = a^(m/n) |
| Çift dereceli kök | Kök içi ≥ 0, sonuç ≥ 0 |
| Tek dereceli kök | Her gerçek sayıda tanımlı |
| Kare ve kök | √(a²) = ∣a∣; ∛(a³) = a |
| Kök dışına çıkarma | √72 = 6√2 |
| Kök içine alma | 3√2 = √18 |
| Toplama | Yalnız benzer terimler: 5√3 − 3√3 = 2√3 |
| Çarpma ve bölme | √a · √b = √(ab); √a / √b = √(a/b) |
| Yanılgı | √(a + b) ≠ √a + √b |
| Eşlenik | (√a − √b)(√a + √b) = a − b |
| İç içe kök | √(a + b ± 2√(ab)) = √a ± √b |
| Sonsuz kök (artı) | √(n(n + 1) + …) = n + 1 |
| Sonsuz kök (eksi) | √(n(n + 1) − …) = n |
| Sonsuz kök (çarpım) | √(a√(a…)) = a |
| Köklü denklem | Kare al, yabancı kökü ele |

:::akilda Akılda kalsın
Kök, kesirli bir üstür; üslü sayı kurallarının hepsi köklere de uygulanır. Çift dereceli kökte iç negatif olamaz, sonuç negatif olamaz ve √(a²) = |a|'dır. Kök çarpma ve bölmeye dağılır, toplama ve çıkarmaya dağılmaz. Paydada iki terimli kök varsa eşlenikle genişletin; iç içe kökte önce 2 katsayısını oluşturun; köklü denklemde yabancı kökü eleyin.
:::

**Sınav ipucu:** Özet tabloyu son tekrarda sesli okuyun ve her satır için kendi örneğinizi yazın. "√(a + b) ≠ √a + √b" ve "√(a²) = ∣a∣" satırları, köklü sayılarda kaybedilen puanların çoğunu tek başına açıklar.

## 9. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Sadeleştirme ve dört işlem:** Kök dışına çıkarıp benzer terimleri toplama; tam kare açılımı.
2. **Mutlak değerle açma:** √((a − b)²) ifadelerini aralık bilgisiyle açma; √(a²) ile ∛(a³) farkı.
3. **Paydayı rasyonel yapma:** Tek ve iki terimli paydalar, eşlenik paydalı kesirlerin toplamı, teleskopik toplamlar.
4. **İç içe kök:** √(a + b ± 2√(ab)) kalıbı; 2 katsayısının oluşturulması.
5. **Sonsuz kök:** Artı, eksi ve çarpım kalıpları.
6. **Sıralama:** Kök içine alma, derece eşitleme, eşlenikle kesre çevirme.
7. **Tam sayı arası ve tanım kümesi:** Kökün yerini bulma; ifadeyi tanımlı yapan tam sayılar.
8. **Köklü denklem:** Kare alma ve yabancı kök denetimi.

### Zaman kazandıran stratejiler

- **Yaklaşık değer denetimi:** √2 ≈ 1,41, √3 ≈ 1,73, √5 ≈ 2,24 değerleriyle seçenekleri hızla sınayın; bu değerler yanlış seçeneklerin çoğunu eler.
- **Kesirli üse geçiş:** Farklı dereceli kökler ve iç içe kökler (√(2√(2√2)) gibi) için en güvenli yoldur.
- **Eşlenik refleksi:** Paydada iki terimli kök, x + 1/x biçiminde ifade ya da köklü farkların sıralaması gördüğünüzde eşleniği düşünün.
- **Seçenekten denetim:** İç içe kök sorularında seçeneklerin karesini almak, kalıbı uygulamaktan bazen daha hızlıdır.

### Çalışma önerisi

- 1'den 20'ye kadar sayıların karelerini ve 1'den 10'a kadar küplerini ezbere bilin.
- Eşlenik ve iç içe kök sorularından bol miktarda çözün; TYT'de en sık gelen kalıplar bunlardır.
- Bu konuyu Üslü Sayılar ile birlikte tekrar edin; ardından Çarpanlara Ayırma ve İkinci Dereceden Denklemler konularına geçin. Geometride köşegen ve yükseklik hesaplarında köklü sayılarla sürekli çalışacaksınız.

**Sınav ipucu:** TYT'de köklü sayılar sorusu genellikle bir dakika içinde çözülecek biçimde tasarlanır. Uzun bir hesaba girdiyseniz durun ve şu üç soruyu sorun: Sadeleştirdim mi? Eşlenik işe yarar mı? Kesirli üse geçebilir miyim?

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın sayılar öğrenme alanındaki köklü ifadeler ve köklü ifadelerle işlemler içerikleri ile ÖSYM'nin YKS TYT Temel Matematik kapsamı (köklü sayılar) esas alınarak, yerleşik matematik bilgisi doğrultusunda özgün olarak hazırlanmıştır. Aynı içerik KPSS, ALES ve DGS sayısal bölümlerindeki köklü ifade soruları için de geçerlidir. Sınav kapsamları ve soru dağılımları yıldan yıla değişebileceğinden güncel ÖSYM kılavuzu takip edilmelidir. Örnek soruların tamamı özgündür.
:::
