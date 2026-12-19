:::bilgi Bu konuda neler öğreneceksiniz?
- Klasik fizikten kuantum mekaniksel atom modeline geçişi sağlayan deneyleri ve bağıntıları (Planck, fotoelektrik olay, Bohr, de Broglie, Heisenberg, Schrödinger)
- Kuantum sayılarını, orbital şekillerini, radyal ve açısal düğümleri
- Elektron dizilimini, istisnalarını, iyonların dizilimini ve manyetik özellikleri
- Etkin çekirdek yükünü (Slater kuralları) ve periyodik özelliklerin nedenlerini
- Lewis yapısı, biçimsel yük, rezonans ve oktet istisnalarını
- VSEPR ile molekül geometrisini ve polarlığı, değerlik bağı kuramıyla hibritleşmeyi
- Molekül orbital kuramıyla bağ derecesi ve manyetik özellik tahminini
- İyonik bağ, Born-Haber çevrimi, Fajans kuralları ve moleküller arası etkileşimleri
- Bu konulardaki tipik kavram yanılgılarını ve öğretim yaklaşımlarını
:::

Atom yapısı ve kimyasal bağlar, ÖABT Kimya testinde hem doğrudan soru kaynağıdır hem de anorganik, organik ve fizikokimya sorularının altyapısını oluşturur. Sabitler: h = 6,63·10⁻³⁴ J·s, c = 3,00·10⁸ m/s, R = 1,097·10⁷ m⁻¹, hc ≈ 1240 eV·nm.

## 1. Kuantum Mekaniksel Modele Giden Yol

### Işığın tanecik doğası

Planck (1900), siyah cisim ışımasını açıklamak için enerjinin sürekli değil, E = h·ν büyüklüğünde paketler (kuantum) hâlinde soğurulup yayıldığını varsaydı. Einstein (1905) bu fikri fotoelektrik olaya uyguladı: metal yüzeyden elektron sökülmesi ışığın şiddetine değil frekansına bağlıdır. Fotonun enerjisi metalin iş fonksiyonundan (Φ) küçükse ışık ne kadar şiddetli olursa olsun elektron sökülmez. Eşik aşıldığında:

Kmaks = h·ν − Φ

Işık şiddeti artırılırsa sökülen elektron **sayısı** artar, elektronların en büyük kinetik enerjisi değişmez.

### Bohr modeli ve hidrojen spektrumu

Hidrojenin çizgi spektrumu, elektronun yalnız belirli enerji düzeylerinde bulunabileceğini gösterir. Bohr modeline göre tek elektronlu taneciklerde:

Eₙ = −13,6·Z²/n² eV (−2,18·10⁻¹⁸·Z²/n² J)

İki düzey arasındaki geçişte yayımlanan ya da soğurulan fotonun dalga boyu Rydberg bağıntısıyla bulunur:

1/λ = R·Z²·(1/n₁² − 1/n₂²) (n₂ > n₁)

Son düzeyi n₁ = 1 olan geçişler morötesi **Lyman**, n₁ = 2 olanlar görünür **Balmer**, n₁ = 3 olanlar kızılötesi **Paschen** serisini oluşturur. Bohr modeli H, He⁺, Li²⁺ gibi tek elektronlu taneciklerde başarılıdır; çok elektronlu atomların spektrumlarını, çizgilerin şiddetlerini ve kimyasal bağı açıklayamaz.

:::ornek Örnek 1 — Spektrum hesabı
Hidrojen atomunda elektronun n = 2 düzeyinden n = 1 düzeyine geçişinde yayımlanan fotonun dalga boyu yaklaşık kaç nm'dir ve hangi seriye aittir?

A) 122 nm — Lyman
B) 122 nm — Balmer
C) 365 nm — Balmer
D) 656 nm — Balmer
E) 820 nm — Paschen
---
1/λ = 1,097·10⁷ · (1/1² − 1/2²) = 1,097·10⁷ · 0,75 ≈ 8,23·10⁶ m⁻¹ bulunur; λ ≈ 1,215·10⁻⁷ m ≈ 122 nm'dir. Son düzey n = 1 olduğu için geçiş Lyman serisindedir ve morötesi bölgededir.

122 nm değerini Balmer serisine bağlamak, serinin son düzeye göre adlandırıldığını unutmaktır. 656 nm, 3 → 2 geçişinin kırmızı çizgisidir; 365 nm ise Balmer serisinin sınırıdır (∞ → 2). **Doğru cevap: A.**
:::

### Maddenin dalga doğası ve belirsizlik

de Broglie (1924), hareket eden her taneciğe bir dalga boyu eşlik ettiğini önerdi: λ = h/(m·v). Elektronlar için bu dalga boyu atom boyutlarındadır (Davisson-Germer kırınım deneyi). Heisenberg belirsizlik ilkesi, konum ve momentumun aynı anda istenen kesinlikte bilinemeyeceğini söyler: Δx·Δp ≥ h/4π. Bu sınır ölçüm aletlerinden değil, doğanın kendisinden kaynaklanır ve Bohr'un kesin yörünge fikrini geçersiz kılar.

### Schrödinger denklemi ve orbital

Schrödinger, elektronu bir dalga fonksiyonu ψ ile tanımladı. Denklemin kabul edilebilir çözümleri yalnız belirli enerji değerlerinde vardır; kuantumlanma doğal olarak ortaya çıkar. **Born yorumuna** göre ψ² elektronun bulunma olasılık yoğunluğudur. **Orbital**, ψ'nin kendisidir ve genellikle elektronun %90 olasılıkla bulunduğu sınır yüzeyiyle çizilir; orbital bir yörünge değildir.

**Sınav ipucu:** Fotoelektrik sorularında "ışık şiddeti" ile "frekans" etkisini ayırın; spektrum sorularında seriyi son düzeye (n₁) göre adlandırın ve Z²'yi tek elektronlu iyonlarda unutmayın.

## 2. Kuantum Sayıları, Orbitaller ve Düğümler

Hidrojen atomu için Schrödinger denkleminin çözümü üç kuantum sayısı verir; dördüncüsü spinden gelir.

| Kuantum sayısı | Alabileceği değerler | Belirlediği özellik |
|---|---|---|
| Baş (n) | 1, 2, 3 … | Enerji ve orbital büyüklüğü |
| Açısal momentum (l) | 0 … n − 1 | Orbital şekli (s, p, d, f) |
| Manyetik (ml) | −l … 0 … +l | Uzaydaki yönelim |
| Spin (ms) | +½, −½ | Elektronun spin yönü |

Bir alt kabukta 2l + 1 orbital, bir kabukta n² orbital ve en çok 2n² elektron bulunur. Hidrojen atomunda aynı n değerine sahip tüm orbitallerin enerjisi eşittir (dejenere); çok elektronlu atomlarda perdeleme nedeniyle enerji n + l'ye göre sıralanır.

### Düğümler

Düğüm, ψ'nin (dolayısıyla ψ²'nin) sıfır olduğu yüzeydir.

- Toplam düğüm sayısı = n − 1
- Açısal düğüm (düzlem ya da koni) = l
- Radyal (küresel) düğüm = n − l − 1

Örneğin 2s'nin bir radyal, 2p'nin bir açısal (düğüm düzlemi), 3d'nin iki açısal ve sıfır radyal düğümü vardır. Radyal olasılık dağılımı grafiklerinde tepe sayısı radyal düğüm sayısının bir fazlasıdır; 3s için üç tepe görülür. s orbitallerinin çekirdeğe "sızma" (penetrasyon) yeteneği yüksektir; bu yüzden aynı kabukta s < p < d sırasıyla enerji artar.

:::ornek Örnek 2 — Kuantum sayıları ile sayma
Bir atomda n = 3 ve ml = −1 kuantum sayılarına sahip en çok kaç elektron bulunabilir?

A) 1
B) 2
C) 4
D) 6
E) 9
---
n = 3 için l = 0, 1, 2 olabilir. ml = −1 değeri yalnız l = 1 (3p) ve l = 2 (3d) alt kabuklarında vardır; yani iki orbital bu koşulu sağlar. Her orbitalde zıt spinli iki elektron bulunabildiğinden en çok 4 elektron olur.

2 seçeneği yalnız bir alt kabuğu (3p ya da 3d) düşünmekten, 9 seçeneği n = 3 kabuğundaki orbital sayısından, 6 ise 3p'nin kapasitesinden gelir. **Doğru cevap: C.**
:::

:::ornek Örnek 3 — Öncüllü düğüm sorusu
3p orbitaliyle ilgili
I. Bir radyal düğümü vardır.
II. Bir açısal düğümü (düğüm düzlemi) vardır.
III. Radyal olasılık dağılımında üç tepe gözlenir.
ifadelerinden hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve II
D) II ve III
E) I, II ve III
---
3p için n = 3, l = 1'dir. Radyal düğüm n − l − 1 = 1 (I doğru), açısal düğüm l = 1 (II doğru) ve toplam düğüm 2'dir. Radyal dağılımda tepe sayısı radyal düğüm sayısının bir fazlası, yani 2'dir; III yanlıştır. Üç tepe 3s orbitaline aittir (iki radyal düğüm). **Doğru cevap: C.**
:::

**Sınav ipucu:** Düğüm sorularında önce n ve l'yi yazın; üç formülü (n − 1, l, n − l − 1) birlikte kullanırsanız öncüllerin hepsini birkaç saniyede denetlersiniz.

## 3. Elektron Dizilimi ve Manyetik Özellikler

Temel hâl elektron dizilimi üç kurala göre yazılır:

- **Aufbau (yapılanma) ilkesi:** Elektronlar en düşük enerjili orbitalden başlayarak yerleşir; çok elektronlu atomlarda sıra n + l kuralıyla belirlenir (eşitlikte n'si küçük olan önce): 1s 2s 2p 3s 3p 4s 3d 4p 5s 4d 5p 6s 4f 5d 6p …
- **Pauli dışlama ilkesi:** Bir atomda dört kuantum sayısı da aynı olan iki elektron bulunamaz; bir orbitale zıt spinli en çok iki elektron girer.
- **Hund kuralı:** Eş enerjili orbitallere elektronlar önce paralel spinle tek tek yerleşir; en yüksek spin çokluğu en kararlıdır.

### İstisnalar ve iyonlar

Cr ([Ar] 3d⁵ 4s¹) ve Cu ([Ar] 3d¹⁰ 4s¹) en bilinen istisnalardır; yarı dolu ve tam dolu d alt kabuğu, değiş-tokuş enerjisi kazancı sağlar. Aynı durum Mo ve Ag'de de görülür. Geçiş metalleri katyon oluştururken elektronları önce en yüksek baş kuantum sayılı ns orbitalinden verir: Fe²⁺ [Ar] 3d⁶, Fe³⁺ [Ar] 3d⁵, Cu²⁺ [Ar] 3d⁹, Zn²⁺ [Ar] 3d¹⁰'dur. Bunun nedeni, atomda 4s önce dolsa da katyonda 3d orbitallerinin 4s'ten daha düşük enerjiye inmesidir.

### Manyetik özellik

Eşleşmemiş elektron içeren tanecikler manyetik alan tarafından çekilir (**paramanyetik**); tüm elektronları eşleşmiş olanlar hafifçe itilir (**diyamanyetik**). Spin-yalnız manyetik moment μ = √(n(n + 2)) BM bağıntısıyla tahmin edilir; n eşleşmemiş elektron sayısıdır.

:::ornek Örnek 4 — İyon dizilimi ve manyetik moment
Temel hâldeki ₂₈Ni²⁺ iyonunun eşleşmemiş elektron sayısı ve spin-yalnız manyetik momenti aşağıdakilerin hangisinde doğru verilmiştir?

A) 0 — 0 BM
B) 2 — √8 ≈ 2,83 BM
C) 2 — √15 ≈ 3,87 BM
D) 4 — √24 ≈ 4,90 BM
E) 3 — √15 ≈ 3,87 BM
---
Ni atomu [Ar] 3d⁸ 4s²'dir; Ni²⁺ oluşurken iki 4s elektronu kopar ve [Ar] 3d⁸ kalır. Beş d orbitaline sekiz elektron Hund kuralıyla yerleşince üç orbital dolar, iki orbitalde birer eşleşmemiş elektron kalır. μ = √(2·4) = √8 ≈ 2,83 BM'dir.

Elektronları önce 3d'den koparmak 3d⁶ 4s² dizilimi ve 4 eşleşmemiş elektron gibi yanlış sonuç verir. √15 değeri 3 eşleşmemiş elektrona aittir. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata
"4s orbitali 3d'den önce dolduğuna göre iyonlaşmada son giren elektron önce çıkar" düşüncesi yanlıştır. Geçiş metali katyonlarında 4s elektronları her zaman önce koparılır. Ayrıca Cr ve Cu istisnaları iyonlara da yansır: Cr³⁺ [Ar] 3d³, Cu⁺ [Ar] 3d¹⁰'dur. Manyetik soru varsa dizilimi orbital kutularıyla çizmeden karar vermeyin.
:::

**Sınav ipucu:** ÖABT'de dizilim soruları çoğunlukla bir geçiş metali iyonu ve eşleşmemiş elektron sayısı üzerinden gelir; "önce ns boşalır" kuralı ve Cr/Cu istisnası soruların büyük kısmını çözer.

## 4. Etkin Çekirdek Yükü ve Periyodik Özellikler

Çok elektronlu atomda bir elektron, iç elektronlar tarafından perdelenen çekirdek yükünü hisseder: Zₑₖ = Z − S. **Slater kuralları** s ve p elektronları için S'yi şöyle tahmin eder: elektronlar (1s)(2s,2p)(3s,3p)(3d)(4s,4p)… gruplarına ayrılır; aynı gruptaki her elektron 0,35 (1s'de 0,30), n − 1 kabuğundaki her elektron 0,85, daha içteki her elektron 1,00 katkı yapar. d ve f elektronları için soldaki tüm elektronlar 1,00 sayılır.

:::ornek Örnek 5 — Slater kuralı
Slater kurallarına göre temel hâldeki ₇N atomunun bir 2p elektronunun hissettiği etkin çekirdek yükü kaçtır?

A) 1,9
B) 2,6
C) 3,1
D) 3,9
E) 5,0
---
N: (1s²)(2s² 2p³). İncelenen 2p elektronu dışında aynı grupta 4 elektron vardır: 4·0,35 = 1,40. n − 1 kabuğundaki iki 1s elektronu 2·0,85 = 1,70 katkı yapar. S = 3,10, Zₑₖ = 7 − 3,10 = 3,9'dur.

3,1 perdeleme sabitinin kendisidir; 5,0 ise yalnız iç elektronları tam perdeleme kabul etmekten (7 − 2) gelir. **Doğru cevap: D.**
:::

### Eğilimler ve nedenleri

- **Atom yarıçapı:** Periyotta soldan sağa Zₑₖ arttığı için küçülür; grupta aşağı yeni kabuk eklendiği için büyür. Katyon atomundan küçük, anyon atomundan büyüktür. İzoelektronik dizide proton sayısı arttıkça yarıçap küçülür (O²⁻ > F⁻ > Na⁺ > Mg²⁺ > Al³⁺).
- **İyonlaşma enerjisi (İE):** Periyotta genellikle artar, grupta azalır. İstisnalar Be > B (2p elektronu 2s'ye göre daha iyi perdelenir) ve N > O (oksijende eşleşmiş 2p elektronları arasındaki itme). Ardışık iyonlaşma enerjilerindeki büyük sıçrama değerlik elektron sayısını gösterir.
- **Elektron ilgisi:** Halojenlerde en büyüktür, ancak en büyük değer F'de değil Cl'dedir. Soy gazlar, Be, Mg ve N elektron almaya isteksizdir. İkinci elektron ilgisi her zaman endotermiktir.
- **Elektronegatiflik:** Pauling ölçeğinde F (3,98) en büyüktür; periyotta artar, grupta azalır.
- **Lantanit kasılması:** 4f elektronlarının zayıf perdelemesi nedeniyle lantanitler boyunca yarıçap belirgin küçülür; 5. ve 6. periyot geçiş metalleri (Zr-Hf, Nb-Ta, Mo-W) neredeyse aynı büyüklüktedir.
- **Çapraz ilişki:** Li-Mg, Be-Al, B-Si çiftlerinde yük/yarıçap oranları benzer olduğu için kimyasal davranış benzerdir.

:::ornek Örnek 6 — Ardışık iyonlaşma enerjileri
Üçüncü periyottaki bir X elementinin ilk dört iyonlaşma enerjisi (kJ/mol) 738, 1451, 7733 ve 10543'tür. X ile ilgili aşağıdakilerden hangisi doğrudur?

A) Değerlik elektron sayısı 3'tür.
B) Klorla oluşturduğu bileşiğin formülü XCl₂'dir.
C) Temel hâl diziliminde eşleşmemiş elektronu vardır.
D) Elektron ilgisi halojenlerden büyüktür.
E) Bir soy gazdır.
---
Büyük sıçrama İE₂ ile İE₃ arasındadır (yaklaşık 5,3 kat); element iki değerlik elektronuna sahiptir ve 2. gruptadır (magnezyum). X²⁺ iyonu oluşturduğundan klorür formülü XCl₂'dir. Dizilimi [Ne] 3s² olup eşleşmemiş elektronu yoktur; elektron ilgisi ise çok düşüktür.

Her ardışık değerin büyümesini sıçrama sanmak değerlik sayısını yanlış bulmaya yol açar. **Doğru cevap: B.**
:::

**Sınav ipucu:** Periyodik eğilim sorularında gerekçe seçeneklerine dikkat edin: periyotta etkin çekirdek yükü, grupta ise kabuk sayısı (uzaklık) belirleyicidir. İstisna sorusu gelirse önce Be/B ve N/O çiftlerini düşünün.

## 5. Lewis Yapıları, Biçimsel Yük ve Rezonans

Lewis yapısı yazarken: (1) toplam değerlik elektronunu sayın, eksi yük kadar ekleyin, artı yük kadar çıkarın; (2) en az elektronegatif atomu (H hariç) merkeze koyun; (3) tekli bağlarla iskeleti kurun; (4) uç atomların oktetini tamamlayın; (5) merkez atomun okteti eksikse ortaklanmamış çiftleri çoklu bağa dönüştürün.

**Biçimsel yük** = değerlik elektronu − ortaklanmamış elektron sayısı − ½·bağ elektronu sayısı

Birden çok yapı yazılabiliyorsa tercih sırası: biçimsel yüklerin olabildiğince sıfıra yakın olması, zıt yüklerin komşu atomlarda bulunmaması ve eksi biçimsel yükün daha elektronegatif atom üzerinde olması.

### Rezonans

Bir tanecik için yalnız elektron yerleşimi farklı olan birden çok yapı yazılabiliyorsa gerçek yapı bunların **melezidir**; yapılar arasında gidip gelme yoktur. Bağ derecesi ortalamayla bulunur: NO₃⁻ ve CO₃²⁻ için 4/3, O₃ ve NO₂⁻ için 3/2, benzende C−C için 1,5. Rezonans, bağ uzunluklarının eşit olmasını ve ek kararlılığı (rezonans enerjisi) açıklar.

### Oktet istisnaları

- **Eksik oktet:** BF₃, BeCl₂ (gaz fazında); Lewis asidi olarak davranırlar.
- **Tek elektronlu tanecikler (radikaller):** NO, NO₂, ClO₂.
- **Genişletilmiş oktet:** 3. periyot ve sonrasında (PCl₅, SF₆, XeF₄, I₃⁻).

:::ornek Örnek 7 — Biçimsel yük ile yapı seçme
N₂O (iskelet N−N−O) için yazılan iki rezonans yapısı I: N=N=O (uç N'de iki, O'da iki ortaklanmamış çift) ve II: N≡N−O (uç N'de bir, O'da üç ortaklanmamış çift) olarak veriliyor. Hangisi daha baskın katkı yapar ve nedeni nedir?

A) I; biçimsel yüklerin tümü sıfırdır.
B) I; eksi biçimsel yük uç azottadır.
C) II; eksi biçimsel yük daha elektronegatif olan oksijendedir.
D) II; merkez atomun biçimsel yükü sıfırdır.
E) İkisi eşit katkı yapar; çünkü biçimsel yüklerin toplamı aynıdır.
---
I'de biçimsel yükler uç N −1, merkez N +1, O 0'dır. II'de uç N 0, merkez N +1, O −1'dir. İki yapıda da birer artı ve eksi yük vardır, ancak eksi yükün daha elektronegatif oksijende olduğu II daha kararlıdır. Merkez azot her iki yapıda da +1 taşır. Toplam yükün aynı olması (her zaman 0) katkıların eşit olduğunu göstermez. **Doğru cevap: C.**
:::

**Sınav ipucu:** Biçimsel yük soruları genellikle CO, SCN⁻, OCN⁻, N₂O ve SO₄²⁻ gibi taneciklerden gelir. Biçimsel yükü yükseltgenme basamağıyla karıştırmayın: SO₄²⁻'de kükürdün yükseltgenme basamağı +6'dır, biçimsel yükü yapıya göre +2 ya da 0'dır.

## 6. VSEPR Kuramı ve Molekül Polarlığı

Değerlik kabuğu elektron çifti itmesi (VSEPR) kuramına göre merkez atom çevresindeki elektron grupları (bağlar ve ortaklanmamış çiftler; çoklu bağ tek grup sayılır) birbirinden en uzak konumlara yerleşir. Molekül AXₘEₙ biçiminde gösterilir: X bağlı atom, E ortaklanmamış çifttir.

| Grup sayısı | Tür | Geometri ve örnek |
|---|---|---|
| 2 | AX₂ | Doğrusal: CO₂, BeCl₂ |
| 3 | AX₃ / AX₂E | Üçgen düzlem: BF₃ / Açısal: SO₂ |
| 4 | AX₄ / AX₃E / AX₂E₂ | Dörtyüzlü: CH₄ / Üçgen piramit: NH₃ / Açısal: H₂O |
| 5 | AX₅ / AX₄E | Üçgen çift piramit: PCl₅ / Tahterevalli: SF₄ |
| 5 | AX₃E₂ / AX₂E₃ | T şekli: ClF₃ / Doğrusal: I₃⁻, XeF₂ |
| 6 | AX₆ / AX₅E / AX₄E₂ | Sekizyüzlü: SF₆ / Kare piramit: BrF₅ / Kare düzlem: XeF₄ |

İtme büyüklüğü OÇ−OÇ > OÇ−BÇ > BÇ−BÇ sırasındadır; bu nedenle ortaklanmamış çift sayısı arttıkça bağ açıları küçülür. Beş grupta ortaklanmamış çiftler, 90°'lik komşulukları daha az olan **ekvator** konumlarına yerleşir. Çoklu bağlar ve elektronegatifliği küçük uç atomlar da daha fazla yer kaplar.

### Polarlık

Molekülün polarlığı, bağ dipollerinin vektörel toplamına bağlıdır. Simetrik geometrilerde (AX₂ doğrusal, AX₃ üçgen düzlem, AX₄ dörtyüzlü, AX₅, AX₆, AX₂E₃, AX₄E₂) uç atomlar aynıysa molekül apolardır. AX₂E, AX₃E, AX₂E₂, AX₄E, AX₃E₂ ve AX₅E türleri genellikle polardır.

:::ornek Örnek 8 — Geometri belirleme
BrF₅ molekülünün geometrisi ve polarlığı aşağıdakilerin hangisinde doğru verilmiştir?

A) Üçgen çift piramit — apolar
B) Kare piramit — polar
C) Kare piramit — apolar
D) Sekizyüzlü — apolar
E) Tahterevalli — polar
---
Br'nin 7 değerlik elektronundan 5'i beş Br−F bağında kullanılır, kalan 2 elektron bir ortaklanmamış çift oluşturur. Altı elektron grubu (AX₅E) sekizyüzlü elektron geometrisi verir; bir köşe ortaklanmamış çiftle dolduğundan molekül kare piramittir. Simetri bozulduğu için bağ dipolleri birbirini yok etmez ve molekül polardır. Üçgen çift piramit, ortaklanmamış çifti saymamaktan doğan hatadır. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata
"Ortaklanmamış çifti olan molekül polar, olmayan apolardır" kuralı her zaman geçerli değildir. XeF₄ ve XeF₂ ortaklanmamış çift içerdiği hâlde simetrik oldukları için apolardır; CH₂Cl₂ ise ortaklanmamış çifti olmayan merkez atoma sahip olduğu hâlde uç atomlar farklı olduğu için polardır. Karar her zaman geometri ve vektör toplamıyla verilmelidir.
:::

**Sınav ipucu:** Geometri sorusunda önce merkez atomun değerlik elektronunu yazıp yükü ekleyin, sonra bağ sayısını çıkarın; kalan elektronların yarısı ortaklanmamış çift sayısıdır. AXₘEₙ türünü bulduktan sonra tabloyu hatırlamak yeterlidir.

## 7. Değerlik Bağı Kuramı ve Hibritleşme

Değerlik bağı (VB) kuramına göre kovalent bağ, iki atomun yarı dolu orbitallerinin örtüşmesiyle oluşur. Uç uca (eksen boyunca) örtüşme **σ bağı**, yan yana (eksene paralel p orbitalleri) örtüşme **π bağı** verir. Her tekli bağ bir σ; ikili bağ bir σ ve bir π; üçlü bağ bir σ ve iki π bağından oluşur. π bağı eksen çevresinde dönmeyi engeller; cis-trans izomerliğinin kaynağıdır.

Gözlenen geometrileri açıklamak için **hibritleşme** kavramı kullanılır: merkez atomun atom orbitalleri karışarak eş enerjili hibrit orbitaller oluşturur. Hibritleşme türü elektron grubu sayısına göre belirlenir: 2 → sp (180°), 3 → sp² (120°), 4 → sp³ (109,5°), 5 → sp³d, 6 → sp³d². Hibrit orbitaldeki s karakteri arttıkça (sp³ %25, sp² %33, sp %50) orbital çekirdeğe yaklaşır; C−H bağı kısalır ve karbonun elektronegatifliği artar. Bu nedenle etin C−H'si alkanlarınkinden daha asidiktir.

:::ornek Örnek 9 — Hibritleşme sayma
CH₃−CH=CH−C≡N molekülündeki karbon atomları soldan sağa numaralandırılıyor. Hibritleşme türleri aşağıdakilerin hangisinde doğru verilmiştir?

A) sp³, sp², sp², sp
B) sp³, sp², sp², sp²
C) sp³, sp³, sp², sp
D) sp², sp², sp, sp
E) sp³, sp, sp, sp
---
C1 dört tekli bağ yapar: sp³. C2 ve C3 ikili bağın karbonlarıdır, her biri üç elektron grubuna sahiptir: sp². C4 üçlü bağla azota, tekli bağla C3'e bağlıdır; iki elektron grubu vardır: sp. Molekülde 9 σ (3 + 1 + 1 + 1 + 1 + 1 + 1) ve 3 π bağı bulunur. Bağ sayısını değil elektron grubu sayısını esas almak doğru hibritleşmeyi verir. **Doğru cevap: A.**
:::

**Sınav ipucu:** Organik moleküllerde hızlı kural: dört tekli bağlı karbon sp³, bir ikili bağı olan sp², bir üçlü ya da iki ikili bağı olan sp'dir. Allen (H₂C=C=CH₂) gibi kümülenlerde uç grupların dik düzlemlerde olduğunu da hatırlayın.

## 8. Molekül Orbital Kuramı

VB kuramı O₂'nin paramanyetikliğini ve rezonansı doğrudan açıklayamaz. Molekül orbital (MO) kuramında elektronlar tek tek atomlara değil tüm moleküle ait orbitallere yerleşir. MO'lar atom orbitallerinin doğrusal birleşimiyle (LCAO) oluşur: N atom orbitali N molekül orbitali verir. Faz uyumlu birleşim **bağlayıcı** (düşük enerjili, çekirdekler arasında elektron yoğunluğu yüksek), faz uyumsuz birleşim **karşıt bağlayıcı** (yüksek enerjili, çekirdekler arasında düğüm düzlemi bulunan, * ile gösterilir) MO verir.

**Bağ derecesi** = (bağlayıcı elektron sayısı − karşıt bağlayıcı elektron sayısı)/2

Bağ derecesi sıfırsa molekül kararlı değildir (He₂, Ne₂); bağ derecesi arttıkça bağ kısalır ve bağ enerjisi artar.

### İkinci periyot homonükleer molekülleri

İki farklı enerji sıralaması vardır:

- B₂, C₂, N₂ (s-p karışması büyük): σ2s < σ*2s < π2p < σ2p < π*2p < σ*2p
- O₂, F₂, Ne₂: σ2s < σ*2s < σ2p < π2p < π*2p < σ*2p

| Molekül | Bağ derecesi | Manyetik özellik |
|---|---|---|
| B₂ | 1 | Paramanyetik (2 eşleşmemiş π2p) |
| C₂ | 2 | Diyamanyetik |
| N₂ | 3 | Diyamanyetik |
| O₂ | 2 | Paramanyetik (2 eşleşmemiş π*2p) |
| F₂ | 1 | Diyamanyetik |

Oksijen türlerinde bağ derecesi O₂⁺ 2,5; O₂ 2; O₂⁻ 1,5; O₂²⁻ 1'dir. Elektron eklendikçe π* orbitalleri dolar, bağ zayıflar ve uzar.

:::ornek Örnek 10 — İyonlaşmanın bağa etkisi
N₂ ve O₂ moleküllerinden birer elektron koparılarak N₂⁺ ve O₂⁺ oluşturuluyor. Bağ uzunluklarındaki değişim için aşağıdakilerden hangisi doğrudur?

A) İki bağ da kısalır.
B) İki bağ da uzar.
C) N₂⁺'da bağ uzar, O₂⁺'da bağ kısalır.
D) N₂⁺'da bağ kısalır, O₂⁺'da bağ uzar.
E) İki bağın uzunluğu da değişmez.
---
N₂'nin en yüksek enerjili dolu orbitali bağlayıcı σ2p'dir; buradan elektron kopunca bağ derecesi 3'ten 2,5'e düşer ve bağ uzar. O₂'nin HOMO'su karşıt bağlayıcı π*2p'dir; buradan elektron kopunca bağ derecesi 2'den 2,5'e çıkar ve bağ kısalır. İyonlaşmanın her zaman bağı zayıflatacağı düşüncesi, elektronun hangi orbitalden koptuğunu hesaba katmaz. **Doğru cevap: C.**
:::

### Heteronükleer moleküller

CO, CN⁻ ve NO⁺ N₂ ile izoelektroniktir (10 değerlik elektronu) ve bağ dereceleri 3'tür. Heteronükleer moleküllerde elektronegatif atomun orbitalleri daha düşük enerjidedir; bağlayıcı MO'lar elektronegatif atom, karşıt bağlayıcı MO'lar diğer atom karakterini daha çok taşır. CO'nun HOMO'su karbon üzerinde yoğunlaşmış bir σ orbitali olduğundan CO metallere karbon ucundan bağlanır. NO'da 11 değerlik elektronu vardır; tek elektron π*'dadır, bağ derecesi 2,5 ve molekül paramanyetiktir.

:::ornek Örnek 11 — MO ile karşılaştırma
CN⁻ iyonu, CN radikali ve CN⁺ iyonunun bağ dereceleri sırasıyla aşağıdakilerin hangisinde doğru verilmiştir? (s-p karışmalı sıralama geçerlidir.)

A) 3; 2,5; 2
B) 2; 2,5; 3
C) 3; 3; 3
D) 2,5; 3; 2
E) 3; 3,5; 4
---
CN⁻ 10 değerlik elektronuyla N₂ ile izoelektroniktir: σ2s² σ*2s² π2p⁴ σ2p², bağ derecesi (8 − 2)/2 = 3. CN'de 9 elektron vardır; bağlayıcı σ2p'den bir elektron eksilir: (7 − 2)/2 = 2,5. CN⁺'da 8 elektron vardır ve σ2p boşalır: (6 − 2)/2 = 2. Elektron kaybının bağ derecesini artıracağını sanmak, O₂ örneğini her duruma genellemektir. **Doğru cevap: A.**
:::

:::dikkat Sık yapılan hata
O₂ için yazılan Lewis yapısı (O=O) bütün elektronları eşleşmiş gösterir ve molekülün sıvı hâlde mıknatısa çekilmesini açıklayamaz. Öğrenciler sık sık B₂, C₂, N₂ için de O₂ sıralamasını kullanır; bu durumda B₂ diyamanyetik bulunur ki deneysel gözleme aykırıdır. Sıralamayı atom numarasına göre (N₂'ye kadar s-p karışmalı) seçin.
:::

**Sınav ipucu:** MO sorularında önce toplam değerlik elektronunu bulun, sonra doğru sıralamayla orbitalleri doldurun. Paramanyetiklik ve bağ derecesi aynı diyagramdan okunur; diyagramı bir kez çizmek birden çok öncülü aynı anda çözer.

## 9. İyonik Bağ, Örgü Enerjisi ve Moleküller Arası Etkileşimler

### Örgü enerjisi ve Born-Haber çevrimi

Örgü enerjisi, bir mol iyonik katının gaz hâlindeki iyonlarından oluşurken açığa çıkan (ya da katıyı gaz iyonlarına ayırmak için gereken) enerjidir. Coulomb yasasına göre U ∝ (q⁺·q⁻)/(r⁺ + r⁻) olduğundan yük etkisi baskındır: MgO (yaklaşık 3800 kJ/mol) NaCl'den (yaklaşık 787 kJ/mol) yaklaşık beş kat büyüktür. Örgü enerjisi doğrudan ölçülemez; Hess yasasına dayanan **Born-Haber çevrimiyle** hesaplanır:

ΔH°oluşum = ΔH(süblimleşme) + İE + ½·D(X₂) + ΔH(elektron ilgisi) + ΔH(örgü)

:::ornek Örnek 12 — Born-Haber hesabı
KCl(k) için ΔH°oluşum = −437 kJ/mol, K(k) süblimleşme entalpisi = +89 kJ/mol, K iyonlaşma enerjisi = +419 kJ/mol, Cl₂ bağ enerjisi = +244 kJ/mol ve Cl'nin elektron ilgisi tepkimesinin entalpisi −349 kJ/mol'dür. KCl'nin örgü enerjisi kaç kJ/mol'dür?

A) 474
B) 596
C) 718
D) 840
E) 1157
---
−437 = 89 + 419 + 122 − 349 + ΔH(örgü) eşitliğinde ½·244 = 122 alınır. 89 + 419 + 122 − 349 = 281 olduğundan ΔH(örgü) = −437 − 281 = −718 kJ/mol; örgü enerjisi 718 kJ/mol'dür. Bağ enerjisinin tamamını kullanmak 840 sonucunu verir. **Doğru cevap: C.**
:::

### Fajans kuralları ve bağın iyonik-kovalent sürekliliği

Hiçbir bağ yüzde yüz iyonik değildir. Katyon küçük ve yüksek yüklü ise (Al³⁺, Be²⁺, Li⁺) anyonun elektron bulutunu bozar (polarlaştırır); anyon büyükse (I⁻, S²⁻) kolay polarlanır. Bu durumda bağda kovalent karakter artar, bileşiğin erime noktası düşer ve apolar çözücülerde çözünürlüğü artar (AlCl₃ süblimleşir, LiI organik çözücülerde çözünür). Polar kovalent bağın iyonik karakteri dipol momentinden de tahmin edilir: iyonik % = μ(deneysel)/(e·d)·100.

### Metalik bağ

Metallerde değerlik elektronları tüm örgüye yayılmıştır (elektron denizi modeli). Bant kuramına göre metallerde değerlik bandı kısmen doludur; yalıtkanlarda bant aralığı büyük, yarı iletkenlerde küçüktür.

### Moleküller arası etkileşimler

| Etkileşim | Kaynağı | Örnek |
|---|---|---|
| London (dağılma) | Anlık-indüklenmiş dipoller | Tüm moleküller; I₂, CH₄ |
| Dipol-dipol | Kalıcı dipoller | HCl, CH₃Cl |
| Hidrojen bağı | F, O, N'ye bağlı H ile komşu F, O, N'nin ortaklanmamış çifti | H₂O, HF, NH₃, alkoller |
| İyon-dipol | İyon ile polar molekül | NaCl'nin sudaki çözünmesi |

London kuvvetleri molekül büyüdükçe (polarlanabilirlik arttıkça) ve yüzey alanı genişledikçe artar; n-pentanın kaynama noktası neopentanınkinden yüksektir. Hidrojen bağı, suyun ve HF'nin beklenenden yüksek kaynama noktalarını açıklar.

:::ornek Örnek 13 — Kaynama noktası sıralaması
1 atm basınçta CH₄, SiH₄, H₂O ve H₂S maddelerinin kaynama noktalarının küçükten büyüğe sıralanışı aşağıdakilerden hangisidir?

A) CH₄ < SiH₄ < H₂S < H₂O
B) H₂O < H₂S < SiH₄ < CH₄
C) SiH₄ < CH₄ < H₂O < H₂S
D) CH₄ < H₂S < SiH₄ < H₂O
E) H₂S < CH₄ < SiH₄ < H₂O
---
CH₄ ve SiH₄ apolardır; yalnız London kuvvetleri vardır ve büyük olan SiH₄'ün kaynama noktası daha yüksektir. H₂S polar olduğu için dipol-dipol etkileşimleri de içerir ve SiH₄'ten yüksek kaynar. H₂O hidrojen bağı nedeniyle en yüksektir. Yalnız molar kütleye göre sıralamak suyu listenin başına koyar; bu, hidrojen bağının etkisini görmezden gelmektir. **Doğru cevap: A.**
:::

**Sınav ipucu:** Örgü enerjisi karşılaştırmasında önce yük çarpımına, eşitse iyon boyutuna bakın. Kaynama noktası sorularında sırayla hidrojen bağı, polarlık ve molekül büyüklüğünü sorgulayın.

## 10. Alan Eğitimi: Kavram Yanılgıları ve Öğretim Yaklaşımları

Atom ve bağ konuları, soyut ve mikroskobik düzeyde olduğu için kavram yanılgılarının en yoğun görüldüğü alanlardandır. Johnstone'un kimyasal bilginin üç düzeyi (makroskobik, mikroskobik/tanecik, sembolik) arasında geçiş yapılamaması bu yanılgıların başlıca kaynağıdır. Alanyazında sık bildirilen yanılgılar:

- Elektronlar çekirdek çevresinde gezegenler gibi dairesel yörüngelerde döner; orbital bir yörüngedir.
- Bağ kırılırken enerji açığa çıkar (biyolojideki "yüksek enerjili bağ" ifadesinden etkilenme).
- Atomlar oktete ulaşmak "istediği" için bağ yapar (antropomorfik açıklama; Taber'in "oktet çerçevesi").
- Polar bağ içeren her molekül polardır; iyonik bileşikler molekül hâlinde bulunur (NaCl molekülü).
- Hidrojen bağı molekül içindeki O−H kovalent bağıdır; kaynamada kovalent bağlar kırılır.

Önerilen yaklaşımlar: Posner ve arkadaşlarının (1982) kavramsal değişim modeli (memnuniyetsizlik, anlaşılırlık, akla yatkınlık, verimlilik), bilişsel çatışma etkinlikleri, kavram haritaları ve kavramsal değişim metinleri, balon ya da top-çubuk modellerle VSEPR çalışmaları, bilgisayar canlandırmalarıyla orbital görselleştirme ve modellerin tarihsel gelişimi üzerinden bilimin doğası öğretimi.

:::ornek Örnek 14 — Sınıf içi vaka
Bir öğretmen, "Kaynayan suyun içindeki kabarcıklar neden oluşur?" sorusuna öğrencilerin önemli bölümünün "Su, hidrojen ve oksijen gazlarına ayrışır." yanıtını verdiğini görüyor. Öğretmenin bu durumu gidermek için seçebileceği en uygun etkinlik aşağıdakilerden hangisidir?

A) Suyun formülünü ve mol kütlesini tekrar yazdırmak
B) Kaynamadan önce ve sonra kütleyi ölçüp, kabarcıkların yoğunlaştırılınca yeniden su verdiğini gösteren deneyi tanecik çizimleriyle tartışmak
C) Hidrojen bağının tanımını ezberletmek
D) Elektroliz deneyini göstererek suyun ayrıştığını doğrulamak
E) Konuyu ileriki sınıflara bırakmak
---
Yanılgı, fiziksel değişimde molekül içi kovalent bağların kırıldığı düşüncesidir. Kabarcıklardaki buharın yoğunlaşınca yeniden su verdiğini gösteren deney ve tanecik düzeyinde çizimler, moleküller arası etkileşimlerle molekül içi bağları ayırt etmeye yardım eder; bu, makroskobik gözlemi tanecik düzeyine bağlar. Elektroliz, kimyasal ayrışmayı gösterdiği için yanılgıyı pekiştirir; tanım ezberi kavramsal değişim sağlamaz. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata
Alan eğitimi sorularında "doğru bilgiyi tekrar anlatmak" ya da "tanımı ezberletmek" seçenekleri genellikle çeldiricidir. Kavram yanılgıları dirençlidir; öğrencinin önce kendi düşüncesinin yetersizliğini görmesi (bilişsel çatışma) ve yeni açıklamayı anlamlı bulması gerekir. Yanılgıyı pekiştirecek bir gösteri (ör. kaynama yanılgısında elektroliz) seçmekten kaçının.
:::

**Sınav ipucu:** Vaka sorularında yanılgıyı önce adlandırın (hangi düzeyler karışmış?), sonra bu yanılgıyla çelişen bir gözlem ya da deney sunan seçeneği arayın.

## 11. Özet Tablo ve Akılda Kalsın

| Kavram | Hatırlanacak ölçüt |
|---|---|
| Orbital ve elektron sayısı | n² orbital, 2n² elektron; alt kabukta 2l + 1 orbital |
| Düğümler | Toplam n − 1, açısal l, radyal n − l − 1 |
| Spektrum | 1/λ = R·Z²(1/n₁² − 1/n₂²); Lyman n₁ = 1, Balmer n₁ = 2 |
| Dizilim istisnası | Cr 3d⁵ 4s¹, Cu 3d¹⁰ 4s¹; katyonda önce ns boşalır |
| İE istisnası | Be > B, N > O; elektron ilgisi en büyük Cl |
| Biçimsel yük | Değerlik e⁻ − ortaklanmamış e⁻ − bağ e⁻/2 |
| VSEPR | Ortaklanmamış çift beş grupta ekvatora; AX₄E₂ kare düzlem |
| Hibritleşme | 2, 3, 4, 5, 6 grup → sp, sp², sp³, sp³d, sp³d² |
| MO | Bağ derecesi = (b − kb)/2; B₂ ve O₂ paramanyetik |
| Örgü enerjisi | Yük çarpımı ↑, uzaklık ↓ → büyük; Born-Haber ½D kullanılır |
| Moleküller arası | H bağı > dipol-dipol > London (benzer boyutlarda) |

:::akilda Akılda kalsın
- Orbital bir yörünge değil, olasılık dağılımını betimleyen dalga fonksiyonudur; ψ² olasılık yoğunluğudur.
- Geçiş metali katyonlarında önce 4s elektronları kopar: Fe³⁺ 3d⁵ (5 eşleşmemiş), Cu²⁺ 3d⁹ (1 eşleşmemiş).
- Periyotta etkin çekirdek yükü, grupta kabuk sayısı periyodik eğilimleri yönetir.
- Rezonans melezi tek ve gerçek bir yapıdır; NO₃⁻ bağ derecesi 4/3.
- Ortaklanmamış çiftler geometriyi bozar ama simetri korunursa molekül yine apolar olabilir (XeF₄).
- MO kuramı O₂ ve B₂'nin paramanyetikliğini açıklar; elektronun koptuğu orbital bağlayıcıysa bağ zayıflar, karşıt bağlayıcıysa güçlenir.
- Bağ oluşumu her zaman enerji açığa çıkarır, bağ kırılması her zaman enerji ister.
:::

**Sınav ipucu:** Son tekrarda bu tabloyu boş bir kâğıda kendiniz yeniden kurun.

## 12. Sınava hazırlık: soru tipleri ve stratejiler

ÖABT Kimya testinde bu konudan gelen sorular beş ana kalıpta toplanır:

- **İşlem soruları:** Rydberg, de Broglie, fotoelektrik, Slater, Born-Haber ve iyonik karakter yüzdesi hesapları. Birimlere (nm-m, eV-J) ve ½·D gibi katsayılara dikkat edin.
- **Öncüllü (I-II-III) sorular:** Düğüm sayıları, belirsizlik ilkesi, MO ile paramanyetiklik, hibritleşme ve geometri. Her öncülü bağımsız denetleyin; bir öncülün doğru olması diğerini etkilemez.
- **Sıralama soruları:** Yarıçap, iyonlaşma enerjisi, örgü enerjisi, bağ uzunluğu ve kaynama noktası; önce baskın etkeni belirleyin.
- **Eşleştirme ve "hangisi yanlıştır" soruları:** Molekül-geometri, tanecik-hibritleşme eşleştirmelerinde ortaklanmamış çiftleri saymak çoğu çeldiriciyi eler.
- **Alan eğitimi vakaları:** Kavram yanılgısını tanılama, kavramsal değişim modeline uygun etkinliği seçme, bilimin doğası ve model kullanımı.

### Strateji önerileri

- MO sorularında diyagramı bir kez ve doğru sıralamayla çizin; aynı diyagramdan bağ derecesi, bağ uzunluğu ve manyetik özellik okunur.
- VSEPR sorularında değerlik elektronunu yazmadan geometri seçmeyin; iyon yükünü eklemeyi unutmak en sık hatadır.
- Sayısal seçenekler genellikle küçükten büyüğe dizilir; çeldiriciler çoğunlukla bir katsayıyı (½, Z², 2n²) unutmaktan üretilir. Sonucu kaba bir tahminle (ör. 1240/λ) denetleyin.

**Sınav ipucu:** Bu konuda süre kaybettiren sorular MO ve VSEPR sorularıdır; bunları en az on farklı tanecikle önceden pratik ederek sınavda otomatikleştirin.

:::dayanak Kaynak ve dayanak
Bu anlatım; Petrucci, Herring, Madura ve Bissonnette, Genel Kimya: İlkeler ve Modern Uygulamalar (elektronlar ve atom yapısı, periyodik tablo ve atom özellikleri, kimyasal bağ I ve II bölümleri); Housecroft ve Sharpe, Anorganik Kimya (molekül orbital kuramı, iyonik katılar ve örgü enerjisi) ve Atkins, Fizikokimya (atom yapısı) esas alınarak hazırlanmıştır. Sayısal değerler ders kitabı tablolarından yuvarlanmıştır. Alan eğitimi bölümü Posner, Strike, Hewson ve Gertzog (1982) kavramsal değişim modeli, Johnstone'un (1991) kimyanın üç düzeyi yaklaşımı ve Taber'in (2002) kimyasal bağ yanılgıları çalışmalarına dayanır. Kapsam, ÖSYM ÖABT Kimya testinin alan bilgisi ve alan eğitimi bölümlerine göre belirlenmiştir. Örnek soruların tamamı özgündür ve sayısal sonuçlar ayrıca hesaplanarak denetlenmiştir.
:::
