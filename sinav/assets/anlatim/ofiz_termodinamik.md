:::bilgi Bu konuda neler öğreneceksiniz?
- Durgun akışkanlarda basıncı, Pascal ilkesini ve Arkhimedes'in kaldırma kuvvetini
- Akan akışkanlarda süreklilik denklemini ve Bernoulli ilkesinin uygulamalarını
- Sıcaklık ölçeklerini, ısıl dengeyi ve termodinamiğin sıfırıncı yasasını
- Katı ve sıvılarda genleşmeyi, suyun anormal genleşmesini
- Öz ısı, ısı sığası, hal değişimi ve kalorimetri problemlerini
- İletim, konveksiyon ve ışınımla ısı aktarımını
- İdeal gaz yasasını, gazların kinetik teorisini ve eş bölüşüm ilkesini
- Termodinamiğin birinci yasasını ve ideal gaz süreçlerini
- İkinci yasayı, ısı makinelerini, soğutucuları, Carnot çevrimini ve entropiyi
- Üçüncü yasayı ve ısı-sıcaklık kavram yanılgılarını
:::

Akışkanlar mekaniği ile termodinamik, ÖABT Fizik ve Fen Bilimleri testlerinde "madde ve özellikleri" ile "ısı ve sıcaklık" başlıkları altında düzenli olarak sorulur. Fen Bilimleri öğretmen adayları için bu konular ortaokul programındaki basınç, kaldırma kuvveti, ısı ve sıcaklık, maddenin halleri ünitelerinin akademik arka planını oluşturur. Bu anlatım lisans Genel Fizik ve Termodinamik dersleri düzeyindedir (Serway, Halliday-Resnick-Walker, Zemansky-Dittman). Viskozite, Stokes yasası ve yüzey gerilimi gibi ileri akışkan konuları analitik mekanik ve akışkanlar konusunda ayrıca işlenmiştir. Aksi belirtilmedikçe g = 10 m/s², suyun yoğunluğu 1000 kg/m³ ve R = 8,31 J/(mol·K) alınacaktır.

## 1. Durgun Akışkanlar: Basınç ve Kaldırma Kuvveti

**Basınç**, birim yüzeye dik etki eden kuvvettir: P = F/A; birimi pascal'dır (1 Pa = 1 N/m²). Durgun bir akışkanda basınç her yönde aynıdır ve derinlikle artar:

P = P₀ + ρgh

Bu bağıntı yalnız derinliğe bağlıdır; kabın biçimi, genişliği ya da içindeki sıvının toplam miktarı tabandaki basıncı etkilemez (hidrostatik paradoks). Aynı sıvıda aynı yatay düzeydeki noktaların basınçları eşittir; birleşik kaplar ve U borusu problemleri bu ilkeyle çözülür. **Gösterge (manometrik) basınç** P − P₀, **mutlak basınç** ise P'dir. Açık hava basıncı deniz seviyesinde yaklaşık 1,013 × 10⁵ Pa'dır ve Torricelli deneyinde yaklaşık 76 cm cıva sütununa karşılık gelir.

**Pascal ilkesi:** Kapalı bir akışkanın bir noktasına uygulanan basınç değişimi, akışkanın her noktasına ve kabın çeperlerine azalmadan iletilir. Hidrolik kaldıraçta F₁/A₁ = F₂/A₂ olduğu için küçük kuvvetle büyük kuvvet elde edilir; ancak enerji korunumu gereği küçük piston daha uzun yol alır (F₁d₁ = F₂d₂).

:::ornek Örnek 1 — Katmanlı sıvı
Bir tankta 3 m derinliğinde suyun üzerinde, suyla karışmayan 2 m kalınlığında yağ tabakası (ρ = 800 kg/m³) vardır. Tankın tabanındaki gösterge basıncı kaç Pa'dır?

A) 3,0 × 10⁴
B) 4,6 × 10⁴
C) 5,0 × 10⁴
D) 1,46 × 10⁵
E) 1,6 × 10⁴
---
Basınçlar katman katman toplanır: yağın katkısı 800·10·2 = 16 000 Pa, suyun katkısı 1000·10·3 = 30 000 Pa. Gösterge basıncı 46 000 Pa = 4,6 × 10⁴ Pa'dır.

5,0 × 10⁴ Pa tüm sıvıyı su saymaktır; 1,46 × 10⁵ Pa ise açık hava basıncını ekleyerek mutlak basıncı vermektir. Soru gösterge basıncını istediği için atmosfer eklenmez. **Doğru cevap: B.**
:::

### Arkhimedes ilkesi ve yüzme

Bir akışkana kısmen ya da tamamen batmış cisme, yer değiştirdiği akışkanın ağırlığına eşit, yukarı yönlü bir **kaldırma kuvveti** etki eder:

F_k = ρ_akışkan·V_batan·g

Kaldırma kuvvetinin kaynağı, cismin alt yüzeyindeki basıncın üst yüzeydekinden büyük olmasıdır. Cismin yoğunluğu akışkanınkinden küçükse cisim yüzer ve batan hacim kesri V_batan/V = ρ_cisim/ρ_akışkan olur; büyükse batar; eşitse askıda kalır. Yüzen cisimde kaldırma kuvveti ağırlığa eşittir; batmış cisimde ağırlıktan küçüktür. Sıvıdaki "görünür ağırlık" gerçek ağırlıktan kaldırma kuvveti çıkarılarak bulunur.

:::ornek Örnek 2 — Tahtayı batırmak
Hacmi 0,01 m³, yoğunluğu 600 kg/m³ olan tahta bir blok suda yüzmektedir. Bloğun tamamen su altına girmesi (üst yüzeyi su yüzeyiyle aynı düzeye gelmesi) için üzerine en az kaç kg kütle konulmalıdır?

A) 2
B) 4
C) 6
D) 10
E) 16
---
Blok tamamen battığında kaldırma kuvveti 1000·0,01·10 = 100 N'dur. Bloğun ağırlığı 600·0,01·10 = 60 N'dur. Aradaki 40 N, üstteki kütlenin ağırlığıyla karşılanmalıdır: m = 4 kg (kütle bloğun üzerinde, suyun dışında durmaktadır).

6 kg bloğun kendi kütlesidir; 10 kg ise kaldırma kuvvetinin tamamını yeni kütleye yüklemektir. **Doğru cevap: B.**
:::

**Sınav ipucu:** Kaldırma kuvveti sorularında "cismin yoğunluğu" yalnız yüzme-batma kararını verir; kuvvetin büyüklüğünü ise yalnız akışkanın yoğunluğu ve batan hacim belirler. Yüzüyorsa doğrudan F_k = ağırlık yazın.

## 2. Akan Akışkanlar: Süreklilik ve Bernoulli

İdeal akışkan modelinde akış kararlı (zamanla değişmeyen), sıkıştırılamaz, viskozitesiz ve dönmesizdir. Bu varsayımlar altında iki temel denklem vardır.

**Süreklilik denklemi** kütlenin korunumunu ifade eder: A₁v₁ = A₂v₂. Hacimsel debi Q = A·v sabittir; boru daraldıkça akış hızlanır. Yarıçap yarıya inerse kesit alanı dörtte birine iner ve hız dört katına çıkar.

**Bernoulli denklemi** bir akım çizgisi boyunca enerjinin korunumunu ifade eder:

P + ½ρv² + ρgh = sabit

Yatay bir boruda hızın arttığı yerde statik basınç azalır. Uygulamaları:

- **Torricelli yasası:** Açık bir depoda yüzeyden h derinlikteki delikten çıkış hızı v = √(2gh)'dir.
- **Venturi ölçer:** Dar ve geniş kesit arasındaki basınç farkından akış hızı bulunur.
- **Pitot tüpü:** Durgunluk basıncı ile statik basınç farkı ½ρv²'dir; uçaklarda hız ölçümünde kullanılır.
- **Kanat kaldırması, püskürtücüler, çatı uçması:** Hızlı akışın olduğu yüzeyde basınç düşer.

:::ornek Örnek 3 — Yükselen boru
Su, yer düzeyindeki bir borudan 3,0 × 10⁵ Pa basınç ve 2 m/s hızla akıp 5 m yükseklikteki bir kata çıkıyor; orada borunun kesiti daraldığı için hız 4 m/s oluyor. Üst kattaki su basıncı kaç Pa'dır?

A) 2,94 × 10⁵
B) 2,50 × 10⁵
C) 2,44 × 10⁵
D) 3,56 × 10⁵
E) 2,38 × 10⁵
---
Bernoulli: P₂ = P₁ − ½ρ(v₂² − v₁²) − ρg(h₂ − h₁) = 3,0 × 10⁵ − ½·1000·(16 − 4) − 1000·10·5 = 3,0 × 10⁵ − 6000 − 50 000 = 2,44 × 10⁵ Pa.

2,94 × 10⁵ Pa yükseklik terimini unutmak, 2,50 × 10⁵ Pa hız terimini unutmaktır. 3,56 × 10⁵ Pa ise işaretleri ters almaktır; hem yükselmek hem hızlanmak basıncı düşürür. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata
"Hızlı akan akışkanın basıncı büyüktür, çünkü daha sert çarpar" sezgisi Bernoulli ilkesiyle çelişir. Hızlı akışın çarptığı yüzeye uyguladığı kuvvet (dinamik etki) ile akışkanın kendi içindeki statik basınç farklı şeylerdir. Ayrıca Bernoulli denklemi yalnız aynı akım çizgisi üzerinde, viskozitesiz ve sıkıştırılamaz akışta geçerlidir.
:::

**Sınav ipucu:** Bernoulli sorusunda önce süreklilikle bilinmeyen hızı bulun, sonra üç terimi (basınç, kinetik, yükseklik) iki nokta için yan yana yazın; terimlerden biri eşitse (aynı yükseklik, aynı hız) hemen sadeleştirin.

## 3. Sıcaklık, Isıl Denge ve Genleşme

**Sıcaklık**, bir cismin "ne kadar sıcak" olduğunun ölçüsüdür; mikroskobik düzeyde moleküllerin ortalama öteleme kinetik enerjisiyle orantılıdır. **Termodinamiğin sıfırıncı yasası:** A ve B cisimleri ayrı ayrı C ile ısıl dengedeyse, A ve B de birbiriyle ısıl dengededir. Bu geçişlilik, sıcaklığı tanımlamayı ve termometreyi (C) kullanmayı mümkün kılar.

Sıcaklık ölçekleri arasında doğrusal dönüşümler vardır: T(K) = t(°C) + 273,15 ve t(°F) = (9/5)·t(°C) + 32. Herhangi iki ölçek arasında dönüşüm, iki sabit nokta (suyun donma ve kaynama noktaları) kullanılarak orantıyla yapılır:

(X − X_donma)/(X_kaynama − X_donma) = (C − 0)/(100 − 0)

:::ornek Örnek 4 — Özel bir termometre ölçeği
Bir öğrenci kendi termometresinde suyun donma noktasını −20 °X, kaynama noktasını 180 °X olarak işaretliyor. Bu termometre 40 °C'lik bir ortamda kaç °X gösterir?

A) 20
B) 40
C) 60
D) 80
E) 100
---
X ölçeğinde 200 bölme, Celsius'taki 100 bölmeye karşılık gelir; 1 °C = 2 °X. Orantı: (X + 20)/200 = 40/100 ⇒ X + 20 = 80 ⇒ X = 60 °X.

80 °X donma noktasının kaydırmasını unutmaktır; 40 °X ise bölme oranını 1 almaktır. **Doğru cevap: C.**
:::

### Isıl genleşme

Katılar ısıtıldığında atomlar arası ortalama uzaklık artar; çünkü atomlar arası potansiyel enerji eğrisi simetrik değildir. Küçük sıcaklık değişimleri için:

- Boyca: ΔL = L₀·α·ΔT
- Yüzeyce: ΔA ≈ A₀·2α·ΔT
- Hacimce: ΔV = V₀·β·ΔT, katılarda β ≈ 3α

Delikli bir levha ısıtıldığında delik de büyür; levha bir fotoğraf büyütmesi gibi her doğrultuda aynı oranda genleşir. İki farklı metalden yapılmış **bimetal şerit** ısıtıldığında α'sı büyük olan metal dış tarafa gelecek biçimde bükülür; termostatlarda kullanılır. Sıvılarda yalnız hacim genleşmesi anlamlıdır ve kabın genleşmesi de hesaba katılmalıdır: taşan hacim, sıvının gerçek genleşmesi ile kabın genleşmesinin farkıdır.

**Suyun anormal genleşmesi:** Su 0 °C ile 4 °C arasında ısıtıldığında büzülür; en büyük yoğunluğuna yaklaşık 4 °C'de ulaşır. Bu nedenle göller yüzeyden donar, buz yüzer ve dipteki su yaklaşık 4 °C'de kalır; su canlıları kışı böyle geçirir.

:::ornek Örnek 5 — Taşan cıva
20 °C'de ağzına kadar cıva dolu, iç hacmi 1000 cm³ olan cam bir kap 70 °C'ye ısıtılıyor. Cıvanın hacim genleşme katsayısı 1,8 × 10⁻⁴ K⁻¹, camın boyca genleşme katsayısı 9 × 10⁻⁶ K⁻¹'dir. Kaptan kaç cm³ cıva taşar?

A) 1,35
B) 7,65
C) 9,0
D) 10,35
E) 8,55
---
Camın hacim genleşme katsayısı 3α = 2,7 × 10⁻⁵ K⁻¹'dir. Taşan hacim = V₀·(β_cıva − β_cam)·ΔT = 1000·(1,8 × 10⁻⁴ − 0,27 × 10⁻⁴)·50 = 1000·1,53 × 10⁻⁴·50 = 7,65 cm³.

9,0 cm³ kabın genleşmesini hesaba katmamaktır. 8,55 cm³ camın boyca katsayısını hacim katsayısı yerine doğrudan kullanmaktır (β_cam = α alınmış). 1,35 cm³ ise yalnız kabın genleşmesidir. **Doğru cevap: B.**
:::

**Sınav ipucu:** Genleşme sorularında sıcaklık farkı Celsius ve kelvin cinsinden aynıdır; ancak negatif sıcaklıklardan geçen aralıklarda farkı dikkatle alın (−5'ten 35'e ΔT = 40). Kap-sıvı sorularında iki genleşmeyi birbirinden çıkarın.

## 4. Isı, Öz Isı ve Hal Değişimi

**Isı**, sıcaklık farkı nedeniyle aktarılan enerjidir; bir cismin "sahip olduğu" bir nicelik değil, bir aktarım biçimidir. Bir cismin sahip olduğu enerji **iç enerjidir**. Isı birimi joule'dür; kalori (1 cal ≈ 4,186 J) da kullanılır.

Hal değişimi olmadan sıcaklık değişiminde:

Q = m·c·ΔT = C·ΔT

c öz ısı (madde özelliği), C = mc ısı sığasıdır (cisim özelliği). Suyun öz ısısı (yaklaşık 4186 J/(kg·K) ya da 1 cal/(g·°C)) diğer yaygın maddelere göre çok büyüktür; bu nedenle denizler iklimi ılımanlaştırır.

Hal değişimi sırasında verilen ısı sıcaklığı değiştirmez; moleküller arası bağları koparmaya (potansiyel enerjiyi artırmaya) harcanır:

Q = m·L

Su için erime ısısı L_e ≈ 334 kJ/kg (80 cal/g), buharlaşma ısısı L_b ≈ 2260 kJ/kg (yaklaşık 540 cal/g)'dir. Isınma eğrisinde yatay bölgeler hal değişimlerini, eğimli bölgeler sıcaklık artışını gösterir; eğimli bölgenin eğimi ısı sığasıyla ters orantılıdır.

**Kalorimetri:** Yalıtılmış sistemde alınan ısı = verilen ısı. Hal değişimi olası problemlerde önce "ısı, hal değişimini tamamlamaya yeter mi?" kontrolü yapılır.

:::ornek Örnek 6 — Metal ve su
100 °C'deki 500 g kütleli metal bir parça (c = 0,2 cal/(g·°C)), 20 °C'deki 100 g suya bırakılıyor. Isı kaybı yoksa denge sıcaklığı kaç °C olur?

A) 40
B) 50
C) 60
D) 70
E) 80
---
Metalin ısı sığası 500·0,2 = 100 cal/°C, suyunki 100·1 = 100 cal/°C'dir. Isı sığaları eşit olduğundan denge sıcaklığı iki sıcaklığın tam ortasıdır: 100(100 − T) = 100(T − 20) ⇒ T = 60 °C.

80 °C kütleleri ağırlık olarak kullanıp öz ısıyı unutmaktır. Kalorimetride ağırlığı kütle değil ısı sığası (mc) belirler. **Doğru cevap: C.**
:::

:::ornek Örnek 7 — Buharın yoğuşması
100 °C'deki 10 g su buharı, 40 °C'deki 290 g suyun içine gönderilip tamamen yoğuşuyor. Isı kaybı yoksa son sıcaklık kaç °C olur? (L_b = 540 cal/g, c_su = 1 cal/(g·°C))

A) 42
B) 50
C) 56
D) 60
E) 70
---
Buhar önce yoğuşarak 10·540 = 5400 cal verir, sonra 100 °C'den T'ye soğurken 10(100 − T) cal verir. Su 290(T − 40) cal alır. 5400 + 1000 − 10T = 290T − 11 600 ⇒ 18 000 = 300T ⇒ T = 60 °C.

42 °C, yoğuşma ısısını unutup yalnız sıcak su gibi karıştırmaktır. Bu örnek, 100 °C'deki buharın aynı sıcaklıktaki sudan çok daha ciddi yanık yapmasının nedenini de gösterir. **Doğru cevap: D.**
:::

### Hal diyagramları

Bir maddenin P–T faz diyagramında katı-sıvı, sıvı-gaz ve katı-gaz denge eğrileri **üçlü noktada** buluşur; sıvı-gaz eğrisi **kritik noktada** sona erer ve bunun ötesinde süperkritik akışkan vardır. Suyun katı-sıvı eğrisi negatif eğimlidir (basınç erime sıcaklığını düşürür); buzun yeniden donması (regelasyon) bu özellikle ilişkilidir. Kaynama sıcaklığı dış basınçla artar: düdüklü tencerede yükselir, yüksek dağlarda düşer. **Buharlaşma** her sıcaklıkta yüzeyden olur ve soğutur; **kaynama** buhar basıncının dış basınca eşit olduğu sıcaklıkta sıvının her yerinde olur.

**Sınav ipucu:** Buz-su ve buhar-su problemlerinde önce "eşik ısıları" (buzu 0 °C'ye getirip eritmek, suyu 0 °C'ye soğutmak) hesaplayın; karşılaştırma son durumun 0 °C'de karışım mı yoksa tek fazlı mı olduğunu gösterir.

## 5. Isı Aktarımı

Isı üç yolla aktarılır:

- **İletim:** Doğrudan temasla, moleküller arası çarpışmalar ve (metallerde) serbest elektronlarla. Fourier yasası: P = k·A·ΔT/L. Seri katmanlarda ısıl dirençler R = L/(kA) toplanır; kararlı durumda her katmandan aynı ısı akısı geçer ve iletkenliği düşük katman büyük sıcaklık düşüşünü üstlenir.
- **Konveksiyon:** Akışkanın kütlesel hareketiyle; ısınan akışkan yoğunluğu azaldığı için yükselir. Deniz-kara meltemleri, kalorifer peteklerinin pencere altına konulması, mantodaki akımlar örnektir.
- **Işınım:** Elektromanyetik dalgalarla; maddesel ortam gerektirmez. Stefan-Boltzmann yasası P = e·σ·A·T⁴ (σ ≈ 5,67 × 10⁻⁸ W/(m²·K⁴)); çevresiyle alışverişte net güç eσA(T⁴ − T_çevre⁴). Wien yasası λ_max·T ≈ 2,9 × 10⁻³ m·K. İyi soğurucu iyi yayıcıdır (Kirchhoff); siyah cisim e = 1.

:::ornek Örnek 8 — Termos tasarımı
Bir termosun yapısındaki özellikler ile engelledikleri ısı aktarım yolları eşleştiriliyor:

I. Çift cidar arasındaki havası boşaltılmış bölge
II. Cam cidarların gümüş kaplı parlak yüzeyleri
III. Isı iletkenliği düşük malzemeden yapılmış tıpa

Aşağıdaki eşleştirmelerden hangisi doğrudur?

A) I – ışınım, II – iletim, III – konveksiyon
B) I – iletim ve konveksiyon, II – ışınım, III – iletim (ve buharla taşınım)
C) I – ışınım, II – konveksiyon, III – iletim
D) I – iletim, II – iletim, III – ışınım
E) I – konveksiyon, II – iletim, III – ışınım
---
Boşluk, madde gerektiren iletim ve konveksiyonu engeller; ışınım ise boşlukta da ilerler. Parlak gümüş yüzey ışınımı yansıtarak hem içeriden dışarıya hem dışarıdan içeriye ışınımı azaltır. Tıpa, ağız kısmından iletimi ve buharın dışarı taşınmasını engeller.

Boşluğun ışınımı engellediği düşüncesi en yaygın hatadır; Güneş ışığı bize boşluktan gelir. **Doğru cevap: B.**
:::

**Sınav ipucu:** Işınım sorularında sıcaklığı mutlaka kelvine çevirin ve dördüncü kuvveti unutmayın; iletim sorularında kalınlığın metre, alanın metrekare olduğundan emin olun.

## 6. İdeal Gaz ve Kinetik Teori

İdeal gaz denklemi PV = nRT = NkT'dir (k = R/N_A ≈ 1,38 × 10⁻²³ J/K). Boyle (sabit T'de PV sabit), Charles (sabit P'de V ∝ T) ve Gay-Lussac (sabit V'de P ∝ T) yasaları bu denklemin özel durumlarıdır; T daima kelvin cinsindendir.

**Kinetik teori**, basıncı moleküllerin çeperlere çarpmasıyla açıklar: PV = (1/3)Nm⟨v²⟩ = (2/3)N⟨E_k⟩. İdeal gaz denklemiyle karşılaştırıldığında molekül başına ortalama öteleme kinetik enerjisi:

⟨E_k⟩ = (3/2)kT

Bu değer gazın cinsine bağlı değildir. Kök ortalama kare hız v_rms = √(3kT/m) = √(3RT/M)'dir; aynı sıcaklıkta hafif moleküller daha hızlıdır. Maxwell-Boltzmann dağılımında v_p < v_ort < v_rms sıralaması vardır.

**Eş bölüşüm ilkesi:** Her kuadratik serbestlik derecesine ortalama ½kT enerji düşer. Tek atomlu gaz (3 öteleme) için U = (3/2)nRT ve Cv = (3/2)R; iki atomlu gaz oda sıcaklığında (3 öteleme + 2 dönme) U = (5/2)nRT ve Cv = (5/2)R'dir. Mayer bağıntısı Cp − Cv = R, adyabatik üs γ = Cp/Cv (5/3 ve 7/5). İdeal gazın iç enerjisi yalnız sıcaklığa bağlıdır.

:::ornek Örnek 9 — Azot moleküllerinin hızı
300 K sıcaklıktaki azot gazının (M = 28 g/mol) moleküllerinin kök ortalama kare hızı yaklaşık kaç m/s'dir? (R = 8,31 J/(mol·K))

A) 16
B) 94
C) 422
D) 517
E) 2730
---
v_rms = √(3RT/M) = √(3·8,31·300/0,028) = √(267 107) ≈ 517 m/s. Mol kütlesinin kg/mol cinsinden (0,028) alınması zorunludur.

16 m/s, M'yi gram cinsinden (28) almaktır. 422 m/s, 3 yerine 2 kullanarak en olası hızı (v_p = √(2RT/M)) hesaplamaktır. Ses hızının bu değerle aynı mertebede olması rastlantı değildir; ses, molekül çarpışmalarıyla iletilir. **Doğru cevap: D.**
:::

**Sınav ipucu:** Kinetik teori sorularında "molekül başına" (k) ile "mol başına" (R) ayrımına dikkat edin; seçeneklerde 10²³ mertebesinde fark olan iki değer görürseniz bu tuzak vardır.

## 7. Termodinamiğin Birinci Yasası ve Süreçler

Birinci yasa enerji korunumunun termodinamik biçimidir:

ΔU = Q − W

Q sisteme verilen ısı, W sistemin yaptığı iştir (bazı kitaplar ΔU = Q + W yazar; o zaman W sisteme yapılan iştir). İç enerji bir **hâl fonksiyonudur**: değişimi yalnız ilk ve son hâle bağlıdır. Q ve W ise **sürece bağlıdır**. Gazın yaptığı iş W = ∫P dV, yani P–V grafiğinin altındaki alandır; genleşmede pozitif, sıkışmada negatiftir. Çevrimde ΔU = 0 olduğundan net ısı net işe eşittir ve net iş kapalı eğrinin alanıdır (saat yönünde pozitif).

| Süreç | Koşul | İş | Isı ve iç enerji |
|---|---|---|---|
| İzokorik | V sabit | W = 0 | Q = ΔU = nCvΔT |
| İzobarik | P sabit | W = PΔV | Q = nCpΔT |
| İzotermal | T sabit | W = nRT·ln(V₂/V₁) | ΔU = 0, Q = W |
| Adyabatik | Q = 0 | W = −ΔU | PV^γ ve TV^(γ−1) sabit |

P–V diyagramında adyabatik eğri, aynı noktadan geçen izotermden daha diktir (eğimler −γP/V ve −P/V). Adyabatik sıkıştırmada sıcaklık artar (dizel motoru, bisiklet pompasının ısınması); adyabatik genleşmede sıcaklık düşer (yükselen havanın soğuyup bulut oluşturması).

:::ornek Örnek 10 — Sabit basınçta ısıtma
2 mol iki atomlu ideal gaz sabit basınçta 10 K ısıtılıyor. Gaza verilen ısı yaklaşık kaç J'dür? (R = 8,31 J/(mol·K); titreşim donmuş)

A) 166
B) 249
C) 416
D) 582
E) 748
---
İki atomlu gazda Cp = Cv + R = (5/2)R + R = (7/2)R. Q = nCpΔT = 2·3,5·8,31·10 ≈ 582 J. Bunun 166 J'ü iş (nRΔT), 416 J'ü iç enerji artışıdır (nCvΔT).

416 J sabit hacim ısısıdır; 249 J ise tek atomlu gaz için Cv kullanmaktır. 748 J titreşimin de etkin olduğu Cp = (9/2)R yaklaşımına karşılık gelir. **Doğru cevap: D.**
:::

:::ornek Örnek 11 — Süreçlerin öncüllü karşılaştırması
Aynı başlangıç hâlinden başlayan bir ideal gaz, bir kez izotermal, bir kez de adyabatik olarak aynı son hacme kadar tersinir biçimde genleştiriliyor. Buna göre

I. Adyabatik süreçte son basınç izotermal süreçtekinden küçüktür.
II. İzotermal süreçte gazın yaptığı iş adyabatik süreçtekinden büyüktür.
III. Adyabatik süreçte gazın sıcaklığı değişmez.

ifadelerinden hangileri doğrudur?

A) Yalnız I
B) Yalnız III
C) I ve II
D) II ve III
E) I, II ve III
---
Adyabatik eğri izotermden daha dik düştüğü için aynı son hacimde basınç daha düşüktür (I doğru). Bu nedenle adyabatik eğrinin altındaki alan, yani yapılan iş, daha küçüktür (II doğru). Adyabatik genleşmede gaz işi iç enerjisinden karşıladığı için soğur (III yanlış).

"Isı alışverişi yoksa sıcaklık değişmez" yanılgısı III'ü doğru sandırır; sıcaklığın sabit olduğu süreç izotermaldir. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata
Isı, iş ve iç enerji kavramlarını karıştırmak birinci yasa sorularında en çok hata yapılan noktadır. "Adyabatik" ısı alışverişi yok demektir, sıcaklık sabit demek değildir; "izotermal" sıcaklık sabit demektir, ısı alışverişi yok demek değildir. İşaret sözleşmesini (W sistemin yaptığı iş mi, sisteme yapılan iş mi) sorunun başında belirleyin.
:::

**Sınav ipucu:** Süreç sorularında tablodaki dört satırı ezbere bilin; bir sürecin adı verildiğinde hangi niceliğin sıfır olduğunu hemen yazın, kalan iki nicelik birinci yasadan çıkar.

## 8. İkinci Yasa, Isı Makineleri ve Entropi

İkinci yasa, süreçlerin yönünü belirler. İki eşdeğer ifadesi vardır:

- **Kelvin-Planck:** Tek bir ısı deposundan ısı alıp bunu tamamen işe dönüştüren ve başka hiçbir etki bırakmayan çevrimsel bir makine yapılamaz.
- **Clausius:** Başka hiçbir etki olmaksızın ısının soğuk bir cisimden sıcak bir cisme kendiliğinden akması olanaksızdır.

**Isı makinesi** sıcak depodan Q_h alır, W iş yapar, soğuk depoya Q_s verir: η = W/Q_h = 1 − Q_s/Q_h. **Carnot teoremi:** Aynı iki depo arasında çalışan hiçbir makine tersinir (Carnot) makineden daha verimli olamaz; η_Carnot = 1 − T_s/T_h. **Soğutucu** iş harcayarak soğuk depodan ısı çeker: COP = Q_s/W ≤ T_s/(T_h − T_s). **Isı pompası** için COP = Q_h/W ≤ T_h/(T_h − T_s). COP'nin 1'den büyük olması ikinci yasayı çiğnemez.

:::ornek Örnek 12 — Isı pompasıyla ısıtma
İç ortamı 300 K'de tutmak için dış sıcaklığın 250 K olduğu bir günde ideal (Carnot) bir ısı pompası kullanılıyor. Eve 3 kW ısı aktarmak için pompanın en az kaç kW elektrik gücü harcaması gerekir?

A) 0,5
B) 0,6
C) 2,5
D) 3
E) 18
---
Carnot ısı pompası için COP = T_h/(T_h − T_s) = 300/50 = 6. Harcanan güç W = Q_h/COP = 3/6 = 0,5 kW. Pompa dış ortamdan 2,5 kW ısı çeker ve 0,5 kW elektrik enerjisiyle birlikte eve 3 kW verir.

0,6 kW, soğutucu COP'sini (250/50 = 5) kullanmaktır. 2,5 kW dış ortamdan çekilen ısıdır. **Doğru cevap: A.**
:::

### Entropi

Clausius, tersinir bir süreç için **entropi** değişimini dS = dQ_tersinir/T olarak tanımlamıştır. Entropi bir hâl fonksiyonudur; tersinmez bir sürecin entropi değişimi, aynı uç hâlleri birleştiren tersinir bir yol üzerinden hesaplanır. İkinci yasanın entropi ifadesi: **yalıtılmış bir sistemin entropisi asla azalmaz**; tersinir süreçlerde sabit kalır, tersinmez süreçlerde artar. Boltzmann'ın istatistiksel tanımı S = k·lnΩ ise entropiyi mikrodurumların sayısıyla ilişkilendirir: düzensizlik arttıkça olası mikrodurum sayısı ve entropi artar.

Sık kullanılan entropi değişimleri:

- Sabit sıcaklıkta hal değişimi: ΔS = mL/T
- Isıtma (sabit c): ΔS = mc·ln(T₂/T₁)
- İdeal gazın izotermal hacim değişimi (serbest genleşme dahil): ΔS = nR·ln(V₂/V₁)
- Isı depoları: ΔS = ±Q/T

:::ornek Örnek 13 — Çevrimde evrenin entropisi
600 K ve 400 K sıcaklıktaki depolar arasında çalışan bir makine her çevrimde sıcak depodan 1200 J ısı alıp soğuk depoya 900 J ısı veriyor. Bir çevrimde evrenin (makine + depolar) entropi değişimi kaç J/K'dir?

A) −0,25
B) 0
C) 0,25
D) 0,75
E) 4,25
---
Makine çevrim tamamladığı için kendi entropisi değişmez. Sıcak depo 1200 J kaybeder: ΔS = −1200/600 = −2 J/K. Soğuk depo 900 J kazanır: ΔS = 900/400 = +2,25 J/K. Toplam +0,25 J/K. Entropi arttığına göre makine tersinmezdir; verimi %25, Carnot verimi ise 1 − 400/600 ≈ %33'tür.

Toplam sıfır çıksaydı makine tersinir (Carnot) olurdu; negatif çıksaydı ikinci yasa çiğnenmiş olurdu. **Doğru cevap: C.**
:::

:::ornek Örnek 14 — Sıcak ve soğuk suyun karışması
20 °C'deki 1 kg su ile 80 °C'deki 1 kg su yalıtılmış bir kapta karıştırılıyor. Bu süreçle ilgili aşağıdakilerden hangisi doğrudur?

A) Sıcak suyun entropisi ne kadar azalırsa soğuk suyunki o kadar artar; toplam değişim sıfırdır.
B) Denge sıcaklığı 50 °C'dir ve toplam entropi yaklaşık 36 J/K artar.
C) Toplam iç enerji artar.
D) Süreç tersinirdir.
E) Toplam entropi azalır, çünkü sistem daha düzenli bir hâle gelir.
---
Kütleler ve öz ısılar eşit olduğundan denge 50 °C'dir. Entropi değişimleri mc·ln(T₂/T₁) ile kelvin cinsinden hesaplanır: soğuk su için 4186·ln(323,15/293,15) ≈ +408 J/K, sıcak su için 4186·ln(323,15/353,15) ≈ −372 J/K. Toplam ≈ +36 J/K'dir. Soğuk suyun kazancı daha büyüktür, çünkü aynı ısı daha düşük sıcaklıkta aktarılır (dS = dQ/T).

Yalıtılmış sistemde iç enerji korunur; süreç kendiliğinden ve tersinmezdir. **Doğru cevap: B.**
:::

### Üçüncü yasa

Nernst-Planck ifadesine göre mükemmel bir kristalin entropisi mutlak sıfıra yaklaşırken sıfıra yaklaşır; eşdeğer olarak mutlak sıfıra sonlu sayıda adımla ulaşılamaz. Bunun bir sonucu, katıların öz ısılarının çok düşük sıcaklıklarda sıfıra gitmesidir (Debye T³ yasası).

**Sınav ipucu:** "Bu makine mümkün mü?" sorularında iki kontrol yapın: birinci yasa (W ≤ Q_h, enerji dengesi) ve ikinci yasa (η ≤ 1 − T_s/T_h ya da evrenin entropi değişimi ≥ 0). İkisinden birini çiğneyen iddia gerçekleştirilemez.

## 9. Öğretimde Kavram Yanılgıları

Isı ve sıcaklık, fen eğitiminde en çok kavram yanılgısı belirlenen konulardandır. Öğretmen adaylarının bilmesi gereken başlıca yanılgılar:

- **Isı ile sıcaklığı aynı sanmak:** Büyük bir göl ile bir bardak su aynı sıcaklıkta olabilir ama aktarabilecekleri ısı çok farklıdır. Sıcaklık yoğun (intensive), iç enerji kapsamlı (extensive) bir niceliktir.
- **"Isı bir maddedir, cisimlerin içinde bulunur"** (kalorik kuramının izleri): Isı bir enerji aktarımıdır; cisimde bulunan iç enerjidir.
- **"Metal tahtadan daha soğuktur":** Aynı ortamdaki cisimler ısıl dengededir; metal, ısıyı elden daha hızlı ilettiği için soğuk hissedilir.
- **"Kazak bizi ısıtır":** Kazak ısı üretmez; vücuttan çevreye ısı aktarımını yavaşlatır. Aynı kazak bir buz kalıbının erimesini de yavaşlatır.
- **"Kaynayan suyun sıcaklığı ısıtmaya devam edildikçe artar":** Kaynama süresince sıcaklık sabit kalır; verilen enerji hal değişimine harcanır.
- **"Kaldırma kuvveti cismin ağırlığına ya da yoğunluğuna bağlıdır":** Kaldırma kuvveti yalnız batan hacim ve akışkan yoğunluğuna bağlıdır.
- **"Derin ama dar kapta basınç küçüktür":** Basınç kabın genişliğine değil derinliğe bağlıdır.

Bu yanılgılara karşı tahmin-gözlem-açıklama etkinlikleri, termometreyle ölçüm yaparak duyusal algıyı sınama, kavram karikatürleri ve analojiler (ısı akışını su akışına benzetmek, sınırlarıyla birlikte) etkilidir. Kavramsal değişim modeline göre öğrenci önce mevcut düşüncesinden hoşnutsuz kalmalı, ardından yeni açıklamayı anlaşılır, akla yatkın ve verimli bulmalıdır.

:::ornek Örnek 15 — Kazak ve buz
Bir öğretmen iki özdeş buz kalıbından birini yün bir kazağa sarıyor, diğerini açıkta bırakıyor ve öğrencilerden hangisinin önce eriyeceğini tahmin etmelerini istiyor. Öğrencilerin çoğu kazağa sarılı buzun önce eriyeceğini söylüyor. Bu etkinlikte öğretmenin hedeflediği temel kavramsal değişim hangisidir?

A) Kazağın kendi ısısını ürettiği düşüncesinden, kazağın ısı aktarımını yavaşlatan bir yalıtkan olduğu düşüncesine geçiş
B) Buzun erime ısısının ezberlenmesi
C) Isının sıcaktan soğuğa aktığı düşüncesinden vazgeçilmesi
D) Yünün iletken olduğunun gösterilmesi
E) Sıcaklık birimlerinin dönüştürülmesi
---
Öğrencilerin tahmini "kazak ısıtır" yanılgısına dayanır. Gözlemde kazaklı buz daha geç erir; çünkü kazak, oda havasından buza ısı aktarımını yavaşlatır. Bu çatışma, kazağın ısı kaynağı değil yalıtkan olduğu fikrini akla yatkın kılar ve tahmin-gözlem-açıklama yapısındadır.

Isının sıcaktan soğuğa akması doğru bir ilkedir; vazgeçilmesi istenmez. Yün iletken değil yalıtkandır. **Doğru cevap: A.**
:::

**Sınav ipucu:** Alan eğitimi sorularında öğrencinin yanılgısını ortaya çıkaran ve onu gözlemle sınayan etkinlik doğru seçenektir; "tanımı tekrar anlatmak" ya da "formülü ezberletmek" seçenekleri çoğunlukla çeldiricidir.

## 10. Özet Tablo

| Kavram | Temel bağıntı |
|---|---|
| Hidrostatik basınç | P = P₀ + ρgh |
| Kaldırma kuvveti | F_k = ρ_akışkan·V_batan·g |
| Süreklilik | A₁v₁ = A₂v₂ |
| Bernoulli | P + ½ρv² + ρgh = sabit |
| Genleşme | ΔL = L₀αΔT; β ≈ 3α |
| Isı | Q = mcΔT; Q = mL |
| İletim ve ışınım | P = kAΔT/L; P = eσAT⁴ |
| İdeal gaz | PV = nRT = NkT |
| Kinetik teori | ⟨E_k⟩ = (3/2)kT; v_rms = √(3RT/M) |
| Birinci yasa | ΔU = Q − W |
| Carnot verimi | η = 1 − T_s/T_h |
| Soğutucu / ısı pompası | COP = T_s/(T_h − T_s); T_h/(T_h − T_s) |
| Entropi | ΔS = ∫dQ_tersinir/T; yalıtılmış sistemde ΔS ≥ 0 |

:::akilda Akılda kalsın
- Basınç derinliğe bağlıdır, kabın biçimine değil.
- Kaldırma kuvveti batan hacme ve akışkan yoğunluğuna bağlıdır.
- Hız artınca statik basınç azalır (Bernoulli).
- Suyun en yoğun olduğu sıcaklık yaklaşık 4 °C'dir.
- Hal değişiminde sıcaklık sabittir; kalorimetride ağırlık ısı sığasıdır.
- Işınım boşlukta da olur; güç T⁴ ile artar.
- Adyabatik: Q = 0 (sıcaklık değişir); izotermal: ΔT = 0 (ısı alışverişi olur).
- Carnot verimi sınırdır; evrenin entropisi azalmaz.
- Termodinamik hesaplarda sıcaklık daima kelvindir.
:::

**Sınav ipucu:** Tablodaki her bağıntının birimlerini kontrol ederek ezberleyin; birim analizi, seçeneklerdeki 10 kat ve 1000 kat çeldiricilerini hızla elemenizi sağlar.

## 11. Sınava Hazırlık: Soru Tipleri ve Stratejiler

ÖABT'de bu konudan gelen sorular şu kalıplarda toplanır:

1. **Hidrostatik ve kaldırma işlemleri:** Katmanlı sıvılar, U borusu, yüzen cisimde batan kesir, görünür ağırlık. Strateji: aynı düzeydeki noktaların basınç eşitliğini ve yüzen cisimde F_k = ağırlık eşitliğini kullanın.
2. **Bernoulli ve süreklilik:** Daralan boru, Torricelli, venturi, Pitot. Strateji: önce süreklilikle hızları, sonra Bernoulli ile basınç farkını bulun.
3. **Kalorimetri ve hal değişimi:** Buz-su, buhar-su, metal-su karışımları. Strateji: eşik ısısı kontrolü, ardından alınan = verilen.
4. **Isı aktarımı:** Seri duvarlar, Stefan-Boltzmann oranları, Wien yasası, termos ve sera örnekleri.
5. **Kinetik teori:** v_rms oranları, ortalama kinetik enerji, eş bölüşüm ve γ değerleri.
6. **Süreç ve P–V diyagramı:** Dört temel süreçte Q, W, ΔU; çevrimde net iş = alan. Strateji: hangi niceliğin sıfır olduğunu yazın.
7. **Makine ve entropi:** Carnot verimi, COP, "bu makine mümkün mü?", entropi değişimi. Strateji: kelvin kullanın; iki yasayı ayrı ayrı sınayın.
8. **Kavramsal öncüllü sorular:** Termodinamiğin dört yasasının ifadeleri, faz diyagramı, suyun anormal genleşmesi.
9. **Alan eğitimi:** Isı-sıcaklık yanılgıları, yanılgıyı ortaya çıkaran etkinlik, kavramsal değişim.

:::dikkat Sık yapılan hata
Termodinamik oranlarda (Carnot verimi, COP, ideal gaz yasası, v_rms, Stefan-Boltzmann, entropi) Celsius kullanmak sonucu tamamen değiştirir. Örneğin 27 °C ve 127 °C arasındaki Carnot verimi %79 değil, 1 − 300/400 = %25'tir. Yalnız sıcaklık farkı (ΔT) içeren bağıntılarda (Q = mcΔT, ΔL = L₀αΔT, Fourier yasası) Celsius ve kelvin aynı sonucu verir.
:::

**Sınav ipucu:** Seçeneklerde birbirinin tam 10, 100 ya da 1000 katı olan değerler görürseniz birim dönüşümü tuzağı vardır (cm–m, L–m³, g–kg, kJ–J); işlem yapmadan önce tüm değerleri SI birimlerine çevirin.

:::dayanak Kaynak ve dayanak
- Serway, R. A. ve Jewett, J. W. Fen ve Mühendislik için Fizik, Cilt 1–2 (akışkanlar mekaniği; sıcaklık; ısı ve termodinamiğin birinci yasası; gazların kinetik teorisi; ısı makineleri, entropi ve termodinamiğin ikinci yasası).
- Halliday, D., Resnick, R. ve Walker, J. Fiziğin Temelleri (akışkanlar; sıcaklık, ısı ve termodinamiğin birinci yasası; gazların kinetik teorisi; entropi ve ikinci yasa).
- Zemansky, M. W. ve Dittman, R. H. Heat and Thermodynamics (termodinamik yasaları, faz diyagramları, üçüncü yasa).
- Posner, G. J., Strike, K. A., Hewson, P. W. ve Gertzog, W. A. (1982). Accommodation of a scientific conception: Toward a theory of conceptual change. Science Education, 66(2), 211–227.
- Isı ve sıcaklık kavram yanılgıları üzerine fen eğitimi alanyazını.
- ÖSYM KPSS ÖABT Fizik ve Fen Bilimleri testleri alan bilgisi kapsamı (madde ve özellikleri, ısı ve termodinamik). Örnekler bu anlatım için özgün olarak hazırlanmıştır.
:::
