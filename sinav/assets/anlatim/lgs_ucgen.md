:::bilgi Bu konuda neler öğreneceksiniz?
- Üçgende kenarortay, açıortay ve yükseklik kavramları ve bunların pergel-cetvelle inşası
- Dar, dik ve geniş açılı üçgenlerde yüksekliklerin konumu; yükseklik ile alan ilişkisi
- Üçgen eşitsizliği: üç uzunlukla üçgen oluşup oluşmadığı, üçüncü kenarın alabileceği değerler
- Kenar-açı ilişkisi: büyük açının karşısında büyük kenar
- Bir üçgeni çizmek için yeterli elemanlar
- Pisagor bağıntısı, Pisagor üçlüleri ve bir üçgenin dik olup olmadığının kontrolü
- Pisagor uygulamaları: merdiven, köşegen, ekran boyutu, koordinat düzleminde uzaklık, en kısa yol
:::

## 1. Üçgenin Temel Elemanları ve Yardımcı Doğru Parçaları

Bir ABC üçgeninin **köşeleri** A, B, C; **kenarları** [AB], [BC], [AC]; **iç açıları** A, B, C açılarıdır. Bir kenar, kendisine değmeyen köşedeki açının **karşısındaki kenar** olarak adlandırılır: A açısının karşısındaki kenar [BC]'dir. Bu eşleştirme hem kenar-açı ilişkisinde hem Pisagor bağıntısında sürekli kullanılır.

Bir üçgenin iç açılarının ölçüleri toplamı 180°'dir. Bir dış açı, kendisine komşu olmayan iki iç açının toplamına eşittir. Bu iki bilgi 7. sınıftan gelir ve bu konudaki açı sorularında sık kullanılır.

Üçgenlerde üç önemli yardımcı doğru parçası vardır:

| Ad | Tanım | Ne sağlar? |
|---|---|---|
| Kenarortay | Köşeyi karşı kenarın orta noktasına birleştirir | Karşı kenarı iki eş parçaya böler |
| Açıortay | Köşedeki açıyı iki eş açıya böler | İki eş açı oluşturur |
| Yükseklik | Köşeden karşı kenara (ya da uzantısına) diktir | 90°'lik açı oluşturur; alanı verir |

Her üçgende her türden üç tane vardır: üç kenarortay, üç açıortay, üç yükseklik. Üç kenarortay üçgenin içinde bir noktada, üç açıortay da üçgenin içinde bir noktada kesişir.

### Kenarortay

ABC üçgeninde D noktası [BC]'nin orta noktası ise [AD] doğru parçası A köşesinden çizilen kenarortaydır: |BD| = |DC|. Kenarortay açıyı genellikle eşit parçalara bölmez ve karşı kenara genellikle dik değildir.

### Açıortay

[AD], A açısının açıortayı ise m(BAD) = m(DAC)'dir. Açıortay karşı kenarı genellikle eşit parçalara bölmez.

### Yükseklik

A köşesinden [BC]'ye dik inen doğru parçası A'dan çizilen yüksekliktir ve h ile gösterilir. Üçgenin alanı, herhangi bir kenar taban kabul edilerek **alan = taban · o tabana ait yükseklik / 2** ile bulunur. Alan hangi taban seçilirse seçilsin aynı olduğu için |BC| · h(A) = |AB| · h(C) = |AC| · h(B) olur.

Yüksekliklerin konumu üçgenin türüne bağlıdır:

- **Dar açılı üçgen:** Üç yükseklik de üçgenin içindedir.
- **Dik üçgen:** Dik kenarlar aynı zamanda birbirine ait yüksekliklerdir; üçüncü yükseklik dik açılı köşeden hipotenüse iner.
- **Geniş açılı üçgen:** Dar açılı köşelerden çizilen yükseklikler üçgenin dışına, karşı kenarın uzantısına düşer.

### İkizkenar ve eşkenar üçgende özel durum

İkizkenar üçgende tepe açısından tabana çizilen yükseklik, aynı zamanda kenarortay ve açıortaydır. Eşkenar üçgende bu durum her köşe için geçerlidir. Bu özellik, ikizkenar ve eşkenar üçgenlerde Pisagor bağıntısı kurmayı kolaylaştırır.

:::ornek Örnek 1 — Kavram ayırt etme
Bir öğretmen tahtaya bir ABC üçgeni çizip üç öğrenciden A köşesinden birer doğru parçası çizmelerini istiyor.

- Aslı, [BC] üzerindeki D noktasını |BD| = |DC| olacak biçimde seçip A ile birleştiriyor.
- Burak, [BC] üzerindeki E noktasını m(AEB) = 90° olacak biçimde seçip A ile birleştiriyor.
- Cem, [BC] üzerindeki F noktasını m(BAF) = m(FAC) olacak biçimde seçip A ile birleştiriyor.

Aslı, Burak ve Cem'in çizdikleri doğru parçaları sırasıyla aşağıdakilerden hangisidir?

A) Yükseklik, kenarortay, açıortay
B) Kenarortay, açıortay, yükseklik
C) Kenarortay, yükseklik, açıortay
D) Açıortay, yükseklik, kenarortay
E) Kenarortay, yükseklik, kenar orta dikmesi
---
- Aslı karşı kenarı iki eş parçaya bölmüştür → **kenarortay**.
- Burak karşı kenara dik inmiştir → **yükseklik**.
- Cem A açısını iki eş açıya bölmüştür → **açıortay**.

**Doğru cevap: C.**

E seçeneğindeki kenar orta dikmesi, kenarın orta noktasından geçen ve kenara dik olan doğrudur; köşeden geçmesi gerekmez. Cem'in çizdiği doğru parçası ise bir açıyı ikiye böldüğü için açıortaydır.
:::

:::ornek Örnek 2 — Yükseklik ve alan
ABC üçgeninde |BC| = 15 cm ve A köşesinden [BC]'ye çizilen yükseklik 8 cm'dir. |AC| = 12 cm olduğuna göre B köşesinden [AC]'ye çizilen yükseklik kaç cm'dir?

A) 8
B) 9
C) 10
D) 12
E) 15
---
**Alan:** [BC] taban alınırsa 15 · 8 / 2 = 60 cm².

[AC] taban alınırsa 12 · h / 2 = 60 → 6h = 60 → h = 10 cm. **Doğru cevap: C.**

A seçeneği, farklı kenarlara ait yüksekliklerin eşit sanılmasıdır. Kısa kenara ait yükseklik daha uzun, uzun kenara ait yükseklik daha kısadır; çünkü çarpımları sabittir.
:::

:::ornek Örnek 3 — Açıortay ve açı hesabı
ABC üçgeninde m(B) = 40° ve m(C) = 60°'dir. A açısının açıortayı [BC]'yi D noktasında kesmektedir.

Buna göre m(ADB) kaç derecedir?

A) 80
B) 90
C) 100
D) 110
E) 120
---
m(A) = 180° − 40° − 60° = 80°. Açıortay bunu ikiye böler: m(BAD) = 40°.

ABD üçgeninde: m(ADB) = 180° − m(B) − m(BAD) = 180° − 40° − 40° = 100°. **Doğru cevap: C.**

Kontrol: ADC açısı 80° olmalıdır (100° ile bütünler). ADC üçgeninde 80° + 60° + 40° = 180° ✓. A seçeneği ADB yerine ADC açısının hesaplanmasıdır; hangi açının istendiğini harflerin sırasından okuyun: ADB açısının köşesi ortadaki harf olan D'dir.
:::

:::dikkat Sık yapılan hata: Kenarortay, açıortay ve yüksekliği karıştırmak
Üç kavram da köşeden çıkar ve karşı kenara ulaşır; farkları neyi eşit yaptıklarıdır. Kenarortay **kenarı**, açıortay **açıyı** ikiye böler; yükseklik **dik açı** oluşturur. Bir doğru parçasının hem kenarortay hem yükseklik olması ancak özel durumlarda (ikizkenar üçgende tepeden çizilen) mümkündür; genel bir üçgende bu üçü farklı doğru parçalarıdır.
:::

**Sınav ipucu:** Şekilli sorularda çizgi üzerindeki işaretlere dikkat edin: kenar üzerindeki eşitlik çizgileri kenarortayı, açı içindeki eş yaylar açıortayı, küçük kare işareti yüksekliği gösterir. Metinle verilen sorularda bu bilgiler "|BD| = |DC|", "m(BAD) = m(DAC)", "[AH] ⊥ [BC]" biçiminde yazılır.

## 2. Kenarortay, Açıortay ve Yüksekliğin İnşası

8. sınıf programında bu doğru parçalarının pergel ve cetvel kullanılarak **inşa edilmesi** beklenir. İnşa, ölçüm aleti (iletki, ölçekli cetvel) kullanmadan yalnızca pergel ve çizgi çekmek için cetvel kullanılarak yapılan çizimdir.

### Kenarortay inşası

1. Pergel, [BC] kenarının yarısından daha geniş açılır.
2. Pergelin sivri ucu B'ye konup kenarın iki yanında yaylar çizilir; aynı açıklıkla C'den de yaylar çizilir.
3. Yayların kesiştiği iki nokta birleştirilir; bu doğru [BC]'yi orta noktasında keser (kenar orta dikmesi).
4. Bulunan orta nokta D ile A köşesi birleştirilir: [AD] kenarortaydır.

### Açıortay inşası

1. Pergelin sivri ucu açının köşesine konup açının iki kolunu kesen bir yay çizilir.
2. Yayın kolları kestiği iki noktadan aynı açıklıkla iki yay çizilir; bu yaylar açının içinde kesişir.
3. Köşe ile yayların kesişim noktası birleştirilir: bu ışın açıortaydır.

### Yükseklik inşası

1. Pergelin sivri ucu A köşesine konup [BC]'yi (ya da uzantısını) iki noktada kesen bir yay çizilir.
2. Bu iki noktadan aynı açıklıkla, [BC]'nin A'nın bulunmadığı tarafında kesişen yaylar çizilir.
3. A ile bu kesişim noktası birleştirilir; bu doğrunun [BC]'yi kestiği nokta yüksekliğin ayağıdır.

:::ornek Örnek 4 — İnşa adımları
Bir öğrenci, ABC üçgeninde pergel ve cetvel kullanarak bir inşa yapıyor. Önce pergelin sivri ucunu B'ye, sonra aynı açıklıkla C'ye koyarak [BC]'nin iki yanında kesişen yaylar çiziyor. Yayların kesişim noktalarını birleştiren doğrunun [BC]'yi kestiği noktayı A ile birleştiriyor.

Öğrencinin inşa ettiği doğru parçası aşağıdakilerden hangisidir?

A) A'dan çizilen açıortay
B) A'dan çizilen yükseklik
C) [BC]'nin orta dikmesi
D) A'dan çizilen kenarortay
E) B'den çizilen kenarortay
---
B ve C'den eşit açıklıkla çizilen yayların kesişim noktalarını birleştiren doğru, [BC]'nin orta dikmesidir ve [BC]'yi orta noktasında keser. Öğrenci bu orta noktayı A ile birleştirdiğine göre A'dan çizilen kenarortayı inşa etmiştir. **Doğru cevap: D.**

C seçeneği ara adımda elde edilen doğrudur, ama son adımda A ile birleştirilen doğru parçası kenarortaydır.
:::

**Sınav ipucu:** İnşa soruları LGS'de adımları sözle anlatarak "Hangi elemanı çizmiştir?" ya da "Hangi adım eksiktir?" biçiminde sorulabilir. Pergelin nereye konduğuna bakın: köşeye konuyorsa açıortay ya da yükseklik, kenarın iki ucuna konuyorsa orta nokta (kenarortay) inşa ediliyordur.

## 3. Üçgen Eşitsizliği

Her üç uzunlukla üçgen oluşturulamaz. 2 cm, 3 cm ve 8 cm'lik çubukları uçlarından birleştirmeye çalışırsanız 2 ve 3 cm'lik çubukların uçları birbirine yetişmez.

**Üçgen eşitsizliği:** Bir üçgende herhangi bir kenarın uzunluğu, diğer iki kenarın uzunlukları farkının mutlak değerinden büyük, toplamından küçüktür:

|b − c| < a < b + c

Pratikte üç uzunluğun üçgen oluşturup oluşturmadığını anlamak için **en uzun kenarın diğer ikisinin toplamından küçük olup olmadığına** bakmak yeterlidir.

| Uzunluklar | Kontrol | Sonuç |
|---|---|---|
| 4, 6, 9 | 4 + 6 = 10 > 9 | Üçgen olur |
| 3, 5, 8 | 3 + 5 = 8, eşit | Olmaz (düz çizgi) |
| 2, 4, 7 | 2 + 4 = 6 < 7 | Olmaz |

Eşitlik durumunda (3 + 5 = 8) çubuklar bir doğru parçası üzerinde dümdüz kalır; "kapanmış" bir şekil oluşmaz.

### Üçüncü kenarın alabileceği değerler

İki kenarı 5 ve 9 olan bir üçgende üçüncü kenar x için 9 − 5 < x < 9 + 5, yani 4 < x < 14'tür. x tam sayı ise 5, 6, …, 13 değerlerini alır; toplam 9 değer.

:::ornek Örnek 5 — En büyük çevre
Bir üçgenin iki kenarının uzunlukları 6 cm ve 11 cm'dir. Üçüncü kenarın uzunluğu santimetre cinsinden bir tam sayı olduğuna göre bu üçgenin çevresi en fazla kaç cm olabilir?

A) 28
B) 32
C) 33
D) 34
E) 23
---
Üçüncü kenar x: 11 − 6 < x < 11 + 6 → 5 < x < 17. En büyük tam sayı değeri 16'dır.

En büyük çevre: 6 + 11 + 16 = 33 cm. **Doğru cevap: C.**

D seçeneği x = 17 alınmasıdır; 6 + 11 = 17 olduğundan üçgen oluşmaz. E seçeneği üçüncü kenarın en küçük tam sayı değeri (6) ile bulunan en küçük çevredir (6 + 11 + 6 = 23); soru en büyük çevreyi istemektedir.
:::

:::ornek Örnek 6 — Gerçek yaşam bağlamı
Üç kasaba A, B ve C, aynı doğru üzerinde olmayan üç noktadadır. A ile B arasındaki kuş uçuşu uzaklık 40 km, B ile C arasındaki kuş uçuşu uzaklık 25 km'dir.

Buna göre A ile C arasındaki kuş uçuşu uzaklık aşağıdakilerden hangisi olabilir?

A) 10 km
B) 15 km
C) 65 km
D) 70 km
E) 48 km
---
Üç kasaba bir üçgenin köşeleridir. |AC| için 40 − 25 < |AC| < 40 + 25, yani 15 < |AC| < 65.

Seçeneklerden yalnızca 48 km bu aralıktadır. **Doğru cevap: E.**

B ve C seçenekleri sınır değerlerdir; bu uzaklıklarda kasabalar aynı doğru üzerinde olurdu, oysa soruda aynı doğru üzerinde olmadıkları söylenmiştir.
:::

:::dikkat Sık yapılan hata: Sınır değerleri dahil etmek
Üçgen eşitsizliğinde semboller **<** biçimindedir; sınır değerler dahil değildir. Kenarları 4 ve 9 olan üçgende üçüncü kenar 5 ya da 13 olamaz: 4 + 5 = 9 ve 4 + 9 = 13 eşitlik verir. İkizkenar üçgen sorularında da kenarların hangisinin tekrar ettiğini üçgen eşitsizliğiyle kontrol edin: 4, 4, 9 üçgen değildir, 9, 9, 4 üçgendir.
:::

**Sınav ipucu:** "Kaç farklı tam sayı değeri alır?" sorularında aralığın iki ucu da dahil olmadığından sayı (üst sınır − alt sınır − 1)'dir: 4 < x < 14 için 14 − 4 − 1 = 9.

## 4. Kenar-Açı İlişkisi

Bir üçgende kenar uzunlukları ile bu kenarların karşısındaki açıların ölçüleri arasında düzenli bir ilişki vardır:

**Büyük açının karşısında büyük kenar, küçük açının karşısında küçük kenar bulunur.**

- m(A) > m(B) > m(C) ise |BC| > |AC| > |AB|.
- Eş açıların karşısındaki kenarlar eşittir (ikizkenar üçgen); eş kenarların karşısındaki açılar eşittir.
- Eşkenar üçgende üç açı da 60°'dir.
- Dik üçgende en büyük açı 90° olduğundan en uzun kenar hipotenüstür. Geniş açılı üçgende en uzun kenar geniş açının karşısındadır.

Bu ilişki "açının karşısı" kavramına dayanır. A açısının karşısındaki kenar [BC]'dir; A'nın uçlarındaki kenarlar ([AB] ve [AC]) değildir.

:::ornek Örnek 7 — Oranlı açılar
ABC üçgeninin iç açılarının ölçüleri m(A) = 2x, m(B) = 3x ve m(C) = 4x'tir.

Bu üçgenin en kısa kenarı aşağıdakilerden hangisidir?

A) [AB]
B) [AC]
C) [BC]
D) [AB] ile [AC] eşittir.
E) Kenar uzunlukları verilmediği için belirlenemez.
---
2x + 3x + 4x = 180° → 9x = 180° → x = 20°. Açılar: m(A) = 40°, m(B) = 60°, m(C) = 80°.

En küçük açı A'dır; karşısındaki kenar [BC] en kısa kenardır. **Doğru cevap: C.**

A seçeneği en büyük açının (C) karşısındaki kenardır, yani en uzun kenardır. E seçeneği yanlıştır; uzunluklar bulunamaz ama sıralama açılardan kesin olarak çıkar.
:::

:::ornek Örnek 8 — Kenar-açı ve üçgen eşitsizliği birlikte
ABC üçgeninde |AB| = 8 cm, |AC| = 5 cm'dir ve m(A) > m(C)'dir. |BC| tam sayı olduğuna göre kaç farklı değer alabilir?

A) 2
B) 3
C) 4
D) 5
E) 6
---
**Kenar-açı:** A'nın karşısı [BC], C'nin karşısı [AB]. m(A) > m(C) olduğundan |BC| > |AB| = 8.

**Üçgen eşitsizliği:** 8 − 5 < |BC| < 8 + 5 → 3 < |BC| < 13.

İkisi birlikte: 8 < |BC| < 13 → 9, 10, 11, 12. Toplam 4 değer. **Doğru cevap: C.**

D seçeneği (5) 8'in de dahil edilmesidir; oysa |BC| > 8 olmalıdır. Yalnızca üçgen eşitsizliği kullanılırsa 4'ten 12'ye 9 değer bulunur. İki koşulun ortak bölgesi alınmalıdır.
:::

**Sınav ipucu:** Kenar-açı sorularında önce her açının karşısındaki kenarı bir tabloya yazın (A → BC, B → AC, C → AB). Sonra açı sıralamasını kenar sıralamasına aynen aktarın.

## 5. Üçgen Çizimi İçin Yeterli Elemanlar

Bir üçgenin **tek bir şekilde** (aynı biçim ve büyüklükte) çizilebilmesi için belirli elemanların bilinmesi gerekir. Aşağıdaki durumlarda tek bir üçgen çizilebilir:

| Verilen elemanlar | Kısaltma | Not |
|---|---|---|
| Üç kenar | Kenar-Kenar-Kenar | Üçgen eşitsizliği sağlanmalı |
| İki kenar ve aralarındaki açı | Kenar-Açı-Kenar | Açı iki kenarın arasında olmalı |
| Bir kenar ve iki ucundaki açılar | Açı-Kenar-Açı | İki açının toplamı 180°'den küçük olmalı |

Aşağıdaki durumlarda tek bir üçgen belirlenmez:

- **Yalnızca üç açı:** Biçim belirlenir ama büyüklük belirlenmez; aynı açılı küçük ve büyük sonsuz sayıda üçgen çizilebilir.
- **Üçgen eşitsizliğini sağlamayan üç kenar:** Hiç üçgen çizilemez.
- **İki açının toplamı 180° ya da daha büyük:** Hiç üçgen çizilemez.

### Çizim adımlarına örnek

|AB| = 6 cm, m(A) = 50°, |AC| = 4 cm verilsin (iki kenar ve aradaki açı):

1. Cetvelle 6 cm'lik [AB] çizilir.
2. A köşesinde iletkiyle 50°'lik açı oluşturulur.
3. Açının kolu üzerinde A'dan 4 cm ölçülüp C işaretlenir.
4. B ile C birleştirilir.

:::ornek Örnek 9 — Öncüllü yeterlik sorusu
I. |AB| = 3 cm, |BC| = 4 cm, |AC| = 5 cm
II. m(A) = 45°, |AB| = 7 cm, m(B) = 65°
III. m(A) = 30°, m(B) = 70°, m(C) = 80°

Yukarıdaki bilgilerden hangileri verildiğinde tek bir ABC üçgeni çizilebilir?

A) Yalnız I
B) Yalnız III
C) I ve II
D) II ve III
E) I, II ve III
---
**I:** Üç kenar verilmiş; 3 + 4 > 5 olduğundan üçgen eşitsizliği sağlanıyor → tek üçgen.

**II:** [AB] kenarı ve bu kenarın iki ucundaki açılar (A ve B) verilmiş; 45° + 65° < 180° → tek üçgen.

**III:** Yalnızca açılar verilmiş → büyüklük belirsiz, sonsuz sayıda üçgen.

**Doğru cevap: C.**

E seçeneği, III'teki açıların toplamının 180° olmasının yeterli sanılmasıdır; açı toplamı yalnızca böyle bir üçgenin **var olduğunu** gösterir, **tek** olduğunu göstermez.
:::

**Sınav ipucu:** "Tek bir üçgen" ifadesine dikkat edin. "Üçgen çizilebilir mi?" sorusu ile "tek bir üçgen çizilebilir mi?" sorusu farklıdır: üç açı verildiğinde üçgen çizilebilir ama tek değildir.

## 6. Pisagor Bağıntısı

Bir açısı 90° olan üçgene **dik üçgen** denir. Dik açıyı oluşturan kenarlara **dik kenar**, dik açının karşısındaki kenara **hipotenüs** denir. Hipotenüs her zaman en uzun kenardır.

**Pisagor bağıntısı:** Dik üçgende dik kenarların uzunluklarının kareleri toplamı, hipotenüsün uzunluğunun karesine eşittir:

a² + b² = c² (a ve b dik kenarlar, c hipotenüs)

### Bağıntının modeli

Dik üçgenin her kenarı üzerine birer kare çizildiğini düşünün. Dik kenarlar üzerindeki iki karenin alanları toplamı, hipotenüs üzerindeki karenin alanına eşittir. Kenarları 3, 4, 5 olan dik üçgende 9 + 16 = 25 birimkaredir. Bu, kareli kâğıtta birim kareler sayılarak doğrulanabilir.

### Bilinmeyen kenarı bulma

- Hipotenüs bilinmiyorsa: c = √(a² + b²).
- Bir dik kenar bilinmiyorsa: a = √(c² − b²).

Kenarları 2 ve 3 olan dik üçgenin hipotenüsü √(4 + 9) = √13'tür. Sonuç her zaman tam sayı çıkmaz; kareköklü ifadeler konusundaki bilgiler burada kullanılır.

### Pisagor üçlüleri

a² + b² = c² bağıntısını sağlayan doğal sayı üçlülerine **Pisagor üçlüsü** denir. Bir üçlünün katları da üçlüdür.

| Temel üçlü | Katlarından örnekler |
|---|---|
| 3, 4, 5 | 6-8-10, 9-12-15, 12-16-20, 15-20-25 |
| 5, 12, 13 | 10-24-26, 15-36-39 |
| 8, 15, 17 | 16-30-34 |
| 7, 24, 25 | 14-48-50 |

Üçlüleri tanımak büyük sayıların karesini almadan sonuca ulaştırır: dik kenarları 36 ve 48 olan üçgende 36 = 3 · 12 ve 48 = 4 · 12 olduğu için hipotenüs 5 · 12 = 60'tır.

### Bir üçgenin dik olup olmadığı

Pisagor bağıntısının tersi de doğrudur: Kenarları a, b, c (c en uzun) olan bir üçgende a² + b² = c² ise üçgen dik üçgendir ve dik açı c'nin karşısındadır. Ayrıca a² + b² > c² ise en büyük açı dar, üçgen dar açılıdır; a² + b² < c² ise en büyük açı geniş, üçgen geniş açılıdır.

:::ornek Örnek 10 — Hipotenüs hesabı
Dik kenar uzunlukları 9 cm ve 40 cm olan bir dik üçgenin hipotenüsü kaç cm'dir?

A) 31
B) 41
C) 49
D) 39
E) 45
---
c² = 9² + 40² = 81 + 1 600 = 1 681. 41² = 1 681 olduğundan c = 41 cm. **Doğru cevap: B.**

Kontrol: Hipotenüs en uzun kenar olmalı (41 > 40 ✓) ve dik kenarların toplamından kısa olmalıdır (41 < 49 ✓). C seçeneği kenarların toplanmasıdır; A seçeneği farkıdır. Bu iki kontrol, Pisagor sorularında yanlış seçenekleri hızla eler.
:::

:::ornek Örnek 11 — Dik üçgen olup olmadığı
Aşağıdaki uzunluklardan hangisi bir dik üçgenin kenar uzunluklarıdır?

A) 6, 7, 9
B) 4, 6, 8
C) 5, 6, 7
D) 7, 24, 25
E) 8, 10, 14
---
En uzun kenarın karesini diğer ikisinin kareleri toplamıyla karşılaştıralım:

- A: 36 + 49 = 85, 81 → 85 > 81, dar açılı
- B: 16 + 36 = 52, 64 → 52 < 64, geniş açılı
- C: 25 + 36 = 61, 49 → dar açılı
- D: 49 + 576 = 625 = 25² → **dik**
- E: 64 + 100 = 164, 196 → geniş açılı

**Doğru cevap: D.** 7-24-25 temel Pisagor üçlülerinden biridir.
:::

:::dikkat Sık yapılan hata: Hipotenüsü yanlış seçmek
Pisagor bağıntısında c her zaman hipotenüstür, yani dik açının karşısındaki en uzun kenardır. Merdiven sorularında merdiven, köşegen sorularında köşegen hipotenüstür. "Hipotenüs 13, bir kenar 5" verildiğinde 5² + 13² hesaplamak (√194) yanlıştır; doğrusu 13² − 5² = 144, kenar 12'dir. Bulduğunuz dik kenar hipotenüsten uzun çıktıysa kurulumu kontrol edin.
:::

**Sınav ipucu:** Bir dik üçgenin iki kenarı verildiğinde önce bir Pisagor üçlüsünün katı olup olmadığına bakın (ortak bölene bölerek). Örneğin 20 ve 15 → 5'e bölünce 4 ve 3 → hipotenüs 5 · 5 = 25.

## 7. Pisagor Bağıntısının Uygulamaları

### Merdiven problemleri

Duvara dayalı bir merdiven, yer ve duvar ile bir dik üçgen oluşturur. Dik açı duvarın dibindedir; merdiven hipotenüstür.

:::ornek Örnek 12 — Merdiven
2,5 m uzunluğundaki bir merdiven dik bir duvara dayanmıştır. Merdivenin alt ucu duvarın dibinden 0,7 m uzaktadır.

Merdivenin üst ucu yerden kaç metre yüksekliktedir?

A) 1,8
B) 2,0
C) 2,4
D) 3,2
E) 1,4
---
h² + 0,7² = 2,5² → h² = 6,25 − 0,49 = 5,76 → h = 2,4 m. **Doğru cevap: C.**

Ondalık sayılarla uğraşmamak için 10 ile çarpılabilir: 7-24-25 üçlüsü! Merdiven 25, yatay 7 → yükseklik 24, yani 2,4 m. D seçeneği (3,2) merdivenden uzundur; merdiven hipotenüs olduğu için duvardaki yükseklik 2,5 m'den kısa olmalıdır. Hipotenüsün en uzun kenar olduğunu hatırlamak bu tür seçenekleri baştan eler.
:::

### Köşegen ve ekran boyutu

Kenarları a ve b olan dikdörtgenin köşegeni √(a² + b²), kenarı a olan karenin köşegeni a√2'dir. Televizyon ve telefon ekranlarının boyutu köşegen uzunluğuyla ifade edilir.

:::ornek Örnek 13 — Dikdörtgenin köşegeni
Kenar uzunlukları 4 cm ve 8 cm olan bir dikdörtgenin köşegen uzunluğu kaç cm'dir?

A) 12
B) 4√5
C) 4√3
D) 2√5
E) 8√2
---
Köşegen = √(4² + 8²) = √(16 + 64) = √80 = √(16 · 5) = 4√5 cm (yaklaşık 8,9 cm). **Doğru cevap: B.**

A seçeneği kenarların toplanmasıdır. E seçeneği (8√2 ≈ 11,3) kenarı 8 olan karenin köşegenidir; dikdörtgenin kısa kenarı 4'tür. Kontrol: köşegen uzun kenardan (8) uzun, iki kenarın toplamından (12) kısa olmalıdır; 8,9 bu aralıktadır.
:::

### Koordinat düzleminde uzaklık

A(x₁, y₁) ve B(x₂, y₂) noktaları arasındaki yatay fark ve dikey fark, hipotenüsü [AB] olan bir dik üçgenin dik kenarlarıdır:

|AB| = √((x₂ − x₁)² + (y₂ − y₁)²)

:::ornek Örnek 14 — Koordinat düzleminde uzaklık
Koordinat düzleminde A(−3, 4) ve B(5, −2) noktaları arasındaki uzaklık kaç birimdir?

A) 2
B) 8
C) 14
D) 10
E) 12
---
Yatay fark: 5 − (−3) = 8. Dikey fark: −2 − 4 = −6, uzunluk olarak 6.

|AB| = √(8² + 6²) = √100 = 10 birim. **Doğru cevap: D.**

C seçeneği yatay ve dikey uzunlukların toplanmasıdır (8 + 6); bu, ızgara çizgileri boyunca gidilen yoldur. A seçeneği negatif koordinatlarda çıkarma hatasıyla 5 − 3 = 2 alınmasıdır.
:::

### En kısa yol

İki nokta arasındaki en kısa yol, bu iki noktayı birleştiren doğru parçasıdır. Yol parçalar hâlinde verildiğinde (önce doğuya, sonra kuzeye…) yatay hareketler ve dikey hareketler ayrı ayrı toplanır, sonra Pisagor uygulanır.

:::ornek Örnek 15 — Parçalı yol ve kuş uçuşu
Ali evinden çıkıp önce 600 m doğuya, sonra 300 m kuzeye, ardından 200 m doğuya ve son olarak 300 m kuzeye yürüyerek okula varıyor.

Ali'nin evi ile okulu arasındaki kuş uçuşu uzaklık kaç metredir?

A) 600
B) 800
C) 1 000
D) 1 200
E) 1 400
---
Toplam doğu hareketi: 600 + 200 = 800 m. Toplam kuzey hareketi: 300 + 300 = 600 m.

Kuş uçuşu uzaklık: √(800² + 600²) = 1 000 m (6-8-10 üçlüsünün 100 katı). **Doğru cevap: C.**

E seçeneği yürünen toplam yoldur (600 + 300 + 200 + 300 = 1 400 m). Kuş uçuşu uzaklık her zaman yürünen yoldan kısa ya da ona eşittir.
:::

:::ornek Örnek 16 — Kestirme yolun kazancı
Kenar uzunluğu 30 m olan kare biçimindeki bir parkın bir köşesinden karşı köşesine gitmek isteyen Zeynep, kenarlar boyunca yürümek yerine köşegen boyunca yürüyor.

Zeynep yaklaşık kaç metre daha az yürümüştür? (√2 ≈ 1,41 alınız.)

A) 12
B) 18
C) 30
D) 42
E) 60
---
Kenarlar boyunca yol: 30 + 30 = 60 m. Köşegen: 30√2 ≈ 30 · 1,41 = 42,3 m.

Fark: 60 − 42,3 = 17,7 ≈ 18 m. **Doğru cevap: B.**

D seçeneği köşegenin kendisi, E seçeneği kenarlardan yürünen yoldur; soru ikisinin farkını istemektedir.
:::

**Sınav ipucu:** Uygulama sorularında şekli çizip dik açıyı işaretleyin ve hipotenüsü bir renkle belirtin. Birden fazla dik üçgen varsa (örneğin önce bir yükseklik, sonra bir köşegen) her birini ayrı ayrı çözün; bir üçgenden bulduğunuz uzunluk diğerinde dik kenar olabilir.

## 8. Özet Tablo

| Kavram | Kural | Örnek |
|---|---|---|
| Kenarortay | Karşı kenarı ikiye böler | BD = DC |
| Açıortay | Açıyı ikiye böler | m(BAD) = m(DAC) |
| Yükseklik | Karşı kenara dik | Alan = taban · h / 2 |
| Üçgen eşitsizliği | Fark < kenar < toplam | 5 ve 9 → 4 < x < 14 |
| Kenar-açı | Büyük açı ↔ büyük kenar | m(A) en büyük → [BC] en uzun |
| Yeterli eleman | KKK, KAK, AKA | Üç açı yetmez |
| Pisagor | a² + b² = c² | 6, 8 → 10 |
| Dik mi? | En uzun kenarın karesi = diğer kareler toplamı | 9, 12, 15 dik |
| Köşegen | Kare a√2; dikdörtgen √(a² + b²) | 5 → 5√2 |
| Uzaklık | √(Δx² + Δy²) | (1, 2)–(4, 6): 5 |

:::akilda Akılda kalsın
- Kenarortay kenarı, açıortay açıyı ikiye böler; yükseklik dik iner.
- Geniş açılı üçgende iki yükseklik dışarıda kalır.
- Üçgen eşitsizliğinde sınırlar dahil değildir.
- Bir açının karşısındaki kenar, o açının köşesine değmeyen kenardır.
- Üç açı tek üçgen belirlemez; üç kenar, KAK ve AKA belirler.
- Pisagor yalnızca dik üçgende geçerlidir; c her zaman hipotenüstür.
- 3-4-5, 5-12-13, 8-15-17, 7-24-25 ve katlarını tanı.
:::

**Sınav ipucu:** Tablodaki her satır için bir örnek soruyu sınavdan önce zihninizden çözün; bu konu kavram ağırlıklı olduğu için tanımları karıştırmamak puanın yarısıdır.

## 9. Sınava Hazırlık: Soru Tipleri ve Stratejiler

LGS ve 8. sınıf Bursluluk sınavında bu konudan beklenen soru tipleri:

1. **Kavram tanıma:** Bir çizimin ya da inşa adımlarının hangi elemanı (kenarortay, açıortay, yükseklik) gösterdiği. Strateji: neyin eşit ya da dik olduğuna bakın.
2. **Açı hesabı:** Açıortay ya da yükseklik çizilmiş üçgende istenen açının bulunması. Strateji: iç açılar toplamı ve dış açı kuralını kullanın.
3. **Üçgen eşitsizliği:** Üçüncü kenarın değerleri, en büyük/en küçük çevre, ikizkenar üçgende hangi kenarın tekrar ettiği, köşegenle iki üçgene ayrılmış dörtgen. Strateji: her üçgen için aralığı yazıp ortak bölgeyi alın.
4. **Kenar-açı sıralaması:** Açılardan kenar ya da kenarlardan açı sıralaması. Strateji: "karşısındaki" eşleştirme tablosu.
5. **Yeterli eleman:** Öncüllü sorular. Strateji: KKK, KAK, AKA kalıplarını ve üçgen eşitsizliğini kontrol edin.
6. **Pisagor uygulamaları:** Merdiven ve merdiven kayması, ekran köşegeni, park ve bahçede kestirme yol, koordinat düzleminde uzaklık, harita. Strateji: dik açıyı bulun, hipotenüsü belirleyin, Pisagor üçlüsü arayın.
7. **Birleşik sorular:** Pisagor ile özdeşlik (a + b ve c verilip alan istenmesi) ya da Pisagor ile alan (yükseklik bulma). Strateji: (a + b)² = a² + b² + 2ab özdeşliğini hatırlayın.

### Zaman kazandıran yöntemler

- **Mantık kontrolü:** Hipotenüs en uzun kenardan uzun, iki dik kenarın toplamından kısa olmalıdır. Bu kontrol seçeneklerin yarısını eler.
- **Ölçek küçültme:** Büyük sayılarda ortak böleni çıkarıp üçlüyü tanıyın, sonra geri çarpın.
- **Ondalıkları büyütme:** 0,7 ve 2,5 gibi değerleri 10 ile çarpıp tam sayıyla çalışın.

### Çalışma önerisi

Kareli kâğıda farklı dik üçgenler çizip kenarlarının üzerine kareler yerleştirerek Pisagor bağıntısını kendiniz doğrulayın. Ardından 1'den 25'e kadar sayıların karelerini ve temel Pisagor üçlülerini ezberleyin. Pergel ve cetvelle en az birer kez kenarortay, açıortay ve yükseklik inşa etmek, inşa adımlarını soran soruları kolaylaştırır.

:::dikkat Sık yapılan hata: Uzunlukları doğrudan toplamak ya da çıkarmak
Pisagor bağıntısı uzunluklarla değil **kareleriyle** çalışır. Dik kenarları 6 ve 8 olan üçgenin hipotenüsü 14 değil 10'dur; hipotenüsü 13, bir dik kenarı 5 olan üçgenin diğer dik kenarı 8 değil 12'dir. Seçeneklerde toplam ve fark değerleri her zaman çeldirici olarak bulunur.
:::

**Sınav ipucu:** Uzun köklü geometri sorularında verilen her sayının şekilde nereye karşılık geldiğini işaretleyin; LGS'de bazen bir veri (aracın yüksekliği, başlangıç noktası gibi) son adımda eklenmek üzere verilir.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Matematik Dersi Öğretim Programı'nın (İlkokul ve Ortaokul 1–8. Sınıflar) 8. sınıf Geometri ve Ölçme öğrenme alanındaki "Üçgenler" kazanımları (kenarortay, açıortay ve yüksekliği inşa etme; üçgen eşitsizliği; kenar uzunlukları ile karşılarındaki açıların ölçülerini ilişkilendirme; yeterli sayıda elemanı verilen üçgeni çizme; Pisagor bağıntısını oluşturma ve ilgili problemleri çözme) ile MEB'in LGS ve İOKBS (Bursluluk) 8. sınıf matematik kapsamı esas alınarak özgün olarak hazırlanmıştır. Dar ve geniş açılı üçgen ayrımında kullanılan kenar karşılaştırması, Pisagor bağıntısının doğal bir uzantısı olarak verilmiştir. 2026–2027 öğretim yılında 8. sınıfta hâlihazırda uygulanan program devam etmektedir; Türkiye Yüzyılı Maarif Modeli'ne geçişle kapsam güncellenebileceğinden MEB'in güncel duyuruları takip edilmelidir. Örnek soruların tamamı özgündür.
:::
