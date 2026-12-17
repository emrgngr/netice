:::bilgi Bu konuda neler öğreneceksiniz?
- Akım geçen düz tel, dairesel halka ve akım makarasının oluşturduğu manyetik alan
- Akım taşıyan iletkene ve hareketli yüke etki eden manyetik kuvvet; sağ el kuralları
- Yüklü parçacıkların manyetik alanda çembersel hareketi, hız seçici ve kütle spektrometresi
- Manyetik akı, Faraday'ın indüksiyon yasası ve grafik yorumu
- Lenz yasası ve enerjinin korunumu, hareketsel emk
- Öz indüksiyon, bobinde depolanan enerji
- Alternatif akım, jeneratör ve transformatör
:::

Manyetizma ve elektromanyetik indüksiyon, 11. sınıf "Elektrik ve Manyetizma" ünitesinin ikinci yarısıdır ve AYT Fizikte her yıl soru gelen başlıklardandır. Elektrik akımının manyetik alan oluşturması (Ørsted) ve değişen manyetik alanın elektrik akımı oluşturması (Faraday) bu konunun iki temel gözlemidir. Bu iki olay birlikte jeneratörlerden transformatörlere, elektrik motorlarından indüksiyonlu ocaklara kadar modern teknolojinin temelini oluşturur. Sınavda bu konudan gelen sorular çoğunlukla yön bulma (sağ el kuralı ve Lenz), oran–orantı ve grafik yorumu üzerine kuruludur.

## 1. Manyetik Alan ve Kaynakları

### Mıknatıslar ve manyetik alan çizgileri

Her mıknatısın N ve S olmak üzere iki kutbu vardır; kutuplar tek başına bulunamaz. Alan çizgileri mıknatısın dışında N'den S'ye, içinde S'den N'ye doğrudur ve kapalı eğriler oluşturur. Manyetik alanın SI birimi **tesla (T)**'dır. Dünya'nın manyetik alanı yaklaşık 10⁻⁵–10⁻⁴ T düzeyindedir; bu, sorularda karşılaştırma için kullanılır.

### Düz telin alanı

Uzun, düz bir telden I akımı geçtiğinde çevresinde, teli merkez alan çembersel alan çizgileri oluşur. Telden d uzaklıktaki alan

B = (μ₀/2π)·I/d = 2·10⁻⁷·I/d

bağıntısıyla verilir. μ₀ = 4π·10⁻⁷ T·m/A boşluğun manyetik geçirgenliğidir. Yön **sağ el kuralıyla** bulunur: başparmak akım yönünü gösterecek şekilde tel kavrandığında kıvrılan dört parmak alan yönünü gösterir. Sayfa düzleminde çizimde "⊙" sayfadan dışarı, "⊗" sayfadan içeri yönü belirtir.

Dikkat: telin alanı uzaklıkla **ters orantılıdır**; elektrik alandaki gibi uzaklığın karesiyle değil. Bu fark, iki telin oluşturduğu alanın sıfır olduğu noktayı ararken karekök alınmamasını gerektirir.

:::ornek Örnek 1 — İki telin alanının sıfırlandığı nokta
Aralarında 30 cm bulunan iki uzun paralel telden aynı yönde 3 A ve 6 A akım geçiyor. 3 A'lik telden 10 cm, 6 A'lik telden 20 cm uzaklıktaki (teller arasındaki) P noktasında bileşke manyetik alan kaç T'dır? (μ₀/2π = 2·10⁻⁷ T·m/A)

A) 1,2·10⁻⁵
B) 6·10⁻⁶
C) 0
D) 3·10⁻⁶
E) 1,8·10⁻⁵
---
B₁ = 2·10⁻⁷·3/0,1 = 6·10⁻⁶ T; B₂ = 2·10⁻⁷·6/0,2 = 6·10⁻⁶ T. Aynı yönlü akımların teller arasındaki alanları sağ el kuralına göre zıt yönlüdür; eşit büyüklükte oldukları için birbirini yok eder: bileşke sıfırdır.

A seçeneği alanları toplamaktır; bu, akımlar zıt yönlü olsaydı doğru olurdu. **Doğru cevap: C.**
:::

### Halka ve akım makarası

Yarıçapı r olan dairesel halkanın merkezinde alan B = μ₀·I/(2r) = 2π·10⁻⁷·I/r'dir; N sarımlı halkada N ile çarpılır. Yön için sağ el kuralının ikinci biçimi kullanılır: dört parmak akım yönünde kıvrıldığında başparmak alanı gösterir.

Uzun bir **akım makarası (selenoid)** içinde alan neredeyse düzgündür:

B = μ₀·N·I/ℓ.

Burada N/ℓ birim uzunluktaki sarım sayısıdır. Makara dışarıdan bir çubuk mıknatıs gibi davranır: akımın girdiği uca göre bir ucu N, diğeri S kutbu olur. İçine yumuşak demir çekirdek konursa alan yüzlerce kat artar; elektromıknatıslar, röleler ve elektrikli zil bu ilkeyle çalışır.

:::ornek Örnek 2 — Makarada gereken akım
400 sarımlı, 20 cm uzunluğundaki bir akım makarasının içinde 6·10⁻³ T'lık alan oluşturmak için makaradan kaç A akım geçirilmelidir? (μ₀ = 4π·10⁻⁷ T·m/A, π = 3)

A) 0,25
B) 25
C) 1,25
D) 5
E) 2,5
---
I = B·ℓ/(μ₀·N) = 6·10⁻³·0,2/(12·10⁻⁷·400) = 1,2·10⁻³/4,8·10⁻⁴ = 2,5 A.

B seçeneği uzunluğu santimetre olarak bırakıp bir basamak kaymaktan doğar. Akım, sarım sayısı artırılarak ya da makara kısaltılarak azaltılabilir. **Doğru cevap: E.**
:::

**Sınav ipucu:** Alan sorularında önce her kaynağın alan yönünü çizime işaretleyin (⊙ ya da ⊗), sonra büyüklükleri yazıp aynı yönlüleri toplayın, zıtları çıkarın. Düz telde 1/d, elektrik yükünde 1/d² olduğunu unutmayın.

## 2. Akım Geçen İletkene Etki Eden Manyetik Kuvvet

### Kuvvetin büyüklüğü ve yönü

Manyetik alan içindeki akım taşıyan iletkene

F = B·I·L·sinθ

büyüklüğünde bir kuvvet etki eder. θ, tel ile alan arasındaki açıdır: tel alana dikken kuvvet en büyük (B·I·L), paralelken sıfırdır. Kuvvet hem akıma hem alana diktir; yönü sağ el kuralıyla bulunur: dört parmak alan yönünü, başparmak akım yönünü gösterirken avuç içi kuvvetin yönünü gösterir (ders kitaplarında farklı el kuralları kullanılabilir; hepsi aynı sonucu verir).

:::ornek Örnek 3 — Açılı telde kuvvet
0,5 T'lık düzgün manyetik alan içinde alan çizgileriyle 30° açı yapan 25 cm uzunluğundaki telden 8 A akım geçiyor. Tele etki eden manyetik kuvvet kaç N'dur?

A) 0,5
B) 1
C) 0,87
D) 0,25
E) 2
---
F = B·I·L·sinθ = 0,5·8·0,25·0,5 = 0,5 N.

B seçeneği açıyı yok sayıp sin90° almaktır; C ise sinüs yerine kosinüs kullanmaktır. **Doğru cevap: A.**
:::

### Paralel teller arasındaki kuvvet

Her tel diğerinin alanında kalır ve kuvvet hisseder. Birim uzunluğa düşen kuvvet

F/L = 2·10⁻⁷·I₁·I₂/d

olur. **Aynı yönlü akımlar birbirini çeker, zıt yönlüler iter.** Bu kural elektrik yüklerindeki "aynı işaret iter" kuralının tersidir ve sınavın en sevdiği tuzaklardandır. Kuvvetler etki-tepki çiftidir; büyük akımlı tel de küçük akımlı tel de aynı büyüklükte kuvvet hisseder.

:::ornek Örnek 4 — Üç paralel tel
Aynı düzlemde, aralarında eşit d uzaklıkları bulunan K, L ve M paralel tellerinden eşit büyüklükte I akımları geçiyor. K ve L'deki akımlar aynı yönlü, M'deki akım bunlara zıt yönlüdür. K'nin L'ye uyguladığı kuvvetin büyüklüğü F ise L teline etki eden net kuvvet nedir?

A) Sıfır
B) F, M'ye doğru
C) 2F, M'ye doğru
D) 2F, K'ye doğru
E) F, K'ye doğru
---
K ile L aynı yönlü akım taşır: K, L'yi kendine doğru çeker (K yönünde, F). M ile L zıt yönlüdür: M, L'yi iter; bu itme M'den uzağa, yani yine K yönündedir (F). Net kuvvet 2F, K'ye doğrudur.

A seçeneği kuvvetlerin zıt yönlü olduğunu varsaymaktır; bu, üç akım da aynı yönlü olsaydı doğru olurdu. **Doğru cevap: D.**
:::

### Elektrik motoru

Manyetik alandaki akım halkasının karşılıklı kenarlarına zıt yönlü kuvvetler etki eder ve halka döner (tork). Halka yarım tur döndüğünde akım yönü komütatör (kolektör) ile değiştirilerek dönmenin aynı yönde sürmesi sağlanır. Motor elektrik enerjisini mekanik enerjiye, jeneratör ise mekanik enerjiyi elektrik enerjisine dönüştürür.

**Sınav ipucu:** Paralel teller sorusunda her çift için "aynı yön → çekme, zıt yön → itme" yazın ve kuvvetleri ok olarak çizin; ortadaki tel sorularında iki kuvvetin aynı yönde toplanması sık rastlanan bir kurgudur.

## 3. Yüklü Parçacıkların Manyetik Alanda Hareketi

### Lorentz kuvveti

Manyetik alanda v hızıyla hareket eden q yüküne

F = q·v·B·sinθ

kuvveti etki eder. Kuvvet hem hıza hem alana diktir; pozitif yük için sağ el kuralıyla bulunur, negatif yükte yön tersine döner. Durgun yüke ya da alana paralel hareket eden yüke manyetik kuvvet etki etmez.

### Çembersel hareket

Alana dik giren yükte kuvvet her an hıza dik olduğu için merkezcil kuvvet görevi görür ve yük düzgün çembersel hareket yapar:

q·v·B = m·v²/r → r = m·v/(q·B), T = 2π·m/(q·B).

Önemli sonuçlar:

- Manyetik kuvvet **iş yapmaz**; sürat ve kinetik enerji sabittir, yalnız hız yönü değişir.
- Yarıçap momentumla (m·v) doğru orantılıdır.
- **Periyot hızdan bağımsızdır**; siklotron bu ilkeyle çalışır.
- Parçacık alana eğik girerse hızın alana paralel bileşeni değişmez, dik bileşeni çember çizdirir; yörünge helistir (sarmal).

:::ornek Örnek 5 — Yarıçap ve periyot
Yük/kütle oranı 5·10⁷ C/kg olan bir parçacık 0,1 T'lık düzgün manyetik alana alana dik olarak 10⁶ m/s hızla giriyor. Yörünge yarıçapı ve dolanım periyodu sırasıyla nedir?

A) 0,2 m ve 4π·10⁻⁷ s
B) 0,2 m ve 2π·10⁻⁷ s
C) 2 m ve 4π·10⁻⁷ s
D) 0,02 m ve 4π·10⁻⁶ s
E) 0,5 m ve π·10⁻⁶ s
---
r = v/((q/m)·B) = 10⁶/(5·10⁷·0,1) = 10⁶/(5·10⁶) = 0,2 m.

T = 2π/((q/m)·B) = 2π/(5·10⁶) = 0,4π·10⁻⁶ = 4π·10⁻⁷ s. Kontrol: T = 2πr/v = 2π·0,2/10⁶ = 4π·10⁻⁷ s ✓.

B seçeneği periyot formülündeki 2π'yi π almaktır. **Doğru cevap: A.**
:::

### Hız seçici ve kütle spektrometresi

Birbirine dik E ve B alanlarının bulunduğu bölgede elektriksel kuvvet (qE) ile manyetik kuvvet (qvB) zıt yönlü olabilir. Sapmadan geçen parçacıklar için qE = qvB, yani **v = E/B**'dir; bu değer yüke ve kütleye bağlı değildir. Hız seçiciden çıkan parçacıklar ikinci bir manyetik alana girdiğinde yarıçapları m/q ile orantılı olur; böylece izotoplar ayrılır. Parçacıklar durgun hâlden V gerilimiyle hızlandırılmışsa r = (1/B)·√(2mV/q) olur ve yarıçap √m ile orantılıdır.

:::ornek Örnek 6 — Hız seçiciden spektrometreye
Hız seçicide elektrik alan 3·10⁴ V/m, manyetik alan 0,2 T'dır. Seçiciden sapmadan geçen ve yük/kütle oranı 3·10⁶ C/kg olan iyonlar, 0,5 T'lık ikinci bir manyetik alana alana dik giriyor. İyonların bu alandaki yörünge yarıçapı kaç m'dir?

A) 0,25
B) 0,05
C) 1
D) 0,1
E) 0,15
---
Seçicide v = E/B = 3·10⁴/0,2 = 1,5·10⁵ m/s. İkinci alanda r = v/((q/m)·B₂) = 1,5·10⁵/(3·10⁶·0,5) = 1,5·10⁵/1,5·10⁶ = 0,1 m.

A seçeneği ikinci alan yerine seçicideki 0,2 T'lık alanı kullanmaktan doğar: 1,5·10⁵/(3·10⁶·0,2) = 0,25 m. Hız seçicinin alanı yalnız hızı belirler; yarıçapı ikinci alan belirler. **Doğru cevap: D.**
:::

:::dikkat Sık yapılan hata: manyetik kuvvetin parçacığı hızlandırdığını sanmak
Manyetik kuvvet hıza dik olduğundan parçacığın süratini değiştiremez; yalnız yönünü değiştirir. "Manyetik alan parçacığa enerji verir" ifadesi yanlıştır. Siklotronda parçacığı hızlandıran, aralıktaki elektrik alandır; manyetik alan yalnız parçacığı çembersel yolda tutar.
:::

**Sınav ipucu:** Proton–döteron–alfa karşılaştırmalarında önce soruda neyin eşit verildiğine bakın: eşit hızda r ∝ m/q, eşit momentumda r ∝ 1/q, eşit kinetik enerjide r ∝ √m/q, eşit gerilimle hızlandırmada r ∝ √(m/q). Periyot her durumda m/q ile orantılıdır.

## 4. Manyetik Akı

Bir yüzeyden geçen manyetik alan çizgilerinin ölçüsüne **manyetik akı** denir:

Φ = B·A·cosθ (birim weber, 1 Wb = 1 T·m²).

θ, alan ile **yüzeyin normali** arasındaki açıdır. Yüzey alana dikken (normal alana paralel) akı en büyük, yüzey alana paralelken akı sıfırdır. Soruda düzlem ile alan arasındaki açı verilirse cos yerine sin kullanılmalıdır. Akı üç yolla değiştirilebilir: alanın büyüklüğünü değiştirerek, yüzey alanını değiştirerek ya da yüzeyi döndürerek.

:::ornek Örnek 7 — Döndürülen bobinde ortalama emk
100 sarımlı, her sarımının alanı 0,05 m² olan bir bobin, düzlemi 0,4 T'lık düzgün manyetik alana dik konumdan alana paralel konuma 0,1 saniyede döndürülüyor. Bobinde oluşan ortalama indüksiyon emk'sı kaç volttur?

A) 2
B) 0,2
C) 40
D) 20
E) 10
---
İlk akı (düzlem alana dik): Φ₁ = 0,4·0,05 = 0,02 Wb. Son akı (düzlem alana paralel): Φ₂ = 0. ε = N·ΔΦ/Δt = 100·0,02/0,1 = 20 V.

B seçeneği sarım sayısını unutmaktır. **Doğru cevap: D.**
:::

**Sınav ipucu:** Akı sorularında açının neyle ölçüldüğünü işaretleyin: "düzlemle" verilmişse sin, "normalle" ya da "yüzeye dik doğrultuyla" verilmişse cos kullanılır.

## 5. Faraday'ın İndüksiyon Yasası

Bir devreden geçen manyetik akı değiştiğinde devrede bir emk oluşur. Bu olaya **elektromanyetik indüksiyon** denir. N sarımlı bobinde ortalama indüksiyon emk'sı

ε = −N·ΔΦ/Δt

olur. Eksi işareti Lenz yasasını, yani emk'nın akı değişimine karşı koyduğunu ifade eder. Devrenin toplam direnci R ise indüksiyon akımı I = ε/R'dir.

### Grafik yorumu

- **Φ–t grafiğinin eğimi** emk'yı verir. Eğim sıfırsa (akı sabitse) emk sıfırdır, akı ne kadar büyük olursa olsun.
- **B–t grafiğinde** eğim ΔB/Δt'dir; alan sabitse ε = N·A·ΔB/Δt.
- Eğimin işareti değişirse akımın yönü değişir.
- Akım–zaman grafiğinin altındaki alan, devreden geçen yük miktarını verir: q = N·ΔΦ/R. Bu yük, değişimin hızına bağlı değildir.

:::ornek Örnek 8 — Akı–zaman grafiğinden emk
10 sarımlı bir bobinin her sarımından geçen akı 0–2 s arasında 0'dan 0,6 Wb'ye düzgün artıyor, 2–5 s arasında sabit kalıyor, 5–6 s arasında düzgün olarak sıfıra iniyor. Bobinde oluşan emk'nın en büyük değeri kaç volttur ve hangi aralıktadır?

A) 3, 0–2 s
B) 6, 2–5 s
C) 6, 5–6 s
D) 0,6, 5–6 s
E) 2, 0–2 s
---
0–2 s: ε = 10·0,6/2 = 3 V. 2–5 s: akı sabit, ε = 0. 5–6 s: ε = 10·0,6/1 = 6 V. En büyük emk 6 V'tur ve 5–6 s aralığındadır; bu aralıktaki akım ilk aralıktakine zıt yönlüdür.

B seçeneği akının en büyük olduğu aralığı emk'nın en büyük olduğu aralık sanmaktır. **Doğru cevap: C.**
:::

:::ornek Örnek 9 — Devreden geçen yük
20 sarımlı bir bobinin her sarımından geçen akı 0,03 Wb azalıyor. Bobin ve bağlı olduğu devrenin toplam direnci 4 Ω'dur. Bu sürede devreden geçen yük kaç C'dur?

A) 0,6
B) 0,0075
C) 0,15
D) 0,3
E) Değişimin süresi bilinmeden bulunamaz
---
I = ε/R ve q = I·Δt olduğundan q = (N·ΔΦ/Δt)·Δt/R = N·ΔΦ/R = 20·0,03/4 = 0,15 C. Süre sadeleşir.

E seçeneği akımın süreye bağlı olduğunu doğru düşünür ama yükün süreden bağımsız olduğunu gözden kaçırır: hızlı değişimde akım büyük ama süre kısa, yavaş değişimde akım küçük ama süre uzundur. **Doğru cevap: C.**
:::

**Sınav ipucu:** Grafik sorularında her aralık için "akı artıyor mu, azalıyor mu, sabit mi?" diye sorun. Sabit aralıkta akım yoktur; artan ve azalan aralıklarda akımlar zıt yönlüdür; dik eğim büyük akım demektir.

## 6. Lenz Yasası

İndüksiyon akımının yönü, oluşturduğu manyetik alan **kendisini oluşturan akı değişimine karşı koyacak** biçimdedir. Uygulama adımları:

1. Dış alanın bobin içindeki yönünü belirle.
2. Akının artıp artmadığını belirle.
3. Akı artıyorsa indüksiyon alanı dış alana zıt, azalıyorsa aynı yönde olmalıdır.
4. Bu indüksiyon alanını oluşturacak akım yönünü sağ el kuralıyla bul.

Lenz yasası **enerjinin korunumunun** bir sonucudur. Yaklaşan mıknatısı bobin iter; mıknatısı yaklaştırmak için yapılan iş elektrik enerjisine dönüşür. Bobin mıknatısı çekseydi mıknatıs kendiliğinden hızlanır ve hiçbir iş yapılmadan sınırsız enerji elde edilirdi.

:::ornek Örnek 10 — Halkadan düşen mıknatıs
Düşey tutulan bir çubuk mıknatıs, yatay ve kapalı iletken bir halkanın içinden serbest düşmeye bırakılıyor. Buna göre
I. Mıknatıs halkaya yaklaşırken halka onu yukarı doğru iter.
II. Mıknatıs halkadan uzaklaşırken halka onu yukarı doğru çeker.
III. Mıknatıs halkadan geçerken ivmesi g'den küçüktür.
yargılarından hangileri doğrudur? (Hava direnci önemsiz)

A) Yalnız I
B) Yalnız III
C) I ve II
D) I, II ve III
E) II ve III
---
Yaklaşırken akı artar; halka mıknatısa benzer kutupla karşı koyar ve onu iter, kuvvet yukarıdır (I). Uzaklaşırken akı azalır; halka mıknatısı geri çekmeye çalışır, kuvvet yine yukarıdır (II). Her iki aşamada da halkanın kuvveti harekete karşıdır; ivme g'den küçüktür (III). Halka kesik olsaydı akım oluşmaz ve mıknatıs serbest düşerdi.

C seçeneği ivme yargısını atlar. **Doğru cevap: D.**
:::

:::dikkat Sık yapılan hata: indüksiyon alanını her zaman dış alana zıt sanmak
Lenz yasası "dış alana karşı koy" değil, "**akının değişimine** karşı koy" der. Akı azalırken indüksiyon akımı dış alanla aynı yönde alan oluşturarak azalmayı telafi etmeye çalışır. Yön sorularında önce akının arttığını mı azaldığını mı belirlemeden sonuca gitmeyin.
:::

**Sınav ipucu:** Lenz sorularını "bobin değişimi sevmez" cümlesiyle düşünün: yaklaşanı iter, uzaklaşanı çeker, artan akıyı azaltır, azalan akıyı destekler.

## 7. Hareketsel Emk

Manyetik alanda alan çizgilerine dik hareket eden L uzunluğundaki iletken çubukta serbest yüklere qvB kuvveti etki eder ve yükler çubuğun uçlarında birikir. Oluşan emk

ε = B·L·v

bağıntısıyla verilir. Bu, kapalı devrenin alanının değişmesi olarak da düşünülebilir: çubuk birim zamanda L·v kadar alan tarar.

Çubuk raylar üzerinde kapalı devre oluşturuyorsa akım I = B·L·v/R olur ve çubuğa harekete **zıt** yönde F = B·I·L = B²·L²·v/R manyetik kuvvet etki eder. Sabit hız için dış kuvvet bu kuvvete eşit olmalıdır; dış kuvvetin gücü F·v, dirençte harcanan güç ε²/R'ye eşittir.

Bir ucu etrafında ω açısal hızıyla dönen çubukta noktaların hızları 0'dan ω·L'ye doğrusal arttığından ortalama hız ω·L/2'dir ve ε = ½·B·ω·L² olur.

:::ornek Örnek 11 — Raylarda çubuğa etki eden kuvvet
0,8 T'lık düzgün manyetik alana dik, aralıkları 50 cm olan raylar 0,5 Ω'luk dirençle kapatılmıştır. Raylar üzerindeki çubuk 5 m/s sabit hızla çekiliyor. Çubuğa etki eden manyetik kuvvetin büyüklüğü kaç N'dur? (Çubuk ve ray dirençleri önemsiz)

A) 1,6
B) 2
C) 0,4
D) 4
E) 3,2
---
ε = B·L·v = 0,8·0,5·5 = 2 V; I = 2/0,5 = 4 A; F = B·I·L = 0,8·4·0,5 = 1,6 N. Kuvvet harekete zıttır; sabit hız için aynı büyüklükte dış kuvvet gerekir. Güç kontrolü: F·v = 8 W, ε²/R = 4/0,5 = 8 W ✓.

B seçeneği emk değerini kuvvet sanmak, D ise akımı kuvvet sanmaktır. **Doğru cevap: A.**
:::

:::ornek Örnek 12 — Dönen çubuk
50 cm uzunluğundaki iletken çubuk bir ucu etrafında 40 rad/s açısal hızla, 0,3 T'lık düzgün manyetik alana dik düzlemde dönüyor. Çubuğun uçları arasındaki potansiyel farkı kaç volttur?

A) 3
B) 6
C) 0,75
D) 1,5
E) 0,3
---
ε = ½·B·ω·L² = ½·0,3·40·0,25 = 1,5 V.

A seçeneği ½ çarpanını unutup çubuğun tamamını uç hızıyla hareket ediyor saymaktır. **Doğru cevap: D.**
:::

**Sınav ipucu:** Ray sorularında zincir hep aynıdır: emk (BLv) → akım (ε/R) → kuvvet (BIL) → güç (Fv). Bir adımı atlamak yerine dört satırı yazmak, sorunun hangi halkayı istediğini netleştirir.

## 8. Öz İndüksiyon

Bir bobinden geçen akım değiştiğinde bobinin kendi manyetik akısı değişir ve bobinde, akım değişimine karşı koyan bir emk oluşur. Buna **öz indüksiyon** denir:

ε = −L·ΔI/Δt.

L öz indüksiyon katsayısıdır (birimi henry, H). Uzun bir makara için L = μ₀·N²·A/ℓ'dir; sarım sayısının karesiyle artar, demir çekirdekle büyür.

Devre davranışı:

- **Anahtar kapanınca:** Akım bir anda en büyük değerine ulaşamaz, giderek artar. Bobin akım artışına karşı koyar.
- **Kararlı durumda:** Akım sabittir, ΔI/Δt = 0 olduğundan öz indüksiyon emk'sı yoktur. İdeal bobin düz tel gibidir.
- **Anahtar açılınca:** Akım çok kısa sürede sıfıra iner; ΔI/Δt büyük olduğundan yüksek bir emk oluşur ve anahtar uçlarında kıvılcım görülebilir.

Bobin, manyetik alanında E = ½·L·I² enerji depolar. Bu formül kondansatördeki ½·C·V²'nin manyetik karşılığıdır.

:::ornek Örnek 13 — Akım–zaman grafiğinden öz indüksiyon emk'sı
Öz indüksiyon katsayısı 0,4 H olan bir bobinden geçen akım 0–0,1 s arasında 0'dan 3 A'e düzgün artıyor, sonra sabit kalıyor. 0–0,1 s aralığında ve sonrasında bobinde oluşan öz indüksiyon emk'larının büyüklükleri sırasıyla kaç volttur?

A) 1,2 ve 1,2
B) 12 ve 12
C) 30 ve 0
D) 12 ve 0
E) 0 ve 12
---
0–0,1 s: ε = L·ΔI/Δt = 0,4·3/0,1 = 12 V. Akım sabitleşince ΔI/Δt = 0, ε = 0.

B seçeneği akım var oldukça emk'nın da var olacağını düşünmektir; emk akımın değerine değil değişimine bağlıdır. **Doğru cevap: D.**
:::

:::ornek Örnek 14 — Bobin enerjisinin oranı
Bir bobinin öz indüksiyon katsayısı yarıya indirilip bobinden geçen akım iki katına çıkarılırsa depolanan manyetik enerji kaç katına çıkar?

A) 1
B) 4
C) 1/2
D) 8
E) 2
---
E = ½·L·I²: L yarıya inince enerji yarıya iner; I iki katına çıkınca enerji dört katına çıkar. Sonuç (1/2)·4 = 2.

A seçeneği iki etkinin birbirini götürdüğünü sanmaktır; akım karesel etkili olduğu için götürmez. **Doğru cevap: E.**
:::

:::dikkat Sık yapılan hata: öz indüksiyon emk'sını akımın büyüklüğüne bağlamak
Büyük ve sabit bir akım taşıyan bobinde öz indüksiyon emk'sı sıfırdır; küçük ama hızla değişen akımda emk büyüktür. Faraday yasasının bütün biçimlerinde ortak ilke şudur: indüksiyon **değişimden** doğar. Grafik sorularında her zaman eğime bakın.
:::

**Sınav ipucu:** Bobini "elektriksel eylemsizlik" olarak düşünün: kütle hız değişimine, bobin akım değişimine karşı koyar. Anahtar kapanınca yavaş artış, açılınca kıvılcım bu benzetmeyle kolayca hatırlanır.

## 9. Alternatif Akım, Jeneratör ve Transformatör

### Jeneratör ve alternatif akım

Düzgün manyetik alanda ω açısal hızıyla dönen N sarımlı bobinde akı Φ = B·A·cos(ωt) biçiminde değişir; oluşan emk ε = N·B·A·ω·sin(ωt) olur. Emk, bobin düzlemi alana **paralelken** (akı sıfırken) en büyük, alana **dikken** (akı en büyükken) sıfırdır. Zamanla yönü ve büyüklüğü sinüs biçiminde değişen bu akıma **alternatif akım** denir.

Alternatif akımın **etkin değeri**, aynı dirençte aynı sürede aynı ısıyı üreten doğru akım değeridir: V_etkin = V_maks/√2, I_etkin = I_maks/√2. Ölçü aletleri etkin değeri gösterir. Türkiye'de şebeke gerilimi 220 V etkin değerli ve 50 Hz frekanslıdır; tepe değeri yaklaşık 311 V'tur.

Alternatif akım devrelerinde bobin ve kondansatör de akıma karşı koyar. Bobinin indüktif reaktansı X_L = 2πfL frekansla artar; kondansatörün kapasitif reaktansı X_C = 1/(2πfC) frekansla azalır. Direncin değeri ise frekanstan bağımsızdır.

:::ornek Örnek 15 — Etkin ve tepe akımı
Üzerinde "220 V – 110 W" yazan bir ısıtıcı şebekeye bağlanıyor. Isıtıcıdan geçen akımın etkin değeri ve tepe değeri yaklaşık olarak sırasıyla kaç A'dir? (√2 ≈ 1,41)

A) 0,5 ve 0,35
B) 2 ve 2,82
C) 0,5 ve 0,5
D) 0,5 ve 0,71
E) 0,71 ve 0,5
---
Etiket değerleri etkin değerlerdir: I_etkin = P/V = 110/220 = 0,5 A. Tepe değeri I_maks = √2·I_etkin ≈ 1,41·0,5 ≈ 0,71 A.

E seçeneği etkin ve tepe değerlerini yer değiştirmektir; tepe değeri her zaman etkin değerden büyüktür. **Doğru cevap: D.**
:::

### Transformatör

Ortak bir demir çekirdeğe sarılmış iki bobinden oluşur. Birincil bobindeki alternatif akım çekirdekte değişen akı oluşturur; bu akı ikincil bobinde emk indükler. İdeal transformatörde:

V₁/V₂ = N₁/N₂, V₁·I₁ = V₂·I₂, I₁/I₂ = N₂/N₁.

Gerilim yükselten transformatörde akım azalır, gerilim düşürende akım artar. Gerçek transformatörde verim η = P₂/P₁ < 1'dir; kayıplar sargı direncinden, çekirdekteki girdap akımlarından ve histerezisten doğar. Çekirdeğin ince, yalıtılmış levhalardan yapılması girdap akımlarını azaltır. Transformatör **doğru akımla çalışmaz**, çünkü sabit akım değişmeyen akı üretir.

### Enerji iletiminde yüksek gerilim

Hatlarda kaybolan güç P_kayıp = I²·R'dir. Aynı güç yüksek gerilimle iletilirse akım küçülür ve kayıp akımın karesiyle azalır. Santrallerde üretilen elektrik bu yüzden transformatörlerle yükseltilip iletilir, şehirlere yakın yerlerde düşürülür.

:::ornek Örnek 16 — İletim kaybı
110 kW'lık bir güç, toplam direnci 5 Ω olan bir hat üzerinden önce 11 kV, sonra 110 kV gerilimle iletiliyor. Birinci durumdaki hat kaybının ikinci durumdakine oranı kaçtır?

A) 10
B) 1
C) 100
D) 1/10
E) 1/100
---
11 kV'ta I = 110 000/11 000 = 10 A, kayıp 10²·5 = 500 W. 110 kV'ta I = 1 A, kayıp 1²·5 = 5 W. Oran 500/5 = 100.

A seçeneği kaybın akımla doğrusal arttığını sanmaktır; kayıp akımın karesiyle orantılıdır. **Doğru cevap: C.**
:::

:::ornek Örnek 17 — Transformatörde sarım sayısı
İdeal bir transformatör 220 V'luk şebekeye bağlanarak 11 V'luk bir cihazı çalıştırıyor. Birincil bobinde 2000 sarım bulunduğuna göre ikincil bobindeki sarım sayısı ve cihaz 2 A çektiğinde birincil akım nedir?

A) 100 sarım; 0,1 A
B) 100 sarım; 40 A
C) 40 000 sarım; 0,1 A
D) 200 sarım; 0,2 A
E) 100 sarım; 2 A
---
N₂ = N₁·V₂/V₁ = 2000·11/220 = 100 sarım. Güç korunumu: 220·I₁ = 11·2 → I₁ = 0,1 A.

B seçeneği akımların da gerilimler gibi sarım sayısıyla doğru orantılı olduğunu sanmaktır. **Doğru cevap: A.**
:::

**Sınav ipucu:** Transformatör sorularında gerilim oranını sarım oranından, akım oranını güç korunumundan bulun. "Doğru akım", "pil" ya da "sabit akım" ifadeleri gördüğünüzde ikincil gerilimin sıfır olduğunu hatırlayın.

## 10. Özet Tablo

| Büyüklük | Bağıntı | Not |
|---|---|---|
| Düz tel alanı | B = 2·10⁻⁷·I/d | 1/d ile azalır |
| Halka merkezi | B = 2π·10⁻⁷·I/r | N sarımda ×N |
| Akım makarası | B = μ₀·N·I/ℓ | İçeride düzgün |
| Tele kuvvet | F = B·I·L·sinθ | Paralel akımlar çeker |
| Yüke kuvvet | F = q·v·B·sinθ | İş yapmaz |
| Yarıçap / periyot | r = mv/qB; T = 2πm/qB | T hızdan bağımsız |
| Akı | Φ = B·A·cosθ | θ: normalle açı |
| Faraday | ε = N·ΔΦ/Δt | Eğim emk'dır |
| Hareketsel emk | ε = B·L·v; ½·B·ω·L² | Dönen çubukta ½ |
| Öz indüksiyon | ε = L·ΔI/Δt; E = ½·L·I² | L ∝ N²/ℓ |
| Etkin değer | V_etkin = V_maks/√2 | Ölçü aletleri gösterir |
| Transformatör | V₁/V₂ = N₁/N₂ = I₂/I₁ | Yalnız AA ile |

:::akilda Akılda kalsın
Akım manyetik alan doğurur, değişen manyetik alan akım doğurur. Telin alanı 1/d ile azalır. Aynı yönlü akımlar çeker. Manyetik kuvvet iş yapmaz; periyot hızdan bağımsızdır. İndüksiyon emk'sı akının değerine değil değişim hızına bağlıdır. Lenz: bobin değişimi sevmez; yaklaşanı iter, uzaklaşanı çeker. Dönen bobinde akı en büyükken emk sıfırdır. Transformatör yalnız alternatif akımla çalışır; gerilim düşerse akım artar.
:::

**Sınav ipucu:** Bu tabloyu iki sütunlu düşünün: "alan üreten" bağıntılar (tel, halka, makara) ve "alandan etkilenen" bağıntılar (kuvvet, akı, emk). Bir soru hangi sütundan başlıyorsa çözüm de o sütundan başlar.

## 11. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Bileşke manyetik alan:** İki ya da üç telin, tel ile halkanın bir noktadaki alanı; sıfır noktası (karekök yok).
2. **Paralel teller ve kuvvet:** Ortadaki tele net kuvvet; aynı yön–çekme, zıt yön–itme.
3. **Yüklü parçacık:** Yarıçap, periyot, karşılaştırma (proton, alfa, döteron), hız seçici, kütle spektrometresi, yön bulma.
4. **Akı ve Faraday:** Φ–t ya da B–t grafiğinden emk ve akım yönü; döndürülen bobinde ortalama emk; devreden geçen yük.
5. **Lenz yorum soruları:** Mıknatıs–bobin, halkadan düşen mıknatıs, iç içe halkalar; öncüllü I-II-III biçiminde.
6. **Hareketsel emk:** Ray üzerinde çubuk, limit hız, dönen çubuk; enerji korunumu kontrolü.
7. **Öz indüksiyon:** Anahtar açılıp kapanırken akımın davranışı, I–t grafiği, depolanan enerji.
8. **Alternatif akım ve transformatör:** Etkin değer, sarım–gerilim–akım oranları, verim, iletim kaybı, reaktansın frekansla değişimi.

### Zaman kazandıran stratejiler

- **Yön için tek bir kural seç:** Tüm sağ el kurallarını karıştırmak yerine birini (ör. vektörel çarpım v × B) iyice öğrenip her durumda onu kullanın.
- **Eşit verileni belirle:** Parçacık karşılaştırmalarında eşit hız, eşit momentum, eşit enerji ayrımı sonucu tamamen değiştirir.
- **Grafiklerde eğime bak:** İndüksiyon her zaman bir değişim hızıdır; Φ–t, B–t ve I–t grafiklerinde eğim, emk'yı verir.
- **Enerji ile doğrula:** Ray sorularında dış kuvvetin gücünü dirençteki güçle karşılaştırın; eşit değilse bir adım hatalıdır.

### Çalışma önerisi

Önce alan kaynaklarını ve sağ el kurallarını çizimle pekiştirin, ardından Faraday–Lenz ikilisine geçin. Elektrik alan ve potansiyel konusundaki yüklü parçacık hareketiyle bu bölümdeki çembersel hareket aynı soruda birleşebilir; iki konuyu birlikte tekrar etmek verimlidir. Hap kartlarındaki "hot" kartları deneme öncesi mutlaka gözden geçirin.

**Sınav ipucu:** AYT'de bu konudan gelen sorular çoğu zaman kısa işlemli ama kavramsal olarak derin sorulardır. Formülü yazmadan önce "akı değişiyor mu?" ve "kuvvet hıza dik mi?" sorularını sormak, çeldiricilerin büyük kısmını işlem yapmadan eler.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Fizik Dersi Öğretim Programı'nın 11. sınıf "Elektrik ve Manyetizma" ünitesindeki manyetizma, elektromanyetik indüksiyon, alternatif akım ve transformatörler konuları ile ÖSYM YKS AYT Fizik testinin kapsamı esas alınarak hazırlanmıştır. Alternatif akım ve transformatör başlıkları, görev kapsamındaki öz indüksiyonla doğrudan ilişkili oldukları ve aynı ünitede yer aldıkları için eklenmiştir. 2024'ten itibaren uygulanan Türkiye Yüzyılı Maarif Modeli programında ünite yapısı değişebileceğinden ÖSYM'nin güncel kılavuzu izlenmelidir. Sabitler: μ₀ = 4π·10⁻⁷ T·m/A. Örnek ve test sorularının tamamı özgündür; sayısal sonuçlar ayrıca hesaplanarak kontrol edilmiştir.
:::
