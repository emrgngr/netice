:::bilgi Bu konuda neler öğreneceksiniz?
- Coulomb yasası, kuvvetlerin vektörel toplamı ve denge noktası problemleri
- Noktasal yüklerin elektrik alanı, alan çizgileri ve süperpozisyon
- Elektriksel potansiyel, potansiyel fark, elektriksel iş ve potansiyel enerji
- İletkenlerde yük dağılımı, yüklü kürenin alanı ve potansiyeli, sivri uç etkisi
- Paralel levhalar arasındaki düzgün elektrik alan ve yüklü parçacıkların hareketi
- V–x, E–x ve Q–V grafiklerinin yorumu
- Sığa, dielektrik etkisi, kondansatörlerin seri ve paralel bağlanması, depolanan enerji
:::

Elektrostatik, AYT Fiziğin hem işlem hem yorum gücü isteyen konularından biridir. 11. sınıf "Elektrik ve Manyetizma" ünitesinin ilk bölümü olan bu konu, yük–kuvvet–alan–potansiyel zincirini kurar ve manyetizma, indüksiyon ve modern fizikteki fotoelektrik olay gibi ileri konuların da temelidir. AYT'de bu bölümden genellikle bir ya da iki soru gelir; sorular çoğu zaman "hangi büyüklük değişir, hangisi sabit kalır" sorgusu, grafik yorumu ya da kısa bir işlem zinciri biçimindedir. Bu anlatımda her başlık, sınavda nasıl sorulduğu gözetilerek ele alınmıştır.

## 1. Elektriksel Kuvvet: Coulomb Yasası

### Yasanın ifadesi

Durgun iki noktasal yük birbirine, yükleri birleştiren doğru boyunca bir kuvvet uygular. Kuvvetin büyüklüğü

F = k·q₁·q₂/d²

bağıntısıyla verilir. Burada k = 9·10⁹ N·m²/C² Coulomb sabitidir ve k = 1/(4πε₀) biçiminde de yazılır; ε₀ boşluğun elektriksel geçirgenliğidir. Aynı işaretli yükler birbirini iter, zıt işaretli yükler çeker. Newton'un üçüncü yasası gereği iki yük birbirine **eşit büyüklükte ve zıt yönlü** kuvvet uygular; yükü büyük olanın daha büyük kuvvet uyguladığını düşünmek yaygın bir yanılgıdır.

Kuvvet yüklerin çarpımıyla doğru, uzaklığın karesiyle ters orantılıdır. Bu nedenle oran sorularında formülü baştan yazmak yerine çarpanları izlemek yeterlidir: uzaklık 3 katına çıkarsa kuvvet 9'da 1'ine iner, yüklerden biri 2 diğeri 3 katına çıkarsa kuvvet 6 katına çıkar.

### Dokundurma ve kuvvet değişimi

Özdeş iletken küreler birbirine dokundurulunca toplam yük korunur ve küreler arasında eşit paylaşılır. Farklı yarıçaplı kürelerde ise yük yarıçapla orantılı paylaşılır (Bölüm 4). Dokundurma sorularında önce yükleri, sonra kuvveti hesaplayın.

:::ornek Örnek 1 — Dokundurma sonrası kuvvet oranı
Yükleri +3q ve +q olan özdeş iletken iki küre aralarında d uzaklığı varken birbirine F büyüklüğünde kuvvet uyguluyor. Küreler birbirine dokundurulup aralarındaki uzaklık 2d olacak şekilde yerleştiriliyor. Yeni kuvvet kaç F olur?

A) 1/3
B) 4/3
C) 1/4
D) 1
E) 2/3
---
İlk kuvvet F = k·3q·q/d² = 3kq²/d². Dokunmadan sonra toplam yük 4q eşit paylaşılır: her küre +2q. Yeni kuvvet k·2q·2q/(2d)² = 4kq²/4d² = kq²/d². Oran (kq²/d²)/(3kq²/d²) = 1/3.

B seçeneği uzaklığın karesini almayı unutmaktan (4kq²/3d² gibi bir sonuçtan) doğar. **Doğru cevap: A.**
:::

### Kuvvetlerin vektörel toplamı

Birden çok yük varsa bir yüke etki eden net kuvvet, diğer yüklerin her birinin uyguladığı kuvvetlerin **vektörel** toplamıdır (süperpozisyon ilkesi). Aynı doğru üzerindeki kuvvetler işaretleriyle toplanır; dik kuvvetlerde Pisagor, aralarında 60° ya da 120° bulunan eşit kuvvetlerde ise kısa yollar kullanılır: eşit iki kuvvet arasındaki açı 60° ise bileşke √3·F, 90° ise √2·F, 120° ise F olur.

:::ornek Örnek 2 — Doğrusal yük dizisi
x ekseni üzerinde x = 0'da +4 μC, x = 30 cm'de −1 μC ve x = 60 cm'de +2 μC yükleri sabitlenmiştir. x = 60 cm'deki yüke etki eden net elektriksel kuvvet kaç N'dur? (k = 9·10⁹ N·m²/C²)

A) 0,4
B) 0,2
C) 0,1
D) 0
E) 0,6
---
+4 μC'un +2 μC'a uyguladığı itme kuvveti: 9·10⁹·4·10⁻⁶·2·10⁻⁶/(0,6)² = 0,072/0,36 = 0,2 N, +x yönünde.

−1 μC'un uyguladığı çekme kuvveti: 9·10⁹·1·10⁻⁶·2·10⁻⁶/(0,3)² = 0,018/0,09 = 0,2 N, −x yönünde.

İki kuvvet eşit büyüklükte ve zıt yönlüdür; net kuvvet sıfırdır. A seçeneği kuvvetleri işaretsiz toplamaktan doğar. **Doğru cevap: D.**
:::

### Denge noktası

İki yükün oluşturduğu sistemde üçüncü bir yükün dengede kalacağı nokta, iki kuvvetin eşit büyüklükte ve zıt yönlü olduğu yerdir. Kural kısa ve kesindir:

- **Aynı işaretli yükler:** denge noktası aradadır ve **küçük yüke yakındır**.
- **Zıt işaretli yükler:** denge noktası dışarıdadır ve **küçük yükün tarafındadır**.
- Her iki durumda q₁/d₁² = q₂/d₂², yani d₁/d₂ = √(q₁/q₂) olur.
- Denge noktası üçüncü yükün işaretine ve büyüklüğüne bağlı değildir; bu nokta aynı zamanda iki yükün **elektrik alanlarının sıfırlandığı** noktadır.

:::ornek Örnek 3 — Zıt işaretli yüklerde denge
Aralarında 4 cm bulunan +9q ve −q yüklerinin doğrusu üzerinde, bir deneme yükünün dengede kalabileceği nokta −q yükünden kaç cm uzaktadır?

A) 1, iki yükün arasında
B) 2, −q yükünün dışında
C) 3, iki yükün arasında
D) 4, +9q yükünün dışında
E) 6, −q yükünün dışında
---
Yükler zıt işaretli olduğundan denge noktası dışarıda ve küçük yükün (−q) tarafındadır. −q'dan x uzaklıkta: 9q/(x + 4)² = q/x². Karekök: 3x = x + 4, x = 2 cm.

A ve C seçenekleri aynı işaretli yük kuralını uygulamaktır; aradaki bölgede iki kuvvet aynı yöne baktığından denge yoktur. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata: denge noktasını büyük yüke yakın aramak
Kuvvet uzaklığın karesiyle azaldığından büyük yükün etkisini dengelemek için ondan uzak durmak gerekir. Bu yüzden denge noktası her zaman küçük yüke yakındır. Zıt işaretli yüklerde aradaki bölgede kuvvetler aynı yönlü olduğu için denge yoktur; büyük yükün dışındaki bölgede ise büyük yük hem daha yakın hem daha güçlüdür, yine denge yoktur.
:::

**Sınav ipucu:** Coulomb sorularında önce kuvvetlerin yönünü çizin, sonra büyüklükleri yazın. Oran sorularında k ve q'yu sayısal hesaplamadan sadeleştirmek hem zaman kazandırır hem işlem hatasını azaltır.

## 2. Elektrik Alan

### Tanım ve noktasal yükün alanı

Bir yükün çevresinde, oraya konan başka yüklere kuvvet uyguladığı bölgeye **elektrik alan** denir. Alanın bir noktadaki değeri, oraya konan pozitif deneme yüküne etki eden kuvvetin yüke oranıdır:

E = F/q (birim N/C ya da V/m).

Noktasal Q yükünün d uzaklıkta oluşturduğu alanın büyüklüğü E = k·Q/d²'dir. Alan, pozitif yükten **dışarı**, negatif yüke **doğru** yönelir. Bir noktaya konan q yüküne etki eden kuvvet F = q·E'dir; pozitif yük alan yönünde, negatif yük alana zıt yönde kuvvet hisseder.

### Alan çizgileri

Alan çizgileri, alanın yönünü ve şiddetini görselleştiren hayalî çizgilerdir:

- Pozitif yükten çıkar, negatif yükte biter.
- Çizgiye çizilen teğet, o noktadaki alanın yönünü verir.
- Çizgilerin sık olduğu yerde alan şiddetlidir.
- İki alan çizgisi kesişmez; çünkü bir noktada alanın tek bir yönü vardır.
- Çizgi sayısı yükün büyüklüğüyle orantılıdır: +2q'dan çıkan çizgi sayısı +q'dakinin iki katıdır.
- İletken yüzeylere dik girer ya da dik çıkar.

### Süperpozisyon

Birden çok yükün bir noktadaki alanı, her bir yükün alanlarının vektörel toplamıdır. İşlem sırası: her yükün alanının büyüklüğünü yaz, yönünü çiz (pozitifte dışa, negatifte içe), sonra vektörleri topla.

:::ornek Örnek 4 — Dik alanların toplamı
Bir P noktasının 3 cm kuzeyinde +3 nC, 6 cm doğusunda +16 nC yükü bulunmaktadır. P noktasındaki bileşke elektrik alanın büyüklüğü kaç N/C'dir? (k = 9·10⁹ N·m²/C²)

A) 7·10⁴
B) 10⁴
C) 5·10⁴
D) 3·10⁴
E) 2,5·10⁴
---
Kuzeydeki yükün alanı: 9·10⁹·3·10⁻⁹/(0,03)² = 27/9·10⁻⁴ = 3·10⁴ N/C, güneye doğru.

Doğudaki yükün alanı: 9·10⁹·16·10⁻⁹/(0,06)² = 144/36·10⁻⁴ = 4·10⁴ N/C, batıya doğru.

Alanlar birbirine diktir: √(9 + 16)·10⁴ = 5·10⁴ N/C. A seçeneği vektörleri skaler toplamaktır, B ise farkını almaktır. **Doğru cevap: C.**
:::

**Sınav ipucu:** Alan sorularında çizim yapmadan sonuca gitmeye çalışmak çoğu hatanın kaynağıdır. Pozitif yükte "dışa", negatif yükte "içe" oku çizdikten sonra simetri çoğu bileşeni sizin yerinize sıfırlar.

## 3. Elektriksel Potansiyel, İş ve Potansiyel Enerji

### Potansiyel

Bir noktanın elektriksel potansiyeli, birim pozitif yükü sonsuzdan o noktaya sabit hızla getirmek için yapılması gereken iştir. Noktasal Q yükünün d uzaklıktaki potansiyeli

V = k·Q/d (birim volt, 1 V = 1 J/C)

bağıntısıyla verilir. Potansiyel **skalerdir**: yönü yoktur ve birden çok yükün potansiyeli yüklerin işaretleriyle birlikte cebirsel olarak toplanır. Negatif yükün çevresinde potansiyel negatiftir.

### Potansiyel farkı ve iş

Bir q yükünü A noktasından B noktasına sabit hızla taşımak için dış kuvvetin yapması gereken iş

W_dış = q·(V_B − V_A)

olur. Elektriksel kuvvetin (alanın) yaptığı iş bunun negatifidir: W_alan = q·(V_A − V_B). Elektriksel kuvvet **korunumlu** bir kuvvettir; yaptığı iş izlenen yoldan bağımsızdır, yalnız başlangıç ve bitiş noktalarının potansiyeline bağlıdır. Kapalı bir yol boyunca alanın toplam işi sıfırdır.

### Alan ile potansiyelin ilişkisi

- Alan, potansiyelin **azaldığı** yöne bakar. Alan çizgisi boyunca ilerledikçe potansiyel düşer.
- Potansiyeli eşit noktaları birleştiren yüzeylere **eş potansiyel yüzey** denir. Alan çizgileri bu yüzeylere diktir; yüzey üzerinde yük taşımak iş gerektirmez.
- Noktasal yükün eş potansiyel yüzeyleri iç içe küreler, düzgün alanınkiler levhalara paralel düzlemlerdir.
- Büyüklük olarak E = ∣ΔV/Δx∣'tir; düzgün alanda E = V/d.

:::ornek Örnek 5 — Potansiyeli sıfır olan nokta
+6 nC yükünden 30 cm, −2 nC yükünden 10 cm uzaklıktaki bir P noktası veriliyor. Sonsuzdan P noktasına +1 μC'luk bir yükü sabit hızla getirmek için dış kuvvetin yapması gereken iş kaç J'dür? (k = 9·10⁹ N·m²/C²)

A) 3,6·10⁻⁴
B) −1,8·10⁻⁴
C) 1,8·10⁻⁴
D) 0
E) 9·10⁻⁵
---
P'deki potansiyel: V = 9·10⁹·(6·10⁻⁹/0,3 − 2·10⁻⁹/0,1) = 9·10⁹·(2·10⁻⁸ − 2·10⁻⁸) = 0.

Sonsuzun potansiyeli de sıfır olduğundan W = q·(V_P − V_∞) = 0. P'de elektrik alan ise sıfır değildir; ancak iş yalnız potansiyel farkına bağlıdır. A seçeneği potansiyelleri mutlak değerleriyle toplamaktan doğar. **Doğru cevap: D.**
:::

### Sistemin potansiyel enerjisi

İki noktasal yükün elektriksel potansiyel enerjisi U = k·q₁·q₂/d'dir. Aynı işaretli yüklerde U pozitiftir; yükleri birbirine yaklaştırmak için dışarıdan iş yapılır. Zıt işaretli yüklerde U negatiftir; sistemi dağıtmak için iş gerekir. Üç ya da daha çok yük varsa her yük çifti için bir terim yazılır ve toplanır (üç yükte üç çift, dört yükte altı çift).

:::ornek Örnek 6 — Yükleri yaklaştırmak için gereken iş
Her biri +2 μC olan iki noktasal yük arasındaki uzaklık 60 cm'den 20 cm'ye indiriliyor. Bunun için dış kuvvetin yapması gereken en az iş kaç J'dür? (k = 9·10⁹ N·m²/C²)

A) 0,06
B) 0,18
C) 0,24
D) 0,12
E) 0,36
---
W = ΔU = k·q₁·q₂·(1/d_son − 1/d_ilk) = 9·10⁹·4·10⁻¹²·(1/0,2 − 1/0,6) = 0,036·(5 − 5/3) = 0,036·(10/3) = 0,12 J.

B seçeneği yalnız son durumdaki enerjiyi (0,18 J) iş saymaktır; başlangıçtaki 0,06 J'lük enerji çıkarılmalıdır. **Doğru cevap: D.**
:::

:::dikkat Sık yapılan hata: potansiyel ile alanı aynı sanmak
"Potansiyel sıfırsa alan da sıfırdır" ya da "alan sıfırsa potansiyel de sıfırdır" düşüncesi yanlıştır. +q ve −q'nun ortasında potansiyel sıfır, alan sıfırdan farklıdır; iki eşit +q yükün ortasında ise alan sıfır, potansiyel 2kq/d'dir. Alan potansiyelin kendisine değil, **değişim hızına** bağlıdır.
:::

**Sınav ipucu:** İş sorularında "dış kuvvetin işi" ile "alanın işi" ayrımını mutlaka yapın; ikisi zıt işaretlidir. Sonucu fiziksel sezgiyle kontrol edin: itici yükleri yaklaştırmak pozitif iş, çekici yükleri ayırmak pozitif iş gerektirir.

## 4. İletkenlerde Yük Dağılımı

Elektrostatik dengedeki bir iletkende serbest yükler hareketsizdir. Bu durum şu sonuçları doğurur:

- Fazla yük iletkenin **dış yüzeyinde** toplanır.
- İletkenin **içinde elektrik alan sıfırdır**; aksi hâlde serbest yükler hareket ederdi.
- İletkenin tamamı **eş potansiyeldir**; içteki potansiyel yüzeydekine eşittir.
- Yüzeyin hemen dışındaki alan yüzeye diktir.

R yarıçaplı, Q yüklü iletken kürede: içeride E = 0 ve V = kQ/R; dışarıda r uzaklıkta E = kQ/r² ve V = kQ/r. Yani küre dışarıdan bakıldığında merkezindeki noktasal yük gibi davranır.

### İletkenlerin birleştirilmesi ve sivri uç etkisi

İki iletken küre iletken bir telle birleştirildiğinde yük akışı, potansiyeller eşitlenene kadar sürer. kq₁/r₁ = kq₂/r₂ olduğundan yükler yarıçaplarla **doğru orantılı** paylaşılır. Yüzey yük yoğunluğu σ = q/(4πr²) ise yarıçapla **ters orantılı** olur. Bu nedenle iletkenin sivri, yani eğrilik yarıçapı küçük bölgelerinde yük yoğunluğu ve dolayısıyla alan büyüktür; paratonerlerin sivri uçlu yapılması ve sivri uçlardan boşalma olayı bu ilkeye dayanır.

:::ornek Örnek 7 — Telle birleştirilen küreler
Yarıçapı 3 cm olan iletken K küresi +12 μC, yarıçapı 9 cm olan L küresi −4 μC yüklüdür. Küreler birbirinden uzakta iken ince bir telle birleştiriliyor. Dengede L küresinin yükü kaç μC olur?

A) +4
B) +2
C) +8
D) +6
E) −4
---
Toplam yük korunur: 12 + (−4) = +8 μC. Telle birleşince yükler yarıçaplarla orantılı paylaşılır: 3 : 9 = 1 : 3. K'ye 8·1/4 = 2 μC, L'ye 8·3/4 = 6 μC düşer.

A seçeneği yükü eşit paylaştırmaktır; bu yalnız özdeş kürelerde doğrudur. **Doğru cevap: D.**
:::

**Sınav ipucu:** "İletken" kelimesini gördüğünüzde üç bilgiyi hemen hatırlayın: yük yüzeyde, içeride alan sıfır, potansiyel her yerde aynı. Telle birleştirmede yük yarıçapla, yoğunluk yarıçapın tersiyle orantılıdır.

## 5. Düzgün Elektrik Alan ve Yüklü Parçacıkların Hareketi

### Paralel levhalar

Zıt yüklü, birbirine paralel iki iletken levha arasında, kenarlardan uzak bölgede alan **düzgündür**: her noktada aynı büyüklükte ve yöndedir. Levhalar V gerilimli bir üretece bağlı ve aralarındaki uzaklık d ise

E = V/d

olur. Alan pozitif levhadan negatif levhaya doğrudur. Levhalar arasındaki bir q yüküne her yerde aynı F = q·E kuvveti etki eder; yük sabit ivmeyle hareket eder: a = qE/m = qV/(md).

### Alana paralel hareket: hızlandırma

Durgun bırakılan pozitif yük alan yönünde düzgün hızlanır. Karşı levhaya ulaştığında kazandığı kinetik enerji iş-enerji teoreminden bulunur:

½mv² = q·V.

Bu sonuç levhalar arasındaki uzaklıktan **bağımsızdır**. Uzaklık değişirse ivme ve yolculuk süresi değişir, ama son hız değişmez. Atom ölçeğinde enerji birimi olarak **elektron volt** kullanılır: 1 V'luk potansiyel farkında hızlanan bir elektronun kazandığı enerjidir, 1 eV = 1,6·10⁻¹⁹ J.

:::ornek Örnek 8 — Proton ve alfa parçacığının karşılaştırılması
Durgun bir proton ve durgun bir alfa parçacığı aynı V gerilimi altında hızlandırılıyor. Alfa parçacığının kinetik enerjisinin protonunkine oranı ile süratinin protonunkine oranı sırasıyla nedir? (m_α = 4m_p, q_α = 2q_p)

A) 2 ve 1/√2
B) 1 ve 1/2
C) 2 ve 1/2
D) 1/2 ve √2
E) 4 ve 1
---
Kinetik enerji Ek = qV olduğundan yükle orantılıdır: oran 2.

Sürat v = √(2qV/m) ile q/m'nin kareköküyle orantılıdır. Alfa için q/m oranı protonunkinin 2/4 = 1/2'sidir; sürat oranı √(1/2) = 1/√2 olur.

C seçeneği karekök almayı unutmaktır. **Doğru cevap: A.**
:::

### Alana dik giriş: elektrik alanda atış

Levhalar arasına alana dik doğrultuda v₀ hızıyla giren yük, yatayda sabit hızla, alan doğrultusunda sabit ivmeyle hareket eder. Bu, yatay atışın elektriksel karşılığıdır ve yörünge paraboldür. L uzunluğundaki levhalar arasında geçiş süresi t = L/v₀, sapma

y = ½·(qV/md)·(L/v₀)²

olur. Sapma; yükle, gerilimle ve levha uzunluğunun karesiyle doğru; kütleyle, levha aralığıyla ve giriş hızının karesiyle ters orantılıdır.

:::ornek Örnek 9 — Sapma miktarının değişimi
Paralel levhalar arasına alana dik giren bir elektron levhaları terk ederken y kadar sapmıştır. Levhalar arasındaki gerilim 2 katına ve elektronun giriş hızı 2 katına çıkarılırsa sapma miktarı kaç y olur? (Elektron her iki durumda da levhalara çarpmadan çıkmaktadır.)

A) 2
B) 1/2
C) 1
D) 1/4
E) 4
---
y ∝ V/v₀² bağıntısında gerilim 2 katına çıkınca sapma 2 katına çıkar; hız 2 katına çıkınca süre yarıya iner ve sapma 4'te 1'ine düşer. Sonuç 2·(1/4) = 1/2.

C seçeneği iki değişikliğin birbirini götürdüğünü düşünmektir; hızın etkisi karesel olduğundan götürmez. **Doğru cevap: B.**
:::

### Yüklü parçacığın dengesi: Millikan deneyi

Yatay levhalar arasında asılı duran yüklü bir damlada elektriksel kuvvet ağırlığı dengeler: q·V/d = m·g. Millikan bu düzenekle çok sayıda damlanın yükünü ölçmüş ve hepsinin 1,6·10⁻¹⁹ C'nin tam katları olduğunu göstermiştir; bu, yükün **kuantumlu** olduğunun deneysel kanıtıdır.

:::ornek Örnek 10 — Dengedeki damlada gerilimin artırılması
Yatay levhalar arasında asılı duran yüklü bir damla için levhalar arası gerilim iki katına çıkarılıyor. Damlanın ivmesi için ne söylenebilir? (Hava direnci önemsiz, yerçekimi ivmesi g)

A) g büyüklüğünde, aşağı yönlü
B) 2g büyüklüğünde, yukarı yönlü
C) Sıfır olur, damla dengede kalır
D) g büyüklüğünde, yukarı yönlü
E) g/2 büyüklüğünde, yukarı yönlü
---
İlk durumda qE = mg. Gerilim iki katına çıkınca elektriksel kuvvet 2mg olur ve yukarı yöndedir. Net kuvvet 2mg − mg = mg, yukarı yönlüdür; ivme g'dir.

B seçeneği elektriksel kuvveti tek başına değerlendirip ağırlığı unutmaktır. **Doğru cevap: D.**
:::

**Sınav ipucu:** Yüklü parçacık sorularında önce "enerji mi soruluyor, süre mi?" diye sorun. Enerji ve son hız için qV'yi, süre ve sapma için ivmeyi (qV/md) kullanın. q/m oranı, proton–döteron–alfa karşılaştırmalarının anahtarıdır.

## 6. Grafik Yorumu: V–x ve E–x Grafikleri

AYT, elektrik alan ile potansiyel arasındaki ilişkiyi sık sık grafikle sorar. İki kural yeterlidir:

- **V–x grafiğinin eğimi** alanın büyüklüğünü verir: E = ∣ΔV/Δx∣. Eğim büyüdükçe alan güçlenir. Potansiyel x arttıkça azalıyorsa alan +x, artıyorsa alan −x yönündedir. Grafiğin yatay olduğu bölgede alan sıfırdır (ör. iletken kürenin içi).
- **E–x grafiğinin altında kalan alan** iki nokta arasındaki potansiyel farkını verir. Bu fark yük ile çarpılınca iş bulunur.

Noktasal pozitif yük için V–x grafiği 1/x biçiminde azalan bir eğri, E–x grafiği 1/x² biçiminde daha hızlı azalan bir eğridir. Yüklü iletken küre için ise iki grafik de küre içinde farklı davranır: V sabittir (yatay çizgi), E sıfırdır; küre yüzeyinde E sıçrama yaparak en büyük değerine ulaşır.

:::ornek Örnek 11 — V–x grafiğinden alan karşılaştırması
x ekseni boyunca potansiyel şöyle değişmektedir: 0–2 cm arasında 100 V'tan 60 V'a doğrusal azalıyor, 2–5 cm arasında 60 V'ta sabit kalıyor, 5–6 cm arasında 60 V'tan 0'a doğrusal azalıyor. Bölgelerdeki alan büyüklükleri E₁, E₂ ve E₃ arasındaki ilişki nedir?

A) E₁ > E₂ > E₃
B) E₂ > E₁ > E₃
C) E₁ = E₃ > E₂
D) E₃ > E₁ > E₂
E) E₃ > E₂ > E₁
---
Eğimlerin büyüklükleri: E₁ = 40 V/0,02 m = 2000 V/m; E₂ = 0 (potansiyel sabit); E₃ = 60 V/0,01 m = 6000 V/m. Sıralama E₃ > E₁ > E₂.

A seçeneği potansiyelin büyüklüğüne bakıp alanı sıralamaktır; alan potansiyelin değerine değil, değişim hızına bağlıdır. **Doğru cevap: D.**
:::

**Sınav ipucu:** Grafik sorusunda önce eksenlere bakın: V–x ise eğime, E–x ise alana odaklanın. Santimetreyi metreye çevirmeyi unutmak, grafik sorularında en çok puan kaybettiren işlem hatasıdır.

## 7. Sığa ve Kondansatör

### Tanım

İki iletkenin arasına yalıtkan konularak oluşturulan ve yük ile enerji depolayan devre elemanına **kondansatör (sığaç)** denir. Levhalardan birinde +Q, diğerinde −Q yük bulunur. Levhalar arasındaki gerilim V ise kondansatörün **sığası**

C = Q/V (birim farad, 1 F = 1 C/V)

olarak tanımlanır. Farad çok büyük bir birim olduğu için mikrofarad (μF = 10⁻⁶ F), nanofarad ve pikofarad kullanılır.

### Paralel levhalı kondansatör

Sığa yük ya da gerilime değil, kondansatörün **geometrisine ve yalıtkanına** bağlıdır:

C = κ·ε₀·A/d.

A levha alanı, d levhalar arası uzaklık, κ yalıtkanın dielektrik sabitidir (havada yaklaşık 1). Yalıtkan, alanın etkisiyle kutuplanır, levhalardaki yükün oluşturduğu alanı kısmen zayıflatır; aynı yük daha küçük gerilim oluşturduğundan sığa κ katına çıkar.

### Depolanan enerji

Kondansatörü yüklemek için yapılan iş, levhalar arasındaki elektrik alanda enerji olarak depolanır:

E = ½·Q·V = ½·C·V² = Q²/(2C).

Q–V grafiği orijinden geçen bir doğrudur: **eğimi sığayı**, altındaki üçgenin **alanı enerjiyi** verir.

### Değişiklik soruları: önce sabit kalanı bul

AYT'nin en sevdiği kondansatör sorusu, levhalar arasındaki uzaklık, alan ya da yalıtkan değiştirildiğinde büyüklüklerin nasıl değiştiğidir. Çözümün ilk adımı **hangi büyüklüğün sabit kaldığını** belirlemektir.

| Durum | Sabit kalan | Sonuç |
|---|---|---|
| Üretece bağlı | V | Q = CV, sığayla aynı yönde değişir |
| Üreteçten ayrılmış | Q | V = Q/C, sığayla ters yönde değişir |
| Ayrılmış, d artıyor | Q ve E | V ve enerji artar |
| Bağlı, d artıyor | V | Q, E ve enerji azalır |

:::ornek Örnek 12 — Ayrılmış kondansatöre yalıtkan koymak
Yüklenip üreteçten ayrılan hava aralıklı bir kondansatörün levhaları arası, dielektrik sabiti 4 olan bir yalıtkanla tamamen dolduruluyor. Buna göre
I. Levhalar arası gerilim dörtte birine iner.
II. Levhalardaki yük değişmez.
III. Depolanan enerji dört katına çıkar.
yargılarından hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve II
D) I ve III
E) I, II ve III
---
Üreteçten ayrıldığı için yük sabittir (II doğru). Sığa 4 katına çıkar; V = Q/C dörtte birine iner (I doğru). Enerji Q²/2C olduğundan dörtte birine iner; III yanlıştır. Azalan enerji, yalıtkanın levhalar arasına çekilmesi sırasında yapılan işe karşılık gelir.

E seçeneğini işaretleyen öğrenci ½CV² formülünde yalnız C'nin değiştiğini varsayar; oysa V de değişmektedir. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata: kondansatör sorusunda yanlış formülle başlamak
Enerji için üç formül vardır ve hepsi doğrudur; ama değişiklik sorusunda **sabit kalan büyüklüğü içeren** formülü seçmek gerekir. Üretece bağlıysa ½CV², ayrılmışsa Q²/2C kullanın. Aksi hâlde iki büyüklüğün birlikte değiştiğini gözden kaçırırsınız.
:::

**Sınav ipucu:** "Bağlı mı, ayrılmış mı?" sorusu kondansatör sorularının yarısını çözer. Ayrılmış kondansatörde levhalar arası alan, levha uzaklığına bağlı değildir; çünkü alan yalnız yük yoğunluğuna bağlıdır.

## 8. Kondansatörlerin Bağlanması

### Seri ve paralel bağlama

| Özellik | Seri | Paralel |
|---|---|---|
| Ortak büyüklük | Yük (Q) | Gerilim (V) |
| Eşdeğer sığa | 1/C_eş = 1/C₁ + 1/C₂ + … | C_eş = C₁ + C₂ + … |
| Paylaşılan | Gerilim: V ∝ 1/C | Yük: Q ∝ C |

Kurallar dirençlerin tersidir: kondansatörler paralelde toplanır, seride "çarpım bölü toplam" yapılır. İki seri kondansatör için C_eş = C₁C₂/(C₁ + C₂). Seri bağlamada eşdeğer sığa en küçük sığadan da küçüktür.

:::ornek Örnek 13 — Karma bağlamada gerilim
4 μF ve 12 μF'lık kondansatörler seri bağlanıyor; bu kola 3 μF'lık bir kondansatör paralel bağlanıyor ve sistem 10 V'luk üretece bağlanıyor. 4 μF'lık kondansatörün uçlarındaki gerilim kaç volttur?

A) 2,5
B) 5
C) 10
D) 3
E) 7,5
---
Seri kol: 4·12/16 = 3 μF; bu kolun gerilimi üretecinkine eşittir (paralel bağlı), yükü 3·10 = 30 μC. Seri elemanlar aynı yükü taşır: 4 μF'taki gerilim 30/4 = 7,5 V; 12 μF'taki 2,5 V. Kontrol: 7,5 + 2,5 = 10 V.

A seçeneği seride büyük sığanın büyük gerilim aldığını varsaymaktır. **Doğru cevap: E.**
:::

### Yüklü kondansatörlerin birbirine bağlanması

Yüklü kondansatörler üreteç olmadan birbirine bağlanırsa **yük korunur**, ortak bir gerilime ulaşılır. Aynı işaretli uçlar birleştirilirse yükler toplanır, zıt işaretli uçlar birleştirilirse farkı alınır:

V_ortak = (Q₁ ± Q₂)/(C₁ + C₂).

Bu süreçte enerji korunmaz; bir kısmı bağlantı tellerinde ısıya ve elektromanyetik ışımaya dönüşür.

:::ornek Örnek 14 — Zıt uçların birleştirilmesi
20 V ile yüklenmiş 2 μF'lık ve 10 V ile yüklenmiş 3 μF'lık iki kondansatör, birinin pozitif ucu diğerinin negatif ucuna gelecek şekilde paralel bağlanıyor. Ortak gerilim kaç volt olur?

A) 14
B) 10
C) 2
D) 6
E) 4
---
Yükler: Q₁ = 2·20 = 40 μC, Q₂ = 3·10 = 30 μC. Zıt uçlar birleştiğinden net yük 40 − 30 = 10 μC; eşdeğer sığa 5 μF. Ortak gerilim 10/5 = 2 V.

A seçeneği yükleri toplamaktır (70/5); bu yalnız aynı işaretli uçlar birleştirildiğinde doğrudur. **Doğru cevap: C.**
:::

### Doğru akım devresinde kondansatör

Kondansatör üretece bağlandığı anda kısa süre akım geçer, yüklendikten sonra kolundan **akım geçmez**. Kararlı durumda kondansatör, paralel bağlı olduğu elemanın uçları arasındaki gerilime yüklenir. Bu yüzden çözüm sırası: kondansatör kolunu yok sayarak akımı bul, sonra kondansatörün bağlı olduğu iki nokta arasındaki gerilimi hesapla.

:::ornek Örnek 15 — Dirençli devrede kondansatör yükü
İç direnci önemsiz 18 V'luk üretece 3 Ω ve 6 Ω'luk dirençler seri bağlanmıştır. 2 μF'lık kondansatör 3 Ω'luk direncin uçlarına paralel bağlıdır. Kararlı durumda kondansatördeki yük kaç μC'dir?

A) 36
B) 24
C) 12
D) 6
E) 18
---
Kondansatör kolundan akım geçmez: I = 18/(3 + 6) = 2 A. 3 Ω'luk direncin gerilimi 2·3 = 6 V. Kondansatörün yükü Q = 2·6 = 12 μC.

A seçeneği kondansatörü üretecin 18 V'luk geriliminin tamamıyla yüklemektir; B ise 6 Ω'luk direncin 12 V'luk gerilimini kullanmaktır. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata: kondansatör kurallarını direnç kurallarıyla karıştırmak
Dirençler seride toplanır, kondansatörler paralelde. Seri dirençte büyük direnç büyük gerilim alır; seri kondansatörde **küçük sığa** büyük gerilim alır. Bu ikili tersliği bir kez tabloya yazıp ezberlemek, karma devre sorularındaki hataların çoğunu önler.
:::

**Sınav ipucu:** Karma kondansatör sorularında önce eşdeğer sığayı, sonra toplam yükü bulun ve devreyi "geriye doğru" açın: seri elemanlarda yükü, paralel elemanlarda gerilimi taşıyın. Sonucu gerilimlerin toplamıyla kontrol edin.

## 9. Özet Tablo

| Büyüklük | Bağıntı | Not |
|---|---|---|
| Coulomb kuvveti | F = kq₁q₂/d² | Vektörel; etki = tepki |
| Elektrik alan | E = kq/d² | Vektörel; + yükten dışa |
| Potansiyel | V = kq/d | Skaler; işaretle toplanır |
| Potansiyel enerji | U = kq₁q₂/d | Her çift bir kez |
| İş (dış kuvvet) | W = q(V_son − V_ilk) | Yoldan bağımsız |
| Düzgün alan | E = V/d | + levhadan − levhaya |
| Kinetik enerji kazancı | Ek = qV | d'den bağımsız |
| Sığa | C = Q/V = κε₀A/d | Geometriye bağlı |
| Enerji | ½CV² = ½QV = Q²/2C | Q–V grafiği altı alan |
| Seri / paralel | 1/C_eş = Σ1/C / C_eş = ΣC | Dirençlerin tersi |

:::akilda Akılda kalsın
Alan vektörel, potansiyel skalerdir. Alan potansiyelin azaldığı yöne bakar ve eş potansiyel yüzeylere diktir. Denge noktası küçük yüke yakındır; zıt yüklerde dışarıdadır. İletkenin içinde alan sıfır, potansiyel yüzeydekine eşittir. Levhalar arasında hızlanan yükün enerjisi qV'dir, levha aralığına bağlı değildir. Kondansatörde önce sabit kalanı bul: bağlıysa V, ayrılmışsa Q. Seri kondansatörde yük, paralelde gerilim ortaktır.
:::

**Sınav ipucu:** Tablodaki formüllerin her birini bir "neye bağlıdır, neye bağlı değildir" cümlesiyle birlikte tekrar edin; AYT soruları çoğunlukla bu ikinci yarıyı sorgular.

## 10. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Kuvvet ve alan bileşkesi:** Kare, eşkenar üçgen ya da dik üçgen köşelerindeki yükler. Simetriyi kullanın; eşit vektörlerde 60°, 90°, 120° kısa yollarını bilin.
2. **Denge noktası:** Aynı ya da zıt işaretli iki yükün oluşturduğu sistemde üçüncü yükün dengesi; sonuç karekök oranıyla bulunur.
3. **Potansiyel ve iş:** Sonsuzdan getirme, iki nokta arasında taşıma, sistem enerjisi. İşaretlere ve "kimin işi" ayrımına dikkat.
4. **Öncüllü kavram soruları:** "Potansiyel sıfır olan noktada alan sıfır mıdır?", "İletkenin içinde potansiyel kaçtır?" gibi yanılgıları sınar.
5. **Levhalar arasında hareket:** Son hız, süre, ivme, sapma; proton–alfa–döteron karşılaştırmaları (q/m oranı).
6. **Grafik yorumu:** V–x eğimi, E–x alanı, Q–V eğimi ve alanı.
7. **Kondansatör değişiklikleri:** Bağlı ya da ayrılmış kondansatörde d, A, κ değişimi; tabloyla çözülür.
8. **Kondansatör devreleri:** Seri–paralel eşdeğer sığa, yük ve gerilim paylaşımı, dirençli devrede kararlı durum.

### Zaman kazandıran stratejiler

- **Oranla çöz:** Sayısal değer verilmemişse k, q ve d'yi sembolik bırakın; oranlar çoğu zaman bir satırda çıkar.
- **Birim kontrolü:** cm → m, μC → C, nC → C dönüşümlerini işlemin başında yapın.
- **Sınır durumu dene:** Bir büyüklük çok büyük ya da sıfır olsaydı sonuç ne olurdu? Bu soru çeldiricileri hızla eler.
- **Enerji yolu:** Hız soruluyorsa kinematik yerine qV = ½mv² kullanın; daha kısa ve hatasızdır.

### Çalışma önerisi

Bu konuyu bitirdikten sonra manyetizma ve indüksiyona geçin; yüklü parçacığın manyetik alandaki çembersel hareketi, buradaki elektrik alanda hızlandırma ile birlikte sıkça aynı soruda kullanılır (kütle spektrometresi). Hap kartları her gün kısa tekrarlarla gözden geçirin, test sorularında yanlış yaptığınız her soruyu "hangi kavram yanılgısı?" diye etiketleyin.

**Sınav ipucu:** AYT'de elektrostatik soruları uzun işlemden çok doğru modeli seçmeyi ödüllendirir. Soruyu okur okumaz "bu bir kuvvet mi, alan mı, potansiyel mi, enerji mi sorusu?" diye sınıflandırmak, doğru formüle ilk denemede ulaşmanızı sağlar.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Fizik Dersi Öğretim Programı'nın 11. sınıf "Elektrik ve Manyetizma" ünitesindeki elektriksel kuvvet ve elektrik alan, elektriksel potansiyel, düzgün elektrik alan ve sığa konuları ile ÖSYM YKS AYT Fizik testinin kapsamı esas alınarak hazırlanmıştır. 2024'ten itibaren 9–11. sınıflarda uygulanan Türkiye Yüzyılı Maarif Modeli programında ünite adları ve sıralaması değişebileceğinden ÖSYM'nin güncel kılavuzu takip edilmelidir. Sabitler: k = 9·10⁹ N·m²/C², e = 1,6·10⁻¹⁹ C. Örnek ve test sorularının tamamı özgündür; sayısal sonuçlar ayrıca hesaplanarak kontrol edilmiştir.
:::
