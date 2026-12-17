:::bilgi Bu konuda neler öğreneceksiniz?
- Öklid geometrisinin aksiyomatik temeli, eşlik ölçütleri ve üçgen eşitsizliği
- Açıortay, kenarortay ve Stewart teoremi; köşe doğrularının uzunlukları
- Ceva ve Menelaus teoremleri, kütle noktası yöntemi ve alan oranları
- Üçgenin merkezleri, Euler doğrusu, dokuz nokta çemberi ve Simson doğrusu
- Heron, sinüs ve kosinüs teoremleri; iç teğet ve çevrel çember yarıçapları
- Benzerlik, dik üçgende Öklid bağıntıları ve alan-hacim ölçeklemesi
- Çember teoremleri: çevre açı, teğet-kiriş, noktanın kuvveti, ortak teğetler
- Kirişler dörtgeni (Batlamyus, Brahmagupta), özel dörtgenler ve çokgenler
- Geometri öğretimi: Van Hiele düzeyleri ve tipik kavram yanılgıları
:::

Sentetik geometri, koordinat ya da vektör kullanmadan, doğrudan şekillerin özelliklerinden ve aksiyomlardan hareketle yapılan geometridir. ÖABT İlköğretim Matematik ve Lise Matematik testlerinde geometri soruları iki katmanda gelir: KPSS ve YKS düzeyindeki temel bilgilerin (açı, üçgen, çember) hızlı uygulaması ve lisans düzeyindeki **adı konmuş teoremlerin** (Stewart, Ceva, Menelaus, Euler, Batlamyus, Brahmagupta, Simson) doğru seçilmesi. Ayrıca alan eğitimi bölümünde geometri öğretimine ilişkin Van Hiele modeli ve kavram yanılgıları sorulur. Bu anlatım, analitik geometri ve dönüşümler konusundan ayrı olarak, teorem düzeyindeki sentetik geometriyi toplu biçimde ele alır.

## 1. Aksiyomatik Temel, Eşlik ve Üçgen Eşitsizliği

Öklid'in *Elemanlar* adlı eseri tanımlar, beş postulat ve ortak kavramlarla başlar. Modern matematikte bu yapı eksiksiz değildir; örneğin "arasında olma" kavramı ve doğrunun sürekliliği Öklid'de açıkça aksiyomlaştırılmamıştır. Hilbert, *Geometrinin Temelleri* (1899) eserinde aksiyomları beş grupta toplamıştır: bağlantı (incidence), sıralama (arasında olma), eşlik, paralellik ve süreklilik aksiyomları. Hilbert sisteminde **KAK (kenar-açı-kenar) eşliği bir aksiyomdur**; diğer eşlik ölçütleri bu aksiyomdan teorem olarak türetilir.

### Eşlik ölçütleri

| Ölçüt | Durum |
|---|---|
| KAK | İki kenar ve aradaki açı (Hilbert'te aksiyom) |
| AKA | İki açı ve aradaki kenar |
| AAK | İki açı ve birinin karşısındaki kenar (AKA'ya indirgenir) |
| KKK | Üç kenar |
| KKA | Genel ölçüt değildir (belirsiz durum) |

KKA durumunda, verilen açı dar açı ve karşısındaki kenar komşu kenardan kısa ise pergelle çizilen yay açının diğer kolunu iki noktada keser; aynı verilerle iki farklı üçgen oluşur. Açı dik ya da geniş açı ise belirsizlik ortadan kalkar; dik üçgenlerde "hipotenüs ve bir dik kenar" ölçütü bu nedenle geçerlidir.

### Üçgen eşitsizliği ve açı-kenar ilişkisi

Her üçgende bir kenar, diğer iki kenarın farkının mutlak değerinden büyük, toplamından küçüktür: ∣b − c∣ < a < b + c. Büyük açı karşısında büyük kenar bulunur. Kosinüs teoreminin sonucu olarak en uzun kenar a için:

- a² < b² + c² ise üçgen dar açılı,
- a² = b² + c² ise dik,
- a² > b² + c² ise geniş açılıdır.

:::ornek Örnek 1 — Açı türü ve tam sayı kenarlar
Kenarlarından ikisi 5 ve 12 birim olan bir üçgenin üçüncü kenarı x tam sayısıdır. Bu üçgenlerden kaç tanesi dar açılıdır?

A) 0
B) 1
C) 2
D) 3
E) 4
---
**Üçgen eşitsizliği:** 7 < x < 17, yani x ∈ {8, 9, …, 16}, dokuz değer.

**Dar açılılık:** x ≤ 12 iken en uzun kenar 12'dir: 144 < 25 + x² → x² > 119 → x ≥ 11. x ≥ 12 iken en uzun kenar x'tir: x² < 169 → x ≤ 12. Ortak değerler x = 11 ve x = 12'dir. Kontrol: x = 13 için 169 = 25 + 144 olduğundan üçgen diktir, dar değildir.

Dar açılı üçgen sayısı 2'dir. B seçeneği x = 12 ya da x = 11 değerlerinden birini kaçırmaktan, D seçeneği dik üçgeni (x = 13) dar saymaktan doğar. **Doğru cevap: C.**
:::

**Sınav ipucu:** "Kaç farklı üçgen" sorularında önce üçgen eşitsizliğiyle aralığı, sonra açı türü koşuluyla alt aralığı belirleyin; en uzun kenarın hangisi olduğunu iki durumda ayrı ayrı inceleyin ve tam kare olan sınırları (dik üçgen) unutmayın.

## 2. Açıortay, Kenarortay ve Stewart Teoremi

Bir köşeyi karşı kenar üzerindeki bir noktaya birleştiren doğru parçasına **köşe doğrusu (cevian)** denir. Açıortay, kenarortay ve yükseklik birer köşe doğrusudur. Bütün köşe doğrularının uzunluğu tek bir teoremle bulunabilir.

### İç ve dış açıortay teoremi

A'dan çizilen iç açıortay BC'yi D'de kesiyorsa |BD|/|DC| = |AB|/|AC| = c/b'dir. Dış açıortay BC doğrusunu E'de kesiyorsa |EB|/|EC| = c/b'dir; E, kısa kenarın bulunduğu taraftaki uzantıdadır. D ve E noktaları [BC]'yi **harmonik böler**. Ayrıca iç ve dış açıortay birbirine diktir.

Açıortay uzunluğu: |AD|² = b·c − |BD|·|DC|.

### Stewart teoremi

D ∈ [BC], |BD| = m, |DC| = n, |AD| = d ve a = m + n olmak üzere

b²·m + c²·n = a·(d² + m·n).

Ezber için "man + dad = bmb + cnc" anımsatıcısı kullanılır: a·m·n + d·a·d = b·m·b + c·n·c. Burada her kenarın karesi, kendisine **uzak** olan parçayla çarpılır (AC kenarı C'ye bağlıdır ve B tarafındaki m parçasıyla çarpılır).

Özel durumlar:
- **Kenarortay (Apollonius):** m = n = a/2 için m_a² = (2b² + 2c² − a²)/4.
- **Açıortay:** m/n = c/b konulunca d² = bc − mn.

:::ornek Örnek 2 — Açıortay uzunluğu
ABC üçgeninde |AB| = 8, |AC| = 12 ve |BC| = 15 birimdir. A köşesinden çizilen iç açıortayın uzunluğu kaç birimdir?

A) 6
B) √42
C) √54
D) 7
E) 4√6
---
**Bölme:** |BD|/|DC| = 8/12 = 2/3, |BD| = 15·2/5 = 6, |DC| = 9.

**Uzunluk:** |AD|² = 8·12 − 6·9 = 96 − 54 = 42 → |AD| = √42.

C seçeneği (√54), parça çarpımı |BD|·|DC| = 54 değerini sonuç sanmaktan; A seçeneği ise |BD| uzunluğu ile karıştırmaktan doğar. **Doğru cevap: B.**
:::

:::ornek Örnek 3 — Kenarortay ve Stewart
Kenarları |AB| = 7, |AC| = 9 ve |BC| = 8 birim olan üçgende A'dan çizilen kenarortayın uzunluğu kaç birimdir?

A) 8
B) 2√13
C) 7
D) √65
E) 6
---
m² = (2·81 + 2·49 − 64)/4 = (162 + 98 − 64)/4 = 196/4 = 49 → m = 7.

Stewart ile kontrol: m = n = 4, 81·4 + 49·4 = 8(d² + 16) → 520 = 8d² + 128 → d² = 49 ✓. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata: Stewart'ta kenar-parça eşleşmesi
Stewart teoreminde AC kenarının karesi **BD** parçasıyla, AB kenarının karesi **DC** parçasıyla çarpılır. Kenarı yakın parçayla çarpmak çok sık yapılan bir hatadır ve ÖSYM çeldiricileri tam olarak bu hatanın sonucunu içerir. Emin değilseniz kenarortay özel durumuyla (m = n) formülü test edin.
:::

**Sınav ipucu:** Açıortay sorusunda önce oranla parçaları bulun; uzunluk istenirse d² = bc − mn formülü Stewart'tan daha hızlıdır. Dış açıortayda noktanın hangi uzantıda olduğunu kenar uzunluklarına bakarak belirleyin.

## 3. Ceva, Menelaus ve Kütle Noktası Yöntemi

### Ceva teoremi

D ∈ BC, E ∈ CA, F ∈ AB olmak üzere AD, BE ve CF köşe doğrularının **noktadaş** (tek noktada kesişen) olması için gerek ve yeter koşul

(AF/FB)·(BD/DC)·(CE/EA) = 1

olmasıdır. Oranlar A'dan başlayıp üçgenin çevresini dolaşarak yazılır. Kenarortaylar için her oran 1 olduğundan çarpım 1'dir; iç açıortaylar için oranlar (b/a)·(c/b)·(a/c) biçiminde sadeleşerek 1 verir. Böylece ağırlık merkezinin ve iç merkezin varlığı Ceva teoreminin doğrudan sonucudur. Trigonometrik biçimi: sin(BAD)/sin(DAC)·sin(CBE)/sin(EBA)·sin(ACF)/sin(FCB) = 1; yüksekliklerin noktadaşlığı bu biçimle kolay kanıtlanır.

### Menelaus teoremi

Bir d doğrusu BC, CA ve AB doğrularını sırasıyla D, E, F noktalarında kesiyorsa (AF/FB)·(BD/DC)·(CE/EA) = 1'dir (yönlü uzunluklarla −1). Bir doğru, üçgenin ya iki kenarını ve üçüncünün uzantısını ya da üç kenarın uzantısını keser; **üç kenarı birden içten kesemez**. Ceva noktadaşlık, Menelaus doğrusallık teoremidir.

### Kütle noktası yöntemi

Köşelere, karşı noktada denge kuracak biçimde kütleler verilir: |BD| : |DC| = m : n ise B'ye n, C'ye m kütlesi konur; D'nin kütlesi m + n olur. Bir köşe doğrusu üzerindeki kesim noktası, iki uçtaki kütlelerin tersi oranında bölünür.

:::ornek Örnek 4 — Ceva ile oran
ABC üçgeninde AD, BE ve CF köşe doğruları noktadaştır. |AF|/|FB| = 1/2 ve |BD|/|DC| = 3 olduğuna göre |CE|/|EA| kaçtır?

A) 3/2
B) 1/6
C) 6
D) 2/3
E) 1/3
---
Ceva: (1/2)·3·(CE/EA) = 1 → CE/EA = 2/3.

A seçeneği oranı ters (EA/CE) yazmaktan, E seçeneği bilinen oranları toplamak gibi bir hatadan gelir. **Doğru cevap: D.**
:::

:::ornek Örnek 5 — Kütle noktası
ABC üçgeninde D ∈ [BC] için |BD| : |DC| = 1 : 2 ve E noktası [AC]'nin orta noktasıdır. AD ile BE, P noktasında kesişiyor. |AP| : |PD| ve |BP| : |PE| oranları sırasıyla nedir?

A) 3 : 1 ve 1 : 1
B) 2 : 1 ve 2 : 1
C) 3 : 1 ve 2 : 1
D) 1 : 1 ve 3 : 1
E) 2 : 1 ve 1 : 1
---
|BD| : |DC| = 1 : 2 olduğundan B'ye 2, C'ye 1 kütle verilir. E orta nokta olduğundan A'nın kütlesi C'ninkine eşit, yani 1'dir.

D'nin kütlesi 2 + 1 = 3, A'nınki 1 → |AP| : |PD| = 3 : 1. E'nin kütlesi 1 + 1 = 2, B'ninki 2 → |BP| : |PE| = 2 : 2 = 1 : 1.

Sonuç koordinat yöntemiyle de doğrulanabilir. B seçeneği ağırlık merkezi oranını (2 : 1) her durumda geçerli sanmaktır. **Doğru cevap: A.**
:::

:::dikkat Sık yapılan hata: Menelaus'ta dış bölme
Menelaus sorularında kesen doğrunun en az bir kenarın uzantısını kestiği unutulur ve dış nokta da iç nokta gibi işlenir. Önce oranı bulun, sonra noktanın uzantıda olduğunu hesaba katarak |DC| = |DB| + |BC| gibi bağıntıyı kurun.
:::

**Sınav ipucu:** "Noktadaş" kelimesi Ceva'yı, "doğrusal / bir doğru keser" ifadesi Menelaus'u çağırır. Oran zinciri sorularında kütle noktası yöntemi birkaç saniyede sonuç verir; sonucu Menelaus ile kontrol etmek güvenlidir.

## 4. Üçgenin Merkezleri, Euler Doğrusu ve Özel Çemberler

| Merkez | Kesişen doğrular | Özellik |
|---|---|---|
| Ağırlık merkezi G | Kenarortaylar | Kenarortayı 2 : 1 böler; altı eş alanlı üçgen |
| İç merkez I | İç açıortaylar | Kenarlara eşit uzaklık r; m(BIC) = 90° + A/2 |
| Çevrel merkez O | Orta dikmeler | Köşelere eşit uzaklık R; m(BOC) = 2A (dar A) |
| Diklik merkezi H | Yükseklikler | m(BHC) = 180° − A |
| Dış teğet merkezi Iₐ | A iç açıortayı ve B, C dış açıortayları | m(BIₐC) = 90° − A/2 |

Konumlar: İç merkez ve ağırlık merkezi her zaman içtedir. Dar açılı üçgende O ve H içte; dik üçgende O hipotenüsün orta noktası, H dik köşedir; geniş açılı üçgende O ve H dışarıdadır.

### Euler doğrusu ve Euler formülü

Eşkenar olmayan her üçgende O, G ve H doğrusaldır (**Euler doğrusu**) ve |GH| = 2·|OG|. Vektörel olarak OH = OA + OB + OC'dir. Ayrıca çevrel ve iç merkez arasındaki uzaklık için **Euler formülü** |OI|² = R² − 2Rr geçerlidir; sonucu R ≥ 2r'dir (eşitlik eşkenar üçgende).

### Dokuz nokta çemberi

Kenarların üç orta noktası, yüksekliklerin üç ayağı ve köşeleri H'ye birleştiren parçaların üç orta noktası aynı çember üzerindedir. Bu çemberin merkezi [OH]'nin orta noktası, yarıçapı **R/2**'dir. Feuerbach teoremine göre dokuz nokta çemberi iç teğet çembere içten, dış teğet çemberlere dıştan teğettir.

### Simson doğrusu ve orthik üçgen

Çevrel çember üzerindeki bir noktadan kenar doğrularına inilen dikme ayakları doğrusaldır (**Simson–Wallace**); karşıtı da doğrudur. Yüksekliklerin ayaklarının oluşturduğu orthik üçgende, dar açılı ABC için H, orthik üçgenin iç merkezidir; orthik üçgen, ABC içine çizilebilen en küçük çevreli üçgendir (Fagnano problemi).

:::ornek Örnek 6 — Merkezlerde açılar
m(A) = 50° olan dar açılı ABC üçgeninde iç merkez I, diklik merkezi H ve çevrel merkez O'dur. m(BIC) + m(BHC) − m(BOC) kaç derecedir?

A) 115
B) 130
C) 145
D) 165
E) 245
---
m(BIC) = 90° + 25° = 115°, m(BHC) = 180° − 50° = 130°, m(BOC) = 100°.

115 + 130 − 100 = 145. E seçeneği merkez açıyı çıkarmayı unutmaktır (115 + 130 = 245). **Doğru cevap: C.**
:::

:::ornek Örnek 7 — Euler formülü
Çevrel yarıçapı 9, iç teğet yarıçapı 4 birim olan bir üçgende |OI| kaç birimdir?

A) 5
B) √65
C) 3
D) 1
E) √17
---
|OI|² = R(R − 2r) = 9·(9 − 8) = 9 → |OI| = 3.

A seçeneği R − r, B seçeneği R² − r² hesaplamaktır. R ≥ 2r koşulu (9 ≥ 8) sağlandığından böyle bir üçgen vardır. **Doğru cevap: C.**
:::

**Sınav ipucu:** Merkez sorularında önce üçgenin dar, dik ya da geniş olduğunu belirleyin; geniş açılı üçgende m(BOC) = 2A formülü yansıyan yayla düzeltilmelidir ve H dışarıda kalır.

## 5. Alan ve Yarıçap Formülleri; Trigonometrik Teoremler

Bir üçgenin alanı birçok yoldan yazılabilir ve sorular genellikle iki formülün eşitlenmesiyle çözülür:

| Formül | Kullanım |
|---|---|
| (1/2)·a·hₐ | Taban ve yükseklik |
| (1/2)·b·c·sin A | İki kenar ve arada açı |
| √(u(u − a)(u − b)(u − c)) | Üç kenar (Heron) |
| r·u | İç teğet yarıçapı |
| abc/(4R) | Çevrel yarıçap |
| rₐ·(u − a) | Dış teğet yarıçapı |

**Sinüs teoremi:** a/sin A = b/sin B = c/sin C = 2R. **Kosinüs teoremi:** a² = b² + c² − 2bc·cos A.

İç teğet çemberin kenarlara değme noktaları için teğet parçaları: A'dan u − a, B'den u − b, C'den u − c. Dik üçgende r = (a + b − c)/2 (c hipotenüs).

:::ornek Örnek 8 — Heron ve yarıçaplar
Kenarları 5, 5 ve 6 birim olan ikizkenar üçgenin iç teğet ve çevrel çember yarıçapları sırasıyla aşağıdakilerden hangisidir?

A) 3/2 ve 25/8
B) 2 ve 25/8
C) 3/2 ve 5/2
D) 3/2 ve 25/4
E) 1 ve 3
---
u = 8, Alan = √(8·3·3·2) = √144 = 12 (taban 6, yükseklik 4 ile de 12).

r = 12/8 = 3/2; R = 5·5·6/(4·12) = 150/48 = 25/8.

D seçeneği R formülünde 4 yerine 2 kullanmaktır; C seçeneği R'yi kenarın yarısı sanmaktır. **Doğru cevap: A.**
:::

:::dikkat Sık yapılan hata: yarı çevre ile çevre
r = Alan/u formülünde u **yarı çevredir**. Çevrenin tamamını kullanmak yarıçapı yarıya düşürür; şıklarda bu değer neredeyse her zaman bulunur.
:::

**Sınav ipucu:** Üç kenarı verilen üçgende önce Heron ile alanı bulun; r, R, yükseklik ve dış teğet yarıçapı aynı alan üzerinden saniyeler içinde hesaplanır.

## 6. Benzerlik, Dik Üçgen ve Alan Oranları

İki üçgen AA, KAK (oranlı iki kenar ve eşit aradaki açı) ya da KKK (üç kenar orantılı) ölçütlerinden biriyle benzerdir. **Temel orantı (Tales) teoremi:** üçgenin bir kenarına paralel doğru diğer iki kenarı orantılı böler. Benzerlik oranı k ise:

- Uzunluklar (kenar, yükseklik, çevre, yarıçap) k,
- Alanlar k²,
- Hacimler k³ oranında değişir.

### Dik üçgende Öklid bağıntıları

A açısı dik, [AH] hipotenüse ait yükseklik, |BH| = p, |HC| = q olsun:

- |AH|² = p·q,
- |AB|² = p·(p + q), |AC|² = q·(p + q),
- |AH| = |AB|·|AC|/|BC|.

Bu bağıntılar AHB ∼ CHA ∼ CAB benzerliklerinden gelir. Pisagor teoremi, ikinci ve üçüncü bağıntının toplanmasıyla da elde edilir.

### Alan oranları

Ortak yükseklikli üçgenlerin alanları tabanlarıyla, ortak tabanlı üçgenlerin alanları yükseklikleriyle orantılıdır. Kenar orta noktalarını birleştiren üçgen ana üçgenin 1/4'ü alanlıdır. Kenarları aynı yönde 1 : 2 bölen köşe doğrularının sınırladığı iç üçgen ana üçgenin 1/7'sidir (Routh teoreminin özel hâli).

:::ornek Örnek 9 — Benzerlikte alan
ABC üçgeninde [DE] ∥ [BC] (D ∈ [AB], E ∈ [AC]) ve |AD| : |DB| = 3 : 2'dir. DBCE yamuğunun alanı 32 birim kare olduğuna göre ABC üçgeninin alanı kaç birim karedir?

A) 50
B) 48
C) 80
D) 72
E) 40
---
Benzerlik oranı |AD|/|AB| = 3/5; alan oranı 9/25. Yamuk alanı ABC'nin 16/25'idir: 16/25·S = 32 → S = 50.

C seçeneği (80) alan oranını doğrusal alıp yamuğu 2/5 sanmaktır. **Doğru cevap: A.**
:::

:::ornek Örnek 10 — Öklid bağıntıları
A açısı dik olan ABC üçgeninde [AH] yüksekliği hipotenüsü |BH| = 2 ve |HC| = 8 birimlik parçalara ayırıyor. |AH|, |AB|² ve |AC|² değerleri sırasıyla nedir?

A) 4; 20; 80
B) 16; 20; 80
C) 4; 4; 64
D) 5; 20; 80
E) 4; 16; 64
---
|AH|² = 2·8 = 16 → |AH| = 4. |AB|² = 2·10 = 20, |AC|² = 8·10 = 80. Kontrol: 20 + 80 = 100 = 10² ✓.

B seçeneği |AH|'nin karesini uzunluk sanmaktır; C ve E seçenekleri kenar karelerini yalnızca izdüşümlerle hesaplamaktır. **Doğru cevap: A.**
:::

**Sınav ipucu:** Paralellik gördüğünüz her yerde benzerlik arayın; alan sorulduğunda benzerlik oranının karesini almayı ve yamuk ile küçük üçgeni ayırt etmeyi unutmayın.

## 7. Çember Teoremleri

### Açılar

| Açı türü | Ölçü |
|---|---|
| Merkez açı | Gördüğü yay |
| Çevre açı | Gördüğü yayın yarısı |
| Teğet-kiriş açısı | Gördüğü yayın yarısı |
| İçte kesişen kirişler | Karşılıklı yayların toplamının yarısı |
| Dışta kesişen kesen/teğet | Yayların farkının yarısı |

Aynı yayı gören çevre açılar eşittir; çapı gören çevre açı 90°'dir (Thales). Bir dış noktadan çizilen iki teğet arasındaki açı ile teğet uçlarını gören merkez açı bütünlerdir.

### Noktanın kuvveti

P noktasından geçen her doğru çemberi A ve B'de kessin. PA·PB çarpımı doğrudan bağımsızdır ve P'nin çembere göre **kuvvetidir**: d² − r² (d, P'nin merkeze uzaklığı). Dış noktada bu değer teğet uzunluğunun karesine eşittir: PT² = PA·PB. İç noktada kesişen kirişler için AE·EB = CE·ED.

### Kiriş ve ortak teğet

Merkezden kirişe inen dikme kirişi ortalar: yarım kiriş = √(r² − d²). Merkezleri arası uzaklık d olan iki çemberin dış ortak teğeti √(d² − (r₁ − r₂)²), iç ortak teğeti √(d² − (r₁ + r₂)²)'dir.

:::ornek Örnek 11 — Teğet ve kesen
Bir çembere dış P noktasından çizilen teğet parçasının uzunluğu 8 birimdir. P'den çizilen bir kesenin dış parçası 4 birim olduğuna göre kesenin çember içinde kalan kiriş parçası kaç birimdir?

A) 16
B) 8
C) 12
D) 4√3
E) 6
---
PT² = PA·PB → 64 = 4·PB → PB = 16. Kiriş = 16 − 4 = 12.

A seçeneği kesenin tamamıdır; soru yalnız çember içindeki parçayı sormaktadır. **Doğru cevap: C.**
:::

:::ornek Örnek 12 — Dış noktada kesen açısı
Dış P noktasından çizilen iki kesen arasında kalan yaylar 150° ve 50°'dir. Kesenler arasındaki açı kaç derecedir?

A) 100
B) 75
C) 25
D) 50
E) 80
---
Dış noktadaki açı (150° − 50°)/2 = 50°. A seçeneği iç kesişim formülünü (toplamın yarısı) kullanmaktır, C ise yalnız küçük yayın yarısıdır. **Doğru cevap: D.**
:::

**Sınav ipucu:** Çember açısı sorularında önce açının köşesinin nerede olduğunu belirleyin: merkezde, çember üzerinde, içte ya da dışta. Formül tamamen bu konuma bağlıdır.

## 8. Kirişler Dörtgeni, Özel Dörtgenler ve Çokgenler

Bir dörtgenin köşeleri aynı çember üzerindeyse **kirişler dörtgenidir**. Gerek ve yeter koşul karşı açıların bütünler olmasıdır (ya da bir kenarı gören iki açının eşit olması).

- **Batlamyus (Ptolemy) teoremi:** AC·BD = AB·CD + AD·BC. Genel dörtgende "≤" eşitsizliği geçerlidir; eşitlik yalnız kirişler dörtgeninde sağlanır. Dikdörtgene uygulanınca Pisagor teoremi elde edilir.
- **Brahmagupta formülü:** kenarları a, b, c, d olan kirişler dörtgeninin alanı √((u − a)(u − b)(u − c)(u − d)). d = 0 alınırsa Heron formülü çıkar.

**Teğetler dörtgeni:** İçine çember çizilebilen dörtgende karşı kenarlar toplamı eşittir (Pitot): a + c = b + d.

**Varignon teoremi:** Her dörtgenin kenar orta noktaları bir paralelkenar oluşturur; çevresi köşegenler toplamına, alanı dörtgen alanının yarısına eşittir.

**Yamuk:** Orta taban (a + c)/2; köşegenlerin kesim noktasından geçen paralel parça 2ac/(a + c) (harmonik ortalama); yamuğu iki benzer yamuğa ayıran parça √(ac); alanı ikiye bölen parça √((a² + c²)/2).

**Çokgenler:** n-genin iç açıları toplamı (n − 2)·180°, dış açılar toplamı 360°, köşegen sayısı n(n − 3)/2. Düzgün n-genin bir iç açısı (n − 2)·180°/n'dir.

:::ornek Örnek 13 — Brahmagupta
Kenarları 25, 39, 52 ve 60 birim olan kirişler dörtgeninin alanı kaç birim karedir?

A) 1764
B) 882
C) 1500
D) 2028
E) 1650
---
u = 88; Alan = √(63·49·36·28) = √3111696 = 1764.

Kontrol: 25² + 60² = 39² + 52² = 65² olduğundan 65 birimlik köşegen çaptır ve dörtgen iki dik üçgene ayrılır: 25·60/2 + 39·52/2 = 750 + 1014 = 1764 ✓. B seçeneği alanın yarısıdır. **Doğru cevap: A.**
:::

:::ornek Örnek 14 — Çokgen ve yamuk
İç açıları toplamı 1440° olan bir çokgenin köşegen sayısı k, tabanları 4 ve 12 birim olan bir yamukta köşegenlerin kesim noktasından tabanlara paralel çizilen parçanın uzunluğu t ise k + t kaçtır?

A) 43
B) 41
C) 45
D) 37
E) 35
---
(n − 2)·180 = 1440 → n = 10; k = 10·7/2 = 35. t = 2·4·12/16 = 6. k + t = 41.

A seçeneği t yerine orta tabanı (8) almaktır; E seçeneği t'yi eklemeyi unutmaktır. **Doğru cevap: B.**
:::

**Sınav ipucu:** Kenarları verilen bir kirişler dörtgeninde önce iki kenar karesi toplamının bir köşegen karesine eşit olup olmadığına bakın; çap varsa alan dik üçgenlerle hemen bulunur ve Brahmagupta sonucu kontrol edilir.

## 9. Geometri Öğretimi: Van Hiele Düzeyleri ve Kavram Yanılgıları

ÖABT'nin alan eğitimi bölümünde geometri öğretimi çoğunlukla Pierre van Hiele ve Dina van Hiele-Geldof'un geometrik düşünme modeli üzerinden sorulur. Model düzeylerin **ardışık** olduğunu, bir düzeyin atlanamayacağını ve geçişin yaştan çok öğretime bağlı olduğunu savunur.

| Düzey | Öğrencinin yapabildiği |
|---|---|
| 0 – Görselleştirme | Şekli bütün olarak görünüşüyle tanır ("kapıya benziyor") |
| 1 – Analiz | Özellikleri sayar ama özellikler arası ilişki ve sınıf kapsaması kuramaz |
| 2 – İnformal çıkarım (sıralama) | Tanımları ilişkilendirir, "her kare bir dikdörtgendir" der, kısa akıl yürütmeleri izler |
| 3 – Formal çıkarım | Aksiyom, tanım ve teorem ayrımını kavrar, ispat yazar |
| 4 – En ileri düzey (rigor) | Farklı aksiyom sistemlerini (Öklid dışı) karşılaştırır |

Bazı kaynaklar düzeyleri 1–5 olarak numaralandırır; soruda verilen numaralandırmaya dikkat edilmelidir. Van Hiele'nin önerdiği öğretim evreleri: bilgilendirme, yönlendirilmiş keşif, açıklama, serbest keşif ve bütünleştirmedir.

### Tipik kavram yanılgıları

- Benzer şekillerde alanın da kenarla aynı oranda arttığını düşünmek.
- Yüksekliğin her zaman üçgenin içinde olduğunu, ya da yalnız "dik duran" kenara çizilebileceğini sanmak.
- Kareyi dikdörtgen, dikdörtgeni paralelkenar olarak sınıflandıramamak (prototip etkisi).
- Çevresi büyük olan şeklin alanının da büyük olduğunu varsaymak.
- Dinamik geometri yazılımında çok sayıda örnek görmeyi ispat sanmak.

:::ornek Örnek 15 — Van Hiele vaka
Bir öğrenci eşkenar dörtgenin köşegenlerinin dik kesiştiğini ve karenin bir eşkenar dörtgen olduğunu bildiğinden "o hâlde karenin köşegenleri de diktir" sonucuna kendiliğinden ulaşıyor; ancak bu çıkarımı aksiyomlara dayanan biçimsel bir ispat olarak yazamıyor. Öğrencinin düzeyi aşağıdakilerden hangisidir?

A) Görselleştirme
B) Analiz
C) İnformal çıkarım
D) Formal çıkarım
E) En ileri düzey
---
Öğrenci sınıf kapsamasını (kare ⊂ eşkenar dörtgen) kullanıp özelliği alt sınıfa aktarıyor; bu, informal çıkarım düzeyinin ayırt edici davranışıdır. Biçimsel ispat yazamadığı için formal çıkarım düzeyinde değildir. Analiz düzeyindeki öğrenci özellikleri sayar ama şekiller arasında böyle bir aktarım yapamaz. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata: düzeyleri yaşa bağlamak
Van Hiele düzeyleri Piaget'nin evreleri gibi yaşa bağlı değildir; ilerleme öğretim deneyimine bağlıdır. Lise ya da üniversite öğrencisi de analiz düzeyinde kalabilir. "Belirli bir yaşta kendiliğinden geçilir" ifadesi içeren seçenekler yanlıştır.
:::

**Sınav ipucu:** Van Hiele vakalarında anahtar kelimeyi arayın: "görünüşü" → görselleştirme, "özelliklerini sayıyor ama ilişkilendiremiyor" → analiz, "sınıf kapsaması, tanımlar arası ilişki" → informal çıkarım, "ispat yazıyor" → formal çıkarım.

## 10. Özet Tablo

| Teorem / kavram | Formül ya da ifade |
|---|---|
| İç açıortay | BD/DC = c/b; d² = bc − mn |
| Stewart | b²m + c²n = a(d² + mn) |
| Kenarortay | m² = (2b² + 2c² − a²)/4 |
| Ceva | Noktadaşlık ⇔ oranlar çarpımı 1 |
| Menelaus | Doğrusallık ⇔ oranlar çarpımı 1 (yönlü −1) |
| Merkez açıları | BIC = 90° + A/2; BHC = 180° − A; BOC = 2A |
| Euler | O, G, H doğrusal, GH = 2·OG; OI² = R² − 2Rr |
| Dokuz nokta çemberi | Yarıçap R/2 |
| Alan | r·u = abc/4R = Heron = (1/2)bc sin A |
| Sinüs teoremi | a/sin A = 2R |
| Öklid bağıntıları | h² = pq; kenar² = izdüşüm·hipotenüs |
| Noktanın kuvveti | PA·PB = PT² = d² − r² |
| Batlamyus | AC·BD = AB·CD + AD·BC |
| Brahmagupta | √((u − a)(u − b)(u − c)(u − d)) |
| Çokgen | (n − 2)·180°; köşegen n(n − 3)/2 |

:::akilda Akılda kalsın
Köşe doğrusu uzunluğu → Stewart; noktadaşlık → Ceva; doğrusallık → Menelaus; çember dışındaki nokta → noktanın kuvveti; kirişler dörtgeni → bütünler açılar, Batlamyus, Brahmagupta. Benzerlikte alan oranı k²'dir. Euler doğrusunda G, OH'yi 1 : 2 böler ve dokuz nokta çemberi R/2 yarıçaplıdır. Van Hiele düzeyleri ardışıktır ve yaşa değil öğretime bağlıdır.
:::

**Sınav ipucu:** Bu tablo bir deneme öncesi hızlı tekrar listesidir; her satırın yanına bir sayısal örnek yazarak formülleri kalıcı hâle getirin.

## 11. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık görülen soru tipleri

1. **Teorem seçimi gerektiren işlem soruları:** Kenarlar ve bir köşe doğrusu verilir; Stewart, açıortay ya da kenarortay formülü seçilir.
2. **Oran zinciri:** Ceva, Menelaus ve kütle noktası ile kesim noktasının böldüğü oran sorulur.
3. **Merkezler ve özel doğrular:** Açı formülleri, Euler doğrusu oranı, dokuz nokta çemberi yarıçapı, merkezlerin konumu (öncüllü).
4. **Alan-yarıçap ilişkisi:** Heron ile alan, ardından r, R ya da yükseklik.
5. **Çember açıları ve noktanın kuvveti:** Yay ölçülerinden açı, teğet-kesen uzunlukları, ortak teğetler.
6. **Dörtgenler:** Kirişler dörtgeni koşulu, Batlamyus, Brahmagupta, Varignon, yamukta paralel parçalar.
7. **Alan eğitimi:** Van Hiele düzeyi belirleme vakaları, kavram yanılgısını giderecek etkinlik seçimi, dinamik geometri yazılımının rolü.

### Stratejiler

- **Şekil çizin ve verileri işaretleyin:** Sentetik geometri sorularının çoğu, verilerin doğru şekle yerleştirilmesiyle yarı yarıya çözülür.
- **İki formülü eşitleyin:** Alan sorularında aynı alanın iki ifadesini (ör. r·u ve Heron) eşitlemek yarıçapı verir.
- **Özel durumla test edin:** Bir formülden emin değilseniz eşkenar ya da dik üçgende deneyin; örneğin eşkenar üçgende R = 2r olmalıdır.
- **Çeldiricileri tanıyın:** Yarıya bölmeyi unutma, oranı ters kurma, doğrusal-karesel karışıklığı ve iç-dış formül karışıklığı en sık çeldiricilerdir.
- **Fazla veriye takılmayın:** ÖABT soruları bazen sonuçla ilgisiz bilgi içerir; istenen büyüklüğün hangi teoreme bağlı olduğunu önce belirleyin.

**Sınav ipucu:** Geometri sorularında süre yönetimi önemlidir; bir soruda doğru teoremi otuz saniye içinde seçemiyorsanız soruyu işaretleyip geçin ve testin sonunda dönün.

:::dayanak Kaynak ve dayanak
Bu anlatım, ÖSYM ÖABT İlköğretim Matematik ve Lise Matematik testlerinin geometri alan bilgisi kapsamı ile lisans düzeyindeki Öklid geometrisi kaynakları esas alınarak hazırlanmıştır: Öklid, *Elemanlar*; D. Hilbert, *Geometrinin Temelleri*; H. S. M. Coxeter ve S. L. Greitzer, *Geometry Revisited*; R. A. Johnson, *Advanced Euclidean Geometry*. Alan eğitimi bölümü P. M. van Hiele'nin geometrik düşünme modeline (van Hiele, 1986; Crowley, 1987) dayanır; düzeylerin numaralandırılması kaynaklara göre 0–4 ya da 1–5 olarak farklılık gösterir. Örnek soruların tamamı özgündür ve sayısal sonuçlar ikinci bir yöntemle ya da koordinat hesabıyla kontrol edilmiştir.
:::
