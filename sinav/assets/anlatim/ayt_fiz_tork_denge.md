:::bilgi Bu konuda neler öğreneceksiniz?
- Torkun (kuvvet momentinin) tanımı, kuvvet kolu kavramı ve torkun yönünün sağ el kuralıyla bulunması
- Net tork, kuvvet çifti ve torkun eksen seçimine bağlılığı
- Öteleme ve dönme dengesinin şartları; menteşe, ip, destek ve merdiven problemleri
- Üç kuvvet dengesi, kuvvet üçgeni ve Lami teoremi
- Kütle merkezi ve ağırlık merkezi; bileşik ve parçası çıkarılmış cisimler
- Denge türleri, devrilme ve destekten kalkma sınırı
- Kaldıraç, makara, palanga, eğik düzlem, çıkrık, vida, dişli ve kasnaklar; iş prensibi ve verim
:::

Newton'un hareket yasaları bir cismin **ötelenmesini** açıklar; fakat gerçek cisimler noktasal değildir ve aynı büyüklükteki bir kuvvet, uygulandığı yere göre cismi farklı biçimde döndürebilir. Kapıyı menteşeye yakın bir yerden itmenin neden zor olduğu, uzun kollu bir anahtarın paslı somunu neden kolayca gevşettiği ya da bir vincin neden devrilmediği **tork** kavramıyla açıklanır. AYT Fizikte bu konu her yıl en az bir soruyla temsil edilir; sorular çoğunlukla bir çubuk, ip ve destekten oluşan düzeneğin şekliyle verilir ve öğrenciden doğru eksen seçimiyle iki satırlık bir denklem kurması beklenir. Basit makineler ise iş-enerji ilkesinin uygulama alanıdır ve "kuvvetten kazanılan yoldan kaybedilir" düşüncesi etrafında sorulur.

## 1. Tork (Kuvvet Momenti)

### Tanım

Bir kuvvetin, bir cismi belirli bir eksen etrafında döndürme etkisine **tork** denir. Büyüklüğü

τ = r · F · sin θ

bağıntısıyla hesaplanır. Burada r dönme ekseninden kuvvetin uygulama noktasına çizilen konum vektörünün uzunluğu, F kuvvetin büyüklüğü, θ ise r ile F arasındaki açıdır. Torkun SI birimi **N·m**'dir.

Bağıntı iki farklı biçimde yorumlanabilir:

- **Kuvvet kolu yorumu:** d = r · sin θ, eksenin kuvvetin doğrultusuna olan dik uzaklığıdır; τ = F · d.
- **Dik bileşen yorumu:** F · sin θ, kuvvetin r'ye dik bileşenidir; τ = r · (F · sin θ).

İki yorum aynı sonucu verir; soruda şekil hangisine uygunsa o seçilir. Kuvvetin r boyunca olan bileşeni (F · cos θ) eksenden geçtiği için hiçbir döndürme etkisi yapmaz.

### Torkun vektörel niteliği

Tork, τ = r × F vektörel çarpımıyla tanımlanan **vektörel** bir büyüklüktür. Yönü sağ el kuralıyla bulunur: sağ elin dört parmağı r yönünden F yönüne doğru kıvrıldığında başparmak torkun yönünü gösterir. Kâğıt düzleminde çözülen problemlerde tork vektörü sayfa düzlemine diktir; bu nedenle pratikte "saat yönünde" ve "saat yönünün tersine" ifadeleri kullanılır ve biri pozitif, diğeri negatif kabul edilir.

### Torku sıfır olan durumlar

- Kuvvetin doğrultusu dönme ekseninden geçiyorsa (θ = 0° ya da 180°) kuvvet kolu sıfırdır.
- Kuvvet dönme ekseninin tam üzerine uygulanıyorsa r = 0'dır.
- Kuvvet dönme eksenine paralelse (üç boyutlu durumlarda) o eksen etrafında döndürme yapmaz.

:::ornek Örnek 1 — Açılı kuvvetin torku
Bir ucu sabit eksene bağlı 0,4 m uzunluğundaki bir kolun serbest ucuna, kolla 53° açı yapan 50 N'luk bir kuvvet uygulanıyor. Kuvvetin eksene göre torku kaç N·m'dir? (sin 53° = 0,8)

A) 12
B) 20
C) 16
D) 10
E) 25
---
τ = r · F · sin θ = 0,4 · 50 · 0,8 = 16 N·m.

A seçeneği sin 53° yerine cos 53° = 0,6 kullanmaktan doğar; kosinüs bileşeni kol boyuncadır ve eksenden geçer. B seçeneği açıyı tamamen yok sayıp r · F almaktır; bu yalnız kuvvet kola dik olsaydı doğru olurdu. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata: açıyı yanlış yerden okumak
Formüldeki θ, r ile F arasındaki açıdır; kuvvetin yatayla ya da düşeyle yaptığı açı değildir. Şekilde çubuk eğik, kuvvet düşey verilmişse önce çubuk ile kuvvet arasındaki açıyı bulun. En güvenli yol, kuvvet kolunu (eksenin kuvvet doğrultusuna dik uzaklığı) doğrudan çizmektir.
:::

**Sınav ipucu:** Soruda "dik" kelimesi yoksa sinüs çarpanı vardır. Kuvvet kolunu şekil üzerinde çizmek, hangi trigonometrik oranın kullanılacağını tartışmasız hâle getirir.

## 2. Net Tork ve Kuvvet Çifti

### Net tork

Bir cisme birden fazla kuvvet etki ediyorsa **aynı eksene göre** hesaplanan torkların cebirsel toplamı net torku verir:

Στ = τ₁ + τ₂ + … (saat yönü ve tersi zıt işaretli).

Net tork sıfır değilse cisim açısal ivme kazanır, yani dönme hızı değişir. Net tork sıfırsa cisim ya dönmez ya da sabit açısal hızla dönmeye devam eder.

:::ornek Örnek 2 — Diske etki eden kuvvetler
Merkezinden geçen sabit eksen etrafında dönebilen 0,5 m yarıçaplı bir diske şu kuvvetler etki ediyor: kenara teğet, saat yönünde döndüren 30 N; kenara teğet, saat yönünün tersine döndüren 10 N; kenardan merkeze doğru yönelen 40 N. Net torkun büyüklüğü kaç N·m'dir?

A) 10
B) 30
C) 40
D) 20
E) 5
---
Merkeze yönelen 40 N'luk kuvvetin doğrultusu eksenden geçer; torku sıfırdır. Teğet kuvvetlerin kolu yarıçaptır: (30 − 10) · 0,5 = 10 N·m, saat yönünde.

C seçeneği radyal kuvvetin de tork ürettiğini sanmaktan doğar. Büyük kuvvetin her zaman büyük tork ürettiği düşüncesi bu soruda yanıltıcıdır. **Doğru cevap: A.**
:::

### Kuvvet çifti

Büyüklükleri eşit, doğrultuları paralel ve yönleri zıt iki kuvvete **kuvvet çifti** denir. Kuvvet çiftinde net kuvvet sıfırdır, dolayısıyla cismin kütle merkezi ötelenmez; ancak net tork sıfır değildir ve cisim döner. Kuvvet çiftinin torku F · d'dir (d, iki kuvvetin doğrultuları arasındaki dik uzaklık) ve **hangi eksene göre hesaplanırsa hesaplansın aynıdır**. Direksiyon çevirmek, musluk açmak kuvvet çiftine örnektir.

:::ornek Örnek 3 — Kuvvet çifti
Bir direksiyona, doğrultuları arasındaki dik uzaklık 0,6 m olan, büyüklükleri 15'er N, yönleri zıt iki paralel kuvvet uygulanıyor. Bu durumla ilgili;

I. Direksiyona etki eden net kuvvet sıfırdır.
II. Net tork 9 N·m'dir.
III. Net tork, seçilen eksene bağlı olarak değişir.

yargılarından hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve III
D) I ve II
E) I, II ve III
---
Kuvvetler eşit ve zıt olduğundan net kuvvet sıfırdır. Kuvvet çiftinin torku F · d = 15 · 0,6 = 9 N·m'dir. Kuvvet çiftinin torku eksenden bağımsızdır; III yanlıştır.

E seçeneğini işaretleyen öğrenci, tek bir kuvvetin torkunun eksene bağlı olduğu bilgisini kuvvet çiftine taşımıştır. **Doğru cevap: D.**
:::

**Sınav ipucu:** Net kuvveti sıfır olduğu hâlde dönen bir cisim görürseniz kuvvet çifti vardır. Öncüllü sorularda "net kuvvet sıfır ise net tork da sıfırdır" yargısı neredeyse her zaman yanlıştır.

## 3. Denge ve Denge Şartları

### İki şart

Katı bir cismin **dengede** olması için hem öteleme hem dönme ivmesinin sıfır olması gerekir:

1. **Öteleme dengesi:** ΣF = 0 (ΣFₓ = 0 ve ΣF_y = 0).
2. **Dönme dengesi:** Herhangi bir noktaya göre Στ = 0.

Net kuvvet sıfır olduğunda, bir noktaya göre net tork sıfırsa **her** noktaya göre net tork sıfırdır. Bu özellik çözümde büyük kolaylık sağlar: eksen istediğimiz yerde seçilebilir.

### Eksen seçme stratejisi

Bilinmeyen kuvvetlerin uygulandığı noktalar eksen seçilirse o kuvvetlerin torku sıfır olur ve denklemden düşer. Menteşeli çubukta menteşe, iki destekli kalasta desteklerden biri, merdivende yerle temas noktası en iyi eksenlerdir. Tork denklemiyle bir bilinmeyen bulunur, kalanı ΣF = 0 ile hesaplanır.

### Homojen cismin ağırlığı

Homojen bir çubuğun ağırlığı, çubuğun **orta noktasından** etki eder. Homojen olmayan cisimlerde ağırlık, kütle merkezinden etki eder (bkz. Bölüm 5).

:::ornek Örnek 4 — Menteşeli çubuk
Uzunluğu 3 m ve ağırlığı 60 N olan homojen bir çubuk, sol ucundan duvara menteşelenmiş ve sağ ucundan düşey bir iple yatay tutulmaktadır. Menteşeden 2 m uzaklığa 90 N ağırlığında bir cisim asılmıştır. İpteki gerilme kaç N'dir?

A) 150
B) 60
C) 120
D) 75
E) 90
---
Menteşeye göre tork yazılır; menteşenin uyguladığı kuvvet denklemden düşer:

T · 3 = 60 · 1,5 + 90 · 2 = 90 + 180 = 270 → T = 90 N.

Düşey dengeden menteşe kuvveti 150 − 90 = 60 N olur. A seçeneği toplam ağırlığı ipe yüklemektir; menteşe de yükün bir bölümünü taşır. B seçeneği menteşe kuvvetidir. **Doğru cevap: E.**
:::

:::ornek Örnek 5 — Destekten kalkma sınırı
Ağırlığı 200 N ve boyu 8 m olan homojen bir kalas, sol ucundan 2 m ve 6 m uzaklıktaki iki destek üzerinde yatay durmaktadır. Kalasın sol ucuna oturacak bir çocuğun ağırlığı en fazla kaç N olabilir ki kalas sağdaki destekten kalkmasın?

A) 100
B) 200
C) 400
D) 300
E) 600
---
Kalas sağ destekten kalkmak üzereyken sağ desteğin tepkisi sıfırdır; sistem sol destek (2 m) etrafında dönmeye başlar. Sol desteğe göre tork:

W · 2 = 200 · (4 − 2) → W = 200 N.

C seçeneği kalasın ağırlık kolunu 4 m almaktan doğar; kol, ağırlık merkezinin desteğe uzaklığı olan 2 m'dir. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata: kalkan desteği eksen seçmek
Destekten kalkma sorularında eksen, cismin etrafında döneceği **diğer** destektir. Kalkan desteğin tepkisi zaten sıfırdır; onu eksen seçmek, bilinmeyeni sıfır olan kuvveti denklemden atıp asıl dönme noktasını gözden kaçırmak demektir.
:::

### Merdiven problemleri

Duvara dayalı merdivende dört kuvvet bulunur: ağırlık, duvarın tepkisi (sürtünmesiz duvarda yatay), yerin tepkisi (düşey) ve yerdeki sürtünme (yatay). Yerle temas noktası eksen seçilirse iki bilinmeyen birden düşer.

:::ornek Örnek 6 — Merdivende en küçük sürtünme katsayısı
Ağırlığı W olan homojen bir merdiven, sürtünmesiz düşey bir duvara dayanmıştır. Merdivenin üst ucu yerden 8 m yükseklikte, alt ucu duvardan 6 m uzaklıktadır. Merdivenin kaymaması için yer ile merdiven arasındaki statik sürtünme katsayısı en az kaç olmalıdır?

A) 3/4
B) 3/8
C) 1/2
D) 4/3
E) 3/5
---
Alt uca göre tork: N_duvar · 8 = W · 3 (ağırlığın yatay kolu 6/2 = 3 m) → N_duvar = 3W/8.

Yatay denge: sürtünme = N_duvar = 3W/8. Düşey denge: N_yer = W. μ ≥ (3W/8)/W = 3/8.

A seçeneği ağırlığın kolunu merdivenin tüm yatay izdüşümü (6 m) almaktır. **Doğru cevap: B.**
:::

**Sınav ipucu:** Önce eksen, sonra tork, en son kuvvet dengesi. Şekilde üç ya da dört bilinmeyen kuvvet varsa, en çok bilinmeyenin kesiştiği noktayı eksen seçin; çoğu soru tek satırlık bir tork denklemine iner.

## 4. Üç Kuvvet Dengesi ve Lami Teoremi

Aynı düzlemde, birbirine paralel olmayan üç kuvvetin etkisinde dengede kalan bir cisimde:

- Üç kuvvetin doğrultuları **tek bir noktada** kesişir (aksi hâlde kesişme noktasına göre üçüncü kuvvet tork üretirdi).
- Kuvvetler uç uca eklendiğinde **kapalı bir üçgen** oluştururlar.
- **Lami teoremi:** Her kuvvetin büyüklüğü, diğer iki kuvvet arasındaki açının sinüsüyle orantılıdır:

F₁ / sin α₁ = F₂ / sin α₂ = F₃ / sin α₃.

Burada α₁, F₂ ile F₃ arasındaki açıdır. Lami teoremi, özellikle iki iple asılı cisim sorularında bileşenlere ayırmadan hızlı sonuç verir. Bileşen yöntemi (yatay ve düşey dengeyi ayrı ayrı yazmak) her zaman güvenli bir alternatiftir.

:::ornek Örnek 7 — Yatay ip ve eğik ip
Ağırlığı 120 N olan bir cisim, biri yatay, diğeri düşeyle 37° açı yapan iki iple dengede tutulmaktadır. Yatay ipteki gerilme kaç N'dir? (sin 37° = 0,6; cos 37° = 0,8)

A) 160
B) 150
C) 72
D) 90
E) 120
---
Eğik ipin düşey bileşeni ağırlığı taşır: T · cos 37° = 120 → T = 150 N. Yatay denge: T_yatay = T · sin 37° = 150 · 0,6 = 90 N.

B seçeneği eğik ipteki gerilmedir. A seçeneği sinüs ve kosinüsü yer değiştirerek bulunur. Kuvvet üçgeni 3-4-5 dik üçgenidir: 90, 120, 150. **Doğru cevap: D.**
:::

**Sınav ipucu:** İplerin birbirine dik olduğu durumlarda kuvvet üçgeni dik üçgendir ve 37°-53° açıları 3-4-5 oranını verir; işlem yapmadan oranla sonuca gidin. İpler yataya yaklaştıkça gerilme büyür; yatay ipe yakın gerilmenin ağırlıktan büyük çıkması hata değildir.

## 5. Kütle Merkezi ve Ağırlık Merkezi

### Tanımlar

**Kütle merkezi**, bir cismin ya da cisimler sisteminin tüm kütlesinin toplandığı kabul edilebilecek noktadır. Noktasal kütlelerden oluşan sistemde:

x_KM = (m₁x₁ + m₂x₂ + …)/(m₁ + m₂ + …), y_KM = (m₁y₁ + m₂y₂ + …)/(m₁ + m₂ + …).

**Ağırlık merkezi**, ağırlık kuvvetinin etki ettiği kabul edilen noktadır. Çekim alanı düzgünse (yeryüzü yakınındaki küçük cisimler) iki nokta çakışır.

### Pratik kurallar

- Homojen ve simetrik cisimlerin kütle merkezi simetri merkezindedir: çubukta orta nokta, dikdörtgende köşegenlerin kesişimi, dairede merkez.
- Homojen üçgen levhanın kütle merkezi kenarortayların kesişim noktasıdır; her kenarortayı köşeden itibaren 2/3 oranında böler.
- Bileşik cisimlerde her parça kendi kütle merkezinde toplanmış noktasal kütle gibi işlem görür.
- Parçası çıkarılmış levhada tam levha pozitif, çıkarılan parça **negatif kütle** sayılır.
- Kütle merkezi cismin dışında olabilir: halka, L biçimli çubuk, bumerang.
- Dış kuvvetlerin toplamı sıfırsa kütle merkezinin hızı değişmez; durgun sistemde kütle merkezi yerinde kalır.

:::ornek Örnek 8 — Düzlemde kütle merkezi
Kütlesi 1 kg olan cisim (0, 0), 2 kg olan cisim (3, 0), 3 kg olan cisim (0, 4) noktasındadır. Sistemin kütle merkezinin koordinatları nedir?

A) (1, 3)
B) (1,5; 2)
C) (2, 1)
D) (1, 2)
E) (1, 4/3)
---
x = (1·0 + 2·3 + 3·0)/6 = 1; y = (1·0 + 2·0 + 3·4)/6 = 2.

C seçeneği koordinatların yerini değiştirir. E seçeneği koordinatların ağırlıksız ortalamasıdır; kütleler farklı olduğundan ağırlıklı ortalama alınmalıdır. **Doğru cevap: D.**
:::

:::ornek Örnek 9 — Delikli disk
Yarıçapı 2r olan homojen dairesel levhadan, merkezi levhanın merkezinden r uzaklıkta olan r yarıçaplı dairesel bir parça kesilip çıkarılıyor. Kalan levhanın kütle merkezi, büyük dairenin merkezinden ne kadar uzaktadır ve hangi taraftadır?

A) r/3; delik tarafında
B) r/4; deliğin karşı tarafında
C) r/2; deliğin karşı tarafında
D) r/3; deliğin karşı tarafında
E) r; deliğin karşı tarafında
---
Alanlar: büyük daire 4πr², delik πr² (oran 4 : 1). Büyük dairenin merkezi orijin, deliğin merkezi x = r alınırsa:

x = (4 · 0 − 1 · r)/(4 − 1) = −r/3.

Eksi işaret, kütle merkezinin deliğin karşı tarafına kaydığını gösterir. B seçeneği paydada toplam alanı (4) kullanmaktan doğar; çıkarma işleminde payda kalan kütledir. **Doğru cevap: D.**
:::

:::dikkat Sık yapılan hata: negatif kütlede paydayı unutmak
Parçası çıkarılmış levhada pay kadar payda da değişir: x = (M·x₁ − m·x₂)/(M − m). Paydaya M yazmak sonucu küçültür. Ayrıca sonucun işaretini yorumlayın: kütle merkezi her zaman delikten uzaklaşır.
:::

**Sınav ipucu:** Kütle merkezi sorularında şıkları elemek için önce yönü belirleyin: kütle merkezi ağır tarafa kayar, delikten uzaklaşır. Bu kontrol, işleme başlamadan iki üç seçeneği eler.

## 6. Denge Türleri, Asılı Cisimler ve Devrilme

### Asılı cisimler

Bir noktadan serbestçe asılan cisim, **asılma noktası ile kütle merkezi aynı düşey doğru üzerine gelecek** biçimde dengeye gelir. Bu ilke, düzensiz bir levhanın kütle merkezini deneysel olarak bulmakta kullanılır: levha iki farklı noktadan asılır, her seferinde askı ipinin uzantısı çizilir; çizgilerin kesişimi kütle merkezidir.

### Denge türleri

| Denge türü | Kütle merkezinin konumu | Küçük sapmadan sonra |
|---|---|---|
| Kararlı | Asılma (destek) noktasının altında | Eski konumuna döner |
| Kararsız | Asılma noktasının üstünde | Konumundan uzaklaşır |
| Nötr (kayıtsız) | Asılma noktasında | Yeni konumunda kalır |

Yerde duran cisimlerde kararlılık, taban alanının genişliği ve kütle merkezinin alçaklığıyla artar. Yarış arabalarının alçak, geniş tabanlı tasarlanması bu nedenledir.

### Devrilme

Destek yüzeyi üzerindeki cisim, kütle merkezinden geçen düşey doğru destek yüzeyinin **içinde** kaldığı sürece devrilmez. Düşey doğru yüzeyin kenarına ulaştığında cisim devrilme sınırındadır; bu anda destek tepkisi kenara toplanmıştır. Masa kenarından taşan cetvel, eğik düzlemde duran kutu ve yükle dönen vinç sorularının hepsi bu ilkeye dayanır.

**Sınav ipucu:** "En fazla", "devrilmeden", "kalkmadan" ifadeleri sınır durumunu çağırır: kalkacak desteğin tepkisini sıfır yazın ve tork denklemini dönme noktasına göre kurun.

## 7. Kaldıraçlar

Kaldıraç, bir destek noktası etrafında dönebilen sert bir çubuktur. Denge şartı tork eşitliğidir:

F · a = Y · b (a: kuvvet kolu, b: yük kolu).

Kuvvet kazancı Y/F = a/b'dir. Kuvvet kolu uzadıkça kuvvetten kazanılır; buna karşılık kuvvetin uygulandığı nokta yükten daha çok yol alır.

| Sınıf | Ortadaki eleman | Örnekler | Kazanç |
|---|---|---|---|
| 1. sınıf | Destek | Makas, tahterevalli, pense | Kollara göre değişir |
| 2. sınıf | Yük | El arabası, ceviz kıracağı, şişe açacağı | Her zaman kuvvetten |
| 3. sınıf | Kuvvet | Cımbız, maşa, olta, insan ön kolu | Kuvvetten kayıp, yoldan kazanç |

:::ornek Örnek 10 — El arabası
Bir el arabasında yükün kütle merkezi tekerleğin eksenine yatayda 0,4 m, el tutamakları ise 1,2 m uzaklıktadır. Kasadaki yükün ağırlığı 600 N olduğuna göre tutamaklara uygulanması gereken toplam düşey kuvvet kaç N'dir? (Arabanın kendi ağırlığı ihmal ediliyor.)

A) 1800
B) 300
C) 200
D) 400
E) 240
---
Destek tekerlek eksenidir; yük ortada olduğundan 2. sınıf kaldıraçtır. F · 1,2 = 600 · 0,4 → F = 200 N.

A seçeneği kolları ters kurmaktır; 2. sınıf kaldıraçta kuvvet kolu her zaman yük kolundan uzun olduğundan kuvvet yükten küçük çıkmalıdır. **Doğru cevap: C.**
:::

**Sınav ipucu:** Sınıflandırma sorularında "ortada ne var?" sorusunu sorun. İnsan vücudundaki kaldıraçlar (ön kol: 3. sınıf, parmak ucunda yükselme: 2. sınıf, baş-boyun: 1. sınıf) sık kullanılan bağlamlardır.

## 8. Makaralar ve Palangalar

### Sabit makara

Ekseni sabit olan makaradır. İdeal durumda F = Y; kuvvetten kazanç yoktur, yalnız kuvvetin yönü değişir. Bayrak direği bunun klasik örneğidir.

### Hareketli makara

Yükle birlikte hareket eden makaradır. Yükü iki ip parçası taşıdığından

F = (Y + P_makara)/2.

Yük h kadar yükselirken ipin serbest ucu 2h çekilir.

### Palanga

Sabit ve hareketli makaraların tek bir iple birleştirildiği düzenektir. Yükü taşıyan (hareketli makara grubuna bağlı) ip parçası sayısı n ise

F = (Y + hareketli makaraların ağırlığı)/n, ipin çekilme miktarı = n · h.

Sabit makaraların ağırlığı kuvveti etkilemez.

### Ayrı iplerle bağlı makaralar

Her hareketli makaranın kendi ipi varsa ve makaralar art arda bağlanmışsa her makara kuvveti yarıya indirir. n tane ağırlıksız makara için F = Y/2ⁿ'dir; makaralar ağırlıklıysa hesap yükten başlayarak adım adım yapılır.

:::ornek Örnek 11 — Ağırlıklı makaralar art arda
Ağırlığı 900 N olan bir yük, her biri 20 N ağırlığında iki hareketli makaranın art arda bağlandığı bir düzenekle tutulmaktadır. Yük alttaki makaraya asılıdır; alttaki makaranın ipinin bir ucu tavana, diğer ucu üstteki makaranın eksenine bağlıdır. Üstteki makaranın ipinin bir ucu tavana bağlı, diğer ucu ise kişi tarafından düşey yukarı çekilmektedir. Gereken kuvvet kaç N'dir?

A) 225
B) 460
C) 230
D) 240
E) 250
---
Alttaki makara: T₁ = (900 + 20)/2 = 460 N. Bu gerilme üstteki makaraya yük olarak biner: F = (460 + 20)/2 = 240 N.

A seçeneği makara ağırlıklarını ihmal etmektir (900/4). C seçeneği yalnız alttaki makaranın ağırlığını hesaba katmaktan doğar. **Doğru cevap: D.**
:::

**Sınav ipucu:** Makara sorularında önce hareketli makarayı "kesip" serbest cisim diyagramı çizin ve onu yukarı çeken ip parçalarını sayın. Gerilme bir ip boyunca her yerde aynıdır; farklı ipler farklı gerilme taşır.

## 9. Eğik Düzlem, Çıkrık, Vida, Dişliler ve Verim

### İş prensibi

Basit makineler **kuvvetten** kazandırabilir, **işten** asla kazandırmaz. Sürtünmesiz (ideal) bir makinede kuvvetin yaptığı iş, yükün kazandığı enerjiye eşittir:

F · (kuvvetin yolu) = Y · (yükün yolu).

Bu tek eşitlikten tüm basit makine bağıntıları türetilir.

### Eğik düzlem

Uzunluğu L, yüksekliği h olan sürtünmesiz eğik düzlemde düzleme paralel kuvvetle: F · L = G · h, yani F = G · sin α. Eğim azaldıkça kuvvet azalır, yol uzar. Sürtünmeli düzlemde sabit hızla yukarı çekerken F = G · sin α + μ · G · cos α olur.

### Çıkrık

Kol yarıçapı R, silindir yarıçapı r olan çıkrıkta kol ile silindir aynı açıyla döner: F · R = G · r. Kuyu çıkrığı, kapı kolu, tornavida ve direksiyon birer çıkrıktır.

### Vida

Vida, bir silindirin etrafına sarılmış eğik düzlemdir. Kol bir tur döndüğünde kuvvet 2πR yol alır, yük bir vida adımı (a) kadar ilerler: F · 2πR = G · a.

### Dişliler ve kasnaklar

- Birbirine geçmiş dişlilerde temas noktasından birim zamanda geçen diş sayısı eşittir: n₁ · d₁ = n₂ · d₂. Dişliler **zıt** yönde döner.
- Aynı mile bağlı dişliler (eş merkezli) aynı tur sayısıyla, aynı yönde döner.
- Kayışla bağlı kasnaklarda çizgisel hızlar eşittir: f₁ · r₁ = f₂ · r₂. Düz kayışta aynı, çapraz kayışta zıt yönde dönerler.

:::ornek Örnek 12 — Dişli sistemi
A dişlisi (10 diş) B dişlisine (30 diş) geçmiştir. B ile aynı mile bağlı C dişlisi (10 diş) ise D dişlisine (40 diş) geçmiştir. A saat yönünde 12 tur döndüğünde D dişlisi kaç tur ve hangi yönde döner?

A) 1 tur, saat yönünde
B) 1 tur, saat yönünün tersine
C) 4 tur, saat yönünün tersine
D) 3 tur, saat yönünde
E) 4 tur, saat yönünde
---
A ile B: 12 · 10 = n_B · 30 → n_B = 4 tur, saat yönünün tersine. C, B ile aynı milde: 4 tur, saat yönünün tersine. C ile D: 4 · 10 = n_D · 40 → n_D = 1 tur; C'ye zıt yönde, yani saat yönünde.

C seçeneği aynı mile bağlı C'nin dönüşünü yanıt sanmaktır. B seçeneği her temas için yön değiştirirken mildeki ortak dönüşü de bir yön değişimi saymaktan doğar. **Doğru cevap: A.**
:::

### Verim

Gerçek makinelerde sürtünme ve makara ağırlığı nedeniyle harcanan işin bir kısmı yüke aktarılamaz:

Verim = (yükün kazandığı enerji / harcanan iş) · %100.

:::ornek Örnek 13 — Verimden kuvvete
Uzunluğu 6 m, yüksekliği 2 m olan bir eğik düzlemin verimi %75'tir. 900 N ağırlığındaki bir yükü bu düzlemde en alttan en üste çıkarmak için düzleme paralel uygulanması gereken kuvvet kaç N'dir?

A) 300
B) 225
C) 400
D) 450
E) 375
---
İdeal durumda F₀ · 6 = 900 · 2 → F₀ = 300 N. Verim %75 olduğundan harcanan iş, yükün kazandığı 1800 J'ün 1/0,75 katıdır: F · 6 = 1800/0,75 = 2400 → F = 400 N. Aradaki 100 N sürtünme kuvvetidir.

A seçeneği verimi hesaba katmayan ideal kuvvettir. B seçeneği verimle çarpmaktır; verim düşükse kuvvet artmalıdır. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata: "basit makine işi azaltır" yanılgısı
Öğrencilerin en yaygın kavram yanılgısı, basit makinelerin işi kolaylaştırdığı için işi de azalttığını düşünmektir. Basit makine yalnız kuvveti azaltır ya da yönünü değiştirir; yapılan iş ideal durumda aynı, gerçek durumda daha fazladır. Öncüllü sorularda "iş kazancı" ifadesi gördüğünüzde o yargı yanlıştır.
:::

**Sınav ipucu:** Bağıntıları ezberlemek yerine "kuvvet × kuvvetin yolu = yük × yükün yolu" eşitliğini kullanın. Birleşik makinelerde (çıkrık + makara, kaldıraç + palanga) kuvvet kazançları çarpılır; toplanmaz.

## 10. Özet Tablo

| Kavram | Bağıntı / Kural |
|---|---|
| Tork | τ = r · F · sin θ = F · d |
| Kuvvet çifti | τ = F · d, eksenden bağımsız, ΣF = 0 |
| Denge | ΣF = 0 ve Στ = 0 |
| Lami teoremi | F₁/sin α₁ = F₂/sin α₂ = F₃/sin α₃ |
| Kütle merkezi | x = Σmx/Σm; delik negatif kütle |
| Asılı cisim | Askı noktası ve KM aynı düşeyde |
| Kaldıraç | F · a = Y · b |
| Hareketli makara | F = (Y + P)/2 |
| Palanga (n ip) | F = (Y + P_h)/n; ip n · h çekilir |
| Eğik düzlem | F · L = G · h |
| Çıkrık | F · R = G · r |
| Vida | F · 2πR = G · a |
| Dişli | n₁d₁ = n₂d₂, zıt yön |
| Verim | alınan iş / verilen iş |

**Sınav ipucu:** Tablodaki her satır tek bir ilkeden doğar: dönme için tork dengesi, makineler için iş prensibi. Formül unutulduğunda bu iki ilkeden yeniden türetilebilir.

:::akilda Akılda kalsın
- Tork için dik uzaklık gerekir; eksenden geçen kuvvet döndürmez.
- Denge = net kuvvet sıfır + net tork sıfır; denge durgunluk değildir.
- Bilinmeyenin geçtiği noktayı eksen seç.
- Kalkma ve devrilme sınırında kalkan desteğin tepkisi sıfırdır.
- Kütle merkezi ağır tarafa kayar, delikten uzaklaşır.
- Basit makine işten kazandırmaz; kuvvetten kazanılan yoldan kaybedilir.
:::

## 11. Sınava Hazırlık: Soru Tipleri ve Stratejiler

AYT'de bu konudan gelen sorular birkaç tipte toplanır:

1. **Çubuk–ip–destek düzenekleri:** İp gerilmesi, destek tepkisi ya da gerilmeler oranı istenir. Strateji: bilinmeyen kuvvetlerden birinin geçtiği noktayı eksen seçip tek tork denklemi kurmak.
2. **Sınır durumları:** "En fazla kaç N asılabilir", "devrilmeden ne kadar ilerleyebilir". Strateji: kalkan desteğin tepkisini sıfır yazmak.
3. **Grafik yorumu:** Üzerinde yürüyen bir cisimle destek tepkisinin ya da ip gerilmesinin konuma veya zamana göre değişimi. Tepkiler konumla doğrusal değişir, toplamları sabit kalır; grafiğin eğimi yük ağırlığının çubuk boyuna oranıdır.
4. **Kütle merkezi:** Noktasal kütle, bileşik çubuk, kesilmiş levha, asılı cismin denge konumu.
5. **Basit makine işlemleri:** Palanga, çıkrık, eğik düzlem, verim; çoğu zaman iki makinenin birleşimi.
6. **Öncüllü kavram soruları:** Kuvvet çifti, denge türleri, iş prensibi, dişli yönleri.

Zaman kazanmak için birimleri ve oranları kullanın: kuvvet kazancı 4 ise yol kaybı da 4'tür; 37°-53° açıları 3-4-5 üçgenini verir. Sonucu her zaman fiziksel sağduyuyla kontrol edin: ip gerilmesi, ipin taşıdığı yükten büyük çıkabilir (eğik iplerde) ama hareketli makarada ideal kuvvet yükten büyük çıkamaz.

**Sınav ipucu:** Şekilli sorularda şekli kendi kâğıdınıza kabaca yeniden çizip kuvvetleri ve kolları işaretlemek, ilk bakışta karmaşık görünen soruyu iki dakikanın altına indirir.

:::dayanak Kaynak ve dayanak
MEB Ortaöğretim Fizik Dersi Öğretim Programı, 11. sınıf Kuvvet ve Hareket ünitesi (tork, denge ve denge şartları, kütle merkezi, basit makineler) ve ÖSYM YKS Alan Yeterlilik Testi (AYT) Fizik kapsamı. Konu listesi ve soru dağılımı ikincil eğitim kaynaklarıyla karşılaştırılmıştır; meb.gov.tr ve osym.gov.tr bu çalışma sırasında erişilemediğinden kazanım numarası verilmemiştir. Tüm örnekler bu metin için özgün olarak yazılmıştır.
:::
