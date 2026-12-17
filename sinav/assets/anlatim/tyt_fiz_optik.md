:::bilgi Bu konuda neler öğreneceksiniz?
- Işığın doğası, doğrusal yayılması; ışık şiddeti, ışık akısı ve aydınlanma şiddeti
- Tam gölge, yarı gölge, gölge büyüklüğü hesabı ve tutulmalar
- Yansıma kanunları, düz aynada görüntü, ayna döndürme ve kesişen aynalar
- Çukur ve tümsek aynalarda özel ışınlar ve cisim-görüntü ilişkisi
- Kırılma, kırılma indisi, sınır açısı, tam yansıma ve görünür derinlik
- Prizmalar ve beyaz ışığın renklere ayrılması
- İnce ve kalın kenarlı mercekler, yakınsaklık, göz kusurları ve optik araçlar
- Işık renkleri, cisimlerin rengi ve filtreler
:::

Optik, TYT fizik sorularında son yıllarda en düzenli yer alan konulardan biridir. Sorular çoğunlukla kareli bir düzlemde çizilmiş ayna, mercek ya da gölge düzeneği üzerinden sorulur; bazen de renk ve filtre gibi tamamen kavramsal bir yorum ister. Bu anlatımda her alt başlığı önce kural düzeyinde, sonra sınavın sorduğu biçimiyle ele alıyoruz. Kareli çizimleri burada metinle betimliyoruz; kendi çalışmanızda mutlaka çizerek çözün.

## 1. Işık, Doğrusal Yayılma ve Aydınlanma

### Işığın temel özellikleri

Işık, enerji taşıyan elektromanyetik bir dalgadır; yayılmak için maddesel ortama ihtiyaç duymaz ve boşlukta yaklaşık 3·10⁸ m/s hızla ilerler. Homojen (her yeri aynı özellikte) bir ortamda **doğrusal yolla** yayılır. Bu ilke gölge oluşumunu, tutulmaları ve iğne deliği karanlık kutusunu açıklar.

Cisimler ışığı geçirme durumlarına göre üçe ayrılır:

- **Saydam:** Işığın büyük kısmını geçirir; arkası net görünür (cam, temiz su).
- **Yarı saydam:** Işığın bir kısmını dağıtarak geçirir; arkası bulanık görünür (buzlu cam, yağlı kâğıt).
- **Opak (saydam olmayan):** Işığı geçirmez; arkasında gölge oluşur (tahta, metal).

### Fotometri kavramları

| Nicelik | Anlamı | Birimi |
|---|---|---|
| Işık şiddeti (I) | Kaynağın belirli yönde yaydığı ışık | candela (cd) |
| Işık akısı (Φ) | Birim zamanda yayılan toplam ışık | lümen (lm) |
| Aydınlanma şiddeti (E) | Birim yüzeye düşen ışık akısı | lüks (lx) |

Noktasal bir kaynağın d uzaklıktaki bir yüzeyde oluşturduğu aydınlanma:

E = I · cos α / d²

Burada α, ışınların yüzeyin normaliyle yaptığı açıdır. Işık dik gelirse cos α = 1 olur. Aydınlanma uzaklığın **karesiyle ters** orantılıdır: uzaklık iki katına çıkarsa aydınlanma dörtte birine iner.

:::ornek Örnek 1 — Eğik gelen ışıkta aydınlanma
Işık şiddeti 200 cd olan noktasal bir kaynak, 2 m uzaktaki bir yüzeyi aydınlatıyor. Işınlar yüzeyin normaliyle 60°'lik açı yaptığına göre yüzeydeki aydınlanma şiddeti kaç lükstür? (cos 60° = 0,5)

A) 12,5
B) 25
C) 50
D) 100
E) 200
---
E = I·cos α / d² = 200·0,5 / 2² = 100/4 = 25 lx. Işık dik gelseydi aydınlanma 50 lx olurdu; C seçeneği açının etkisini unutmaktır. A seçeneği uzaklığın karesini iki kez almaktan, D seçeneği ise uzaklığa hiç bölmemekten doğar. **Doğru cevap: B.**
:::

**Sınav ipucu:** Aydınlanma sorularında üç etken vardır: kaynağın şiddeti, uzaklığın karesi ve geliş açısı. İki kaynağın bir perdeyi eşit aydınlattığı sorularda I₁/d₁² = I₂/d₂² eşitliğini kurun.

## 2. Gölge ve Tutulmalar

### Tam gölge ve yarı gölge

Işık doğrusal yolla yayıldığı için opak bir cismin arkasında ışık ulaşmayan bir bölge oluşur.

- **Noktasal kaynak:** Cismin kenarlarından teğet geçen ışınlar keskin sınırlı bir **tam gölge** oluşturur. Yarı gölge oluşmaz.
- **Geniş (yaygın) kaynak:** Kaynağın hiçbir noktasından ışık almayan bölge tam gölge, bazı noktalarından ışık alan bölge **yarı gölgedir**. Yarı gölge tam karanlık değildir, tam gölgeden aydınlık, aydınlık bölgeden karanlıktır.

### Gölge büyüklüğü

Noktasal kaynak, cisim ve perde aynı eksen üzerindeyse benzer üçgenlerden:

r_gölge / r_cisim = (kaynak-perde uzaklığı) / (kaynak-cisim uzaklığı)

Alan sorularında bu oranın **karesi** alınır.

- Cisim kaynağa yaklaşırsa gölge büyür.
- Perde uzaklaşırsa gölge büyür.
- Cisim perdeye yaklaşırsa gölge küçülür ve cismin boyutuna yaklaşır.

:::ornek Örnek 2 — Gölge alanı oranı
Noktasal bir ışık kaynağı ile bir perde arasındaki uzaklık 4 m'dir. Kaynak ile perde arasına, perdeye paralel ve kaynaktan 1 m uzağa opak bir kare levha konuyor. Levha kaynaktan 2 m uzağa kaydırılırsa perdedeki gölgenin alanı ilk alanının kaç katı olur?

A) 1/4
B) 1/2
C) 1
D) 2
E) 4
---
İlk durumda gölgenin kenar oranı 4/1 = 4, ikinci durumda 4/2 = 2'dir. Kenar yarıya indiğinden alan (1/2)² = 1/4 katına iner. B seçeneği alan yerine kenar oranını vermektir. Cisim kaynaktan uzaklaşıp perdeye yaklaştığı için gölgenin küçülmesi beklenen sonuçtur. **Doğru cevap: A.**
:::

### Tutulmalar ve karanlık kutu

- **Güneş tutulması:** Ay, Güneş ile Dünya arasına girer; Ay'ın gölgesi Dünya'ya düşer. Yalnız yeni ay evresinde olabilir.
- **Ay tutulması:** Dünya, Güneş ile Ay arasına girer; Dünya'nın gölgesi Ay'a düşer. Yalnız dolunay evresinde olabilir.
- **İğne deliği karanlık kutusu:** Cismin üstünden gelen ışınlar delikten geçip kutunun altına düşer; görüntü **terstir**. Delik büyüdükçe görüntü parlaklaşır ama bulanıklaşır.

:::dikkat Sık yapılan hata: Her kaynakla yarı gölge oluşur sanmak
Yarı gölge, kaynağın bir kısmının görünüp bir kısmının görünmediği bölgedir; bu ancak kaynağın bir genişliği varsa mümkündür. Soruda "noktasal kaynak" yazıyorsa yarı gölge içeren seçenekleri hemen eleyin. Bir başka hata da yarı gölgeyi "hiç ışık almayan bölge" sanmaktır; yarı gölge kısmen aydınlıktır.
:::

**Sınav ipucu:** Gölge sorularında kaynağın kenar noktalarından cismin kenarlarına doğrular çizin; noktasal kaynakta iki, geniş kaynakta dört doğru yeterlidir. Kareli çizimlerde benzerlik oranını karelerden sayarak bulun.

## 3. Yansıma ve Düz Ayna

### Yansıma kanunları

1. Gelen ışın, yansıyan ışın ve yüzeyin normali **aynı düzlemdedir**.
2. **Gelme açısı yansıma açısına eşittir.** Açılar ayna yüzeyinden değil, normalden ölçülür.

Pürüzsüz yüzeylerde paralel gelen ışınlar paralel yansır (düzgün yansıma); pürüzlü yüzeylerde ise her yöne dağılır (dağınık yansıma). Kitap sayfasını her açıdan görebilmemiz dağınık yansıma sayesindedir. Dağınık yansımada da her ışın için yansıma kanunu geçerlidir.

### Düz aynada görüntü

- Görüntü **sanal**dır (ışınların uzantılarıyla oluşur, perdeye düşmez).
- **Düz**dür, cisimle **eşit boyludur**.
- Aynaya uzaklığı cismin aynaya uzaklığına eşittir; cisim ile görüntü aynaya göre simetriktir. Bu nedenle sağ ve sol yer değiştirmiş gibi görünür.

### Ayna döndürme, hareket ve görüş

- Gelen ışın sabitken ayna **α** döndürülürse yansıyan ışın **2α** döner.
- Cisim aynaya v hızıyla yaklaşırsa görüntü de aynaya v hızıyla yaklaşır; cisim ile görüntü birbirine 2v ile yaklaşır.
- Bir kişinin kendi boyunun tamamını görmesi için gereken en kısa ayna, boyunun **yarısıdır** ve bu uzunluk aynaya uzaklıktan bağımsızdır.
- Aralarında α açısı olan iki aynadan art arda yansıyan ışın toplam 360° − 2α sapar. α = 90° ise ışın geldiği yöne paralel ve ters yönde döner (köşe yansıtıcı).

:::ornek Örnek 3 — Kesişen aynalarda yansıma
Aralarındaki açı 70° olan iki düz aynadan birincisine bir ışın, ayna yüzeyiyle 30°'lik açı yaparak geliyor. Işın ikinci aynaya ulaştığında ikinci aynadaki gelme açısı kaç derecedir?

A) 10
B) 20
C) 30
D) 60
E) 80
---
Işın birinci aynayla 30° açı yaptığına göre yansıyan ışın da aynayla 30° açı yaparak ayrılır. Yansıyan ışın, iki ayna ve ışın yolu bir üçgen oluşturur: aynalar arasındaki açı 70°, birinci aynadaki iç açı 30° olduğundan ikinci aynadaki iç açı 180 − 70 − 30 = 80°'dir. Bu, ışının ikinci ayna yüzeyiyle yaptığı açıdır; gelme açısı normalle ölçüldüğünden 90 − 80 = 10° olur. E seçeneği yüzeyle yapılan açıyı gelme açısı sanmaktır. **Doğru cevap: A.**
:::

:::ornek Örnek 4 — Görüntü sayısı ve konum
Bir öğrenci düz bir aynanın 1,5 m önünde duruyor. Ayna, öğrenciden uzaklaşacak yönde aynaya dik doğrultuda 0,5 m kaydırılıyor. Öğrenci ile görüntüsü arasındaki uzaklık kaç metre olur?

A) 2
B) 3
C) 3,5
D) 4
E) 4,5
---
Ayna kaydırıldıktan sonra öğrenci ile ayna arasındaki uzaklık 1,5 + 0,5 = 2 m olur. Görüntü aynanın arkasında yine 2 m'dedir. Öğrenci-görüntü uzaklığı 2 + 2 = 4 m'dir. İlk uzaklık 3 m idi; ayna 0,5 m kayınca bu uzaklık 1 m arttı. Ayna x kayarsa görüntü 2x kayar ilkesi de aynı sonucu verir. **Doğru cevap: D.**
:::

**Sınav ipucu:** Düz ayna sorularında simetri tek araçtır: her noktanın görüntüsünü aynaya dik doğru boyunca eşit uzaklığa taşıyın. Görüş alanı sorularında gözün görüntüsünden aynanın kenarlarına doğrular çizin.

## 4. Küresel Aynalar

### Temel kavramlar

Küresel aynalar, bir küre yüzeyinden kesilmiş parçalardır. İç yüzeyi yansıtıcı olan **çukur (iç bükey)**, dış yüzeyi yansıtıcı olan **tümsek (dış bükey)** aynadır. Kürenin merkezi M, aynanın tepe noktası T, M ile T'den geçen doğru asal eksendir. Odak noktası F, M ile T'nin tam ortasındadır: **f = r/2**.

### Özel ışınlar (çukur ayna)

1. Asal eksene **paralel** gelen ışın **odaktan** geçerek yansır.
2. **Odaktan** geçerek gelen ışın asal eksene **paralel** yansır.
3. **Merkezden** geçerek gelen ışın aynaya dik geldiği için **kendi üzerinden** geri döner.
4. **Tepe noktasına** gelen ışın asal eksenle **simetrik** yansır.

Tümsek aynada aynı kurallar uzantılarla geçerlidir: paralel gelen ışının uzantısı odaktan geçer, odağa doğru gelen ışın paralel yansır.

### Çukur aynada cisim-görüntü tablosu

| Cismin yeri | Görüntünün yeri | Özellikleri |
|---|---|---|
| M'nin dışında | F ile M arası | Ters, küçük, gerçek |
| M'de | M'de | Ters, eşit, gerçek |
| F ile M arası | M'nin dışında | Ters, büyük, gerçek |
| F'de | Oluşmaz (sonsuzda) | — |
| F ile T arası | Aynanın arkasında | Düz, büyük, sanal |

Hesap gerektiren sorularda ayna denklemi 1/f = 1/d_cisim + 1/d_görüntü ve büyütme oranı h_görüntü/h_cisim = d_görüntü/d_cisim kullanılabilir; ancak TYT'de sorular çoğunlukla özel ışınlarla, kareli düzlemde çizim üzerinden sorulur.

### Tümsek ayna

Tümsek aynada görüntü, cismin konumu ne olursa olsun **sanal, düz ve cisimden küçüktür**; ayna ile odak arasında oluşur. Geniş görüş alanı sağladığı için araç yan aynalarında, kör viraj aynalarında ve mağaza güvenlik aynalarında kullanılır.

:::ornek Örnek 5 — Çukur aynada konum yorumu
Odak uzaklığı 10 cm olan bir çukur aynanın önüne, aynadan 15 cm uzağa bir cisim konuluyor. Oluşan görüntü için aşağıdakilerden hangisi doğrudur?

A) Aynadan 30 cm uzakta, ters, cismin 2 katı boyunda ve gerçektir.
B) Aynadan 6 cm uzakta, düz, küçük ve sanaldır.
C) Aynadan 20 cm uzakta, ters, eşit boyda ve gerçektir.
D) Aynanın arkasında 30 cm uzakta, düz ve büyüktür.
E) Görüntü oluşmaz.
---
f = 10 cm ise M aynadan 20 cm uzaktadır; cisim 15 cm'de, yani F ile M arasındadır. Tabloya göre görüntü M'nin dışında, ters, büyük ve gerçektir. Ayna denklemiyle kontrol: 1/10 = 1/15 + 1/d, 1/d = 1/30, d = 30 cm; büyütme 30/15 = 2. C seçeneği cismin M'de olduğu durumdur. **Doğru cevap: A.**
:::

:::ornek Örnek 6 — Ayna türünü belirleme (öncüllü)
Bir ayna önüne konan bir cismin her konumda düz ve cisimden küçük bir görüntüsünü veriyor. Bu ayna ile ilgili;

I. Tümsek aynadır.
II. Görüntü bir perdeye düşürülebilir.
III. Aynanın görüş alanı aynı büyüklükteki düz aynanınkinden geniştir.

yargılarından hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve II
D) I ve III
E) I, II ve III
---
Her konumda düz ve küçük görüntü veren ayna tümsek aynadır (I doğru). Tümsek aynanın görüntüsü sanaldır, perdeye düşmez (II yanlış). Işınları dağıttığı için görüş alanı geniştir (III doğru). Düz ayna her zaman eşit boyda görüntü verir; çukur ayna ise küçük görüntüyü ancak ters ve gerçek olarak verir. **Doğru cevap: D.**
:::

:::dikkat Sık yapılan hata: Merkezden gelen ışını odaktan geçirmek
Merkezden geçen her doğru küre yüzeyine diktir; bu nedenle merkezden gelen ışın aynaya dik çarpar ve kendi üzerinden döner. Bu ışını odaktan geçirmek çizimi tamamen bozar. Bir diğer yaygın hata, f = r/2 bağıntısını unutup odağı merkeze yerleştirmektir.
:::

**Sınav ipucu:** Küresel ayna sorusunda önce cismin hangi aralıkta (M dışı, M, F-M, F, F içi) olduğunu belirleyin; tablodaki satır görüntünün yerini ve özelliklerini hemen verir. Çizim gerekiyorsa iki özel ışın yeterlidir.

## 5. Kırılma

### Kırılmanın nedeni ve kırılma indisi

Işık bir ortamdan başka bir ortama geçerken hızı değişir; eğik gelen ışığın doğrultusu da değişir. Bu olaya **kırılma** denir. Ortamın kırılma indisi:

n = c / v

c boşluktaki ışık hızı, v ortamdaki hızdır. Havanın kırılma indisi yaklaşık 1, suyunki 4/3, camınki yaklaşık 1,5'tir. Kırılma indisi büyük ortama "çok kırıcı" denir.

### Kırılma kuralları

- Az kırıcıdan çok kırıcıya geçen ışık **yavaşlar** ve **normale yaklaşır**.
- Çok kırıcıdan az kırıcıya geçen ışık **hızlanır** ve **normalden uzaklaşır**.
- Normal doğrultusunda (dik) gelen ışık kırılmadan geçer.
- Frekans kaynağa bağlıdır, **değişmez**; hız değiştiği için dalga boyu hızla orantılı değişir (v = λ·f).
- Snell yasası: n₁·sin θ₁ = n₂·sin θ₂.

:::ornek Örnek 7 — Snell yasası
Bir ışık ışını havadan (n = 1) kırılma indisi √3 olan saydam bir ortama 60°'lik gelme açısıyla geçiyor. Kırılma açısı kaç derecedir? (sin 60° = √3/2)

A) 15
B) 30
C) 45
D) 60
E) 90
---
n₁·sin θ₁ = n₂·sin θ₂ ⇒ 1·(√3/2) = √3·sin θ₂ ⇒ sin θ₂ = 1/2 ⇒ θ₂ = 30°. Işın çok kırıcı ortama geçtiği için normale yaklaşmıştır (60° → 30°); bu, sonucun mantıklı olduğunu doğrular. D seçeneği kırılma olmadığını, E seçeneği ise tam yansımayı varsaymaktır; tam yansıma az kırıcıdan çok kırıcıya geçişte olmaz. **Doğru cevap: B.**
:::

### Sınır açısı ve tam yansıma

Işık çok kırıcı ortamdan az kırıcı ortama geçerken normalden uzaklaşır. Gelme açısı büyüdükçe kırılma açısı 90°'ye ulaşır; bu andaki gelme açısı **sınır açısıdır**. Gelme açısı sınır açısını aşarsa ışık ikinci ortama geçemez, tamamen geri yansır: **tam yansıma**. Su-hava için sınır açısı yaklaşık 48,6°, cam-hava için yaklaşık 42°'dir.

Tam yansıma uygulamaları: fiber optik kablolar ve endoskopi, elmasın parlaması, dürbün ve periskoplardaki tam yansıtıcı prizmalar, sıcak asfaltta görülen serap.

### Görünür derinlik

Farklı ortamdaki bir cisme bakan göz, kırılmış ışınların uzantılarını izler ve cismi farklı yerde görür. Dik bakışta:

h_görünür = h_gerçek · (n_göz / n_cisim)

- Havadan suya bakan kişi sudaki cismi **olduğundan yakında** (sığda) görür.
- Sudan havaya bakan balık havadaki kuşu **olduğundan uzakta** görür.

:::ornek Örnek 8 — Ters yönde görünür uzaklık
Bir dalgıç, su yüzeyinin 1,5 m altındadır ve yüzeyin 3 m yukarısında, tam tepesinde duran bir lambaya dik doğrultuda bakıyor. Suyun kırılma indisi 4/3 olduğuna göre dalgıç lambayı kendisinden kaç metre uzakta görür?

A) 3,75
B) 4,5
C) 5,5
D) 6
E) 7,5
---
Lamba havada, göz suda olduğundan h_görünür = 3·(4/3)/1 = 4 m bulunur; lamba yüzeyden 4 m yukarıda görünür. Dalgıç yüzeyden 1,5 m aşağıda olduğundan görünür uzaklık 4 + 1,5 = 5,5 m'dir. Gerçek uzaklık 4,5 m'dir; B seçeneği kırılmayı yok saymaktır. A seçeneği oranı ters kurmaktan (3·3/4 = 2,25; 2,25 + 1,5) doğar. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata: Tam yansımayı her geçişte aramak
Tam yansıma yalnız **çok kırıcıdan az kırıcıya** geçişte olabilir. Havadan suya ya da havadan cama geçen ışın ne kadar eğik gelirse gelsin tam yansımaya uğramaz; her zaman kırılan bir ışın vardır. Ayrıca kırılmada frekansın değiştiğini düşünmek yanlıştır; rengi belirleyen frekans ortam değişince aynı kalır.
:::

**Sınav ipucu:** Kırılma sorusunda önce "ışık hangi ortamdan hangisine geçiyor?" sorusunu yanıtlayın. Normale yaklaşma-uzaklaşma, hızlanma-yavaşlama ve tam yansıma ihtimali bu tek bilgiyle belirlenir.

## 6. Prizmalar ve Renk Ayrışması

### Prizmada kırılma

Üçgen prizmaya giren ışık iki yüzeyde kırılır ve tabana doğru sapar. Beyaz ışık bir prizmadan geçirildiğinde **renklere ayrılır**; çünkü camın kırılma indisi ışığın rengine (frekansına) göre farklıdır. Bu olaya renk ayrışması (dispersiyon) denir.

- **Mor** ışık en çok, **kırmızı** ışık en az kırılır.
- Camda mor ışığın hızı en küçük, kırmızınınki en büyüktür.
- Boşlukta bütün renkler aynı hızla yayılır; ayrışma yalnız maddesel ortamda olur.
- Renk sırası (az kırılandan çok kırılana): kırmızı, turuncu, sarı, yeşil, mavi, mor.

### Tam yansıtıcı prizmalar

Kesiti ikizkenar dik üçgen olan cam prizmaya bir yüzeyden dik giren ışın, hipotenüs yüzeyine 45°'lik açıyla gelir. Cam-hava sınır açısı yaklaşık 42° olduğundan ışın tam yansımaya uğrar ve 90° ya da 180° döndürülür. Periskop ve dürbünlerde aynalar yerine bu prizmalar kullanılır, çünkü tam yansımada ışık kaybı yok denecek kadar azdır.

:::ornek Örnek 9 — Renklerin camdaki davranışı
Kırmızı, yeşil ve mor ışınlar havadan cama aynı gelme açısıyla giriyor. Bu ışınların camdaki kırılma açıları θ_K, θ_Y, θ_M arasındaki ilişki aşağıdakilerden hangisidir?

A) θ_K > θ_Y > θ_M
B) θ_M > θ_Y > θ_K
C) θ_K = θ_Y = θ_M
D) θ_Y > θ_K > θ_M
E) θ_K = θ_M > θ_Y
---
Camın kırılma indisi mor ışık için en büyük, kırmızı ışık için en küçüktür. İndisi büyük olan ışın normale daha çok yaklaşır, yani kırılma açısı daha küçük olur. Bu nedenle θ_K > θ_Y > θ_M'dir. B seçeneği "en çok kırılan ışının kırılma açısı en büyüktür" yanılgısıdır; en çok kırılmak, normale en çok yaklaşmak demektir. **Doğru cevap: A.**
:::

**Sınav ipucu:** "En çok kırılan" ifadesini "en çok sapan, normale en çok yaklaşan, camda en yavaş olan" diye okuyun. Mor ışık her üç ölçütte de uç değerdedir.

## 7. Mercekler

### Mercek türleri

Mercekler, ışığı kırarak görüntü oluşturan saydam cisimlerdir.

- **İnce kenarlı (dış bükey, yakınsak) mercek:** Havada paralel ışınları gerçek odakta toplar.
- **Kalın kenarlı (iç bükey, ıraksak) mercek:** Paralel ışınları dağıtır; kırılan ışınların uzantıları sanal odakta kesişir.

Özel ışınlar: asal eksene paralel gelen ışın odaktan geçer (kalın kenarlıda uzantısı odaktan geçer); odaktan gelen ışın paralel çıkar; merceğin merkezine (optik merkez) gelen ışın kırılmadan geçer.

### İnce kenarlı mercekte cisim-görüntü ilişkisi

| Cismin yeri | Görüntü | Kullanım |
|---|---|---|
| 2F'nin dışında | F–2F arası, ters, küçük, gerçek | Fotoğraf makinesi, göz |
| 2F'de | 2F'de, ters, eşit, gerçek | Fotokopi (1:1) |
| F ile 2F arası | 2F dışında, ters, büyük, gerçek | Projeksiyon makinesi |
| F'de | Oluşmaz | Işık demeti oluşturma |
| F içinde | Cisimle aynı tarafta, düz, büyük, sanal | Büyüteç |

Kalın kenarlı mercek, tümsek ayna gibi, her durumda sanal, düz ve küçük görüntü verir.

### Yakınsaklık ve ortam etkisi

Bir merceğin yakınsaklığı odak uzaklığının (metre cinsinden) tersidir: **D = 1/f**, birimi diyoptridir. İnce kenarlı merceklerde D pozitif, kalın kenarlılarda negatif alınır. Merceğin kırıcılığı, mercek ile ortamın kırılma indisleri arasındaki farka bağlıdır: fark azalırsa odak uzaklığı artar; indisler eşitse mercek ışığı kırmaz; ortamın indisi büyükse mercek ters davranır.

### Göz ve göz kusurları

Göz merceği ince kenarlı bir mercek gibi çalışır ve görüntüyü retinaya ters, küçük ve gerçek olarak düşürür; beyin görüntüyü düz algılar.

- **Miyopi:** Uzaktaki cisimlerin görüntüsü retinanın **önünde** oluşur; **kalın kenarlı** mercekle düzeltilir.
- **Hipermetropi:** Yakındaki cisimlerin görüntüsü retinanın **arkasında** oluşur; **ince kenarlı** mercekle düzeltilir.
- **Presbiyopi (yaşlılık):** Göz merceğinin esnekliği azalır; yakını görmek için ince kenarlı mercek kullanılır.

:::ornek Örnek 10 — Mercek denklemiyle büyüteç
Odak uzaklığı 12 cm olan ince kenarlı bir mercek büyüteç olarak kullanılıyor. Mercekten 8 cm uzağa konan bir yazının görüntüsü için aşağıdakilerden hangisi doğrudur?

A) Mercekten 24 cm uzakta, yazıyla aynı tarafta, düz, 3 kat büyük ve sanal
B) Mercekten 24 cm uzakta, öbür tarafta, ters, 3 kat büyük ve gerçek
C) Mercekten 4,8 cm uzakta, düz, küçük ve sanal
D) Mercekten 12 cm uzakta, ters ve eşit boyda
E) Görüntü oluşmaz.
---
Cisim odak içinde olduğundan görüntü sanal, düz ve büyüktür. Mercek denklemi 1/f = 1/d_c + 1/d_g ile 1/12 = 1/8 + 1/d_g, 1/d_g = 2/24 − 3/24 = −1/24, d_g = −24 cm bulunur; eksi işaret görüntünün cisimle aynı tarafta ve sanal olduğunu gösterir. Büyütme 24/8 = 3'tür. **Doğru cevap: A.**
:::

:::ornek Örnek 11 — Göz kusuru yorumu (öncüllü)
Bir öğrencinin gözlük camları, güneş ışığını bir kâğıt üzerinde küçük bir noktada toplayabiliyor. Bu öğrenciyle ilgili;

I. Gözlük camları ince kenarlı mercektir.
II. Öğrenci hipermetrop olabilir.
III. Öğrenci düzeltilmemiş gözle uzaktaki cisimleri net göremez.

yargılarından hangileri kesinlikle doğrudur?

A) Yalnız I
B) Yalnız III
C) I ve II
D) I ve III
E) II ve III
---
Paralel güneş ışınlarını bir noktada toplayan mercek yakınsak, yani ince kenarlıdır (I kesin doğru). İnce kenarlı gözlük hipermetropi ve presbiyopide kullanılır; II "olabilir" dediği için doğrudur. Uzağı net görememek miyopinin belirtisidir ve kalın kenarlı mercekle düzeltilir; III yanlıştır. **Doğru cevap: C.**
:::

**Sınav ipucu:** Mercek sorularında ince kenarlı merceği çukur aynayla, kalın kenarlı merceği tümsek aynayla eşleştirin; görüntü tabloları neredeyse aynıdır. Fark: mercekte gerçek görüntü merceğin öbür tarafında, aynada ise aynanın önünde oluşur.

## 8. Renk

### Işık renklerinin toplanması

Işığın ana renkleri **kırmızı, yeşil ve mavidir**. Bu ışıklar eşit şiddette toplanınca beyaz ışık oluşur.

| Toplanan ışıklar | Sonuç |
|---|---|
| Kırmızı + yeşil | Sarı |
| Yeşil + mavi | Camgöbeği (cyan) |
| Kırmızı + mavi | Magenta (eflatun) |
| Kırmızı + yeşil + mavi | Beyaz |

Toplandığında beyazı veren renk çiftlerine **tamamlayıcı renkler** denir: sarı-mavi, camgöbeği-kırmızı, magenta-yeşil. Televizyon ve telefon ekranları her pikselde bu üç ana rengi farklı şiddetlerde karıştırarak bütün renkleri oluşturur.

### Cisimlerin rengi

Bir cisim, üzerine düşen ışıktan **yansıttığı** renklerde görünür; diğerlerini soğurur.

- Beyaz cisim bütün renkleri yansıtır; üzerine hangi renk düşerse o renkte görünür.
- Siyah cisim bütün renkleri soğurur.
- Kırmızı bir cisim yalnız kırmızıyı yansıtır; üzerine kırmızı içermeyen ışık düşerse siyah görünür.
- Sarı bir cisim (beyaz ışıkta) kırmızı ve yeşili yansıtır; kırmızı ışıkta kırmızı, yeşil ışıkta yeşil görünür.

### Filtreler

Renkli filtre yalnız kendi rengini oluşturan ışıkları **geçirir**, diğerlerini soğurur. Art arda konan filtrelerden yalnız **ortak** renk geçer; ortak renk yoksa hiç ışık çıkmaz.

:::ornek Örnek 12 — Filtre ve cisim rengi
Beyaz ışık magenta (kırmızı ve maviyi geçiren) bir filtreden geçirilerek beyaz ışık altında sarı görünen bir topa düşürülüyor. Top hangi renkte görünür?

A) Sarı
B) Kırmızı
C) Mavi
D) Magenta
E) Siyah
---
Magenta filtreden kırmızı ve mavi ışık çıkar. Sarı top beyaz ışıkta kırmızı ve yeşili yansıtır, maviyi soğurur. Topa gelen kırmızı yansır, mavi soğurulur; top kırmızı görünür. A seçeneği cismin rengini aydınlatan ışıktan bağımsız sanmaktır. Topa yeşil hiç ulaşmadığı için yeşil bileşen de görünmez. **Doğru cevap: B.**
:::

:::ornek Örnek 13 — Ekran pikseli
Bir ekran pikselinde yalnız kırmızı ve yeşil alt pikseller eşit şiddette yanıyor. Bu piksele çok yakından değil, normal okuma uzaklığından bakan kişi pikseli hangi renkte görür?

A) Kırmızı
B) Yeşil
C) Sarı
D) Kahverengi
E) Beyaz
---
Alt pikseller çok küçük olduğundan göz onları ayrı ayrı ayırt edemez ve ışıklar gözde toplanır. Kırmızı ile yeşil ışığın toplamı sarıdır. D seçeneği boya karışımı sezgisinden doğar; ekranlar ışık topladığı için boyadaki çıkarma kurallarıyla açıklanmaz. Beyaz görmek için mavi alt pikselin de yanması gerekirdi. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata: Işık karışımını boya karışımıyla karıştırmak
Sarı boya ile mavi boya karıştırılınca yeşil elde edilir; çünkü her boya bazı renkleri soğurur ve geriye ikisinin de yansıttığı yeşil kalır. Sarı ışık ile mavi ışık toplanınca ise beyaz elde edilir. Sorunun "ışık" mı "boya/pigment" mi sorduğuna dikkat edin. TYT sorularında genellikle ışık renkleri ve filtreler sorulur.
:::

**Sınav ipucu:** Renk sorularını "gelen ışıkta hangi ana renkler var, cisim bunlardan hangilerini yansıtır?" sorusuyla çözün. Her rengi ana renk bileşenlerine ayırmak (sarı = K + Y gibi) hataları sıfıra indirir.

## 9. Özet Tablo

| Konu | Kural | Kritik nokta |
|---|---|---|
| Aydınlanma | E = I·cos α / d² | Uzaklığın karesi |
| Gölge | Benzer üçgenler | Noktasal kaynakta yarı gölge yok |
| Düz ayna | Simetri, gelme = yansıma | Ayna α → ışın 2α |
| Çukur ayna | f = r/2, özel ışınlar | F içinde sanal-büyük |
| Tümsek ayna | Hep sanal, düz, küçük | Geniş görüş alanı |
| Kırılma | n = c/v, n₁sin θ₁ = n₂sin θ₂ | Frekans değişmez |
| Tam yansıma | Çok → az kırıcı, θ > sınır açısı | Fiber optik |
| Görünür derinlik | h' = h·n_göz/n_cisim | Havadan suya: yakın |
| Prizma | Mor en çok kırılır | Camda kırmızı en hızlı |
| Mercek | D = 1/f | Miyop: kalın, hipermetrop: ince |
| Renk | K + Y + M = beyaz | Filtrede ortak renk geçer |

:::akilda Akılda kalsın
Açıları **normalden** ölçün. Çukur ayna ile ince kenarlı mercek "toplar", tümsek ayna ile kalın kenarlı mercek "dağıtır"; dağıtanlar her zaman sanal, düz ve küçük görüntü verir. Kırılmada frekans sabittir; hız ve dalga boyu değişir. Tam yansıma yalnız çok kırıcıdan az kırıcıya geçişte olur. Renk sorularında her rengi kırmızı, yeşil, mavi bileşenlerine ayırın.
:::

**Sınav ipucu:** Bu tabloyu tekrar ederken her satır için kafanızda bir çizim canlandırın; optik soruları çizim yapabilen öğrenci için en hızlı çözülen fizik sorularıdır.

## 10. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Kareli düzlemde ayna ve mercek çizimi:** Özel ışınlarla görüntünün yerini ve boyunu bulma.
2. **Görüntü özellikleri:** Ters/düz, büyük/küçük, gerçek/sanal sınıflaması; öncüllü sorular.
3. **Düz ayna geometrisi:** Ayna döndürme, kesişen aynalar, görüş alanı, hız soruları.
4. **Gölge:** Gölge yarıçapı ve alanı, kaynak türüne göre tam ve yarı gölge.
5. **Kırılma yorumu:** Normale yaklaşma, hız ve dalga boyu değişimi, tam yansıma koşulları.
6. **Görünür derinlik ve görünür konum:** Havuz, akvaryum, balık-kuş soruları.
7. **Renk ve filtre:** Işık toplama, cisim rengi, art arda filtreler.
8. **Günlük hayat ve teknoloji:** Fiber optik, periskop, göz kusurları, projeksiyon, fotoğraf makinesi.

### Zaman kazandıran stratejiler

- **Tabloyu ezberleyin:** Çukur ayna ve ince kenarlı mercek tabloları çoğu soruyu çizimsiz çözdürür.
- **İşaret kontrolü:** Sanal görüntü perdeye düşmez; perdeye düşen görüntü her zaman terstir.
- **Ortam yönü:** Kırılmada ilk iş geçiş yönünü belirlemek; tam yansıma seçeneğini buna göre eleyin.
- **Renk bileşenleri:** Sarı = K + Y, camgöbeği = Y + M, magenta = K + M yazıp kesiştirin.

### Çalışma önerisi

- Kareli kâğıtta her ayna ve mercek türü için beş farklı cisim konumunu çizin.
- Renk tablosunu kartlara yazıp tamamlayıcı çiftleri ezberleyin.
- Optiği dalgalar konusuyla birlikte tekrar edin; ışığın dalga modeli, kırılmada frekansın korunması gibi kavramları ortak kullanır.

**Sınav ipucu:** TYT'de optik sorusu genellikle tek ama çizim gerektiren bir sorudur; çizimi temiz ve ölçekli yaparsanız seçeneklerin çoğu kendiliğinden elenir.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Fizik Dersi Öğretim Programı'nın 10. sınıf Optik ünitesi (aydınlanma, gölge, yansıma, düz ve küresel aynalar, kırılma, mercekler, prizmalar, renk) ile ÖSYM YKS Temel Yeterlilik Testi Fen Bilimleri kapsamı esas alınarak, yerleşik fizik bilgisi doğrultusunda özgün olarak hazırlanmıştır. Ayna ve mercek denklemleri ile Snell yasasının sayısal kullanımı, programın farklı sürümlerinde farklı ayrıntı düzeyinde yer aldığından burada tamamlayıcı araç olarak verilmiştir. Türkiye Yüzyılı Maarif Modeli ile sınıf düzeyleri ve kazanım ifadeleri yenilendiğinden ÖSYM'nin güncel kılavuzu izlenmelidir. Sınır açısı değerleri yaklaşık değerlerdir. Örnek soruların tamamı özgündür ve sonuçlar ayrı bir hesapla kontrol edilmiştir.
:::
