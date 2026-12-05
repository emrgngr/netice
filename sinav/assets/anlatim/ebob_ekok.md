:::bilgi Bu konuda neler öğreneceksiniz?
- Ortak bölen ve ortak kat kavramları; EBOB ve EKOK'un tanımları
- EBOB ve EKOK'u bulmanın üç yolu: asal çarpanlar, ortak bölme tablosu ve Öklid algoritması
- Temel özellikler: a · b = EBOB · EKOK, aralarında asal sayılar, a = EBOB · x gösterimi
- Kesirlerin EBOB ve EKOK'u
- EBOB problemleri: eş parçalara ayırma, en büyük kare kesme, ağaç dikme, sıvıları bidonlara doldurma
- EKOK problemleri: birlikte çalma ve kalkma, en küçük küp ve kare oluşturma, dişli çarklar, gün hesabı
- Kalanlı sayma problemleri: kalanların eşit olduğu ve "bölen − kalan" farkının eşit olduğu durumlar
:::

## 1. Temel Kavramlar: Ortak Bölen ve Ortak Kat

### Ortak bölen

İki ya da daha fazla doğal sayının her birini tam bölen sayılara bu sayıların **ortak bölenleri** denir. Örneğin 12'nin pozitif bölenleri {1, 2, 3, 4, 6, 12}, 18'in pozitif bölenleri {1, 2, 3, 6, 9, 18} kümeleridir. Ortak bölenler {1, 2, 3, 6} kümesidir.

**EBOB (En Büyük Ortak Bölen):** Ortak bölenlerin en büyüğüdür. EBOB(12, 18) = 6.

### Ortak kat

İki ya da daha fazla sayının her birinin katı olan sayılara **ortak kat** denir. 12'nin katları 12, 24, 36, 48, 60, 72, …; 18'in katları 18, 36, 54, 72, … Ortak katlar 36, 72, 108, … biçimindedir.

**EKOK (En Küçük Ortak Kat):** Pozitif ortak katların en küçüğüdür. EKOK(12, 18) = 36.

### Temel gözlemler

- EBOB, sayıların **en küçüğünden büyük olamaz**; EKOK, sayıların **en büyüğünden küçük olamaz**.
- EBOB, sayıların her birini böler; sayıların her biri de EKOK'u böler. Dolayısıyla **EBOB her zaman EKOK'u böler.**
- Bütün ortak bölenler EBOB'un bölenleridir; bütün ortak katlar EKOK'un katlarıdır. Örneğin 12 ile 18'in ortak katları tam olarak 36'nın katlarıdır.
- Sayılardan biri diğerini bölüyorsa (ör. 6 ve 24) EBOB küçük olana, EKOK büyük olana eşittir: EBOB(6, 24) = 6, EKOK(6, 24) = 24.

## 2. EBOB ve EKOK Bulma Yöntemleri

### Asal çarpanlara ayırma yöntemi

Sayılar asal çarpanlarına ayrılır. Ardından:

- **EBOB:** Yalnızca **ortak** asal çarpanlar alınır; her birinin **en küçük** üssü kullanılır.
- **EKOK:** **Bütün** asal çarpanlar alınır; her birinin **en büyük** üssü kullanılır.

**Gerekçe:** Bir sayının her iki sayıyı da bölmesi için her asal çarpanının üssü, iki sayıdaki üslerin ikisini de aşmamalıdır; bu yüzden küçük üs seçilir. Bir sayının her iki sayının katı olması için ise her asalın üssü, iki sayıdaki üslerin ikisinden de az olmamalıdır; bu yüzden büyük üs seçilir.

Örnek: 12 = 2² · 3 ve 18 = 2 · 3². EBOB = 2¹ · 3¹ = 6; EKOK = 2² · 3² = 36.

### Ortak bölme tablosu yöntemi

Sayılar yan yana yazılır ve en küçük asaldan başlanarak bölünür. Asal, sayılardan **en az birini** bölüyorsa bölme yapılır; bölünemeyen sayı aynen aşağı indirilir. Bütün sayılar 1 olunca durulur.

- **EKOK:** Sağ sütundaki **bütün** bölenlerin çarpımıdır.
- **EBOB:** Yalnızca sayıların **hepsini birlikte** böldüğü satırlardaki bölenlerin çarpımıdır.

Örneğin 12, 18 için: 2 ikisini de böler (6, 9) → 2 yalnızca 6'yı böler (3, 9) → 3 ikisini de böler (1, 3) → 3 yalnızca 3'ü böler (1, 1). EKOK = 2 · 2 · 3 · 3 = 36; ikisini birlikte bölen satırlar 2 ve 3 olduğundan EBOB = 2 · 3 = 6.

### Öklid (bölme) algoritması

Büyük sayılarda ya da asal çarpanlara ayırmanın zor olduğu durumlarda kullanılır. Temel fikir şudur: **EBOB(a, b) = EBOB(b, a'nın b'ye bölümünden kalan)**. Kalan 0 olana kadar bölmeye devam edilir; **sıfırdan önceki son kalan EBOB'dur.**

**Gerekçe:** a = b · q + r ise a ve b'yi bölen her sayı r = a − b · q'yu da böler; b ve r'yi bölen her sayı da a'yı böler. Yani (a, b) ile (b, r) ikililerinin ortak bölenleri aynıdır.

:::ornek Örnek 1 — Öklid algoritması
EBOB(391, 323) kaçtır?

A) 1
B) 13
C) 17
D) 19
E) 23
---
**1. adım:** 391 = 323 · 1 + 68.

**2. adım:** 323 = 68 · 4 + 51 (68 · 4 = 272; 323 − 272 = 51).

**3. adım:** 68 = 51 · 1 + 17.

**4. adım:** 51 = 17 · 3 + 0. Kalan sıfır oldu; sıfırdan önceki son kalan **17**'dir.

**Kontrol:** 391 = 17 · 23 ve 323 = 17 · 19; 23 ile 19 aralarında asal olduğu için EBOB gerçekten 17'dir ✓. D ve E seçenekleri, sayılardan yalnızca birinin çarpanıdır. **Doğru cevap: C.**
:::

:::ornek Örnek 2 — Üç sayının EBOB ve EKOK'u
84, 120 ve 180 sayılarının EKOK'unun EBOB'una oranı kaçtır?

A) 105
B) 140
C) 180
D) 210
E) 420
---
**1. adım (asal çarpanlar):**
- 84 = 2² · 3 · 7
- 120 = 2³ · 3 · 5
- 180 = 2² · 3² · 5

**2. adım (EBOB):** Üç sayıda da ortak olan asallar 2 ve 3'tür. En küçük üsler: 2², 3¹. EBOB = 4 · 3 = 12.

**3. adım (EKOK):** Bütün asallar en büyük üsleriyle: 2³ · 3² · 5 · 7 = 8 · 9 · 35 = 72 · 35 = 2 520.

**4. adım:** 2 520 / 12 = 210.

**Kontrol:** 2 520 / 84 = 30 ✓, 2 520 / 120 = 21 ✓, 2 520 / 180 = 14 ✓; 84/12 = 7, 120/12 = 10, 180/12 = 15 ve 7, 10, 15'in üçünü birden bölen 1'den büyük sayı yoktur ✓. **Doğru cevap: D.**
:::

## 3. EBOB ve EKOK'un Özellikleri

### İki sayının çarpımı

a ve b pozitif tam sayılar ise:

**a · b = EBOB(a, b) · EKOK(a, b)**

**Gerekçe:** Her asal çarpan için, a'daki ve b'deki üslerden küçüğü EBOB'a, büyüğü EKOK'a gider. İki sayının üsleri toplamı = küçük üs + büyük üs olduğundan çarpımlar eşittir. Örneğin 12 · 18 = 216 ve 6 · 36 = 216.

:::dikkat Sık yapılan hata
a · b = EBOB · EKOK eşitliği **yalnızca iki sayı için** geçerlidir. Üç sayı için genel olarak a · b · c ≠ EBOB · EKOK'tur. Örneğin 2, 4, 8 için çarpım 64, EBOB · EKOK ise 2 · 8 = 16'dır. Ayrıca EBOB ile EKOK karıştırılmamalıdır: "ortak asal çarpanların küçük üslüleri" EBOB'u, "bütün asal çarpanların büyük üslüleri" EKOK'u verir.
:::

### Aralarında asal sayılar

a ve b aralarında asal ise (ortak böleni yalnızca 1 ise):

- EBOB(a, b) = 1
- EKOK(a, b) = a · b

Örneğin 8 ve 15 için EBOB = 1, EKOK = 120. Ardışık iki sayı her zaman aralarında asaldır: EKOK(n, n + 1) = n(n + 1).

### a = EBOB · x gösterimi

EBOB(a, b) = d ise a ve b şu biçimde yazılabilir:

**a = d · x, b = d · y ve x ile y aralarında asal**

Bu durumda **EKOK(a, b) = d · x · y** olur. Bu gösterim, "EBOB'u ve EKOK'u verilen iki sayının toplamı en az kaçtır?" gibi soruların standart çözüm yoludur. x ile y'nin aralarında asal olması koşulu atlanırsa EBOB'u d'den büyük olan ikililer de yanlışlıkla sayılır.

### Katsayı ile çarpma

EBOB(k · a, k · b) = k · EBOB(a, b) ve EKOK(k · a, k · b) = k · EKOK(a, b). Sayılar aynı sayıyla çarpılırsa EBOB ve EKOK da o sayıyla çarpılır.

### Kesirlerin EBOB ve EKOK'u

Sadeleşmiş kesirler için:

- **EBOB(a/b, c/d) = EBOB(a, c) / EKOK(b, d)**
- **EKOK(a/b, c/d) = EKOK(a, c) / EBOB(b, d)**

Örneğin EKOK(3/4, 5/6) = EKOK(3, 5) / EBOB(4, 6) = 15/2. Kontrol: (15/2) ÷ (3/4) = 10 ve (15/2) ÷ (5/6) = 9; ikisi de tam sayıdır. Bu bilgi, turunu kesirli sürede tamamlayan koşucuların ya da kesirli uzunluklarla verilen kesme problemlerinin çözümünde kullanılır.

:::ornek Örnek 3 — EBOB · x gösterimi
EBOB'u 8, EKOK'u 240 olan iki farklı pozitif tam sayının toplamı en az kaçtır?

A) 88
B) 104
C) 136
D) 248
E) 256
---
**1. adım (gösterim):** a = 8x, b = 8y; x ile y aralarında asal.

**2. adım (EKOK):** EKOK = 8 · x · y = 240 → x · y = 30.

**3. adım (aralarında asal çarpan ikilileri):** 30 = 2 · 3 · 5 olduğundan (1, 30), (2, 15), (3, 10), (5, 6) ikililerinin hepsi aralarında asaldır.

**4. adım (toplam):** a + b = 8(x + y). x + y değerleri: 31, 17, 13, 11. En küçüğü 11 → a + b = 8 · 11 = 88.

**Kontrol:** Sayılar 40 ve 48'dir. 40 = 2³ · 5, 48 = 2⁴ · 3 → EBOB = 2³ = 8 ✓, EKOK = 2⁴ · 3 · 5 = 240 ✓. Ayrıca 40 · 48 = 1 920 = 8 · 240 ✓. E seçeneği (1, 30) ikilisinin verdiği en büyük toplamdır. **Doğru cevap: A.**
:::

## 4. EBOB mu, EKOK mu? Problemleri Ayırt Etme

Problemlerin en kritik adımı, EBOB'un mu EKOK'un mu arandığını belirlemektir. Şu ölçüt büyük ölçüde işe yarar:

- **Elimizdeki büyüklükler parçalanıyor, bölünüyor, paylaştırılıyorsa** ve parça boyutu "en büyük" isteniyorsa aranan sayı verilen sayıların **böleni**dir → **EBOB**. Sonuç, verilen sayıların her birinden küçük ya da onlara eşittir.
- **Küçük birimler bir araya getirilip büyük bir bütün oluşturuluyorsa ya da olaylar tekrar ediyor ve "ilk kez birlikte" gerçekleşmesi soruluyorsa** aranan sayı verilen sayıların **katı**dır → **EKOK**. Sonuç, verilen sayıların her birinden büyük ya da onlara eşittir.

| Problem ifadesi | Aranan |
|---|---|
| En büyük eş kareler kesmek | EBOB |
| Eşit aralıklarla en az ağaç dikmek | EBOB (aralık) |
| Farklı sıvıları karıştırmadan en az sayıda eş bidona doldurmak | EBOB (bidon hacmi) |
| Öğrencileri eşit sayıda kişiden oluşan en az gruba ayırmak | EBOB |
| Birlikte çalan ziller, aynı anda kalkan otobüsler | EKOK |
| Tuğlalarla en küçük küp, fayanslarla en küçük kare oluşturmak | EKOK |
| Dişli çarkların ilk kez başlangıç konumuna gelmesi | EKOK |
| Farklı sayılara bölündüğünde aynı kalanı veren en küçük sayı | EKOK |

Burada "en az" kelimesine aldanmamak gerekir: "en az sayıda bidon" sorusunda bidon sayısının en az olması için bidonun **en büyük** olması gerekir; bu yüzden EBOB kullanılır. Önemli olan, aranan büyüklüğün verilen sayıların **böleni mi katı mı** olduğudur.

## 5. EBOB Problemleri

### Eş kare kesme ve parçalama

a × b boyutlarındaki dikdörtgen, artık parça kalmadan en büyük eş karelere bölünecekse karenin kenarı EBOB(a, b) olur. Kare sayısı (a / EBOB) · (b / EBOB) ile bulunur.

### Ağaç dikme

- **Açık (doğrusal) bir yol** boyunca, iki uca da ağaç dikilerek: ağaç sayısı = uzunluk / aralık **+ 1**.
- **Kapalı bir alanın çevresine** (çokgen, daire): ağaç sayısı = çevre / aralık. Başlangıç noktası ile bitiş noktası aynı olduğundan +1 eklenmez.
- **Köşelere ağaç dikilmesi zorunluysa** aralık, kenar uzunluklarının her birini bölmelidir; en az ağaç için aralık **kenarların EBOB'u** alınır.
- Açık yolun iki ucuna da ağaç dikilmeyecekse sayı bir azalır (uzunluk / aralık − 1).

:::ornek Örnek 4 — Eş kare kesme
Boyutları 120 cm ve 84 cm olan dikdörtgen biçimindeki bir kumaş, hiç artmayacak biçimde en büyük eş karelere kesilecektir. Kaç kare elde edilir?

A) 35
B) 42
C) 60
D) 70
E) 84
---
**1. adım:** Kare kenarı hem 120'yi hem 84'ü bölmeli ve en büyük olmalıdır → EBOB(120, 84).

**2. adım:** 120 = 2³ · 3 · 5, 84 = 2² · 3 · 7 → EBOB = 2² · 3 = 12 cm.

**3. adım:** Uzun kenara 120/12 = 10, kısa kenara 84/12 = 7 kare sığar. Toplam 10 · 7 = 70 kare.

**Kontrol (alan):** Kumaşın alanı 120 · 84 = 10 080 cm², bir karenin alanı 144 cm²; 10 080 / 144 = 70 ✓. **Doğru cevap: D.**
:::

:::ornek Örnek 5 — Kapalı çevrede ağaç dikme
Kenar uzunlukları 72 m, 108 m ve 126 m olan üçgen biçimindeki bir parkın çevresine, her köşede birer ağaç bulunmak koşuluyla eşit aralıklarla ağaç dikilecektir. En az kaç ağaç gerekir?

A) 14
B) 15
C) 17
D) 18
E) 20
---
**1. adım:** Köşelere ağaç dikileceği için aralık, her kenarı tam bölmelidir. En az ağaç için aralık en büyük olmalıdır → EBOB(72, 108, 126).

**2. adım:** 72 = 2³ · 3², 108 = 2² · 3³, 126 = 2 · 3² · 7 → EBOB = 2 · 3² = 18 m.

**3. adım:** Çevre = 72 + 108 + 126 = 306 m. Kapalı çevre olduğundan ağaç sayısı = 306 / 18 = 17.

**Kontrol (kenar kenar):** Kenarlardaki aralık sayıları 72/18 = 4, 108/18 = 6, 126/18 = 7; toplam 17 aralık. Kapalı şekilde aralık sayısı ağaç sayısına eşittir ✓. D seçeneği, kapalı şekle yanlışlıkla +1 ekleyen öğrenci içindir. **Doğru cevap: C.**
:::

:::ornek Örnek 6 — Sıvıları bidonlara doldurma
Bir depoda 60 litre zeytinyağı, 84 litre ayçiçek yağı ve 108 litre mısır yağı vardır. Bu yağlar birbirine karıştırılmadan, hiç artmayacak biçimde, eşit hacimli bidonlara doldurulacaktır. En az kaç bidon gerekir?

A) 12
B) 18
C) 21
D) 24
E) 42
---
**1. adım:** Bidon sayısının en az olması için bidon hacmi en büyük olmalıdır. Hacim, her üç miktarı da bölmelidir → EBOB(60, 84, 108).

**2. adım:** 60 = 2² · 3 · 5, 84 = 2² · 3 · 7, 108 = 2² · 3³ → EBOB = 2² · 3 = 12 litre.

**3. adım:** Bidon sayıları: 60/12 = 5, 84/12 = 7, 108/12 = 9. Toplam 5 + 7 + 9 = 21.

**Kontrol:** 21 · 12 = 252 = 60 + 84 + 108 ✓. A seçeneği, bidon sayısı yerine bidon hacmini cevap olarak işaretleyen öğrenciyi hedefler. **Doğru cevap: C.**
:::

## 6. EKOK Problemleri

### Birlikte gerçekleşen olaylar

Belirli aralıklarla tekrarlanan olaylar (zil çalması, otobüs kalkması, ilaç alma, nöbet) birlikte gerçekleştikten sonra **ilk kez yeniden** birlikte gerçekleşmeleri için geçen süre, aralıkların EKOK'udur. n. kez birlikte gerçekleşme soruluyorsa başlangıç anının da sayılıp sayılmadığına dikkat edilir: başlangıç 1. kez ise n. kez birlikte olma anı başlangıçtan (n − 1) · EKOK sonradır.

### Gün hesabı

Haftanın günleri 7 günde bir tekrar ettiğinden, geçen gün sayısının **7'ye bölümünden kalan** kadar gün ileri sayılır.

### En küçük küp ve kare oluşturma

a × b × c boyutlarındaki tuğlalar aynı yönde dizilerek en küçük küp yapılacaksa küpün kenarı EKOK(a, b, c), gereken tuğla sayısı (kenar/a) · (kenar/b) · (kenar/c) olur. Dikdörtgen fayanslarla en küçük kare oluşturmada da aynı mantık iki boyutta uygulanır.

### Dişli çarklar

Birbirine geçmiş iki dişlide, belirli bir sürede **dönen toplam diş sayısı** iki dişli için aynıdır: (diş sayısı₁) · (tur₁) = (diş sayısı₂) · (tur₂). Dişlilerin ilk kez başlangıç konumuna birlikte dönmesi için dönen diş sayısı her iki diş sayısının da katı olmalıdır; en küçük değer **EKOK**'tur.

:::ornek Örnek 7 — Birlikte kalkış
Bir terminalden üç farklı hattın otobüsleri sırasıyla 12, 18 ve 30 dakikada bir kalkmaktadır. Üç hattın otobüsleri saat 07.15'te birlikte kalktığına göre, bir sonraki birlikte kalkış saat kaçtadır?

A) 08.45
B) 09.15
C) 09.45
D) 10.15
E) 10.45
---
**1. adım:** EKOK(12, 18, 30) aranır. 12 = 2² · 3, 18 = 2 · 3², 30 = 2 · 3 · 5 → EKOK = 2² · 3² · 5 = 180 dakika.

**2. adım:** 180 dakika = 3 saat.

**3. adım:** 07.15 + 3 saat = 10.15.

**Kontrol:** 180/12 = 15, 180/18 = 10, 180/30 = 6; üçü de tam sayıdır ✓. Daha küçük bir ortak kat yoktur, çünkü 90 sayısı 12'ye bölünmez. **Doğru cevap: D.**
:::

:::ornek Örnek 8 — Tuğlalarla küp
Boyutları 12 cm, 15 cm ve 20 cm olan dikdörtgenler prizması biçimindeki özdeş tuğlalar aynı yönde dizilerek içi dolu bir küp oluşturulacaktır. Bunun için en az kaç tuğla gerekir?

A) 12
B) 20
C) 30
D) 60
E) 120
---
**1. adım:** Küpün kenarı her üç boyutun da katı olmalıdır; en küçük küp için EKOK(12, 15, 20) alınır.

**2. adım:** 12 = 2² · 3, 15 = 3 · 5, 20 = 2² · 5 → EKOK = 2² · 3 · 5 = 60 cm.

**3. adım:** Her doğrultudaki tuğla sayısı: 60/12 = 5, 60/15 = 4, 60/20 = 3. Toplam 5 · 4 · 3 = 60 tuğla.

**Kontrol (hacim):** Küp hacmi 60³ = 216 000 cm³; bir tuğlanın hacmi 12 · 15 · 20 = 3 600 cm³; 216 000 / 3 600 = 60 ✓. Bu örnekte küp kenarı ile tuğla sayısının ikisi de 60'tır; bu bir rastlantıdır, soruda neyin istendiğini dikkatle okuyun. **Doğru cevap: D.**
:::

:::ornek Örnek 9 — Gün hesabı
Ali kütüphaneye 6 günde bir, Ayşe ise 8 günde bir gitmektedir. İkisi kütüphaneye ilk kez bir salı günü birlikte gitmiştir. Üçüncü kez birlikte gittikleri gün haftanın hangi günüdür?

A) Pazartesi
B) Salı
C) Çarşamba
D) Perşembe
E) Pazar
---
**1. adım:** EKOK(6, 8) = 24. Her 24 günde bir birlikte giderler.

**2. adım:** İlk birlikte gidiş salıdır (1. kez). 2. kez 24 gün sonra, 3. kez 48 gün sonra olur.

**3. adım:** 48 = 7 · 6 + 6 → 48 gün sonrası, haftanın günü bakımından 6 gün sonrası ile aynıdır.

**4. adım:** Salı + 6 gün: çarşamba (1), perşembe (2), cuma (3), cumartesi (4), pazar (5), **pazartesi (6)**.

**Kontrol:** 3 · 24 = 72 günü kullanan öğrenci 72 = 7 · 10 + 2 → perşembe bulur (D); bu, başlangıç gününü saymamaktan kaynaklanan tipik hatadır. **Doğru cevap: A.**
:::

## 7. Kalanlı Sayma Problemleri

Bu tür problemlerde bir sayının farklı sayılara bölümünden kalanlar verilir ve sayının kendisi istenir. İki temel durum vardır.

### Durum 1: Kalanlar eşit

x sayısı a, b ve c ile bölündüğünde her seferinde **aynı kalan k** elde ediliyorsa, x − k sayısı a, b ve c'nin üçüne de tam bölünür:

**x = EKOK(a, b, c) · n + k**

Örnek: Bir sınıftaki öğrenciler 3'erli, 4'erli ya da 5'erli gruplara ayrıldığında her seferinde 2 öğrenci açıkta kalıyor. Mevcut 100'den az ise sınıf en çok kaç kişidir? EKOK(3, 4, 5) = 60; x = 60n + 2; 100'den küçük en büyük değer 62'dir.

### Durum 2: "Bölen − kalan" farkları eşit

x sayısı a, b, c ile bölündüğünde kalanlar farklı ama **a − k₁ = b − k₂ = c − k₃ = d** ise, x + d sayısı a, b ve c'nin üçüne de tam bölünür:

**x = EKOK(a, b, c) · n − d**

Gerekçe: x = a · q + (a − d) = a(q + 1) − d olduğundan x + d = a(q + 1), yani a'nın katıdır. Diğer bölenler için de aynı durum geçerlidir.

Kaynak sorulardaki "her seferinde 1 artıyor" ifadesi Durum 1'in (k = 1) özel hâlidir; "her seferinde 1 eksik kalıyor" ifadesi ise Durum 2'nin (d = 1) özel hâlidir.

:::ornek Örnek 10 — Bölen ile kalan farkı sabit
6 ile bölündüğünde 2, 8 ile bölündüğünde 4, 9 ile bölündüğünde 5 kalanını veren üç basamaklı en küçük doğal sayı kaçtır?

A) 104
B) 124
C) 140
D) 148
E) 212
---
**1. adım (fark kontrolü):** 6 − 2 = 4, 8 − 4 = 4, 9 − 5 = 4. Farklar eşit olduğundan x + 4, hem 6'nın hem 8'in hem 9'un katıdır.

**2. adım (EKOK):** 6 = 2 · 3, 8 = 2³, 9 = 3² → EKOK = 2³ · 3² = 72.

**3. adım:** x + 4 = 72n → x = 72n − 4. n = 1 için 68 (iki basamaklı), n = 2 için 140 (üç basamaklı).

**Kontrol:** 140 = 6 · 23 + 2 ✓; 140 = 8 · 17 + 4 ✓; 140 = 9 · 15 + 5 ✓. A seçeneğindeki 104, 6'ya bölümünden 2 ve 9'a bölümünden 5 kalanını verir; ancak 8'e tam bölünür (104 = 8 · 13). Yalnızca bazı koşulları sağlayan sayıyı seçmek yetmez, **bütün koşullar kontrol edilmelidir.** E seçeneğindeki 212 = 72 · 3 − 4 bütün koşulları sağlar ama üç basamaklı en küçük sayı değildir. **Doğru cevap: C.**
:::

:::ornek Örnek 11 — Dişli çarklar
Birbirine geçmiş iki dişli çarktan birinde 36, diğerinde 48 diş vardır. Çarklar döndürülmeye başlandıktan sonra ikisinin de ilk kez aynı anda başlangıç konumuna gelmesi için küçük çark kaç tur atmalıdır?

A) 3
B) 4
C) 6
D) 12
E) 144
---
**1. adım:** Her iki çarkta da dönen diş sayısı aynıdır. Bu sayı 36'nın katı olmalı (küçük çark tam tur atsın) ve 48'in katı olmalıdır (büyük çark tam tur atsın).

**2. adım:** 36 = 2² · 3², 48 = 2⁴ · 3 → EKOK = 2⁴ · 3² = 144 diş.

**3. adım:** Küçük çark 144/36 = 4 tur, büyük çark 144/48 = 3 tur atar.

**Kontrol:** 4 · 36 = 144 = 3 · 48 ✓. A seçeneği büyük çarkın tur sayısıdır; E seçeneği dönen diş sayısıdır. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata
Kalanlı problemlerde iki durumu karıştırmayın. **Kalanlar eşitse** kalan EKOK'un katına **eklenir** (EKOK · n + k). **Bölen − kalan farkları eşitse** fark EKOK'un katından **çıkarılır** (EKOK · n − d). Hangisinin geçerli olduğunu anlamak için önce kalanların, eşit değilse bölen − kalan farklarının eşit olup olmadığına bakın. Ayrıca "1'den büyük", "üç basamaklı", "100'den az" gibi ek koşullar, n'nin hangi değerinin alınacağını belirler; n = 0 durumunu (x = k) gözden kaçırmayın.
:::

## 8. Özet Tablo

| Konu | Kural | Not |
|---|---|---|
| EBOB | Ortak asalların küçük üsleri | Sayıların en küçüğünü aşmaz |
| EKOK | Bütün asalların büyük üsleri | Sayıların en büyüğünden küçük değil |
| Öklid | EBOB(a, b) = EBOB(b, kalan) | Sıfırdan önceki son kalan |
| İki sayı | a · b = EBOB · EKOK | Üç sayıda geçerli değil |
| Aralarında asal | EBOB = 1, EKOK = a · b | Ardışık sayılar |
| Gösterim | a = dx, b = dy, (x, y) aralarında asal | EKOK = dxy |
| Kesirler | EKOK = EKOK(paylar)/EBOB(paydalar) | Kesirler sadeleşmiş olmalı |
| Eş kare | Kenar = EBOB | Sayı = (a/EBOB)(b/EBOB) |
| Açık yol | uzunluk/aralık + 1 | İki uca da dikiliyorsa |
| Kapalı çevre | çevre/aralık | +1 yok |
| Birlikte olay | EKOK | n. kez → (n − 1) · EKOK sonra |
| Küp/kare oluşturma | Kenar = EKOK | Adet = boyutların oranları çarpımı |
| Dişli | Diş · tur sabit | Dönen diş = EKOK |
| Kalanlar eşit | EKOK · n + k | "Hep 1 artıyor" |
| Fark eşit | EKOK · n − d | "Hep 1 eksik" |

:::akilda Akılda kalsın
**Parçala → EBOB, birleştir/tekrarla → EKOK.** Aradığınız sayı verilenleri **bölüyorsa** EBOB, verilenlerin **katıysa** EKOK'tur. "En az bidon", "en az ağaç" gibi ifadelerde "en az" kelimesine değil, aranan büyüklüğün bölen mi kat mı olduğuna bakın. İki sayı için **a · b = EBOB · EKOK**; EBOB'u ve EKOK'u bilinen iki sayı için **a = dx, b = dy** gösterimi her zaman ilk adımdır.
:::

## 9. Sınava Hazırlık: Soru Tipleri ve Çözüm Stratejileri

### En sık karşılaşılan soru tipleri

1. **Doğrudan hesaplama:** Asal çarpanlara ayrılmış ya da ayrılması kolay sayıların EBOB ve EKOK'u. Asal çarpanlara ayırma en güvenli yöntemdir; sonuçları "EBOB her sayıyı böler mi, her sayı EKOK'u böler mi" sorularıyla kontrol edin.
2. **EBOB · EKOK ilişkisi:** "EBOB'u ve EKOK'u verilen iki sayının toplamı/farkı en az/en çok" soruları. a = dx, b = dy yazın; x · y = EKOK/EBOB çarpanlarını aralarında asal ikililere ayırın.
3. **Geometrik EBOB soruları:** Kare kesme, kapalı ve açık yollarda ağaç dikme. Kapalı/açık ayrımı ve köşe koşulu sonucun ±1 değişmesine yol açar; çizim yapmak hatayı azaltır.
4. **Zaman EKOK soruları:** Saat ve gün hesabı. Dakikayı saate, gün sayısını haftaya çevirirken 60 ve 7 ile bölmeyi dikkatle yapın; "ilk kez" ile "n. kez" ayrımını belirleyin.
5. **Kalanlı sayma soruları:** Önce kalanların, sonra bölen − kalan farklarının eşit olup olmadığına bakın; uygun formülü yazıp ek koşula göre n'yi seçin.
6. **Dişli ve tur soruları:** Diş sayısı ile tur sayısının çarpımının sabit olduğunu kullanın.

### Zaman kazandıran stratejiler

- **Seçeneklerle sağlama:** Kalanlı sorularda seçenekleri bütün koşullara uygulamak çoğu zaman en hızlı yoldur; tek koşulu sağlayan tuzak seçeneklere dikkat edin.
- **Büyüklük kontrolü:** EBOB sorusunda cevap verilen sayılardan büyük, EKOK sorusunda küçük çıkıyorsa hata vardır.
- **Birim kontrolü:** Cevabın parça boyutu mu, parça sayısı mı, süre mi, saat mi olduğunu soru kökünden tekrar okuyun; seçeneklerde genellikle ara sonuçlar da bulunur.

### Çalışma önerisi

- Bölünebilme konusundaki asal çarpanlara ayırma becerisini pekiştirin; EBOB-EKOK sorularının büyük çoğunluğu bu adımla başlar.
- "Parçala/birleştir" ayrımını her problemde yüksek sesle söyleyerek alışkanlık hâline getirin.
- Bu uygulamadaki hap bilgi kartlarıyla tabloyu tekrar edin; ardından karışık problem setleri çözerek EBOB ve EKOK ayrımını hızlandırın.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın sayılar ve cebir öğrenme alanındaki ilgili kazanımları ile ÖSYM'nin TYT ve KPSS Temel Matematik kapsamı esas alınarak, yerleşik sayılar kuramı bilgisi (aritmetiğin temel teoremi, Öklid algoritması) doğrultusunda özgün olarak hazırlanmıştır. Örnek sorular özgündür; her sonuç doğrudan bölme ya da ikinci bir yöntemle kontrol edilmiştir.
:::
