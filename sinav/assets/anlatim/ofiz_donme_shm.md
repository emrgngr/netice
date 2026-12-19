:::bilgi Bu konuda neler öğreneceksiniz?
- Açısal kinematiği ve dönme ile öteleme büyüklükleri arasındaki karşılıkları
- Eylemsizlik momentini, sık kullanılan cisimlerin I değerlerini ve paralel eksen teoremini
- Torku, Στ = Iα bağıntısını, dönmede iş, güç ve kinetik enerjiyi
- Kaymadan yuvarlanmayı ve yuvarlanma yarışlarını
- Açısal momentumu, korunumunu ve topaçta yalpalamayı
- Newton'un evrensel kütle çekim yasasını, g'nin konuma göre değişimini ve Kepler yasalarını
- Kütle çekim potansiyel enerjisini, yörünge enerjilerini ve kaçış süratini
- Basit harmonik hareketi; yay-kütle, basit ve fiziksel sarkaç sistemlerini
- Sönümlü ve zorlanmış salınımları, rezonansı ve ilgili kavram yanılgılarını
:::

Dönme dinamiği, kütle çekimi ve salınımlar ilk bakışta ayrı konular gibi görünse de ortak bir çekirdeğe sahiptir: açısal momentum Kepler'in ikinci yasasını açıklar, kütle çekim potansiyeli yörünge enerjilerini verir, potansiyel enerji minimumu çevresindeki küçük salınımlar ise basit harmonik harekettir. ÖABT Fizik testinde bu konulardan hem doğrudan işlem hem de kavramsal karşılaştırma soruları gelir. Bu anlatım lisans Genel Fizik I düzeyindedir (Serway, Halliday-Resnick-Walker, Young-Freedman). Lagrange ve Hamilton yaklaşımıyla salınımlar analitik mekanik konusunda ayrıca işlenmiştir. Aksi belirtilmedikçe g = 10 m/s² alınacaktır.

## 1. Dönme Kinematiği ve Eylemsizlik Momenti

Sabit bir eksen etrafında dönen katı cismin her noktası aynı açısal konum θ, açısal hız ω = dθ/dt ve açısal ivme α = dω/dt değerlerine sahiptir. Açılar radyanla ölçülür; 1 tur = 2π rad, ve devir/dakika (rpm) cinsinden verilen hız ω = 2π·n/60 ile rad/s'ye çevrilir. Sabit açısal ivmede doğrusal hareket denklemlerinin birebir karşılıkları geçerlidir:

- ω = ω₀ + αt
- θ = ω₀t + ½αt²
- ω² = ω₀² + 2αθ

Eksenden R uzaklıktaki bir noktanın çizgisel sürati v = ωR, teğetsel ivmesi a_t = αR, merkezcil ivmesi a_r = ω²R'dir. Aynı cisim üzerindeki tüm noktaların açısal hızı aynıdır; çizgisel süratleri ise eksene uzaklıkla artar.

:::ornek Örnek 1 — Açısal kinematik
Durgun hâlden sabit açısal ivmeyle hızlanan bir taşlama çarkı 5 s'de 300 devir/dakika hıza ulaşıyor. Çark bu sürede kaç tur atmıştır?

A) 5
B) 10
C) 12,5
D) 25
E) 50
---
Son açısal hız ω = 2π·300/60 = 10π rad/s, açısal ivme α = 10π/5 = 2π rad/s²'dir. Açısal yer değiştirme θ = ½αt² = ½·2π·25 = 25π rad; tur sayısı 25π/2π = 12,5'tir. Kısa yol: ortalama hız (0 + 5 tur/s)/2 = 2,5 tur/s ile 5 s'de 12,5 tur.

25, 25π rad'ı tur sanmaktır; 25 tur ise ortalama yerine son hızla hesaplamaktır. **Doğru cevap: C.**
:::

### Eylemsizlik momenti

Dönme hareketinde kütlenin karşılığı **eylemsizlik momentidir**: I = Σmᵢrᵢ² (sürekli cisimde I = ∫r²dm). I yalnız kütleye değil, kütlenin dönme eksenine göre dağılımına bağlıdır; aynı cisim farklı eksenlere göre farklı I değerlerine sahiptir.

| Cisim (eksen) | Eylemsizlik momenti |
|---|---|
| İnce çember veya ince silindirik kabuk (merkez ekseni) | MR² |
| Dolu disk veya silindir (merkez ekseni) | ½MR² |
| Dolu küre (çap) | (2/5)MR² |
| İnce küresel kabuk (çap) | (2/3)MR² |
| İnce çubuk (merkezden dik) | ML²/12 |
| İnce çubuk (uçtan dik) | ML²/3 |

**Paralel eksen (Steiner) teoremi:** Kütle merkezinden geçen eksene paralel ve ondan d kadar uzaktaki eksen için I = I_km + Md². Bu nedenle paralel eksenler arasında en küçük eylemsizlik momenti kütle merkezinden geçen eksendir. İnce levhalar için ayrıca **dik eksen teoremi** vardır: I_z = I_x + I_y.

:::ornek Örnek 2 — Bileşik cisim
Kütlesi 2 kg, yarıçapı 0,2 m olan düzgün bir diskin kenarına 0,5 kg kütleli küçük bir cisim yapıştırılıyor. Sistemin diskin merkez eksenine göre eylemsizlik momenti kaç kg·m²'dir?

A) 0,02
B) 0,04
C) 0,06
D) 0,08
E) 0,1
---
Disk için ½MR² = ½·2·0,04 = 0,04 kg·m²; kenardaki noktasal kütle için mR² = 0,5·0,04 = 0,02 kg·m². Eylemsizlik momentleri aynı eksene göre toplanabilir: I = 0,06 kg·m².

0,1 kg·m² diski çember (MR²) gibi almaktır; 0,04 ise eklenen kütleyi unutmaktır. **Doğru cevap: C.**
:::

**Sınav ipucu:** Eylemsizlik momenti tablosundaki katsayıları (1, 1/2, 2/5, 2/3, 1/12, 1/3) ezberleyin; yuvarlanma, makara ve fiziksel sarkaç sorularının tamamı bu katsayılara dayanır.

## 2. Tork, Dönme Dinamiği ve Dönme Enerjisi

**Tork**, kuvvetin döndürme etkisidir: τ = r × F, büyüklüğü τ = rF·sinθ = F·d (d: kuvvet kolu). Tork, r ve F'nin oluşturduğu düzleme diktir; yönü sağ el kuralıyla bulunur. Sabit eksen etrafında dönme için Newton'un ikinci yasası:

Στ = I·α

Dönme hareketinde iş W = ∫τ dθ, güç P = τ·ω, kinetik enerji K = ½Iω²'dir. Doğrusal hareketle karşılıkları ezberlemek pek çok bağıntıyı kendiliğinden verir:

| Öteleme | Dönme |
|---|---|
| x, v, a | θ, ω, α |
| m | I |
| F = ma | τ = Iα |
| p = mv | L = Iω |
| K = ½mv² | K = ½Iω² |
| P = F·v | P = τ·ω |

### Kütleli makara problemleri

Makaranın kütlesi ihmal edilmezse ipin iki tarafındaki gerilmeler farklıdır; farkları makarayı döndüren torku oluşturur. Her cisim için ayrı denklem yazılır ve ip kaymıyorsa a = αR bağlantısı kullanılır. Disk biçimli makara, ivme denkleminin paydasına I/R² = M/2 kadar "etkin kütle" ekler.

:::ornek Örnek 3 — Kütleli makaralı Atwood düzeneği
Kütlesi 2 kg olan düzgün disk biçimli bir makaradan geçen ipin uçlarına 3 kg ve 1 kg kütleli cisimler asılıdır. İp kaymıyor ve makara mili sürtünmesiz olduğuna göre cisimlerin ivmesi kaç m/s²'dir? (g = 10 m/s²)

A) 2
B) 4
C) 5
D) 6,7
E) 10
---
Cisimler için 3g − T₁ = 3a ve T₂ − 1g = 1a; makara için (T₁ − T₂)R = ½MR²·(a/R) ⇒ T₁ − T₂ = a. Toplanınca (3 − 1)g = (3 + 1 + 1)a ⇒ a = 20/5 = 4 m/s².

5 m/s² makara kütlesini ihmal etmektir. Gerilmeler T₁ = 18 N ve T₂ = 14 N'dur; farkları (4 N) makarayı hızlandırır. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata
Kütleli makarada ipin iki ucundaki gerilmeleri eşit almak yanlıştır; eşit olsalardı makaraya net tork etki etmez ve makara hızlanamazdı. Gerilmeler yalnız makara kütlesi ihmal edildiğinde ya da ip makara üzerinde sürtünmesiz kaydığında eşittir.
:::

**Sınav ipucu:** Dönme problemlerinde her cisim için ayrı bir serbest cisim diyagramı çizin ve kısıt bağıntısını (a = αR) yazın; bilinmeyen sayısı kadar denklem kurulunca gerilmeler toplamayla kolayca yok edilir.

## 3. Yuvarlanma

Kaymadan yuvarlanan bir cisimde kütle merkezinin sürati ile açısal hız arasında v = ωR bağı vardır. Hareket, kütle merkezinin ötelenmesi ile kütle merkezi etrafındaki dönmenin toplamıdır. Bu yüzden zemine değen noktanın anlık hızı sıfır, en üst noktanınki 2v'dir. Toplam kinetik enerji:

K = ½mv² + ½Iω² = ½mv²·(1 + I/mR²)

Eğik düzlemden h yüksekliğinden durgun hâlde bırakılan yuvarlanan cismin tabandaki sürati v = √(2gh/(1 + I/mR²))'dir. I/mR² oranı küçüldükçe cisim hızlanır: dolu küre (2/5) en hızlı, dolu silindir (1/2), boş küre (2/3), çember (1) en yavaştır. Kütle ve yarıçap sadeleştiği için büyük ya da küçük, ağır ya da hafif dolu küreler aynı anda varır.

Kaymadan yuvarlanmada statik sürtünme kuvveti etki eder ama temas noktası kaymadığı için **iş yapmaz**; mekanik enerji korunur. Statik sürtünme yalnızca enerjiyi öteleme ve dönme arasında paylaştırır.

:::ornek Örnek 4 — Yuvarlanan küre
İçi dolu düzgün bir küre, 1,75 m yüksekliğindeki eğik düzlemin tepesinden durgun hâlde bırakılıyor ve kaymadan yuvarlanıyor. Kürenin tabandaki kütle merkezi sürati kaç m/s'dir? (g = 10 m/s²)

A) 4
B) 5
C) 5,9
D) 6,5
E) 7
---
Dolu kürede I/mR² = 2/5, dolayısıyla mgh = ½mv²(1 + 2/5) = (7/10)mv². v² = 10gh/7 = 10·10·1,75/7 = 25 ⇒ v = 5 m/s.

5,9 m/s, kaymadan inen blok gibi √(2gh) = √35 almaktır. Kürenin enerjisinin 2/7'si dönmeye gittiği için sürati daha küçüktür. **Doğru cevap: B.**
:::

**Sınav ipucu:** Yuvarlanma yarışı sorularında hesap yapmayın; I/mR² katsayısını karşılaştırın. Katsayı küçükse cisim önce varır; "aynı anda varırlar" seçeneği yalnız aynı tür cisimler için doğrudur.

## 4. Açısal Momentum ve Korunumu

Bir parçacığın bir noktaya göre **açısal momentumu** L = r × p'dir; sabit eksen etrafında dönen katı cisim için L = Iω. Dönme için Newton'un ikinci yasasının genel biçimi:

Στ_dış = dL/dt

Dış tork sıfırsa açısal momentum korunur: I₁ω₁ = I₂ω₂. Patencinin kollarını çekince hızlanması, dalgıcın toplanarak takla sayısını artırması, dönen tabureye oturup ağırlıkları göğsüne çeken kişinin hızlanması ve nötron yıldızlarının çok hızlı dönmesi bu ilkeyle açıklanır.

Açısal momentum korunurken kinetik enerjinin korunması gerekmez: K = L²/(2I) olduğundan I azalınca K artar; artışın kaynağı kasların yaptığı iştir. Tersine, dönen bir disk üzerine düşen ikinci disk yapıştığında açısal momentum korunur, kinetik enerji ise azalır (dönmeli yapışmalı çarpışma).

:::ornek Örnek 5 — Döner platformda çocuk
Eylemsizlik momenti 120 kg·m² olan yatay bir döner platform 1 rad/s açısal hızla serbestçe dönerken, 30 kg kütleli bir çocuk platformun merkezden 2 m uzaktaki kenarından merkezine yürüyor. Çocuk merkeze ulaştığında platformun açısal hızı kaç rad/s olur? (Çocuk noktasal kabul edilir; mil sürtünmesiz.)

A) 0,5
B) 1
C) 1,5
D) 2
E) 4
---
Başlangıçta toplam eylemsizlik momenti 120 + 30·2² = 240 kg·m², merkezde ise 120 kg·m²'dir (çocuğun katkısı sıfır). Açısal momentum korunumu: 240·1 = 120·ω ⇒ ω = 2 rad/s.

0,5 rad/s oranı ters kurmaktır. Kinetik enerji 120 J'den 240 J'e çıkar; çocuk merkeze yürürken merkezcil kuvvete karşı iş yapar. **Doğru cevap: D.**
:::

### Doğrusal hareketten dönmeye: çubuğa çarpan cisim

Merkezinden geçen bir mil etrafında dönebilen çubuğa çarpan bir cisimde mil dış kuvvet uyguladığı için doğrusal momentum korunmaz; ama milin bu eksene göre torku sıfır olduğundan **mile göre açısal momentum** korunur. Çarpan cismin açısal momentumu L = m·v·d (d: hız doğrultusunun mile dik uzaklığı) ile hesaplanır.

:::ornek Örnek 6 — Çubuğa yapışan macun
Uzunluğu 1 m, kütlesi 0,3 kg olan ince düzgün bir çubuk, merkezinden geçen düşey sürtünmesiz mil etrafında yatay düzlemde dönebilmektedir ve başlangıçta durgundur. 0,1 kg kütleli bir macun parçası, çubuğa dik ve yatay doğrultuda 10 m/s süratle gelip çubuğun bir ucuna yapışıyor. Sistemin açısal hızı kaç rad/s olur?

A) 2,5
B) 5
C) 10
D) 20
E) 40
---
Mile göre açısal momentum korunur. İlk açısal momentum m·v·(L/2) = 0,1·10·0,5 = 0,5 kg·m²/s. Son eylemsizlik momenti: çubuk ML²/12 = 0,3/12 = 0,025, macun m(L/2)² = 0,1·0,25 = 0,025; toplam 0,05 kg·m². ω = 0,5/0,05 = 10 rad/s.

20 rad/s macunun eylemsizlik momentini unutmaktır. Doğrusal momentumu korumaya çalışmak yanlıştır, çünkü mil çarpışma sırasında çubuğa kuvvet uygular. **Doğru cevap: C.**
:::

### Topaç ve yalpalama

Hızlı dönen bir topaçta yerçekimi torku açısal momentumun büyüklüğünü değil yönünü değiştirir; topaç ekseni düşey eksen etrafında yavaşça döner. Bu hareket **yalpalama (presesyon)** olarak adlandırılır ve açısal hızı Ω = mgr/(Iω)'dir. Topaç ne kadar hızlı dönerse yalpalama o kadar yavaştır. Dünya'nın ekseninin yaklaşık 26 000 yıllık dönemle yalpalaması da (ekinoksların gerilemesi) Ay ve Güneş'in basık Dünya'ya uyguladığı torkun sonucudur.

**Sınav ipucu:** "Mil", "eksen", "döner platform" görüldüğünde doğrusal momentumu değil, mile göre açısal momentumu koruyun; enerjinin korunup korunmadığını ise sürecin yapışmalı mı yoksa kas işi içeren mi olduğuna bakarak ayrıca değerlendirin.

## 5. Evrensel Kütle Çekimi

Newton'un evrensel kütle çekim yasasına göre iki noktasal kütle birbirini

F = G·m₁m₂/r²

büyüklüğünde bir kuvvetle çeker; G ≈ 6,67 × 10⁻¹¹ N·m²/kg²'dir. Küresel simetrik bir cisim, dışındaki bir noktaya, tüm kütlesi merkezinde toplanmış gibi etki eder (Newton'un kabuk teoremi). Küresel bir kabuğun içindeki bir noktaya net çekim kuvveti ise sıfırdır.

### Çekim ivmesinin değişimi

- Yüzeyde: g = GM/R². Bu bağıntı GM = gR² kısaltmasını verir.
- Yüzeyden h yükseklikte: g' = GM/(R + h)²; h = R'de g/4.
- Homojen bir kürenin içinde, merkezden r uzaklıkta: g' = g·r/R (yalnız içerideki kütle etkir); merkezde sıfır.
- Aynı yoğunluktaki gezegenlerde g = (4/3)πGρR, yani g ∝ R.

:::ornek Örnek 7 — Başka bir gezegen
Kütlesi Dünya'nınkinin 2 katı, yarıçapı Dünya'nınkinin 2 katı olan bir gezegenin yüzeyinde çekim ivmesi kaç m/s²'dir? (Dünya'da g = 10 m/s²)

A) 2,5
B) 5
C) 10
D) 20
E) 40
---
g ∝ M/R² olduğundan g' = 10·2/2² = 5 m/s². Bu gezegende basit sarkacın periyodu √2 katına çıkar, yay-kütle sisteminin periyodu değişmez.

20 m/s² karesini almayı unutup M/R yazmaktır; 2,5 m/s² ise kütle artışını görmezden gelmektir. **Doğru cevap: B.**
:::

### Kepler yasaları

Kepler, Tycho Brahe'nin gözlemlerinden üç yasa çıkarmıştır; Newton bunları kütle çekim yasasından türetmiştir:

1. **Yörüngeler yasası:** Gezegenler, odaklarından birinde Güneş bulunan elips yörüngelerde dolanır.
2. **Alanlar yasası:** Gezegeni Güneş'e birleştiren doğru, eşit zaman aralıklarında eşit alanlar tarar. Bu, merkezî kuvvetin torkunun sıfır olmasından, yani **açısal momentumun korunumundan** kaynaklanır. Sonuç: gezegen günberide (Güneş'e en yakın) en hızlı, günötede (en uzak) en yavaştır; bu iki noktada v·r sabittir.
3. **Periyotlar yasası:** T² ∝ a³ (a: yarı büyük eksen). Dairesel yörünge için Newton'un ikinci yasasından T² = 4π²a³/(GM) elde edilir; oran yalnız merkezdeki kütleye bağlıdır, dolanan cismin kütlesine bağlı değildir.

:::ornek Örnek 8 — Kepler'in üçüncü yasası
Mars'ın Güneş etrafındaki dolanım periyodu yaklaşık 1,88 Dünya yılıdır. Mars'ın yörüngesinin yarı büyük ekseni yaklaşık kaç astronomik birimdir?

A) 0,66
B) 1,37
C) 1,52
D) 1,88
E) 2,58
---
Güneş etrafında dolanan cisimler için T (yıl) ve a (AB) birimlerinde T² = a³'tür. a = T^(2/3) = 1,88^(2/3) ≈ 1,52 AB.

1,37 AB karekökü (T^(1/2)) almak, 2,58 ise T^(3/2) yazıp üsleri ters çevirmektir. 1,88 doğrusal orantıdır. **Doğru cevap: C.**
:::

**Sınav ipucu:** g ve yörünge sorularında G ve M ayrı ayrı verilmemişse GM = gR² yazın; oran sorularında ise yalnız hangi büyüklüğün hangi kuvvetle orantılı olduğunu belirleyip sayıları sadeleştirin.

## 6. Kütle Çekim Potansiyel Enerjisi, Yörüngeler ve Kaçış

Yerden uzak mesafelerde mgh yaklaşımı geçersizdir; kütle çekim potansiyel enerjisi

U = −GMm/r

ile verilir (sonsuzda U = 0). Eksi işaret, sistemin bağlı olduğunu, yani parçacığı sonsuza götürmek için dışarıdan enerji gerektiğini gösterir. Yüzeye yakın küçük h değerlerinde ΔU ≈ mgh olur.

### Dairesel yörünge enerjileri

Kütle çekimi merkezcil kuvveti sağlar: GMm/r² = mv²/r ⇒ v = √(GM/r). Buradan:

- K = GMm/(2r)
- U = −GMm/r = −2K
- E = K + U = −GMm/(2r) = −K

Yüksek yörüngedeki uydu daha yavaş gider (K azalır) ama toplam enerjisi daha büyüktür (daha az negatif). Uyduya yörüngede ileri yönde itki verilirse daha yüksek bir yörüngeye geçer ve sonuçta yavaşlar; bu "uydu paradoksu" sınavlarda sık kullanılır. Hava sürtünmesi ise uydunun enerjisini azaltır, uydu alçalır ve hızlanır.

Yüzeye yakın dairesel yörüngenin sürati √(gR) ≈ 8 km/s, periyodu 2π√(R/g) ≈ 84 dakikadır.

### Kaçış sürati

Bir cismin kütle çekiminden kurtulması için toplam enerjisinin en az sıfır olması gerekir: ½mv² − GMm/R = 0 ⇒ v_kaçış = √(2GM/R) = √(2gR). Dünya için yaklaşık 11,2 km/s'dir ve dairesel yörünge süratinin √2 katıdır. Kaçış sürati cismin kütlesine ve atış doğrultusuna bağlı değildir (hava direnci ihmal edildiğinde). Kaçış sürati ışık hızına eşit olacak kadar küçük yarıçapa sıkışmış kütle, klasik bir benzetmeyle karadeliği betimler (Schwarzschild yarıçapı 2GM/c²).

:::ornek Örnek 9 — Alçak yörünge periyodu
Dünya yüzeyine çok yakın dairesel bir yörüngede dolanan bir uydunun periyodu yaklaşık kaç dakikadır? (g = 10 m/s², R = 6,4 × 10⁶ m, π ≈ 3,14)

A) 24
B) 42
C) 84
D) 168
E) 1440
---
Yüzeye yakın yörüngede mg = mv²/R ⇒ v = √(gR) = 8000 m/s. Periyot T = 2πR/v = 2π√(R/g) = 2·3,14·√(6,4 × 10⁵) = 6,28·800 ≈ 5024 s ≈ 84 dakika.

1440 dakika (24 saat) yer durağan uydunun periyodudur. İlginç biçimde Dünya'nın içinden merkezden geçen bir tünele bırakılan cismin salınım periyodu da yaklaşık 84 dakikadır, çünkü içeride g ∝ r ile basit harmonik hareket oluşur. **Doğru cevap: C.**
:::

:::ornek Örnek 10 — Küçük gezegende kaçış
Yoğunluğu Dünya'nınkine eşit, yarıçapı Dünya yarıçapının yarısı olan bir gezegenden kaçış sürati yaklaşık kaç km/s'dir? (Dünya'dan kaçış sürati 11,2 km/s)

A) 2,8
B) 4,0
C) 5,6
D) 7,9
E) 11,2
---
v_kaçış = √(2GM/R) ve M = ρ(4/3)πR³ olduğundan v_kaçış = R·√((8/3)πGρ); yoğunluk aynıysa kaçış sürati yarıçapla doğru orantılıdır. Yarıçap yarıya inince v = 11,2/2 = 5,6 km/s.

7,9 km/s, kaçış süratinin √R ile orantılı olduğunu sanmaktır (kütleyi sabit tutmak gibi). 2,8 ise R²'yle orantı kurmaktır. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata
"Uzay istasyonunda yerçekimi yoktur" ifadesi yanlıştır. Alçak yörüngede g, yüzey değerinin yaklaşık %90'ıdır; astronotların ağırlıksız hissetmesi, istasyonla birlikte sürekli serbest düşmede olmalarındandır. Benzer biçimde "Uyduya ileri itki verirsek hızlanır" yargısı da yalnız ilk an için doğrudur; yeni ve daha yüksek yörüngede uydu daha yavaştır.
:::

**Sınav ipucu:** Yörünge enerjisi sorularında E = −K ve U = 2E ilişkilerini kullanın; tek bir enerji değeri verildiğinde diğer ikisi hesaplamasız bulunur.

## 7. Basit Harmonik Hareket

Kararlı bir denge noktasından küçük x sapmasında geri çağırıcı kuvvet F = −kx biçimindeyse hareket **basit harmonik harekettir (BHH)**. Newton'un ikinci yasası d²x/dt² = −(k/m)x diferansiyel denklemini verir; çözümü:

x(t) = A·cos(ωt + φ), ω = √(k/m)

A genlik, φ faz sabiti, ω açısal frekanstır; periyot T = 2π/ω, frekans f = 1/T. Hız v = −Aω·sin(ωt + φ), ivme a = −ω²x'tir. Bu yüzden:

- Denge noktasında (x = 0): hız en büyük (Aω), ivme sıfır.
- Uç noktalarda (x = ±A): hız sıfır, ivme en büyük (Aω²).
- Herhangi bir konumda v = ω√(A² − x²).
- Toplam enerji E = ½kA² = ½mω²A² sabittir; x = A/2'de K = 3E/4, K = U olan konum x = A/√2'dir.

BHH, düzgün çembersel hareketin bir çap üzerindeki izdüşümüdür; bu "referans çemberi" yaklaşımı, konumdan konuma geçiş sürelerini hesaplamayı kolaylaştırır: dengeden A/2'ye T/12, A/2'den uca T/6 sürede gidilir.

:::ornek Örnek 11 — Konum denkleminden okuma
Bir cismin konumu x(t) = 0,04·sin(5πt) (SI) bağıntısıyla veriliyor. Aşağıdakilerden hangisi doğrudur?

A) Periyot 5 s'dir.
B) Frekans 2,5 Hz'dir.
C) Genlik 4 m'dir.
D) En büyük sürat 0,2 m/s'dir.
E) t = 0'da cisim uç noktadadır.
---
ω = 5π rad/s olduğundan f = ω/2π = 2,5 Hz ve T = 0,4 s'dir. Genlik 0,04 m = 4 cm'dir. En büyük sürat Aω = 0,04·5π = 0,2π ≈ 0,63 m/s'dir. t = 0'da sin0 = 0 olduğundan cisim denge noktasındadır.

0,2 m/s, π çarpanını unutmaktır; 5 s ise açısal frekansı periyot sanmaktır. **Doğru cevap: B.**
:::

:::ornek Örnek 12 — Ara konumda sürat
Yay sabiti 200 N/m olan yaya bağlı 0,5 kg kütleli cisim 10 cm genlikle salınıyor. Cisim denge noktasından 6 cm uzaktayken sürati kaç m/s'dir?

A) 0,8
B) 1,2
C) 1,6
D) 2,0
E) 2,4
---
ω = √(k/m) = √400 = 20 rad/s. v = ω√(A² − x²) = 20·√(0,01 − 0,0036) = 20·0,08 = 1,6 m/s. Enerjiyle de aynı sonuç çıkar: ½kA² − ½kx² = ½·200·(0,0064) = 0,64 J = ½·0,5·v² ⇒ v = 1,6 m/s.

2,0 m/s en büyük süratidir (Aω); 0,8 m/s ise ω·(A − x) gibi doğrusal bir hatadır. **Doğru cevap: C.**
:::

### Yay sistemleri

Yay-kütle sisteminde T = 2π√(m/k)'dir; periyot genlikten ve g'den bağımsızdır. Düşey yayda yerçekimi yalnız denge konumunu x₀ = mg/k kadar kaydırır; periyot T = 2π√(x₀/g) olarak da yazılabilir. Seri bağlı yaylarda 1/k_eş = 1/k₁ + 1/k₂ (sistem yumuşar), paralel bağlı yaylarda k_eş = k₁ + k₂'dir (sistem sertleşir). Bir yay ikiye kesilirse her parçanın yay sabiti 2k olur.

### Sarkaçlar

**Basit sarkaç:** Küçük açılarda sinθ ≈ θ yaklaşımıyla T = 2π√(L/g). Periyot kütleden bağımsızdır; bu, ağırlığı belirleyen kütle çekim kütlesi ile eylemsizlik kütlesinin eşit olmasının sonucudur. Büyük açılarda periyot biraz uzar. İvmeli çerçevede g yerine etkin çekim ivmesi kullanılır: yukarı ivmeli asansörde g + a, aşağı ivmelide g − a, yatay ivmeli araçta √(g² + a²).

**Fiziksel sarkaç:** Kütle merkezi dönme ekseninden d uzaklıkta olan katı cisim için T = 2π√(I/(mgd)). Eşdeğer basit sarkaç uzunluğu I/(md)'dir; uçtan asılı çubukta 2L/3, çivi üzerinde asılı çemberde 2R'dir.

:::ornek Örnek 13 — Çiviye asılı çember
Yarıçapı 0,2 m olan ince bir çember, duvardaki bir çiviye asılı olarak kendi düzleminde küçük salınımlar yapıyor. Salınım periyodu kaç s'dir? (g = 10 m/s²)

A) 0,2π
B) 0,4π
C) 0,2π√2
D) 0,8π
E) π
---
Çivi çemberin kenarındadır; paralel eksen teoremiyle I = MR² + MR² = 2MR² ve d = R. T = 2π√(2MR²/(MgR)) = 2π√(2R/g) = 2π√(0,04) = 0,4π s ≈ 1,26 s.

0,2π√2 s, I'yı MR² alıp paralel eksen terimini unutmaktır. Eşdeğer basit sarkaç uzunluğu 2R = 0,4 m'dir. **Doğru cevap: B.**
:::

:::ornek Örnek 14 — Dağdaki sarkaçlı saat
Deniz seviyesinde doğru çalışan sarkaçlı bir duvar saati yüksek bir dağın tepesine götürülüyor. Sıcaklık değişimi ihmal edildiğine göre aşağıdakilerden hangisi doğrudur?

A) g azaldığı için periyot kısalır ve saat ileri gider.
B) g azaldığı için periyot uzar ve saat geri kalır.
C) Periyot kütleye bağlı olduğundan değişmez.
D) Saat yay-kütle sistemi gibi davranır ve etkilenmez.
E) g artar ve saat geri kalır.
---
Yükseklik arttıkça g = GM/(R + h)² azalır. T = 2π√(L/g) olduğundan periyot uzar; saat her salınımı bir "tık" saydığı için daha az tık atar ve geri kalır. Saati düzeltmek için sarkaç kısaltılmalıdır.

Sarkaç periyodu kütleden bağımsızdır; yay-kütle sistemi (örneğin balans yaylı kol saati) ise g'den etkilenmez. **Doğru cevap: B.**
:::

**Sınav ipucu:** Periyot sorularında önce "geri çağırıcı kuvvetin kaynağı ne?" diye sorun: yay ise g'ye bağlı değil, yerçekimi ise kütleye bağlı değil. İvmeli ortamlarda yalnız sarkaç etkilenir.

## 8. Sönümlü ve Zorlanmış Salınımlar

Gerçek osilatörlerde sürtünme ve direnç enerjiyi azaltır. Hızla orantılı direnç kuvveti (F = −bv) varken hareket denklemi m·x'' + b·x' + kx = 0 olur. Sönüm oranına göre üç durum vardır:

- **Hafif (zayıf) sönüm:** Genlik A(t) = A₀·e^(−bt/2m) ile üstel azalır; salınım frekansı ω₀'dan biraz küçüktür. Enerji genliğin karesiyle orantılı olduğu için genlikten iki kat hızlı azalır.
- **Kritik sönüm:** Sistem salınım yapmadan, olası en kısa sürede dengeye döner. Otomobil amortisörleri, ölçü aletlerinin ibreleri ve kapı kapatıcılar bu duruma ayarlanır.
- **Aşırı sönüm:** Salınım olmaz ama dengeye dönüş kritik sönümden yavaştır.

:::ornek Örnek 15 — Genlik ve enerji
Hafif sönümlü bir sarkacın genliği her 4 salınımda %20 azalıyor. 8 salınım sonra mekanik enerjisi başlangıçtakinin yüzde kaçı olur?

A) 36
B) 40
C) 41
D) 60
E) 64
---
4 salınımda genlik 0,8 katına iner; 8 salınımda 0,8² = 0,64 katına. Enerji genliğin karesiyle orantılıdır: (0,64)² ≈ 0,41, yani yaklaşık %41.

%64 genlik oranını enerji oranı sanmaktır; %60 ise azalmayı doğrusal (%20 + %20) kabul etmektir. **Doğru cevap: C.**
:::

### Zorlanmış salınım ve rezonans

Periyodik bir dış kuvvet F₀·cos(ωt) uygulanan sönümlü osilatör, geçici hareket söndükten sonra **zorlayıcı frekansla** salınır. Kararlı durum genliği, ω doğal frekans ω₀ = √(k/m)'ye yaklaştığında en büyük olur; buna **rezonans** denir. Rezonansın özellikleri:

- Sönüm küçükse rezonans tepesi yüksek ve dardır; kalite çarpanı Q = ω₀/Δω büyüktür.
- Sönüm arttıkça tepe alçalır, genişler ve çok az düşük frekansa kayar.
- Rezonansta yer değiştirme kuvvetin 90° gerisindedir, hız kuvvetle aynı fazdadır; bu yüzden dış kuvvet sürekli pozitif iş yapar ve aktarılan güç en büyüktür.
- Düşük frekansta yer değiştirme kuvvetle aynı fazda, yüksek frekansta 180° geridedir.

Salıncağı doğru anda itmek, radyonun istasyon seçmesi (elektriksel rezonans), MR görüntülemede çekirdek spin rezonansı ve askerlerin köprüden geçerken adım uydurmaması rezonansla ilgili tanıdık örneklerdir.

:::ornek Örnek 16 — Rezonans grafiği yorumu
Aynı yay-kütle sistemine iki farklı sönüm katsayısıyla zorlayıcı kuvvet uygulanıyor ve genlik-frekans eğrileri çiziliyor. Eğrilerden biri ω₀ çevresinde yüksek ve dar, diğeri alçak ve geniş bir tepe gösteriyor. Buna göre aşağıdakilerden hangisi doğrudur?

A) Yüksek ve dar tepe, sönümü büyük olan duruma aittir.
B) Alçak ve geniş tepe, kalite çarpanı büyük olan duruma aittir.
C) Yüksek ve dar tepe, sönümü küçük ve kalite çarpanı büyük olan duruma aittir.
D) İki durumda da rezonans frekansı 2ω₀'dır.
E) Sönüm, rezonans genliğini etkilemez.
---
Sönüm küçüldükçe her salınımda kaybedilen enerji azalır; rezonansta genlik büyür ve tepe daralır. Kalite çarpanı Q = ω₀/Δω, dar tepede büyüktür. Rezonans ω ≈ ω₀'da gerçekleşir.

Sönüm ile tepe yüksekliği arasındaki ilişkiyi ters kurmak yaygın bir hatadır. **Doğru cevap: C.**
:::

**Sınav ipucu:** Sönüm sorularında "genlik mi, enerji mi?" ayrımına dikkat edin: enerji oranı daima genlik oranının karesidir. Rezonans sorularında faz bilgisi (yer değiştirme 90° geride) öncüllü sorularda sıkça yanlış öncül olarak kullanılır.

## 9. Öğretimde Kavram Yanılgıları

Dönme, kütle çekimi ve salınım konuları öğrencilerin gündelik deneyimle oluşturduğu güçlü ön kavramlar içerir. Sık karşılaşılan yanılgılar:

- **"Uzayda yerçekimi yoktur; astronotlar bu yüzden süzülür."** Doğrusu sürekli serbest düşmedir.
- **"Mevsimler Dünya'nın Güneş'e uzaklığının değişmesinden olur."** Dünya ocak başında Güneş'e en yakındır; mevsimlerin nedeni eksen eğikliğidir.
- **"Ağır sarkaç daha yavaş (ya da daha hızlı) salınır."** Basit sarkacın periyodu kütleden bağımsızdır.
- **"Dönen cisimde merkezden dışarı doğru gerçek bir kuvvet vardır."** Eylemsiz çerçevede yalnız merkezcil kuvvet vardır; merkezkaç kuvveti dönen çerçevenin sanal kuvvetidir.
- **"Ağır cisimler eğik düzlemden daha hızlı yuvarlanır."** Yuvarlanma süresini kütle değil kütle dağılımı (I/mR²) belirler.

Bu yanılgılara karşı etkili yaklaşımlar; tahmin-gözlem-açıklama etkinlikleri, değişken kontrolüne dayalı sarkaç deneyleri, farklı cisimlerle yuvarlanma yarışları, dönen tabure ve bisiklet tekerleğiyle açısal momentum gösterileri ve simülasyonlardır. Sarkaç deneyi, bilimsel süreç becerilerinden **değişkenleri kontrol etmeyi** öğretmek için klasik bir bağlamdır: periyot üzerinde uzunluk, kütle ve genliğin etkisi her seferinde yalnız biri değiştirilerek incelenmelidir.

:::ornek Örnek 17 — Değişken kontrolü
Bir öğretmen, öğrencilerinden basit sarkacın periyodunun genliğe bağlı olup olmadığını araştıracak bir deney tasarlamalarını istiyor. Aşağıdaki deney tasarımlarından hangisi bu amaca en uygundur?

A) Farklı uzunluk ve kütlelerde sarkaçları aynı genlikle salındırıp periyotları karşılaştırmak
B) Aynı uzunluk ve kütledeki sarkacı farklı küçük genliklerle salındırıp her biri için 10 salınımın süresini ölçmek
C) Tek bir sarkacı bir kez salındırıp tek salınımın süresini ölçmek
D) Farklı genlik ve uzunluklarda salınımları aynı anda değiştirip sonuçları grafiğe dökmek
E) Sarkacın kütlesini artırıp genliği sabit tutmak
---
Genliğin etkisini sınamak için yalnız genlik değiştirilmeli, uzunluk ve kütle sabit tutulmalıdır. Tek salınım yerine 10 salınımın süresini ölçüp 10'a bölmek tepki süresinden kaynaklanan hatayı azaltır. Küçük genlik aralığında periyodun genlikten neredeyse bağımsız olduğu görülür.

Uzunluk ve kütleyi birlikte değiştiren tasarımlar değişken kontrolünü bozar; kütleyi değiştirmek ise başka bir değişkeni sınar. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata
Alan eğitimi sorularında "en iyi deney tasarımı" seçeneği tek bir bağımsız değişkeni değiştiren, diğerlerini sabit tutan ve tekrarlı ölçüm yapan seçenektir. Birden fazla değişkeni aynı anda değiştiren tasarım, sonucu ne kadar ayrıntılı ölçerse ölçsün nedensel bir yargıya izin vermez.
:::

**Sınav ipucu:** Senaryo sorularında yanılgıyı doğrudan sınayan gözlemi (günberinin ocakta olması, kütle değişince periyodun değişmemesi) içeren seçeneği arayın; tanımı tekrarlatmak ya da ezberletmek ÖABT'de genellikle yanlış seçenektir.

## 10. Özet Tablo

| Kavram | Temel bağıntı |
|---|---|
| Açısal-çizgisel | v = ωR; a_t = αR; a_r = ω²R |
| Eylemsizlik momenti | I = Σmr²; I = I_km + Md² |
| Dönme dinamiği | Στ = Iα; P = τω; K = ½Iω² |
| Yuvarlanma | K = ½mv²(1 + I/mR²) |
| Açısal momentum | L = Iω; Στ = dL/dt; τ = 0 ise L sabit |
| Kütle çekimi | F = Gm₁m₂/r²; g = GM/R² |
| Kepler III | T² = 4π²a³/(GM) |
| Yörünge | v = √(GM/r); E = −GMm/2r |
| Kaçış sürati | √(2GM/R) = √(2gR) |
| BHH | ω = √(k/m); v_max = Aω; a_max = Aω²; E = ½kA² |
| Sarkaçlar | 2π√(L/g); 2π√(I/mgd) |
| Sönüm ve rezonans | A ∝ e^(−bt/2m); rezonansta ω ≈ ω₀ |

:::akilda Akılda kalsın
- Dönmenin kütlesi I'dır ve eksene bağlıdır; paralel eksen teoremini unutmayın.
- Yuvarlanmada statik sürtünme iş yapmaz; dolu küre yarışı kazanır.
- Açısal momentum korunurken kinetik enerji değişebilir.
- Kepler II = açısal momentum korunumu; günberide hız en büyük.
- Dairesel yörüngede E = −K, U = 2E; kaçış sürati yörünge süratinin √2 katı.
- Yay periyodu g'ye, sarkaç periyodu kütleye bağlı değildir.
- Enerji oranı = genlik oranının karesi.
- Rezonansta yer değiştirme kuvvetin 90° gerisindedir.
:::

**Sınav ipucu:** Tablodaki bağıntıları ezberlemek yetmez; her birinin geçerlilik koşulunu (küçük açı, kaymadan yuvarlanma, dairesel yörünge, hafif sönüm) da bilin, çünkü öncüllü soruların yanlış öncülleri genellikle bu koşulların ihlalinden çıkar.

## 11. Sınava Hazırlık: Soru Tipleri ve Stratejiler

ÖABT'de bu konudan gelen sorular şu kalıplarda yoğunlaşır:

1. **Eylemsizlik momenti ve tork işlemleri:** Bileşik cisimler, paralel eksen teoremi, kütleli makara. Strateji: katsayıları ezbere bilin; makarada her cisim için ayrı denklem kurun.
2. **Enerji korunumu ile dönme:** Yuvarlanan cisim, eksen etrafında düşen çubuk. Strateji: K = ½mv² + ½Iω² yazın ve v = ωR kısıtını kullanın; çubuğun potansiyel enerji değişimini kütle merkezinin alçalmasıyla hesaplayın.
3. **Açısal momentum korunumu:** Patenci, döner platform, yapışan diskler, çubuğa çarpan cisim. Strateji: eksene göre dış tork olup olmadığını kontrol edin; enerji sorulursa ayrıca hesaplayın.
4. **Kütle çekimi oran soruları:** Farklı gezegenlerde g, kaçış sürati, periyot. Strateji: bağıntıyı orantı biçiminde yazın (g ∝ M/R², v_kaçış ∝ √(M/R), T ∝ √(a³/M)).
5. **Kepler yasaları ve yörünge enerjisi:** Günberi-günöte sürat oranı, yörünge değiştirme enerjisi. Strateji: v·r sabitliği ve E = −GMm/2r.
6. **BHH denklem okuma:** x(t)'den A, ω, T, v_max, a_max. Strateji: ω'yı doğru okuyun (sin(5πt)'de ω = 5π); en büyük hız Aω, ivme Aω².
7. **Periyot karşılaştırmaları:** Seri/paralel yay, ivmeli asansör, başka gezegen. Strateji: geri çağırıcı kuvvetin kaynağını belirleyin.
8. **Sönüm ve rezonans kavramları:** Öncüllü sorularda faz ilişkisi, sönüm türleri, kalite çarpanı.
9. **Alan eğitimi:** Kavram yanılgısını belirleme, yanılgıyı çürüten kanıtı seçme, değişken kontrolü.

:::dikkat Sık yapılan hata
Radyan ile tur ve derece karıştırmak işlem sorularında sık puan kaybettirir. τ = Iα, P = τω, K = ½Iω² ve v = ωR bağıntılarında açısal büyüklükler mutlaka radyan cinsinden olmalıdır; devir/dakika verilmişse önce 2π/60 ile çarpın.
:::

**Sınav ipucu:** Oran sorularında sayısal değerleri en sona bırakın: önce aradığınız büyüklüğü verilenlerin kuvvetleri cinsinden yazın, sonra oranları yerine koyun; bu, hem süre kazandırır hem de birim hatalarını önler.

:::dayanak Kaynak ve dayanak
- Serway, R. A. ve Jewett, J. W. Fen ve Mühendislik için Fizik, Cilt 1 (sabit eksen etrafında dönme; açısal momentum; evrensel kütle çekimi; salınım hareketi).
- Halliday, D., Resnick, R. ve Walker, J. Fiziğin Temelleri, Cilt 1 (dönme; yuvarlanma, tork ve açısal momentum; kütle çekimi; salınımlar).
- Young, H. D. ve Freedman, R. A. Üniversite Fiziği, Cilt 1 (katı cisim dinamiği; kütle çekimi; periyodik hareket).
- Kepler yasalarının Newton mekaniğinden türetilmesi: lisans klasik mekanik ders kitapları (merkezî kuvvet hareketi).
- Fizik ve astronomi eğitiminde kavram yanılgıları alanyazını (mevsimler, ağırlıksızlık, sarkaç periyodu); bilimsel süreç becerileri ve değişken kontrolü.
- ÖSYM KPSS ÖABT Fizik testi alan bilgisi kapsamı (mekanik, kütle çekimi, titreşimler). Örnekler bu anlatım için özgün olarak hazırlanmıştır.
:::
