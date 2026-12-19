:::bilgi Bu konuda neler öğreneceksiniz?
- Biyomekaniğin alt alanları: kinematik-kinetik, statik-dinamik, nitel-nicel analiz
- Doğrusal ve açısal kinematik: yer değiştirme, hız, ivme, dikey ve eğik atış, v = rω
- Doğrusal kinetik: Newton yasaları, momentum, impuls, çarpışma, sürtünme, iş-güç-enerji
- Açısal kinetik: tork, kasın çekme açısı, kaldıraçlar, eylemsizlik momenti ve açısal momentum
- Denge, ağırlık merkezi ve stabilite ilkeleri
- Akışkanlar mekaniği: direnç türleri, kaldırma kuvveti, Magnus etkisi
- Spor hareketlerinin analizi, kinetik zincir ve nitel hareket analizinin öğretimde kullanımı
- ÖABT'de biyomekanik soru tipleri ve hızlı çözüm stratejileri
:::

## 1. Biyomekaniğe Giriş: Temel Kavramlar ve Analiz Türleri

Biyomekanik, mekaniğin ilkelerini canlıların yapı ve hareketine uygulayan bilim dalıdır. Beden eğitimi öğretmeni için biyomekanik; bir tekniğin neden etkili olduğunu açıklamak, hatayı nedenine göre düzeltmek ve sakatlık riskini azaltmak için kullanılır. Hall'un sınıflamasıyla mekanik şu alt alanlara ayrılır:

| Alan | İncelediği | Örnek soru |
|---|---|---|
| Statik | Dengede ya da sabit hızla hareket eden sistemler | Plank pozisyonunda bel kaslarına binen yük nedir? |
| Dinamik | İvmelenen sistemler | Sprint startında ne kadar kuvvet gerekir? |
| Kinematik | Hareketin biçimi (konum, hız, ivme, açı) | Gülle hangi hızla ve açıyla çıktı? |
| Kinetik | Hareketin nedeni (kuvvet, tork, impuls) | Yere ne kadar kuvvet uygulandı? |

Analiz **nitel** (gözleme ve uzman yargısına dayalı) ya da **nicel** (sayısal ölçüme dayalı) olabilir. Derste öğretmenin en sık kullandığı nitel analizdir; kuvvet platformu, hareket yakalama ve elektromiyografi gibi araçlar ise nicel analizin araçlarıdır. Yavaş çekim video tek başına analizi nicel yapmaz; belirleyici olan sayısal ölçüm yapılıp yapılmadığıdır.

### Skaler ve vektörel büyüklükler

Skaler büyüklükler yalnız büyüklükle (kütle, mesafe, sürat, zaman, enerji), vektörel büyüklükler büyüklük ve yönle (yer değiştirme, hız, ivme, kuvvet, momentum, tork) ifade edilir. Vektörler bileşenlerine ayrılabilir ve toplanabilir; eğik atış, kasın çekme açısı ve yer tepki kuvveti sorularının tamamı bu ayrıştırmaya dayanır.

:::ornek Örnek 1 — Kavram ayrımı
25 m'lik havuzda 50 m serbest stili 25 saniyede yüzen bir yüzücü yarışı başladığı duvarda bitiriyor. Yüzücünün ortalama sürati ve ortalama hızı sırasıyla kaçtır?

A) 2 m/s ve 2 m/s
B) 1 m/s ve 0 m/s
C) 2 m/s ve 0 m/s
D) 0 m/s ve 2 m/s
E) 0,5 m/s ve 0 m/s
---
Ortalama sürat alınan yolun süreye oranıdır: 50 / 25 = 2 m/s. Yüzücü başladığı duvara döndüğü için yer değiştirme sıfırdır; ortalama hız da 0 m/s'dir. İki değeri eşit sanmak mesafe ile yer değiştirmeyi karıştırmaktır; 0,5 bölmeyi ters yapmaktır. **Doğru cevap: C.**
:::

**Sınav ipucu:** Soruda "hız" ile "sürat" ayrı ayrı geçiyorsa, büyük olasılıkla mesafe-yer değiştirme farkı sınanıyordur; başlangıç ve bitiş noktalarına bakın.

## 2. Doğrusal Kinematik ve Atış Hareketleri

### Temel bağıntılar

Sabit ivmeli harekette (ör. hava direnci ihmal edildiğinde serbest düşme) şu bağıntılar kullanılır:

- v = v₀ + a · t
- d = v₀ · t + ½ · a · t²
- v² = v₀² + 2 · a · d

Dikey atışta ivme −g'dir (g ≈ 9,81 m/s²; sınavda çoğu zaman 10 alınır). Tepe noktasında dikey hız sıfırdır. Buradan **tepe yüksekliği h = v₀² / 2g**, **yükselme süresi t = v₀ / g**, **toplam uçuş süresi 2v₀ / g** elde edilir.

:::ornek Örnek 2 — İşlem
Dikey sıçrama testinde ağırlık merkezini 0,8 m yükseltebilen bir basketbolcunun yerden ayrılırken sahip olduğu dikey hız kaç m/s'dir? (g = 10 m/s²)

A) 8
B) 4
C) 16
D) 2
E) 0,8
---
h = v₀² / 2g bağıntısından v₀ = √(2 · g · h) = √(2 · 10 · 0,8) = √16 = 4 m/s. 16 karekök almayı unutmaktır; 8, 2 · g · h yerine g · h'yi karekök almadan kullanmaktan doğar. Sıçrama yüksekliği hızın karesiyle arttığından, kalkış hızındaki küçük bir artış yüksekliği belirgin artırır. **Doğru cevap: B.**
:::

### Eğik atış

Eğik atışta hız iki bileşene ayrılır: yatay bileşen v · cos θ (hava direnci yoksa sabit), dikey bileşen v · sin θ (yer çekimiyle değişir). Uçuş süresini dikey bileşen, menzili yatay bileşen ile uçuş süresinin çarpımı belirler. Atış ve iniş yüksekliği eşitse:

**R = v² · sin 2θ / g**

| Etken | Menzile etkisi |
|---|---|
| Çıkış hızı | En güçlü etken; menzil hızın karesiyle artar |
| Çıkış açısı | Eşit yükseklikte en iyi 45°; 30° ile 60° gibi tümler açılar aynı menzili verir |
| Çıkış yüksekliği | Atış noktası yüksekse (gülle) ideal açı 45°'nin altına iner |
| Hava direnci ve kaldırma | Cirit, disk ve topta açıyı ve yörüngeyi değiştirir |

Gerçek atışlarda sporcunun düşük açılarda daha fazla hız üretebilmesi de ideal açıyı 45°'nin altına çeker; elit gülle atıcılarında çıkış açısı genellikle 35-40° civarında bildirilir, uzun atlamada ise koşu hızını korumak için kalkış açısı çok daha düşüktür.

:::ornek Örnek 3 — İşlem
Hava direnci ihmal edildiğinde aynı yükseklikten 15 m/s hızla ve 45° açıyla atılan bir topun yatay menzili kaç metredir? (g = 10 m/s²)

A) 11,25
B) 45
C) 15,9
D) 22,5
E) 31,8
---
R = v² · sin 2θ / g = 225 · sin 90° / 10 = 225 / 10 = 22,5 m. 11,25 sonucu bulunan menzili yarıya bölmekten; 15,9 ve 31,8 ise sin 2θ yerine sin 45° (≈ 0,707) kullanmaktan doğar. **Doğru cevap: D.**
:::

:::dikkat "45° her zaman en iyi açıdır" yanılgısı
45° kuralı yalnız atış ve iniş yüksekliği eşit, hava direnci yok ve çıkış hızı açıdan bağımsızsa geçerlidir. Gülle omuz yüksekliğinden atıldığı için, uzun atlamacı ise yüksek koşu hızını korumak zorunda olduğu için ideal açıları 45°'nin belirgin biçimde altındadır.
:::

**Sınav ipucu:** Atış sorularında önce "atış ve iniş aynı yükseklikte mi?" sorusunu sorun; değilse 45° seçeneğini eleyin.

## 3. Açısal Kinematik

Açısal yer değiştirme radyan (rad) ya da derece ile ölçülür; 360° = 2π rad, 1 rad ≈ 57,3°. Açısal hız (ω) rad/s, açısal ivme (α) rad/s² birimindedir. Dönen bir segmentin üzerindeki noktanın çizgisel hızı:

**v = r · ω**

Aynı açısal hızda dönme ekseninden uzak nokta daha büyük çizgisel hıza sahiptir. Bu yüzden uzun sopa, uzun raket ya da vuruş anında açılmış dirsek uca daha yüksek hız verir. Ancak uzun kaldıraç kolu eylemsizlik momentini de artırdığından, sporcunun bu kolu döndürebilecek torku üretebilmesi gerekir; çocuklar için kısa saplı raketlerin önerilmesi bu nedenledir.

Dairesel yolda hareket eden cisim yönü sürekli değiştiği için sabit süratte bile ivmelidir. **Merkezcil ivme a = v² / r** merkeze yöneliktir; bunu sağlayan kuvvet koşucu için ayakla yer arasındaki sürtünmedir. Koşucu virajda gövdesini içe eğerek yer tepki kuvvetinin bileşkesini ağırlık merkezinden geçirir ve devrilmeyi önler.

:::ornek Örnek 4 — İşlem
Çekiç atıcısı, telin ucundaki çekici dönme ekseninden 1,2 m uzaklıkta ve 25 rad/s açısal hızla döndürüyor. Çekicin çizgisel hızı kaç m/s'dir?

A) 20,8
B) 26,2
C) 0,05
D) 300
E) 30
---
v = r · ω = 1,2 × 25 = 30 m/s. 20,8 açısal hızı yarıçapa bölmekten, 0,05 yarıçapı açısal hıza bölmekten, 26,2 toplamaktan doğar. Çekiç atıcıları son dönüşlerde açısal hızı artırarak ve yarıçapı korumaya çalışarak çıkış hızını en yükseğe çıkarır. **Doğru cevap: E.**
:::

**Sınav ipucu:** "Raketi aynı hızla salladığında..." kalıbını görünce v = r · ω'yu hatırlayın: uzun kol, aynı ω'da daha büyük uç hızı demektir.

## 4. Doğrusal Kinetik: Newton Yasaları, Momentum ve İmpuls

### Newton'un hareket yasaları

1. **Eylemsizlik:** Dış kuvvet etki etmedikçe cisim hareket durumunu korur (bitiş çizgisinden sonra durmakta zorlanma).
2. **İvme:** F = m · a; net kuvvet ivmeyi belirler (start bloğundan çıkış).
3. **Etki-tepki:** Sporcu yere ne kuvvet uygularsa yer de ona eşit ve zıt yönlü **yer tepki kuvveti** uygular.

Kuvvet platformu yer tepki kuvvetini ölçer. Dikey doğrultuda net kuvvet = yer tepki kuvveti − ağırlık'tır: yer tepki kuvveti ağırlıktan büyükse ivme yukarı, küçükse aşağı, eşitse sıfırdır.

### Momentum ve impuls

Momentum p = m · v'dir. Momentumu değiştiren **impulstur**: **F · Δt = m · Δv**. Aynı momentum değişimi; ya büyük kuvvet ve kısa sürede, ya küçük kuvvet ve uzun sürede gerçekleşir. Bu ilke hem performansı (atışta kuvveti uzun süre uygulamak) hem güvenliği (inişte kuvveti uzun sürede sönümlemek) açıklar.

:::ornek Örnek 5 — İmpuls ve sakatlık önleme
70 kg'lık bir öğrenci 5 m/s dikey hızla yere iniyor. Dizlerini kilitleyerek indiğinde durma süresi 0,05 s, dizlerini ve kalçasını bükerek indiğinde 0,25 s'dir. Her iki inişte durdurucu ortalama net kuvvetler sırasıyla kaç N'dir?

A) 7000 ve 1400
B) 1400 ve 7000
C) 350 ve 350
D) 3500 ve 700
E) 17,5 ve 87,5
---
Momentum değişimi her iki inişte de 70 × 5 = 350 kg·m/s'dir. Kilitli dizde F = 350 / 0,05 = 7000 N, bükülü dizde F = 350 / 0,25 = 1400 N'dir. Temas süresi beş katına çıkınca kuvvet beşte bire iner. 350 momentum değişiminin kendisidir; 17,5 ve 87,5 çarpma ile bölmeyi karıştırmaktır. **Doğru cevap: A.**
:::

### Çarpışmalar ve esneklik katsayısı

Dış kuvvet ihmal edildiğinde çarpışmalarda **toplam momentum korunur**. Esnek olmayan çarpışmada cisimler birlikte hareket eder (ragbide yakalama). Esneklik (restitüsyon) katsayısı e, ayrılma hızının yaklaşma hızına oranıdır; düşürme testinde **e = √(sekme yüksekliği / bırakma yüksekliği)**. e = 1 tam esnek, e = 0 tam esnek olmayan çarpışmadır.

:::ornek Örnek 6 — Momentum korunumu
Buz üzerinde duran 60 kg ve 40 kg'lık iki patenci birbirini itiyor. 40 kg'lık patenci 3 m/s hızla geriye kayıyorsa 60 kg'lık patencinin hızı kaç m/s'dir? (Sürtünme ihmal)

A) 3, aynı yönde
B) 4,5, zıt yönde
C) 2, zıt yönde
D) 0, hareket etmez
E) 1,2, aynı yönde
---
Başlangıçta toplam momentum sıfırdır; itişten sonra da sıfır kalmalıdır: 40 × 3 = 60 × v, buradan v = 2 m/s ve yönü 40 kg'lık patencinin tersidir. Ağır olan daha yavaş hareket eder; 4,5 m/s oranı ters kurmaktır. Etki-tepki yasası gereği iki patenciye eşit ve zıt kuvvet etkir. **Doğru cevap: C.**
:::

### Sürtünme

Sürtünme kuvveti **F = μ · N**'dir (N: dik tepki kuvveti). Statik sürtünme katsayısı kinetik katsayıdan büyüktür; hareketi başlatmak sürdürmekten zordur. Krampon, salon ayakkabısının tabanı ve güreş minderi sürtünmeyi; buz pateni bıçağı ve kayak cilası sürtünmeyi azaltma amacıyla tasarlanır.

**Sınav ipucu:** İniş, yakalama ve koruyucu ekipman sorularında cevap neredeyse her zaman "temas süresini/alanını artırarak kuvveti/basıncı azaltmak"tır.

## 5. İş, Güç ve Enerji

- **İş:** W = F · d (kuvvet doğrultusundaki yer değiştirme); birimi joule.
- **Güç:** P = W / t; birimi watt. Kuvvet × hız olarak da yazılır (P = F · v).
- **Kinetik enerji:** KE = ½ · m · v².
- **Yer çekimi potansiyel enerjisi:** PE = m · g · h.
- **Elastik (gerilme) enerjisi:** Sırık, tendon, trambolin ve tahtada depolanır.

Hız iki katına çıkınca kinetik enerji dört katına çıkar. Sırıkla atlamada koşunun kinetik enerjisi bükülen sırıkta elastik enerjiye, sırık düzleşirken de yer çekimi potansiyel enerjisine dönüşür.

:::ornek Örnek 7 — İşlem
Bir halterci 100 kg'lık barı her tekrarda 0,5 m kaldırarak 10 tekrarı toplam 20 saniyede tamamlıyor. Yalnız kaldırma evrelerini ve yer çekimine karşı yapılan işi dikkate alırsak ortalama güç kaç vattır? (g = 10 m/s²)

A) 500
B) 250
C) 5000
D) 25
E) 2500
---
Bir tekrarda iş m · g · h = 100 × 10 × 0,5 = 500 J; on tekrarda 5000 J'dir. Güç 5000 / 20 = 250 W'tır. 500 tek tekrarın işi, 5000 toplam iştir; ikisi de süreye bölünmemiştir. **Doğru cevap: B.**
:::

**Sınav ipucu:** İş ile gücü karıştırmamak için birime bakın: joule iş-enerji, watt güçtür; süre verildiyse büyük olasılıkla güç sorulmaktadır.

## 6. Açısal Kinetik: Tork, Kaldıraçlar ve Açısal Momentum

### Tork ve kasın çekme açısı

Tork (moment), kuvvetin bir cismi bir eksen çevresinde döndürme etkisidir: **T = F · d⊥** (d⊥: kuvvetin etki çizgisinin eksene dik uzaklığı, moment kolu). Kas kuvveti kemikle θ açısı yapıyorsa döndürücü (dik) bileşen **F · sin θ**, kemik boyunca uzanan bileşen **F · cos θ**'dır. Çekme açısı 90°'ye yaklaştıkça döndürücü bileşen en büyük olur; küçük açılarda kuvvet eklemi sıkıştırır ya da stabilize eder, büyük açılarda (90°'yi aşınca) eklemi ayırma eğilimi gösterir.

### Kaldıraçlar

| Sınıf | Ortadaki öğe | Mekanik avantaj | Vücut örneği |
|---|---|---|---|
| Birinci | Destek | > 1, < 1 ya da 1 | Başın atlantooksipital eklemde dengelenmesi |
| İkinci | Yük | Her zaman > 1 | Parmak ucunda yükselme |
| Üçüncü | Kuvvet | Her zaman < 1 | Dirsek fleksiyonu (biceps) |

Mekanik avantaj = kuvvet kolu / yük kolu. Vücuttaki kaldıraçların çoğu üçüncü sınıftır: kuvvetten kaybedilir, ama segment ucunda **hız ve hareket genişliği** kazanılır. Dengede **F₁ · d₁ = F₂ · d₂**.

:::ornek Örnek 8 — Kaldıraç dengesi
Dirsek 90° bükülüyken elde 20 N'lik bir dambıl eklemden 0,35 m uzaktadır; önkol ve elin 15 N'lik ağırlığı eklemden 0,15 m uzakta etki etmektedir. Biceps tendonunun eklemden uzaklığı 0,04 m ise sistemi dengede tutmak için gereken kas kuvveti kaç N'dir?

A) 175
B) 56,25
C) 875
D) 231,25
E) 9,25
---
Dengede kasın torku yüklerin toplam torkuna eşittir: 20 × 0,35 + 15 × 0,15 = 7 + 2,25 = 9,25 N·m. Kas kuvveti F = 9,25 / 0,04 = 231,25 N'dir. 175 yalnız dambılı hesaba katmaktır; 9,25 torkun kendisidir. Küçük bir dambıl için kasın 200 N'yi aşan kuvvet üretmesi, üçüncü sınıf kaldıracın kuvvet dezavantajını gösterir. **Doğru cevap: D.**
:::

:::ornek Örnek 9 — Öncüllü soru
I. Parmak ucunda yükselmede yük, destek ile kuvvet arasındadır.
II. Biceps ile dirsek fleksiyonunda kuvvet kolu yük kolundan kısadır.
III. Başın öne düşmesini önleyen boyun kasları ikinci sınıf kaldıraç oluşturur.

Yukarıdaki ifadelerden hangileri doğrudur?

A) Yalnız I
B) Yalnız III
C) II ve III
D) I, II ve III
E) I ve II
---
Parmak ucunda yükselmede destek ayak parmaklarının eklemi, kuvvet Aşil tendonu, yük ise aradaki vücut ağırlığıdır; bu ikinci sınıftır (I doğru). Dirsek fleksiyonu üçüncü sınıftır ve kuvvet kolu kısadır (II doğru). Başın dengelenmesinde destek ortadadır, yani birinci sınıftır (III yanlış). **Doğru cevap: E.**
:::

### Eylemsizlik momenti ve açısal momentum

Eylemsizlik momenti, cismin dönmeye karşı direncidir: **I = Σ m · r²**. Kütle dönme eksenine yaklaştıkça I hızla azalır. Açısal momentum **H = I · ω**'dır ve dış tork yoksa korunur. Toplanma (I azalır) dönüşü hızlandırır, açılma (I artar) yavaşlatır.

Havadaki sporcunun toplam açısal momentumu değişmez; çünkü yer çekimi ağırlık merkezinden geçer ve tork üretmez. Ancak kol ve kalça hareketleriyle momentum vücut bölümleri arasında aktarılabilir; dalgıçlar havada vida dönüşünü bu yolla başlatabilir. Dönmeyi başlatmak için ise yerden ya da tramplenden ayrılmadan önce **ağırlık merkezinden geçmeyen (eksantrik) bir kuvvet** uygulanmalıdır.

:::ornek Örnek 10 — İşlem
Açık pozisyondaki eylemsizlik momenti 15 kg·m², açısal hızı 4 rad/s olan bir dalgıç havada toplanarak eylemsizlik momentini 5 kg·m²'ye indiriyor. Yeni açısal hızı kaç rad/s olur?

A) 4
B) 1,33
C) 12
D) 60
E) 20
---
Açısal momentum korunur: 15 × 4 = 5 × ω₂ → ω₂ = 60 / 5 = 12 rad/s. 4 açısal hızın değişmediğini sanmak; 1,33 bağıntıyı ters kurmak; 60 ise açısal momentumun kendisidir. **Doğru cevap: C.**
:::

:::dikkat Açısal momentum ile açısal hızı karıştırmayın
Toplanan dalgıcın açısal momentumu **artmaz**; korunur. Artan, açısal hızdır. "Toplanarak açısal momentumunu artırır" ifadesi ÖABT'de sık kullanılan bir çeldiricidir.
:::

**Sınav ipucu:** Dönme sorularında önce "dış tork var mı?" diye sorun: havada yoksa H sabittir ve I ile ω ters orantılıdır.

## 7. Denge, Ağırlık Merkezi ve Stabilite

**Ağırlık merkezi**, vücut ağırlığının tek bir noktada toplandığı varsayılan noktadır. Anatomik duruşta yetişkinlerde yaklaşık sakrumun önünde, boyun yaklaşık %55-57'si yüksekliğindedir; kadınlarda göreli olarak biraz daha aşağıda bulunur. Vücut biçimi değiştikçe ağırlık merkezi yer değiştirir ve vücudun dışına çıkabilir. Segment yöntemiyle: **AM = Σ(m · x) / Σm**.

Stabiliteyi artıran etkenler:

1. Geniş destek tabanı (özellikle gelecek kuvvetin doğrultusunda)
2. Alçak ağırlık merkezi
3. Ağırlık merkezi izdüşümünün destek tabanının ortasına yakın olması (kuvvet gelecek yöne doğru kaydırılması)
4. Büyük kütle
5. Yüksek sürtünme

Stabilite her zaman istenmez: sprint startında sporcu ağırlık merkezini destek tabanının önüne taşıyarak kasıtlı bir **dengesizlik** yaratır ve hızlı harekete geçer.

:::ornek Örnek 11 — İşlem
Tahterevallinin bir ucunda destek noktasından 2 m uzakta 30 kg'lık bir çocuk oturuyor. 60 kg'lık öğretmen tahterevalliyi dengelemek için karşı tarafta destekten kaç metre uzağa oturmalıdır?

A) 2
B) 1
C) 4
D) 0,5
E) 1,5
---
Dengede torklar eşittir: 30 × 2 = 60 × d → d = 1 m. Kütle iki katına çıkınca moment kolu yarıya iner. 4 m oranı ters kurmaktır. Tahterevalli birinci sınıf kaldıraçtır; ağırlık merkezi hesabı da aynı ilkeye dayanır. **Doğru cevap: B.**
:::

:::ornek Örnek 12 — Uygulama
Voleybol öğretmeni, manşet karşılamayı öğretirken öğrencilerine ayaklarını omuz genişliğinden biraz fazla açmalarını, dizlerini bükmelerini ve ağırlıklarını ayak uçlarına doğru vermelerini söylüyor. Bu önerilerin biyomekanik amacı en iyi hangisidir?

A) Kütleyi artırmak
B) Ağırlık merkezini yükseltip hızlı sıçramak
C) Destek tabanını daraltmak
D) Hem dengeyi artırmak hem de topa doğru hızlı harekete hazır olmak
E) Sürtünmeyi azaltmak
---
Geniş taban ve alçak ağırlık merkezi stabiliteyi artırır; ağırlığın ayak uçlarına verilmesi ise ağırlık merkezinin izdüşümünü hareket edilecek yöne yaklaştırarak hızlı çıkışı kolaylaştırır. Hazır duruş hem denge hem hareketlilik arasında bir uzlaşmadır. Kütle değişmez, taban daralmaz, sürtünme azaltılmaz. **Doğru cevap: D.**
:::

**Sınav ipucu:** Denge sorusunda "sporcu durmak mı, harekete geçmek mi istiyor?" diye sorun: durmak için stabiliteyi artıran, çıkmak için kasıtlı dengesizliği yaratan seçeneği seçin.

## 8. Akışkanlar Mekaniği

Hava ve su birer akışkandır; içlerinde hareket eden cisim **direnç (drag)** ve **kaldırma (lift)** kuvvetleriyle karşılaşır.

| Direnç türü | Kaynağı | Azaltma yolu |
|---|---|---|
| Yüzey (sürtünme) direnci | Akışkanın yüzeye sürtünmesi | Pürüzsüz yüzey, tıraş, teknik kumaş |
| Biçim (profil) direnci | Önde yüksek, arkada düşük basınç | Akıcı, yatay pozisyon; ön kesit alanını küçültme |
| Dalga direnci | Su yüzeyinde dalga oluşması | Su altında kayma evresini uzatmak |

Direnç yaklaşık **hızın karesiyle** artar; direnci yenmek için gereken güç ise kabaca hızın küpüyle artar. Bisiklette grup içinde rüzgârı kırma (drafting) ve aerodinamik pozisyon bu yüzden önemlidir.

**Kaldırma kuvveti** akış yönüne diktir; disk ve ciritte **hücum açısına** bağlıdır. **Magnus etkisi**, dönen topun bir yanında havanın hızlanıp basıncın düşmesi ve topun o yöne sapmasıdır: topspin topu aşağı, backspin yukarı yönde etkiler, yan dönüş falsoyu oluşturur.

:::ornek Örnek 13 — Oran
Bir kürekçi hızını 4 m/s'den 6 m/s'ye çıkarıyor. Diğer koşullar aynıysa karşılaştığı su direnci yaklaşık kaç katına çıkar?

A) 1,5
B) 3
C) 2
D) 3,375
E) 2,25
---
Hız 6 / 4 = 1,5 katına çıkmıştır. Direnç hızın karesiyle orantılı olduğundan 1,5² = 2,25 katına çıkar. 1,5 doğrusal orantı sanmaktır; 3,375 (1,5³) ise direncin değil gerekli gücün artış oranıdır. **Doğru cevap: E.**
:::

**Sınav ipucu:** Akışkan sorularında "tıraş" yüzey, "pozisyon" biçim, "su yüzeyi" dalga direncini işaret eder; "dönen top" gördüğünüz anda Magnus etkisini düşünün.

## 9. Spor Hareketlerinin Analizi ve Öğretimde Kullanımı

### Hareketin evreleri

Spor becerileri genellikle **hazırlık**, **uygulama (eylem)** ve **takip (bitiriş)** evrelerine ayrılır. Hazırlık evresi kuvvetin uygulanacağı yolu uzatır ve kasları önceden gerer; takip evresi segmentlerin güvenle yavaşlamasını sağlar.

### Kinetik zincir ve germe-kısalma döngüsü

Hızın önemli olduğu atış ve vuruşlarda segmentler **proksimalden distale** sırayla hareket eder (kalça → gövde → omuz → dirsek → bilek); her segment bir öncekinin hızı en yüksek düzeye yaklaştığında devreye girer. Kuvvetin önemli olduğu itme hareketlerinde (halterde kaldırış, şınav) eklemler daha **eşzamanlı** çalışır. Çömelmeli sıçramada olduğu gibi eksantrik evrenin hemen ardından gelen konsantrik evre, **germe-kısalma döngüsünden** (elastik enerji ve germe refleksi) yararlanır.

### Nitel analiz modeli

Knudson ve Morrison'ın bütünleşik modeli dört görevden oluşur:

1. **Hazırlık:** Hareketin kritik özelliklerini, öğrencinin düzeyini ve olası hataları bilmek.
2. **Gözlem:** Uygun açı ve uzaklıktan, birden çok deneme izleyerek sistemli gözlem planı uygulamak.
3. **Değerlendirme ve teşhis:** Güçlü ve zayıf yönleri belirlemek; düzeltilecek hataları önceliklendirmek.
4. **Müdahale:** Geri bildirim, ipucu, alıştırma ya da görsel model ile hatayı düzeltmek.

Önceliklendirmede güvenlik ilk sıradadır; ardından hareketin temelini oluşturan ve diğer hatalara yol açan kritik özellik ele alınır. Bir seferde tek düzeltme vermek bilişsel yükü azaltır.

:::ornek Örnek 14 — Alan eğitimi
Öğretmen Hakan Bey, öğrencisinin çömelme hareketinde dizlerin içe çöktüğünü, gövdenin aşırı öne eğildiğini ve topukların yerden kalktığını gözlüyor. Knudson modeline göre en uygun müdahale stratejisi hangisidir?

A) Güvenlik riski taşıyan ve diğer hataları da tetikleyebilen dizlerin içe çökmesini öncelikli ele alıp tek ve açık bir ipucu vermek
B) Üç hatayı da aynı anda sözel olarak sıralamak
C) Öğrenciye hiçbir geri bildirim vermeden hareketi tekrarlatmak
D) Yalnız görsel olarak en çok dikkat çeken hatayı düzeltmek
E) Öğrenciyi hareketten tamamen çıkarmak
---
Dizlerin içe çökmesi (valgus) diz bağları için yaralanma riski taşır ve gövde-topuk hatalarıyla birlikte görülebilir; güvenlik ve nedensellik ölçütleriyle önceliklidir. Tek bir açık ipucu ("dizlerin ayak parmaklarının yönünde kalsın") bilişsel yükü azaltır. Aynı anda üç düzeltme öğrenciyi zorlar; geri bildirimsiz tekrar ve hareketten çıkarma pedagojik olarak uygun değildir. **Doğru cevap: A.**
:::

**Sınav ipucu:** Nitel analiz sorularında sıralamayı "hazırla – gözle – teşhis et – müdahale et" olarak ezberleyin; müdahalede güvenlik ve kök neden önce gelir.

## 10. Özet Tablo

| Konu | Formül ya da ilke |
|---|---|
| Ortalama hız | Yer değiştirme / zaman (sürat: yol / zaman) |
| İvme | Δv / Δt |
| Dikey atış | h = v₀² / 2g; uçuş 2v₀ / g |
| Eğik atış | R = v² · sin 2θ / g; tümler açılar eşit menzil |
| Açısal-çizgisel | v = r · ω; a = v² / r |
| Newton II | F = m · a; dikey net kuvvet = YTK − ağırlık |
| İmpuls | F · Δt = m · Δv |
| Esneklik | e = √(sekme / bırakma) |
| Sürtünme | F = μ · N |
| Enerji-güç | KE = ½ m v²; PE = m g h; P = W / t |
| Tork | T = F · d⊥; döndürücü bileşen F · sin θ |
| Kaldıraç | F₁ · d₁ = F₂ · d₂; MA = kuvvet kolu / yük kolu |
| Açısal momentum | H = I · ω (korunur) |
| Ağırlık merkezi | Σ(m · x) / Σm |
| Direnç | ∝ v² |

:::akilda Akılda kalsın
- Kinematik "nasıl", kinetik "neden" sorusunu yanıtlar.
- 45° kuralı yalnız eşit yükseklikte geçerlidir.
- Temas süresini uzat, kuvveti azalt.
- İkinci sınıf kaldıraçta MA hep > 1, üçüncü sınıfta hep < 1.
- Toplanan dalgıcın momentumu değil, açısal hızı artar.
- Hız iki katı: direnç dört katı, kinetik enerji dört katı.
:::

**Sınav ipucu:** Tablodaki her formülü bir spor örneğiyle eşleştirin (impuls-iniş, v = rω-raket, H = Iω-dalış); ÖABT soruları formülü doğrudan değil, spor bağlamı içinde sorar.

## 11. Sınava Hazırlık: Soru Tipleri ve Stratejiler

1. **İşlem soruları:** Sürat-hız, ivme, sıçrama yüksekliği, menzil, v = rω, momentum, impuls, iş-güç, tork, kaldıraç dengesi, açısal momentum. Strateji: Verilenleri birimleriyle yazın, santimetreyi metreye çevirin, sonucu mantık sınırıyla (insan için gerçekçi mi?) sınayın.
2. **İlke-örnek eşleştirme:** "Bu durum hangi yasayla açıklanır?" Strateji: Anahtar sözcüğü yakalayın: "durmakta zorlanma" eylemsizlik, "geriye itip öne gitme" etki-tepki, "diz bükerek iniş" impuls, "toplanma" açısal momentum.
3. **Öncüllü sorular:** Kaldıraç sınıfları, denge etkenleri, akışkan direnci. Strateji: Her öncülü tek başına doğrulayın.
4. **Senaryo/vaka:** Öğretmenin önerisinin biyomekanik gerekçesi. Strateji: Önerinin neyi değiştirdiğini (taban, ağırlık merkezi, süre, yarıçap) bulun.
5. **Alan eğitimi:** Nitel analiz, hata önceliklendirme, yaparak öğrenme etkinlikleri. Strateji: Güvenliği ve kök nedeni önceleyen, öğrenciyi etkin kılan seçeneği tercih edin.

:::dikkat Birim ve oran tuzakları
En sık hatalar: santimetreyi metreye çevirmemek, sin ve cos bileşenlerini karıştırmak, momentum (m · v) ile kinetik enerjiyi (½ m v²) karıştırmak, impulsun kuvvet değil kuvvet × zaman olduğunu unutmak ve direncin hızla doğrusal değil karesel arttığını gözden kaçırmak.
:::

**Sınav ipucu:** Biyomekanik sorularında şıklar genellikle aynı formülün farklı hatalı kullanımlarından üretilir; sonucu bulduktan sonra yakın değerleri hangi hatanın ürettiğini düşünmek sağlama yerine geçer.

:::dayanak Kaynak ve dayanak
Hall, S. J. *Basic Biomechanics* (McGraw-Hill); Knudson, D. *Fundamentals of Biomechanics* (Springer); Knudson, D., Morrison, C. *Qualitative Analysis of Human Movement*; McGinnis, P. M. *Biomechanics of Sport and Exercise*; Hay, J. G. *The Biomechanics of Sports Techniques*; Komi, P. V. germe-kısalma döngüsü çalışmaları; ÖSYM ÖABT Beden Eğitimi ve Spor alan bilgisi kapsamı. Hesaplarda g = 10 m/s² ve hava direnci ihmal varsayımı kullanılmıştır; elit sporculara ait açı ve ağırlık merkezi oranları kaynaklara göre küçük farklılık gösterir.
:::
