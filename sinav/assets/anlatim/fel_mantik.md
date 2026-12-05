:::bilgi Bu konuda neler öğreneceksiniz?
- Mantığın konusu, geçerlilik-doğruluk ayrımı ve dört düşünce ilkesi
- Kavram, terim, içlem-kaplam, kavramlar arası ilişkiler, beş tümel ve tanım kuralları
- Önerme türleri (A, E, I, O), terimlerin dağıtılmışlığı, karşı olma karesi ve döndürme
- Kıyasın yapısı (büyük, küçük, orta terim), şekiller ve geçerlilik kuralları
- Sembolik mantık: bağlaçlar, doğruluk tabloları, totoloji, çelişme, denklikler
- Çıkarım kuralları, biçimsel hatalar ve akıl yürütme yanlışları
- İşlem gerektiren soruların adım adım çözümü
:::

## 1. Mantığın Konusu ve Temel İlkeler

Mantık, doğru düşünmenin ve geçerli akıl yürütmenin kurallarını inceleyen disiplindir. Aristoteles tarafından sistemli bir bilim hâline getirilmiş, mantık eserleri sonradan **Organon** adıyla toplanmıştır. Mantığın ilgilendiği şey düşüncenin **içeriği** değil **biçimidir**. Bu nedenle sınavın en temel ayrımı şudur:

- **Doğruluk**, önermelerin niteliğidir: Önerme olguya uyuyorsa doğrudur.
- **Geçerlilik**, akıl yürütmenin niteliğidir: Öncüller doğru kabul edildiğinde sonuç zorunlu olarak çıkıyorsa akıl yürütme geçerlidir.
- **Sağlamlık**, hem geçerli hem de öncülleri gerçekten doğru olan akıl yürütmenin niteliğidir.

Geçerli bir akıl yürütmenin sonucu yanlış olabilir (öncüllerden biri yanlışsa); geçersiz bir akıl yürütmenin sonucu da rastlantıyla doğru olabilir.

### Düşünce ilkeleri

| İlke | Formül | Anlamı |
|---|---|---|
| Özdeşlik | A, A'dır | Her şey kendisiyle aynıdır |
| Çelişmezlik | A hem A hem A-değil olamaz | Aynı anda, aynı bakımdan çelişik yargı olmaz |
| Üçüncü hâlin imkânsızlığı | A ya B'dir ya B-değil | İki çelişik arasında üçüncü bir seçenek yoktur |
| Yeter sebep | Her şeyin bir nedeni vardır | Leibniz tarafından eklenmiştir |

:::ornek Örnek 1 — Geçerlilik-doğruluk ayrımı
"Bütün balıklar uçar. Hamsi bir balıktır. O hâlde hamsi uçar." akıl yürütmesi için aşağıdakilerden hangisi doğrudur?
A) Geçersizdir; çünkü sonucu yanlıştır.
B) Geçerlidir; ama büyük öncül yanlış olduğu için sağlam değildir.
C) Geçersizdir; çünkü orta terim dağıtılmamıştır.
D) Hem geçerli hem sağlamdır.
E) Tümevarımsal bir akıl yürütmedir.
---
**Doğru cevap: B.** Biçim "Bütün M, P'dir; S, M'dir; o hâlde S, P'dir" kalıbıdır ve geçerlidir: Öncüller doğru olsaydı sonuç da zorunlu olarak doğru olurdu. "Bütün balıklar uçar" yanlış olduğundan akıl yürütme sağlam değildir. A seçeneği geçerliliği sonucun doğruluğuyla karıştırır. Orta terim "balık" büyük öncülde konu olarak dağıtılmıştır, C yanlıştır. Akıl yürütme genelden özele gittiği için tümdengelimseldir.
:::

Sınav ipucu: "Sonuç yanlış, o hâlde geçersiz" diye düşünmek en sık yapılan hatadır; geçerliliği yalnız biçim belirler.

## 2. Kavram, Terim ve Tanım

### Kavram ve terim

**Kavram**, bir grup nesnenin ortak özelliklerinden hareketle zihinde oluşturulan genel tasarımdır. Kavramın dilde ifade edilmiş hâline **terim** denir. Her kavramın iki yönü vardır:

- **İçlem:** Kavramın kapsadığı nitelikler (ör. "kare": dört kenarlı, kenarları eşit, açıları dik).
- **Kaplam:** Kavramın uygulandığı nesneler kümesi (ör. var olan bütün kareler).

İçlem ile kaplam **ters orantılıdır**: "Canlı → hayvan → memeli → kedi" dizisinde her adımda bir nitelik eklenir, içlem artar; kapsanan nesne sayısı azalır, kaplam daralır.

### Kavramlar arası ilişkiler

| İlişki | Açıklama | Örnek |
|---|---|---|
| Eşitlik (eş kaplamlı) | Kaplamları tamamen aynı | Eşkenar üçgen – eş açılı üçgen |
| İçine alma | Birinin kaplamı diğerinin içinde | Memeli – kedi |
| Kesişme (girişik) | Kaplamlar kısmen örtüşür | Öğretmen – kadın |
| Ayrılık | Hiç ortak öğe yok | Kare – üçgen |
| Çelişiklik | Üçüncü hâl yok | Canlı – cansız |
| Karşıtlık | Ara durumlar var | Sıcak – soğuk |

### Beş tümel ve tanım

Porphyrios'un Aristoteles'e dayanarak sistemleştirdiği **beş tümel** şunlardır: **Cins** (birden çok türü kapsayan: hayvan), **tür** (cinsin altındaki: insan), **ayrım (fasıl)** (türü aynı cinsteki diğer türlerden ayıran özsel nitelik: düşünen), **ana nitelik (hassa)** (türe özgü ama özden türeyen: gülen), **ilinek (araz)** (bulunması da bulunmaması da türün özünü değiştirmeyen: esmer).

Aristotelesçi **tanım**, **yakın cins + ayrım** ile yapılır: "İnsan düşünen hayvandır." İyi bir tanımın kuralları:

1. Tanım ile tanımlanan **eş kaplamlı** olmalı (ne çok geniş ne çok dar).
2. Tanımlanan, tanımın içinde geçmemeli (**döngü olmamalı**).
3. Mümkünse **olumsuz** olmamalı ("Karanlık, ışığın olmamasıdır" zayıf bir tanımdır).
4. **Mecaz** ve belirsiz kelimeler içermemeli ("Hayat bir yolculuktur").
5. Özü vermeli, ilineklerle yetinmemeli.

:::ornek Örnek 2 — Tanım hatasını bulma
"Kuş, kanatları olan bir hayvandır." tanımı için aşağıdakilerden hangisi doğrudur?
A) Döngüsel bir tanımdır.
B) Olumsuz bir tanımdır.
C) Tanımlanandan daha geniş kaplamlıdır; bu yüzden hatalıdır.
D) Tanımlanandan daha dar kaplamlıdır; bu yüzden hatalıdır.
E) Yakın cins ve ayrımla yapılmış kusursuz bir tanımdır.
---
**Doğru cevap: C.** Kanatlı hayvanlar arasında yarasalar ve birçok böcek de vardır; tanımın kaplamı "kuş" kavramından geniştir, yani tanım eş kaplamlı değildir. Tanımda "kuş" kelimesi geçmediği için döngü yoktur; tanım olumlu bir yargıdır. Tanım dar olsaydı bazı kuşları dışarıda bırakırdı (ör. "Kuş, uçabilen tüylü hayvandır" penguenleri dışarıda bırakırdı).
:::

Sınav ipucu: Tanım sorularında önce "her kuş bu tanıma uyar mı?" (dar mı), sonra "bu tanıma uyan her şey kuş mu?" (geniş mi) sorularını sorun.

## 3. Önerme ve Klasik Önerme Türleri

**Önerme**, doğru ya da yanlış olabilen, yargı bildiren cümledir. Soru, emir, dilek ve ünlem cümleleri önerme değildir. Klasik önerme **konu (S)**, **yüklem (P)** ve **bağ** öğelerinden oluşur.

Önermeler **niteliğe** (olumlu-olumsuz) ve **niceliğe** (tümel-tikel) göre dört türe ayrılır:

| Simge | Tür | Kalıp | Dağıtılmış terim |
|---|---|---|---|
| A | Tümel olumlu | Bütün S, P'dir | Yalnız konu |
| E | Tümel olumsuz | Hiçbir S, P değildir | Konu ve yüklem |
| I | Tikel olumlu | Bazı S, P'dir | Hiçbiri |
| O | Tikel olumsuz | Bazı S, P değildir | Yalnız yüklem |

Bir terimin **dağıtılmış** olması, önermede o terimin kaplamının tamamından söz edilmesi demektir. İki kural ezberi kolaylaştırır: **Tümel önermelerde konu dağıtılmıştır; olumsuz önermelerde yüklem dağıtılmıştır.** "Ahmet öğretmendir" gibi **tekil önermeler** kıyasta tümel önerme gibi işlem görür.

### Karşı olma karesi

Konusu ve yüklemi aynı olan A, E, I, O önermeleri arasındaki ilişkiler:

| İlişki | Önermeler | Kural |
|---|---|---|
| Çelişiklik | A – O, E – I | Biri doğruysa öbürü kesin yanlış; biri yanlışsa öbürü kesin doğru |
| Karşıtlık | A – E | İkisi birden doğru olamaz; ikisi birden yanlış olabilir |
| Alt karşıtlık | I – O | İkisi birden yanlış olamaz; ikisi birden doğru olabilir |
| Altıklık | A – I, E – O | Tümel doğruysa tikel doğru; tikel yanlışsa tümel yanlış |

:::ornek Örnek 3 — Karşı olma karesi işlemi
"Hiçbir gezegen kendi ışığını üretmez." önermesi doğru kabul edildiğinde aşağıdakilerden hangisinin doğruluk değeri **belirlenemez**?
A) Bütün gezegenler kendi ışığını üretir.
B) Bazı gezegenler kendi ışığını üretir.
C) Bazı gezegenler kendi ışığını üretmez.
D) Kendi ışığını üreten hiçbir şey gezegen değildir.
E) Bütün yıldızlar kendi ışığını üretir.
---
**Doğru cevap: E.** Verilen önerme E türüdür ve doğrudur. Karşıtı A yanlıştır; çelişiği I yanlıştır; altığı O doğrudur. D seçeneği E önermesinin düz döndürülmüş hâlidir ve E önermeleri geçerli biçimde döner, bu yüzden D de doğrudur. E seçeneğinin konusu "yıldız"dır; verilen önermeyle hiçbir mantıksal bağı yoktur, doğruluk değeri bu bilgiden belirlenemez. A, B, C ve D'nin değerleri ise belirlidir.
:::

### Döndürme

Bir önermenin konusu ile yükleminin yer değiştirmesine **döndürme** denir. Kural: Öncülde dağıtılmamış terim, döndürülmüş önermede dağıtılmış olamaz.

- **E** düz döner: "Hiçbir kedi köpek değildir" → "Hiçbir köpek kedi değildir."
- **I** düz döner: "Bazı öğretmenler sporcudur" → "Bazı sporcular öğretmendir."
- **A** nicelik kaybıyla (araz yoluyla) döner: "Bütün kediler memelidir" → "Bazı memeliler kedidir."
- **O** dönmez.

:::dikkat Sık yapılan hata: A önermesini düz döndürmek
"Bütün kediler memelidir" önermesinden "Bütün memeliler kedidir" sonucunu çıkarmak, gündelik konuşmada da sık yapılan bir hatadır. A önermesinin yüklemi dağıtılmamıştır; düz döndürüldüğünde dağıtılmış konuya dönüşür. Doğru döndürme "Bazı memeliler kedidir" biçimindedir. Koşullu önermelerdeki karşılığı "p → q'dan q → p çıkarmak" hatasıdır.
:::

Sınav ipucu: Kare sorularında önce verilen önermenin türünü (A, E, I, O) ve doğruluk değerini yazın, sonra dört köşeyi sırayla doldurun; "belirlenemez" çıkan köşeler genellikle tikel doğru ya da tümel yanlış verildiğinde ortaya çıkar.

## 4. Kıyas (Tasım)

**Kıyas**, iki öncülden zorunlu olarak bir sonuç çıkaran tümdengelimsel akıl yürütmedir.

- **Büyük terim (P):** Sonucun yüklemi. Bulunduğu öncül **büyük öncüldür**.
- **Küçük terim (S):** Sonucun konusu. Bulunduğu öncül **küçük öncüldür**.
- **Orta terim (M):** İki öncülde bulunur, sonuçta bulunmaz; uç terimleri birbirine bağlar.

### Şekiller

| Şekil | Büyük öncül | Küçük öncül |
|---|---|---|
| 1. şekil | M – P | S – M |
| 2. şekil | P – M | S – M |
| 3. şekil | M – P | M – S |
| 4. şekil | P – M | M – S |

Kolay hatırlama: 1. şekilde orta terim bir konu bir yüklem; 2. şekilde iki kez yüklem; 3. şekilde iki kez konu; 4. şekilde 1. şeklin tersi. Birinci şeklin en ünlü geçerli kalıbı **AAA (Barbara)**: "Bütün M, P'dir; bütün S, M'dir; o hâlde bütün S, P'dir."

### Kıyas kuralları

**Terimlerle ilgili kurallar**
1. Kıyasta yalnızca üç terim bulunmalıdır (dört terim hatası: aynı kelimenin iki anlamda kullanılması).
2. Orta terim sonuçta bulunmamalıdır.
3. Orta terim öncüllerin **en az birinde dağıtılmış** olmalıdır.
4. Öncüllerde dağıtılmamış bir terim sonuçta dağıtılmış olamaz (büyük ya da küçük terimin usulsüz kullanımı).

**Öncüllerle ilgili kurallar**
5. İki olumsuz öncülden sonuç çıkmaz.
6. İki tikel öncülden sonuç çıkmaz.
7. Öncüllerden biri olumsuzsa sonuç olumsuz, biri tikelse sonuç tikel olur ("sonuç zayıf öncüle uyar").
8. İki olumlu öncülden olumsuz sonuç çıkmaz.

:::ornek Örnek 4 — Kural ihlali bulma
"Bütün kahramanlar cesurdur. Hiçbir korkak kahraman değildir. O hâlde hiçbir korkak cesur değildir." kıyası için aşağıdakilerden hangisi doğrudur?
A) Kıyas geçerlidir.
B) Orta terim dağıtılmadığı için geçersizdir.
C) Büyük terim sonuçta dağıtıldığı hâlde öncülde dağıtılmadığı için geçersizdir.
D) İki olumsuz öncül bulunduğu için geçersizdir.
E) İki tikel öncül bulunduğu için geçersizdir.
---
**Doğru cevap: C.** Terimleri yerleştirelim: Sonuç "Hiçbir korkak cesur değildir" (E). Büyük terim "cesur", küçük terim "korkak", orta terim "kahraman". Sonuç E önermesi olduğu için yüklemi "cesur" dağıtılmıştır. Ama büyük öncül "Bütün kahramanlar cesurdur" A önermesidir ve yüklemi "cesur" dağıtılmamıştır. Bu, büyük terimin usulsüz kullanımıdır. Orta terim "kahraman" iki öncülde de dağıtılmıştır (A'da konu, E'de yüklem). Yalnız bir öncül olumsuzdur; öncüller tümeldir. Sezgisel kontrol: Korkak olup kahraman olmayan biri, başka bir bağlamda cesur olabilir; sonuç zorunlu değildir.
:::

Sınav ipucu: Kıyas sorusunda üç adım: (1) Sonuçtan başlayarak S, P, M'yi belirle. (2) Her önermenin türünü ve dağıtılmış terimlerini yaz. (3) Kuralları sırayla dene; ilk ihlal genellikle doğru cevaptır.

## 5. Sembolik Mantık: Bağlaçlar ve Doğruluk Tabloları

Sembolik mantık önermeleri harflerle (p, q, r), bağlaçları simgelerle gösterir. Doğru 1, yanlış 0 ile ifade edilir.

| Bağlaç | Simge | Okunuşu | Ne zaman doğru? |
|---|---|---|---|
| Değilleme | ¬p | p değil | p yanlışken |
| Birleşme | p ∧ q | p ve q | İkisi de doğruyken |
| Ayrılma | p ∨ q | p veya q | En az biri doğruyken |
| Koşul | p → q | p ise q | p = 1, q = 0 dışında her durumda |
| Karşılıklı koşul | p ↔ q | p ancak ve ancak q | İki bileşen aynı değeri alınca |

Temel doğruluk tablosu:

| p, q | p ∧ q | p ∨ q | p → q | p ↔ q |
|---|---|---|---|---|
| 1, 1 | 1 | 1 | 1 | 1 |
| 1, 0 | 0 | 1 | 0 | 0 |
| 0, 1 | 0 | 1 | 1 | 0 |
| 0, 0 | 0 | 0 | 1 | 1 |

Koşullu önermede öncül yanlışsa önerme her zaman doğrudur. "Bu sınavı kazanırsam sana bisiklet alacağım" diyen biri sınavı kazanamamışsa, bisiklet alsa da almasa da sözünü çiğnemiş sayılmaz. Sözü yalnızca sınavı kazanıp bisiklet almazsa çiğnenmiş olur.

n değişkenli bir önermenin tablosunda **2ⁿ satır** vardır: 2 değişken 4, 3 değişken 8, 4 değişken 16 satır.

:::ornek Örnek 5 — İşlem sorusu
p = 0, q = 1, r = 0 olduğuna göre [(p ∨ q) → r] ↔ ¬p önermesinin doğruluk değeri nedir?
A) 1
B) 0
C) Belirlenemez
D) r'ye bağlıdır
E) p'ye bağlıdır
---
**Doğru cevap: B.** Adım adım: p ∨ q = 0 ∨ 1 = 1. (p ∨ q) → r = 1 → 0 = 0. ¬p = 1. Son olarak 0 ↔ 1 = 0. Tüm değişkenlerin değeri verildiği için sonuç belirlidir; C, D, E seçenekleri bu nedenle yanlıştır. İşlem sorularında içteki parantezden dışarıya doğru ilerleyin ve her ara sonucu yazın.
:::

:::ornek Örnek 6 — Değerden geriye çıkarım
(p → q) ∧ (q → r) önermesi doğru, r yanlış olduğuna göre p ve q'nun doğruluk değerleri nedir?
A) p = 1, q = 1
B) p = 1, q = 0
C) p = 0, q = 1
D) p = 0, q = 0
E) Belirlenemez
---
**Doğru cevap: D.** "Ve" ile bağlı önerme doğruysa iki bileşen de doğrudur. q → r doğru ve r = 0 olduğuna göre q = 0 olmalıdır (q = 1 olsaydı 1 → 0 = 0 olurdu). p → q doğru ve q = 0 olduğuna göre p = 0 olmalıdır. Bu, iki kez art arda uygulanmış modus tollenstir: r yok, o hâlde q yok; q yok, o hâlde p yok.
:::

Sınav ipucu: "Önerme yanlış ise değişkenleri bulun" türündeki sorularda koşullu önermenin yanlış olduğu tek durumdan (1 → 0) başlayın; bu en hızlı daraltmayı sağlar.

## 6. Totoloji, Çelişme ve Denklikler

- **Totoloji:** Her satırda doğru (ör. p ∨ ¬p, p → p, p → (p ∨ q)).
- **Çelişme:** Her satırda yanlış (ör. p ∧ ¬p).
- **Olumsal önerme:** Bazı satırlarda doğru, bazılarında yanlış (ör. p → q).

İki önerme her satırda aynı değeri alıyorsa **denktir** (≡). Sınavda en sık kullanılan denklikler:

| Denklik | Adı |
|---|---|
| ¬¬p ≡ p | Çift değilleme |
| p → q ≡ ¬p ∨ q | Koşulun ayrılmaya dönüşümü |
| p → q ≡ ¬q → ¬p | Ters döndürme (karşıt ters) |
| ¬(p ∧ q) ≡ ¬p ∨ ¬q | De Morgan |
| ¬(p ∨ q) ≡ ¬p ∧ ¬q | De Morgan |
| ¬(p → q) ≡ p ∧ ¬q | Koşulun değillemesi |
| p ↔ q ≡ (p → q) ∧ (q → p) | Karşılıklı koşul |

Bir koşullu önermeden türetilen üç önerme sınavlarda sık karşılaştırılır. p → q için: **dönüşük** q → p, **karşıt** ¬p → ¬q, **ters döndürülmüş** ¬q → ¬p. Bunlardan yalnızca ters döndürülmüş olan p → q'ya denktir; dönüşük ile karşıt ise birbirine denktir.

:::ornek Örnek 7 — Denklik ve günlük dil
"Bir öğrenci ödevini teslim etmezse not alamaz." önermesinin değillemesi aşağıdakilerden hangisidir?
A) Bir öğrenci ödevini teslim ederse not alır.
B) Bir öğrenci ödevini teslim etmez ve not alır.
C) Bir öğrenci ödevini teslim eder ve not alamaz.
D) Bir öğrenci not alamazsa ödevini teslim etmemiştir.
E) Bir öğrenci ödevini teslim etmez veya not alamaz.
---
**Doğru cevap: B.** p: öğrenci ödevini teslim etmez; q: öğrenci not alamaz. Önerme p → q'dur ve değillemesi p ∧ ¬q'dur: "ödevini teslim etmez ve not alır". A seçeneği karşıttır (¬p → ¬q), D dönüşüktür (q → p); ikisi de değilleme değildir. E seçeneği p ∨ q'dur ve p → q'ya ya da değillemesine denk değildir.
:::

:::dikkat Sık yapılan hata: koşulun değillemesini yine koşul sanmak
p → q önermesinin değillemesi "p ise q değil" (p → ¬q) değildir; **p ∧ ¬q**'dur. Koşullu önerme yalnızca "öncül gerçekleşti ama sonuç gerçekleşmedi" durumunda yanlış olduğuna göre, değillemesi tam olarak bu durumu söylemelidir. Ayrıca "ve" ile "veya"nın değillemesinde bağlaç değişir (De Morgan); bağlacı değiştirmeyi unutmak sık yapılan bir hatadır.
:::

## 7. Çıkarım Kuralları ve Akıl Yürütme Türleri

### Geçerli çıkarım kuralları

| Kural | Biçim | Örnek |
|---|---|---|
| Modus ponens (önceli onaylama) | p → q, p ⊢ q | Isıtılırsa genleşir; ısıtıldı; genleşir |
| Modus tollens (ardılı reddetme) | p → q, ¬q ⊢ ¬p | Isıtılırsa genleşir; genleşmedi; ısıtılmadı |
| Koşullu (hipotetik) kıyas | p → q, q → r ⊢ p → r | Zincirleme koşul |
| Ayrık kıyas | p ∨ q, ¬p ⊢ q | Ya trenle ya otobüsle; trenle değil; otobüsle |
| Basitleştirme | p ∧ q ⊢ p | |
| Ekleme | p ⊢ p ∨ q | |

### Geçersiz biçimler (biçimsel hatalar)

- **Ardılı onaylama:** p → q, q ⊢ p. "Yağmur yağarsa yer ıslanır; yer ıslak; o hâlde yağmur yağmıştır." (Yer, sulama yüzünden de ıslak olabilir.)
- **Önceli olumsuzlama:** p → q, ¬p ⊢ ¬q. "Yağmur yağarsa yer ıslanır; yağmur yağmadı; o hâlde yer ıslak değildir."

:::ornek Örnek 8 — Öncüllü geçerlilik sorusu
I. Doktor olursam hastanede çalışırım. Hastanede çalışmıyorum. O hâlde doktor değilim.
II. Sınavı kazanırsam tatile çıkarım. Tatile çıktım. O hâlde sınavı kazandım.
III. Ya kitap okurum ya film izlerim. Kitap okumadım. O hâlde film izledim.
Akıl yürütmelerinden hangileri geçerlidir?
A) Yalnız I
B) Yalnız II
C) I ve III
D) II ve III
E) I, II ve III
---
**Doğru cevap: C.** I modus tollenstir (p → q, ¬q ⊢ ¬p): geçerli. II ardılı onaylama hatasıdır: Tatile başka bir nedenle de çıkılmış olabilir; geçersiz. III ayrık kıyastır (p ∨ q, ¬p ⊢ q): geçerli. II'deki hata, gündelik dilde "-sa/-se" eki çoğu zaman "ancak ve ancak" gibi algılandığı için kolayca gözden kaçar.
:::

### Akıl yürütme türleri

- **Tümdengelim:** Genelden özele; öncüller doğruysa sonuç zorunlu olarak doğrudur.
- **Tümevarım:** Özelden genele. **Tam tümevarımda** bütün örnekler incelenir, sonuç kesindir; **eksik tümevarımda** bir kısım incelenir, sonuç olasıdır.
- **Analoji:** Tikelden tikele; iki şey arasındaki benzerliklerden yeni bir benzerlik çıkarılır. Sonuç olasılıklıdır.

### Akıl yürütme yanlışları (safsatalar)

| Yanlış | Açıklama |
|---|---|
| Kişiye saldırı (ad hominem) | Argüman yerine kişiyi hedef almak |
| Otoriteye başvurma | Konuyla ilgisiz bir otoritenin sözünü kanıt saymak |
| Çoğunluğa başvurma | "Herkes böyle düşünüyor, o hâlde doğru" |
| Yanlış ikilem | Seçenekleri yapay biçimde ikiye indirmek |
| Kaygan zemin | Kanıtsız biçimde bir adımın felaket zincirine yol açacağını öne sürmek |
| Döngüsel akıl yürütme | Kanıtlanacak olanı öncülde varsaymak |
| Korkuluk (saman adam) | Karşı görüşü çarpıtıp çarpıtılmış hâlini çürütmek |
| Aceleci genelleme | Az sayıda örnekten genel sonuç çıkarmak |

:::ornek Örnek 9 — Safsata tanıma
Bir tartışmada bir kişi şöyle diyor: "Okullarda cep telefonu yasağını kaldırırsak öğrenciler derste mesajlaşmaya başlar, sonra hiç kimse ders dinlemez, başarı çöker ve sonunda bütün eğitim sistemi iflas eder." Bu konuşmadaki akıl yürütme yanlışı hangisidir?
A) Kişiye saldırı
B) Kaygan zemin
C) Döngüsel akıl yürütme
D) Çoğunluğa başvurma
E) Otoriteye başvurma
---
**Doğru cevap: B.** Bir adımın, her halkası kanıtlanmamış bir zincirle kaçınılmaz bir felakete yol açacağını öne sürmek kaygan zemin yanlışıdır. Konuşmada karşı tarafın kişiliği hedef alınmadığı için ad hominem yoktur; sonuç öncülde varsayılmadığı için döngü yoktur; çoğunluk ya da otorite de kanıt olarak gösterilmemiştir.
:::

Sınav ipucu: Öncüllü geçerlilik sorularında her akıl yürütmeyi simgeye çevirin (p → q, q ⊢ p gibi). Biçim tabloyla eşleştiği anda içerikten bağımsız karar verebilirsiniz.

## 8. Özet Tablo

| Konu | Hatırlanacak kural |
|---|---|
| İçlem-kaplam | Ters orantılı |
| Dağıtılmışlık | Tümelde konu, olumsuzda yüklem |
| Karşıtlık (A-E) | İkisi birden doğru olamaz |
| Alt karşıtlık (I-O) | İkisi birden yanlış olamaz |
| Çelişiklik (A-O, E-I) | Her zaman zıt değer |
| Döndürme | E, I düz; A araz yoluyla; O dönmez |
| Kıyas | Orta terim en az bir kez dağıtılmış; iki olumsuz/iki tikel → sonuç yok |
| Koşul | Yalnız 1 → 0 yanlış |
| Satır sayısı | 2ⁿ |
| Denklik | p → q ≡ ¬q → ¬p ≡ ¬p ∨ q |

:::akilda Akılda kalsın
- **Geçerlilik biçimin, doğruluk içeriğin işidir.**
- **"Tümel konuyu, olumsuz yüklemi dağıtır."**
- **Koşul yalnız bir kez yalan söyler: doğru öncül, yanlış sonuç.**
- **Ters döndürme denktir; dönüşük ve karşıt değildir.**
- **Ardılı onaylama ve önceli olumsuzlama geçersizdir; modus ponens ve modus tollens geçerlidir.**
:::

## 9. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık karşılaşılan soru tipleri

1. **Kavram soruları:** İçlem-kaplam, beş tümel, kavramlar arası ilişkiler, tanım kuralları. Somut örnekle düşünün: "Bu kavrama uyan her şey ötekine de uyar mı?"
2. **Kare ve döndürme soruları:** Verilen önermenin türünü ve değerini yazıp dört köşeyi doldurun. Konusu ya da yüklemi farklı olan seçenekler genellikle "belirlenemez"dir.
3. **Kıyas geçerliliği:** S-P-M'yi sonuçtan başlayarak belirleyin, dağıtılmışlık tablosunu çıkarın, kuralları sırayla deneyin.
4. **Doğruluk değeri hesaplama:** İçten dışa, ara sonuçları yazarak ilerleyin.
5. **Değerden geriye gitme:** Koşulun yanlış olduğu tek durumdan ya da "ve"nin doğru olduğu tek durumdan başlayın.
6. **Totoloji-çelişme belirleme:** Seçenekte bir karşı örnek (önermeyi yanlış yapan bir satır) arayın; bulursanız totoloji değildir. Çelişme için önermeyi doğru yapan bir satır arayın.
7. **Simgeleştirme ve değilleme:** Günlük dildeki "-sa/-se", "ancak", "ya … ya", "ne … ne" kalıplarını doğru bağlaca çevirin ("ne p ne q" = ¬p ∧ ¬q).
8. **Safsata ve akıl yürütme türü:** Argümanın neye dayandığına bakın: kişiye mi, sayıya mı, korkuya mı, benzerliğe mi?

### Çözüm stratejileri

- **Karşı örnek yöntemi:** Bir akıl yürütmenin geçersiz olduğunu göstermek için öncülleri doğru, sonucu yanlış yapan tek bir durum bulmak yeterlidir.
- **Sezgisel kontrol:** Kıyası somut ve tanıdık terimlerle yeniden kurun (kediler, köpekler, memeliler); geçersiz kalıplar bu yolla hemen ortaya çıkar.
- **Seçenekleri tek tek hesaplamak yerine eleyin:** İşlem sorularında bir seçenekte ilk bileşen yanlış çıkan bir "ve" bağlacı varsa geri kalanını hesaplamanıza gerek yoktur.
- **Satır sayısı sorularında koşulu bölün:** "(…) ∧ r doğru" gibi önermelerde önce r = 1 olan satırlara indirin, sonra kalan kısmı sayın.

:::dayanak Kaynak ve dayanak
Bu anlatım, ÖSYM ÖABT Felsefe Grubu Öğretmenliği testinin mantık kapsamı ile MEB Ortaöğretim Mantık Dersi Öğretim Programı'nın klasik mantık ve sembolik mantık üniteleri esas alınarak, mantık alanında genel kabul görmüş bilgiler doğrultusunda özgün olarak hazırlanmıştır. Bağlaç adları ve simgeler (örneğin "birleşme", "ayrılma", "karşıt ters") ders kitaplarına göre farklılık gösterebilir; sınavda soru metnindeki adlandırma esas alınmalıdır.
:::
