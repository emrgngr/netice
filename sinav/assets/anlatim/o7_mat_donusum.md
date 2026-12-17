:::bilgi Bu konuda neler öğreneceksiniz?
- Kareli düzlemi ve koordinat düzlemini kullanarak bir noktanın yerini sıralı ikiliyle (x, y) belirtmeyi
- Koordinat düzleminin dört bölgesini ve eksen üzerindeki noktaları ayırt etmeyi
- Bir noktayı ve bir çokgeni sağa-sola, yukarı-aşağı ötelemeyi; nokta ile görüntüsünden öteleme miktarını bulmayı
- Bir noktayı ve bir çokgeni x eksenine, y eksenine ve kareli düzlemdeki yatay-dikey doğrulara göre yansıtmayı
- Öteleme ve yansımada korunan (uzunluk, açı, çevre, alan) ve değişen (konum, yönelim) özellikleri
- Ardışık dönüşümleri sırasıyla uygulamayı, ardışık ötelemeleri tek ötelemeye çevirmeyi ve sıranın etkisini
- Görüntüden ilk şekli bulmayı ve harfli koordinat sorularını çözmeyi
:::

Bir satranç taşını tahtada ileri sürmek, bir dolabı duvar boyunca kaydırmak, aynada kendinize bakmak... Bunların hepsinde bir şeklin yeri değişir ama şeklin kendisi bozulmaz. Matematikte bu tür yer değiştirmelere **dönüşüm** denir. 7. sınıf Maarif programının Dönüşüm temasında iki temel dönüşüm vardır: **öteleme** ve **yansıma**. Bu iki dönüşümü kareli kâğıtta ve koordinat düzleminde inceleyeceğiz.

Sınav kitapçığında bu sorular çoğunlukla kareli bir zemin üzerinde çizilmiş şekillerle gelir. Bu uygulamada şekiller koordinatlarla anlatılır; bu yüzden her soruda kenara küçük bir koordinat düzlemi çizmenizi ve noktaları işaretlemenizi öneririz. Bir dakikalık çizim, işaret hatalarının neredeyse tamamını önler.

## 1. Kareli Düzlem ve Koordinat Düzlemi

### Eksenler ve başlangıç noktası
Kareli bir kâğıt üzerine yatay bir sayı doğrusu ile dikey bir sayı doğrusu, sıfır noktalarında birbirini dik kesecek biçimde çizilirse **koordinat düzlemi** elde edilir.

- Yatay sayı doğrusuna **x ekseni** (yatay eksen) denir. Sağa doğru sayılar büyür.
- Dikey sayı doğrusuna **y ekseni** (dikey eksen) denir. Yukarı doğru sayılar büyür.
- İki eksenin kesiştiği noktaya **başlangıç noktası (orijin)** denir ve O(0, 0) ile gösterilir.

### Sıralı ikili
Düzlemdeki her nokta bir **sıralı ikili** ile yazılır: (x, y). Birinci sayı **apsis**tir ve noktanın sağda mı solda mı, ne kadar uzakta olduğunu söyler. İkinci sayı **ordinat**tır ve noktanın yukarıda mı aşağıda mı olduğunu söyler.

A(4, −2) noktasını bulmak için başlangıç noktasından 4 birim sağa, sonra 2 birim aşağı gideriz. Sıra önemlidir: (4, −2) ile (−2, 4) çok farklı yerlerdeki iki noktadır. Kolay hatırlamak için "önce koridorda yürü, sonra asansöre bin" denebilir: önce yatay, sonra dikey.

### Bölgeler
Eksenler düzlemi dört bölgeye ayırır. Bölgeler sağ üstten başlayıp saat yönünün tersine numaralanır.

| Bölge | Apsis | Ordinat |
|---|---|---|
| 1. bölge (sağ üst) | + | + |
| 2. bölge (sol üst) | − | + |
| 3. bölge (sol alt) | − | − |
| 4. bölge (sağ alt) | + | − |

Eksenlerin üzerindeki noktalar hiçbir bölgeye ait değildir. (5, 0) noktası x ekseni üzerinde, (0, −3) noktası y ekseni üzerindedir.

### Noktanın eksenlere uzaklığı
Bir noktanın **x eksenine uzaklığı ordinatının**, **y eksenine uzaklığı apsisinin** işaretsiz değeridir. B(−3, 5) noktası x ekseninin 5 birim yukarısında, y ekseninin 3 birim solundadır. Bu bilgi yansıma sorularında çok işimize yarayacak.

:::ornek Örnek 1 — Bölge belirleme
Aşağıdaki noktalardan hangisi 2. bölgededir?

A) (3, 7)
B) (−6, 2)
C) (−1, −8)
D) (4, −4)
E) (0, 5)
---
2. bölgede apsis negatif, ordinat pozitiftir. (−6, 2) bu koşulu sağlar. (3, 7) 1. bölgede, (−1, −8) 3. bölgede, (4, −4) 4. bölgededir. (0, 5) noktasının apsisi 0 olduğundan y ekseni üzerindedir; hiçbir bölgeye ait değildir. **Doğru cevap: B.**
:::

:::dikkat Apsis ile ordinatı karıştırmayın
En sık yapılan hata sıralı ikilideki sayıların yerini değiştirmektir. (2, 6) noktası "2 sağa, 6 yukarı"dır; (6, 2) ise "6 sağa, 2 yukarı". Bir de şunu unutmayın: x eksenine uzaklık ordinat ile, y eksenine uzaklık apsis ile ölçülür. "x" harfi görünce apsise bakmak tuzağa düşmektir.
:::

**Sınav ipucu:** Bölge sorularında yalnız işaretlere bakın; sayıların büyüklüğü bölgeyi etkilemez. Seçeneklerde mutlaka bir "eksen üzerindeki nokta" çeldiricisi bulunur, sıfırı görünce durun.

## 2. Dönüşüm, Şekil ve Görüntü

Bir şeklin her noktasını belirli bir kurala göre yeni bir noktaya götüren işleme **dönüşüm** denir. Dönüşümden önceki şekle **şekil**, sonra elde edilene **görüntü** denir. A noktasının görüntüsü A′ ("A üssü" diye okunur), ABC üçgeninin görüntüsü A′B′C′ olarak yazılır.

7. sınıfta incelediğimiz öteleme ve yansıma birer **eşlik dönüşümüdür**. Yani şekil ile görüntüsü **eştir**: Biri diğerinin üzerine konduğunda tam olarak örtüşür. Bunun sonucu olarak:

- Kenar uzunlukları değişmez.
- Açı ölçüleri değişmez.
- Çevre ve alan değişmez.
- Değişen şey şeklin **konumu**dur; yansımada buna ek olarak **yönelimi** de değişir.

**Yönelim**, şeklin "hangi yöne baktığı" ya da köşelerin dönüş sırasıdır. Saat yönünde A, B, C diye sıralanan bir üçgen ötelendiğinde görüntüsünde A′, B′, C′ yine saat yönündedir. Yansıtıldığında ise A′, B′, C′ saat yönünün tersine sıralanır. Sağ elinizin aynadaki görüntüsü sol el gibi görünür; işte yönelimin ters dönmesi budur.

:::ornek Örnek 2 — Korunan özellikler
Bir ABCD dörtgeni bir doğruya göre yansıtılarak A′B′C′D′ dörtgeni elde ediliyor. Aşağıdakilerden hangisi kesinlikle doğru değildir?

A) AB ile A′B′ kenarlarının uzunlukları eşittir.
B) ABCD ile A′B′C′D′ dörtgenlerinin alanları eşittir.
C) B açısı ile B′ açısının ölçüleri eşittir.
D) A′B′C′D′ dörtgeninin çevresi ABCD'nin çevresinin 2 katıdır.
E) Köşelerin dönüş sırası görüntüde ters döner.
---
Yansıma bir eşlik dönüşümüdür: uzunluklar, açılar, alan ve çevre korunur. Bu yüzden A, B ve C doğrudur. Yansımada yönelim ters döndüğünden E de doğrudur. D seçeneği yanlıştır; çevre 2 katına çıkmaz, aynı kalır. Bu çeldirici, yansımada "uzaklığın iki katı" kuralını şeklin boyutuyla karıştıran öğrenciyi hedefler. **Doğru cevap: D.**
:::

**Sınav ipucu:** "Hangisi değişir?" sorusunda öteleme için cevap yalnız konumdur; yansıma için konum ve yönelimdir. Uzunluk, açı, çevre, alan içeren seçenekler eşlik dönüşümlerinde hep "değişmez" tarafındadır.

## 3. Öteleme

### Tanım
Bir şeklin bütün noktalarının **aynı yönde ve aynı miktarda** kaydırılmasına **öteleme** denir. Ötelemede şekil dönmez, ters dönmez, büyümez ya da küçülmez; yalnızca yer değiştirir. Asansör kabini, düz rayda giden vagon, yürüyen merdivendeki yolcu, masa üzerinde düz itilen kitap ötelemeye örnektir.

### Koordinatlarda öteleme kuralı
Kareli düzlemde öteleme yatay ve dikey iki hareketin birleşimidir:

| Hareket | Değişen koordinat | Kural |
|---|---|---|
| a birim sağa | apsis | x + a |
| a birim sola | apsis | x − a |
| b birim yukarı | ordinat | y + b |
| b birim aşağı | ordinat | y − b |

Örneğin "3 birim sağa, 2 birim aşağı" öteleme kuralı (x, y) → (x + 3, y − 2) biçiminde yazılır. A(−1, 4) noktası bu ötelemeyle A′(2, 2) noktasına gider.

### Çokgeni öteleme
Bir çokgeni ötelemek için **her köşeyi ayrı ayrı aynı kurala göre** öteler, sonra görüntü köşeleri aynı sırayla birleştiririz. Kenarlar kendisine paralel kalır.

:::ornek Örnek 3 — Noktayı öteleme
P(−5, 3) noktası 7 birim sağa ve 4 birim aşağı ötelenirse görüntüsü hangi bölgede olur?

A) 1. bölge
B) 2. bölge
C) 3. bölge
D) 4. bölge
E) x ekseni üzerinde
---
Kural (x + 7, y − 4): apsis −5 + 7 = 2, ordinat 3 − 4 = −1. P′(2, −1) noktasında apsis pozitif, ordinat negatiftir; nokta 4. bölgededir. Yalnız sağa ötelemeyi yapıp (2, 3) bulan öğrenci 1. bölgeyi, yönleri karıştırıp (−12, 7) bulan öğrenci 2. bölgeyi seçer. **Doğru cevap: D.**
:::

:::ornek Örnek 4 — Üçgeni öteleme
Köşeleri K(0, 2), L(3, 2) ve M(0, 6) olan üçgen 4 birim sola ve 1 birim yukarı öteleniyor. Görüntü üçgenin köşeleri aşağıdakilerden hangisinde doğru verilmiştir?

A) K′(4, 3), L′(7, 3), M′(4, 7)
B) K′(−4, 1), L′(−1, 1), M′(−4, 5)
C) K′(−4, 3), L′(−1, 3), M′(−4, 7)
D) K′(−4, 3), L′(−1, 3), M′(−4, 5)
E) K′(1, −2), L′(4, −2), M′(1, 2)
---
Kural (x − 4, y + 1). K(0, 2) → (−4, 3); L(3, 2) → (−1, 3); M(0, 6) → (−4, 7). A seçeneği sola yerine sağa öteleyen, B seçeneği yukarı yerine aşağı öteleyen öğrencinin cevabıdır. D seçeneğinde M′ yanlış hesaplanmıştır; yalnız iki köşeyi kontrol edip geçen öğrenci bunu seçebilir. Her köşe tek tek kontrol edilmelidir. **Doğru cevap: C.**
:::

### Öteleme miktarını bulmak
Bir nokta ile görüntüsü biliniyorsa ötelemeyi **"görüntü − ilk nokta"** farkıyla buluruz:

- Apsis farkı pozitifse sağa, negatifse sola öteleme vardır.
- Ordinat farkı pozitifse yukarı, negatifse aşağı öteleme vardır.

A(2, 5) → A′(−1, 9): apsis farkı −1 − 2 = −3 (3 birim sola), ordinat farkı 9 − 5 = 4 (4 birim yukarı).

:::ornek Örnek 5 — Bir köşeden ötekine
Bir dörtgen ötelendiğinde A(1, −2) köşesi A′(−3, 1) noktasına gidiyor. Aynı ötelemeyle C(5, 0) köşesinin görüntüsü nedir?

A) (1, 3)
B) (9, −3)
C) (1, −3)
D) (−3, 3)
E) (2, 3)
---
Öteleme miktarı: apsis −3 − 1 = −4 (4 birim sola), ordinat 1 − (−2) = 3 (3 birim yukarı). C(5, 0) → (5 − 4, 0 + 3) = (1, 3). B seçeneği farkları ters sırayla alıp 4 sağa, 3 aşağı öteleyen öğrencinin cevabıdır. D seçeneği C′'ye A′'nün apsisini veren öğrencinin hatasıdır; ötelemede aynı olan değişim miktarıdır, koordinat değil. **Doğru cevap: A.**
:::

### Ters öteleme
Görüntü biliniyor, ilk nokta isteniyorsa **ters yönde** aynı miktarda öteleriz. "5 birim sağa, 2 birim aşağı" ötelemenin tersi "5 birim sola, 2 birim yukarı"dır.

:::dikkat Görüntüyü başlangıç noktası sanmak
"B noktası 3 birim sağa ötelenince B′(4, 1) oluyor; B nedir?" sorusunda B′'yi bir kez daha sağa öteleyip (7, 1) yazmak çok yaygın bir hatadır. Verilen nokta görüntüdür; geri dönmek için ters yönde gitmelisiniz: (4 − 3, 1) = (1, 1). Bulduğunuz noktaya ötelemeyi uygulayıp verilen görüntüyü elde edip etmediğinizi kontrol edin.
:::

**Sınav ipucu:** Öteleme sorularında kuralı en başta "(x ± a, y ± b)" diye yazın. Sonra her noktaya bu kalıbı uygulayın. Yön sözcüğünü işarete çevirme adımı (sağ +, sol −, yukarı +, aşağı −) hataların yarısını önler.

## 4. Ardışık Ötelemeler

Bir şekle birden fazla öteleme art arda uygulanabilir. Bu durumda her ötelemenin görüntüsü bir sonrakinin şekli olur. Ama işi kısaltmanın yolu vardır: **ardışık ötelemeler tek bir ötelemeye eşittir.** Yatay hareketleri kendi arasında, dikey hareketleri kendi arasında toplarız.

"2 birim sağa, 3 birim yukarı" sonra "5 birim sola, 1 birim yukarı":
- Yatay: +2 − 5 = −3 → 3 birim sola
- Dikey: +3 + 1 = +4 → 4 birim yukarı

İki öteleme yerine "3 birim sola, 4 birim yukarı" ötelemesi aynı sonucu verir.

:::ornek Örnek 6 — Robot süpürge
Bir odanın zemini koordinat düzlemi gibi kareli olarak düşünülüyor. Robot süpürge (2, −1) noktasından başlıyor ve sırasıyla 3 birim yukarı, 6 birim sola, 2 birim aşağı, 1 birim sağa gidiyor. Robotun son konumu nedir?

A) (−3, 0)
B) (−3, 2)
C) (−4, 0)
D) (9, 0)
E) (−3, −6)
---
Yatay hareketler: −6 + 1 = −5; apsis 2 − 5 = −3. Dikey hareketler: +3 − 2 = +1; ordinat −1 + 1 = 0. Son konum (−3, 0). Bu nokta x ekseni üzerindedir. B seçeneği "2 birim aşağı" hareketini atlayan, C seçeneği "1 birim sağa" hareketini atlayan, D seçeneği sola yerine sağa giden öğrencinin cevabıdır. **Doğru cevap: A.**
:::

**Sınav ipucu:** Çok adımlı hareket sorularında adımları tek tek uygulamak yerine yatay ve dikey toplamları ayrı ayrı bulun; iki satırlık işlemle sonuca ulaşırsınız ve ara adımda hata yapma riskiniz azalır.

## 5. Yansıma ve Simetri Doğrusu

### Tanım
Bir noktanın bir doğruya göre **yansıması**, doğrunun öbür yanında, doğruya aynı uzaklıkta bulunan noktadır. Bu doğruya **simetri doğrusu** (yansıma doğrusu) denir. Kâğıdı simetri doğrusundan katladığınızda nokta ile görüntüsü üst üste gelir.

Yansımanın üç temel özelliği:

1. Nokta ile görüntüsü simetri doğrusuna **eşit uzaklıktadır**.
2. Nokta ile görüntüsünü birleştiren doğru parçası simetri doğrusuna **diktir**.
3. Simetri doğrusu bu parçanın **orta noktasından** geçer. Bu yüzden nokta ile görüntüsü arasındaki uzaklık, noktanın doğruya uzaklığının **2 katıdır**.

Simetri doğrusunun **üzerindeki** bir nokta yerinde kalır; görüntüsü kendisidir.

### Aynanın mantığı
Aynanın 30 cm önünde duran bir kişinin görüntüsü aynanın 30 cm "arkasında" görünür; kişi ile görüntüsü arasında 60 cm vardır. Sağ elinizi kaldırınca görüntünüz sol elini kaldırmış gibi görünür. Bu iki gözlem, yansımanın "eşit uzaklık" ve "yönelimin ters dönmesi" özelliklerinin günlük hayattaki karşılığıdır.

:::ornek Örnek 7 — Harflerde yansıma
Büyük "F" harfi, harfin sağına çizilen dikey bir doğruya göre yansıtılıyor. Görüntü için aşağıdakilerden hangisi doğrudur?

A) Harf aynı kalır.
B) Harfin dikey çizgisi sağda, yatay çizgileri sola doğru uzanır.
C) Harf baş aşağı döner, yatay çizgiler altta kalır.
D) Harf hem baş aşağı döner hem sağa bakar.
E) Harfin yatay çizgileri dikey hâle gelir.
---
Dikey doğruya göre yansımada sağ ile sol yer değiştirir, yukarı ile aşağı değişmez. F harfinin dikey çizgisi solda, yatay çizgileri sağa doğrudur; görüntüde dikey çizgi sağa geçer, yatay çizgiler sola uzanır. C seçeneği yatay doğruya göre yansıtmanın, D seçeneği iki ardışık yansımanın sonucudur. E seçeneği dönme ile yansımayı karıştırmaktır. **Doğru cevap: B.**
:::

**Sınav ipucu:** Yansıma sorusunda önce simetri doğrusunun yatay mı dikey mi olduğunu belirleyin. Dikey doğru sağ-solu, yatay doğru yukarı-aşağıyı ters çevirir; diğer yön hiç değişmez.

## 6. Eksenlere Göre Yansıma

### x eksenine göre yansıma
x ekseni yatay bir simetri doğrusudur. Nokta eksenin öbür yanına, aynı uzaklığa geçer: **apsis aynı kalır, ordinatın işareti değişir.**

(x, y) → (x, −y)

Örnek: A(3, 5) → A′(3, −5); B(−2, −4) → B′(−2, 4); C(6, 0) → C′(6, 0) (eksen üzerinde, yerinde kalır).

### y eksenine göre yansıma
y ekseni dikey bir simetri doğrusudur: **ordinat aynı kalır, apsisin işareti değişir.**

(x, y) → (−x, y)

Örnek: D(4, 1) → D′(−4, 1); E(−7, −2) → E′(7, −2); F(0, 3) → F′(0, 3).

### Hafıza kuralı
"**Hangi eksene göre yansıtılıyorsa o eksenin koordinatı korunur.**" x eksenine göre yansımada x (apsis) korunur; y eksenine göre yansımada y (ordinat) korunur. Değişen her zaman diğer koordinatın işaretidir.

### Bölge değişimi
- x eksenine göre yansıma: 1. bölge ↔ 4. bölge, 2. bölge ↔ 3. bölge (yukarı-aşağı yer değiştirir).
- y eksenine göre yansıma: 1. bölge ↔ 2. bölge, 3. bölge ↔ 4. bölge (sağ-sol yer değiştirir).

:::ornek Örnek 8 — Eksen seçimi
G(−6, 2) noktasının x eksenine göre yansıması G₁, y eksenine göre yansıması G₂ noktasıdır. G₁ ve G₂ aşağıdakilerden hangisinde doğru verilmiştir?

A) G₁(6, 2), G₂(−6, −2)
B) G₁(−6, −2), G₂(6, 2)
C) G₁(6, −2), G₂(6, 2)
D) G₁(−6, −2), G₂(−6, 2)
E) G₁(2, −6), G₂(−2, 6)
---
x eksenine göre: apsis korunur, ordinatın işareti değişir → G₁(−6, −2). y eksenine göre: ordinat korunur, apsisin işareti değişir → G₂(6, 2). A seçeneği iki kuralı birbirine karıştıran öğrencinin cevabıdır. E seçeneği koordinatların yerini değiştirmektir; bu yansıma değildir. **Doğru cevap: B.**
:::

:::ornek Örnek 9 — Uzaklık hesabı
H(5, −3) noktası x eksenine göre yansıtılarak H′ elde ediliyor. H ile H′ arasındaki uzaklık kaç birimdir?

A) 3
B) 5
C) 6
D) 10
E) 8
---
H′(5, 3) olur. İki nokta aynı dikey çizgide (apsis 5) olduğundan uzaklık ordinat farkıdır: 3 − (−3) = 6 birim. Kısa yol: H, x eksenine 3 birim uzaktadır; uzaklığın 2 katı 6'dır. D seçeneği uzaklığı y eksenine göre (apsisi kullanarak) hesaplayan öğrencinin cevabıdır. **Doğru cevap: C.**
:::

### Çokgeni bir eksene göre yansıtma
Çokgenin her köşesini ayrı ayrı yansıtır, görüntü köşeleri aynı sırayla birleştiririz. Örneğin köşeleri A(1, 2), B(4, 2), C(4, 5) olan üçgenin y eksenine göre yansıması A′(−1, 2), B′(−4, 2), C′(−4, 5) olur. İlk üçgende dik açı B köşesindeydi; görüntüde de dik açı B′ köşesindedir. Alan her ikisinde de 3 · 3 ÷ 2 = 4,5 birimkaredir.

:::dikkat İki işareti birden değiştirmek
Tek bir eksene göre yansımada **yalnız bir** koordinatın işareti değişir. (3, −4) noktasını x eksenine göre yansıtırken (−3, 4) yazmak, aslında iki ayrı yansımayı birden yapmak demektir. İki işaretin birden değişmesi, ancak x ve y eksenlerine göre art arda iki yansıma yapıldığında olur.
:::

### Kareli düzlemde yatay ve dikey doğrulara göre yansıma
Simetri doğrusu bir eksen olmak zorunda değildir. Kareli düzlemde x eksenine paralel (yatay) ya da y eksenine paralel (dikey) bir doğru da simetri doğrusu olabilir. Bu durumda formül ezberlemek yerine **kareleri sayarız**:

1. Noktanın simetri doğrusuna kaç birim uzak olduğunu say.
2. Doğrunun öbür yanında aynı sayıda birim git.
3. Doğruya paralel olan koordinat değişmez.

Örnek: (2, 0) noktasından geçen dikey d doğrusuna (yani x = 2 doğrusuna) göre P(5, 3) noktasının yansıması: P, doğrunun 5 − 2 = 3 birim sağındadır; görüntü 3 birim solunda, apsisi 2 − 3 = −1 olan noktadır. Ordinat değişmez: P′(−1, 3).

:::ornek Örnek 10 — Yatay doğruya göre yansıma
Kareli düzlemde (0, −2) noktasından geçen ve x eksenine paralel olan d doğrusu çiziliyor. R(4, 3) noktasının d doğrusuna göre yansıması nedir?

A) (4, −3)
B) (4, −7)
C) (4, −5)
D) (−4, 3)
E) (4, 1)
---
d doğrusu y = −2 seviyesindedir. R noktası doğrunun 3 − (−2) = 5 birim yukarısındadır. Görüntü 5 birim aşağıda olur: −2 − 5 = −7. Apsis değişmez: R′(4, −7). A seçeneği d yerine x eksenine göre yansıtan, C seçeneği uzaklığı x ekseninden ölçüp (3 birim) d'den 3 birim aşağı inen öğrencinin cevabıdır. **Doğru cevap: B.**
:::

**Sınav ipucu:** Eksenlere göre yansımada formül hızlıdır; başka bir yatay veya dikey doğruda ise kare saymak en güvenli yoldur. Her durumda "doğruya paralel koordinat değişmez" kontrolünü yapın.

## 7. Ardışık Dönüşümler: Öteleme ve Yansımayı Birleştirmek

Bir şekle önce bir dönüşüm, sonra elde edilen görüntüye başka bir dönüşüm uygulanabilir. Kural basittir: **adımları soruda verilen sırayla uygula, her ara sonucu yaz.**

### İki yansıma
- Aynı eksene göre iki kez yansıtılan nokta yerine döner: (x, y) → (x, −y) → (x, y).
- Önce x eksenine, sonra y eksenine göre yansıtılan nokta: (x, y) → (x, −y) → (−x, −y). Sonuçta iki işaret de değişir. Sırayı değiştirseniz de (önce y, sonra x) yine (−x, −y) bulunur.

### Öteleme ile yansıma: sıra önemli mi?
Öteleme ile yansıma art arda yapıldığında **sıra çoğu zaman sonucu değiştirir**.

A(1, 2) noktasını düşünelim.
- Önce 4 birim yukarı, sonra x eksenine göre yansıma: (1, 2) → (1, 6) → (1, −6).
- Önce x eksenine göre yansıma, sonra 4 birim yukarı: (1, 2) → (1, −2) → (1, 2).

İki sonuç farklıdır. Ama öteleme simetri doğrusuna **paralel** olursa sıra önemsizdir:
- Önce 4 birim sağa, sonra x eksenine göre yansıma: (1, 2) → (5, 2) → (5, −2).
- Önce yansıma, sonra 4 birim sağa: (1, 2) → (1, −2) → (5, −2).

Bir şekli simetri doğrusuna paralel öteleyip yansıtmaya **ötelemeli yansıma** denir; kumda yürüyen bir insanın sağ-sol ayak izleri buna güzel bir örnektir.

:::ornek Örnek 11 — Üç adımlı dönüşüm
S(−4, 1) noktasına sırasıyla şu işlemler uygulanıyor: y eksenine göre yansıma, 3 birim aşağı öteleme, x eksenine göre yansıma. Son görüntü nedir?

A) (4, 2)
B) (−4, 2)
C) (4, −2)
D) (−4, −2)
E) (4, 4)
---
1. adım: y eksenine göre yansıma → (4, 1). 2. adım: 3 birim aşağı → (4, −2). 3. adım: x eksenine göre yansıma → (4, 2). C seçeneği son adımı unutan öğrencinin cevabıdır. E seçeneği aşağı yerine yukarı öteleyip (4, 4) bulduktan sonra son yansımayı unutan öğrenciden gelir. **Doğru cevap: A.**
:::

:::ornek Örnek 12 — Hangi dönüşüm?
Bir dönüşümde T(3, 2) noktası T′(3, −2) noktasına, U(−1, 5) noktası U′(−1, −5) noktasına gidiyor. Bu dönüşüm aşağıdakilerden hangisidir?

A) 4 birim aşağı öteleme
B) y eksenine göre yansıma
C) x eksenine göre yansıma
D) 10 birim aşağı öteleme
E) x eksenine göre yansıma ve ardından y eksenine göre yansıma
---
İki noktada da apsis değişmemiş, ordinatın yalnız işareti değişmiştir: bu, x eksenine göre yansımadır. A seçeneği yalnız T'ye bakan öğrencinin cevabıdır; 4 birim aşağı öteleme U'yu (−1, 1)'e götürürdü. Ötelemede her nokta aynı miktarda kayar; burada T 4, U 10 birim kaymıştır, bu yüzden öteleme olamaz. **Doğru cevap: C.**
:::

:::dikkat Ardışık dönüşümde sırayı bozmak
"Önce yansıt, sonra ötele" denen bir soruda önce öteleyip sonra yansıtmak, öteleme yukarı-aşağı yönlüyse ve yansıma x eksenine göreyse (ya da öteleme sağ-sol yönlü, yansıma y eksenine göreyse) farklı bir sonuç verir. Çeldiricilerden biri neredeyse her zaman bu "ters sıra" sonucudur. Her adımın sonucunu ayrı satıra yazın.
:::

**Sınav ipucu:** Ardışık dönüşümde ara sonuçları zincir gibi yazın: (−4, 1) → (4, 1) → (4, −2) → (4, 2). Bu zincir hem hatayı gösterir hem de "son adımı unutma" çeldiricisinden korur.

## 8. Bilinmeyenli Sorular, Alan ve Uzaklık

### Harfli koordinatlar
Dönüşüm kuralını eşitlik olarak yazıp bilinmeyeni buluruz.

- "A(a, 3) noktası 5 birim sola ötelenince A′(2, 3) oluyor" → a − 5 = 2, a = 7.
- "B(4, b + 1) noktasının x eksenine göre yansıması B′(4, 6)" → b + 1 = −6, b = −7.

:::ornek Örnek 13 — Bilinmeyen bulma
C(2k − 1, 5) noktasının y eksenine göre yansıması C′(−9, m + 2) noktasıdır. k + m kaçtır?

A) 8
B) −1
C) 2
D) 3
E) 12
---
y eksenine göre yansımada apsisin işareti değişir: 2k − 1 = 9, 2k = 10, k = 5. Ordinat aynı kalır: m + 2 = 5, m = 3. k + m = 5 + 3 = 8. B seçeneği apsislerin aynı kaldığını sanıp 2k − 1 = −9, k = −4 bulan öğrencinin cevabıdır: −4 + 3 = −1. E seçeneği ise k ile 2k − 1'i karıştırıp 9 + 3 = 12 bulan öğrenciden gelir. Kuralı önce yazmak bu karışıklığı önler. **Doğru cevap: A.**
:::

### Dönüşüm ve alan
Görüntü şeklin alanı ilk şeklin alanına eşittir. Ama soru bazen şekil ile görüntüsünün **ortak bölgesini** ya da şekil, görüntü ve aralarındaki bölgenin oluşturduğu **yeni şekli** sorar. Bu durumda köşeleri bulup çizim yapmak gerekir.

:::ornek Örnek 14 — Ortak bölge
Köşeleri (0, 0), (6, 0), (6, 3) ve (0, 3) olan bir dikdörtgen 2 birim sağa ötelenir. Dikdörtgen ile görüntüsünün birlikte kapladığı toplam bölgenin alanı kaç birimkaredir?

A) 18
B) 36
C) 24
D) 12
E) 30
---
Görüntü dikdörtgenin köşeleri (2, 0), (8, 0), (8, 3), (2, 3) olur. İki dikdörtgen birlikte x = 0 ile x = 8 arasını, y = 0 ile y = 3 arasını kaplar: 8 · 3 = 24 birimkare. B seçeneği iki alanı (18 + 18) toplayıp üst üste gelen kısmı iki kez sayan öğrencinin cevabıdır; ortak bölge 4 · 3 = 12 birimkaredir ve bir kez çıkarılmalıdır: 36 − 12 = 24. **Doğru cevap: C.**
:::

**Sınav ipucu:** Harfli sorularda önce dönüşüm kuralını yazın, sonra her koordinat için ayrı bir eşitlik kurun. Alan sorularında ise "görüntünün alanı" ile "birlikte kapladıkları alan" farklı şeylerdir; soru kökünü iki kez okuyun.

## 9. Özet Tablo

| Konu | Kural / Bilgi |
|---|---|
| Sıralı ikili | (apsis, ordinat) = (sağ-sol, yukarı-aşağı) |
| Bölgeler | 1. (+, +), 2. (−, +), 3. (−, −), 4. (+, −) |
| Öteleme | Sağ +, sol − apsise; yukarı +, aşağı − ordinata |
| Öteleme miktarı | Görüntü − ilk nokta |
| Ters öteleme | Aynı miktar, ters yön |
| x eksenine göre yansıma | (x, y) → (x, −y) |
| y eksenine göre yansıma | (x, y) → (−x, y) |
| İki eksene göre ardışık yansıma | (x, y) → (−x, −y) |
| Nokta-görüntü uzaklığı (yansıma) | Doğruya uzaklığın 2 katı |
| Korunanlar | Uzunluk, açı, çevre, alan |
| Ötelemede değişen | Yalnız konum |
| Yansımada değişen | Konum ve yönelim |
| Ardışık ötelemeler | Yatay ve dikey hareketleri ayrı topla |
| Öteleme + yansıma | Sıra genellikle önemli; doğruya paralel ötelemede önemsiz |

:::akilda Akılda kalsın
- Önce yatay, sonra dikey: (x, y).
- Sağ-yukarı artı, sol-aşağı eksi.
- Öteleme = görüntü − ilk nokta.
- Hangi eksene göre yansıtıyorsan o eksenin koordinatı kalır.
- Yansımada uzaklık iki katına çıkar; şekil büyümez.
- Öteleme ve yansıma şekli bozmaz: uzunluk, açı, alan aynı.
- Aynadaki görüntü yönelimi ters çevirir; öteleme çevirmez.
- Ardışık dönüşümde zinciri yaz, sırayı bozma.
:::

**Sınav ipucu:** Tabloyu çalışırken her satır için kendi örnek noktanızı uydurup dönüştürün. Kendi örneğini kurabilen öğrenci, sınavda işaret tuzağına düşmez.

## 10. Sınava Hazırlık: Soru Tipleri ve Stratejiler

Bu konudan gelen sorular genellikle şu tiplerdedir:

1. **Koordinat okuma ve bölge:** Bir noktanın ya da görüntüsünün hangi bölgede olduğu, eksen üzerinde olup olmadığı.
2. **Doğrudan öteleme:** Nokta ya da çokgen verilir, öteleme tarif edilir, görüntü sorulur.
3. **Öteleme miktarını bulma:** Nokta ve görüntüsünden ötelemeyi bulup başka bir noktaya uygulama.
4. **Ters öteleme:** Görüntü verilir, ilk nokta istenir.
5. **Eksenlere göre yansıma:** x ve y eksenine göre görüntü; iki kuralı karıştıran çeldiricilere dikkat.
6. **Yatay-dikey doğruya göre yansıma:** Kareli düzlemde kare sayarak çözülen sorular.
7. **Ardışık dönüşüm:** İki-üç adımlı zincirler; "son adımı unutma" ve "ters sıra" çeldiricileri.
8. **Hangi dönüşüm?** İki nokta ve görüntüleri verilir; öteleme mi yansıma mı olduğu sorulur.
9. **Öncüllü kavram soruları:** Korunan ve değişen özellikler, yönelim, eşlik.
10. **Uzaklık ve alan:** Nokta ile görüntüsü arasındaki uzaklık, görüntü üçgenin alanı, ortak bölgenin alanı.
11. **Harfli koordinatlar:** Kuralı eşitlik olarak yazıp bilinmeyeni bulma.

### Strateji önerileri
- **Çiz:** Kenara küçük bir koordinat düzlemi çizip noktaları işaretleyin.
- **Kuralı yaz:** "(x + 3, y − 2)" ya da "(x, −y)" gibi kuralı soruya başlamadan yazın.
- **Her köşeyi ayrı dönüştür:** Çokgen sorularında tek bir köşeye bakıp genelleme yapmayın.
- **Geri kontrol:** Bulduğunuz noktaya dönüşümü uygulayıp verilen görüntüye ulaşıp ulaşmadığınızı deneyin.
- **"Hangi dönüşüm" sorusunda iki noktayı da test et:** Öteleme ise iki noktanın kayma miktarı aynı olmalıdır.
- **Mantık kontrolü:** Yansımada nokta doğrunun öbür yanına geçmelidir; aynı yanda kalan bir görüntü yanlıştır.

**Sınav ipucu:** Dönüşüm soruları kısa işlemli ama dikkat isteyen sorulardır. Acele etmeden kuralı yazıp uygulayan öğrenci bu soruları hızla ve hatasız çözer; puanın kaybedildiği yer neredeyse her zaman bir işaret ya da yön hatasıdır.

:::dayanak Kaynak ve dayanak
Bu anlatım, Millî Eğitim Bakanlığı Türkiye Yüzyılı Maarif Modeli Ortaokul Matematik Dersi Öğretim Programı (2024) çerçevesinde 7. sınıf Dönüşüm teması esas alınarak özgün olarak hazırlanmıştır: kareli düzlem ve koordinat düzleminde nokta gösterimi, öteleme, eksenlere göre yansıma, ardışık dönüşümler ve dönüşümlerde korunan özellikler. Programın resmî sayfası (tymm.meb.gov.tr) bu çalışma ortamında açılamadığından tema adları ve kapsam ikincil kaynaklarla (arama özetleri, akademik yayın özetleri) doğrulanmıştır; öğrenme çıktısı kodları bu nedenle yazılmamıştır. Arama sonuçlarında öteleme ve eksenlere göre yansımada koordinat değişimini inceleyen içeriğin bir kısım kaynakta 8. sınıfla da ilişkilendirildiği görülmüştür; bu anlatım 7. sınıf düzeyinde tutulmuş, dönme dönüşümü ve LGS düzeyindeki ayrıntılara girilmemiştir. Yatay-dikey doğrulara göre yansıma ve ötelemeli yansıma, kavramı pekiştirmek için kareli düzlem bağlamında eklenmiştir. Bursluluk sınavında (İOKBS) soruların öğrencinin okuduğu sınıfın programından, sınav tarihine kadar işlenen konulardan geldiği dikkate alınmıştır. Öğrenme çıktılarının resmî metni ve sınırları için MEB'in güncel öğretim programı esas alınmalıdır.
:::
