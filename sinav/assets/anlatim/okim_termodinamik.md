:::bilgi Bu konuda neler öğreneceksiniz?
- Sistem-çevre kavramlarını, hal fonksiyonlarını ve termodinamiğin birinci yasasını (ΔU = q + w)
- Hacim işini, entalpiyi, ΔH ile ΔU arasındaki ilişkiyi ve kalorimetri hesaplarını
- Hess yasasını, standart oluşum entalpilerini, bağ enerjilerini ve Kirchhoff yasasını
- Entropiyi, ikinci ve üçüncü yasayı, faz geçişlerinde ve ısıtmada entropi değişimini
- Gibbs serbest enerjisini, istemlilik ölçütünü ve dönüm sıcaklığını
- ΔG ile denge sabiti arasındaki ilişkiyi (ΔG° = −RT ln K, ΔG = ΔG° + RT ln Q) ve van't Hoff eşitliğini
- Tepkime hızını, hız yasasını, integre hız denklemlerini ve yarılanma süresini
- Arrhenius eşitliğini, çarpışma ve geçiş hâli kuramlarını, katalizi ve tepkime mekanizmalarını
- Termodinamik ve kinetik konularındaki yaygın kavram yanılgılarını ve öğretim stratejilerini
:::

Termodinamik bir tepkimenin "olabilir mi?" sorusunu, kinetik ise "ne kadar hızlı olur?" sorusunu yanıtlar. ÖABT Kimya testinde bu iki alan çoğu zaman birlikte sorulur: bir soruda ΔG° hesaplanır, hemen ardından aynı tepkimenin hız yasası ya da etkinleşme enerjisi istenir. Bu anlatım Petrucci Genel Kimya ile Atkins Fizikokimya düzeyindedir. Aksi belirtilmedikçe R = 8,314 J/(mol·K), standart basınç 1 bar ve standart sıcaklık 298 K alınacaktır. Kimya geleneğine uygun olarak (s) sıvı, (k) katı, (g) gaz hâlini gösterir.

## 1. Temel Kavramlar ve Termodinamiğin Birinci Yasası

**Sistem**, incelediğimiz evren parçasıdır; geri kalan her şey **çevre**dir. Açık sistem madde ve enerji, kapalı sistem yalnız enerji alışverişi yapar; yalıtılmış sistem hiçbirini yapmaz. Termos şişesi yaklaşık yalıtılmış, kapağı kapalı bir balon kapalı, kapağı açık bir beher açık sisteme örnektir.

**Hal fonksiyonu**, değeri yalnız sistemin o anki hâline bağlı olan niceliktir: iç enerji (U), entalpi (H), entropi (S), Gibbs enerjisi (G), basınç, hacim ve sıcaklık. Isı (q) ve iş (w) ise **yol fonksiyonu**dur; aynı başlangıç ve bitiş hâlleri arasında farklı yollarla farklı değerler alır. Dağa hangi patikadan çıkarsanız çıkın yükseklik farkı (hal fonksiyonu) aynıdır, yürüdüğünüz mesafe (yol fonksiyonu) ise değişir.

Birinci yasa enerjinin korunumudur:

ΔU = q + w

IUPAC kuralına göre sisteme giren ısı ve sisteme yapılan iş pozitiftir. Sistem ısı veriyorsa q < 0, çevreye iş yapıyorsa w < 0 olur. Eski fizik kitaplarında ΔU = q − w biçiminde yazılan bağıntıda w sistemin yaptığı iştir; iki kuralı karıştırmak en sık işaret hatasının kaynağıdır.

### Hacim işi

Sabit dış basınca karşı genleşmede w = −P(dış)·ΔV'dir. Vakuma (P(dış) = 0) genleşmede iş yapılmaz. Tersinir izotermal ideal gaz genleşmesinde iş en büyük değerini alır:

w = −nRT ln(V₂/V₁)

İdeal gazın iç enerjisi yalnız sıcaklığa bağlı olduğundan izotermal süreçte ΔU = 0 ve q = −w'dir. Adyabatik süreçte ise q = 0 ve ΔU = w'dir.

:::ornek Örnek 1 — Birinci yasada işaret
Bir pistonlu silindirdeki gaz sıkıştırılırken çevre gaz üzerine 500 J iş yapıyor, aynı sürede gaz çevreye 200 J ısı veriyor. Gazın iç enerji değişimi kaç J'dür?

A) −700
B) −300
C) +200
D) +300
E) +700
---
Sıkıştırmada çevre sisteme iş yaptığından w = +500 J, sistem ısı verdiği için q = −200 J'dür. ΔU = q + w = −200 + 500 = +300 J bulunur.

+700 J ısının işaretini yanlış almaktan, −300 J iki işareti birden ters çevirmekten doğar. Sıkıştırılan gazın ısınma eğiliminde olması, iç enerjinin arttığını gösteren gündelik bir kanıttır. **Doğru cevap: D.**
:::

**Sınav ipucu:** İşaret sorularında önce "enerji sisteme mi giriyor, sistemden mi çıkıyor?" sorusunu sorun; giren her şey pozitif, çıkan her şey negatiftir.

## 2. Entalpi, Isı Kapasitesi ve Kalorimetri

Kimyasal tepkimelerin çoğu sabit basınçta (açık kapta) gerçekleştiğinden **entalpi** tanımlanmıştır: H = U + PV. Sabit basınçta ve yalnız hacim işi varken ΔH = qₚ, sabit hacimde ise ΔU = qᵥ'dir. Gaz içeren tepkimelerde iki büyüklük arasındaki fark:

ΔH = ΔU + Δn(gaz)·RT

Burada Δn yalnız gaz fazındaki ürün ve giren katsayılarının farkıdır. Gaz mol sayısı değişmeyen ya da yalnız katı ve sıvı içeren tepkimelerde ΔH ≈ ΔU'dur.

**Isı kapasitesi** C = q/ΔT'dir. Molar ısı kapasiteleri için ideal gazda Cₚ,m − Cᵥ,m = R ilişkisi geçerlidir; tek atomlu ideal gazda Cᵥ,m = 3R/2 ve Cₚ,m = 5R/2'dir. Öz ısı (c) ile q = m·c·ΔT yazılır.

### Kalorimetre türleri

| Kalorimetre | Ölçülen | Bağıntı |
|---|---|---|
| Kahve fincanı (sabit basınç) | qₚ = ΔH | q = m·c·ΔT |
| Bomba (sabit hacim) | qᵥ = ΔU | q = C(kalorimetre)·ΔT |

Kalorimetride tepkimenin ısısı ile kalorimetrenin (ve çözeltinin) aldığı ısı eşit büyüklükte, zıt işaretlidir: q(tepkime) = −q(kalorimetre). Sıcaklık artıyorsa tepkime ekzotermiktir.

:::ornek Örnek 2 — ΔU'dan ΔH'ye geçiş
CO(g) + ½O₂(g) → CO₂(g) tepkimesi için bomba kalorimetresinde 298 K'de ΔU = −281,7 kJ ölçülüyor. Aynı sıcaklıkta tepkimenin ΔH değeri yaklaşık kaç kJ'dür?

A) −284,2
B) −282,9
C) −281,7
D) −280,5
E) −279,2
---
Gaz mol sayısı farkı Δn = 1 − 1,5 = −0,5'tir. ΔH = ΔU + ΔnRT = −281,7 + (−0,5)(8,314·10⁻³)(298) = −281,7 − 1,24 ≈ −282,9 kJ bulunur.

Δn'yi +0,5 almak −280,5 kJ verir; Δn = −1 almak −284,2 kJ'e götürür. Gaz mol sayısı azaldığında ΔH, ΔU'dan daha negatiftir, çünkü sabit basınçta çevre sisteme iş yapar. **Doğru cevap: B.**
:::

:::ornek Örnek 3 — Bomba kalorimetresi
Isı kapasitesi 10,0 kJ/°C olan bir bomba kalorimetresinde 1,80 g glukoz (C₆H₁₂O₆, 180 g/mol) yakıldığında sıcaklık 2,80 °C artıyor. Glukozun molar yanma iç enerjisi kaç kJ/mol'dür?

A) −28,0
B) −280
C) −1400
D) −2800
E) −5600
---
Kalorimetrenin aldığı ısı q = 10,0 · 2,80 = 28,0 kJ'dür. Yakılan glukoz 1,80/180 = 0,0100 mol olduğundan ΔU = −28,0/0,0100 = −2800 kJ/mol bulunur.

−28,0 kJ/mol değeri mol başına çevirmeyi unutmaktır. Bomba kalorimetresi sabit hacimde çalıştığı için doğrudan ΔU'yu verir; glukoz yanmasında Δn(gaz) = 6 − 6 = 0 olduğundan bu değer ΔH'ye de çok yakındır. **Doğru cevap: D.**
:::

**Sınav ipucu:** Kalorimetri sorularında kütlenin hangi çözeltiye ait olduğunu (karışımın toplam kütlesi) ve sonucun mol başına mı, gram başına mı istendiğini mutlaka kontrol edin.

## 3. Hess Yasası, Oluşum Entalpileri ve Bağ Enerjileri

Entalpi hal fonksiyonu olduğundan bir tepkimenin ΔH değeri izlenen basamak sayısından bağımsızdır (**Hess yasası**). Kurallar:

- Tepkime ters çevrilirse ΔH'nin işareti değişir.
- Tepkime bir sayıyla çarpılırsa ΔH de aynı sayıyla çarpılır.
- Tepkimeler toplanırsa ΔH'ler toplanır.

**Standart oluşum entalpisi** (ΔH°f), 1 mol bileşiğin standart hâldeki elementlerinden oluşmasının entalpi değişimidir. Elementin en kararlı hâli için ΔH°f = 0'dır: O₂(g), C(grafit), Br₂(s), Hg(s), I₂(k). Tepkime entalpisi:

ΔH° = ΣnΔH°f(ürünler) − ΣnΔH°f(girenler)

**Bağ enerjileri** gaz fazındaki tepkimelerin entalpisini tahmin etmekte kullanılır: ΔH ≈ Σ(kırılan bağ enerjileri) − Σ(oluşan bağ enerjileri). Bağ kırmak her zaman enerji ister, bağ oluşumu enerji açığa çıkarır. Ortalama değerler kullanıldığından sonuç yaklaşıktır.

**Kirchhoff yasası** tepkime entalpisinin sıcaklıkla değişimini verir: ΔH(T₂) = ΔH(T₁) + ΔCₚ·(T₂ − T₁). Burada ΔCₚ ürünlerle girenlerin ısı kapasiteleri farkıdır.

:::ornek Örnek 4 — Hess yasası
S(k) + O₂(g) → SO₂(g) ΔH = −296,8 kJ
2SO₂(g) + O₂(g) → 2SO₃(g) ΔH = −197,8 kJ
Bu verilere göre S(k) + 3/2 O₂(g) → SO₃(g) tepkimesinin entalpisi kaç kJ'dür?

A) −494,6
B) −395,7
C) −296,8
D) −99,0
E) +395,7
---
Hedef tepkime, birinci tepkime ile ikinci tepkimenin yarısının toplamıdır: −296,8 + (−197,8/2) = −296,8 − 98,9 = −395,7 kJ.

İkinci tepkimeyi yarıya bölmeden toplamak −494,6 kJ verir. Ara ürün SO₂'nin iki tarafta sadeleşip sadeleşmediğini kontrol etmek, doğru katsayıyı bulmanın en güvenli yoludur. **Doğru cevap: B.**
:::

:::ornek Örnek 5 — Bağ enerjisiyle hidrojenleme
Ortalama bağ enerjileri (kJ/mol) C=C 614, H−H 436, C−C 347 ve C−H 414 olduğuna göre C₂H₄(g) + H₂(g) → C₂H₆(g) tepkimesinin entalpisi yaklaşık kaç kJ'dür?

A) −539
B) −125
C) −89
D) +125
E) +539
---
Tepkimede kırılan bağlar bir C=C ve bir H−H'dir: 614 + 436 = 1050 kJ. Oluşan bağlar bir C−C ve iki yeni C−H'dir: 347 + 2(414) = 1175 kJ. Etilendeki dört C−H bağı değişmeden kaldığı için hesaba katılmaz. ΔH ≈ 1050 − 1175 = −125 kJ.

Farkı ters almak +125 kJ verir. Yalnız değişen bağları saymak işlemi hem kısaltır hem hatayı azaltır. Deneysel değer (yaklaşık −137 kJ) ile fark, bağ enerjilerinin ortalama olmasından kaynaklanır. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata
"Bağ kırılırken enerji açığa çıkar" yanılgısı çok yaygındır; öğrenciler yakıtların "bağlarında enerji depolandığını" düşünür. Oysa her bağın kırılması enerji ister. Yanma tepkimesinin ekzotermik olması, ürünlerde (CO₂, H₂O) oluşan bağların girenlerde kırılanlardan daha güçlü olmasındandır. Bir diğer hata, oluşum entalpisi sıfır olan maddeleri seçerken "element" demenin yetmediğini unutmaktır: O₃, C(elmas) ve Br₂(g) elementtir ama standart oluşum entalpileri sıfır değildir.
:::

**Sınav ipucu:** Hess sorularında önce hedef tepkimedeki her maddenin hangi verilen tepkimede ve hangi tarafta bulunduğunu işaretleyin; ters çevirme ve çarpma kararlarını bu işaretlemeden çıkarın.

## 4. Entropi, İkinci ve Üçüncü Yasa

**Entropi** (S), bir sistemin enerjisinin dağılabileceği mikro hâllerin sayısıyla ilgilidir: S = k ln W (Boltzmann). Tersinir ısı aktarımında dS = dq(tersinir)/T'dir.

**İkinci yasa:** İstemli bir süreçte evrenin entropisi artar: ΔS(evren) = ΔS(sistem) + ΔS(çevre) > 0. Sabit sıcaklık ve basınçta çevrenin entropi değişimi ΔS(çevre) = −ΔH(sistem)/T'dir; ekzotermik tepkime çevrenin entropisini artırır.

**Üçüncü yasa:** 0 K'de kusursuz kristal hâlindeki saf bir maddenin entropisi sıfırdır. Bu sayede maddelerin mutlak entropileri (S°) ölçülebilir; 298 K'de elementlerin S° değerleri sıfır değildir.

### Entropi değişimini hesaplama

- Faz geçişinde (denge sıcaklığında): ΔS = ΔH(geçiş)/T. **Trouton kuralına** göre pek çok sıvının buharlaşma entropisi yaklaşık 85–88 J/(mol·K)'dir; hidrojen bağı yapan su ve alkoller bu değerden saparak daha büyük değer verir.
- Sıcaklık değişiminde: ΔS = n·Cₚ,m·ln(T₂/T₁).
- İdeal gazın izotermal genleşmesinde: ΔS = nR ln(V₂/V₁).
- Tepkimede: ΔS° = ΣnS°(ürünler) − ΣnS°(girenler).

Entropi niteliksel olarak şu durumlarda artar: katı → sıvı → gaz geçişi, gaz mol sayısının artması, sıcaklık artışı, hacim artışı, karışma ve çoğu katının çözünmesi.

:::ornek Örnek 6 — Entropi işareti (öncüllü)
I. 2H₂O₂(s) → 2H₂O(s) + O₂(g)
II. Ag⁺(suda) + Cl⁻(suda) → AgCl(k)
III. N₂O₄(g) → 2NO₂(g)
IV. H₂O(g) → H₂O(k)
Yukarıdaki süreçlerden hangilerinde sistemin entropisi artar?

A) Yalnız I
B) I ve III
C) II ve IV
D) I, II ve III
E) I, III ve IV
---
I'de sıvıdan gaz (O₂) oluşur, III'te gaz mol sayısı 1'den 2'ye çıkar: ikisinde de entropi artar. II'de çözeltideki serbest iyonlar düzenli bir kristal örgüye girer (çökelme), IV'te gaz doğrudan katıya geçer (kırağılaşma): ikisinde de entropi azalır.

Gaz mol sayısındaki değişim entropi işaretinin en güçlü göstergesidir; gaz içermeyen süreçlerde ise düzenliliğe (kristal mi, çözelti mi) bakılır. **Doğru cevap: B.**
:::

:::ornek Örnek 7 — Çevrenin entropisi
Bir tepkime 298 K'de çevreye 59,6 kJ ısı veriyor ve sistemin entropisi 120 J/K azalıyor. Evrenin entropi değişimi ve sürecin istemliliği için hangisi doğrudur?

A) −320 J/K; istemsiz
B) −120 J/K; istemsiz
C) +80 J/K; istemli
D) +200 J/K; istemli
E) +320 J/K; istemli
---
ΔS(çevre) = −ΔH/T = 59 600/298 = +200 J/K'dir. ΔS(evren) = −120 + 200 = +80 J/K > 0 olduğundan süreç istemlidir.

Sistemin entropisi azalsa bile çevreye verilen ısı çevrenin entropisini daha çok artırabilir; buzun 0 °C'nin altında donması bunun gündelik örneğidir. +200 J/K yalnız çevrenin değişimidir; −120 J/K ise yalnız sisteme bakmaktır. **Doğru cevap: C.**
:::

**Sınav ipucu:** "Sistemin entropisi azalıyorsa süreç istemsizdir" diye düşünmeyin; ikinci yasa evrenin entropisinden söz eder ve bu yüzden sınavda ΔS(çevre) mutlaka hesaba katılmalıdır.

## 5. Gibbs Serbest Enerjisi ve İstemlilik

Sabit sıcaklık ve basınçta ΔS(evren) = −ΔG/T olduğundan istemlilik ölçütü yalnız sistem büyüklükleriyle yazılabilir:

ΔG = ΔH − TΔS

ΔG < 0 ise süreç istemli, ΔG > 0 ise istemsiz (ters yönü istemli), ΔG = 0 ise sistem dengededir. ΔG aynı zamanda sistemden alınabilecek en büyük faydalı (hacim dışı) iştir; elektrokimyasal hücrelerde bu iş elektrik işidir.

| ΔH | ΔS | İstemlilik |
|---|---|---|
| − | + | Her sıcaklıkta istemli |
| + | − | Hiçbir sıcaklıkta istemli değil |
| − | − | Düşük sıcaklıkta istemli (T < ΔH/ΔS) |
| + | + | Yüksek sıcaklıkta istemli (T > ΔH/ΔS) |

İşaretler aynıysa **dönüm sıcaklığı** T = ΔH/ΔS'dir. Bu hesapta ΔH'nin kJ, ΔS'nin J/K biriminde verildiğine dikkat edin.

Standart oluşum Gibbs enerjileriyle de hesap yapılabilir: ΔG° = ΣnΔG°f(ürünler) − ΣnΔG°f(girenler). İstemsiz bir tepkime, ΔG'si yeterince negatif bir tepkimeyle **eşleştirilerek** yürütülebilir; canlılarda ATP hidrolizi bu görevi üstlenir.

:::ornek Örnek 8 — Erime ve sıcaklık
Buzun erimesi için ΔH = +6,01 kJ/mol ve ΔS = +22,0 J/(mol·K)'dir. Bu değerlerin sıcaklıkla değişmediği kabul edilirse −10 °C (263 K) ve +10 °C (283 K) için ΔG değerleri sırasıyla kaç J/mol'dür?

A) −224 ve +216
B) +224 ve −216
C) +5786 ve +6226
D) 0 ve 0
E) −216 ve −224
---
263 K'de ΔG = 6010 − 263·22,0 = 6010 − 5786 = +224 J/mol (istemsiz). 283 K'de ΔG = 6010 − 6226 = −216 J/mol (istemli). Dönüm sıcaklığı 6010/22,0 ≈ 273 K'dir; bu, buzun normal erime noktasıdır.

Sonuç sezgimizle uyumludur: buz 0 °C'nin altında erimez, üstünde erir. +5786 ve +6226 yalnız TΔS terimleridir. **Doğru cevap: B.**
:::

**Sınav ipucu:** ΔH ve ΔS aynı işaretliyse soru büyük olasılıkla dönüm sıcaklığını soruyordur; T = ΔH/ΔS'yi hesaplamadan önce birimleri eşitleyin, sonucu Celsius'a çevirmeyi unutmayın.

## 6. Gibbs Enerjisi ve Kimyasal Denge

Herhangi bir bileşimde Gibbs enerjisi değişimi tepkime bölümüne bağlıdır:

ΔG = ΔG° + RT ln Q

Dengede ΔG = 0 ve Q = K olduğundan:

ΔG° = −RT ln K

Bu bağıntının yorumu önemlidir: ΔG° bir tepkimenin "gerçekleşip gerçekleşmeyeceğini" değil, **dengenin nerede kurulacağını** belirler. K > 1 ise ΔG° < 0'dır ve dengede ürünler baskındır; K < 1 ise ΔG° > 0'dır ama Q yeterince küçükse tepkime yine ileri yönde ilerler. Gaz tepkimelerinde K, kısmi basınçlarla (bar) yazılan termodinamik sabittir; çözeltilerde molar derişimlerle yazılır.

**van't Hoff eşitliği** denge sabitinin sıcaklıkla değişimini verir:

ln(K₂/K₁) = −(ΔH°/R)(1/T₂ − 1/T₁)

Endotermik tepkimede sıcaklık arttıkça K büyür, ekzotermik tepkimede küçülür; bu, Le Chatelier ilkesinin nicel karşılığıdır. ln K – 1/T grafiğinin eğimi −ΔH°/R'dir.

:::ornek Örnek 9 — Oluşum Gibbs enerjilerinden K
ΔG°f değerleri NO₂(g) için +51,3 kJ/mol, N₂O₄(g) için +97,9 kJ/mol'dür. 2NO₂(g) ⇌ N₂O₄(g) tepkimesinin 298 K'deki denge sabiti yaklaşık kaçtır?

A) 0,15
B) 1,0
C) 2,7
D) 6,7
E) 110
---
ΔG° = 97,9 − 2(51,3) = −4,7 kJ/mol'dür. ln K = −ΔG°/RT = 4700/(8,314·298) = 1,90 ve K = e^1,90 ≈ 6,7 bulunur.

K > 1 ve ΔG° < 0 birbiriyle tutarlıdır; dimerleşme oda sıcaklığında hafifçe ürünleri kayırır. 0,15 değeri tepkimeyi ters yönde düşünmekten (1/6,7) gelir. NO₂ katsayısını 1 alırsanız ΔG° = +46,6 kJ/mol gibi tamamen farklı bir sonuç bulursunuz. **Doğru cevap: D.**
:::

:::dikkat Sık yapılan hata
ΔG° ile ΔG'yi karıştırmak bu konudaki en ciddi kavram hatasıdır. ΔG° yalnız bütün maddelerin standart hâlde (1 bar, 1 M) bulunduğu özel bileşime aittir ve sabittir; ΔG ise bileşime göre değişir ve tepkime ilerledikçe sıfıra yaklaşır. "ΔG° > 0 olan tepkime hiç gerçekleşmez" ifadesi yanlıştır: K küçük de olsa sıfır değildir ve saf girenlerle başlayan bir karışımda bir miktar ürün mutlaka oluşur. Bir diğer hata da ln yerine log kullanıp 2,303 çarpanını unutmaktır.
:::

**Sınav ipucu:** Seçeneklerde aynı büyüklüğün pozitif ve negatif hâlleri ile 2,303 kat farklı bir değer birlikte bulunuyorsa, soru tam olarak ln-log ve işaret dikkatinizi sınıyordur.

## 7. Tepkime Hızı ve Hız Yasası

aA + bB → cC + dD tepkimesinin hızı, katsayılara bölünmüş derişim değişimidir:

hız = −(1/a)Δ[A]/Δt = −(1/b)Δ[B]/Δt = (1/c)Δ[C]/Δt = (1/d)Δ[D]/Δt

Bu tanım sayesinde hangi madde üzerinden ölçülürse ölçülsün tepkimenin tek bir hızı olur. Anlık hız, derişim-zaman eğrisine çizilen teğetin eğimidir.

**Hız yasası** hız = k[A]ᵐ[B]ⁿ biçiminde yazılır. m ve n **deneyle** belirlenen tepkime dereceleridir; net tepkimenin katsayılarına eşit olmak zorunda değildir ve kesirli ya da sıfır olabilir. k hız sabitidir; derişime bağlı değildir, sıcaklık ve katalizörle değişir. Toplam derece n ise k'nin birimi M^(1−n)·s⁻¹'dir.

**Başlangıç hızları yöntemi:** Bir maddenin derişimi değiştirilirken diğerleri sabit tutulur. Derişim x katına çıktığında hız xᵐ katına çıkıyorsa o maddeye göre derece m'dir.

:::ornek Örnek 10 — Başlangıç hızları
X + Y → ürünler tepkimesi için sabit sıcaklıkta şu veriler elde ediliyor:
Deney 1: [X] = 0,010 M, [Y] = 0,010 M, hız = 1,2·10⁻³ M/s
Deney 2: [X] = 0,020 M, [Y] = 0,010 M, hız = 2,4·10⁻³ M/s
Deney 3: [X] = 0,010 M, [Y] = 0,020 M, hız = 4,8·10⁻³ M/s
Hız yasası ve hız sabiti hangi seçenekte doğru verilmiştir?

A) hız = k[X][Y]; k = 12 M⁻¹·s⁻¹
B) hız = k[X]²[Y]; k = 1,2·10³ M⁻²·s⁻¹
C) hız = k[X][Y]²; k = 1,2·10³ M⁻²·s⁻¹
D) hız = k[X][Y]²; k = 12 M⁻²·s⁻¹
E) hız = k[Y]²; k = 12 M⁻¹·s⁻¹
---
Deney 1→2: [X] iki kat, hız iki kat → X'e göre birinci derece. Deney 1→3: [Y] iki kat, hız dört kat → Y'ye göre ikinci derece. k = 1,2·10⁻³ / (0,010 · 0,010²) = 1,2·10³ M⁻²·s⁻¹.

Dereceleri karıştırmak hız = k[X]²[Y] seçeneğine götürür. Toplam derece 3 olduğundan birim M⁻²·s⁻¹'dir; aynı yasaya farklı sayısal k veren seçenek ise kuvvet almayı unutmaktan doğar. **Doğru cevap: C.**
:::

**Sınav ipucu:** Başlangıç hızları tablosunda, yalnız bir maddenin derişiminin değiştiği iki deneyi eşleştirin; üç maddeli tablolarda bile her derece bu eşleştirmeyle tek satırda bulunur.

## 8. İntegre Hız Yasaları ve Yarılanma Süresi

Hız yasası integre edildiğinde derişimin zamana bağlı ifadesi elde edilir:

| Derece | İntegre yasa | Doğrusal grafik | Yarılanma süresi |
|---|---|---|---|
| 0 | [A] = [A]₀ − kt | [A]–t (eğim −k) | [A]₀/2k |
| 1 | ln[A] = ln[A]₀ − kt | ln[A]–t (eğim −k) | 0,693/k |
| 2 | 1/[A] = 1/[A]₀ + kt | 1/[A]–t (eğim +k) | 1/(k[A]₀) |

Birinci derece tepkimelerde yarılanma süresi derişimden bağımsızdır: n yarılanma sonra kalan kesir (½)ⁿ'dir. Radyoaktif bozunma ve pek çok ayrışma tepkimesi birinci derecedendir. İkinci derecede her yarılanma bir öncekinin iki katı sürer; sıfırıncı derecede ise her yarılanma bir öncekinin yarısı kadar sürer.

:::ornek Örnek 11 — Radyokarbon tarihlendirme
¹⁴C'nin yarılanma süresi 5730 yıldır. Bir arkeolojik ahşap örneğinde ¹⁴C aktivitesinin canlı ağaçtakinin 1/8'ine düştüğü ölçülüyor. Örneğin yaşı yaklaşık kaç yıldır?

A) 716
B) 5730
C) 11 460
D) 17 190
E) 45 840
---
Radyoaktif bozunma birinci derecedendir; 1/8 = (½)³ olduğundan üç yarılanma süresi geçmiştir: 3 · 5730 = 17 190 yıl.

45 840 yıl, 8 yarılanma saymaktan (1/8 ile 8'i karıştırmaktan), 716 yıl ise süreyi 8'e bölmekten doğar. Yarılanmanın derişimden bağımsız olması bu hesabı mümkün kılar. **Doğru cevap: D.**
:::

:::ornek Örnek 12 — Veriden derece bulma
A → ürünler tepkimesinde şu veriler ölçülüyor: t = 0 s'de [A] = 0,400 M; t = 10 s'de 0,200 M; t = 20 s'de 0,133 M; t = 30 s'de 0,100 M. Tepkimenin derecesi ve hız sabiti için hangisi doğrudur?

A) Sıfırıncı derece; k = 0,020 M·s⁻¹
B) Birinci derece; k = 0,069 s⁻¹
C) İkinci derece; k = 0,25 M⁻¹·s⁻¹
D) İkinci derece; k = 2,5 M⁻¹·s⁻¹
E) Birinci derece; k = 0,25 s⁻¹
---
1/[A] değerleri 2,5; 5,0; 7,5; 10,0 M⁻¹'dir ve her 10 s'de 2,5 M⁻¹ artar: 1/[A]–t doğrusaldır, tepkime ikinci derecedendir. Eğim k = 2,5/10 = 0,25 M⁻¹·s⁻¹'dir.

İlk yarılanma (0,400 → 0,200) 10 s, ikinci yarılanma (0,200 → 0,100) 20 s sürmüştür; yarılanmanın uzaması da ikinci dereceyi doğrular. İlk aralığa bakıp birinci derece varsaymak 0,069 s⁻¹ sonucuna götürür; bu tek aralıkla derece belirlenemeyeceğinin kanıtıdır. **Doğru cevap: C.**
:::

**Sınav ipucu:** Tabloda ardışık yarılanma sürelerini karşılaştırın: sabitse birinci, her seferinde ikiye katlanıyorsa ikinci, yarıya iniyorsa sıfırıncı derecedir.

## 9. Arrhenius Eşitliği, Çarpışma ve Geçiş Hâli Kuramları

**Arrhenius eşitliği** hız sabitinin sıcaklıkla değişimini verir:

k = A·e^(−Ea/RT) ya da ln(k₂/k₁) = −(Ea/R)(1/T₂ − 1/T₁)

A frekans (üstel öncesi) faktörü, Ea etkinleşme enerjisidir. ln k – 1/T grafiği eğimi −Ea/R olan bir doğrudur.

**Çarpışma kuramına** göre tepkime için tanecikler çarpışmalı, yeterli enerjiye (≥ Ea) sahip olmalı ve uygun yönelimde çarpışmalıdır (sterik faktör). Maxwell-Boltzmann dağılımında sıcaklık artınca eğri sağa kayar ve yayvanlaşır; eğrinin altındaki alan (toplam tanecik sayısı) değişmez, ama Ea'yı aşan kesir üstel olarak büyür.

**Geçiş hâli kuramı**, girenlerle ürünler arasındaki en yüksek enerjili düzenlenmeyi (aktifleşmiş kompleks) ele alır. Potansiyel enerji diyagramında ΔH = Ea(ileri) − Ea(geri)'dir.

**Kataliz:** Katalizör tepkimeye daha düşük etkinleşme enerjili farklı bir mekanizma sağlar, kendisi net tepkimede tükenmez. İleri ve geri tepkimeleri aynı oranda hızlandırdığından ΔH, ΔG° ve K değişmez. Homojen katalizörler girenlerle aynı fazdadır (asit katalizi), heterojen katalizörler farklı fazdadır (Haber sürecinde Fe, katalitik konvertörde Pt-Pd-Rh). Enzimler Michaelis-Menten kinetiğine uyar: v = Vₘₐₓ[S]/(Kₘ + [S]); [S] = Kₘ iken v = Vₘₐₓ/2'dir.

:::ornek Örnek 13 — "10 derece kuralı"nın sınanması
Etkinleşme enerjisi 50,0 kJ/mol olan bir tepkimenin hız sabiti sıcaklık 25 °C'den 35 °C'ye çıkarıldığında yaklaşık kaç katına çıkar?

A) 1,03
B) 1,4
C) 1,9
D) 3,8
E) 10
---
ln(k₂/k₁) = (Ea/R)(1/T₁ − 1/T₂) = (50 000/8,314)(1/298,15 − 1/308,15) = 6014 · 1,088·10⁻⁴ ≈ 0,655; k₂/k₁ = e^0,655 ≈ 1,9.

Bu sonuç, oda sıcaklığı yakınında "her 10 °C'lik artış hızı yaklaşık iki katına çıkarır" pratik kuralının Ea ≈ 50 kJ/mol civarındaki tepkimeler için geçerli olduğunu gösterir. 1,03 değeri mutlak sıcaklıkların oranını (308/298) hız oranı sanmaktan gelen bir yanılgıdır. **Doğru cevap: C.**
:::

**Sınav ipucu:** Arrhenius ve van't Hoff eşitlikleri aynı matematiksel biçimdedir; birinde Ea ve k, ötekinde ΔH° ve K vardır. İkisini karıştırmamak için soruda "hız sabiti" mi "denge sabiti" mi geçtiğine bakın.

## 10. Tepkime Mekanizmaları

Bir tepkime çoğunlukla birden fazla **temel basamak** üzerinden yürür. Temel basamağın molekülerliği (tek, iki, üç moleküllü) o basamağa katılan tanecik sayısıdır ve yalnız temel basamakta hız yasasının dereceleri katsayılara eşittir. Basamakların toplamı net tepkimeyi vermelidir; bir basamakta oluşup sonrakinde harcanan tür **ara ürün**, başta harcanıp sonda geri kazanılan tür **katalizör**dür.

Mekanizmadan hız yasası türetme yolları:

- **Hız belirleyen basamak:** İlk basamak yavaşsa hız yasası doğrudan o basamaktan yazılır.
- **Hızlı ön denge:** Yavaş basamak bir ara ürün içeriyorsa, ara ürünün derişimi önceki hızlı dengeden çekilir: [I] = K·[girenler].
- **Kararlı hâl yaklaşımı:** Tepkimeli ara ürünün derişimi küçük ve yaklaşık sabittir: d[I]/dt ≈ 0.

Bir mekanizma deneysel hız yasasıyla uyumlu olmalıdır; ancak uyum mekanizmanın kanıtı değildir, yalnız olasılığını gösterir.

:::ornek Örnek 14 — Mekanizma yorumu
2NO₂Cl(g) → 2NO₂(g) + Cl₂(g) tepkimesi için şu mekanizma öneriliyor:
1. NO₂Cl → NO₂ + Cl (yavaş)
2. NO₂Cl + Cl → NO₂ + Cl₂ (hızlı)
Bu mekanizmayla ilgili aşağıdakilerden hangisi yanlıştır?

A) Öngörülen hız yasası hız = k[NO₂Cl]'dir.
B) Cl atomu ara üründür.
C) Hız belirleyen basamak tek moleküllüdür.
D) Net tepkimeye göre tepkime NO₂Cl'ye göre ikinci derecedendir.
E) İki basamağın toplamı net tepkimeyi verir.
---
Yavaş basamak tek moleküllüdür ve hız = k[NO₂Cl] öngörür; tepkime birinci derecedendir. Net tepkimedeki katsayı 2 olsa da hız yasası katsayıdan değil mekanizmadan gelir; "ikinci derecedendir" ifadesi bu yüzden yanlıştır.

Cl birinci basamakta oluşup ikincide harcandığından ara üründür. Basamaklar toplandığında Cl sadeleşir ve 2NO₂Cl → 2NO₂ + Cl₂ elde edilir. **Doğru cevap: D.**
:::

**Sınav ipucu:** Mekanizma sorularında önce basamakları toplayıp net tepkimeyi doğrulayın, sonra ara ürün ve katalizörü işaretleyin; hız yasasında ara ürün kalırsa ön denge ile eleyin.

## 11. Alan Eğitimi: Termodinamik ve Kinetikte Kavram Yanılgıları

Termodinamik ve kinetik, öğrencilerin gündelik deneyimle kurduğu sezgilerin bilimsel kavramlarla en çok çatıştığı konulardır. Kimya eğitimi alanyazınında öne çıkan yanılgılar şunlardır:

- Isı ile sıcaklık aynı şeydir; soğuk, ısının tersi olan bir maddedir.
- Bağ kırılması enerji açığa çıkarır; enerji bağlarda "depolanmıştır".
- Ekzotermik tepkimeler kendiliğinden, endotermikler ancak zorla gerçekleşir.
- ΔG'si negatif olan tepkime hızlıdır; termodinamik kararlılık kinetik kararlılıkla aynıdır.
- Katalizör dengeyi ürünler yönüne kaydırır ya da tepkimeye girmez.
- Sıcaklık artınca yalnız endotermik tepkimelerin hızı artar (Le Chatelier ile hız karıştırılır).
- Net tepkimedeki katsayılar hız yasasının dereceleridir.

Bu yanılgıların giderilmesinde **kavramsal değişim modeli** (Posner ve arkadaşları, 1982) yol göstericidir: öğrenci mevcut kavramından hoşnutsuz olmalı, yeni kavram anlaşılır, akla yatkın ve verimli görünmelidir. **Tahmin-Gözlem-Açıklama** (White ve Gunstone, 1992) etkinlikleri, örneğin amonyum nitratın suda çözünmesiyle soğuk paket yapımı, bilişsel çatışma yaratmanın etkili yoludur. Johnstone'un makroskobik-tanecik-sembolik düzeyleri arasında geçiş yaptırmak (sıcaklık ölçümü → Maxwell-Boltzmann dağılımı → Arrhenius eşitliği) kalıcı öğrenmeyi destekler.

:::ornek Örnek 15 — Sınıf vakası
Öğretmen, elmasın grafite dönüşümünün ΔG°'sinin negatif olduğunu söyleyince bir öğrenci "O hâlde kuyumcudaki elmaslar yakında grafite dönüşecek." diyor. Öğretmenin bu düşünceyi düzeltmek için vurgulaması gereken temel ayrım hangisidir?

A) Isı ile sıcaklık arasındaki ayrım
B) Termodinamik istemlilik ile tepkime hızı arasındaki ayrım
C) Sistem ile çevre arasındaki ayrım
D) Entalpi ile iç enerji arasındaki ayrım
E) Hal fonksiyonu ile yol fonksiyonu arasındaki ayrım
---
Öğrenci, termodinamik olarak istemli olan bir dönüşümün hızlı da olacağını varsaymaktadır. Elmas → grafit dönüşümü istemlidir ama etkinleşme enerjisi çok yüksek olduğundan oda koşullarında ölçülemeyecek kadar yavaştır; elmas kinetik olarak kararlıdır.

Diğer ayrımlar önemli olsa da bu yanılgının kaynağı değildir. Benzer bir örnek, kâğıdın havada yanmasının istemli olduğu hâlde bir kıvılcım olmadan başlamamasıdır. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata
Le Chatelier ilkesini hızla karıştırmak yaygın bir öğretmen adayı hatasıdır. Sıcaklık artışı **her** tepkimenin hem ileri hem geri hızını artırır; ekzotermik bir tepkimede geri tepkimenin hızı daha çok arttığı için denge girenlere kayar. "Sıcaklık artınca ekzotermik tepkime yavaşlar" ifadesi yanlıştır. Benzer biçimde katalizör dengeyi kaydırmaz, yalnız dengeye ulaşma süresini kısaltır.
:::

**Sınav ipucu:** Alan eğitimi sorularında seçeneklerden biri yanılgıyı pekiştiren, biri çürüten bir örnek içerir; bilişsel çatışma yaratan karşı örneği seçin.

## 12. Özet Tablo ve Akılda Kalsın

| Kavram | Temel bağıntı |
|---|---|
| Birinci yasa | ΔU = q + w; w = −P(dış)ΔV |
| Entalpi | ΔH = ΔU + Δn(gaz)RT; qₚ = ΔH |
| Hess | ΔH° = ΣnΔH°f(ürün) − ΣnΔH°f(giren) |
| Kirchhoff | ΔH(T₂) = ΔH(T₁) + ΔCₚΔT |
| Entropi | ΔS = ΔH/T (faz); nCₚ ln(T₂/T₁) (ısıtma) |
| İkinci yasa | ΔS(evren) > 0; ΔS(çevre) = −ΔH/T |
| Gibbs | ΔG = ΔH − TΔS; dönüm T = ΔH/ΔS |
| Denge | ΔG° = −RT ln K; ΔG = ΔG° + RT ln Q |
| van't Hoff | ln(K₂/K₁) = −(ΔH°/R)(1/T₂ − 1/T₁) |
| Birinci derece | ln[A] = ln[A]₀ − kt; t½ = 0,693/k |
| İkinci derece | 1/[A] = 1/[A]₀ + kt; t½ = 1/(k[A]₀) |
| Arrhenius | k = A·e^(−Ea/RT); ΔH = Ea(ileri) − Ea(geri) |

:::akilda Akılda kalsın
- q ve w yol fonksiyonudur, toplamları ΔU hal fonksiyonudur.
- Elementlerin standart ΔH°f değeri sıfırdır, S° değeri sıfır değildir.
- İstemlilik ölçütü ΔG < 0'dır; ΔH tek başına istemliliği belirlemez.
- ΔG° dengenin yerini, Ea tepkimenin hızını belirler; ikisi birbirinden bağımsızdır.
- Hız yasası deneyle bulunur; katsayılar yalnız temel basamakta derece verir.
- Birinci derecede yarılanma süresi sabittir; ikincide derişim azaldıkça uzar.
- Katalizör Ea'yı düşürür; ΔH, ΔG° ve K'yı değiştirmez.
:::

**Sınav ipucu:** Bu tabloyu kendi el yazınızla birkaç kez yeniden üretin; ÖABT'de formülün kendisinden çok hangi koşulda geçerli olduğu (sabit basınç mı, sabit hacim mi; denge mi, standart hâl mi) sorulur.

## 13. Sınava hazırlık: soru tipleri ve stratejiler

Bu konudan ÖABT Kimya testinde gelen sorular şu kalıplarda toplanır:

- **İşlem soruları:** ΔU-ΔH dönüşümü, kalorimetri, Hess, oluşum entalpisi, bağ enerjisi, ΔS° ve ΔG° hesabı, dönüm sıcaklığı, ΔG°–K dönüşümü, van't Hoff, başlangıç hızları, yarılanma süresi, Arrhenius. Çeldiriciler çoğunlukla işaret hatası, J–kJ karışıklığı, Celsius-kelvin karışıklığı ve ln-log karışıklığıyla üretilir.
- **Öncüllü sorular:** Hal fonksiyonları, entropinin arttığı süreçler, sıcaklığın hıza etkisi, katalizörün etkileri.
- **Grafik ve veri yorumu:** Potansiyel enerji diyagramı, Maxwell-Boltzmann dağılımı, ln[A]–t ya da 1/[A]–t grafiği, ln k–1/T ve ln K–1/T doğruları; bu grafikler sınavda metinle betimlenir.
- **Mekanizma soruları:** Ara ürün-katalizör ayrımı, hız belirleyen basamak, ön denge türetmesi.
- **Alan eğitimi:** Kavram yanılgısı tanılama, karşı örnek seçme, TGA ve kavramsal değişim etkinlikleri.

### Strateji önerileri

- Her hesapta birimleri yan yana yazın: ΔH kJ, ΔS J/K, R J/(mol·K). Birim uyumsuzluğu en çok puan kaybettiren hatadır.
- Sonucun fiziksel anlamını denetleyin: sıcaklık artınca K'sı büyüyen tepkime endotermik olmalıdır; ısıtılan maddenin entropisi artmalıdır; katalizörlü tepkimede ΔH değişmemelidir.
- Logaritma değerlerini ezberleyin: ln 2 ≈ 0,693, ln 3 ≈ 1,10, ln 10 ≈ 2,303, RT (298 K) ≈ 2,48 kJ/mol.
- Hız ile denge sorularını ayırmak için "ne kadar hızlı?" ile "ne kadar ileri?" sorularını kendinize sorun.

**Sınav ipucu:** Termodinamik-kinetik sorularında zaman kaybını önlemenin yolu, seçeneklerdeki sayıların hangi hatadan üretildiğini önceden tahmin etmektir; doğru sonucu bulduktan sonra en yakın çeldiricinin kaynağını kısaca kontrol edin.

:::dayanak Kaynak ve dayanak
Bu anlatım; Petrucci, Herring, Madura ve Bissonnette, Genel Kimya: İlkeler ve Modern Uygulamalar (termokimya; termodinamik: entropi, Gibbs enerjisi ve denge; kimyasal kinetik bölümleri) ile Atkins ve de Paula, Fizikokimya (termodinamiğin birinci ve ikinci yasaları, kimyasal denge, tepkime hızları ve mekanizmaları) esas alınarak hazırlanmıştır. Termokimyasal veriler (ΔH°f, S°, ΔG°f, bağ enerjileri) ders kitabı tablolarından yuvarlanarak alınmıştır; kaynaklar arasında küçük farklar olabilir. Alan eğitimi bölümü Posner, Strike, Hewson ve Gertzog (1982) kavramsal değişim modeli, White ve Gunstone (1992) TGA yaklaşımı ve Johnstone'un kimyanın üç düzeyi görüşüne dayanır. Kapsam ÖSYM ÖABT Kimya testinin alan bilgisi ve alan eğitimi bölümlerine göre belirlenmiştir. Örneklerin tamamı özgündür; sayısal sonuçlar hesaplanarak denetlenmiştir.
:::
