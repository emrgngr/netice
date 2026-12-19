:::bilgi Bu konuda neler öğreneceksiniz?
- Atom modellerinin tarihsel gelişimini ve Rutherford saçılmasını
- Bohr kuramını, hidrojen tayf serilerini ve Franck-Hertz deneyini
- Kuantum sayılarını, spini, Pauli ilkesini ve periyodik tablonun kuantum temelini
- X ışınlarının sürekli ve karakteristik tayfını, Moseley yasasını ve Bragg kırınımını
- Çekirdeğin yapısını, çekirdek kuvvetini ve bağlanma enerjisini
- Radyoaktif bozunma türlerini, bozunma yasasını ve radyometrik yaş tayinini
- Nükleer tepkimeleri, fisyonu, füzyonu ve reaktörlerin çalışma ilkesini
- Standart modeli, kuarkları, leptonları ve korunum yasalarını
- Katıların bant kuramını, yarı iletkenleri, p-n eklemini ve LED'i
- Bu konulardaki kavram yanılgılarını ve bilimin doğasıyla ilişkisini
:::

Bu konu, modern fiziğin uygulama alanlarını kapsar: kuantum kuramının atoma, çekirdeğe, temel parçacıklara ve katılara uygulanması. ÖABT Fizik testinde hidrojen tayfı, kuantum sayıları, X ışınları, bağlanma enerjisi, yarı ömür, bozunma denklemleri, kuark bileşimi ve yarı iletkenler düzenli olarak sorulur. Hesaplar genellikle kısa, kavramsal öncüller ise ayrıntılıdır. Bu anlatım Krane'nin Modern Fizik ve Nükleer Fizik kitapları, Serway-Moses-Moyer ve Kittel düzeyindedir. Sık kullanılan değerler: hc = 1240 eV·nm, 1 u = 931,5 MeV/c², ke² = 1,44 MeV·fm, a₀ = 0,053 nm.

## 1. Atom Modelleri ve Rutherford Saçılması

**Thomson modeli (1904):** Atom, içine elektronların gömülü olduğu düzgün dağılmış pozitif yük küresidir ("üzümlü kek"). Elektronun keşfinden (Thomson, 1897) sonra ortaya çıkmıştır.

**Rutherford saçılması (1909–1911):** Geiger ve Marsden, ince altın levhaya alfa parçacıkları gönderdi. Parçacıkların çoğu sapmadan geçti, ama yaklaşık on binde biri 90°'den büyük açılarla saçıldı. Thomson modelinde yük dağınık olduğu için bu kadar büyük sapma beklenmez. Rutherford, pozitif yükün ve kütlenin neredeyse tamamının çok küçük bir **çekirdekte** toplandığı sonucuna vardı. Saçılan parçacık sayısı sin⁻⁴(θ/2) ile azalır.

**En yakın yaklaşma uzaklığı:** Kafa kafaya çarpışmada alfa parçacığının kinetik enerjisi tümüyle potansiyel enerjiye dönüşür: d = k(2e)(Ze)/K. Bu uzaklık çekirdek boyutu için bir üst sınır verir.

**Rutherford modelinin sorunları:** Klasik elektromanyetizmaya göre ivmeli hareket yapan elektron ışıma yaparak enerji kaybetmeli ve çekirdeğe düşmelidir; ayrıca yayımlanan tayf sürekli olmalıdır. Oysa atomlar kararlıdır ve çizgi tayfı yayımlar.

:::ornek Örnek 1 — Model ve kanıt eşleştirme
Aşağıdaki model-kanıt eşleştirmelerinden hangisi doğrudur?

A) Thomson modeli — Alfa parçacıklarının büyük açılı saçılması
B) Rutherford modeli — Hidrojenin çizgi tayfının açıklanması
C) Bohr modeli — Hidrojen tayf çizgilerinin dalga boylarının hesaplanması
D) Bohr modeli — Çok elektronlu atomların tayflarının tam açıklanması
E) Kuantum mekaniksel model — Elektronların belirli dairesel yörüngelerde dolanması
---
Bohr modeli kararlı yörüngeler ve kuantumlu açısal momentum varsayımlarıyla hidrojenin tayf çizgilerini nicel olarak açıklamıştır. Büyük açılı saçılma Thomson modelini çürütmüş, Rutherford modelini doğurmuştur. Rutherford modeli çizgi tayfını açıklayamaz. Bohr modeli çok elektronlu atomlarda başarısızdır. Kuantum mekaniksel model belirli yörüngeler yerine olasılık dağılımları (orbitaller) kullanır. **Doğru cevap: C.**
:::

**Sınav ipucu:** "Hangi deney hangi modeli çürüttü?" soruları sıktır: Rutherford saçılması Thomson'u, atomların kararlılığı ve çizgi tayfı Rutherford'u, çok elektronlu atomlar ve ince yapı Bohr'u yetersiz bırakmıştır.

## 2. Bohr Kuramı ve Hidrojen Tayfı

Bohr (1913) üç varsayım yaptı: (1) Elektron belirli kararlı yörüngelerde ışıma yapmadan dolanır. (2) Bu yörüngelerde açısal momentum kuantumludur: L = mvr = nħ. (3) Elektron bir yörüngeden diğerine geçerken enerji farkı kadar foton yayımlar ya da soğurur: hf = E_i − E_s.

Coulomb kuvvetini merkezcil kuvvete eşitleyip kuantum koşulunu kullanınca tek elektronlu atom (Z yüklü çekirdek) için:

- rₙ = n²a₀/Z, a₀ = 0,053 nm
- Eₙ = −13,6·Z²/n² eV
- vₙ ∝ Z/n

**Tayf serileri:** Geçişin indiği düzeye göre adlandırılır: Lyman (n → 1, morötesi), Balmer (n → 2, görünür ve yakın morötesi), Paschen (n → 3, kızılötesi), Brackett (n → 4). Her serinin en uzun dalga boyu bitişik düzeyden, en kısa dalga boyu (seri sınırı) sonsuzdan geçişe aittir. Rydberg formülü: 1/λ = R·Z²(1/n_s² − 1/n_i²), R ≈ 1,097×10⁷ m⁻¹.

**Soğurma:** Temel durumdaki atom yalnız enerjisi tam olarak iki düzey farkına eşit olan fotonları soğurabilir (iyonlaşma enerjisinden büyük fotonlar hariç; onlar atomu iyonlaştırır, fazlası elektronun kinetik enerjisi olur). Elektron çarpmasıyla uyarmada ise elektronun enerjisi düzey farkından büyük olabilir, fazlası elektronda kalır.

**Franck-Hertz deneyi (1914):** Cıva buharındaki elektron akımı, hızlandırma gerilimi her 4,9 V arttığında düşer. Bu, atomların enerjiyi yalnız belirli paketler hâlinde alabildiğini tayf ölçümünden bağımsız olarak gösterir.

:::ornek Örnek 2 — Lyman-α çizgisi
Hidrojende n = 2'den n = 1'e geçişte yayımlanan fotonun dalga boyu yaklaşık kaç nm'dir? (hc = 1240 eV·nm)

A) 91
B) 103
C) 122
D) 365
E) 656
---
ΔE = 13,6·(1 − 1/4) = 10,2 eV, λ = 1240/10,2 ≈ 122 nm. Bu, Lyman serisinin en uzun dalga boylu çizgisidir ve morötesindedir. 91 nm Lyman serisinin sınırı (∞ → 1), 103 nm ise 3 → 1 geçişidir. 656 nm Balmer serisinin Hα çizgisidir; görünür ışık yayımlayan geçişlerin n = 2'ye indiğini unutmayın. **Doğru cevap: C.**
:::

:::ornek Örnek 3 — Li²⁺ iyonu
Temel durumdaki Li²⁺ iyonunda (Z = 3) elektron n = 2 düzeyine uyarılıyor. Bu düzeyin Bohr yarıçapı yaklaşık kaç nm'dir?

A) 0,018
B) 0,035
C) 0,071
D) 0,106
E) 0,212
---
rₙ = n²a₀/Z = 4·0,053/3 ≈ 0,071 nm. Çekirdek yükü arttıkça elektron daha sıkı çekilir ve yörünge küçülür. 0,212 nm, Z'yi hesaba katmayıp hidrojenin n = 2 yarıçapını almaktır. 0,018 nm temel durum yarıçapıdır (a₀/3). Aynı iyonun n = 2 enerjisi −13,6·9/4 = −30,6 eV'tur. **Doğru cevap: C.**
:::

:::ornek Örnek 4 — Soğurulabilecek fotonlar
Temel durumdaki hidrojen atomlarına enerjileri 10,2 eV, 11,0 eV ve 12,09 eV olan fotonlar gönderiliyor. Bu fotonlardan hangileri soğurulabilir?

A) Yalnız 10,2 eV
B) Yalnız 11,0 eV
C) 10,2 eV ve 12,09 eV
D) 11,0 eV ve 12,09 eV
E) Üçü de
---
Düzey farkları: E₂ − E₁ = 10,2 eV, E₃ − E₁ = 13,6 − 1,51 = 12,09 eV, E₄ − E₁ = 12,75 eV. Foton ya tümüyle soğurulur ya hiç soğurulmaz; enerjisi tam bir düzey farkına eşit olmalıdır. 10,2 ve 12,09 eV soğurulur, 11,0 eV soğurulmaz. Aynı enerjide bir elektron çarpsaydı 11,0 eV'luk elektron da atomu n = 2'ye uyarabilir, kalan 0,8 eV'u kendisi taşırdı. **Doğru cevap: C.**
:::

**Sınav ipucu:** Hidrojen düzeylerini ezberleyin: −13,6; −3,4; −1,51; −0,85 eV. Tüm geçiş enerjileri bunların farkıdır ve 1240'a bölmek dalga boyunu verir. "Foton mu, elektron mu çarpıyor?" ayrımı soğurma sorularının anahtarıdır.

## 3. Kuantum Sayıları, Spin ve Periyodik Tablo

Schrödinger denkleminin hidrojen atomu için çözümü, durumları dört kuantum sayısıyla tanımlar:

| Kuantum sayısı | Değerleri | Belirlediği |
|---|---|---|
| Baş (n) | 1, 2, 3, ... | Enerji ve kabuk |
| Yörünge (l) | 0, 1, ..., n − 1 | Açısal momentum büyüklüğü, L = √(l(l + 1))ħ |
| Manyetik (m_l) | −l, ..., 0, ..., +l | L'nin z bileşeni, L_z = m_l·ħ |
| Spin (m_s) | +½, −½ | Spin açısal momentumunun z bileşeni |

l = 0, 1, 2, 3 değerleri s, p, d, f alt kabuklarına karşılık gelir. Bir alt kabukta 2(2l + 1), bir kabukta 2n² elektron bulunabilir. Hidrojende enerji yalnız n'ye bağlıdır; çok elektronlu atomlarda perdeleme nedeniyle l'ye de bağlı olur (4s, 3d'den önce dolar).

**Spin:** Stern-Gerlach deneyi (1922), gümüş atomu demetinin düzgün olmayan manyetik alanda iki ayrı demete ayrıldığını gösterdi; bu, klasik karşılığı olmayan iki değerli spin açısal momentumunun kanıtıdır. Goudsmit ve Uhlenbeck (1925) elektron spinini önerdi.

**Zeeman olayı:** Manyetik alanda tayf çizgileri m_l'ye bağlı olarak yarılır; normal Zeeman olayında bir çizgi üçe ayrılır.

**Pauli dışarlama ilkesi:** Bir atomda dört kuantum sayısı da aynı olan iki elektron bulunamaz. Bu ilke, Hund kuralı ve enerji sırasına göre dolma (Aufbau) ile birlikte periyodik tablonun yapısını açıklar: aynı gruptaki elementler aynı dış kabuk dizilimine sahiptir.

:::ornek Örnek 5 — Geçersiz kuantum sayısı takımı
Aşağıdaki (n, l, m_l, m_s) takımlarından hangisi bir elektron için olanaklı değildir?

A) (1, 0, 0, +½)
B) (2, 1, −1, −½)
C) (3, 2, 2, +½)
D) (2, 2, 0, +½)
E) (4, 3, −3, −½)
---
l en çok n − 1 olabilir; n = 2 için l = 0 ya da 1'dir. Bu nedenle (2, 2, 0, +½) takımı olanaksızdır. Diğer takımlarda l < n ve ∣m_l∣ ≤ l koşulları sağlanır: (3, 2, 2) bir 3d, (4, 3, −3) bir 4f durumudur. m_s yalnız ±½ değerlerini alır. **Doğru cevap: D.**
:::

**Sınav ipucu:** Kuantum sayısı sorularında iki koşulu kontrol edin: 0 ≤ l ≤ n − 1 ve −l ≤ m_l ≤ l. Kapasite sorularında "2n²" kabuk, "2(2l + 1)" alt kabuk içindir; ikisini karıştırmayın.

## 4. X Işınları

Röntgen (1895) tarafından keşfedilen X ışınları, yüksek gerilimle hızlandırılmış elektronların metal bir hedefe çarpmasıyla üretilir. Tayf iki bileşenlidir:

1. **Sürekli tayf (frenleme ışıması, Bremsstrahlung):** Elektronlar hedef çekirdeklerinin elektrik alanında yavaşlarken ışıma yapar. Bir elektron tüm kinetik enerjisini tek bir fotona verirse en kısa dalga boyu oluşur: λ_min = hc/eV (Duane-Hunt yasası). Bu sınır yalnız gerilime bağlıdır; bu durum fotonun parçacık doğasının bir başka kanıtıdır.
2. **Karakteristik çizgiler:** Gelen elektron hedef atomun iç kabuğundan (ör. K) bir elektron sökerse, üst kabuktan bir elektron bu boşluğa düşer ve belirli enerjide X ışını fotonu yayımlanır. L → K geçişi Kα, M → K geçişi Kβ'dır. Çizgilerin yeri hedef elemente özgüdür.

**Moseley yasası (1913):** Kα frekansının karekökü atom numarasıyla doğrusal değişir: √f ∝ (Z − 1). Yaklaşık olarak E(Kα) ≈ 10,2 eV·(Z − 1)². Moseley bu sonuçla elementlerin atom kütlesine göre değil atom numarasına göre sıralanması gerektiğini göstermiş ve periyodik tablodaki boşlukları belirlemiştir.

**Bragg kırınımı:** Kristaldeki paralel atom düzlemlerinden yansıyan X ışınları girişim yapar; 2d·sinθ = mλ koşulunda (θ yüzeyle açı) şiddet maksimumu oluşur.

:::ornek Örnek 6 — Tüp gerilimi
Bir X ışını tüpünün gerilimi 25 kV'tur. Tayfın en kısa dalga boyu kaç nm'dir ve gerilim iki katına çıkarılırsa karakteristik çizgilerin dalga boyu nasıl değişir?

A) 0,0496 nm; çizgiler yarıya iner
B) 0,0496 nm; çizgilerin yeri değişmez
C) 0,0248 nm; çizgilerin yeri değişmez
D) 0,496 nm; çizgiler iki katına çıkar
E) 0,0992 nm; çizgilerin yeri değişmez
---
λ_min = 1240/25 000 = 0,0496 nm. Gerilim iki katına çıkınca λ_min yarıya iner (0,0248 nm), ancak karakteristik çizgilerin dalga boyu hedef atomun enerji düzeylerine bağlı olduğundan değişmez; yalnız şiddetleri artabilir. 0,0248 nm, yeni gerilimin sınırıdır, sorulan ilk durum değildir. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata
X ışını tüpünde gerilim değişince karakteristik çizgilerin de kaydığını sanmak. Sürekli tayfın kısa dalga boyu sınırı gerilime, karakteristik çizgilerin yeri ise yalnız hedef malzemeye bağlıdır. Tersine, hedef malzeme değiştirilirse λ_min değişmez, çizgiler kayar.
:::

**Sınav ipucu:** λ_min(nm) = 1240/V(volt) kısa yolunu kullanın; kV verildiğinde sıfırları doğru yazın. Moseley sorularında (Z − 1) perdelemesini unutmayın.

## 5. Çekirdeğin Yapısı ve Bağlanma Enerjisi

Çekirdek, proton ve nötronlardan (nükleonlar) oluşur. Gösterim: ᴬ_ZX; Z proton sayısı (atom numarası), A kütle numarası, N = A − Z nötron sayısıdır.

| Terim | Ortak özellik | Örnek |
|---|---|---|
| İzotop | Aynı Z | ¹²C, ¹⁴C |
| İzoton | Aynı N | ¹³C, ¹⁴N |
| İzobar | Aynı A | ¹⁴C, ¹⁴N |

**Çekirdek boyutu:** R ≈ r₀·A^(1/3), r₀ ≈ 1,2 fm. Hacim A ile orantılı olduğundan çekirdek yoğunluğu (yaklaşık 2×10¹⁷ kg/m³) tüm çekirdeklerde yaklaşık aynıdır; çekirdek sıkıştırılamaz bir sıvı damlası gibi davranır.

**Çekirdek kuvveti:** Güçlü etkileşmenin nükleonlar arasındaki kalıntısıdır. Kısa menzilli (yaklaşık 2–3 fm), yükten bağımsız (pp, pn, nn için yaklaşık aynı), doyumlu ve çok kısa uzaklıklarda iticidir. Hafif çekirdeklerde N ≈ Z kararlıdır; ağır çekirdeklerde artan Coulomb itmesi nedeniyle kararlılık için N > Z gerekir.

**Bağlanma enerjisi:** Bir çekirdeğin kütlesi, onu oluşturan serbest nükleonların kütleleri toplamından küçüktür. Kütle eksikliği Δm = Z·m_H + N·m_n − m_atom; bağlanma enerjisi E_B = Δm·c² = Δm(u)·931,5 MeV. Atom kütleleri kullanıldığında hidrojen atomu kütlesi elektronları dengeler.

**Nükleon başına bağlanma enerjisi eğrisi:** Hafif çekirdeklerde hızla artar (⁴He'de belirgin bir tepe), A ≈ 56–62'de yaklaşık 8,8 MeV ile en büyük değere ulaşır, ağır çekirdeklerde yavaşça azalır (uranyumda yaklaşık 7,6 MeV). Bu eğri hem fisyonun hem de füzyonun neden enerji verdiğini açıklar: her iki süreçte de ürünler daha sıkı bağlıdır.

:::ornek Örnek 7 — Döteronun bağlanma enerjisi
Hidrojen atomunun kütlesi 1,007825 u, nötronun kütlesi 1,008665 u ve döteryum atomunun kütlesi 2,014102 u'dur. Döteronun nükleon başına bağlanma enerjisi yaklaşık kaç MeV'tur? (1 u = 931,5 MeV/c²)

A) 0,56
B) 1,11
C) 2,22
D) 4,45
E) 8,8
---
Δm = 1,007825 + 1,008665 − 2,014102 = 0,002388 u. E_B = 0,002388·931,5 ≈ 2,22 MeV; nükleon başına 2,22/2 ≈ 1,11 MeV. 2,22 MeV toplam bağlanma enerjisidir. 8,8 MeV, demir bölgesindeki en büyük değerdir. Döteronun bağlanma enerjisinin küçüklüğü, onun kolayca parçalanabilen gevşek bağlı bir çekirdek olduğunu gösterir. **Doğru cevap: B.**
:::

**Sınav ipucu:** "Toplam" ile "nükleon başına" bağlanma enerjisini ayırın; şıklarda ikisi de bulunur. Kararlılığı toplam değil nükleon başına bağlanma enerjisi belirler.

## 6. Radyoaktivite

Kararsız çekirdekler kendiliğinden ışıma yaparak daha kararlı çekirdeklere dönüşür. Becquerel (1896) uranyumda, Curie'ler polonyum ve radyumda radyoaktiviteyi incelemiştir.

| Bozunma | Değişim | Açıklama |
|---|---|---|
| Alfa (α) | A − 4, Z − 2 | ⁴He çekirdeği; ağır çekirdeklerde |
| Beta eksi (β⁻) | A sabit, Z + 1 | n → p + e⁻ + ν̄ₑ; nötron fazlası |
| Beta artı (β⁺) | A sabit, Z − 1 | p → n + e⁺ + νₑ; proton fazlası |
| Elektron yakalama | A sabit, Z − 1 | p + e⁻ → n + νₑ |
| Gama (γ) | Değişim yok | Uyarılmış çekirdekten foton |

**Alfa bozunumu ve tünelleme:** Alfa parçacığının enerjisi Coulomb engelinin altında olduğu hâlde çekirdekten kaçabilmesi kuantum tünellemesiyle açıklanır (Gamow, 1928). Q değeri büyüdükçe yarı ömür çok hızlı kısalır.

**Beta bozunumu ve nötrino:** Beta parçacıklarının enerji tayfı süreklidir; iki cisimli bozunmada ise sabit enerji beklenir. Pauli (1930) enerji, momentum ve açısal momentum korunumunu kurtarmak için yüksüz, çok hafif bir parçacık önerdi; nötrino 1956'da deneysel olarak gözlendi.

**Bozunma yasası:** Bozunma rastlantısaldır ve her çekirdek için birim zamanda bozunma olasılığı λ (bozunma sabiti) sabittir:

- N = N₀·e^(−λt) = N₀·(1/2)^(t/T½)
- T½ = ln2/λ ≈ 0,693/λ; ortalama ömür τ = 1/λ = T½/ln2
- Aktivite A = λN; birimi becquerel (1 Bq = 1 bozunma/s), eski birim curie (1 Ci = 3,7×10¹⁰ Bq)

**Radyometrik yaş tayini:** Karbon-14 (T½ = 5730 yıl) canlı dokuda atmosferle dengededir; canlı ölünce ¹⁴C alımı durur ve aktivite yarı ömürle azalır. Jeolojik yaşlar için uranyum-kurşun ve potasyum-argon yöntemleri kullanılır.

**Radyasyonun etkileri:** Alfa en çok iyonlaştıran ama en az nüfuz edendir (kâğıt durdurur); beta orta (birkaç mm alüminyum), gama en fazla nüfuz edendir (kalın kurşun veya beton). Soğurulan doz gray (Gy), biyolojik etkiyi hesaba katan eşdeğer doz sievert (Sv) ile ölçülür.

:::ornek Örnek 8 — Aktivite azalması
Bir radyoaktif kaynağın aktivitesi 1600 Bq'dir. Kaynağın yarı ömrü 8 gün ise 24 gün sonra aktivite ve bu sürede bozunan çekirdeklerin başlangıçtakine oranı nedir?

A) 200 Bq; 7/8
B) 200 Bq; 1/8
C) 400 Bq; 3/4
D) 533 Bq; 2/3
E) 800 Bq; 1/2
---
24 gün = 3 yarı ömür. Aktivite kalan çekirdek sayısıyla orantılı olduğundan 1600·(1/2)³ = 200 Bq olur. Kalan oran 1/8, bozunan oran 7/8'dir. 1/8'i bozunan oran sanmak kalan ile bozunanı karıştırmaktır. 533 Bq, aktiviteyi geçen yarı ömür sayısına (3) bölmektir. **Doğru cevap: A.**
:::

:::ornek Örnek 9 — Toryum serisi
²³²₉₀Th çekirdeği bozunma serisinin sonunda kararlı ²⁰⁸₈₂Pb'ye dönüşüyor. Seride kaç alfa ve kaç β⁻ bozunumu vardır?

A) 4 α, 6 β⁻
B) 6 α, 2 β⁻
C) 6 α, 4 β⁻
D) 8 α, 4 β⁻
E) 6 α, 12 β⁻
---
Alfa sayısı (232 − 208)/4 = 6'dır. 6 alfa bozunumu Z'yi 12 azaltarak 78'e indirir; 82'ye çıkmak için 4 β⁻ gerekir. Önce alfa sayısını A farkından bulmak, sonra Z dengesini beta ile kurmak her seride geçerli yöntemdir. 12 β⁻, alfa bozunumunun Z'ye etkisini β⁻ sayısı sanmaktır. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata
"İki yarı ömürde madde tamamen biter" yargısı. Bozunma üsteldir: her yarı ömürde kalan miktar yarıya iner, ilk miktarın yarısı kadar azalmaz. Ayrıca yarı ömür, örneğin miktarına, sıcaklığına ya da kimyasal durumuna bağlı değildir; tek bir çekirdeğin ne zaman bozunacağı ise önceden bilinemez.
:::

**Sınav ipucu:** Yarı ömür sorularında oranı 2'nin kuvveti olarak yazın: 1/8 = 3 yarı ömür, 1/16 = 4 yarı ömür. Bozunma serisi sorularında önce alfa, sonra beta.

## 7. Nükleer Tepkimeler, Fisyon ve Füzyon

Nükleer tepkimelerde yük (Z), nükleon sayısı (A), toplam enerji (durgun enerji dâhil), momentum ve açısal momentum korunur. Tepkime enerjisi Q = (m_girenler − m_ürünler)·c²; Q > 0 ise ekzotermik (enerji veren), Q < 0 ise endotermiktir ve eşik enerjisi gerekir.

**Fisyon:** Ağır bir çekirdeğin (²³⁵U, ²³⁹Pu) nötron soğurarak iki orta kütleli çekirdeğe bölünmesidir; Hahn ve Strassmann (1938) gözlemiş, Meitner ve Frisch açıklamıştır. Her fisyon yaklaşık 200 MeV enerji ve ortalama 2–3 nötron verir. Enerjinin büyük kısmı ürün çekirdeklerin kinetik enerjisi olarak açığa çıkar.

**Zincirleme tepkime ve reaktör:** Her fisyondan çıkan nötronların bir sonraki fisyonu başlatmasıyla tepkime sürer. Çoğaltma çarpanı k = 1 kritik (kararlı), k > 1 süperkritik, k < 1 kritik altıdır. Reaktör bileşenleri: yakıt (zenginleştirilmiş uranyum), moderatör (su, ağır su, grafit; nötronları yavaşlatır), kontrol çubukları (kadmiyum, bor; nötron soğurur), soğutucu ve zırh. Kritik kütle, zincirleme tepkimenin kendini sürdürebileceği en küçük kütledir.

**Füzyon:** Hafif çekirdeklerin birleşmesidir. Coulomb engelini aşmak için çok yüksek sıcaklık (yıldızlarda on milyonlarca kelvin) gerekir; tünelleme olayı kolaylaştırır. Güneş'te enerji proton-proton zinciriyle dört protonun bir helyum-4 çekirdeğine dönüşmesinden (net yaklaşık 26,7 MeV) gelir; daha büyük kütleli yıldızlarda CNO döngüsü baskındır. Yeryüzünde denetimli füzyon için en umut verici tepkime D + T → ⁴He + n'dir; plazma manyetik (tokamak) ya da eylemsizlik (lazer) yöntemiyle hapsedilmeye çalışılır.

:::ornek Örnek 10 — D-T füzyonunun enerjisi
D + T → ⁴He + n tepkimesinde açığa çıkan enerji yaklaşık kaç MeV'tur? (Atom kütleleri: ²H 2,014102 u; ³H 3,016049 u; ⁴He 4,002603 u; nötron 1,008665 u; 1 u = 931,5 MeV/c²)

A) 3,3
B) 4,0
C) 14,1
D) 17,6
E) 23,8
---
Δm = (2,014102 + 3,016049) − (4,002603 + 1,008665) = 0,018883 u; Q = 0,018883·931,5 ≈ 17,6 MeV. Bu enerjinin yaklaşık 14,1 MeV'u, momentum korunumu gereği hafif olan nötrona, kalanı (yaklaşık 3,5 MeV) helyum çekirdeğine gider. 14,1 MeV yalnız nötronun enerjisidir. Füzyon reaktörlerinde enerjinin çoğunu taşıyan nötronlar yüksüz olduğu için manyetik alanla tutulamaz. **Doğru cevap: D.**
:::

:::ornek Örnek 11 — Fisyon denklemi
²³⁵₉₂U + ¹₀n → ¹⁴⁰₅₄Xe + ᴬ_ZSr + 2·¹₀n tepkimesinde stronsiyum çekirdeğinin A ve Z değerleri nedir?

A) A = 94, Z = 38
B) A = 95, Z = 38
C) A = 96, Z = 38
D) A = 94, Z = 39
E) A = 93, Z = 37
---
Nükleon sayısı: 235 + 1 = 140 + A + 2 → A = 94. Yük: 92 + 0 = 54 + Z + 0 → Z = 38. 96, gelen nötronu katıp çıkan iki nötronu unutmaktır; 95 ise nötronlardan yalnız birini hesaba katmaktır. Stronsiyumun atom numarasının 38 olduğu bilgisi yük dengesiyle de doğrulanır. **Doğru cevap: A.**
:::

**Sınav ipucu:** Tepkime denklemlerinde önce üst (A), sonra alt (Z) sayıları dengeleyin. Q değerinde atom kütleleri kullanıldığında elektron kütleleri iki tarafta birbirini götürür (β⁺ bozunumu dışında).

## 8. Temel Parçacıklar ve Standart Model

Standart modele göre maddenin temel yapı taşları **kuarklar** ve **leptonlardır**; etkileşmeler **ayar bozonları** ile taşınır.

| Grup | Üyeler | Not |
|---|---|---|
| Kuarklar | u, d, c, s, t, b | Yükler +2/3 (u, c, t) ve −1/3 (d, s, b) |
| Leptonlar | e, μ, τ ve üç nötrino | Güçlü etkileşmeye katılmaz |
| Ayar bozonları | Foton, gluon, W±, Z⁰ | EM, güçlü, zayıf |
| Skaler bozon | Higgs | Kütle mekanizması (2012'de gözlendi) |

**Hadronlar:** Kuarklardan oluşan ve güçlü etkileşmeye katılan parçacıklardır. Baryonlar üç kuarktan (proton uud, nötron udd, Λ⁰ uds, Ω⁻ sss), mezonlar bir kuark ve bir antikuarktan (π⁺ = ud̄, π⁻ = ūd, K⁺ = us̄) oluşur. Kuarklar serbest gözlenmez (hapsolma); her hadron renk yükü bakımından nötrdür.

**Antimadde:** Her parçacığın kütlesi aynı, yükü ve diğer kuantum sayıları zıt bir karşıt parçacığı vardır.

**Korunum yasaları:** Enerji, momentum, açısal momentum ve elektrik yükünün yanı sıra baryon sayısı (kuark +1/3, baryon +1, antibaryon −1) ve her lepton ailesinin lepton sayısı korunur. Tuhaflık güçlü ve elektromanyetik etkileşmelerde korunur, zayıf etkileşmede korunmayabilir.

**Etkileşmelerin karşılaştırılması:** Göreli şiddet sırası güçlü > elektromanyetik > zayıf > kütle çekimi. Güçlü ve zayıf etkileşmeler kısa menzilli, elektromanyetik ve kütle çekimi sonsuz menzillidir.

:::ornek Örnek 12 — Ω⁻ baryonu
Üç tuhaf kuarktan (sss) oluşan Ω⁻ baryonunun elektrik yükü ve baryon sayısı nedir?

A) Yük −1, baryon sayısı +1
B) Yük −1, baryon sayısı +3
C) Yük 0, baryon sayısı +1
D) Yük +1, baryon sayısı −1
E) Yük −3, baryon sayısı +1
---
Tuhaf kuarkın yükü −1/3'tür; üç kuark −1 yük verir. Her kuarkın baryon sayısı +1/3 olduğundan toplam +1'dir; Ω⁻ bir baryondur. Baryon sayısını +3 sanan aday her kuarka +1 vermiştir. −3 ise kuark yükünü −1 almaktır. Ω⁻'nin 1964'te öngörüldüğü kütle ve özelliklerle gözlenmesi kuark modelinin büyük başarılarındandır. **Doğru cevap: A.**
:::

:::ornek Örnek 13 — Korunum yasaları
Aşağıdaki süreçlerden hangisi lepton sayısı korunumunu ihlal eder?

A) μ⁻ → e⁻ + ν̄ₑ + ν_μ
B) n → p + e⁻ + ν̄ₑ
C) π⁻ → μ⁻ + ν̄_μ
D) n → p + e⁻ + νₑ
E) e⁻ + e⁺ → γ + γ
---
Serbest nötron bozunumunda elektron (Lₑ = +1) ile birlikte antinötrino (Lₑ = −1) çıkmalıdır; nötrino (Lₑ = +1) yazılırsa toplam elektron lepton sayısı 0'dan 2'ye çıkar ve korunum ihlal edilir. Müon bozunumunda L_μ ve Lₑ ayrı ayrı korunur (1 = 1; 0 = 1 − 1). Pion bozunumunda μ⁻ ve ν̄_μ toplam L_μ = 0 verir. Yok olma tepkimesinde lepton sayısı 0'dır. **Doğru cevap: D.**
:::

**Sınav ipucu:** Korunum sorularında her tepkime için sırasıyla yük, baryon sayısı ve lepton sayılarını (aile aile) iki tarafta toplayın; ilk tutmayan nicelik cevabı verir.

## 9. Katıhal Fiziği: Bant Kuramı ve Yarı İletkenler

Atomlar bir kristalde bir araya geldiğinde her atomun kesikli enerji düzeyleri, komşu atomların etkileşmesiyle yarılarak neredeyse sürekli **enerji bantlarına** dönüşür. Bantlar arasındaki izinsiz bölgeye **yasak enerji aralığı** (E_g) denir.

- **İletken:** En üst dolu bant kısmen doludur ya da değerlik ve iletim bantları örtüşür; elektronlar küçük enerjilerle boş durumlara geçer.
- **Yalıtkan:** Değerlik bandı dolu, iletim bandı boş ve E_g büyüktür (elmasta yaklaşık 5,5 eV).
- **Yarı iletken:** E_g küçüktür (Si yaklaşık 1,1 eV, Ge yaklaşık 0,7 eV, GaAs yaklaşık 1,4 eV); oda sıcaklığında az sayıda elektron iletim bandına geçer ve geride delik bırakır.

**Sıcaklık etkisi:** Metallerde sıcaklık arttıkça örgü titreşimleri elektronları daha çok saçar ve direnç artar. Saf yarı iletkenlerde ise taşıyıcı sayısı üstel arttığından direnç azalır (negatif sıcaklık katsayısı).

**Katkılama:** Silisyuma 5 değerlikli atom (P, As, Sb) eklemek verici düzeyler oluşturur ve **n-tipi** yarı iletken elde edilir; çoğunluk taşıyıcıları elektronlardır. 3 değerlikli atom (B, Al, Ga) alıcı düzeyler oluşturur ve **p-tipi** yarı iletken elde edilir; çoğunluk taşıyıcıları deliklerdir. Katkılı malzeme elektriksel olarak nötrdür.

**p-n eklem:** Eklemde elektronlar ve delikler birbirine yayılıp birleşir; geride iyonlardan oluşan **tükenim bölgesi** ve iç elektrik alanı (engel potansiyeli, Si için yaklaşık 0,7 V) kalır. İleri beslemede engel azalır ve akım kolayca geçer; ters beslemede engel büyür ve yalnız çok küçük bir akım geçer. Bu nedenle diyot doğrultucu olarak kullanılır.

**Uygulamalar:** LED'de ileri beslemede birleşen elektron-delik çiftleri E_g enerjili foton yayımlar (λ ≈ hc/E_g). Güneş pili ve fotodiyot tersini yapar: E_g'den büyük enerjili fotonlar elektron-delik çifti üretir. Transistör (npn veya pnp) yükseltme ve anahtarlama için kullanılır; modern elektroniğin temelidir.

:::ornek Örnek 14 — Silisyum fotodetektör
Yasak enerji aralığı 1,1 eV olan silisyumdan yapılan bir fotodetektörün algılayabileceği en uzun dalga boyu yaklaşık kaç nm'dir? (hc = 1240 eV·nm)

A) 564
B) 700
C) 886
D) 1127
E) 2254
---
Fotonun elektron-delik çifti oluşturabilmesi için enerjisi en az E_g olmalıdır: λ_max = 1240/1,1 ≈ 1127 nm. Bu dalga boyu yakın kızılötesindedir; silisyum algılayıcılar görünür ışığın tamamını ve yakın kızılötesini algılayabilir. 2254 nm iki kat dalga boyudur ve fotonun enerjisi yetersiz kalır. 564 nm ise iki kat enerjiye karşılık gelir. **Doğru cevap: D.**
:::

:::ornek Örnek 15 — Katkılı yarı iletken öncülleri
Silisyuma bor katkılanarak elde edilen yarı iletkenle ilgili,

I. p-tipi yarı iletkendir.
II. Çoğunluk yük taşıyıcıları deliklerdir.
III. Malzeme net pozitif yüklüdür.

ifadelerinden hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve II
D) I ve III
E) I, II ve III
---
Bor 3 değerlikli olduğundan silisyumla bağ kurarken bir elektron eksik kalır ve delik oluşur; malzeme p-tipidir ve çoğunluk taşıyıcıları deliklerdir. Ancak her delik, bir elektron alarak negatif iyona dönüşmüş bor atomuyla dengelenir; malzeme bütün olarak elektriksel olarak nötrdür. III yanlıştır. "p-tipi pozitif yüklüdür" yanılgısı çok yaygındır. **Doğru cevap: C.**
:::

**Sınav ipucu:** Katkılama sorularında "5 değerlikli → n, 3 değerlikli → p" kuralı ile "katkılı malzeme nötrdür" bilgisi birlikte sorulur. LED ve fotodetektörde λ = 1240/E_g nm bağıntısı kullanılır.

## 10. Alan Eğitimi: Kavram Yanılgıları ve Bilimin Doğası

Atom ve çekirdek fiziği, bilimin doğasını öğretmek için zengin bir tarihsel bağlam sunar: atom modelleri bilimsel bilginin kanıta dayalı, değişebilir ve yaratıcı çıkarım içeren yapısını gösterir (Lederman ve ark. 2002). Öğrencilerde sık görülen yanılgılar:

- **Atom modeli = gerçeğin fotoğrafı:** Modellerin açıklama ve öngörü araçları olduğu, değiştirilebileceği bilinmez.
- **Elektron gezegen gibi yörüngede döner:** Bohr modeli kuantum mekaniksel orbital kavramıyla karıştırılır.
- **Yarı ömrün iki katında madde biter** ve yarı ömür maddenin miktarına bağlıdır (Prather 2005).
- **Işınlanan cisim radyoaktif olur:** Gama ile sterilize edilmiş besinlerin radyoaktif hâle geldiği sanılır; oysa gama ışınları çekirdeği dönüştürmez.
- **Tüm radyasyon yapaydır ve tehlikelidir:** Doğal arka plan radyasyonu (radon, kozmik ışınlar, vücuttaki K-40) bilinmez; doz kavramı göz ardı edilir.
- **p-tipi yarı iletken pozitif yüklüdür.**

Öğretim önerileri: tarihsel vaka çalışmaları, zar veya madeni para ile bozunma modellemesi, ışınlama ile kirlenme (radyoaktif madde bulaşması) ayrımını yapan tartışmalar, simülasyonlar ve kavramsal değişim stratejileri (Posner ve ark. 1982).

:::ornek Örnek 16 — Işınlama ve kirlenme
Bir öğrenci, gama ışınlarıyla sterilize edilmiş tıbbi malzemelerin kullanılamayacağını, çünkü "radyoaktif hâle geldiklerini" söylüyor. Öğretmenin bu yanılgıyı gidermek için vurgulaması gereken temel ayrım aşağıdakilerden hangisidir?

A) Işınlama (radyasyona maruz kalma) ile radyoaktif kirlenme (radyoaktif maddenin bulaşması) farklıdır; gama ışınları çekirdeği dönüştürmediği için cisim radyoaktif olmaz.
B) Gama ışınları yalnız canlıları etkiler.
C) Sterilizasyonda kullanılan gama ışınları zayıf olduğu için zararsızdır.
D) Radyoaktiflik birkaç dakika içinde kendiliğinden kaybolur.
E) Tıbbi malzemeler kurşundan yapıldığı için radyasyonu soğurmaz.
---
Yanılgının kaynağı, radyasyona maruz kalmanın cismi radyoaktif madde içerir hâle getirdiği düşüncesidir. Sterilizasyonda kullanılan gama ışınları mikroorganizmaları öldürür, ancak malzemedeki çekirdekleri dönüştürecek enerjiye sahip değildir; cisim radyoaktif olmaz. Radyoaktif kirlenme ise radyoaktif atomların cisme bulaşmasıdır. Diğer seçenekler bilimsel olarak yanlış ya da yanılgıyı ele almayan ifadelerdir. **Doğru cevap: A.**
:::

**Sınav ipucu:** Bilimin doğası sorularında "değişebilir", "kanıta dayalı", "yaratıcılık ve çıkarım içerir" ifadeleri doğru; "kesin", "değişmez", "modeller gerçeğin kopyasıdır" ifadeleri yanlış seçeneklerin anahtar sözcükleridir.

## 11. Özet Tablo

| Konu | Temel bağıntı ya da bilgi |
|---|---|
| Bohr enerji ve yarıçap | Eₙ = −13,6Z²/n² eV; rₙ = n²a₀/Z |
| Çizgi sayısı | n(n − 1)/2 |
| Kuantum sayıları | l ≤ n − 1; ∣m_l∣ ≤ l; kabuk 2n² |
| Açısal momentum | L = √(l(l + 1))ħ |
| X ışını sınırı | λ_min = hc/eV |
| Moseley | E(Kα) ≈ 10,2 eV·(Z − 1)² |
| Bragg | 2d·sinθ = mλ |
| Çekirdek yarıçapı | R = 1,2·A^(1/3) fm |
| Bağlanma enerjisi | E_B = Δm·931,5 MeV/u |
| Bozunma yasası | N = N₀(1/2)^(t/T½); A = λN |
| Fisyon, füzyon | ≈ 200 MeV; D-T 17,6 MeV |
| Kuarklar | p = uud, n = udd, π⁺ = ud̄ |
| Yarı iletken | n-tipi 5 değerlikli, p-tipi 3 değerlikli; λ = 1240/E_g |

:::akilda Akılda kalsın
- Hidrojen düzeyleri: −13,6; −3,4; −1,51; −0,85 eV.
- Balmer görünür, Lyman morötesi, Paschen kızılötesi.
- Sürekli X ışını sınırı gerilime, karakteristik çizgiler hedefe bağlıdır.
- Nükleon başına bağlanma enerjisi Fe-Ni'de en büyüktür; fisyon ve füzyon bu yüzden enerji verir.
- Önce alfa (A farkı/4), sonra beta (Z dengesi).
- Bozunma üsteldir; yarı ömür miktara bağlı değildir.
- Baryon ve lepton sayıları her tepkimede korunur.
- Katkılı yarı iletken nötrdür.
:::

**Sınav ipucu:** Tabloyu "sayı + birim" çiftleri olarak tekrar edin (13,6 eV; 0,053 nm; 931,5 MeV/u; 1,2 fm; 5730 yıl; 1,1 eV). Bu değerler sorularda verilmeyebilir ama şıkları elemede çok işe yarar.

## 12. Sınava Hazırlık: Soru Tipleri ve Stratejiler

ÖABT'de bu konudan gelen sorular şu kalıplarda yoğunlaşır:

1. **Hidrojen ve tek elektronlu iyonlar:** Geçiş dalga boyu, iyonlaşma, yarıçap, seri sınırı. Strateji: düzey enerjilerini yazıp farkı 1240'a bölün.
2. **Kuantum sayıları ve elektron dizilimi:** Geçersiz takım, kapasite, açısal momentum büyüklüğü.
3. **X ışınları:** λ_min, gerilim-hedef değişimi, Moseley, Bragg.
4. **Çekirdek yapısı ve bağlanma enerjisi:** Kütle eksikliği hesabı, eğri yorumu, çekirdek kuvveti öncülleri.
5. **Radyoaktivite:** Yarı ömür, aktivite, bozunma serisi, bozunma türleri eşleştirmesi, yaş tayini.
6. **Nükleer tepkimeler:** Denklem dengeleme, Q değeri, reaktör bileşenleri, füzyon koşulları.
7. **Parçacık fiziği:** Kuark bileşimi ve yük, kuvvet taşıyıcıları, korunum yasaları.
8. **Katıhal:** Bant yapısı, katkılama, p-n eklem, LED dalga boyu, sıcaklık-direnç ilişkisi.
9. **Alan eğitimi:** Bilimin doğası, yanılgılar, uygun etkinlik seçimi.

:::dikkat Sık yapılan hata
Kütle eksikliği hesabında çekirdek kütlesi ile atom kütlesini karıştırmak. Atom kütleleri verildiyse proton yerine hidrojen atomu kütlesi kullanılmalıdır; böylece elektron kütleleri iki tarafta dengelenir. Proton kütlesi ile atom kütlesi birlikte kullanılırsa sonuç elektron kütleleri kadar (her elektron için yaklaşık 0,511 MeV) hatalı çıkar.
:::

**Sınav ipucu:** Bu konuda öncüllü sorular çok sık gelir ve her öncül ayrı bir bilgi yoklar. Her öncülü bağımsız değerlendirin; "üçü de doğru" seçeneği yalnızca her birini ayrı ayrı doğruladıktan sonra işaretlenmelidir.

:::dayanak Kaynak ve dayanak
- Krane, K. S. Modern Fizik (atom fiziği; çekirdek yapısı; radyoaktif bozunma; nükleer tepkimeler; temel parçacıklar; katıhal fiziği).
- Krane, K. S. Nükleer Fiziğe Giriş (Introductory Nuclear Physics).
- Serway, R. A., Moses, C. J. ve Moyer, C. A. Modern Fizik.
- Beiser, A. Modern Fiziğin Kavramları.
- Kittel, C. Katıhal Fiziğine Giriş.
- Griffiths, D. J. Temel Parçacıklara Giriş.
- Lederman, N. G., Abd-El-Khalick, F., Bell, R. L. ve Schwartz, R. S. (2002). Views of nature of science questionnaire. Journal of Research in Science Teaching.
- Prather, E. (2005). Students' beliefs about the role of atoms in radioactive decay and half-life. Journal of Geoscience Education.
- Posner, G. J., Strike, K. A., Hewson, P. W. ve Gertzog, W. A. (1982). Accommodation of a scientific conception. Science Education.
- ÖSYM KPSS ÖABT Fizik testi alan bilgisi kapsamı (atom ve çekirdek fiziği, modern fizik). Örnekler bu anlatım için özgün olarak hazırlanmıştır.
:::
