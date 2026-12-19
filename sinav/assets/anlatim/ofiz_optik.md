:::bilgi Bu konuda neler öğreneceksiniz?
- Işığın doğasını, ortamdaki süratini ve Huygens ile Fermat ilkelerini
- Yansıma yasalarını, düzlem ve küresel aynalarda görüntü oluşumunu
- Snell yasasını, tam yansımayı, optik fiberi, görünür derinliği, prizmayı ve dispersiyonu
- İnce mercek denklemini, mercek yapıcı denklemini, optik gücü ve mercek sistemlerini
- Göz kusurlarını, büyüteç, mikroskop ve teleskobu
- Young deneyini, ince filmlerde girişimi ve Michelson interferometresini
- Tek yarık kırınımını, kırınım ağını ve Rayleigh ölçütünü
- Polarizasyonu, Malus ve Brewster yasalarını
- Optikte öğrencilerin tipik kavram yanılgılarını ve öğretim yaklaşımlarını
:::

Optik, ÖABT Fizik testinin en düzenli soru gelen alanlarından biridir. Sorular iki ana gövdeye ayrılır: ışığı ışın olarak ele alan **geometrik optik** (aynalar, mercekler, kırılma, optik aletler) ve ışığın dalga doğasını kullanan **fiziksel optik** (girişim, kırınım, polarizasyon). Geometrik optik, dalga boyu engel ve açıklıklara göre çok küçük olduğunda geçerli bir yaklaşımdır; açıklık boyutu dalga boyuna yaklaştığında kırınım ve girişim baskın hâle gelir. Bu anlatım Serway-Jewett, Halliday-Resnick-Walker, Young-Freedman ve Hecht'in optik bölümleri düzeyindedir. İşaret kuralında Serway kuralı kullanılacaktır: gerçek cisim için p > 0, gerçek görüntü için q > 0, yakınsak ayna ve mercek için f > 0.

## 1. Işığın Doğası, Huygens ve Fermat İlkeleri

Işık, elektrik ve manyetik alanların birbirine ve yayılma doğrultusuna dik titreştiği enine bir elektromanyetik dalgadır. Boşluktaki sürati c ≈ 3×10⁸ m/s'dir. Bir ortamdaki sürati v = c/n ile verilir; n kırılma indisidir ve saydam ortamlarda 1'den büyüktür.

**Ortam değişiminde ne korunur?** Işık bir ortamdan diğerine geçerken frekansı korunur, çünkü sınırdaki titreşimler iki tarafta aynı ritimle sürmek zorundadır. Sürat v = c/n, dalga boyu λ = λ₀/n olur. Işığın rengini algılamamızı belirleyen büyüklük frekanstır; bu yüzden kırmızı ışık suda da kırmızıdır.

**Huygens ilkesi:** Bir dalga cephesinin her noktası ikincil küresel dalgacıklar yayan bir kaynak gibi davranır; bir sonraki dalga cephesi bu dalgacıkların ortak teğet zarfıdır. Bu ilke yansıma, kırılma ve kırınımı açıklar. Kırılmada dalgacıkların yavaş ortamda daha az ilerlemesi cephenin bükülmesine yol açar.

**Fermat ilkesi:** Işık iki nokta arasında, giderken harcadığı sürenin durağan (çoğunlukla en küçük) olduğu yolu izler. Homojen ortamda bu yol doğrudur; yansıma yasası ve Snell yasası Fermat ilkesinden türetilebilir. Fermat ilkesi "en kısa yol" değil "en kısa süre" ilkesidir; kırılmada ışığın kırık bir yol izlemesi bu yüzdendir.

**Optik yol:** Bir ortamda geometrik yol uzunluğu L ise optik yol nL'dir. Girişim hesaplarında yol farkı yerine optik yol farkı kullanılır.

**Sınav ipucu:** "Işık sudan havaya geçerken hangisi değişmez?" türü sorularda cevap frekans ve renktir. Fermat ilkesini "en kısa yol" diye tanımlayan şık çeldiricidir.

## 2. Yansıma ve Düzlem Aynalar

Yansıma yasaları: (1) gelen ışın, yansıyan ışın ve yüzey normali aynı düzlemdedir; (2) gelme açısı yansıma açısına eşittir. Açılar daima normalden ölçülür. Pürüzsüz yüzeyde düzenli, pürüzlü yüzeyde dağınık yansıma olur; her iki durumda da yasalar her bir küçük yüzey parçası için geçerlidir.

**Düzlem aynada görüntü:** Görüntü sanal, düz, cisimle eşit boydadır ve aynaya cisimle aynı uzaklıktadır. Görüntüde ön-arka doğrultusu tersine döner; bu nedenle sağ el sol el gibi görünür.

Düzlem aynalarla ilgili sık sorulan sonuçlar:

- Ayna α kadar döndürülürse yansıyan ışın 2α döner.
- Bir kişinin kendisini baştan ayağa görmesi için gereken en kısa ayna, kişinin boyunun yarısıdır ve bu uzunluk aynaya uzaklıktan bağımsızdır.
- Aralarında α açısı bulunan iki ayna arasında, 360°/α çift tam sayıysa N = 360°/α − 1 görüntü oluşur.
- Kişi aynaya v süratiyle yaklaşırsa görüntüsüne göre bağıl sürati 2v olur.
- Dik açılı iki ayna (köşe yansıtıcı), gelen ışını geldiği doğrultuya paralel olarak geri gönderir; bisiklet reflektörleri bu ilkeye dayanır.

:::ornek Örnek 1 — Görüntü sayısı ve dönme
I. Aralarındaki açı 45° olan iki düzlem ayna arasındaki noktasal cismin 7 görüntüsü oluşur.
II. Düzlem ayna 20° döndürülürse sabit gelen ışının yansıyanı 40° döner.
III. Boyu 1,60 m olan kişi aynadan uzaklaştıkça kendisini tam görmesi için gereken ayna boyu artar.

ifadelerinden hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve II
D) II ve III
E) I, II ve III
---
360/45 = 8 olduğundan N = 8 − 1 = 7 görüntü oluşur; I doğrudur. Ayna α dönünce yansıyan ışın 2α döner; 2·20° = 40° olduğundan II doğrudur. Gereken ayna boyu kişinin boyunun yarısıdır (0,80 m) ve uzaklıktan bağımsızdır; III yanlıştır. III'ü doğru sayan aday, uzaklaştıkça görüntünün "küçüldüğü" yanılgısına düşmüştür; görüntü küçülmez, yalnızca görme açısı küçülür. **Doğru cevap: C.**
:::

**Sınav ipucu:** Düzlem ayna sorularında önce çizim yapın: görüntüyü aynaya göre simetrik yerleştirip göze giden ışını görüntüden göze düz çizgi olarak çekmek, hemen her "görür mü / ne kadar ayna gerekir" sorusunu çözer.

## 3. Kırılma, Tam Yansıma ve Dispersiyon

**Snell yasası:** n₁·sinθ₁ = n₂·sinθ₂. Işık az yoğundan çok yoğuna geçerken normale yaklaşır, tersinde normalden uzaklaşır. Dik gelen ışın kırılmadan geçer ama sürati ve dalga boyu yine değişir.

**Tam yansıma:** Işık çok yoğundan az yoğun ortama giderken kırılma açısı 90° olduğunda gelme açısına kritik açı denir: sinθc = n₂/n₁. Gelme açısı kritik açıyı aşarsa ışığın tamamı yansır. Elmasın parlaklığı (n ≈ 2,42, θc ≈ 24°), serap olayı ve optik fiberler tam yansıma örnekleridir.

**Optik fiber:** Çekirdeğin (n₁) indisi kaplamanınkinden (n₂) büyüktür. Fibere havadan girip içeride tam yansımayla ilerleyebilecek ışınların en büyük giriş açısı sayısal açıklıkla verilir: NA = sinθ_max = √(n₁² − n₂²).

**Görünür derinlik:** Dike yakın bakışta, n_cisim ortamındaki h derinliğindeki cisim, n_gözlemci ortamından h′ = h·(n_gözlemci/n_cisim) derinlikte görünür. Sudaki cisim olduğundan yakında, sudan bakan balığa havadaki kuş olduğundan uzakta görünür.

**Prizma ve dispersiyon:** Tepe açısı A olan prizmada en küçük sapmada ışın prizma içinde tabana paralel ilerler ve n = sin((A + δ_min)/2)/sin(A/2) olur. İnce prizmada δ ≈ (n − 1)A. Camın kırılma indisi dalga boyu kısaldıkça artar (normal dispersiyon); bu yüzden mor ışık en çok, kırmızı en az sapar ve beyaz ışık renklere ayrılır. Gökkuşağı, su damlalarında kırılma, iç yansıma ve dispersiyonun birlikte sonucudur.

:::ornek Örnek 2 — Snell yasası
Havadan suya (n = 4/3) 53° gelme açısıyla giren ışığın kırılma açısı kaç derecedir? (sin53° = 0,8)

A) 30
B) 37
C) 45
D) 53
E) 60
---
1·sin53° = (4/3)·sinθ₂ → sinθ₂ = 0,8·3/4 = 0,6 → θ₂ = 37°. Işık suya girerken normale yaklaştığı için kırılma açısı gelme açısından küçük olmalıdır; 53° ve 60° bu nedenle elenir. 45°, indisle çarpma ve bölmeyi karıştırmaktan doğabilecek ara bir değerdir. **Doğru cevap: B.**
:::

:::ornek Örnek 3 — Tam yansıma koşulu
Kırılma indisi √2 olan cam bir bloğun içinden havaya doğru ilerleyen ışın yüzeye 50° açıyla geliyor. Işığın davranışı için ne söylenebilir?

A) 30° kırılma açısıyla havaya çıkar.
B) Kritik açı 45° olduğundan tamamen yansır.
C) Kritik açı 60° olduğundan havaya çıkar.
D) Yüzeyden kırılmadan dik geçer.
E) Işığın yarısı yansır, yarısı kırılır.
---
sinθc = 1/√2 → θc = 45°. Gelme açısı (50°) kritik açıdan büyük olduğu için ışık havaya geçemez ve tamamen yansır. Kritik açıyı yanlış hesaplayan (60°) aday ışığın çıkacağını düşünür. 30° kırılma açısı, ışığın az yoğundan çok yoğuna gittiğini varsaymaktır; oysa burada tersi geçerlidir. **Doğru cevap: B.**
:::

:::ornek Örnek 4 — Sudan yukarı bakan balık
Su yüzeyinin 3 m yukarısında duran bir kuşa, dik doğrultuda sudan bakan balık kuşu yüzeyden kaç m yukarıda görür? (n_su = 4/3)

A) 2,25
B) 3
C) 3,5
D) 4
E) 5,33
---
Görünür uzaklık h′ = h·(n_gözlemci/n_cisim) = 3·(4/3)/1 = 4 m. Balık çok yoğun ortamdadır ve havadan gelen ışınlar suya girerken normale yaklaştığı için uzantıları daha yukarıda kesişir; kuş olduğundan uzakta görünür. 2,25 m oranı ters kurmaktır ve havuz tabanına havadan bakma durumuna aittir. **Doğru cevap: D.**
:::

:::dikkat Sık yapılan hata
Tam yansımanın ışık az yoğundan çok yoğun ortama giderken de olabileceğini sanmak. sinθc = n₂/n₁ ifadesi ancak n₂ < n₁ iken 1'den küçük olur; havadan cama giden ışık için kritik açı yoktur. Ayrıca kritik açıda kırılan ışın yüzeyi sıyırır, şiddeti sıfıra yaklaşır; tam yansıma kritik açının üzerindeki açılarda gerçekleşir.
:::

**Sınav ipucu:** Kırılma sorularında önce ışığın normale yaklaşıp yaklaşmayacağına karar verin; bu tek kontrol şıkların yarısını eler. Görünür derinlikte "gözlemcinin indisi payda değil paydadır" ezberi yerine h′ = h·n_gözlemci/n_cisim yazın.

## 4. Küresel Aynalar

Küresel aynalarda odak uzaklığı f = R/2'dir. Ayna denklemi ve büyütme:

1/p + 1/q = 1/f,  m = h′/h = −q/p

Çukur (içbükey) aynada f > 0, tümsek (dışbükey) aynada f < 0'dır. q > 0 gerçek (aynanın önünde) görüntü, q < 0 sanal (aynanın arkasında) görüntü anlamına gelir; m > 0 düz, m < 0 ters görüntüdür.

| Cismin yeri (çukur ayna) | Görüntü |
|---|---|
| 2f'nin ötesinde | f ile 2f arasında, gerçek, ters, küçük |
| 2f'de (merkezde) | 2f'de, gerçek, ters, eşit |
| f ile 2f arasında | 2f'nin ötesinde, gerçek, ters, büyük |
| Odakta | Sonsuzda (görüntü oluşmaz) |
| Odak ile ayna arasında | Ayna arkasında, sanal, düz, büyük |

Tümsek ayna her durumda ayna ile odak arasında sanal, düz ve küçük görüntü verir; geniş görüş alanı nedeniyle dikiz aynalarında kullanılır. Çukur ayna makyaj ve diş hekimi aynası (büyüteç durumu) ile far ve güneş ocağı (paralel ışık-odak) olarak kullanılır.

**Özel ışınlar:** Asal eksene paralel gelen ışın odaktan geçerek (tümsekte odaktan geliyormuş gibi) yansır; odaktan gelen ışın paralel yansır; merkezden gelen ışın kendi üzerinden döner; tepe noktasına gelen ışın eksene göre simetrik yansır.

:::ornek Örnek 5 — Makyaj aynası
Odak uzaklığı 20 cm olan çukur aynanın 10 cm önündeki yüz için görüntünün yeri ve büyütmesi nedir?

A) Ayna önünde 20 cm, ters, 2 kat
B) Ayna arkasında 20 cm, düz, 2 kat
C) Ayna arkasında 10 cm, düz, eşit
D) Ayna önünde 6,7 cm, düz, 0,67 kat
E) Sonsuzda, görüntü oluşmaz
---
1/q = 1/20 − 1/10 = −1/20 → q = −20 cm: görüntü aynanın 20 cm arkasında ve sanaldır. m = −q/p = 20/10 = 2: düz ve iki kat büyüktür. Cisim odak içinde olduğu için bu sonuç beklenir; makyaj aynaları bu yüzden çukurdur. 6,7 cm terslerin toplanmasından doğar; gerçek ve ters görüntü ancak cisim odağın dışındayken oluşur. **Doğru cevap: B.**
:::

**Sınav ipucu:** Ayna sorularında işareti kontrol etmenin en hızlı yolu tablodaki bölge bilgisini kullanmaktır: cisim odak içindeyse sanal-düz-büyük, tümsek aynada her zaman sanal-düz-küçük. Hesap sonucunuz bununla çelişiyorsa işaret hatası vardır.

## 5. İnce Mercekler

İnce mercekler için ayna denklemiyle aynı biçimde 1/p + 1/q = 1/f ve m = −q/p geçerlidir; ancak mercekte gerçek görüntü merceğin arka tarafında (ışığın çıktığı tarafta) oluşur. İnce kenarlı (yakınsak) mercekte f > 0, kalın kenarlı (ıraksak) mercekte f < 0'dır.

**Mercek yapıcı denklemi:**

1/f = (n_m/n_o − 1)·(1/R₁ − 1/R₂)

Burada R₁ ışığın ilk karşılaştığı, R₂ ikinci yüzeyin eğrilik yarıçapıdır; eğrilik merkezi merceğin arka tarafındaysa R pozitiftir. Çift dışbükey mercekte R₁ > 0, R₂ < 0'dır. Merceği daha yoğun bir ortama koymak (n_o büyür) odak uzaklığını büyütür; n_o > n_m olursa yakınsak mercek ıraksak davranır (sudaki hava kabarcığı ıraksak mercektir).

**Optik güç:** P = 1/f (f metre cinsinden), birimi diyoptridir (D). Bitişik ince merceklerde güçler toplanır: P = P₁ + P₂.

**İki mercekli sistemler:** Birinci merceğin görüntüsü ikinci merceğin cismi olur. Toplam büyütme büyütmelerin çarpımıdır: m = m₁·m₂. Birinci görüntü ikinci merceğin arkasına düşerse ikinci mercek için sanal cisim (p < 0) söz konusudur.

**Mercek kusurları:** Küresel sapınç (kenar ışınlarının farklı odaklanması) ve renk sapıncı (dispersiyon nedeniyle renklerin farklı odaklanması). Renk sapıncı farklı camlardan yapılmış akromatik mercek çiftleriyle azaltılır; aynalarda renk sapıncı yoktur.

:::ornek Örnek 6 — Düzlem-dışbükey mercek
Bir yüzü düz, diğer yüzünün eğrilik yarıçapı 15 cm olan ve kırılma indisi 1,6 olan merceğin havadaki odak uzaklığı kaç cm'dir?

A) 9
B) 15
C) 18,75
D) 25
E) 50
---
Düz yüzey için 1/R = 0'dır. 1/f = (1,6 − 1)·(1/15) = 0,6/15 → f = 25 cm. 9 cm, (n − 1) ile bölmek yerine çarpmaktır (15·0,6). 15 cm, eğrilik yarıçapını odak uzaklığı sanmaktır; bu ilişki (f = R/2) aynalara özgüdür. 50 cm ise yarıçapı iki katına çıkarmaktan doğar. **Doğru cevap: D.**
:::

:::dikkat Sık yapılan hata
Aynada f = R/2 bağıntısını merceklere taşımak. Mercekte odak uzaklığı malzemenin kırılma indisine ve ortama bağlıdır; aynada ise yalnız geometriye bağlıdır. Bu yüzden ayna suya konursa odak uzaklığı değişmez, mercek suya konursa odak uzaklığı büyür.
:::

**Sınav ipucu:** Mercek ortam değiştirdiğinde odak uzaklıklarını oranlayın: f_yeni/f_eski = (n_m/n_eski − 1)/(n_m/n_yeni − 1). Yarıçapları bilmenize gerek kalmaz.

## 6. Göz ve Optik Aletler

**Göz:** Kornea ve göz merceği birlikte değişken odaklı bir yakınsak sistem gibi çalışır; görüntü retinada ters ve gerçek oluşur. Sağlıklı gözün yakın noktası yaklaşık 25 cm, uzak noktası sonsuzdur. Uyum (akomodasyon), göz merceğinin kalınlığını değiştirerek odak uzaklığını ayarlamaktır.

| Kusur | Neden | Düzeltme |
|---|---|---|
| Miyopi | Görüntü retinanın önünde, uzak nokta yakın | Iraksak mercek, P < 0 |
| Hipermetropi | Görüntü retinanın arkasında, yakın nokta uzak | Yakınsak mercek, P > 0 |
| Presbiyopi | Yaşla uyum yeteneği azalır | Okuma için yakınsak mercek |
| Astigmatizma | Kornea eğriliği doğrultuya göre farklı | Silindirik mercek |

Miyopide düzeltici merceğin odak uzaklığı uzak nokta uzaklığının eksi işaretlisidir (gözlük göze bitişik varsayıldığında). Hipermetropide mercek, 25 cm'deki cismin sanal görüntüsünü kişinin yakın noktasında oluşturmalıdır.

**Büyüteç:** Açısal büyütme M = 25/f (görüntü sonsuzda, göz rahat) ya da M = 1 + 25/f (görüntü yakın noktada).

**Bileşik mikroskop:** Objektif gerçek ve büyütülmüş ara görüntü oluşturur, oküler bunu büyüteç gibi büyütür: M ≈ −(L/f_ob)·(25 cm/f_ok); L objektifin arka odağı ile okülerin ön odağı arasındaki tüp uzunluğudur.

**Astronomik (Kepler) teleskop:** Uzak cisimlerin açısal boyutunu büyütür: M = −f_ob/f_ok; normal ayarda mercekler arası uzaklık f_ob + f_ok'tur. Görüntü terstir. Yansıtmalı teleskoplar objektif yerine çukur ayna kullanır; büyük çaplı yapılabilmeleri hem ışık toplama gücünü hem de ayırma gücünü artırır.

:::ornek Örnek 7 — Hipermetrop göz
Yakın noktası 75 cm olan bir kişinin 25 cm'deki yazıyı okuyabilmesi için kullanacağı gözlüğün optik gücü yaklaşık kaç diyoptridir? (Gözlük göze bitişik)

A) −2,67
B) −1,33
C) +1,33
D) +2,67
E) +4
---
Mercek, p = 0,25 m'deki cismin sanal görüntüsünü q = −0,75 m'de oluşturmalıdır: P = 1/p + 1/q = 4 − 1,33 = 2,67 D. Pozitif güç yakınsak mercek demektir; hipermetropi yakınsak mercekle düzeltilir. Negatif şıklar miyopiye aittir. +4 D, görüntünün sanal olduğunu unutup yalnız 1/0,25 almaktır. **Doğru cevap: D.**
:::

:::ornek Örnek 8 — Mikroskobun büyütmesi
Objektifinin odak uzaklığı 1 cm, okülerinin odak uzaklığı 2,5 cm ve tüp uzunluğu 16 cm olan bir mikroskobun yaklaşık açısal büyütmesinin büyüklüğü kaçtır? (Yakın nokta 25 cm)

A) 16
B) 40
C) 64
D) 160
E) 400
---
M ≈ (L/f_ob)·(25/f_ok) = (16/1)·(25/2,5) = 16·10 = 160. 16 yalnız objektifin büyütmesi, 10 ise yalnız okülerin büyütmesidir; mikroskopta büyütmeler çarpılır. 40 ve 400 gibi değerler odak uzaklıklarını yanlış yere koymaktan doğar. Görüntü ters olduğu için işaretli büyütme −160'tır. **Doğru cevap: D.**
:::

**Sınav ipucu:** Teleskop sorularında büyütme odak uzaklıklarının oranı, boy ise toplamıdır; mikroskopta büyütmeler çarpılır. Göz kusuru sorularında önce "uzağı mı yakını mı göremiyor?" sorusunu yanıtlayın: uzağı göremeyen miyoptur ve ıraksak mercek kullanır.

## 7. Girişim: Young Deneyi

Girişimin kalıcı bir desen oluşturması için kaynakların **koherent** (sabit faz farklı) ve aynı frekansta olması gerekir. İki ayrı ampul koherent değildir; Young bu sorunu tek bir kaynağın ışığını iki yarığa bölerek çözmüştür.

**Koşullar:** Yol farkı Δ = d·sinθ olmak üzere

- Aydınlık (yapıcı): d·sinθ = mλ (m = 0, ±1, ±2, ...)
- Karanlık (yıkıcı): d·sinθ = (m + ½)λ

Küçük açılarda perdede aydınlık saçaklar y_m = mλL/d konumundadır ve saçak aralığı Δy = λL/d'dir. Merkezden n. karanlık saçağa uzaklık (n − ½)Δy'dir.

**Şiddet dağılımı:** Her yarıktan gelen şiddet I₀ ise bileşke I = 4I₀·cos²(φ/2), φ = 2πd·sinθ/λ'dır. Maksimum şiddet tek yarığınkinin 4 katıdır; enerji yok olmaz, karanlık bölgelerden aydınlıklara yeniden dağılır.

**Düzeneği değiştirmek:**

- Düzenek n indisli sıvıya alınırsa λ → λ/n ve saçaklar n kat sıklaşır.
- Yarıklardan birinin önüne t kalınlıklı, n indisli levha konursa o yoldaki optik yol (n − 1)t artar; desen levha tarafına (n − 1)t/λ saçak kayar, aralık değişmez.
- Beyaz ışık kullanılırsa merkez beyaz, yan saçaklar renkli olur (iç kenar mor, dış kenar kırmızı).

:::ornek Örnek 9 — Dalga boyu ölçme
Young deneyinde yarıklar arası uzaklık 0,3 mm ve perde uzaklığı 1,5 m'dir. Merkezî aydınlıktan 4. aydınlık saçağa uzaklık 10 mm ölçülüyor. Işığın dalga boyu kaç nm'dir?

A) 400
B) 450
C) 500
D) 600
E) 667
---
4. aydınlık 4Δy uzaklıkta olduğundan Δy = 2,5 mm. λ = Δy·d/L = 2,5×10⁻³·0,3×10⁻³/1,5 = 5×10⁻⁷ m = 500 nm. 667 nm, merkezî aydınlığı 1. saçak sayıp 10 mm'yi 3 aralığa bölmeye; 400 nm ise 10 mm'yi doğrudan 5 saçak aralığı saymaya karşılık gelir. Saçak sayarken merkezî aydınlığın 0. saçak olduğunu unutmayın. **Doğru cevap: C.**
:::

**Sınav ipucu:** Young sorularında önce Δy'yi bulun; diğer her şey (n. aydınlık, n. karanlık, iki saçak arası) Δy'nin katıdır. Ortam ve levha değişikliklerinde "aralık mı değişiyor, desen mi kayıyor?" ayrımı sık sorulur.

## 8. İnce Filmler ve İnterferometreler

İnce bir filmin üst ve alt yüzeylerinden yansıyan ışınlar girişim yapar. İki etkiyi birlikte hesaba katmak gerekir:

1. **Yol farkı:** Dik gelişte 2nt (n film indisi, t kalınlık).
2. **Yansımada faz değişimi:** Işık daha büyük indisli ortamdan yansırken π (yarım dalga) faz değiştirir; daha küçük indisli ortamdan yansırken değiştirmez.

| Durum | Yansımada yapıcı | Yansımada yıkıcı |
|---|---|---|
| Tek yüzeyde π kayma (havadaki sabun filmi) | 2nt = (m + ½)λ | 2nt = mλ |
| İki yüzeyde π kayma ya da hiç (camdaki MgF₂ kaplama) | 2nt = mλ | 2nt = (m + ½)λ |

**Yansıtmaz (antirefle) kaplama:** n_hava < n_kaplama < n_cam olduğunda iki yansımada da π kayma vardır; en ince yıkıcı kaplama t = λ/(4n_kaplama) olur. Kaplama, yansıyan enerjiyi iletilen ışığa aktarır.

**Kama ve Newton halkaları:** İki cam levha arasındaki kama biçimli hava tabakasında paralel saçaklar, düz cam üzerindeki dışbükey mercekte eş merkezli halkalar oluşur. Bunlar eşit kalınlık saçaklarıdır; yansımada temas noktası karanlıktır. Halka yarıçapı rₘ ∝ √m olduğundan halkalar dışa doğru sıklaşır.

**Michelson interferometresi:** Işın bölücü ışığı iki kola ayırır, aynalardan dönen ışınlar birleşerek girişim yapar. Bir ayna d kadar kaydırılınca yol farkı 2d değişir ve 2d = Nλ kadar saçak geçer. Bir kola uzunluğu L olan saydam ortam konursa ek yol 2(n − 1)L olur. Michelson-Morley deneyi (1887) bu düzenekle esirin varlığına dair beklenen saçak kaymasını bulamamış, özel göreliliğe giden yolu açmıştır.

:::ornek Örnek 10 — Su üzerindeki yağ tabakası
Su (n = 1,33) üzerindeki 200 nm kalınlığındaki yağ tabakası (n = 1,5) beyaz ışıkla dik aydınlatılıyor. Yansıyan ışıkta görünür bölgede (400–700 nm) hangi dalga boyu güçlenir?

A) 400 nm
B) 450 nm
C) 533 nm
D) 600 nm
E) 685 nm
---
Hava-yağ yüzeyinde (1 → 1,5) π kayma vardır; yağ-su yüzeyinde (1,5 → 1,33) yoktur. Tek kayma olduğundan yapıcı koşul 2nt = (m + ½)λ: 2·1,5·200 = 600 nm = (m + ½)λ. m = 0 için 1200 nm (kızılötesi), m = 1 için 400 nm (mor), m = 2 için 240 nm (morötesi). Görünür bölgede yalnız 400 nm güçlenir. 600 nm, faz kaymasını göz ardı edip 2nt = λ yazmaktır. **Doğru cevap: A.**
:::

:::dikkat Sık yapılan hata
İnce film sorularında faz değişimini her yansımada var saymak ya da hiç hesaba katmamak. Her yüzeyi ayrı ayrı inceleyin: ışık hangi ortamdan geliyor, hangisinden yansıyor? Ayrıca film içindeki dalga boyunun λ/n olduğunu unutmayın; 2nt optik yol farkıdır, 2t değil.
:::

**Sınav ipucu:** İnce film sorusu görünce önce "kaç tane π kayması var?" diye sayın: tek sayıda kayma koşulları yer değiştirir. Yansıtmaz kaplama sorularının cevabı neredeyse her zaman λ/(4n)'dir.

## 9. Kırınım

Kırınım, dalganın engel kenarlarında ya da açıklıklardan geçerken bükülerek geometrik gölge bölgesine girmesidir. Açıklık boyutu dalga boyuna yaklaştıkça belirginleşir. Ses dalgalarının (dalga boyu metre mertebesinde) kapı aralığından kolayca kırınıma uğraması, ışığın ise (yüzlerce nanometre) neredeyse doğrusal yayılması bu yüzdendir.

**Tek yarık (Fraunhofer):** Yarığın farklı bölgelerinden gelen dalgacıklar girişim yapar. Karanlık koşulu a·sinθ = mλ (m = ±1, ±2, ...). Merkezî aydınlığın açısal yarı genişliği sinθ = λ/a, perdedeki genişliği 2λL/a'dır; yan saçaklar bunun yarısı genişliktedir ve şiddetleri hızla azalır. Yarık daraldıkça merkezî saçak genişler.

**Çift yarıkta kırınım zarfı:** Gerçek bir Young deseni, tek yarık kırınım deseni zarfının içine yerleşmiş girişim saçaklarından oluşur. d/a oranı tam sayı ise d/a'nın katı olan mertebeler kırınım minimumuna düşer ve görünmez (eksik mertebe). Merkezî zarfta 2(d/a) − 1 saçak bulunur.

**Kırınım ağı:** Çok sayıda eşit aralıklı yarıktan oluşur. Ana maksimumlar d·sinθ = mλ koşulunda oluşur ve yarık sayısı arttıkça çok keskinleşir. sinθ ≤ 1 olduğundan en yüksek mertebe m_max = d/λ'dan küçük en büyük tam sayıdır. Çözme gücü R = λ/Δλ = N·m; yani yakın iki dalga boyunu ayırmak için çok sayıda çizginin aydınlatılması gerekir. Tayfölçerlerde kullanılır.

**Dairesel açıklık ve Rayleigh ölçütü:** Dairesel açıklıkta merkezî parlak diskin (Airy diski) açısal yarıçapı θ = 1,22λ/D'dir. İki noktasal kaynak, birinin merkezi diğerinin ilk karanlığına düştüğünde ancak ayırt edilebilir. Teleskop çapı büyüdükçe ve dalga boyu kısaldıkça ayırma gücü artar.

**X-ışını kırınımı:** Kristaldeki atom düzlemleri bir kırınım ağı gibi davranır; Bragg koşulu 2d·sinθ = mλ ile kristal yapısı belirlenir.

:::ornek Örnek 11 — Tek yarıkta karanlık sayısı
Genişliği 1,2 μm olan tek yarık 600 nm dalga boylu ışıkla aydınlatılıyor. Birinci karanlık saçağın açısı ve perdede (her iki yanda toplam) gözlenebilecek karanlık saçak sayısı nedir?

A) 30°, 2
B) 30°, 4
C) 60°, 2
D) 30°, 3
E) 45°, 4
---
a·sinθ = mλ → sinθ₁ = 0,6/1,2 = 0,5 → θ₁ = 30°. m = 2 için sinθ = 1 (θ = 90°); bu sınır doğrultusu ideal olarak dâhil sayılırsa her yanda m = 1 ve m = 2, toplam 4 karanlık. Uygulamada m = 2 perdenin sonsuz uzağındadır; ancak sınav soruları bu ideal sayımı kullanır. 2, yalnız bir yanı saymaktır. 60° ise açıyı sin yerine cos ile bulmaktan doğar. **Doğru cevap: B.**
:::

:::ornek Örnek 12 — Kırınım ağının çizgi aralığı
600 nm'lik ışığın ikinci mertebe maksimumu, bir kırınım ağında sinθ = 0,6 olan doğrultuda gözleniyor. Ağın 1 mm'sinde kaç çizgi vardır?

A) 250
B) 300
C) 500
D) 1000
E) 2000
---
d·sinθ = mλ → d = 2·600 nm/0,6 = 2000 nm = 2 μm. 1 mm'deki çizgi sayısı 1 mm/2 μm = 500'dür. 1000, mertebeyi 1 almaktır (d = 1 μm); 2000 ise çizgi aralığını nanometre cinsinden çizgi sayısı sanmaktır. Bu ağda üçüncü mertebe için sinθ = 0,9 olur ve gözlenebilir; dördüncü mertebe gözlenemez. **Doğru cevap: C.**
:::

**Sınav ipucu:** Tek yarıkta karanlık koşulu a·sinθ = mλ, çift yarıktaki aydınlık koşuluyla aynı görünür; karıştırmamak için "tek yarık = karanlık, çift yarık ve ağ = aydınlık" eşleşmesini ezberleyin.

## 10. Polarizasyon

Polarizasyon, elektrik alan titreşimlerinin belirli bir doğrultuda olmasıdır ve yalnız enine dalgalarda görülür. Akkor ve güneş ışığı polarize değildir; elektrik alan doğrultusu rastgele değişir.

**Polarize ışık elde etme yolları:**

1. **Seçici soğurma (polaroid):** Bir doğrultudaki titreşim soğurulur. Polarize olmayan ışığın yarısı geçer.
2. **Yansıma:** Brewster açısında yansıyan ışın tamamen polarizedir: tanθ_B = n₂/n₁; bu açıda yansıyan ve kırılan ışınlar diktir.
3. **Çift kırılma:** Kalsit gibi kristallerde iki farklı kırılma indisi vardır; ışın birbirine dik polarize iki ışına ayrılır.
4. **Saçılma:** Gökyüzü ışığı, güneşe 90° doğrultuda büyük ölçüde polarizedir.

**Malus yasası:** Doğrusal polarize ışık, ekseni polarizasyonla θ açısı yapan analizörden I = I₀·cos²θ şiddetle geçer. Çapraz polarizörler ışığı tamamen keser; araya eğik bir üçüncü polarizör konursa ışık yeniden geçer. Bu, ışığın "süzgeçten geçen kum" gibi davranmadığını, polarizörün ışığın durumunu değiştirdiğini gösteren çarpıcı bir deneydir.

**Optik aktiflik ve uygulamalar:** Şeker çözeltisi gibi bazı maddeler polarizasyon düzlemini döndürür (polarimetre). Polaroid güneş gözlükleri sudan ve yoldan yansıyan, büyük ölçüde yatay polarize parıltıyı keser; LCD ekranlar ve fotoelastisite (gerilme analizi) de polarizasyona dayanır.

:::ornek Örnek 13 — İki polarizör arası açı
Polarize olmayan ve şiddeti I₀ olan ışık iki polarizörden geçtikten sonra şiddeti I₀/8 oluyor. Polarizörlerin geçirme eksenleri arasındaki açı kaç derecedir?

A) 22,5
B) 30
C) 45
D) 60
E) 75
---
İlk polarizörden I₀/2 geçer. İkinciden sonra I₀/2·cos²θ = I₀/8 → cos²θ = 1/4 → cosθ = 1/2 → θ = 60°. 45° için şiddet I₀/4 olurdu; 30° ise cos²θ yerine sin²θ = 1/4 yazmaktan doğar. **Doğru cevap: D.**
:::

**Sınav ipucu:** Polarizör zinciri sorularında her adımda yalnız bir önceki polarizöre göre açıyı kullanın ve polarize olmayan girişte ilk adımda ½ çarpanını unutmayın. "Ses polarize edilebilir mi?" gibi kavramsal sorularda cevap "hayır, boyuna dalgadır"dır.

## 11. Alan Eğitimi: Optikte Kavram Yanılgıları

Optik, öğrencilerin günlük deneyimden getirdiği sezgilerin bilimsel modelle en çok çatıştığı alanlardan biridir. Alanyazında (Goldberg ve McDermott 1987; Galili ve Hazan 2000) belgelenen başlıca yanılgılar:

- **Görme gözden çıkan ışınla olur (emisyon görüşü):** Çocukların önemli bir kısmı gözün aktif olarak "baktığını" düşünür. Karanlık kutu etkinliği, kaynak yokken hiçbir şeyin görülemediğini göstererek yanılgıyı sarsar.
- **Işık yalnız parlak kaynaklardan gelir:** Öğrenciler cisimlerin ışığı yansıttığını ve gördüğümüz her şeyin ışık kaynağı ya da yansıtıcı olduğunu kavramakta zorlanır.
- **Görüntü bir "resim" gibi aynadan ya da mercekten taşınır:** Merceğin yarısı kapatılınca görüntünün yarısının kaybolacağı düşünülür. Oysa görüntü tam ama sönük olur.
- **Düzlem aynada görüntü aynanın yüzeyindedir** ya da gözlemci uzaklaştıkça küçülür.
- **Perde olmadan görüntü oluşmaz:** Gerçek görüntünün havada da oluştuğu, perdenin yalnız onu görünür kıldığı bilinmez.
- **Renkli süzgeç ışığa renk ekler:** Süzgecin aslında diğer renkleri soğurduğu, yani çıkarma yaptığı kavranmaz.

Bu yanılgıların giderilmesinde Posner ve arkadaşlarının (1982) kavramsal değişim modeli (doyumsuzluk, anlaşılırlık, akla yatkınlık, verimlilik), tahmin-gözlem-açıklama (TGA) etkinlikleri ve ışın diyagramlarının somut deneylerle eşleştirilmesi etkilidir. Ortaöğretim fizik programında ışık, aynalar ve mercekler nitel ve basit nicel düzeyde işlenir; öğretmen adayından bu kavramları lisans düzeyindeki temeliyle açıklaması beklenir.

:::ornek Örnek 14 — Tahmin-gözlem-açıklama
Bir öğretmen, yakınsak merceğin perdeye düşürdüğü mum görüntüsünü gösterdikten sonra öğrencilerden perde kaldırılınca görüntüye ne olacağını tahmin etmelerini istiyor; ardından perdeyi kaldırıp öğrencilerin uygun yerden bakarak görüntüyü havada görmelerini sağlıyor ve tahminlerini tartışıyor. Öğretmenin kullandığı strateji ve hedeflediği yanılgı aşağıdakilerden hangisidir?

A) Kavram haritası — görmenin gözden çıkan ışınla olduğu
B) Tahmin-gözlem-açıklama — görüntünün yalnız perde varken oluştuğu
C) Analoji — ışığın parçacık olduğu
D) Düz anlatım — merceğin odak uzaklığının sabit olduğu
E) Proje tabanlı öğrenme — renk süzgeçlerinin renk eklediği
---
Öğretmen önce tahmin aldırmış, sonra gözlem yaptırmış ve ardından tartışmayla açıklama istemiştir; bu, tahmin-gözlem-açıklama (TGA) stratejisidir. Hedeflenen yanılgı, gerçek görüntünün ancak perde varken oluştuğu düşüncesidir; ışınlar perde olmasa da görüntü noktasında kesişir. Diğer şıklardaki strateji-yanılgı eşleşmeleri senaryoda yer almaz. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata
Öğretmen adaylarının da taşıdığı bir yanılgı: "Gerçek görüntü perdede, sanal görüntü yalnız aynada görülür." Gerçek görüntü ışınların gerçekten kesiştiği yerde oluşur ve göz uygun konumdaysa perdesiz görülebilir; sanal görüntü ise ışınların uzantılarının kesiştiği yerdedir ve perdeye düşürülemez.
:::

**Sınav ipucu:** Alan eğitimi sorularında önce senaryodaki öğrenci ifadesinin hangi yanılgıya karşılık geldiğini adlandırın, sonra o yanılgıyla çelişen gözlemi sağlayan etkinliği seçin; ezber, tanım yazdırma ve yalnız anlatım içeren şıklar çoğunlukla çeldiricidir.

## 12. Özet Tablo

| Konu | Temel bağıntı |
|---|---|
| Ortamda sürat ve dalga boyu | v = c/n, λ = λ₀/n, f sabit |
| Snell ve kritik açı | n₁sinθ₁ = n₂sinθ₂; sinθc = n₂/n₁ |
| Görünür derinlik | h′ = h·n_gözlemci/n_cisim |
| Ayna ve mercek | 1/p + 1/q = 1/f; m = −q/p |
| Ayna odağı | f = R/2 |
| Mercek yapıcı | 1/f = (n_m/n_o − 1)(1/R₁ − 1/R₂) |
| Optik güç | P = 1/f; bitişikte P₁ + P₂ |
| Büyüteç, teleskop | M = 25/f; M = f_ob/f_ok |
| Young | Δy = λL/d; I = 4I₀cos²(φ/2) |
| İnce film (tek π kayma) | yapıcı 2nt = (m + ½)λ |
| Yansıtmaz kaplama | t = λ/(4n) |
| Tek yarık | a·sinθ = mλ (karanlık) |
| Kırınım ağı | d·sinθ = mλ; R = Nm |
| Rayleigh | θ = 1,22λ/D |
| Malus, Brewster | I = I₀cos²θ; tanθ_B = n₂/n₁ |

:::akilda Akılda kalsın
- Frekans ortamdan bağımsızdır; sürat ve dalga boyu n'ye bölünür.
- Tam yansıma yalnız çok yoğundan az yoğuna giderken olur.
- Cisim odak içindeyse çukur ayna ve yakınsak mercek büyüteç olur.
- Miyopi ıraksak, hipermetropi yakınsak mercekle düzeltilir.
- Young'da aralık λL/d; suda saçaklar sıklaşır, levha desenini kaydırır.
- İnce filmde π kaymalarını say; yansıtmaz kaplama λ/4n.
- Tek yarıkta formül karanlık verir; merkezî saçak iki kat geniştir.
- Polarize olmayan ışık ilk polarizörde yarıya iner; sonra cos²θ.
:::

**Sınav ipucu:** Tablodaki formüllerin hepsi tek satırdır; ÖABT'de zorluk formülden değil, hangi formülün hangi duruma uyduğunu seçmekten ve işaret/faz kurallarından gelir.

## 13. Sınava Hazırlık: Soru Tipleri ve Stratejiler

ÖABT'de optikten gelen sorular şu kalıplarda yoğunlaşır:

1. **Snell ve tam yansıma hesabı:** Kırılma açısı, kritik açı, fiber kabul açısı. Strateji: normale yaklaşma/uzaklaşma kontrolüyle şıkları eleyin.
2. **Ayna-mercek denklemi:** Görüntü yeri, büyütme, doğa. Strateji: işaret kuralını yazıp sonucu bölge tablosuyla doğrulayın.
3. **Mercek yapıcı ve ortam değişimi:** Strateji: (n_m/n_o − 1) çarpanlarını oranlayın.
4. **Optik aletler ve göz:** Diyoptri, büyütme, teleskop boyu. Strateji: metre-santimetre dönüşümüne dikkat.
5. **Young ve ince film:** Saçak konumu, dalga boyu, kalınlık. Strateji: önce Δy ya da π kayma sayısı.
6. **Kırınım ve çözme gücü:** Strateji: sinθ ≤ 1 sınırını ve eksik mertebeleri kontrol edin.
7. **Polarizasyon:** Malus zinciri, Brewster açısı. Strateji: her adımda tek açı.
8. **Öncüllü kavramsal sorular:** Görüntü özellikleri, dalga-parçacık kanıtları, polarizasyonun enine dalga kanıtı oluşu.
9. **Alan eğitimi:** Yanılgı tespiti ve uygun etkinlik seçimi.

:::dikkat Sık yapılan hata
Birim dönüşümünde nm, μm ve mm'yi karıştırmak. Young ve kırınım sorularında tüm büyüklükleri metreye çevirip işlemi öyle yapmak, şıklardaki 10 kat ve 1000 kat çeldiricilerinden kaçınmanın en güvenli yoludur.
:::

**Sınav ipucu:** Çeldiriciler çoğunlukla tipik hatalardan türetilir: ½ çarpanını unutmak, kosinüsün karesini almamak, (n − 1) yerine n kullanmak, π kaymasını atlamak. Sonucu bulunca en yakın çeldiricinin hangi hatadan doğduğunu düşünmek cevabınızı denetler.

:::dayanak Kaynak ve dayanak
- Serway, R. A. ve Jewett, J. W. Fen ve Mühendislik için Fizik, Cilt 2 (ışığın doğası ve geometrik optik yasaları; görüntü oluşumu; dalga optiği; kırınım desenleri ve polarizasyon).
- Halliday, D., Resnick, R. ve Walker, J. Fiziğin Temelleri, Cilt 2 (görüntüler; girişim; kırınım).
- Young, H. D. ve Freedman, R. A. Üniversite Fiziği, Cilt 2 (ışığın doğası ve yayılması; geometrik optik; girişim; kırınım).
- Hecht, E. Optik.
- Goldberg, F. M. ve McDermott, L. C. (1987). An investigation of student understanding of the real image formed by a converging lens or concave mirror. American Journal of Physics.
- Galili, I. ve Hazan, A. (2000). Learners' knowledge in optics: interpretation, structure and analysis. International Journal of Science Education.
- Posner, G. J., Strike, K. A., Hewson, P. W. ve Gertzog, W. A. (1982). Accommodation of a scientific conception. Science Education.
- ÖSYM KPSS ÖABT Fizik testi alan bilgisi kapsamı (optik). Örnekler bu anlatım için özgün olarak hazırlanmıştır.
:::
