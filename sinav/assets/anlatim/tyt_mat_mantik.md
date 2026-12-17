:::bilgi Bu konuda neler öğreneceksiniz?
- Önerme kavramı, doğruluk değeri, bir önermenin değili ve denk önermeler
- "Ve", "veya", "ya da" bağlaçlarıyla kurulan bileşik önermeler ve doğruluk tablosu
- Bağlaçların özellikleri, De Morgan kuralları, totoloji ve çelişki; sembolik sadeleştirme
- Koşullu önerme (ise), karşıt, ters ve karşıt ters önermeler
- İki yönlü koşullu önerme (ancak ve ancak)
- Açık önerme, doğruluk kümesi, "her" (∀) ve "bazı" (∃) niceleyicileri ve olumsuzları
- Geçerli ve geçersiz çıkarımlar; sözel mantık sorularına köprü
:::

## 1. Önerme ve Doğruluk Değeri

### Önerme nedir?

**Önerme**, doğru ya da yanlış olduğu kesin olarak söylenebilen, hüküm bildiren cümledir. Önermeler genellikle küçük harflerle (p, q, r, s) gösterilir. Önerme doğruysa doğruluk değeri **1** (ya da D), yanlışsa **0** (ya da Y) olarak yazılır.

- "Ankara, Türkiye'nin başkentidir." → doğru bir önerme (1)
- "15 bir çift sayıdır." → yanlış bir önerme (0)
- "Kapıyı kapatır mısın?" → soru cümlesi, önerme değildir
- "Ne kadar güzel bir manzara!" → ünlem, önerme değildir
- "Bu kitap çok sıkıcı." → öznel yargı, kişiden kişiye değiştiği için önerme sayılmaz
- "x + 4 = 9" → açık önerme; x'e değer verilmeden doğruluğu belirlenemez

Burada önemli olan, önermenin **yanlış olabilmesinin** onu önerme olmaktan çıkarmamasıdır. "15 çifttir" yanlıştır ama kesin bir hüküm bildirdiği için önermedir. Öğrencilerin sık yaptığı hata, yalnız doğru cümleleri önerme saymaktır.

:::ornek Örnek 1 — Önerme olanı seçme
I. Ankara Türkiye'nin başkentidir.
II. x − 4 = 0
III. Bu film çok sıkıcı.
IV. 15 bir çift sayıdır.
Yukarıdaki ifadelerden hangileri önermedir?

A) I ve II
B) I ve IV
C) II ve III
D) I, II ve IV
E) I, III ve IV
---
I doğru bir hüküm bildirir, önermedir.

II değişken içerir; x = 4 için doğru, diğer değerler için yanlıştır. Doğruluk değeri x'e bağlı olduğundan **açık önermedir**, önerme değildir.

III öznel bir yargıdır; herkes için aynı doğruluk değerini taşımaz.

IV yanlış bir hükümdür ama kesin olarak yanlıştır, bu nedenle önermedir.

IV'ü "yanlış olduğu için" eleyen öğrenci yalnız I'e ulaşır; seçeneklerde bulamayınca II'yi ekler. **Doğru cevap: B.**
:::

### Bir önermenin değili

p önermesinin **değili (olumsuzu)** p′ (bazı kaynaklarda ~p ya da ¬p) ile gösterilir. p doğruysa p′ yanlış, p yanlışsa p′ doğrudur. Değilin değili önermenin kendisidir: **(p′)′ ≡ p**.

| p | p′ |
|---|---|
| 1 | 0 |
| 0 | 1 |

Olumsuzlama yapılırken yalnız yüklem olumsuz yapılır: "12, 5'in katıdır" önermesinin değili "12, 5'in katı değildir" olur. "5, 12'nin katıdır" ise bambaşka bir önermedir.

### Denk önermeler

Bileşenlerin her durumunda aynı doğruluk değerini alan iki önermeye **denk önermeler** denir ve **≡** ile gösterilir. p ≡ 1 yazımı "p doğrudur" anlamında da kullanılır.

:::ornek Örnek 2 — Doğruluk değeri ve değil
p: "√16 = 4" ve q: "−3 > −2" önermeleri veriliyor. Buna göre aşağıdakilerden hangisi doğrudur?

A) p′ ≡ 1
B) q′ ≡ 0
C) p ≡ q
D) q′ ≡ p
E) (p′)′ ≡ 0
---
√16 = 4 doğrudur: p ≡ 1. Sayı doğrusunda −3, −2'nin solunda olduğundan −3 < −2'dir; q ≡ 0.

- p′ ≡ 0 olduğundan p′ ≡ 1 yanlıştır.
- q′ ≡ 1 olduğundan q′ ≡ 0 yanlıştır.
- p ≡ 1, q ≡ 0 olduğundan p ≡ q yanlıştır.
- q′ ≡ 1 ve p ≡ 1 olduğundan q′ ≡ p doğrudur.
- (p′)′ ≡ p ≡ 1'dir.

Negatif sayılarda büyüklük karşılaştırmasını mutlak değerle karıştıran öğrenci q'yu doğru sanar ve tüm değerlendirme bozulur. **Doğru cevap: D.**
:::

**Sınav ipucu:** "Hangisi önermedir?" sorularında yalnız şu soruyu sorun: "Bu cümle için herkes aynı doğru/yanlış kararını verebilir mi?" Cevap evetse önermedir; doğru ya da yanlış olması fark etmez.

## 2. Bileşik Önermeler: Ve, Veya, Ya Da

İki ya da daha fazla önermenin bağlaçlarla birleştirilmesiyle **bileşik önerme** oluşur. Bileşik önermenin doğruluk değeri, bileşenlerin değerlerine ve bağlaca göre belirlenir.

### Doğruluk tablosu

n tane bileşen varsa her biri 2 değer alacağından tabloda **2ⁿ satır** bulunur: iki bileşende 4, üç bileşende 8, dört bileşende 16 satır.

### Ve (∧), veya (∨), ya da (⊻)

| p | q | p ∧ q | p ∨ q | p ⊻ q |
|---|---|---|---|---|
| 1 | 1 | 1 | 1 | 0 |
| 1 | 0 | 0 | 1 | 1 |
| 0 | 1 | 0 | 1 | 1 |
| 0 | 0 | 0 | 0 | 0 |

- **Ve (∧):** Yalnız iki bileşen de doğruyken doğrudur.
- **Veya (∨):** Yalnız iki bileşen de yanlışken yanlıştır. "Kapsayıcı veya"dır; ikisi birden doğruysa da doğrudur.
- **Ya da (⊻):** Bileşenlerden yalnız biri doğruyken doğrudur; "dışlayıcı veya" olarak da adlandırılır.

Günlük dilde "ya çay ya kahve" dediğimizde çoğu zaman dışlayıcı anlamı kastederiz; matematikte "veya" ise ikisine birden izin verir. Bu fark soru köklerinde bilinçli olarak kullanılır.

:::ornek Örnek 3 — Bağlaçlarla doğruluk değeri
p ≡ 0, q ≡ 1 ve r ≡ 1 olduğuna göre aşağıdaki önermelerden hangisinin doğruluk değeri 0'dır?

A) p ∨ q
B) p′ ∧ r
C) (p ∨ r)′
D) q ∧ r
E) p ⊻ r
---
- p ∨ q = 0 ∨ 1 = 1
- p′ ∧ r = 1 ∧ 1 = 1
- (p ∨ r)′ = (0 ∨ 1)′ = 1′ = 0
- q ∧ r = 1 ∧ 1 = 1
- p ⊻ r = 0 ⊻ 1 = 1

Parantezin dışındaki değil işaretini unutan öğrenci (p ∨ r) = 1 sonucunda kalır ve bu seçeneği eler. İşlem önceliği: önce parantez içi, sonra değil, sonra bağlaç. **Doğru cevap: C.**
:::

:::ornek Örnek 4 — Satır sayma
p, q ve r önermeleri için (p ∧ q′) ∨ r bileşik önermesi doğruluk tablosunun kaç satırında doğrudur?

A) 4
B) 5
C) 6
D) 3
E) 7
---
Tabloda 2³ = 8 satır vardır. "Veya" bağlacı en az bir bileşen doğruyken doğrudur.

- r ≡ 1 olan 4 satırın hepsinde önerme doğrudur.
- r ≡ 0 olan 4 satırda p ∧ q′ doğru olmalıdır: p ≡ 1, q ≡ 0 → 1 satır.

Toplam 4 + 1 = 5 satır.

Tümleyenle kontrol: önerme yalnız r ≡ 0 ve p ∧ q′ ≡ 0 iken yanlıştır; r ≡ 0 olan 4 satırdan 3'ünde p ∧ q′ yanlıştır → 3 yanlış satır, 8 − 3 = 5 doğru satır. 4 seçeneği yalnız r'ye bakan öğrencinin sonucudur. **Doğru cevap: B.**
:::

**Sınav ipucu:** Satır sayma sorularında tabloyu yazmak yerine önermeyi "ne zaman yanlış?" sorusuyla inceleyin; ∨ ve ⇒ içeren önermelerde yanlış satırlar azdır ve tümleyenle hızlıca sayılır.

## 3. Bağlaçların Özellikleri, Totoloji ve Çelişki

### Temel özellikler

| Özellik | Denklik |
|---|---|
| Değişme | p ∧ q ≡ q ∧ p; p ∨ q ≡ q ∨ p |
| Birleşme | (p ∧ q) ∧ r ≡ p ∧ (q ∧ r) |
| Dağılma | p ∧ (q ∨ r) ≡ (p ∧ q) ∨ (p ∧ r) |
| Dağılma | p ∨ (q ∧ r) ≡ (p ∨ q) ∧ (p ∨ r) |
| Tek kuvvet | p ∧ p ≡ p; p ∨ p ≡ p |
| Etkisiz eleman | p ∧ 1 ≡ p; p ∨ 0 ≡ p |
| Yutan eleman | p ∧ 0 ≡ 0; p ∨ 1 ≡ 1 |
| Tümleyen | p ∧ p′ ≡ 0; p ∨ p′ ≡ 1 |
| Yutma | p ∧ (p ∨ q) ≡ p; p ∨ (p ∧ q) ≡ p |
| De Morgan | (p ∧ q)′ ≡ p′ ∨ q′; (p ∨ q)′ ≡ p′ ∧ q′ |

Bu tablo, kümelerdeki işlem özellikleriyle birebir aynıdır: ∧ kesişime, ∨ birleşime, değil tümleyene, 1 evrensel kümeye, 0 boş kümeye karşılık gelir. Kümeler konusunu iyi bilen öğrenci mantık sadeleştirmelerinde de hızlıdır.

### Totoloji ve çelişki

- Bileşenlerin her değeri için **doğru** olan önermeye **totoloji** denir: p ∨ p′.
- Bileşenlerin her değeri için **yanlış** olan önermeye **çelişki** denir: p ∧ p′.

Bir önermenin totoloji olduğunu göstermek için ya bütün satırları doldurmak ya da önermeyi sadeleştirip 1'e indirmek gerekir. Totoloji **olmadığını** göstermek içinse önermeyi yanlış yapan tek bir satır bulmak yeterlidir.

:::ornek Örnek 5 — Sadeleştirme
[(p ∧ q) ∨ (p ∧ q′)] ∧ p′ önermesinin en sade hâli aşağıdakilerden hangisidir?

A) p
B) q
C) 1
D) 0
E) p′ ∧ q
---
Köşeli parantezin içinde p ortak çarpan gibi dışarı alınır (dağılma):

(p ∧ q) ∨ (p ∧ q′) ≡ p ∧ (q ∨ q′) ≡ p ∧ 1 ≡ p.

İfade p ∧ p′ biçimine iner; bu bir çelişkidir: **0**.

Köşeli parantezi p olarak bulup son adımı atlayan öğrenci p'yi işaretler. Sonucun 0 olması, önermenin bütün satırlarda yanlış olduğu anlamına gelir. **Doğru cevap: D.**
:::

:::ornek Örnek 6 — Öncüllü denklik
I. p ∨ (p′ ∧ q) ≡ p ∨ q
II. p ∧ (p ∨ q) ≡ p
III. (p ∧ q)′ ≡ p′ ∧ q′
denkliklerinden hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve II
D) II ve III
E) I, II ve III
---
I. Dağılma: p ∨ (p′ ∧ q) ≡ (p ∨ p′) ∧ (p ∨ q) ≡ 1 ∧ (p ∨ q) ≡ p ∨ q. Doğru.

II. Yutma kuralıdır: p doğruysa iki taraf da doğru, p yanlışsa iki taraf da yanlıştır. Doğru.

III. De Morgan'a göre (p ∧ q)′ ≡ p′ ∨ q′'dür; bağlaç değişmelidir. p = 1, q = 0 için sol taraf 1, sağ taraf 0 olur. Yanlış.

III'ü doğru sanan öğrenci değili yalnız bileşenlere dağıtıp bağlacı çevirmeyi unutmuştur. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata: De Morgan'da bağlacı çevirmemek
Değil işareti paranteze girerken iki şey olur: her bileşen olumsuzlanır **ve** ∧ ile ∨ yer değiştirir. (p ∨ q)′ ifadesini p′ ∨ q′ yazmak, "Ali ya da Veli gelmedi" ile "Ali de Veli de gelmedi" cümlelerini karıştırmak gibidir. Emin olamadığınızda p = 1, q = 0 satırını iki tarafta deneyin.
:::

**Sınav ipucu:** Sadeleştirme sorularında önce ortak bileşeni bulun ve dağılma özelliğiyle dışarı alın; ardından p ∨ p′ ≡ 1, p ∧ p′ ≡ 0, p ∧ 1 ≡ p gibi kalıpları uygulayın. Sonuç seçeneklerde yoksa bir satır deneyerek hatanızı yakalayın.

## 4. Koşullu Önerme

### Tanım ve doğruluk tablosu

"p ise q" biçimindeki önermeye **koşullu önerme** denir ve **p ⇒ q** ile gösterilir. p **hipotez** (öncül), q **hüküm** (sonuç) olarak adlandırılır.

| p | q | p ⇒ q |
|---|---|---|
| 1 | 1 | 1 |
| 1 | 0 | 0 |
| 0 | 1 | 1 |
| 0 | 0 | 1 |

Koşullu önerme **yalnız 1 ⇒ 0 durumunda yanlıştır.** Bunu bir söz verme örneğiyle düşünebilirsiniz: "Sınavı kazanırsan sana bisiklet alacağım." Söz yalnızca sınav kazanıldığı hâlde bisiklet alınmazsa tutulmamış olur. Sınav kazanılmamışsa, bisiklet alınsa da alınmasa da söz bozulmuş sayılmaz.

Buradan iki pratik kural çıkar:

- Hipotezi yanlış olan koşullu her zaman doğrudur: **0 ⇒ p ≡ 1**.
- Hükmü doğru olan koşullu her zaman doğrudur: **p ⇒ 1 ≡ 1**.

Ayrıca **1 ⇒ p ≡ p** ve **p ⇒ 0 ≡ p′** denklikleri sık kullanılır.

### Koşullunun denkleri ve olumsuzu

- **p ⇒ q ≡ p′ ∨ q** (sadeleştirmenin anahtarı)
- **(p ⇒ q)′ ≡ p ∧ q′** (koşullunun olumsuzu bir "ve" önermesidir)

:::ornek Örnek 7 — Yanlış koşulludan bileşen bulma
(p ∧ q) ⇒ (r ∨ s) önermesi yanlış olduğuna göre aşağıdakilerden hangisinin doğruluk değeri 1'dir?

A) p ⇒ r
B) q ∧ s
C) r ∨ s
D) q ⇒ s
E) p′ ∨ q
---
Koşullu yanlışsa hipotez doğru, hüküm yanlıştır:

- p ∧ q ≡ 1 → p ≡ 1, q ≡ 1
- r ∨ s ≡ 0 → r ≡ 0, s ≡ 0

Seçenekler: p ⇒ r = 1 ⇒ 0 = 0; q ∧ s = 0; r ∨ s = 0; q ⇒ s = 1 ⇒ 0 = 0; p′ ∨ q = 0 ∨ 1 = 1.

"Ve" bağlacının doğru, "veya" bağlacının yanlış olması dört bileşeni de tek tek belirler; bu tür sorular bu yüzden kesin cevaplıdır. **Doğru cevap: E.**
:::

:::ornek Örnek 8 — Koşullu ile sadeleştirme
(p ⇒ q) ∨ p önermesinin en sade hâli aşağıdakilerden hangisidir?

A) 1
B) p
C) q
D) p ∨ q
E) 0
---
p ⇒ q ≡ p′ ∨ q yazılır: (p′ ∨ q) ∨ p ≡ (p′ ∨ p) ∨ q ≡ 1 ∨ q ≡ 1.

Önerme bir totolojidir. Satırla kontrol: p ≡ 1 ise sağdaki p doğru olduğundan veya bağlacı doğrudur; p ≡ 0 ise hipotezi yanlış olan koşullu doğrudur. Her durumda sonuç 1'dir.

Koşulluyu "veya"ya çevirmeden işlem yapmaya çalışan öğrenci çoğu zaman p ∨ q gibi bir ara ifadede kalır. **Doğru cevap: A.**
:::

### Karşıt, ters ve karşıt ters

| Ad | Biçim | p ⇒ q'ya denk mi? |
|---|---|---|
| Asıl önerme | p ⇒ q | — |
| Karşıt | q ⇒ p | Hayır |
| Ters | p′ ⇒ q′ | Hayır |
| Karşıt ters | q′ ⇒ p′ | Evet |

Karşıt ile ters **birbirine** denktir (biri diğerinin karşıt tersidir). Matematiksel ispatlarda "karşıt ters yoluyla ispat" bu denkliğe dayanır: p ⇒ q'yu göstermek yerine q′ ⇒ p′ gösterilebilir.

:::ornek Örnek 9 — Doğru olanları seçme
"Bir üçgen eşkenar ise ikizkenardır." önermesi doğrudur. Bu önermenin
I. karşıtı,
II. tersi,
III. karşıt tersi
önermelerinden hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) Yalnız III
D) I ve III
E) II ve III
---
I. Karşıt: "Bir üçgen ikizkenar ise eşkenardır." Kenarları 5, 5, 3 olan üçgen ikizkenardır ama eşkenar değildir. Yanlış.

II. Ters: "Bir üçgen eşkenar değilse ikizkenar değildir." Aynı 5, 5, 3 üçgeni eşkenar değildir ama ikizkenardır. Yanlış.

III. Karşıt ters: "Bir üçgen ikizkenar değilse eşkenar değildir." Asıl önermeye denk olduğundan doğrudur.

Karşıt ile tersin birlikte doğru ya da birlikte yanlış olması, birbirlerine denk olmalarının sonucudur. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata: karşıtı asıl önermeyle aynı sanmak
"Yağmur yağarsa yer ıslanır" doğru olabilir; ama "Yer ıslanırsa yağmur yağmıştır" doğru olmak zorunda değildir (yer sulanmış olabilir). Sınavda bir koşullunun karşıtı ya da tersi çoğunlukla çeldirici olarak verilir. Denk olan tek koşullu biçimin **karşıt ters** olduğunu, diğer denk biçimin ise **p′ ∨ q** olduğunu ezberleyin.
:::

**Sınav ipucu:** Koşullu önerme sorularının neredeyse tamamı tek bir satıra dayanır: 1 ⇒ 0 yanlış, gerisi doğru. "Koşullu yanlıştır" bilgisi verildiyse hipotezi 1, hükmü 0 yazarak bütün bileşenleri çözün.

## 5. İki Yönlü Koşullu Önerme

"p ancak ve ancak q" biçimindeki önermeye **iki yönlü koşullu önerme** denir ve **p ⇔ q** ile gösterilir. Bileşenler aynı doğruluk değerine sahipken doğrudur.

| p | q | p ⇔ q |
|---|---|---|
| 1 | 1 | 1 |
| 1 | 0 | 0 |
| 0 | 1 | 0 |
| 0 | 0 | 1 |

Denklikler:

- p ⇔ q ≡ (p ⇒ q) ∧ (q ⇒ p)
- p ⇔ q ≡ (p ∧ q) ∨ (p′ ∧ q′)
- (p ⇔ q)′ ≡ p ⊻ q ≡ p ⇔ q′
- p ⇔ p ≡ 1; p ⇔ p′ ≡ 0; p ⇔ 1 ≡ p; p ⇔ 0 ≡ p′

Matematikte tanımlar ve "gerek ve yeter koşul" ifadeleri iki yönlü koşulludur: "Bir doğal sayı ancak ve ancak rakamları toplamı 3'ün katıysa 3'e bölünür."

:::ornek Örnek 10 — İki yönlü ve koşullu birlikte
p ⇔ q önermesi yanlış ve q ⇒ r önermesi yanlış olduğuna göre aşağıdakilerden hangisinin doğruluk değeri 0'dır?

A) p′ ∧ q
B) p ∨ r
C) (p ∨ r) ⇔ q′
D) r ⇒ p
E) q ⊻ r
---
q ⇒ r yanlışsa q ≡ 1, r ≡ 0. p ⇔ q yanlışsa p, q'dan farklıdır: p ≡ 0.

- p′ ∧ q = 1 ∧ 1 = 1
- p ∨ r = 0 ∨ 0 = 0
- (p ∨ r) ⇔ q′ = 0 ⇔ 0 = 1
- r ⇒ p = 0 ⇒ 0 = 1
- q ⊻ r = 1 ⊻ 0 = 1

Önce kesin bilgi veren koşulluyu çözmek, iki yönlü koşulludaki belirsizliği ortadan kaldırır. **Doğru cevap: B.**
:::

**Sınav ipucu:** ⇔ işaretini "eşit mi?" diye okuyun: bileşenler eşitse 1, farklıysa 0. ⊻ ise "farklı mı?" sorusudur; ikisi birbirinin olumsuzudur.

## 6. Açık Önerme ve Niceleyiciler

### Açık önerme ve doğruluk kümesi

İçinde değişken bulunan ve değişkene değer verildiğinde önerme hâline gelen ifadeye **açık önerme** denir: p(x): "x + 3 > 7". Belirlenen bir evrensel kümede açık önermeyi doğru yapan elemanların kümesine **doğruluk kümesi** denir.

Doğruluk kümeleri kümeler konusundaki işlemlerle birleşir:

- p(x) ∧ q(x) → doğruluk kümelerinin **kesişimi**
- p(x) ∨ q(x) → **birleşimi**
- p′(x) → **tümleyeni**
- p(x) ⇒ q(x) → P′ ∪ Q (yani P \ Q dışındaki tüm elemanlar)

### Niceleyiciler

- **∀ (her, bütün):** "∀x ∈ A, p(x)" önermesi, A'nın her elemanı p(x)'i sağlıyorsa doğrudur. Yanlış olduğunu göstermek için **tek bir karşı örnek** yeterlidir.
- **∃ (en az bir, bazı):** "∃x ∈ A, p(x)" önermesi, p(x)'i sağlayan en az bir eleman varsa doğrudur. Yanlış olduğunu göstermek için **bütün elemanların** sağlamadığı gösterilmelidir.

### Niceleyicili önermelerin olumsuzu

- (∀x, p(x))′ ≡ ∃x, p′(x)
- (∃x, p(x))′ ≡ ∀x, p′(x)

Olumsuzlamada niceleyici değişir, açık önerme olumsuzlanır, **tanım kümesi değişmez.** Eşitsizliklerin olumsuzlanmasına dikkat: "<" nin olumsuzu "≥", "≤" nin olumsuzu ">" dir. "Ve" içeren bir açık önerme olumsuzlanırken De Morgan da uygulanır.

:::ornek Örnek 11 — Bileşik açık önermenin olumsuzu
"∃x ∈ ℕ, x < 3 ve x² ≥ 4" önermesinin olumsuzu aşağıdakilerden hangisidir?

A) ∀x ∈ ℕ, x ≥ 3 veya x² < 4
B) ∀x ∈ ℕ, x ≥ 3 ve x² < 4
C) ∃x ∈ ℕ, x ≥ 3 veya x² < 4
D) ∀x ∈ ℕ, x > 3 veya x² < 4
E) ∀x ∈ ℕ, x < 3 ve x² ≥ 4
---
Üç işlem birlikte uygulanır:

1. ∃ → ∀
2. "ve" → "veya" (De Morgan)
3. x < 3 → x ≥ 3; x² ≥ 4 → x² < 4

Sonuç: ∀x ∈ ℕ, x ≥ 3 veya x² < 4.

Asıl önerme doğrudur (x = 2 için 2 < 3 ve 4 ≥ 4), dolayısıyla olumsuzu yanlıştır: x = 2 için ne 2 ≥ 3 ne de 4 < 4 sağlanır. Bağlacı çevirmeyen seçenek De Morgan'ı, "x > 3" yazan seçenek eşitsizliğin olumsuzunu yanlış yapar. **Doğru cevap: A.**
:::

:::ornek Örnek 12 — Koşullu açık önermenin doğruluk kümesi
E = {1, 2, 3, …, 12} kümesinde p(x): "x, 12'nin bölenidir" ve q(x): "x çift sayıdır" açık önermeleri veriliyor. p(x) ⇒ q(x) açık önermesinin doğruluk kümesi kaç elemanlıdır?

A) 6
B) 8
C) 4
D) 2
E) 10
---
Koşullu yalnız "doğru ⇒ yanlış" iken yanlıştır: x, 12'nin böleni ama tek sayı olmalıdır.

12'nin bölenleri 1, 2, 3, 4, 6, 12; bunlardan tek olanlar 1 ve 3.

Yanlış yapan değerler 2 tane olduğundan doğruluk kümesi 12 − 2 = 10 elemanlıdır.

4 seçeneği p ∧ q'nun (2, 4, 6, 12) eleman sayısıdır; koşulluyu "ve" gibi düşünen öğrenci buraya gider. 2 ise yanlış yapan değerlerin sayısıdır. **Doğru cevap: E.**
:::

:::dikkat Sık yapılan hata: "her"in olumsuzunu "hiçbiri" sanmak
"Bütün kuşlar uçar" önermesinin olumsuzu "Hiçbir kuş uçmaz" değil, "En az bir kuş uçmaz" önermesidir. Asıl önermeyi çürütmek için uçamayan tek bir kuş (penguen) yeter. "Hiçbiri" ifadesi, olumsuzlamadan çok daha güçlü bir iddiadır ve çoğu zaman o da yanlıştır.
:::

**Sınav ipucu:** Niceleyicili önermenin doğruluğunu sınarken "her" gördüğünüzde karşı örnek arayın (0, negatif sayılar, kesirler, 1 iyi adaylardır), "bazı" gördüğünüzde tek bir uygun örnek arayın.

## 7. Çıkarım ve Akıl Yürütme

Mantık, verilen öncüllerden hangi sonucun **kesinlikle** çıktığını belirlemeye yarar. TYT'deki sözel ve sayısal mantık soruları da bu ilkelere dayanır.

| Çıkarım | Öncüller | Sonuç | Geçerli mi? |
|---|---|---|---|
| Modus ponens | p ⇒ q, p | q | Evet |
| Modus tollens | p ⇒ q, q′ | p′ | Evet |
| Zincir kuralı | p ⇒ q, q ⇒ r | p ⇒ r | Evet |
| Sonucu doğrulama | p ⇒ q, q | p | Hayır |
| Hipotezi reddetme | p ⇒ q, p′ | q′ | Hayır |

Son iki satır en sık yapılan akıl yürütme hatalarıdır. "Ateş varsa duman vardır; duman var, öyleyse ateş vardır" çıkarımı geçersizdir; duman başka bir kaynaktan da gelebilir.

:::ornek Örnek 13 — Zincirleme çıkarım
Aşağıdaki bilgiler doğrudur:
- Hava güneşliyse piknik yapılır.
- Piknik yapılırsa Elif pikniğe gelir.
- Elif pikniğe gelmedi.
Buna göre aşağıdakilerden hangisi kesinlikle doğrudur?

A) Piknik yapıldı.
B) Hava güneşliydi.
C) Elif başka bir etkinliğe katıldı.
D) Hiçbir kesin sonuç çıkarılamaz.
E) Hava güneşli değildi.
---
p: hava güneşli, q: piknik yapılır, r: Elif gelir. Öncüller p ⇒ q, q ⇒ r ve r′.

Zincir kuralıyla p ⇒ r elde edilir. r yanlış olduğundan modus tollens ile p yanlıştır: hava güneşli değildi. Aynı yolla q da yanlıştır, yani piknik yapılmamıştır.

Elif'in başka bir etkinliğe katılıp katılmadığı hakkında öncüllerde bilgi yoktur. "Hiçbir sonuç çıkarılamaz" seçeneği, koşullunun karşıt tersini kullanmayan öğrencinin cevabıdır. **Doğru cevap: E.**
:::

**Sınav ipucu:** Sözel çıkarım sorularında her cümleyi önce sembole çevirin; "kesinlikle doğru" istenen sorularda yalnız modus ponens, modus tollens ve zincir kuralıyla elde edilen sonuçlar kabul edilir.

## 8. Özet Tablo

| Bağlaç | Yanlış olduğu durum ya da kural |
|---|---|
| p ∧ q | En az biri 0 ise 0 |
| p ∨ q | Yalnız 0–0 iken 0 |
| p ⊻ q | Aynıyken 0 |
| p ⇒ q | Yalnız 1 ⇒ 0 iken 0 |
| p ⇔ q | Farklıyken 0 |
| p ⇒ q denkleri | q′ ⇒ p′; p′ ∨ q |
| (p ⇒ q)′ | p ∧ q′ |
| De Morgan | (p ∧ q)′ ≡ p′ ∨ q′ |
| Niceleyici olumsuzu | ∀ ↔ ∃, açık önerme değillenir |
| Satır sayısı | 2ⁿ |

:::akilda Akılda kalsın
Önerme kesin hüküm bildirir; yanlış olması önerme olmasını engellemez. "Ve" bir yanlışla, "veya" bir doğruyla belirlenir. Koşullu önermenin tek yanlış satırı 1 ⇒ 0'dır ve onun tek denk koşullu biçimi karşıt terstir. Değil paranteze girerken bağlacı da çevirir. "Her"in olumsuzu "en az biri değil"dir, "hiçbiri" değil.
:::

**Sınav ipucu:** Tabloyu kümeler konusundaki karşılıklarıyla (kesişim, birleşim, tümleyen) eşleştirerek çalışırsanız iki konuyu birlikte pekiştirmiş olursunuz.

## 9. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık görülen soru tipleri

1. **Önerme tanıma:** Hangi cümlenin önerme, hangisinin açık önerme olduğu.
2. **Doğruluk değeri hesaplama:** Bileşenlerin değerleri verilir, bileşik önermenin değeri istenir.
3. **Ters yönde çözme:** Bileşik önermenin değeri verilir (genellikle yanlış koşullu ya da yanlış "veya"), bileşenler bulunur.
4. **Sadeleştirme ve denklik:** De Morgan, dağılma, p ⇒ q ≡ p′ ∨ q dönüşümleri; totoloji ve çelişki.
5. **Doğruluk tablosu:** Satır sayısı, belirli bir sütunu veren önermeyi bulma, doğru/yanlış satır sayısı.
6. **Karşıt, ters, karşıt ters:** Sözel bir koşullunun dönüşümleri ve hangisinin asıl önermeye denk olduğu.
7. **Niceleyiciler:** Önermenin doğruluk değeri ve olumsuzu; iç içe niceleyiciler.
8. **Açık önerme:** Doğruluk kümesi ve kümelerle ilişkisi.
9. **Çıkarım:** Verilen koşullu bilgilerden kesin sonuç seçme.

### Stratejiler

- **Önce kesin bilgiyi kullanın:** "Ve doğru", "veya yanlış", "koşullu yanlış" bilgileri bileşenleri tek tek belirler; ⇔ ve ⊻ ise yalnız ilişki verir.
- **Karşı satır deneyin:** İki önermenin denk olup olmadığını anlamak için önce p = 1, q = 0 satırını deneyin; çoğu yanlış denklik bu satırda ortaya çıkar.
- **Koşulluyu çevirin:** Sadeleştirmede her ⇒ işaretini p′ ∨ q biçimine çevirmek işlemi kümeler cebirine indirger.
- **Seçenekleri eleyin:** Sembolik sorularda her seçeneği tek bir satırda değerlendirip tutarsız olanları hızla eleyin.

### Çalışma önerisi

Mantık, TYT'de doğrudan sorulmasa bile sayısal ve sözel mantık sorularının, AYT'de ise ispat ve fonksiyon sorularının dilini oluşturur. Doğruluk tablolarını ezberlemek yerine her bağlacın "ne zaman yanlış" olduğunu tek cümleyle söyleyebildiğinizde konu oturmuş demektir. Haftada bir kez karışık 15–20 soruluk mantık tekrarı yapmak bu konudaki hızı korur.

**Sınav ipucu:** Mantık sorularında işlem az, dikkat çoktur; her soruda bileşen değerlerini kâğıdın kenarına yazın ve seçenekleri bu değerlerle tek tek doldurun. Zihinden yapılan hızlı değerlendirme, en çok değil işaretlerinde hata yaptırır.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın mantık ünitesindeki önerme, bileşik önerme, koşullu ve iki yönlü koşullu önerme ile niceleyici içerikleri ve ÖSYM'nin YKS TYT ve AYT Matematik kapsamı esas alınarak hazırlanmıştır. Türkiye Yüzyılı Maarif Modeli'nde mantık bağlaçları ve niceleyiciler 9. sınıf matematik programında algoritma ve bilişim bağlamında ele alınmaktadır; konunun program içindeki yeri ve gösterimleri (p′, ~p, ¬p gibi) ders kitapları arasında farklılık gösterebilir. Çıkarım kuralları bölümü, sözel ve sayısal mantık sorularına hazırlık amacıyla eklenmiştir. Örneklerin tamamı özgündür.
:::
