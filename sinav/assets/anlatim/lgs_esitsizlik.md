:::bilgi Bu konuda neler öğreneceksiniz?
- Eşitsizlik kavramı ve <, >, ≤, ≥ sembollerinin anlamı
- Günlük yaşamdaki durumları ("en az", "en fazla", "aşmamalı") eşitsizlik olarak yazma
- Birinci dereceden bir bilinmeyenli eşitsizlikleri sayı doğrusunda gösterme (içi dolu ve içi boş daire)
- İki sınırlı eşitsizlikler ve tam sayı çözümlerini sayma
- Eşitsizliklerin özellikleri: toplama-çıkarma, pozitif sayıyla ve negatif sayıyla çarpma-bölme
- Birinci dereceden bir bilinmeyenli eşitsizlikleri çözme (parantezli ve paydalı)
- Bütçe, kapasite, ortalama, tarife gibi gerçek yaşam problemleri
:::

## 1. Eşitsizlik Kavramı

İki niceliği karşılaştırırken her zaman "eşittir" diyemeyiz. Bir asansörün taşıyabileceği yük, bir sınavda geçmek için gereken puan, bir otoyoldaki hız sınırı bir değere **eşit** olmak zorunda değildir; o değerden **küçük**, **büyük** ya da **en fazla/en az** o değer kadar olabilir. Bu tür karşılaştırmaları gösteren ifadelere **eşitsizlik** denir.

| Sembol | Okunuşu | Örnek | Anlamı |
|---|---|---|---|
| < | küçüktür | x < 5 | x, 5'ten küçük |
| > | büyüktür | x > −1 | x, −1'den büyük |
| ≤ | küçük ya da eşittir | x ≤ 8 | x en fazla 8 |
| ≥ | büyük ya da eşittir | x ≥ 18 | x en az 18 |

Sembolün "ağzı" her zaman büyük olana açılır: 3 < 7 ve 7 > 3 aynı bilgiyi verir.

### Denklem ile eşitsizlik farkı

2x + 1 = 7 denkleminin tek bir çözümü vardır: x = 3. Oysa 2x + 1 < 7 eşitsizliğinin çözümü x < 3'tür; yani 2, 1, 0, −5, 2,9 gibi **sonsuz sayıda** sayı bu eşitsizliği sağlar. Eşitsizliğin çözümü çoğunlukla tek bir sayı değil, bir **sayı aralığıdır**.

### Bir sayının eşitsizliği sağlayıp sağlamadığı

Bir sayı eşitsizlikte yerine yazılır; ortaya çıkan ifade doğruysa o sayı bir çözümdür. x = −2 için 3x + 4 > −5 → −6 + 4 = −2 > −5 doğrudur; −2 bir çözümdür.

:::ornek Örnek 1 — Çözüm olan sayıyı bulma
Aşağıdaki sayılardan hangisi 4 − 2x ≥ 8 eşitsizliğini sağlar?

A) 0
B) −1
C) −2
D) 1
E) 3
---
**1. yol (deneme):** Seçenekler yerine yazılır:

- x = 0: 4 ≥ 8 yanlış
- x = −1: 4 + 2 = 6 ≥ 8 yanlış
- x = −2: 4 + 4 = 8 ≥ 8 **doğru**
- x = 1: 2 ≥ 8 yanlış
- x = 3: −2 ≥ 8 yanlış

**2. yol (çözme):** −2x ≥ 4 → x ≤ −2 (negatife bölündü, yön döndü). Seçeneklerden yalnızca −2 bu koşulu sağlar. **Doğru cevap: C.**

≥ sembolünde sınır değer çözüme dahildir; −2 için iki taraf eşit çıktığı hâlde eşitsizlik sağlanır. B seçeneği, yön değiştirilmeden x ≥ −2 bulunmasıyla seçilen çeldiricidir.
:::

**Sınav ipucu:** LGS'de eşitsizlik soruları çoğunlukla bir bağlamın içinde gelir. Sembolü doğru seçmek, sorunun yarısını çözmek demektir; her sembolü "dahil mi, değil mi?" sorusuyla kontrol edin.

## 2. Günlük Dilden Eşitsizliğe

Günlük yaşamdaki kısıtlamalar belirli kalıplarla ifade edilir. Bu kalıpları sembole çevirmek konunun temelidir.

| Günlük ifade | Sembol | Örnek |
|---|---|---|
| en az, en düşük, -den az olmamalı | ≥ | En az 50 puan: p ≥ 50 |
| en fazla, en çok, aşmamalı, geçmemeli | ≤ | En fazla 8 kişi: k ≤ 8 |
| -den fazla, üzerinde, aşan | > | 90 km/sa üzerinde: h > 90 |
| -den az, altında, daha düşük | < | 5 kg'dan hafif: m < 5 |
| büyük değil | ≤ | 10'dan büyük değil: x ≤ 10 |
| küçük değil | ≥ | 3'ten küçük değil: x ≥ 3 |

Bir eşitsizlik bazen iki sınır içerir: "12 yaşından büyük, 18 yaşından küçük" → 12 < y < 18; "en az 2, en fazla 6 kişi" → 2 ≤ k ≤ 6.

:::ornek Örnek 2 — Sözel ifadeyi sembole çevirme
Bir otoparkın girişinde "Yüksekliği 2,10 metreyi aşan araçlar giremez." uyarısı bulunmaktadır.

Otoparka girebilecek bir aracın yüksekliği h metre olduğuna göre h için aşağıdakilerden hangisi doğrudur?

A) h < 2,10
B) h ≤ 2,10
C) h > 2,10
D) h ≥ 2,10
E) h = 2,10
---
"2,10 metreyi aşan" araçlar giremez; aşmayan araçlar, yani tam 2,10 metre ya da daha alçak araçlar girebilir. Bu ≤ ile gösterilir: h ≤ 2,10. **Doğru cevap: B.**

A seçeneği tam 2,10 m olan aracı dışarıda bırakır; oysa uyarı yalnızca 2,10'u **aşan** araçları yasaklar. C ise giremeyen araçları anlatır.
:::

:::ornek Örnek 3 — İki koşulu birlikte yazma
Bir yüzme kursuna kayıt için yaşın en az 7, en fazla 12 olması gerekmektedir. Bu kursa kayıt olabilecek bir çocuğun yaşı y ile gösterilirse aşağıdakilerden hangisi doğrudur?

A) 7 < y < 12
B) 7 ≤ y < 12
C) 7 < y ≤ 12
D) 7 ≤ y ≤ 12
E) y ≤ 7 ya da y ≥ 12
---
"En az 7" → y ≥ 7 (7 dahil). "En fazla 12" → y ≤ 12 (12 dahil). Birlikte: 7 ≤ y ≤ 12. **Doğru cevap: D.**

E seçeneği kursa kayıt olamayanları anlatmaya çalışır ama o da yanlış yazılmıştır (7 ve 12 yaşındakiler kayıt olabilir). A, B, C seçeneklerinde sınırlardan en az biri dışarıda bırakılmıştır.
:::

:::dikkat Sık yapılan hata: "En az" ile "en fazla"yı karıştırmak
"En az 18 yaş" demek 18 ve üzeri demektir (≥); en az ifadesi bir **alt sınır** koyar. "En fazla 600 kg" demek 600 ve altı demektir (≤); en fazla ifadesi bir **üst sınır** koyar. Hangi yönün serbest olduğunu düşünün: "en az" için büyük değerler serbesttir, "en fazla" için küçük değerler serbesttir.
:::

**Sınav ipucu:** Soru kökünde "aşmamalı", "geçmemeli", "büyük değil" gibi olumsuz ifadeler varsa sembolü bulmadan önce cümleyi olumlu hâle getirin: "aşmamalı" = "en fazla".

## 3. Sayı Doğrusunda Gösterim

Eşitsizliğin çözüm kümesi sayı doğrusunda gösterilir:

- **Sınır sayı dahil değilse** (< ya da >): o noktada **içi boş daire** çizilir.
- **Sınır sayı dahilse** (≤ ya da ≥): o noktada **içi dolu daire** çizilir.
- **Büyüktür** (> ya da ≥) durumunda çözüm sınırın **sağındadır**; ok sağa doğrudur.
- **Küçüktür** (< ya da ≤) durumunda çözüm sınırın **solundadır**; ok sola doğrudur.

| Eşitsizlik | Daire | Yön |
|---|---|---|
| x > 2 | 2'de içi boş | Sağa |
| x ≥ 2 | 2'de içi dolu | Sağa |
| x < −1 | −1'de içi boş | Sola |
| x ≤ −1 | −1'de içi dolu | Sola |
| −3 < x ≤ 4 | −3'te boş, 4'te dolu | Arası boyanır |

### İki sınırlı eşitsizlikler

−3 < x ≤ 4 gibi bir eşitsizlik, x'in hem −3'ten büyük hem de 4'ten küçük ya da eşit olduğunu söyler. Sayı doğrusunda iki sınır arasındaki bölge boyanır; uçlardaki daireler kendi sembollerine göre çizilir.

### Tam sayı çözümlerini sayma

−3 < x ≤ 4 için tam sayı çözümler −2, −1, 0, 1, 2, 3, 4'tür; toplam 7 tane. −3 dahil değil, 4 dahildir. Genel bir yol: iki sınır da dahilse tam sayı sayısı "büyük − küçük + 1"dir; biri dahil değilse 1 azaltılır, ikisi de dahil değilse 2 azaltılır. Burada 4 − (−3) + 1 = 8, bir uç dahil değil → 7.

:::ornek Örnek 4 — Gösterimden eşitsizliğe
Sayı doğrusunda −4 noktasında içi dolu, 1 noktasında içi boş bir daire çizilmiş ve iki daire arasındaki bölge boyanmıştır.

Bu gösterimi sağlayan tam sayıların toplamı kaçtır?

A) −10
B) −9
C) −6
D) −5
E) 0
---
Gösterimin eşitsizliği: −4 ≤ x < 1. Tam sayılar: −4, −3, −2, −1, 0.

Toplam: −4 − 3 − 2 − 1 + 0 = −10. **Doğru cevap: A.**

B seçeneği 1'in de toplama katılmasıdır (−10 + 1 = −9); içi boş daire 1'in çözüme dahil olmadığını gösterir. C seçeneği −4'ün dışarıda bırakılmasıdır.
:::

**Sınav ipucu:** LGS'de sayı doğrusu şekil olarak verilir; uygulamada ise sözle anlatılabilir. Her durumda önce iki soruyu cevaplayın: "Sınır dahil mi?" ve "Hangi yöne?" Ardından sembolü yazın.

## 4. Eşitsizliğin Özellikleri

Eşitsizlik çözerken denklem çözmeye benzer adımlar kullanırız; ama **bir kritik fark** vardır.

### Toplama ve çıkarma

Bir eşitsizliğin iki tarafına aynı sayı eklenirse ya da iki tarafından aynı sayı çıkarılırsa yön **değişmez**.

3 < 7 → 3 + 5 < 7 + 5 → 8 < 12 ✓
x + 6 ≥ 2 → x ≥ −4

### Pozitif sayıyla çarpma ve bölme

İki taraf aynı **pozitif** sayıyla çarpılır ya da bölünürse yön **değişmez**.

4 < 10 → 4 · 2 < 10 · 2 → 8 < 20 ✓
5x > 30 → x > 6

### Negatif sayıyla çarpma ve bölme

İki taraf aynı **negatif** sayıyla çarpılır ya da bölünürse yön **değişir**.

4 < 10 → 4 · (−1) ? 10 · (−1) → −4 > −10 ✓ (yön döndü)
−3x < 12 → x > −4

Neden? Sayı doğrusunda negatif bir sayıyla çarpmak, sayıları sıfıra göre "ayna görüntüsüne" taşır. 4 sayısı 10'un solundayken −4 sayısı −10'un sağına geçer. Sıralama tersine döner, bu yüzden sembol de dönmelidir.

:::ornek Örnek 5 — Kuralın sayılarla doğrulanması
2 < 6 eşitsizliğinin iki tarafına sırasıyla aşağıdaki işlemler uygulanıyor. Hangi işlemden sonra eşitsizliğin yönü değişir?

A) İki tarafa 4 eklemek
B) İki taraftan 10 çıkarmak
C) İki tarafı 3 ile çarpmak
D) İki tarafı −2 ile çarpmak
E) İki tarafı 2'ye bölmek
---
- A: 6 < 10 → yön aynı
- B: −8 < −4 → yön aynı (negatif sonuçlar çıksa da çıkarma işlemi yönü değiştirmez)
- C: 6 < 18 → yön aynı
- D: −4 ve −12 → −4 > −12 → **yön değişti**
- E: 1 < 3 → yön aynı

**Doğru cevap: D.** B seçeneği, sonuçlar negatif olduğu için yönün değiştiği sanılmasıyla çeldirici olur; yön yalnızca negatif sayıyla **çarpma ya da bölmede** değişir.
:::

:::dikkat Sık yapılan hata: Negatif sayıya bölerken yönü değiştirmemek
−2x > 8 eşitsizliğinden x > −4 bulmak, bu konunun en yaygın hatasıdır. Doğrusu x < −4'tür. Kendinizi kontrol etmek için çözümün içinden bir sayı seçip eşitsizliğe yazın: x = −5 için −2 · (−5) = 10 > 8 ✓; x = 0 için 0 > 8 yanlış. Bu deneme her zaman doğru yönü gösterir.
:::

**Sınav ipucu:** Negatif katsayıyla uğraşmak istemiyorsanız x'li terimi katsayısı pozitif olacak tarafa toplayın. 5 − 3x > 11 yerine 5 − 11 > 3x → −6 > 3x → −2 > x, yani x < −2. Böylece yön değişimi hiç gerekmez.

## 5. Birinci Dereceden Bir Bilinmeyenli Eşitsizlikleri Çözme

Çözüm adımları denkleme benzer:

1. Parantezler açılır.
2. Payda varsa iki taraf paydaların EKOK'u (pozitif) ile çarpılır.
3. Bilinmeyenli terimler bir tarafa, sabitler diğer tarafa toplanır.
4. Bilinmeyenin katsayısına bölünür; **katsayı negatifse yön değiştirilir**.
5. Çözüm bir sayı kontrolüyle doğrulanır.

### Parantezli eşitsizlik

2(x − 3) ≥ 5x + 3
2x − 6 ≥ 5x + 3
−3x ≥ 9
x ≤ −3 (negatife bölündü, yön döndü)

Kontrol: x = −4 için 2 · (−7) = −14 ≥ −20 + 3 = −17 ✓

### Paydalı eşitsizlik

(x − 1)/2 − (x + 2)/3 > 1
İki taraf 6 ile çarpılır: 3(x − 1) − 2(x + 2) > 6
3x − 3 − 2x − 4 > 6
x − 7 > 6 → x > 13

### İki sınırlı eşitsizliği çözme

−5 < 2x + 1 ≤ 9 gibi eşitsizliklerde her işlem **üç tarafa birden** uygulanır:

−5 − 1 < 2x ≤ 9 − 1 → −6 < 2x ≤ 8 → −3 < x ≤ 4.

Ortadaki ifadenin katsayısı negatifse yön iki yerde birden değişir: −1 ≤ 3 − 2x < 7 → −4 ≤ −2x < 4 → 2 ≥ x > −2, yani −2 < x ≤ 2.

:::ornek Örnek 6 — Parantezli eşitsizlik
4(1 − x) < 2(x + 5) eşitsizliğinin çözümü aşağıdakilerden hangisidir?

A) x > −1
B) x < −1
C) x > 1
D) x < 1
E) x > −6
---
Parantezler açılır: 4 − 4x < 2x + 10.

x'li terimler sağa, sabitler sola toplanır: 4 − 10 < 2x + 4x → −6 < 6x → −1 < x.

Yani x > −1. **Doğru cevap: A.**

x'li terimleri pozitif katsayılı tarafa topladığımız için yön değişimiyle uğraşmadık. Terimler sola toplansaydı −6x < 6 → x > −1 (negatife bölündü, yön döndü) aynı sonuç bulunurdu. B seçeneği bu ikinci yolda yön değişiminin unutulmasıdır.
:::

:::ornek Örnek 7 — Paydalı eşitsizlik ve tam sayı
(x + 4)/3 − (x − 2)/2 ≥ 1 eşitsizliğini sağlayan en büyük tam sayı kaçtır?

A) 4
B) 5
C) 6
D) 7
E) 8
---
EKOK(3, 2) = 6; iki taraf 6 ile çarpılır: 2(x + 4) − 3(x − 2) ≥ 6.

2x + 8 − 3x + 6 ≥ 6 → −x + 14 ≥ 6 → −x ≥ −8 → x ≤ 8.

En büyük tam sayı 8'dir. **Doğru cevap: E.**

Kontrol: x = 8 için 12/3 − 6/2 = 4 − 3 = 1 ≥ 1 ✓. D seçeneği ≥ yerine > alınıp sınırın dışarıda bırakılmasıdır. Sık yapılan bir diğer hata −3 · (−2) = +6 yerine −6 yazmaktır: −x + 2 ≥ 6 → x ≤ −4 olur ve seçeneklerde yoktur.
:::

:::ornek Örnek 8 — İki sınırlı eşitsizlik
−4 ≤ 5 − 3x < 11 eşitsizliğini sağlayan tam sayıların sayısı kaçtır?

A) 3
B) 4
C) 5
D) 6
E) 7
---
Üç taraftan 5 çıkarılır: −9 ≤ −3x < 6.

Üç taraf −3'e bölünür; iki sembolün de yönü değişir: 3 ≥ x > −2, yani −2 < x ≤ 3.

Tam sayılar: −1, 0, 1, 2, 3 → 5 tane. **Doğru cevap: C.**

B seçeneği (4) uçların ikisinin de dışarıda bırakılmasıyla (−2 < x < 3), D seçeneği (6) ise ikisinin de dahil edilmesiyle (−2 ≤ x ≤ 3) bulunur. Bölmeden sonra eşitsizliği küçükten büyüğe yeniden yazmak karışıklığı önler.
:::

**Sınav ipucu:** Çözümün sonunda bulduğunuz aralıktan bir sayı seçip asıl eşitsizliğe yazın. Bu tek kontrol, yön hatalarını ve işaret hatalarını aynı anda yakalar.

## 6. Çözüm Kümesini Bağlama Göre Yorumlama

Gerçek yaşam problemlerinde çözüm bir sayı aralığı olarak çıkar; ama soru genellikle tek bir sayı ister ("en fazla kaç kitap?", "en az kaç öğrenci?"). Bu durumda:

- Nicelik **tam sayı** olmalıysa (kişi, koli, kitap, sefer), aralıktaki uygun tam sayı seçilir.
- "**En fazla**" sorusunda üst sınır alınır; sınır ondalıklıysa **aşağı** yuvarlanır. x ≤ 11,8 → en fazla 11.
- "**En az**" sorusunda alt sınır alınır; sınır ondalıklıysa **yukarı** yuvarlanır. x ≥ 19,2 → en az 20.
- Sembol < ya da > ise sınırın kendisi dahil değildir: x < 20 → en fazla 19.

| Çözüm | Soru | Cevap |
|---|---|---|
| x ≤ 12 | En fazla kaç? | 12 |
| x < 12 | En fazla kaç? | 11 |
| x ≤ 12,6 | En fazla kaç? | 12 |
| x ≥ 7,3 | En az kaç? | 8 |
| x > 7 | En az kaç? | 8 |

:::ornek Örnek 9 — Yuvarlama ve bağlam
Bir kafeterya, öğrenci kulübünün etkinliği için 750 TL sabit salon ücreti ve kişi başı 85 TL ikram ücreti almaktadır. Kulübün bütçesi 4 000 TL'dir.

Etkinliğe en fazla kaç kişi katılabilir?

A) 36
B) 37
C) 38
D) 39
E) 47
---
Katılımcı sayısı n olsun: 750 + 85n ≤ 4 000 → 85n ≤ 3 250 → n ≤ 38,2…

Kişi sayısı tam sayı olduğundan ve bütçe aşılamayacağından en fazla 38 kişi katılabilir. **Doğru cevap: C.**

Kontrol: 38 kişi için 750 + 3 230 = 3 980 TL ✓; 39 kişi için 4 065 TL, bütçe aşılır. D seçeneği yukarı yuvarlamadır. E seçeneği salon ücreti düşülmeden 4 000'in 85'e bölünmesidir.
:::

**Sınav ipucu:** Yuvarlama kararını verirken bulduğunuz sayının bir fazlasını ya da bir eksiğini koşulda deneyin. Koşulu bozan değer, cevabın sınırını kesinleştirir.

## 7. Eşitsizlik Problemleri

LGS'de eşitsizlik soruları çoğunlukla şu bağlamlarla gelir:

- **Bütçe:** sabit harcama + birim fiyat · adet ≤ bütçe
- **Kapasite:** sabit yük + birim yük · adet ≤ kapasite (asansör, kamyon, tekne)
- **Ortalama:** puanlar toplamı / sınav sayısı ≥ hedef ortalama
- **Tarife karşılaştırma:** A'nın ücreti < B'nin ücreti
- **Geometri:** çevre ya da alan bir değeri aşmamalı
- **Zaman ve miktar:** depoda en az belirli miktar su kalmalı

:::ornek Örnek 10 — Ortalama problemi
Bir yüzücünün ilk dört yarıştaki dereceleri 62, 58, 60 ve 59 saniyedir. Yüzücünün takıma seçilmesi için beş yarışın ortalamasının en fazla 59 saniye olması gerekmektedir.

Yüzücü beşinci yarışta en fazla kaç saniyelik derece yapmalıdır?

A) 54
B) 55
C) 56
D) 57
E) 59
---
Beşinci derece x saniye olsun: (62 + 58 + 60 + 59 + x)/5 ≤ 59.

İlk dört derecenin toplamı 239'dur. İki taraf 5 ile çarpılır: 239 + x ≤ 295 → x ≤ 56.

**Doğru cevap: C.**

Yüzmede derece ne kadar küçükse o kadar iyidir; bu yüzden "en fazla" sınırı konmuştur. E seçeneği hedef ortalamanın gereken derece sanılmasıdır. İlk dört derecenin ortalaması 59,75 saniye olduğu için açığı kapatmak üzere 59'dan daha iyi (küçük) bir derece gerekir.
:::

:::ornek Örnek 11 — Tarife karşılaştırma
Bir bisiklet kiralama noktasında iki seçenek vardır:

- Seçenek K: 60 TL sabit ücret ve saati 25 TL
- Seçenek L: Sabit ücret yok, saati 40 TL

Bisikleti kaç saatten **fazla** kiralayan biri için K seçeneği daha avantajlıdır?

A) 2
B) 3
C) 4
D) 5
E) 6
---
t saat kiralama için K: 60 + 25t, L: 40t. K'nın daha ucuz olması için:

60 + 25t < 40t → 60 < 15t → t > 4.

4 saatte iki seçenek eşittir (160 TL). 4 saatten fazla kiralayan için K daha ucuzdur. **Doğru cevap: C.**

Grafik yorumu: L'nin doğrusu orijinden başlar ve daha diktir (eğim 40); K'nın doğrusu 60'tan başlar ama daha yatıktır (eğim 25). İki doğru t = 4'te kesişir; bu noktadan sonra K'nın doğrusu altta kalır.
:::

:::ornek Örnek 12 — Geometri bağlamı
Bir bahçıvan, uzun kenarı kısa kenarının 3 katı olan dikdörtgen biçimindeki bir bahçenin etrafını çitle çevirecektir. Elinde 96 metre çit vardır ve çitin tamamını kullanmak zorunda değildir. Kısa kenar tam sayı metre olacağına göre bahçenin alanı en fazla kaç metrekare olabilir?

A) 144
B) 288
C) 363
D) 432
E) 576
---
Kısa kenar x, uzun kenar 3x olsun. Çevre: 2(x + 3x) = 8x ≤ 96 → x ≤ 12.

Alan 3x², x büyüdükçe büyür. En büyük kısa kenar 12 m, uzun kenar 36 m. Alan: 12 · 36 = 432 m². **Doğru cevap: D.**

C seçeneği (363), ≤ sembolünün < gibi okunup x = 11 alınmasıdır (11 · 33); oysa 12 m'de çit tam yetmektedir. E seçeneği (576) bahçenin kare sanılmasıdır (kenar 96 : 4 = 24). B seçeneği (288) uzun kenarın 2x alınmasıdır. Alan hesabında uzun kenarın 3x olduğunu unutmayın.
:::

:::ornek Örnek 13 — Kesinlik sorusu
a ve b gerçek sayılar ve a < b < 0 olduğuna göre aşağıdakilerden hangisi kesinlikle doğrudur?

A) a + b > 0
B) a · b < 0
C) −a < −b
D) a − b < 0
E) a/b < 1
---
a ve b negatif, a daha küçüktür (örneğin a = −5, b = −2).

- A: −7 > 0 yanlış.
- B: Negatif · negatif = pozitif: 10 < 0 yanlış.
- C: −1 ile çarpınca yön döner: −a > −b; 5 > 2. Yani −a < −b yanlış.
- D: a < b olduğundan a − b < 0 kesinlikle doğru. −5 − (−2) = −3 < 0 ✓
- E: a/b = 2,5 > 1; yanlış.

**Doğru cevap: D.** "Kesinlikle doğru" sorularında, yanlışları elemek için tek bir sayısal örnek yeterlidir; doğru seçeneği ise kurala dayanarak doğrulamak gerekir: a < b ise iki taraftan b çıkarılınca a − b < 0.
:::

:::dikkat Sık yapılan hata: Problemdeki sabit değeri unutmak
"Asansör en fazla 640 kg taşır, içinde 75 kg'lık görevli var" gibi problemlerde sabit değer (75 kg, kayıt ücreti, sabit ücret) eşitsizliğe yazılmazsa cevap çoğunlukla seçeneklerde bir çeldirici olarak bulunur. Eşitsizliği kurmadan önce problemdeki **sabit** ve **değişen** nicelikleri ayrı ayrı listeleyin.
:::

**Sınav ipucu:** Problem sorularında cevabı bulduktan sonra koşulda yerine koyun ve bir fazlasını da deneyin. "En fazla 22 koli" diyorsanız 22 koli sınırı aşmamalı, 23 koli aşmalıdır.

## 8. Doğrusal Denklemlerle Bağlantı ve Programdaki Yeri

Eşitsizlikler, doğrusal denklemler konusunun doğal devamıdır. Bir tarife karşılaştırmasında iki doğrusal ifadenin **eşit** olduğu nokta denklemle, birinin diğerinden **küçük** olduğu bölge eşitsizlikle bulunur. Grafikte iki doğrunun kesişim noktası eşitlik anını, kesişimden önceki ve sonraki bölgeler eşitsizliği gösterir.

Güncel 8. sınıf matematik programında eşitsizlikler **tek bilinmeyenli ve birinci dereceden** ele alınır. İki bilinmeyenli doğrusal **denklem sistemleri** (iki denklemi birlikte çözme) 8. sınıf kazanımları arasında yer almaz; bu konu ortaöğretimde işlenir. LGS ve 8. sınıf Bursluluk sınavında da iki bilinmeyenli denklem sistemi kurulması beklenmez. Bununla birlikte, LGS'de "iki tarifenin eşitlendiği nokta" ya da "iki fidanın boylarının eşitlendiği hafta" gibi sorular tek bilinmeyenli denklemle çözülür.

| Soru | Araç |
|---|---|
| Ne zaman eşit olur? | Denklem: A = B |
| Ne zaman A daha ucuz? | Eşitsizlik: A < B |
| En az / en fazla kaç? | Eşitsizlik ve yuvarlama |
| Hangi aralıkta? | İki sınırlı eşitsizlik |

**Sınav ipucu:** Tarife sorularında önce eşitlik noktasını bulun, sonra hangi tarafta hangi seçeneğin avantajlı olduğunu bir sayı deneyerek belirleyin.

## 9. Özet Tablo

| Konu | Kural | Örnek |
|---|---|---|
| Sembol seçimi | en az ≥, en fazla ≤ | En az 50 → p ≥ 50 |
| Sayı doğrusu | ≤, ≥ dolu; <, > boş daire | x > 2: 2'de boş, sağa |
| Toplama-çıkarma | Yön değişmez | x − 3 < 4 → x < 7 |
| Pozitifle çarpma-bölme | Yön değişmez | 4x ≥ 12 → x ≥ 3 |
| Negatifle çarpma-bölme | Yön değişir | −4x ≥ 12 → x ≤ −3 |
| İki sınırlı | Üç tarafa birden işlem | −1 < x + 2 < 5 → −3 < x < 3 |
| Tam sayı sayma | Uçların dahil olup olmadığına bak | −2 < x ≤ 3 → 5 tane |
| Yuvarlama | En fazla → aşağı, en az → yukarı | n ≤ 38,2 → 38 |

:::akilda Akılda kalsın
- Eşitsizliğin çözümü bir aralıktır; sınır dahil mi, değil mi, mutlaka belirle.
- Negatif sayıyla çarpma ya da bölme yönü çevirir; toplama-çıkarma ve pozitif sayı çevirmez.
- x'li terimi katsayısı pozitif olacak tarafa toplamak yön hatasını önler.
- "En fazla" sorusunda aşağı, "en az" sorusunda yukarı yuvarla.
- Bulduğun aralıktan bir sayı seçip asıl eşitsizlikte dene.
- 8. sınıfta eşitsizlikler tek bilinmeyenlidir; iki bilinmeyenli denklem sistemi kapsamda değildir.
:::

**Sınav ipucu:** Bu tabloyu bir kez kendi sözlerinizle yazın; özellikle yön değişimi satırını örnek sayılarla (4 < 10 → −4 > −10) hatırlayın.

## 10. Sınava Hazırlık: Soru Tipleri ve Stratejiler

LGS ve 8. sınıf Bursluluk sınavında bu konudan beklenen soru tipleri:

1. **Sözelden sembole:** Bir uyarı levhası, kural ya da yönerge verilir; uygun eşitsizlik istenir. Strateji: "dahil mi?" sorusunu sorun, "en az/en fazla" kalıbını tabloya göre çevirin.
2. **Sayı doğrusu okuma ve çizme:** Gösterimden eşitsizliğe ya da tersine geçiş. Strateji: daire türü ve ok yönünü ayrı ayrı kontrol edin.
3. **Çözüm ve tam sayı sayma:** Eşitsizliği çözüp en büyük/en küçük tam sayıyı, tam sayıların sayısını ya da toplamını bulma. Strateji: uçları dikkatle belirleyin.
4. **Yön değişimi ve hata bulma:** Bir öğrencinin çözümündeki hatayı bulma. Strateji: negatif sayıyla bölünen adımı arayın.
5. **Bağlamlı problem:** Bütçe, asansör, ortalama, tarife, çit. Strateji: sabit ve değişen nicelikleri ayırın, eşitsizliği kurun, bağlama göre yuvarlayın.
6. **Kesinlik soruları:** "a < b < 0 ise hangisi kesinlikle doğrudur?" Strateji: uygun sayılar seçip yanlışları eleyin.

### Zaman kazandıran yöntemler

- **Seçenekten deneme:** "En fazla kaç?" sorusunda seçeneklerin büyüğünden başlayarak koşulu deneyin; koşulu sağlayan ilk seçenek cevaptır.
- **Sınır kontrolü:** Bulduğunuz cevabın bir fazlasının (ya da bir eksiğinin) koşulu bozduğunu doğrulayın.
- **Sembol dönüşümünden kaçınma:** x'i pozitif katsayılı tarafta toplayın.

### Çalışma önerisi

Günlük yaşamdan beş kural seçin (asansör, yaş sınırı, bütçe, hız sınırı, bagaj ağırlığı) ve her birini eşitsizlik olarak yazıp sayı doğrusunda gösterin. Ardından negatif katsayılı on eşitsizlik çözüp her birini bir sayıyla kontrol edin. Bu iki alıştırma, konudaki soruların büyük kısmına hazırlık sağlar.

:::dikkat Sık yapılan hata: Sınırın dahil olup olmadığını karıştırmak
x < 20 çözümünden "en fazla 20" demek yanlıştır; < sembolü 20'yi dışarıda bırakır, cevap 19'dur. Tersine x ≤ 20 ise cevap 20'dir. Tam sayı sayma sorularında da uçlardaki sembolleri tek tek okuyun.
:::

**Sınav ipucu:** Eşitsizlik soruları LGS'de çoğunlukla kısa çözülür; zaman kazanmak için çözümü kontrol adımını atlamayın, çünkü yön hataları en çok puan kaybettiren hatalardır.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Matematik Dersi Öğretim Programı'nın (İlkokul ve Ortaokul 1–8. Sınıflar) 8. sınıf Cebir öğrenme alanındaki "Eşitsizlikler" kazanımları (doğrusal eşitsizlik içeren günlük yaşam durumlarına uygun matematik cümleleri yazma, birinci dereceden bir bilinmeyenli eşitsizlikleri sayı doğrusunda gösterme ve çözme) ile MEB'in LGS ve İOKBS (Bursluluk) 8. sınıf matematik kapsamı esas alınarak özgün olarak hazırlanmıştır. 2026–2027 öğretim yılında 8. sınıfta hâlihazırda uygulanan program devam etmektedir; bu programda iki bilinmeyenli doğrusal denklem sistemleri 8. sınıf kazanımları arasında yer almadığından konu başlığı "Doğrusal Eşitsizlikler" olarak korunmuştur. Türkiye Yüzyılı Maarif Modeli'ne geçişle kapsam güncellenebileceğinden MEB'in güncel duyuruları takip edilmelidir. Örnek soruların tamamı özgündür.
:::
