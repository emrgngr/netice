:::bilgi Bu konuda neler öğreneceksiniz?
- Genelleştirilmiş koordinatlar, kısıtlar ve serbestlik derecesi
- Lagrange fonksiyonu, Euler-Lagrange denklemleri ve Hamilton ilkesi
- Döngüsel koordinatlar, Noether teoremi ve korunum yasaları
- Hamilton fonksiyonu, Legendre dönüşümü, kanonik denklemler ve faz uzayı
- Akışkan statiği: hidrostatik basınç, Pascal ilkesi, manometreler, düzlem yüzeylere etkiyen kuvvet
- Arkhimedes ilkesi, yüzme koşulları ve yüzey gerilimi (kılcallık, Laplace basıncı)
- Süreklilik denklemi, Bernoulli denklemi ve uygulamaları (Torricelli, venturi, Pitot, sifon)
- Viskozite, Poiseuille ve Stokes yasaları, Reynolds sayısı
- Bu konulardaki tipik öğrenci kavram yanılgıları ve öğretim stratejileri
:::

ÖABT Fizik, lisans düzeyinde mekanik bilgisini ölçer. Klasik Mekanik dersinin Lagrange ve Hamilton bölümleri sınavda genellikle "giriş" düzeyinde sorulur: serbestlik derecesi saymak, verilen bir Lagrangian'dan hareket denklemi çıkarmak, korunan momentumu bulmak, Hamilton fonksiyonunu yazmak. Akışkanlar mekaniği ise Genel Fizik düzeyindedir, ancak lise sorularından farklı olarak viskozite, Poiseuille ve Stokes yasaları, Reynolds sayısı, yüzey gerilimi ve düzlem yüzeylere etkiyen hidrostatik kuvvet gibi integral gerektiren konular da işin içine girer. Bu anlatımda her iki alanı, sınavda karşınıza çıkacak soru tiplerini göz önünde tutarak işliyoruz.

## 1. Genelleştirilmiş Koordinatlar ve Kısıtlar

Newton mekaniğinde her parçacık için kartezyen koordinatlarda F = ma yazılır ve kısıt kuvvetleri (ip gerilmesi, yüzeyin tepki kuvveti, çubuk kuvveti) bilinmeyen olarak denklemlere girer. Analitik mekanik ise sistemi, onu tam olarak belirleyen en az sayıda bağımsız değişkenle tanımlar. Bu değişkenlere **genelleştirilmiş koordinatlar** (q₁, q₂, …, qₙ) denir; açı, uzunluk, yay uzunluğu ya da başka herhangi bir nicelik olabilirler.

### Kısıtlar ve serbestlik derecesi

Koordinatlar arasındaki zorunlu ilişkilere **kısıt** denir. f(r₁, r₂, …, t) = 0 biçiminde yazılabilen kısıtlar **holonom** kısıtlardır: sarkaç ipinin uzunluğunun sabit olması (x² + y² = l²), katı cisimdeki parçacıklar arasındaki uzaklıkların sabit olması gibi. Eşitsizlik ya da hızlara bağlı integrallenemeyen bağıntılarla verilen kısıtlar holonom değildir (örneğin kaba yüzeyde yuvarlanan bir kürenin bazı kısıtları).

Kısıtlar zamanı açıkça içermiyorsa **skleronom**, içeriyorsa **reonom** adını alır. Sabit ω ile döndürülen bir tel üzerinde kayan boncuk reonom kısıta tipik örnektir.

N parçacıklı ve k holonom kısıtlı bir sistemin serbestlik derecesi:

n = 3N − k (düzlemde 2N − k).

| Sistem | Serbestlik derecesi |
|---|---|
| Düzlemde basit sarkaç | 1 |
| Uzayda küresel sarkaç | 2 |
| Düzlemde çift sarkaç | 2 |
| Sabit çember tel üzerindeki boncuk | 1 |
| Katı iki atomlu molekül (rijit) | 5 |
| Uzayda serbest katı cisim | 6 |

:::ornek Örnek 1 — Serbestlik derecesi sayma
Üç boyutlu uzayda, aralarındaki uzaklık sabit tutulan iki noktasal kütleden oluşan rijit bir "halter" serbestçe hareket etmektedir. Sistemin serbestlik derecesi kaçtır?

A) 3
B) 4
C) 5
D) 6
E) 7
---
İki parçacık için 3·2 = 6 koordinat vardır; aralarındaki uzaklığın sabit olması bir holonom kısıttır: 6 − 1 = 5. Bunlar kütle merkezinin 3 öteleme koordinatı ile eksenin yönünü belirten 2 açıdır; eksen etrafındaki dönme noktasal kütleler için anlamsızdır.

D seçeneği halteri genel bir katı cisim gibi saymaktır. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata
Katı cisim "6 serbestlik derecelidir" bilgisi, noktasal kütlelerin doğrusal dizilimi (iki atomlu molekül) için geçerli değildir; orada 5'tir. Ayrıca sabit bir eksen etrafında dönebilen katı cisim (örneğin kapı) yalnız 1 serbestlik derecelidir. Önce kısıtları tek tek sayın, ezberlenmiş sayıyı doğrudan kullanmayın.
:::

**Sınav ipucu:** Serbestlik derecesi sorularında "kartezyen koordinat sayısı − bağımsız kısıt sayısı" hesabını yazın; ardından sonucu, sistemi tanımlamak için gerçekten seçebileceğiniz açı ve uzunlukları sayarak sağlayın.

## 2. Lagrange Formalizmi ve Hamilton İlkesi

### Lagrange fonksiyonu

Korunumlu kuvvetlerin etkisindeki bir sistem için Lagrange fonksiyonu kinetik ve potansiyel enerjinin farkıdır:

L(q, q̇, t) = T − V.

Hamilton ilkesine göre sistemin t₁ ve t₂ arasındaki gerçek hareketi, eylem integralini

S = ∫ L dt

durağan kılar (δS = 0). Varyasyon hesabı bu koşulu her genelleştirilmiş koordinat için **Euler-Lagrange denklemine** dönüştürür:

d/dt (∂L/∂q̇ᵢ) − ∂L/∂qᵢ = 0.

Bu yaklaşımın gücü, kısıt kuvvetlerinin uygun koordinat seçimiyle denklemlerden kendiliğinden düşmesidir. Ayrıca L skaler bir niceliktir; vektör bileşenleriyle uğraşmadan, yalnız enerjileri doğru yazarak hareket denklemine ulaşılır.

### Uygulama adımları

1. Serbestlik derecesini belirleyip genelleştirilmiş koordinatları seçin.
2. T'yi bu koordinatlar ve türevleri cinsinden yazın (kutupsal koordinatta v² = ṙ² + r²θ̇²).
3. V'yi yazın (yerçekimi, yay).
4. L = T − V kurup her koordinat için Euler-Lagrange denklemini uygulayın.

:::ornek Örnek 2 — Eğik düzlemde yuvarlanan silindir
Kütlesi m, yarıçapı R olan dolu bir silindir (I = ½mR²), eğim açısı 30° olan eğik düzlemde kaymadan yuvarlanmaktadır. Genelleştirilmiş koordinat olarak eğik düzlem boyunca aşağı yer değiştirme x seçiliyor. Silindirin kütle merkezinin ivmesi kaç m/s²'dir? (g = 10 m/s²)

A) 5
B) 2,5
C) 3,3
D) 6,7
E) 10
---
Kaymadan yuvarlanma kısıtı ω = ẋ/R'dir. T = ½mẋ² + ½Iω² = ½(m + I/R²)ẋ² = ¾mẋ², V = −mgx·sin30°. Euler-Lagrange denklemi (3/2)m·ẍ = mg·sin30° ⇒ ẍ = (2/3)·10·0,5 ≈ 3,3 m/s².

A seçeneği dönme kinetik enerjisini unutarak kayan blok gibi düşünmektir. Sürtünme kuvveti kısıt kuvveti olarak iş yapmaz ve denkleme hiç girmez. **Doğru cevap: C.**
:::

:::ornek Örnek 3 — Masa üstü blok ve asılı kütle
Sürtünmesiz yatay masadaki 3 kg'lık blok, masanın kenarındaki kütlesiz makaradan geçen iple 2 kg'lık asılı bir kütleye bağlıdır. Lagrange yöntemiyle bulunan ivme kaç m/s²'dir? (g = 10 m/s²)

A) 2
B) 4
C) 5
D) 6,7
E) 10
---
İp gergin olduğundan iki kütle aynı x koordinatıyla tanımlanır: T = ½(3 + 2)ẋ², V = −2·g·x (yalnız asılı kütlenin yüksekliği değişir). L'den 5ẍ = 2·10 ⇒ ẍ = 4 m/s².

D seçeneği paydaya yalnız masadaki kütleyi yazmaktır. İp gerilmesi hiç hesaplanmadan sonuca ulaşıldığına dikkat edin. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata
Euler-Lagrange denkleminde işaret hatası en yaygın hatadır. ∂L/∂q terimi, L = T − V olduğu için −∂V/∂q, yani genelleştirilmiş kuvvet içerir. Sarkaçta V = −mgl·cosθ yazılırsa L'de +mgl·cosθ görünür ve doğru denklem θ̈ + (g/l)sinθ = 0 olur. Potansiyelin sıfır düzeyini değiştirmek (V'ye sabit eklemek) hareket denklemlerini değiştirmez.
:::

**Sınav ipucu:** Lagrange sorularında seçeneklerde genellikle işaret ya da sinüs–kosinüs farkı olan denklemler bulunur. Küçük açı limitinde doğru denklemin bilinen harmonik salınıma (θ̈ = −(g/l)θ) indirgendiğini kontrol etmek, yanlış seçenekleri hızla eler.

## 3. Korunum Yasaları ve Hamilton Formalizmi

### Genelleştirilmiş momentum ve döngüsel koordinat

Her koordinatın **eşlenik (kanonik) momentumu** pᵢ = ∂L/∂q̇ᵢ'dir. Kartezyen koordinatta bu mẋ, açısal koordinatta mr²θ̇ (açısal momentum) olur. L bir koordinatı açıkça içermiyorsa o koordinat **döngüsel** (cyclic, ignorable) adını alır ve Euler-Lagrange denklemi doğrudan dpᵢ/dt = 0 verir: eşlenik momentum korunur.

### Noether teoremi

Emmy Noether'in teoremine göre Lagrangian'ın her sürekli simetrisi bir korunum yasası doğurur:

| Simetri | Korunan nicelik |
|---|---|
| Zaman ötelemesi (L açıkça t içermez) | Enerji (H) |
| Uzayda öteleme | Doğrusal momentum |
| Bir eksen etrafında dönme | O eksene göre açısal momentum |

### Hamilton fonksiyonu ve kanonik denklemler

Hızlar yerine momentumları bağımsız değişken yapan **Legendre dönüşümü** Hamilton fonksiyonunu verir:

H(q, p, t) = Σ pᵢq̇ᵢ − L.

Hamilton'ın kanonik denklemleri:

q̇ᵢ = ∂H/∂pᵢ, ṗᵢ = −∂H/∂qᵢ, ∂H/∂t = −∂L/∂t.

n serbestlik dereceli sistemde Lagrange formalizmi n tane ikinci mertebe, Hamilton formalizmi ise 2n tane birinci mertebe diferansiyel denklem verir. H açıkça zamana bağlı değilse dH/dt = ∂H/∂t = 0 olur ve H korunur.

Kısıtlar skleronom ve V hızdan bağımsız ise T hızların homojen ikinci derece fonksiyonudur; Euler teoremiyle Σpq̇ = 2T olur ve H = T + V, yani toplam mekanik enerjidir. Dönen tel üzerindeki boncukta H korunur ama T + V'ye eşit değildir; bu ayrım lisans düzeyinde sevilen bir sorudur.

### Faz uzayı

(q, p) eksenlerinden oluşan uzaya faz uzayı denir. Sistemin durumu bu uzayda bir noktadır ve zamanla bir eğri çizer. Harmonik osilatörde sabit enerji eğrisi elipstir; elipsin alanı 2πE/ω'dır. Faz yörüngeleri birbirini kesmez, çünkü başlangıç koşulları hareketi tek türlü belirler.

:::ornek Örnek 4 — Kutupsal koordinatta Hamilton fonksiyonu
Merkezî bir V(r) potansiyelinde düzlemsel hareket eden m kütleli parçacık için Hamilton fonksiyonu aşağıdakilerden hangisidir?

A) H = p_r²/(2m) + p_θ²/(2m) + V(r)
B) H = p_r²/(2m) + p_θ²/(2mr²) + V(r)
C) H = p_r²/(2m) + p_θ²/(2mr²) − V(r)
D) H = ½m(ṙ² + r²θ̇²) + V(r)
E) H = p_r²/m + p_θ²/(mr²) + V(r)
---
L = ½m(ṙ² + r²θ̇²) − V(r). Momentumlar p_r = mṙ, p_θ = mr²θ̇. H = p_rṙ + p_θθ̇ − L = p_r²/(2m) + p_θ²/(2mr²) + V(r).

A seçeneği açısal momentumu doğrusal momentum gibi yazmaktır; D sayısal olarak enerjidir ama hızlar cinsinden yazıldığı için Hamilton fonksiyonu değildir. θ, H'de görünmediğinden p_θ korunur. **Doğru cevap: B.**
:::

:::ornek Örnek 5 — Öncüllü: korunum
L = ½m(ẋ² + ẏ² + ż²) − mgz olan bir parçacık için aşağıdakilerden hangileri korunur?
I. p_x
II. p_z
III. Toplam enerji

A) Yalnız I
B) Yalnız III
C) I ve II
D) I ve III
E) I, II ve III
---
x ve y döngüseldir; p_x ve p_y korunur (I doğru). z potansiyelde görünür, ṗ_z = −mg olur (II yanlış). L açıkça zamana bağlı olmadığından H = T + V korunur (III doğru).

E seçeneği her momentumun korunduğu yanılgısıdır. **Doğru cevap: D.**
:::

**Sınav ipucu:** "Hangi nicelik korunur?" sorusunda Lagrangian'a bakıp hangi koordinatın ve zamanın açıkça görünmediğini işaretleyin. Görünmeyen her koordinat bir momentum, görünmeyen zaman ise enerji (H) korunumu demektir.

## 4. Akışkan Statiği: Basınç, Pascal İlkesi ve Manometreler

### Hidrostatik basınç

Durgun bir akışkanda yatay düzeydeki tüm noktalar aynı basınçtadır ve basınç derinlikle

dP/dy = −ρg ⇒ P = P₀ + ρgh

biçiminde artar. Basınç skalerdir; bir yüzeye her zaman dik kuvvet uygular. Hidrostatik basınç kabın biçimine ve sıvı miktarına bağlı değildir; buna **hidrostatik paradoks** denir. Ölçülen basınçtan atmosfer basıncı çıkarılırsa **gösterge (manometrik) basınç** elde edilir.

### Pascal ilkesi

Kapalı ve sıkıştırılamaz bir akışkana uygulanan basınç değişimi, akışkanın her noktasına ve kap çeperlerine azalmadan iletilir. Hidrolik kaldıraçta F₁/A₁ = F₂/A₂ olur; kuvvet büyür, fakat pistonların yer değiştirmeleri alanlarla ters orantılı olduğundan iş kazancı yoktur.

### Barometre ve manometre

Torricelli barometresinde P₀ = ρ_Hg·g·h ve deniz düzeyinde h ≈ 76 cm'dir (1 atm ≈ 1,013 × 10⁵ Pa). Su ile yapılsaydı sütun yaklaşık 10,3 m olurdu. Açık uçlu U-borusu manometresi gazın gösterge basıncını sütun farkı olarak ölçer.

:::ornek Örnek 6 — Açık uçlu manometre
Bir gaz deposuna bağlı açık uçlu cıva manometresinde, açık koldaki cıva düzeyi depoya bağlı koldakinden 15 cm yüksektir. Açık hava basıncı 76 cmHg ise gazın mutlak basıncı kaç cmHg'dir?

A) 15
B) 61
C) 76
D) 91
E) 106
---
Açık koldaki düzey yüksek olduğuna göre gaz cıvayı itmektedir; gaz basıncı açık hava basıncından 15 cmHg büyüktür: 76 + 15 = 91 cmHg.

B seçeneği farkı ters yönde uygulamak, A ise yalnız gösterge basıncını vermektir. **Doğru cevap: D.**
:::

### Düzlem yüzeylere etkiyen kuvvet

Basınç derinlikle değiştiğinden geniş bir yüzeye etkiyen kuvvet integralle bulunur. Genişliği w, derinliği H olan düşey dikdörtgen kapakta:

F = ∫₀ᴴ ρg·y·w dy = ρgwH²/2.

Bileşke kuvvet, üçgen yük dağılımının ağırlık merkezinden, yani yüzeyden 2H/3 derinlikte (tabandan H/3 yükseklikte) etkir. Bu noktaya **basınç merkezi** denir; alan merkezinden daha derindedir.

Küçük yüzeylerde (pencere, lomboz) basınç yaklaşık sabit kabul edilir ve F = P·A yazılır.

:::ornek Örnek 7 — Denizaltı penceresi
Bir denizaltının alanı 0,05 m² olan penceresi 100 m derinliktedir. Deniz suyunun pencereye uyguladığı kuvvetin, içerideki havanın atmosfer basıncında olduğu varsayılarak, net değeri yaklaşık kaç N'dur? (ρ = 1030 kg/m³, g = 10 m/s²)

A) 5,15 × 10³
B) 1,03 × 10⁴
C) 1,03 × 10⁶
D) 5,15 × 10⁶
E) 5,15 × 10⁴
---
İç ve dış atmosfer basınçları birbirini götürür; net kuvveti gösterge basıncı belirler: F = ρgh·A = 1030·10·100·0,05 = 51500 N ≈ 5,15 × 10⁴ N.

C seçeneği gösterge basıncını (1,03 × 10⁶ Pa) kuvvet sanmaktır; alanla çarpılmamıştır. **Doğru cevap: E.**
:::

**Sınav ipucu:** Hidrostatik sorularda önce "mutlak mı, gösterge mi?" sorusunu yanıtlayın; ardından yüzey küçükse P·A, büyük ve düşeyse ortalama basınç × alan (ρgH/2·wH) kullanın.

## 5. Kaldırma Kuvveti ve Yüzey Gerilimi

### Arkhimedes ilkesi

Bir akışkana kısmen ya da tamamen batmış cisme, yer değiştirdiği akışkanın ağırlığına eşit, yukarı yönlü bir kuvvet etkir:

F_k = ρ_akışkan · V_batan · g.

Bu kuvvet, cismin alt ve üst yüzeyleri arasındaki basınç farkının bileşkesidir. Kaldırma kuvvetinin uygulama noktası yer değiştiren akışkanın ağırlık merkezidir (kaldırma merkezi). Yüzen cisimde F_k = G olduğundan batan kesir ρ_cisim/ρ_akışkan'dır. Gemilerin kararlılığı kaldırma merkezi ile ağırlık merkezinin göreli konumuna (metasantr yüksekliği) bağlıdır.

:::ornek Örnek 8 — İki sıvının ara yüzünde yüzme
Yoğunluğu 900 kg/m³ olan küp biçimli bir blok, yoğunluğu 800 kg/m³ olan yağ tabakasının altında bulunan suyun (1000 kg/m³) ara yüzeyinde, tamamı sıvıların içinde olacak şekilde dengededir. Bloğun hacminin kaçta kaçı sudadır?

A) 0,1
B) 0,25
C) 0,5
D) 0,75
E) 0,9
---
Sudaki kesir x olsun. Ağırlık = toplam kaldırma: 900 = 800(1 − x) + 1000x ⇒ 100 = 200x ⇒ x = 0,5.

E seçeneği bloğu yalnız suda yüzüyor sayıp 900/1000 oranını almaktır; üstteki yağ da kaldırma kuvveti uygular. **Doğru cevap: C.**
:::

### Yüzey gerilimi

Sıvı yüzeyindeki moleküller içerideki moleküllerden daha az komşuya sahip olduğundan yüzey, gerilmiş bir zar gibi davranır. Yüzey gerilimi γ, yüzeydeki bir çizginin birim uzunluğuna etkiyen kuvvet (N/m) ya da birim alan başına yüzey enerjisidir (J/m²).

- **Laplace basıncı:** Kavisli yüzeyin iç tarafındaki basınç daha büyüktür. Damla ya da sıvı içindeki kabarcık için ΔP = 2γ/r, iki yüzeyli sabun köpüğü için ΔP = 4γ/r.
- **Kılcallık (Jurin yasası):** h = 2γ·cosθ/(ρgr). Islatan sıvı (su–cam, θ < 90°) yükselir; ıslatmayan sıvı (cıva–cam, θ > 90°) alçalır.
- **Islatma:** Adezyon kohezyondan büyükse sıvı yüzeyi ıslatır ve menisküs içbükey olur.

:::ornek Örnek 9 — Kılcal yükselme
Yüzey gerilimi 0,073 N/m olan su, iç yarıçapı 0,5 mm olan cam kılcal boruda tam ıslatmayla yükselmektedir. Yükselme yaklaşık kaç cm'dir? (ρ = 1000 kg/m³, g = 9,8 m/s²)

A) 3,0
B) 0,75
C) 1,5
D) 6,0
E) 30
---
h = 2γ/(ρgr) = 2·0,073/(1000·9,8·5 × 10⁻⁴) ≈ 0,0298 m ≈ 3,0 cm.

C seçeneği 2 çarpanını unutmak, D ise verilen 0,5 mm'yi çap sanıp yarıçapı 0,25 mm almaktır. **Doğru cevap: A.**
:::

:::dikkat Sık yapılan hata
"Ağır cisimler batar, hafif cisimler yüzer." yanılgısı öğrencilerde çok yaygındır. Yüzmeyi belirleyen kütle değil, cismin ortalama yoğunluğunun akışkanın yoğunluğuna oranıdır; tonlarca çelikten yapılmış gemi, içindeki hava nedeniyle ortalama yoğunluğu sudan küçük olduğu için yüzer. Benzer biçimde kaldırma kuvveti cismin derinliğine değil, batan hacmine bağlıdır.
:::

**Sınav ipucu:** Yüzme sorularında kuvvet dengesini tek denklemle kurun: ağırlık = Σ(ρ_akışkan·V_batan)·g. Birden fazla sıvı varsa her sıvıdaki hacmi ayrı yazın; yüzey gerilimi sorularında tek yüzey mi, iki yüzey mi olduğunu kontrol edin.

## 6. Akışkan Dinamiği: Süreklilik ve Bernoulli Denklemi

### İdeal akış ve akım çizgisi

İdeal akışkan sıkıştırılamaz ve viskozitesizdir. Akış kararlı (laminer) ise akışkan parçacıkları **akım çizgileri** boyunca hareket eder; akım çizgileri birbirini kesmez.

### Süreklilik denklemi

Kütle korunumundan ρ₁A₁v₁ = ρ₂A₂v₂; sıkıştırılamaz akışta A₁v₁ = A₂v₂ = Q (hacimsel debi, m³/s). Kesit daraldıkça hız artar.

### Bernoulli denklemi

Enerji korunumundan, ideal ve kararlı akışta bir akım çizgisi boyunca:

P + ½ρv² + ρgh = sabit.

Terimler birim hacim başına enerjidir: P basınç (akış işi), ½ρv² dinamik basınç, ρgh potansiyel enerji yoğunluğu. Uygulamalar:

- **Torricelli yasası:** Geniş açık depodan, yüzeyin h kadar altındaki delikten çıkış hızı v = √(2gh).
- **Venturi ölçer:** Dar kesitte hız artar, basınç düşer; basınç farkından debi bulunur.
- **Pitot tüpü:** Durgunluk basıncı ile statik basınç farkı ½ρv²'dir.
- **Sifon:** Sıvı, depo yüzeyinden aşağıdaki çıkıştan √(2gΔh) hızla akar; tepe noktasında basınç atmosferin altındadır.
- **Dinamik kaldırma:** Kanadın üstünde hız büyük, basınç küçüktür.

:::ornek Örnek 10 — Yükselen ve daralan boru
Bir binaya su, zemin katta yarıçapı 2 cm olan borudan 1 m/s hızla ve 3,0 × 10⁵ Pa mutlak basınçla girmektedir. Su, 5 m yukarıdaki yarıçapı 1 cm olan boruya ulaştığında basıncı yaklaşık kaç Pa olur? (ρ = 1000 kg/m³, g = 10 m/s²)

A) 2,93 × 10⁵
B) 2,50 × 10⁵
C) 2,08 × 10⁵
D) 3,08 × 10⁵
E) 2,43 × 10⁵
---
Süreklilik: yarıçap yarıya inince hız 4 katına çıkar, v₂ = 4 m/s. Bernoulli: P₂ = P₁ + ½ρ(v₁² − v₂²) − ρgΔh = 3,0 × 10⁵ + ½·1000·(1 − 16) − 1000·10·5 = 3,0 × 10⁵ − 7500 − 50000 = 2,425 × 10⁵ ≈ 2,43 × 10⁵ Pa.

B seçeneği yalnız yükseklik etkisini hesaba katıp hız değişimini unutmaktır; A ise yükseklik etkisini unutmaktır. **Doğru cevap: E.**
:::

:::ornek Örnek 11 — Sifon
Bir sifon, geniş bir kaptaki suyu, kaptaki su yüzeyinden 0,8 m aşağıdaki çıkış ucundan boşaltmaktadır. Çıkış hızı kaç m/s'dir? (g = 10 m/s², sürtünme ihmal)

A) 2
B) 4
C) 2,8
D) 8
E) 16
---
Su yüzeyi ve çıkış ucu açık havadadır; Bernoulli denklemi Torricelli biçimini alır: v = √(2g·0,8) = √16 = 4 m/s. Hortumun ne kadar yükseğe çıktığı hızı etkilemez (yeter ki tepe noktasında basınç buhar basıncının altına düşmesin).

E seçeneği karekök almayı unutmaktır. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata
"Hızlı akan akışkan daha büyük basınç uygular." düşüncesi, hortumdan fışkıran suyun çarptığı yere büyük kuvvet uygulamasından kaynaklanır. Oysa o kuvvet, akış durdurulduğunda momentum değişiminden doğar (durgunluk basıncı). Akış içindeki statik basınç, Bernoulli denklemine göre hızın büyük olduğu yerde küçüktür.
:::

**Sınav ipucu:** Bernoulli sorularında önce sürekliliği uygulayıp bütün hızları bulun, sonra iki noktayı seçip denklemi yazın. Açık havaya açık her yüzeyde P = P₀ yazmak bilinmeyenleri hızla azaltır.

## 7. Viskozite, Poiseuille ve Stokes Yasaları, Reynolds Sayısı

### Newton viskozite yasası

Gerçek akışkanlarda katmanlar arasında iç sürtünme vardır. Paralel katmanlar arasındaki kayma gerilmesi hız gradyanıyla orantılıdır:

τ = F/A = η·(dv/dy).

η dinamik viskozitedir (SI birimi Pa·s; eski birim poise = 0,1 Pa·s). Sıvıların viskozitesi sıcaklık arttıkça azalır, gazlarınki artar. Bu yasaya uyan akışkanlar Newtonsal akışkan adını alır; kan, ketçap, nişasta çözeltisi gibi akışkanlar Newtonsal değildir.

### Poiseuille yasası

Yarıçapı R, uzunluğu L olan bir boruda laminer akışta hız profili paraboliktir (eksende en büyük, çeperde sıfır). Hacimsel debi:

Q = πR⁴ΔP/(8ηL).

Debinin yarıçapın dördüncü kuvvetiyle orantılı olması, damar daralmalarının kan akışını neden bu kadar güçlü etkilediğini açıklar. Elektrikteki Ohm yasasına benzetilerek akış direnci R_akış = 8ηL/(πR⁴) tanımlanır.

:::ornek Örnek 12 — Poiseuille oranı
Aynı basınç farkı altında aynı sıvı, A borusunda ve yarıçapı A'nınkinin 2 katı, uzunluğu da 2 katı olan B borusunda laminer akmaktadır. B'deki debinin A'dakine oranı kaçtır?

A) 1
B) 2
C) 4
D) 8
E) 16
---
Q ∝ R⁴/L ⇒ Q_B/Q_A = 2⁴/2 = 16/2 = 8.

E seçeneği uzunluk etkisini, C ise dördüncü kuvveti kare sanmaktır. **Doğru cevap: D.**
:::

### Stokes yasası ve limit hız

Viskoz bir akışkanda küçük hızla hareket eden r yarıçaplı küreye etkiyen sürtünme kuvveti

F = 6πηrv

dir (düşük Reynolds sayısı koşulu). Akışkan içinde düşen küre, ağırlık = kaldırma + sürtünme olduğunda limit hıza ulaşır:

v_lim = 2r²(ρ_c − ρ_s)g/(9η).

Düşen küre viskozimetresi, Millikan yağ damlası deneyi ve sedimantasyon (çökelme) hesapları bu bağıntıya dayanır.

:::ornek Örnek 13 — Düşen küre viskozimetresi
Yarıçapı 2 mm, yoğunluğu 2500 kg/m³ olan cam bilye, yoğunluğu 900 kg/m³ olan bir yağda 0,04 m/s limit hızla düşmektedir. Yağın viskozitesi yaklaşık kaç Pa·s'dir? (g = 10 m/s²)

A) 0,36
B) 0,09
C) 0,18
D) 0,56
E) 3,6
---
η = 2r²(ρ_c − ρ_s)g/(9v) = 2·(2 × 10⁻³)²·1600·10/(9·0,04) ≈ 0,36 Pa·s. Kontrol: Re = ρ_s·v·(2r)/η = 900·0,04·0,004/0,36 ≈ 0,4 < 1 olduğundan Stokes yasası geçerlidir.

D seçeneği kaldırma kuvvetini ihmal edip ρ_c = 2500 kullanmaktır (≈ 0,56). **Doğru cevap: A.**
:::

### Reynolds sayısı

Akışın laminer ya da türbülanslı olacağını boyutsuz Reynolds sayısı belirler:

Re = ρvD/η.

Re, eylemsizlik kuvvetlerinin viskoz kuvvetlere oranıdır. Düz dairesel borularda yaklaşık 2000'in altında akış laminer, birkaç binin üzerinde (yaklaşık 4000) türbülanslıdır; ara bölge geçiş bölgesidir. Türbülanslı akışta Bernoulli ve Poiseuille yasaları geçerliliğini yitirir.

:::ornek Örnek 14 — Öncüllü: viskoz akış
Aşağıdaki ifadelerden hangileri doğrudur?
I. Poiseuille akışında hız profili paraboliktir ve çeperde hız sıfırdır.
II. Sıvıların viskozitesi sıcaklıkla artar.
III. Reynolds sayısı büyüdükçe akışın türbülanslı olma olasılığı artar.

A) Yalnız I
B) Yalnız II
C) I ve III
D) II ve III
E) I, II ve III
---
I doğrudur (kaymama koşulu). II yanlıştır: sıvılarda moleküller arası çekim sıcaklıkla zayıfladığından viskozite azalır (bal ısıtılınca akıcılaşır); gazlarda ise artar. III doğrudur. **Doğru cevap: C.**
:::

**Sınav ipucu:** Viskozite sorularında hangi büyüklüğün hangi kuvvetle orantılı olduğunu bir tabloya dökün: Poiseuille'de R⁴, Stokes kuvvetinde r, limit hızda r². Orantı sorularında sabit tutulanları sadeleştirip yalnız değişeni hesaplayın.

## 8. Alan Eğitimi: Kavram Yanılgıları ve Öğretim

ÖABT'de soruların yaklaşık beşte biri alan eğitimine ayrılır. Akışkanlar konusunda literatürde sık bildirilen öğrenci yanılgıları şunlardır:

- Sıvı basıncının kabın biçimine ya da sıvı miktarına bağlı olduğu düşüncesi.
- Kaldırma kuvvetinin derinlikle arttığı ya da cismin ağırlığına bağlı olduğu düşüncesi.
- Basıncın yalnız aşağı yönde etkidiği düşüncesi.
- Hızlı akan akışkanın daha büyük basınç uyguladığı düşüncesi.
- Ağır cisimlerin battığı, hafif cisimlerin yüzdüğü düşüncesi.

Bu yanılgıların giderilmesinde **kavramsal değişim** yaklaşımı (Posner ve arkadaşları: mevcut kavramdan memnuniyetsizlik, yeni kavramın anlaşılır, akla yatkın ve verimli olması), **tahmin-gözlem-açıklama** (TGA) etkinlikleri, kavram karikatürleri ve analojiler kullanılır. Maarif Modeli'nin vurguladığı sorgulamaya dayalı öğrenme de deney öncesi tahmin almayı ve kanıta dayalı açıklama yaptırmayı önerir.

:::ornek Örnek 15 — Sınıf senaryosu
Öğretmen, aynı hacimli alüminyum ve demir küpleri dinamometreye asıp suya daldırmadan önce öğrencilere "Hangisine daha büyük kaldırma kuvveti etki eder?" diye soruyor. Öğrencilerin çoğu "Demir ağır olduğu için ona." yanıtını veriyor. Ölçüm sonucunda iki küpteki ağırlık kaybının eşit çıktığı görülüyor. Öğretmenin kullandığı yöntem ve hedeflediği süreç aşağıdakilerden hangisidir?

A) Düz anlatım – bilgi aktarımı
B) Tahmin-gözlem-açıklama – bilişsel çatışma yoluyla kavramsal değişim
C) Gösterip yaptırma – psikomotor beceri
D) Benzetim – soyut kavramı somutlaştırma
E) Beyin fırtınası – yaratıcı düşünce
---
Önce tahmin alınmış, ardından tahminle çelişen bir gözlem sunulmuştur; bu, TGA'nın ve bilişsel çatışmanın tipik örneğidir. Kaldırma kuvveti yalnız batan hacme ve akışkan yoğunluğuna bağlı olduğu için eşittir. Benzetim kullanılmamış, beceri öğretimi hedeflenmemiştir. **Doğru cevap: B.**
:::

**Sınav ipucu:** Alan eğitimi sorularında, öğrencinin ön bilgisini açığa çıkaran (tahmin), onunla çelişen kanıt sunan (gözlem) ve yeni açıklamayı kurduran (açıklama) seçenek neredeyse her zaman en iyi yanıttır. Ezber, yanılgıyı yok saymak ya da yanılgıyı pekiştiren gösteri yanlış seçeneklerdir.

## 9. Özet Tablo

| Konu | Temel bağıntı |
|---|---|
| Serbestlik derecesi | n = 3N − k |
| Lagrangian | L = T − V; d/dt(∂L/∂q̇) − ∂L/∂q = 0 |
| Eşlenik momentum | p = ∂L/∂q̇; döngüsel q ⇒ p korunur |
| Hamiltonian | H = Σpq̇ − L; q̇ = ∂H/∂p, ṗ = −∂H/∂q |
| Hidrostatik | P = P₀ + ρgh; F_kapak = ρgwH²/2 (tabandan H/3) |
| Pascal | F₁/A₁ = F₂/A₂ |
| Arkhimedes | F_k = ρ_a·V_b·g; batan kesir ρ_c/ρ_a |
| Yüzey gerilimi | ΔP = 2γ/r (damla), 4γ/r (köpük); h = 2γcosθ/(ρgr) |
| Süreklilik | A₁v₁ = A₂v₂ |
| Bernoulli | P + ½ρv² + ρgh = sabit; v = √(2gh) |
| Poiseuille | Q = πR⁴ΔP/(8ηL) |
| Stokes | F = 6πηrv; v_lim = 2r²Δρg/(9η) |
| Reynolds | Re = ρvD/η; ≈ 2000 altı laminer |

:::akilda Akılda kalsın
- L = T − V, H = Σpq̇ − L; H = T + V yalnız skleronom kısıt ve hızdan bağımsız V için.
- Lagrange: n tane ikinci mertebe; Hamilton: 2n tane birinci mertebe denklem.
- Döngüsel koordinat ⇒ korunan momentum; L'de t yok ⇒ H korunur.
- Basınç derinliğe bağlıdır, kabın biçimine bağlı değildir.
- Yüzme oranı = yoğunluk oranı; yüzen buz eriyince düzey değişmez.
- Dar kesitte hız artar, basınç düşer.
- Debi R⁴ ile, limit hız r² ile orantılıdır.
:::

**Sınav ipucu:** Tablodaki üslere (R⁴, r², H², √h) dikkat edin; ÖABT'de oran soruları çoğu zaman bu üslerin doğru kullanılıp kullanılmadığını ölçer.

## 10. Sınava Hazırlık: Soru Tipleri ve Stratejiler

1. **Serbestlik derecesi ve koordinat seçimi:** Sistem tarifinden n'yi bulma. Strateji: koordinat sayısından kısıt sayısını çıkarmak, sonra fiziksel olarak sağlamak.
2. **Lagrangian'dan hareket denklemi:** Sarkaç, eğik düzlem, Atwood, yay, dönen çubuk. Strateji: ∂L/∂q̇ ve ∂L/∂q'yu ayrı ayrı yazmak, işaretleri küçük açı limitiyle kontrol etmek.
3. **Korunan nicelikler:** Döngüsel koordinat ve Noether eşleştirmesi. Strateji: L'de görünmeyen değişkenleri işaretlemek.
4. **Hamilton fonksiyonu yazma:** Önce p = ∂L/∂q̇, sonra hızları p cinsinden yazıp H = Σpq̇ − L. Strateji: sonucun q ve p cinsinden olduğunu kontrol etmek.
5. **Hidrostatik hesap:** Mutlak/gösterge basıncı, manometre, kapak kuvveti, hidrolik kaldıraç. Strateji: aynı sıvıda aynı düzeyde basınç eşitliği.
6. **Kaldırma ve yüzme:** Görünür ağırlık, iki sıvı, buz eriyince düzey. Strateji: tek denge denklemi.
7. **Bernoulli ve süreklilik:** Boru, venturi, Pitot, Torricelli, sifon. Strateji: önce süreklilik, sonra Bernoulli.
8. **Viskoz akış:** Poiseuille ve Stokes oranları, limit hız, Reynolds rejimi. Strateji: orantı kurup sabitleri sadeleştirmek.
9. **Alan eğitimi:** Kavram yanılgısı tespiti ve uygun etkinlik seçimi. Strateji: TGA ve kavramsal değişim ilkelerini aramak.

ÖABT sorularında birim dönüşümleri (cm²–m², mm–m, cmHg–Pa) en sık puan kaybettiren noktadır. İşleme başlamadan bütün büyüklükleri SI birimine çevirin; seçenekler çoğu zaman 10'un kuvvetleri kadar farklı olacak biçimde hazırlanır.

**Sınav ipucu:** Uzun işlem gerektiren bir soruda önce boyut analizi yapın: debi m³/s, viskozite Pa·s, yüzey gerilimi N/m çıkmalıdır. Boyutu tutmayan seçenekleri eledikten sonra kalan iki seçenek arasında sayısal hesabı yapmak zaman kazandırır.

:::dayanak Kaynak ve dayanak
ÖSYM KPSS Öğretmenlik Alan Bilgisi Testi (ÖABT) Fizik Öğretmenliği kapsamı (alan bilgisi ve alan eğitimi); lisans fizik öğretmenliği programındaki Klasik Mekanik ve Genel Fizik dersleri. Konular H. Goldstein, C. Poole ve J. Safko, Classical Mechanics; J. R. Taylor, Classical Mechanics; R. A. Serway ve J. W. Jewett, Physics for Scientists and Engineers; D. Halliday, R. Resnick ve J. Walker, Fundamentals of Physics ders kitaplarındaki standart bağıntılarla karşılaştırılmıştır. Reynolds sayısının laminer–türbülanslı geçiş değerleri boru koşullarına göre kaynaklarda küçük farklılık gösterir; burada yaklaşık değerler verilmiştir. ÖSYM ve MEB sitelerine bu çalışma sırasında erişilemediğinden konu ağırlığı için kesin yüzde verilmemiştir. Kavramsal değişim modeli Posner, Strike, Hewson ve Gertzog'a (1982) dayanır. Örnekler bu metin için özgün olarak yazılmıştır.
:::
