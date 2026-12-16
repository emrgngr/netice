:::bilgi Bu konuda neler öğreneceksiniz?
- Tam kare sayılar ile karekökleri arasındaki ilişki
- Tam kare olmayan bir sayının karekökünün hangi iki doğal sayı arasında olduğu ve yaklaşık değeri
- Kareköklü bir ifadeyi a√b biçiminde yazma ve katsayıyı kök içine alma
- Kareköklü ifadelerle çarpma, bölme, toplama ve çıkarma
- Kareköklü bir ifadeyi doğal sayı yapan çarpanlar
- Ondalık ifadelerin karekökü
- Gerçek sayılar: rasyonel ve irrasyonel sayılar
:::

Kareköklü ifadeler, LGS'de en çok **geometri ile birlikte** sorulan konudur: kare alanından kenar ve çevre bulma, kare parçalardan oluşan şekillerin çevresi, dik üçgende kenar hesabı. Bu yüzden konuyu yalnız işlem kuralı olarak değil, **"alanı verilen karenin kenarı"** fikriyle birlikte öğrenmek gerekir. Anlatım boyunca bu bağı sürekli kuracağız.

## 1. Tam Kare Sayılar ve Karekök

Bir doğal sayının kendisiyle çarpımına **tam kare sayı** denir. Bu sayılar, kenar uzunluğu doğal sayı olan karelerin alanlarıdır.

| n | n² | n | n² |
|---|---|---|---|
| 1 | 1 | 11 | 121 |
| 2 | 4 | 12 | 144 |
| 3 | 9 | 13 | 169 |
| 4 | 16 | 14 | 196 |
| 5 | 25 | 15 | 225 |
| 6 | 36 | 16 | 256 |
| 7 | 49 | 17 | 289 |
| 8 | 64 | 18 | 324 |
| 9 | 81 | 19 | 361 |
| 10 | 100 | 20 | 400 |

Bu tabloyu ezbere bilmek, konunun bütün sorularında zaman kazandırır.

**Karesi a olan negatif olmayan sayıya a'nın karekökü denir** ve √a ile gösterilir. √ işaretine **kök işareti**, altındaki sayıya **kök içi** denir.

- √49 = 7, çünkü 7² = 49.
- √225 = 15, çünkü 15² = 225.
- √0 = 0, √1 = 1.

(−7)² de 49'dur; ancak √49 yalnız **7**'dir. Karekök sembolü her zaman negatif olmayan sonucu gösterir. Negatif sayıların karekökü 8. sınıf düzeyinde tanımlı değildir; √(−4) gibi bir ifadeyle işlem yapılmaz.

### Kare alma ve karekök alma ters işlemlerdir

- (√a)² = a (a ≥ 0): (√13)² = 13.
- a ≥ 0 için √(a²) = a: √(9²) = 9.
- Alanı A olan karenin kenar uzunluğu √A'dır; kenarı a olan karenin alanı a²'dir.

:::ornek Örnek 1 — Kare alanından çevre
Bir parktaki kare biçimli üç çim alanının alanları 49 m², 64 m² ve 121 m²'dir. Bu üç alanın her birinin çevresine tek sıra çit çekilecektir. Toplam kaç metre çit gerekir?

A) 26
B) 52
C) 78
D) 104
E) 234
---
Kenarlar: √49 = 7 m, √64 = 8 m, √121 = 11 m.

Çevreler: 4 · 7 = 28, 4 · 8 = 32, 4 · 11 = 44. Toplam 28 + 32 + 44 = **104 m.**

Kısa yol: 4 · (7 + 8 + 11) = 4 · 26 = 104. 26 seçeneği yalnız kenarları toplayan öğrencinin cevabıdır; 234 ise alanları toplar. **Doğru cevap: D.**
:::

**Sınav ipucu:** LGS'de "alanı ... olan kare" ifadesini gördüğünüz anda kenarı √alan olarak yazın. Soruların çoğu bu ilk adımdan sonra basit bir çevre ya da uzunluk hesabına dönüşür.

## 2. Tam Kare Olmayan Sayıların Karekökü: Tahmin

Tam kare olmayan bir sayının karekökü bir doğal sayı değildir; ama **hangi iki ardışık doğal sayı arasında** olduğunu bulabiliriz. Yöntem: sayıdan küçük en büyük tam kareyi ve sayıdan büyük en küçük tam kareyi bulmak.

**n² < a < (n + 1)² ise n < √a < n + 1'dir.**

- 25 < 30 < 36 → 5 < √30 < 6
- 64 < 70 < 81 → 8 < √70 < 9
- 100 < 110 < 121 → 10 < √110 < 11

### Hangi sayıya daha yakın?

Kök içinin iki tam kareye olan uzaklıklarına bakılır. √30 için: 30 − 25 = 5, 36 − 30 = 6. 30, 25'e biraz daha yakın olduğu için √30, 5'e biraz daha yakındır (yaklaşık 5,48). √48 için: 48, 49'a çok yakındır; √48 ≈ 6,93.

Bu yaklaşım kaba bir tahmindir; daha hassas değerler için ondalıklı sayının karesi alınarak deneme yapılır: 5,4² = 29,16 ve 5,5² = 30,25 → √30, 5,4 ile 5,5 arasındadır.

Sınavlarda sık kullanılan yaklaşık değerler: **√2 ≈ 1,41; √3 ≈ 1,73; √5 ≈ 2,24.**

:::ornek Örnek 2 — Aralıkta kalan doğal sayılar
x bir doğal sayı olmak üzere 5 < √x < 6 eşitsizliğini sağlayan kaç farklı x değeri vardır?

A) 9
B) 10
C) 11
D) 12
E) 36
---
Eşitsizliğin bütün tarafları pozitif olduğu için kareleri alınabilir: 25 < x < 36.

x değerleri 26, 27, ..., 35'tir: 35 − 26 + 1 = **10 tane.**

25 ve 36'yı da sayan öğrenci 12'yi, yalnız birini sayan 11'i işaretler; oysa √25 = 5 ve √36 = 6 olduğundan "arasında" koşulunu sağlamazlar. **Doğru cevap: B.**
:::

:::ornek Örnek 3 — Sayı doğrusunda konum
Bir sayı doğrusunda K noktası √52, L noktası √95 sayısını göstermektedir. K ile L arasında kaç tam sayı vardır?

A) 1
B) 2
C) 3
D) 4
E) 43
---
49 < 52 < 64 → 7 < √52 < 8. 81 < 95 < 100 → 9 < √95 < 10.

K, 7 ile 8 arasında; L, 9 ile 10 arasındadır. Aradaki tam sayılar **8 ve 9**'dur: 2 tane.

43 seçeneği 95 − 52 farkıdır ve kök içlerindeki tam sayıları sayar; bu, sayı doğrusundaki konumla ilgili değildir. 7'yi ya da 10'u da sayan öğrenci 3'ü işaretler. **Doğru cevap: B.**
:::

**Sınav ipucu:** "Arasında kaç tam sayı" ve "en yakın tam sayı" soruları için 1'den 20'ye kadar karelerin listesi yeterlidir. Kök içini iki komşu tam kare arasına sıkıştırın, sonra sınırları dikkatle değerlendirin.

## 3. Kareköklü İfadeyi a√b Biçiminde Yazma

Çarpımın karekökü, çarpanların kareköklerinin çarpımıdır: √(a · b) = √a · √b. Bu özellik sayesinde kök içindeki **tam kare çarpan** kök dışına çıkarılabilir:

**√(a² · b) = a√b**

Yöntem: Kök içindeki sayının **en büyük tam kare çarpanını** bulun.

| İfade | Ayrıştırma | Sonuç |
|---|---|---|
| √8 | √(4 · 2) | 2√2 |
| √12 | √(4 · 3) | 2√3 |
| √18 | √(9 · 2) | 3√2 |
| √27 | √(9 · 3) | 3√3 |
| √48 | √(16 · 3) | 4√3 |
| √50 | √(25 · 2) | 5√2 |
| √72 | √(36 · 2) | 6√2 |
| √75 | √(25 · 3) | 5√3 |
| √98 | √(49 · 2) | 7√2 |
| √200 | √(100 · 2) | 10√2 |

En büyük tam kare çarpanı hemen göremezseniz asal çarpanlara ayırın: 72 = 2³ · 3² = (2 · 3)² · 2 → √72 = 6√2. Çift üslü kısım dışarı, kalan içeride kalır. Bu, "Çarpanlar ve Katlar" ünitesiyle kurulan doğrudan bir bağdır.

### Katsayıyı kök içine alma

Ters yönde, kök dışındaki katsayı **karesi alınarak** kök içine girer:

**a√b = √(a² · b)**

3√5 = √(9 · 5) = √45; 4√2 = √(16 · 2) = √32.

Bu işlemin asıl kullanım alanı **karşılaştırma**dır: Farklı katsayılı kökleri tek bir kök hâline getirince büyüklük sırası kök içlerinden okunur.

:::ornek Örnek 4 — Karşılaştırma
a = 4√2, b = 2√7, c = 3√3 ve d = 5 sayılarının küçükten büyüğe sıralanışı aşağıdakilerden hangisidir?

A) c < d < b < a
B) d < c < b < a
C) a < b < c < d
D) c < b < d < a
E) b < c < d < a
---
Katsayıları içeri alalım: a = √(16 · 2) = √32; b = √(4 · 7) = √28; c = √(9 · 3) = √27; d = √25.

Kök içleri: 25 < 27 < 28 < 32 → **d < c < b < a.**

d = 5'i, köksüz olduğu için en büyük ya da en küçük sanmak yerine onu da √25 olarak yazmak gerekir. Yalnız katsayılara (4, 2, 3) bakan öğrenci hiçbir seçeneğe ulaşamaz ya da yanlış sıralar. **Doğru cevap: B.**
:::

:::dikkat Katsayıyı içeri alırken karesini almayı unutmayın
3√2 = √6 yazmak çok sık yapılan bir hatadır. Doğrusu 3√2 = √(3² · 2) = √18'dir. Sağlama yapmak kolaydır: √6 ≈ 2,45 iken 3√2 ≈ 3 · 1,41 = 4,23'tür. Benzer şekilde dışarı çıkarırken de karekökü alınır: √50'de 25 dışarıya 5 olarak çıkar, 25 olarak değil.
:::

**Sınav ipucu:** Sıralama sorularında bütün sayıları √(...) biçimine getirin; köksüz tam sayıları da (5 = √25 gibi) unutmayın. Bu yöntem, sıralamayı basit bir doğal sayı sıralamasına çevirir.

## 4. Kareköklü İfadelerle Çarpma ve Bölme

a, b ≥ 0 olmak üzere:

**√a · √b = √(a · b)**

**√a ÷ √b = √(a ÷ b) (b ≠ 0)**

**√a · √a = a**

Katsayılı ifadelerde katsayılar kendi arasında, kök içleri kendi arasında işleme girer:

- 2√3 · 5√2 = (2 · 5)√(3 · 2) = 10√6
- 3√5 · 2√5 = 6 · 5 = 30
- 12√10 ÷ 4√2 = (12 ÷ 4)√(10 ÷ 2) = 3√5
- √50 ÷ √2 = √25 = 5

Sonuç her zaman **en sade biçime** getirilmelidir: √6 · √8 = √48 = 4√3.

:::ornek Örnek 5 — Dikdörtgenin alanı
Kenar uzunlukları √24 cm ve √54 cm olan dikdörtgen biçimindeki bir fotoğrafın alanı kaç santimetrekaredir?

A) 6√6
B) 12√6
C) 30
D) 36
E) 78
---
Alan = √24 · √54 = √(24 · 54) = √1 296 = 36 cm².

Daha kolay yol: √24 = 2√6, √54 = 3√6 → 2√6 · 3√6 = 6 · 6 = **36.**

12√6 seçeneği √6 · √6'yı √6 sanan öğrencinin cevabıdır; 78 ise kök içlerini toplayan öğrenciden gelir (24 + 54). Önce sadeleştirmek, büyük sayılarla uğraşmayı önler. **Doğru cevap: D.**
:::

**Sınav ipucu:** Çarpma sorularında önce her kökü a√b biçimine getirin; çoğu zaman aynı kök (√6 · √6 gibi) ortaya çıkar ve sonuç bir doğal sayı olur. LGS'deki alan soruları genellikle böyle "güzel" sonuçlar verecek biçimde kurgulanır.

## 5. Kareköklü İfadelerle Toplama ve Çıkarma

Toplama ve çıkarmada yalnız **kök içleri aynı olan (benzer)** terimler birleştirilir; kök içi değişmez, katsayılar toplanır ya da çıkarılır:

**x√a + y√a = (x + y)√a**

- 4√3 + 2√3 = 6√3
- 7√5 − √5 = 6√5
- 2√2 + 3√3 sadeleşmez; böyle kalır.

Farklı görünen kökler a√b biçimine getirildikten sonra benzer hâle gelebilir:

√8 + √18 + √50 = 2√2 + 3√2 + 5√2 = 10√2

:::dikkat Toplamın karekökü, kareköklerin toplamı değildir
√(9 + 16) = √25 = 5, oysa √9 + √16 = 3 + 4 = 7. Benzer şekilde √2 + √3 ≠ √5'tir (yaklaşık değerler 3,14 ile 2,24). Çarpma ve bölmede kök içleri birleşir, **toplama ve çıkarmada birleşmez.** Bu fark, LGS'deki öncüllü soruların en sık kullanılan tuzağıdır.
:::

:::ornek Örnek 6 — Benzer köklere getirme
√45 + √20 − √80 işleminin sonucu aşağıdakilerden hangisidir?

A) √5
B) 2√5
C) 3√5
D) √−15
E) 9√5
---
√45 = √(9 · 5) = 3√5; √20 = √(4 · 5) = 2√5; √80 = √(16 · 5) = 4√5.

3√5 + 2√5 − 4√5 = (3 + 2 − 4)√5 = **√5.**

Kök içlerini doğrudan toplayıp çıkaran öğrenci √(45 + 20 − 80) = √(−15) gibi anlamsız bir ifadeye ulaşır; bu, yöntemin yanlış olduğunun açık işaretidir. 9√5 ise son terimi toplayan öğrencinin cevabıdır. **Doğru cevap: A.**
:::

:::ornek Örnek 7 — Şekil çevresi
Alanları 8 cm² ve 32 cm² olan iki kare, birer kenarları aynı doğru üzerinde olacak ve birbirine değecek biçimde yan yana konuyor. Oluşan şeklin çevresi kaç santimetredir?

A) 12√2
B) 16√2
C) 20√2
D) 24√2
E) 40
---
Kenarlar: √8 = 2√2, √32 = 4√2.

İki karenin çevreleri toplamı: 4 · 2√2 + 4 · 4√2 = 8√2 + 16√2 = 24√2.

Küçük kare büyük karenin yanına konduğunda küçük karenin bir kenarı (2√2) ve büyük karenin bu kenara değen kısmı (2√2) şeklin içinde kalır; çevreden 2 · 2√2 = 4√2 çıkar: 24√2 − 4√2 = **20√2.**

Kısa yol: Basamaklı şeklin çevresi = 2 · (toplam genişlik + en büyük yükseklik) = 2 · (6√2 + 4√2) = 20√2. Çevreleri doğrudan toplayan öğrenci 24√2'yi işaretler. **Doğru cevap: C.**
:::

**Sınav ipucu:** Kare parçalardan oluşan şekillerin çevresinde iki yol vardır: çevreleri toplayıp ortak kenarları iki kez çıkarmak ya da şeklin dış sınırını tek tek dolaşmak. İkisini birden yapıp karşılaştırmak, en güvenli sağlamadır.

## 6. Kareköklü İfadeyi Doğal Sayı Yapan Çarpanlar

Kareköklü bir ifade, uygun bir sayıyla çarpıldığında doğal sayıya dönüşebilir:

- √5 · √5 = 5
- √12 = 2√3 → 2√3 · √3 = 6
- √18 = 3√2 → 3√2 · √2 = 6; 3√2 · √8 = 3 · 4 = 12

Genel düşünce: Kök içindeki **tam kare olmayan kalan çarpanı** tamamlayan bir kökle çarparsınız. Kalan çarpanın tam kare katlarıyla çarpmak da işe yarar: √3, √12, √27, √48, ... hepsi √12'yi doğal sayı yapar.

Kök içinde bilinmeyen varsa asal çarpanlara ayırıp **tek üslü asalları çift üslü yapmak** gerekir.

:::ornek Örnek 8 — En küçük çarpan
a bir doğal sayıdır. √(90 · a) ifadesinin değeri bir doğal sayı olduğuna göre a'nın alabileceği en küçük değer kaçtır?

A) 2
B) 5
C) 9
D) 10
E) 90
---
90 = 2 · 3² · 5. Tam kare olması için bütün üslerin çift olması gerekir. 3² zaten çift üslüdür; 2 ve 5'in birer tane daha gerekir: a = 2 · 5 = **10.**

Kontrol: 90 · 10 = 900 = 30² → √900 = 30.

90 seçeneği de doğal sayı verir (√8 100 = 90) ama en küçük değildir; 9 ise zaten çift üslü olan 3'ü tamamlamaya çalışan öğrencinin cevabıdır. **Doğru cevap: D.**
:::

**Sınav ipucu:** "Doğal sayı olması için en küçük" ifadesini gördüğünüzde hemen asal çarpanlara ayırın. Tek üslü her asaldan bir tane eklemek, cevabı verir.

## 7. Ondalık İfadelerin Karekökü

Ondalık bir sayının karekökünü bulmanın iki yolu vardır:

**1. Kesre çevirme:** 0,64 = 64/100 → √(64/100) = 8/10 = 0,8.

**2. Basamak kuralı:** Tam kare ondalık sayıda virgülden sonraki basamak sayısı **çifttir**; karekökte bu sayı **yarıya** iner.

| Sayı | Virgülden sonra | Karekök | Virgülden sonra |
|---|---|---|---|
| 0,09 | 2 basamak | 0,3 | 1 basamak |
| 1,44 | 2 basamak | 1,2 | 1 basamak |
| 0,0025 | 4 basamak | 0,05 | 2 basamak |
| 0,000 016 | 6 basamak | 0,004 | 3 basamak |

Virgülden sonra **tek sayıda** basamağı olan bir ondalık (0,9; 0,004) tam kare değildir: 0,9 = 9/10 ve 10 tam kare olmadığı için √0,9 irrasyoneldir. 0,3² = 0,09'dur, 0,9 değil.

:::ornek Örnek 9 — Ondalıklarla işlem
√0,25 + √0,0049 − √1,21 işleminin sonucu kaçtır?

A) −0,53
B) −0,1
C) 0,47
D) 0,53
E) 1,73
---
√0,25 = 0,5; √0,0049 = 0,07 (0,07² = 0,0049); √1,21 = 1,1.

0,5 + 0,07 − 1,1 = 0,57 − 1,1 = **−0,53.**

√0,0049'u 0,7 alan öğrenci 0,5 + 0,7 − 1,1 = 0,1 bulur; işaret hatasıyla −0,1'e ulaşabilir. Sonucun negatif çıkması sizi şaşırtmasın: karekökler pozitiftir ama aralarındaki çıkarma negatif sonuç verebilir. **Doğru cevap: A.**
:::

**Sınav ipucu:** Ondalık karekök sorularında sonucu mutlaka kareleyerek kontrol edin; 0,07 ile 0,7 arasındaki fark tek bir kontrol çarpımıyla ortaya çıkar.

## 8. Gerçek Sayılar: Rasyonel ve İrrasyonel Sayılar

### Rasyonel sayılar

a ve b tam sayı, b ≠ 0 olmak üzere **a/b biçiminde yazılabilen** sayılara rasyonel sayılar denir (Q).

- Bütün tam sayılar: 5 = 5/1, −3 = −3/1
- Kesirler: 2/7, −11/4
- Sonlu ondalıklar: 0,25 = 1/4
- Devirli ondalıklar: 0,333... = 1/3; 0,1666... = 1/6
- Tam karelerin kökleri: √49 = 7, √(9/4) = 3/2, √0,36 = 0,6

### İrrasyonel sayılar

**a/b biçiminde yazılamayan** sayılara irrasyonel sayılar denir. Ondalık açılımları **sonsuz ve devirsizdir.**

- Tam kare olmayan doğal sayıların karekökleri: √2 = 1,41421..., √3, √5, √10
- π = 3,14159...
- Bir rasyonel ile bir irrasyonelin toplamı: 1 + √2; sıfırdan farklı bir rasyonel ile bir irrasyonelin çarpımı: 3√2

π'nin yaklaşık değeri olarak kullanılan **3,14 ve 22/7 rasyoneldir**; π'nin kendisi değildir.

### Gerçek sayılar

Rasyonel ve irrasyonel sayıların birleşimine **gerçek sayılar** denir ve ℝ ile gösterilir. Her gerçek sayı sayı doğrusu üzerinde bir noktaya karşılık gelir; sayı doğrusunun her noktası da bir gerçek sayıyı gösterir. Doğal sayılar ⊂ tam sayılar ⊂ rasyonel sayılar ⊂ gerçek sayılar sıralaması geçerlidir; irrasyoneller rasyonellerle ortak eleman taşımaz.

| Sayı | Rasyonel mi? | Neden |
|---|---|---|
| √64 | Evet | 8'e eşit |
| √0,04 | Evet | 0,2 = 1/5 |
| 0,121212... | Evet | Devirli ondalık |
| √20 | Hayır | 2√5; 20 tam kare değil |
| √0,4 | Hayır | 0,4 = 2/5; tam kare kesir değil |
| π | Hayır | Sonsuz ve devirsiz |
| 22/7 | Evet | İki tam sayının oranı |

:::dikkat Görünüşe göre değil, sadeleşmiş hâle göre karar verin
π ≈ 3,14 ve π ≈ 22/7 yazılması π'yi rasyonel yapmaz; 3,14 ve 22/7 rasyoneldir, π ise irrasyoneldir. Tersine, içinde kök işareti bulunan her ifade irrasyonel değildir: √(2/8) = 1/2, √12 · √3 = 6, √0,49 = 0,7 rasyoneldir. Ondalıklarda da dikkat: √0,04 = 0,2 rasyoneldir ama √0,4 irrasyoneldir, çünkü 0,4 = 2/5 tam kare bir kesir değildir.
:::

:::ornek Örnek 10 — Sınıflandırma (öncüllü)
Aşağıdaki sayılar veriliyor:

I. √1,69
II. √(2/8)
III. √12 · √3
IV. √5 + √5

Bu sayılardan hangileri rasyoneldir?

A) Yalnız I
B) I ve II
C) I ve IV
D) I, II ve III
E) I, II, III ve IV
---
- I: √1,69 = 1,3 → rasyonel.
- II: √(2/8) = √(1/4) = 1/2 → rasyonel. Kesri önce sadeleştirmek gerekir.
- III: √12 · √3 = √36 = 6 → rasyonel.
- IV: √5 + √5 = 2√5 → irrasyonel.

II'yi sadeleştirmeden "√2 var, irrasyoneldir" diyen öğrenci yanılır; III'te iki irrasyonelin çarpımının rasyonel çıkabileceğini unutan öğrenci de I ve II'de kalır. **Doğru cevap: D.**
:::

**Sınav ipucu:** Bir ifadenin rasyonel olup olmadığına karar vermeden önce onu **sadeleştirin**. Görünüşte kök içeren pek çok ifade (√12 · √3, √(2/8)) sadeleşince rasyonel çıkar.

## 9. Karma Problemler

LGS soruları çoğu zaman birden fazla kazanımı birleştirir. Aşağıdaki iki örnek bu tür sorulara hazırlık içindir.

:::ornek Örnek 11 — Tel ve yaklaşık değer
Alanı 50 m² olan kare biçimindeki bir bahçenin çevresi 2 sıra tel ile çevrilecektir. Tel yalnız tam metre olarak satılmaktadır. √2 ≈ 1,41 alındığında en az kaç metre tel alınmalıdır?

A) 40
B) 56
C) 57
D) 70
E) 71
---
Kenar = √50 = 5√2 m. Çevre = 20√2 m. İki sıra: 40√2 ≈ 40 · 1,41 = 56,4 m.

56 m yetmez; tel tam metre satıldığı için en az **57 m** alınmalıdır.

56 seçeneği aşağı yuvarlayan, 40 ise √2'yi hesaba katmayan öğrencinin cevabıdır. "En az" ifadesi, yetecek miktar anlamında yukarı yuvarlamayı gerektirir. **Doğru cevap: C.**
:::

:::ornek Örnek 12 — Dik üçgen ve karekök
Bir merdiven, yere dik bir duvara dayanmıştır. Merdivenin alt ucu duvardan 2 m uzaktadır ve merdiven duvara yerden 4 m yükseklikte değmektedir. Merdivenin uzunluğu √(2² + 4²) işlemiyle bulunduğuna göre uzunluk hangi iki ardışık tam sayı arasındadır?

A) 3 ile 4
B) 4 ile 5
C) 5 ile 6
D) 6 ile 7
E) 19 ile 20
---
√(2² + 4²) = √(4 + 16) = √20 = 2√5.

16 < 20 < 25 → 4 < √20 < 5. (√20 ≈ 4,47.)

√(2² + 4²)'yi 2 + 4 = 6 sanan öğrenci D'ye yönelir; bu, toplamın kökünü köklerin toplamı sanma hatasıdır. 19 ile 20 seçeneği kök içini kökle karıştırır. **Doğru cevap: B.**
:::

**Sınav ipucu:** Yaklaşık değer içeren sorularda "en az", "en fazla" ifadelerine göre yukarı ya da aşağı yuvarlayın: yetmesi gereken miktar (tel, boya, kumaş) yukarı, sığması gereken miktar (kaç tane sığar) aşağı yuvarlanır.

## 10. Özet Tablo

| Konu | Kural | Örnek |
|---|---|---|
| Karekök tanımı | √a ≥ 0, (√a)² = a | √81 = 9 |
| Kare-kenar | Kenar = √alan | 72 m² → 6√2 m |
| Tahmin | n² < a < (n+1)² → n < √a < n+1 | 6 < √40 < 7 |
| Dışarı çıkarma | √(a²b) = a√b | √50 = 5√2 |
| İçeri alma | a√b = √(a²b) | 3√2 = √18 |
| Çarpma | √a · √b = √(ab) | √8 · √2 = 4 |
| Bölme | √a ÷ √b = √(a/b) | √72 ÷ √2 = 6 |
| Toplama | Yalnız benzer kökler | 2√3 + 5√3 = 7√3 |
| Yanlış genelleme | √(a + b) ≠ √a + √b | √25 ≠ √9 + √16 |
| Doğal sayı yapma | Tek üslü asalları tamamla | √(24a) → a = 6 |
| Ondalık kök | Basamak sayısı yarıya iner | √0,0016 = 0,04 |
| İrrasyonel | a/b yazılamaz | √2, √0,9, π |

:::akilda Akılda kalsın
**Kare alanı → kenar = √alan.** Sıralamada katsayıyı karesini alarak içeri al. Çarpma ve bölmede kök içleri birleşir, toplama ve çıkarmada yalnız benzer kökler birleşir; √(a + b) ≠ √a + √b. Ondalık kökte basamak sayısı yarıya iner; tek basamaklı ondalık tam kare değildir. 22/7 ve 3,14 rasyoneldir, π irrasyoneldir. Karar vermeden önce sadeleştir.
:::

**Sınav ipucu:** Tablodaki "yanlış genelleme" satırı, bu ünitenin bütün tuzaklarını özetler. Bir işlem yaparken "bu bir çarpma mı, bir toplama mı?" sorusunu sormak, hataların çoğunu önler.

## 11. Sınava Hazırlık: Soru Tipleri ve Stratejiler

Bu ünite LGS'de genellikle birkaç soruyla temsil edilir ve sorular çoğunlukla şekil ya da gerçek yaşam bağlamı içerir. Sık görülen soru tipleri:

1. **Kare alanından kenar ve çevre:** Bahçe, tarla, karo, fotoğraf çerçevesi. Kenarı √alan olarak bulup a√b biçimine getirin.
2. **Kare parçalardan oluşan şekiller:** Yan yana ya da basamaklı diziliş; çevre, toplam genişlik, en büyük yükseklik.
3. **Tahmin ve aralık:** Hangi iki tam sayı arasında, en yakın tam sayı, aralıkta kaç doğal sayı ya da tam sayı.
4. **Sıralama:** Katsayılı kökleri içeri alarak karşılaştırma.
5. **İşlem soruları:** Dört işlem, sadeleştirme, ondalık kökler.
6. **Doğal sayı yapan çarpan:** En küçük çarpan, uygun çarpanı seçenekte bulma.
7. **Rasyonel/irrasyonel sınıflandırma:** Öncüllü sorular; önce sadeleştirme.
8. **Yaklaşık değerle uygulama:** √2 ≈ 1,41 gibi bir değerle tel, şerit, çit hesabı; yuvarlama yönü.

### Strateji önerileri

- **Şekli kâğıda çizin:** Kenar uzunluklarını şeklin üzerine a√b biçiminde yazın; benzer kökleri toplamak kolaylaşır.
- **Sonucu tahminle sınayın:** √2 ≈ 1,4 ve √3 ≈ 1,7 değerleriyle bulduğunuz sonucun büyüklüğünü kontrol edin; seçeneklerden biri çok uzaksa elenebilir.
- **Karelemeyle sağlama:** Karekök sonucunu kareleyerek doğrulayın.
- **Öncüllerde karşı örnek:** "Her zaman" içeren ifadeleri tek bir karşı örnekle (√2 · √2 = 2) çürütün.

**Sınav ipucu:** Bursluluk sınavında (İOKBS) da aynı kazanımlar sorulur; LGS'de olduğu gibi kare-alan bağlamı ve sıralama soruları öne çıkar. Bu iki soru tipini akıcı hâle getirmek, ünitenin puanlarının çoğunu güvenceye alır.

:::dayanak Kaynak ve dayanak
Bu anlatım, Talim ve Terbiye Kurulu tarafından kabul edilen Ortaokul Matematik Dersi Öğretim Programı'nın (2018) 8. sınıf "Kareköklü İfadeler" kazanımları (tam kare sayılarla karekökleri arasındaki ilişki; tam kare olmayan kareköklü ifadenin hangi iki doğal sayı arasında olduğu; a√b biçimi ve katsayıyı kök içine alma; kareköklü ifadelerle dört işlem; kareköklü ifadeyi doğal sayı yapan çarpanlar; ondalık ifadelerin karekökleri; gerçek sayılar, rasyonel ve irrasyonel sayılar) ile MEB'in LGS merkezî sınavı ve Bursluluk Sınavı (İOKBS) kapsamı esas alınarak özgün olarak hazırlanmıştır. Dik üçgen bağlamındaki örnekler, aynı sınıf düzeyindeki Pisagor bağıntısıyla ilişki kurmak için verilmiştir. 2026-2027 öğretim yılında 8. sınıflarda bu program uygulanmaktadır; Türkiye Yüzyılı Maarif Modeli'nin 8. sınıfa geçişi için MEB'in güncel duyuruları izlenmelidir.
:::
