:::bilgi Bu konuda neler öğreneceksiniz?
- Doğal ve edinsel bağışıklığın farkları, bağışıklık hücrelerinin yüzey belirteçleri
- Örüntü tanıma reseptörleri: TLR'ler, NOD benzeri reseptörler, inflamazom ve tip I interferon yanıtı
- Fagositoz, lökosit göçünün basamakları ve NK hücrelerinin "kendinin eksikliği" mantığı
- Kompleman sisteminin üç yolu, konvertazlar, düzenleyici proteinler ve eksikliklerin klinik tabloları
- T lenfositlerinin timusta, B lenfositlerinin kemik iliğinde gelişimi; pozitif ve negatif seleksiyon
- MHC sınıf I ve II yapısı, antijen işleme yolları, çapraz sunum ve HLA-hastalık ilişkileri
- T hücre aktivasyonunun iki sinyali, kontrol noktaları, süperantijenler, T yardımcı alt grupları ve sitokinler
- Antikor yapısı, immünoglobulin sınıfları, sınıf değişimi ve primer-sekonder yanıt
:::

## 1. Bağışıklık Sistemine Genel Bakış

Bağışıklık sistemi iki kola ayrılarak incelenir. **Doğal (doğuştan) bağışıklık** mikropla karşılaşmadan önce hazır bekler, dakikalar içinde devreye girer, aynı mikropla ikinci karşılaşmada daha güçlü değildir (klasik anlamda belleği yoktur) ve reseptörleri germ hattında kodlanmıştır. **Edinsel (adaptif) bağışıklık** ise lenfositlerin somatik gen yeniden düzenlenmesiyle oluşturduğu milyonlarca farklı reseptöre dayanır; yanıt günler içinde gelişir, özgüldür ve bellek bırakır.

| Özellik | Doğal bağışıklık | Edinsel bağışıklık |
|---|---|---|
| Tanınan yapı | Korunmuş mikrobiyal kalıplar (PAMP), hasar sinyalleri (DAMP) | Özgül antijen epitopları |
| Reseptör | Germ hattında kodlu (TLR, NLR, RLR, lektinler) | V(D)J yeniden düzenlenmesiyle oluşan TCR ve BCR |
| Hız | Dakika-saat | Günler (primer), daha hızlı (sekonder) |
| Bellek | Yok (eğitilmiş bağışıklık tartışmalı) | Var |
| Hücreler | Nötrofil, makrofaj, dendritik hücre, NK, mast hücresi, ILC | T ve B lenfositleri |
| Çözünür elemanlar | Kompleman, akut faz proteinleri, defensinler | Antikorlar |

Doğal ve edinsel bağışıklık birbirinden kopuk değildir. Dendritik hücreler doğal bağışıklıkta mikrobu tanıyıp kostimülatör molekülleri artırarak T hücresine "bu antijen tehlikelidir" mesajını verir; antikorlar ise doğal bağışıklığın elemanlarını (kompleman, fagosit, NK) hedefe yönlendirir.

### Yüzey belirteçleri (CD) — sınavda en çok kullanılanlar

- **CD3:** Tüm T hücreleri (TCR ile sinyal kompleksi)
- **CD4:** Yardımcı T; MHC II'ye bağlanır; HIV gp120 reseptörü
- **CD8:** Sitotoksik T; MHC I'e bağlanır
- **CD19, CD20, CD21:** B hücreleri; CD21 (CR2) EBV reseptörü, CD20 rituksimab hedefi
- **CD14:** Monosit-makrofaj (LPS ko-reseptörü)
- **CD16 ve CD56:** NK hücreleri (CD3 negatif)
- **CD25:** IL-2 reseptörü α zinciri; aktive T hücresi ve Treg
- **CD34:** Hematopoetik kök hücre
- **CD55 ve CD59:** GPI çapalı kompleman düzenleyicileri

:::ornek Örnek 1 — Akım sitometri yorumu
Bir hastanın periferik kan lenfositlerinde yapılan akım sitometride bir topluluğun CD19 ve CD20 pozitif, CD3 negatif olduğu görülüyor. Bu hücrelerle ilgili aşağıdakilerden hangisi doğrudur?
A) Timusta pozitif seleksiyondan geçmişlerdir
B) Antijeni yalnız MHC sınıf I ile sunulduğunda tanırlar
C) Yüzeylerindeki immünoglobulinle çözünür antijeni doğrudan tanıyabilirler
D) Perforin ve granzim salgılayarak hedef hücreyi öldürürler
E) CD16 üzerinden IgG kaplı hücreleri öldürmeleri başlıca işlevleridir
---
**Doğru cevap: C.** CD19+CD20+CD3− fenotip B lenfositidir. B hücre reseptörü yüzeydeki immünoglobulindir ve T hücresinin aksine antijeni MHC'ye gerek olmadan, doğal üç boyutlu yapısıyla tanır. Timus seleksiyonu ve MHC kısıtlılığı T hücrelerine aittir (A, B). Perforin-granzim ile öldürme sitotoksik T ve NK hücrelerinin, CD16 üzerinden ADCC ise NK hücrelerinin özelliğidir (D, E).
:::

**Sınav ipucu:** CD belirteci soruları çoğu zaman "akım sitometri" kılığında gelir; CD3, CD19/20, CD16/56 ve CD14 dörtlüsünü otomatik olarak hücre adına çevirebilmek soruların yarısını çözer.

## 2. Doğal Bağışıklık: Bariyerler ve Örüntü Tanıma Reseptörleri

İlk savunma hattı deri ve mukozadır: keratin tabakası, sıkı bağlantılar, mukus ve siliyer hareket, mide asidi, lizozim (gözyaşı ve tükürükte peptidoglikanı yıkar), defensinler ve katelisidinler, normal flora. Bu bariyeri aşan mikrobu dokudaki makrofajlar, dendritik hücreler ve mast hücreleri **örüntü tanıma reseptörleri (PRR)** ile fark eder.

### Toll benzeri reseptörler (TLR)

| Reseptör | Yerleşim | Tanıdığı yapı |
|---|---|---|
| TLR1/TLR2, TLR2/TLR6 | Hücre yüzeyi | Lipoteikoik asit, bakteriyel lipoproteinler, zimosan (mantar) |
| TLR4 (CD14, MD-2 ile) | Hücre yüzeyi | Gram negatif LPS (lipid A) |
| TLR5 | Hücre yüzeyi | Flagellin |
| TLR3 | Endozom | Çift zincirli RNA |
| TLR7 ve TLR8 | Endozom | Tek zincirli RNA |
| TLR9 | Endozom | Metillenmemiş CpG DNA |

TLR'lerin çoğu sinyalini **MyD88** adaptörü ve IRAK-4 kinazıyla iletir; sonuçta **NF-κB** etkinleşir ve TNF, IL-1, IL-6, IL-12 gibi inflamatuvar sitokinler yapılır. **TLR3 MyD88'den bağımsızdır**, yalnız **TRIF** kullanır ve IRF3 üzerinden tip I interferon üretir; TLR4 ise hem MyD88 hem TRIF yolunu kullanabilir. MyD88 ya da IRAK-4 eksikliği olan çocuklar invaziv pnömokok ve stafilokok enfeksiyonları geçirir; dikkat çekici özellik ateş ve CRP yanıtının silik olmasıdır.

### Sitozolik reseptörler

- **NOD1 ve NOD2:** Peptidoglikan parçalarını tanır; NOD2 muramil dipeptidin reseptörüdür ve fonksiyon kaybı mutasyonları **Crohn hastalığı** riskini artırır.
- **NLRP3 inflamazomu:** ATP, ürat ve kolesterol kristalleri, asbest ve silika, bakteriyel toksinler gibi uyaranlarla oligomerleşir, ASC adaptörü üzerinden **kaspaz-1**'i etkinleştirir. Kaspaz-1 pro-IL-1β ve pro-IL-18'i keser; gasdermin D üzerinden piroptoz denen inflamatuvar hücre ölümü de olabilir. NLRP3'teki kazanç mutasyonları kriyopirin ilişkili periyodik sendromlara yol açar; ailevi Akdeniz ateşinde ise pirin (MEFV) inflamazomu etkilenir.
- **RIG-I ve MDA5:** Sitozoldeki viral RNA'yı tanır, MAVS üzerinden tip I interferon üretir.
- **cGAS-STING:** Sitozoldeki DNA'yı tanıyarak interferon yanıtı başlatır.

### Tip I interferonlar ve akut faz yanıtı

IFN-α (özellikle plazmasitoid dendritik hücrelerden) ve IFN-β, komşu hücrelerde **antiviral durum** oluşturur: PKR eIF2α'yı fosforilleyerek protein sentezini durdurur, 2'-5' oligoadenilat sentetaz RNaz L'yi etkinleştirir. İnterferonlar MHC I ifadesini artırır, NK hücrelerini uyarır.

IL-1, IL-6 ve TNF-α **endojen pirojenlerdir** (hipotalamusta COX-2 ve PGE2). IL-6 karaciğerde CRP, serum amiloid A, fibrinojen, ferritin ve hepsidin yapımını artırır; albümin ve transferrin ise azalır (**negatif akut faz reaktanları**). CRP bir pentraksindir: bakteri yüzeyindeki fosforilkoline bağlanır, opsonin işlevi görür ve C1q'yu bağlayarak klasik yolu başlatabilir.

:::ornek Örnek 2 — Mekanizma
Sitozolde çift zincirli DNA saptandığında tip I interferon üretimini başlatan algılayıcı yol aşağıdakilerden hangisidir?
A) TLR5–MyD88
B) cGAS–STING
C) NOD2–RIP2
D) TLR4–CD14
E) Dektin-1–Syk
---
**Doğru cevap: B.** cGAS sitozoldeki DNA'ya bağlanınca ikinci haberci cGAMP'yi üretir, bu da ER'deki STING'i etkinleştirerek IRF3 aracılığıyla tip I interferon yanıtını başlatır. TLR5 flagellini, TLR4 LPS'yi, NOD2 muramil dipeptidi tanır. Dektin-1 mantar duvarındaki β-glukan reseptörüdür ve Syk üzerinden sinyal verir; DNA algılayıcısı değildir.
:::

:::dikkat Sık yapılan hata
"Bütün TLR'ler hücre yüzeyindedir" ya da "bütün TLR'ler MyD88 kullanır" genellemeleri yanlıştır. Nükleik asit tanıyan TLR3, 7, 8 ve 9 endozomdadır; TLR3 yalnız TRIF kullanır. Bir diğer klasik karışıklık NOD2 ile NLRP3'tür: NOD2 Crohn, NLRP3 gut ve kriyopirinopatilerle eşleştirilir.
:::

**Sınav ipucu:** TLR sorularında önce ligandı (LPS, flagellin, dsRNA, CpG) reseptöre bağlayın, sonra yerleşimi (yüzey mi endozom mu) ve adaptörü (MyD88 mi TRIF mi) kontrol edin; çeldiricilerin çoğu bu üç eksenden birinde kaydırılmış bilgidir.

## 3. Fagositler, Lökosit Göçü ve NK Hücreleri

### Lökosit göçünün basamakları

1. **Yuvarlanma:** Endoteldeki E- ve P-selektinler, nötrofildeki sialil-Lewis X içeren ligandlara zayıf bağlanır.
2. **Aktivasyon:** Kemokinler (IL-8/CXCL8) integrinleri yüksek afiniteli duruma getirir.
3. **Sıkı yapışma:** Nötrofildeki β2 integrinler (LFA-1, Mac-1) endoteldeki ICAM-1'e bağlanır.
4. **Diyapedez:** Hücreler arası bağlantılardan, PECAM-1 (CD31) aracılığıyla geçiş.
5. **Kemotaksis:** C5a, lökotrien B4, IL-8, N-formil metiyonil peptitler.

Lökosit adezyon kusuru tip 1'de **CD18** (β2 integrin ortak zinciri) yoktur: göbek kordonu geç düşer, dokuda irin oluşmaz, kanda belirgin nötrofili vardır. Tip 2'de fukozilasyon kusuru selektin ligandını bozar.

### Fagositoz ve öldürme

Opsoninler (IgG ve C3b) mikrobu Fc ve kompleman reseptörleri aracılığıyla fagosite "işaretler". Fagozomda **NADPH oksidaz** süperoksit üretir (solunum patlaması), süperoksit dismutaz bunu H2O2'ye çevirir, **miyeloperoksidaz** H2O2 ve klorürden hipoklorit (HOCl) oluşturur. Ayrıca nitrik oksit, lizozim, laktoferrin, defensinler ve proteazlar öldürmeye katkıda bulunur; nötrofiller DNA ağları (NET) da salabilir.

### NK hücreleri

NK hücreleri büyük granüllü lenfositlerdir (CD3−, CD16+, CD56+). Önceden duyarlanma gerektirmeden etkili olurlar. Öldürme kararı aktive edici (NKG2D gibi) ve inhibitör (KIR, CD94/NKG2A) reseptörlerden gelen sinyallerin dengesine bağlıdır: inhibitör reseptörler MHC sınıf I'i tanır. Virüs ya da tümör MHC I'i azalttığında fren kalkar ("**kendinin eksikliği**", missing self). NK hücreleri ayrıca CD16 (FcγRIII) ile IgG kaplı hücreleri **ADCC** yoluyla öldürür. IL-12 ve IL-15 NK hücrelerini uyarır, NK hücreleri de IFN-γ salgılayarak makrofajı etkinleştirir.

:::ornek Örnek 3 — Vaka
Sekiz yaşındaki bir çocuk tekrarlayan ve ağır seyirli herpes virüs enfeksiyonları nedeniyle inceleniyor. İmmünoglobulin düzeyleri, CD4 ve CD8 T hücre sayıları ve nötrofil işlevleri normaldir; periferik kanda CD3−CD56+ hücre bulunmamaktadır. Bu çocuğun öncelikle hangi savunma işlevinde yetersizliği vardır?
A) Kapsüllü bakterilerin opsonizasyonu
B) MHC sınıf I ifadesi azalmış enfekte hücrelerin doğal öldürülmesi
C) Mukozal IgA salgılanması
D) Helmintlere karşı eozinofil aktivasyonu
E) Neisseria türlerinin membran atak kompleksiyle parçalanması
---
**Doğru cevap: B.** CD3−CD56+ hücrelerin yokluğu NK hücre eksikliğini gösterir; NK hücre kusurlarında herpes grubu virüslerle (HSV, VZV, CMV, EBV) ağır enfeksiyonlar tipiktir, çünkü bu virüsler MHC I'i azaltarak CD8 yanıtından kaçar ve NK savunması devreye girer. Opsonizasyon antikor ve komplemana (A), IgA salgısı plazma hücrelerine (C), eozinofil yanıtı Th2'ye (D), MAC ise terminal komplemana (E) bağlıdır.
:::

**Sınav ipucu:** "İrin yok + nötrofili + göbek kordonu geç düştü" LAD-1'i, "katalaz pozitif mikroplarla abse + granülom" KGH'yi, "herpes virüsleri + CD56 yok" NK eksikliğini anlatır; üç tabloyu birbirine karıştırmamak için kusurlu basamağı (yapışma, öldürme, sitotoksisite) adlandırın.

## 4. Kompleman Sistemi

Kompleman, plazmada inaktif hâlde dolaşan ve ardışık proteolizle etkinleşen 30'dan fazla proteinden oluşur. Üç başlatma yolu vardır ve hepsi **C3**'te birleşir.

| Yol | Başlatıcı | C3 konvertazı | C5 konvertazı |
|---|---|---|---|
| Klasik | Antijene bağlı IgM ya da IgG'ye C1q bağlanması (CRP de başlatabilir) | C4b2a | C4b2a3b |
| Lektin | Mannoz bağlayan lektin ya da fikolinlerin mikrop şekerlerine bağlanması (MASP-2) | C4b2a | C4b2a3b |
| Alternatif | C3'ün kendiliğinden hidrolizi; faktör B, faktör D, properdin | C3bBb | C3bBb3b |

Not: Bazı güncel kaynaklarda C2'nin büyük parçası C2b olarak adlandırıldığından klasik yol konvertazı "C4b2b" diye yazılır; sınavda iki gösterim de aynı kompleksi anlatır.

### Kompleman işlevleri

- **Opsonizasyon:** C3b ve iC3b (CR1 ve CR3 reseptörleri)
- **İnflamasyon:** C3a, C4a, C5a anafilatoksinleri mast hücresi degranülasyonu yapar; **C5a** aynı zamanda en güçlü kemotaktik parçadır
- **Hücre lizisi:** C5b-6-7-8-9 membran atak kompleksi (MAC); özellikle Neisseria için kritik
- **İmmün kompleks temizliği:** Eritrositlerdeki CR1 immün kompleksleri karaciğer ve dalağa taşır
- **B hücre yanıtının güçlendirilmesi:** C3d'nin CR2'ye (CD21) bağlanması B hücre aktivasyon eşiğini düşürür

### Düzenleyiciler

- **C1 inhibitörü:** C1r, C1s ve MASP'leri, ayrıca kallikrein ve faktör XIIa'yı baskılar.
- **Faktör H ve faktör I:** Alternatif yol C3 konvertazını yıkar, C3b'yi inaktive eder.
- **DAF (CD55):** Hücre yüzeyindeki C3 konvertazlarını dağıtır.
- **CD59 (protektin):** C9'un polimerleşmesini, yani MAC oluşumunu engeller.
- **MCP (CD46):** Faktör I için kofaktördür.

### Eksiklikler ve klinik tablolar

| Eksik bileşen | Klinik sonuç |
|---|---|
| C1q, C1r/s, C4, C2 | SLE benzeri immün kompleks hastalığı; C2 eksikliği en sık kalıtsal eksikliktir ve pnömokok enfeksiyonları da görülebilir |
| C3 | Ağır, tekrarlayan piyojenik enfeksiyonlar; immün kompleks glomerülonefriti |
| C5–C9 | Tekrarlayan Neisseria (meningokok, gonokok) enfeksiyonları |
| MBL | Çocuklukta tekrarlayan enfeksiyon eğilimi (çoğu kişide belirtisiz) |
| Properdin | X'e bağlı; fulminan meningokok enfeksiyonu |
| C1 inhibitörü | Herediter anjioödem; C4 düşük, bradikinin aracılı |
| CD55/CD59 (GPI çapası, PIGA) | Paroksismal noktürnal hemoglobinüri |
| Faktör H, faktör I, MCP | Atipik hemolitik üremik sendrom; C3 glomerülopatisi |

Tarama için **CH50** (klasik ve terminal yol) ile **AH50** (alternatif ve terminal yol) birlikte değerlendirilir: CH50 düşük AH50 normal ise klasik yol erken bileşenleri, CH50 normal AH50 düşük ise faktör B, D ya da properdin, ikisi birden düşük ise C3 ya da C5–C9 düşünülür.

:::ornek Örnek 4 — Laboratuvar yorumu
Tekrarlayan meningokok bakteriyemisi olan bir erkek hastada CH50 normal, AH50 belirgin düşük bulunuyor. Annesinin erkek kardeşi de genç yaşta meningokok sepsisinden kaybedilmiş. En olası eksiklik hangisidir?
A) C2
B) C9
C) Properdin
D) C1 inhibitörü
E) C4
---
**Doğru cevap: C.** CH50 normal, AH50 düşük ise kusur yalnız alternatif yoldadır (faktör B, faktör D ya da properdin); terminal yol sağlam olduğu için CH50 korunur. Anne tarafındaki erkek akrabada benzer öykü X'e bağlı kalıtımı düşündürür ve properdin geni X kromozomundadır. C2 ve C4 eksikliğinde CH50 düşer, AH50 normaldir; C9 eksikliğinde iki test de düşük olabilir. C1 inhibitör eksikliği enfeksiyon değil anjioödem yapar.
:::

:::ornek Örnek 5 — "Hangisi beklenmez"
ACE inhibitörü başlandıktan sonra tekrarlayan dil ve dudak şişlikleri gelişen, ailesinde benzer atakları olan 25 yaşındaki bir kadında herediter anjioödem düşünülüyor. Aşağıdakilerden hangisi bu tanıyla uyumlu değildir?
A) Serum C4 düzeyinin düşük olması
B) Serum C3 düzeyinin normal olması
C) Ödeme eşlik eden yaygın kaşıntılı ürtiker
D) Tekrarlayan karın ağrısı atakları
E) C1 inhibitör düzeyi ya da işlevinin azalmış olması
---
**Doğru cevap: C.** Herediter anjioödem bradikinin aracılıdır; ödem kaşıntısızdır ve ürtiker eşlik etmez. Bu özellik onu histamin aracılı alerjik anjioödemden ayırır. C1s'nin denetimsiz etkinliği C4'ü tüketir, C3 genellikle normaldir; bağırsak duvarı ödemi karın ağrısı ataklarına yol açar. Tip I'de C1 inhibitör düzeyi, tip II'de işlevi azalmıştır.
:::

:::dikkat Sık yapılan hata
PNH ile herediter anjioödemi "ikisi de kompleman düzenleyici eksikliği" diye birbirine karıştırmayın. PNH edinsel bir kök hücre mutasyonudur (PIGA), sonuç hemoliz ve trombozdur; tanı akım sitometride CD55/CD59 (ya da FLAER) kaybıyla konur. Herediter anjioödem otozomal dominant kalıtılır, sonuç kaşıntısız ödemdir; tanıda C4 ve C1 inhibitör düzeyi-işlevi kullanılır.
:::

**Sınav ipucu:** Kompleman sorularında üç soru kalıbı döner: "Neisseria → C5–C9", "SLE benzeri → C1q, C4, C2" ve "kaşıntısız ödem, düşük C4 → C1 inhibitörü". CH50-AH50 çifti verilmişse kusurlu yolu bu tabloya göre eleyin.

## 5. Lenfosit Gelişimi

### Antijen reseptörlerinin oluşumu

TCR ve BCR çeşitliliği, değişken bölge gen parçalarının (V, D, J) **RAG1 ve RAG2** rekombinazlarıyla rastgele birleştirilmesinden, birleşme noktalarına TdT ile nükleotit eklenmesinden ve ağır-hafif (ya da α-β) zincir eşleşmesinden kaynaklanır. RAG eksikliğinde T ve B hücreleri gelişemez (T−B−NK+ SCID); kısmi RAG kusurları Omenn sendromuna yol açar. İmmünoglobulin ağır zincir genleri 14., κ 2., λ 22. kromozomdadır.

### T hücre gelişimi (timus)

1. **Çift negatif (CD4−CD8−) timosit:** TCR β zinciri yeniden düzenlenir, pre-TCR sinyali alınır.
2. **Çift pozitif (CD4+CD8+) timosit:** α zinciri düzenlenir, tam αβ TCR oluşur.
3. **Pozitif seleksiyon (korteks):** Kortikal epitel hücrelerindeki kendi MHC'sini zayıf-orta afiniteyle tanıyabilen hücreler yaşar; tanıyamayanlar "ihmal yoluyla" ölür. MHC II'yi tanıyan hücre CD4+, MHC I'i tanıyan CD8+ olur (**MHC kısıtlılığı**).
4. **Negatif seleksiyon (medulla ve kortikomedüller bileşke):** Medüller epitel hücreleri **AIRE** sayesinde insülin, tiroglobulin gibi dokuya özgü antijenleri ifade eder; bunlara güçlü bağlanan otoreaktif timositler apoptoza gider ya da Treg'e farklılaşır.

AIRE kusuru **APS-1 (APECED)** tablosunu yapar: kronik mukokutanöz kandidiyaz, hipoparatiroidi ve Addison hastalığı. DiGeorge sendromunda (22q11.2 delesyonu) üçüncü ve dördüncü faringeal keselerden gelişen timus ve paratiroidler etkilenir; T hücre eksikliği ve hipokalsemi görülür.

### B hücre gelişimi (kemik iliği)

| Evre | Özellik |
|---|---|
| Pro-B | Ağır zincir D-J, sonra V-DJ düzenlenmesi; CD19+ |
| Pre-B | Sitoplazmik μ zinciri; vekil hafif zincirle pre-BCR; BTK sinyali gerekli |
| İmmatür B | Hafif zincir (önce κ, olmazsa λ) düzenlenir; yüzey IgM; otoreaktifse reseptör düzeltmesi ya da delesyon |
| Olgun naif B | Yüzey IgM + IgD; periferik lenfoid organlara göç |
| Plazma hücresi | Salgı tipi antikor, yüzey Ig az; CD138+ |

X'e bağlı (Bruton) agamaglobulinemide **BTK** kusuru nedeniyle gelişim pre-B evresinde durur; periferde B hücresi bulunmaz, tüm immünoglobulinler düşüktür.

:::ornek Örnek 6 — Öncüllü
Timusta T hücre gelişimiyle ilgili aşağıdaki ifadelerden hangileri doğrudur?
I. Pozitif seleksiyon kortikal epitel hücreleri aracılığıyla gerçekleşir.
II. AIRE, medüller epitel hücrelerinde dokuya özgü antijenlerin ifadesini sağlar.
III. MHC sınıf I'i tanıyan çift pozitif timositler CD4+ tek pozitif hücrelere farklılaşır.
A) Yalnız I
B) Yalnız III
C) I ve II
D) II ve III
E) I, II ve III
---
**Doğru cevap: C.** Pozitif seleksiyon kortekste, kortikal epitel üzerindeki kendi MHC-peptit kompleksleriyle yapılır (I doğru). AIRE medüller epitelde insülin gibi periferik doku antijenlerinin ifadesini sağlayarak negatif seleksiyona olanak verir (II doğru). MHC I'i tanıyan hücreler CD8+, MHC II'yi tanıyanlar CD4+ olur; III ters kurulmuştur.
:::

**Sınav ipucu:** "Korteks = pozitif, medulla = negatif" eşlemesini ve "AIRE → APS-1, FOXP3 → IPEX" çiftini ezbere bilin; vaka sorularında kandidiyaz + endokrin yetmezlik AIRE'yi, erkek bebekte enteropati + diyabet FOXP3'ü işaret eder.

## 6. MHC ve Antijen Sunumu

İnsan MHC'si (HLA) **6. kromozomun kısa kolunda (6p21)** yer alır, kodominant kalıtılır ve son derece polimorfiktir. Sınıf III bölgesinde C2, C4, faktör B ve TNF genleri bulunur.

| Özellik | MHC sınıf I | MHC sınıf II |
|---|---|---|
| Lokuslar | HLA-A, B, C | HLA-DP, DQ, DR |
| Yapı | α zinciri + β2-mikroglobulin | α ve β zinciri |
| Dağılım | Tüm çekirdekli hücreler ve trombositler (eritrosit yok) | Dendritik hücre, makrofaj, B hücresi, timus epiteli; IFN-γ ile indüklenebilir |
| Peptit kaynağı | Sitozolik (endojen) proteinler | Endozomal (ekzojen) proteinler |
| İşleme | Ubikitin, proteazom, TAP, ER | İnvariant zincir, CLIP, HLA-DM, endozomal proteazlar |
| Sunulan hücre | CD8+ T | CD4+ T |

**Çapraz sunum:** Dendritik hücreler fagosite ettikleri antijenleri MHC I ile CD8+ T hücrelerine sunabilir; virüslerin enfekte etmediği dokulara ve tümörlere karşı sitotoksik yanıt bu yolla başlar.

**CD1 molekülleri** mikobakteri duvarındaki lipid ve glikolipitleri sunar; NKT hücreleri CD1d ile sunulan glikolipitleri tanır.

**Çıplak lenfosit sendromları:** Tip I'de TAP kusuru nedeniyle MHC I azalır (CD8 düşük, solunum yolu enfeksiyonları, deri lezyonları); tip II'de MHC II transkripsiyon faktörü kusurları (CIITA, RFX) nedeniyle CD4+ T hücreleri azalır ve ağır kombine yetmezlik tablosu görülür.

### HLA-hastalık ilişkileri

- HLA-B27: Ankilozan spondilit, reaktif artrit, psoriatik artrit, enteropatik artrit, anterior üveit
- HLA-DQ2 ve DQ8: Çölyak hastalığı (DQ2/DQ8 negatifliği çölyakı büyük ölçüde dışlar)
- HLA-DR3 ve DR4: Tip 1 diyabet
- HLA-DR4: Romatoid artrit
- HLA-B51: Behçet hastalığı
- HLA-DR15 (DR2): Multipl skleroz
- HLA-B*57:01: Abakavir aşırı duyarlılığı; HLA-B*15:02: Karbamazepine bağlı SJS/TEN (özellikle Güneydoğu Asya kökenlilerde)

:::ornek Örnek 7 — Mekanizma
Profesyonel antijen sunan hücrede yeni sentezlenen MHC sınıf II molekülünün, endoplazmik retikulumda sitozolik kökenli peptitleri bağlamasını önleyen ve molekülü endozoma yönlendiren yapı hangisidir?
A) β2-mikroglobulin
B) TAP1
C) İnvariant zincir
D) Kalretikülin
E) Proteazom
---
**Doğru cevap: C.** İnvariant zincir (CD74) yeni sentezlenen MHC II'nin oluğuna yerleşerek ER'deki sitozolik kökenli peptitlerin bağlanmasını önler ve molekülü endozoma yönlendirir; endozomda yıkılınca oluğun içinde CLIP kalır, HLA-DM CLIP'i antijenik peptitle değiştirir. β2-mikroglobulin, TAP1, kalretikülin ve proteazom MHC I yolunun elemanlarıdır.
:::

:::dikkat Sık yapılan hata
"MHC sınıf I tüm hücrelerde bulunur" ifadesi eksiktir: olgun eritrositlerde MHC I yoktur, nöronlarda ve bazı immün ayrıcalıklı dokularda ise çok düşüktür. Ayrıca HLA-B27 her zaman hastalık demek değildir; toplumda taşıyıcıların küçük bir bölümünde ankilozan spondilit gelişir, test tek başına tanı koydurmaz.
:::

**Sınav ipucu:** "TAP" kelimesini görünce MHC I ve CD8, "CLIP ya da HLA-DM" görünce MHC II ve CD4 deyin. Ekzojen antijenin CD8'e sunulduğu bir senaryo varsa cevap çapraz sunumdur.

## 7. T Hücre Aktivasyonu, Alt Gruplar ve Sitokinler

### İki sinyal kuralı

- **Sinyal 1:** TCR'nin MHC-peptit kompleksini tanıması; CD4 ya da CD8 koreseptörü ve CD3 kompleksi sinyali içeri iletir (ZAP-70, Lck).
- **Sinyal 2:** CD28'in APC'deki B7-1 (CD80) ya da B7-2 (CD86) ile bağlanması. Bu sinyal olmazsa T hücresi **anerjik** kalır.
- **Sinyal 3:** Ortamdaki sitokinler alt grup farklılaşmasını belirler.

Aktive T hücresi IL-2 ve yüksek afiniteli IL-2 reseptörünü (CD25) yaparak otokrin çoğalır. Aktivasyondan sonra ortaya çıkan **CTLA-4** B7'ye CD28'den daha yüksek afiniteyle bağlanır ve yanıtı frenler; **PD-1** ise özellikle periferik dokulardaki efektör yanıtı sınırlar. Kanser immünoterapisinde ipilimumab (anti-CTLA-4), nivolumab ve pembrolizumab (anti-PD-1) bu frenleri kaldırır; abatasept (CTLA-4-Ig) ise B7'yi tutarak kostimülasyonu keser ve romatoid artritte kullanılır.

**CD40L (CD154)** aktive CD4+ T hücresinde ortaya çıkar; B hücresindeki CD40'a bağlanarak sınıf değişimi ve germinal merkez oluşumunu, makrofajdaki CD40'a bağlanarak makrofaj aktivasyonunu sağlar.

### Süperantijenler

S. aureus enterotoksinleri ve TSST-1, S. pyogenes pirojenik ekzotoksinleri işlenmeden MHC II'nin dış yüzüne ve TCR Vβ bölgesine bağlanır; T hücrelerinin olağan antijen yanıtındakinden çok daha geniş bir bölümünü uyarır. Sonuç IL-2, IFN-γ ve TNF fırtınası, ateş, hipotansiyon ve çoklu organ yetmezliğidir (toksik şok sendromu).

### T yardımcı alt grupları

| Alt grup | Farklılaştıran sitokin | Ana transkripsiyon faktörü | Ürettiği sitokinler | Hedef ve klinik |
|---|---|---|---|---|
| Th1 | IL-12, IFN-γ | T-bet | IFN-γ, IL-2 | Hücre içi mikroplar; granülom, tip IV aşırı duyarlılık |
| Th2 | IL-4 | GATA-3 | IL-4, IL-5, IL-13 | Helmintler, IgE, eozinofil; alerji |
| Th17 | TGF-β + IL-6 (IL-23 sürdürür) | RORγt | IL-17, IL-22 | Ekstraselüler bakteri, Candida; otoimmün inflamasyon |
| Treg | TGF-β + IL-2 | FOXP3 | TGF-β, IL-10 | Periferik tolerans; kusuru IPEX |
| Tfh | IL-6, IL-21 | Bcl-6 | IL-21 | Germinal merkezde B hücre yardımı |

Th1 ve Th2 birbirini baskılar: IFN-γ Th2'yi, IL-4 ve IL-10 Th1'i frenler. Leprada tüberküloid form güçlü Th1 yanıtını, lepromatöz form zayıf Th1 ve baskın Th2 yanıtını yansıtır.

### Sık sorulan diğer sitokinler

- **IL-2:** T hücre çoğalması, Treg sağkalımı
- **IL-7:** Kemik iliği ve timusta lenfosit gelişimi
- **IL-10, TGF-β:** Baskılayıcı; TGF-β ayrıca IgA sınıf değişimi ve fibrozis
- **IL-8 (CXCL8):** Nötrofil kemotaksisi
- **IL-12:** Th1 farklılaşması, NK aktivasyonu
- **IFN-γ:** Makrofaj aktivasyonu, MHC I ve II artışı, opsonizan IgG alt sınıflarına (insanda başlıca IgG1, IgG3) sınıf değişimi
- **TNF-α:** Endotel aktivasyonu, kaşeksi, septik şok; granülom bütünlüğü (anti-TNF tedavi latent tüberkülozu alevlendirir)

Ortak γ zinciri (IL-2Rγ) IL-2, 4, 7, 9, 15 ve 21 reseptörlerinde ortaktır; kusuru X'e bağlı SCID'e yol açar.

:::ornek Örnek 8 — Vaka (farmakolojiyle bağlantılı)
Metastatik melanom nedeniyle immün kontrol noktası inhibitörü başlanan 58 yaşındaki bir hastada tedavinin ikinci ayında ishal ve kolit, ardından yorgunluk ve hipotiroidi gelişiyor. Bu yan etkilerin en olası mekanizması hangisidir?
A) İlacın bağırsak epitel hücrelerine doğrudan toksik etkisi
B) Periferik toleransı sağlayan inhibitör sinyallerin kaldırılmasıyla otoreaktif T hücrelerinin etkinleşmesi
C) Kompleman sisteminin alternatif yolunun denetimsiz etkinleşmesi
D) IgE aracılı mast hücresi degranülasyonu
E) Nötrofillerin NADPH oksidaz kusuru
---
**Doğru cevap: B.** CTLA-4 ve PD-1 periferik toleransın temel frenleridir; ipilimumab, nivolumab ya da pembrolizumab bu frenleri kaldırdığında tümöre karşı yanıtla birlikte kolit, tiroidit, hipofizit, hepatit ve pnömonit gibi immün ilişkili yan etkiler ortaya çıkar. Doğrudan epitel toksisitesi, kompleman, IgE ya da fagosit kusuru bu tabloyu açıklamaz.
:::

:::ornek Örnek 9 — Eşleştirme
Aşağıdaki sitokin-işlev eşleştirmelerinden hangisi yanlıştır?
A) IL-4 – IgE sınıf değişimi
B) IL-5 – Eozinofil yapımı ve aktivasyonu
C) IFN-γ – Makrofaj aktivasyonu
D) IL-10 – Th1 farklılaşmasının güçlü uyarılması
E) IL-17 – Nötrofil toplanması
---
**Doğru cevap: D.** IL-10 makrofaj ve dendritik hücrelerde IL-12 yapımını ve kostimülatör molekül ifadesini azaltarak Th1 yanıtını baskılayan anti-inflamatuvar sitokindir; Th1 farklılaşmasını IL-12 ve IFN-γ uyarır. Diğer eşleştirmeler doğrudur: IL-4 IgE, IL-5 eozinofil, IFN-γ makrofaj, IL-17 nötrofil ile ilişkilidir.
:::

**Sınav ipucu:** Alt grup sorularında patojeni sınıflayın: hücre içi bakteri ve mantar granülomu Th1, helmint ve alerji Th2, Candida ve ekstraselüler bakteri Th17. "İkinci sinyal" sorusunda cevap neredeyse her zaman CD28–B7'dir; CTLA-4 ve PD-1 frendir.

## 8. B Hücre Aktivasyonu ve Antikorlar

### T bağımlı ve T bağımsız yanıt

Protein antijenler B hücresince içeri alınıp MHC II ile Tfh hücresine sunulur; CD40–CD40L etkileşimi ve IL-21, IL-4 gibi sitokinlerle germinal merkez oluşur. Burada **AID** enzimi sayesinde **sınıf değişimi** ve **somatik hipermutasyon** gerçekleşir, folliküler dendritik hücrelerin sergilediği antijene en sıkı bağlananlar seçilir (**afinite olgunlaşması**), uzun ömürlü plazma hücreleri ve bellek B hücreleri oluşur.

Polisakkarit, lipid ve nükleik asit gibi antijenler MHC ile sunulamaz; tekrarlayan epitopları BCR'leri çapraz bağlayarak **T bağımsız** yanıt oluşturur. Bu yanıtta IgM baskındır, bellek zayıftır ve iki yaş altında yanıt yetersizdir. Polisakkaridin bir taşıyıcı proteine bağlandığı **konjuge aşılar** yanıtı T bağımlı hâle getirir.

Sınıf değişimini yönlendiren sitokinler: IL-4 ve IL-13 → IgE, TGF-β (ve IL-5) → IgA, IFN-γ → opsonizan IgG alt sınıfları.

### Antikor yapısı

Her antikor monomeri iki özdeş ağır ve iki özdeş hafif (κ ya da λ) zincirden oluşur. Değişken bölgelerdeki **hiperdeğişken bölgeler (CDR)** antijen bağlama yerini oluşturur ve molekülün **idiyotipini** belirler; ağır zincir sabit bölgesi **izotipi** (sınıfı), aynı tür içindeki küçük alel farkları **allotipi** tanımlar. Papain iki Fab ve bir Fc, pepsin bir F(ab')2 oluşturur.

| Sınıf | Yapı | Öne çıkan özellik |
|---|---|---|
| IgG | Monomer; 4 alt sınıf | Serumda en bol; plasentayı geçer (FcRn); opsonin; sekonder yanıtın ana antikoru; IgG3 > IgG1 kompleman, IgG4 aktive etmez |
| IgM | Pentamer (J zinciri) | Primer yanıtta ilk; kompleman aktivasyonunda en güçlü; izohemaglütininler; naif B yüzeyinde monomer |
| IgA | Serumda monomer, salgıda dimer (J zinciri + sekretuvar komponent) | Mukozal savunma, anne sütü; kompleman klasik yolunu etkinleştirmez |
| IgE | Monomer | Mast hücresi ve bazofilde FcεRI; tip I aşırı duyarlılık, helmint savunması; serumda en az |
| IgD | Monomer | Naif B yüzeyinde IgM ile birlikte; serumdaki işlevi sınırlı bilinir |

### Primer ve sekonder yanıt

Primer yanıtta gecikme süresi uzundur, önce IgM yükselir, düzey görece düşüktür. Sekonder yanıtta bellek hücreleri sayesinde gecikme kısalır, düzey çok daha yüksektir, IgG baskındır ve afinite yüksektir. Bu nedenle serolojide **özgül IgM** yeni (akut) enfeksiyonu, **IgG serokonversiyonu ya da dört kat titre artışı** yakın zamanda geçirilmiş enfeksiyonu gösterir; yenidoğanda özgül IgM ya da IgA (plasentayı geçmedikleri için) bebeğin kendi yanıtıdır.

:::ornek Örnek 10 — Vaka
On aylık bir erkek bebekte tekrarlayan otitis media, sinüzit ve iki kez pnömoni öyküsü vardır. Tonsiller ve lenf bezleri palpe edilemeyecek kadar küçüktür. Serum IgG, IgA ve IgM belirgin düşük, periferik kanda CD19+ hücre saptanmıyor; T hücre sayıları normaldir. Kusurun etkilediği gelişim basamağı hangisidir?
A) Timus medullasında negatif seleksiyon
B) Pre-B hücresinden immatür B hücresine geçiş
C) Germinal merkezde sınıf değişimi
D) Plazma hücresinden IgA salgılanması
E) NK hücresinin olgunlaşması
---
**Doğru cevap: B.** Altıncı aydan sonra maternal IgG azalınca başlayan sinopulmoner enfeksiyonlar, küçük lenfoid dokular, tüm immünoglobulinlerin düşüklüğü ve periferde B hücresi yokluğu X'e bağlı agamaglobulinemiyi (BTK kusuru) düşündürür; pre-BCR sinyali iletilemediği için gelişim pre-B evresinde durur. Sınıf değişimi kusurunda (C) B hücreleri vardır ve IgM normal-yüksektir. Negatif seleksiyon T hücresine, NK olgunlaşması doğal bağışıklığa aittir.
:::

:::ornek Örnek 11 — Seroloji ve antikor sınıfları
Yirmi altı yaşındaki gebe bir kadında rutin taramada kızamıkçık IgM negatif, IgG pozitif ve yüksek aviditeli bulunuyor. Bu sonucun en doğru yorumu hangisidir?
A) Akut kızamıkçık enfeksiyonu; fetüs yüksek risk altındadır
B) Geçmişte enfeksiyon ya da aşılanmayla oluşmuş bağışıklık
C) Seronegatif ve duyarlı birey; aşı hemen yapılmalıdır
D) IgG plasentayı geçmediği için fetüs korunmasızdır
E) Yüksek avidite son iki hafta içindeki primer enfeksiyonu gösterir
---
**Doğru cevap: B.** IgM negatifliği ve yüksek aviditeli IgG, afinite olgunlaşmasının tamamlandığı eski bir bağışıklığı gösterir; primer enfeksiyondan sonraki ilk haftalarda avidite düşüktür (E yanlış). Kişi duyarlı değildir (C) ve kızamıkçık aşısı canlı olduğu için gebelikte zaten yapılmaz. IgG plasentayı geçer ve fetüsü korur (D). Akut enfeksiyonu (A) destekleyen bir bulgu yoktur.
:::

:::dikkat Sık yapılan hata
"IgM en büyük antikor olduğu için en uzun süre kalır" ya da "IgA kompleman aktivasyonunda güçlüdür" gibi ifadeler sık çeldiricidir. IgM'nin yarı ömrü kısadır ve primer yanıtın erken belirtecidir; IgA klasik yolu etkinleştirmez, mukozada kompleman bağımsız nötralizasyon yapar. Plasentayı geçen tek antikor IgG'dir; anne sütüyle aktarılan ise sekretuvar IgA'dır.
:::

**Sınav ipucu:** Antikor sorularında "plasenta → IgG", "ilk yanıt ve kompleman → IgM", "mukoza ve süt → IgA", "mast hücresi ve parazit → IgE", "naif B yüzeyi → IgM+IgD" eşlemelerini hızla yapın; seroloji vakasında aviditeyi afinite olgunlaşmasının zamanla arttığını hatırlayarak yorumlayın.

## 9. Özet Tablo

| Konu | Anahtar bilgi |
|---|---|
| TLR | TLR4 LPS, TLR5 flagellin, TLR3 dsRNA (TRIF), TLR9 CpG; nükleik asit TLR'leri endozomda |
| NLR | NOD2 Crohn; NLRP3 inflamazom, kaspaz-1, IL-1β, gut |
| Kompleman yolları | Klasik C1q-IgM/IgG; lektin MBL; alternatif C3bBb; C5a kemotaktik |
| Kompleman eksikliği | Erken klasik SLE benzeri; C3 piyojen; C5–C9 Neisseria; C1-INH anjioödem; CD55/59 PNH |
| NK | CD16+CD56+; MHC I kaybı; ADCC |
| Timus | Korteks pozitif, medulla negatif seleksiyon; AIRE APS-1 |
| Kemik iliği | Pre-B μ zinciri + vekil hafif zincir; BTK; olgun naif IgM+IgD |
| MHC I | A-B-C; β2m; proteazom-TAP; CD8 |
| MHC II | DP-DQ-DR; invariant zincir, CLIP, HLA-DM; CD4 |
| Aktivasyon | CD28–B7 ikinci sinyal; CTLA-4, PD-1 fren; süperantijen Vβ |
| Th alt grupları | Th1 IL-12/IFN-γ; Th2 IL-4/5/13; Th17 IL-17; Treg FOXP3 |
| Antikorlar | IgG plasenta; IgM pentamer; sIgA sekretuvar komponent; IgE FcεRI |

**Sınav ipucu:** Bu tabloyu tek sayfalık bir "eşleştirme haritası" olarak kullanın; immünoloji sorularının büyük bölümü bir molekülü işlevine ya da kusurunu hastalığına bağlamayı ister.

## 10. Akılda Kalsın

:::akilda Akılda kalsın
- **"4-LPS, 5-flagellin, 9-CpG":** Yüzeydekiler bakterinin dış yapısını, endozomdakiler nükleik asitleri tanır; TLR3 tek başına TRIF kullanır.
- **"C5 sonrası = Neisseria":** Terminal kompleman eksikliğinde meningokok; erken klasik yol eksikliğinde lupus.
- **"Kaşıntısız ödem + düşük C4":** C1 inhibitör eksikliği; antihistaminik işe yaramaz.
- **"Korteks pozitif, medulla negatif":** Seleksiyonun yeri; AIRE medulladadır.
- **"8 × 1 = 8, 4 × 2 = 8":** CD8 MHC I ile, CD4 MHC II ile çalışır.
- **"TAP I'e, CLIP II'ye":** Antijen işleme yolları.
- **"CD28 açar, CTLA-4 ve PD-1 kapatır."**
- **"12 → 1, 4 → 2, 17 → Candida":** IL-12 Th1, IL-4 Th2, IL-17 mukokutanöz savunma.
- **"G geçer, M ilk gelir, A salgıda, E alerjide, D naif B'de."**
:::

**Sınav ipucu:** Ezber cümlelerini soruyu çözmek için değil, şıkları hızla elemek için kullanın; son kararı her zaman mekanizmaya dayanarak verin.

## 11. Sınava Hazırlık: Soru Tipleri ve Stratejiler

1. **Molekül-işlev eşleştirmesi:** "TLR4'ün ligandı", "HLA-DM'nin görevi", "C5a'nın etkisi". Strateji: her molekülü bir fiile bağlayın (tanır, yükler, çağırır, keser).
2. **Kusur-hastalık vakası:** Yaş, cinsiyet (X'e bağlı mı), enfeksiyon türü (piyojen, Neisseria, virüs, mikobakteri, kandida) ve laboratuvar (CH50, CD19, immünoglobulinler) verilir. Strateji: önce patojen türünden kusurlu kolu bulun, sonra laboratuvarla tek gene inin.
3. **"Hangisi beklenmez/yanlıştır" kökleri:** Herediter anjioödemde antihistaminik yanıtı, MHC I'in eritrositte olması, IgA'nın kompleman aktive etmesi gibi tuzaklar içerir. Strateji: her şıkkı ayrı ayrı doğru-yanlış diye işaretleyin.
4. **Öncüllü sorular:** TLR yerleşimi, seleksiyon yerleri, akut faz reaktanları. Strateji: kesin yanlış öncülü bulup onu içeren şıkları hemen eleyin.
5. **Farmakoloji bağlantısı:** Abatasept, ipilimumab, anti-PD-1, anti-TNF, anti-IL-5, IL-1 blokajı. Strateji: ilacın hedef molekülünü bağışıklık basamağına yerleştirin; "freni kaldırırsa otoimmünite, gazı keserse immünsüpresyon" mantığı çoğu soruyu çözer.
6. **Seroloji yorumu:** IgM-IgG-avidite ve yenidoğanda maternal antikor. Strateji: plasentayı yalnız IgG geçer, avidite zamanla artar.

**Sınav ipucu:** İmmünoloji soruları kısa görünse de çeldiricileri birbirine çok yakın moleküllerden seçilir (CTLA-4 ile CD28, TAP ile HLA-DM, C4b2a ile C3bBb); soruyu okuduktan sonra şıklara bakmadan cevabı zihninizde söylemek bu tuzakları azaltır.

:::dayanak Kaynak ve dayanak
Bu anlatım TUS Temel Tıp Bilimleri mikrobiyoloji-immünoloji kapsamı esas alınarak; Abbas, Lichtman ve Pillai'nin Temel İmmünoloji kitabı, Janeway's Immunobiology, Murray Tıbbi Mikrobiyoloji ve Jawetz Tıbbi Mikrobiyoloji'deki genel kabul görmüş bilgilerle özgün olarak hazırlanmıştır. İlaç bağlantıları Katzung Temel ve Klinik Farmakoloji, hastalık bağlantıları Robbins Temel Patoloji ile uyumludur. Kompleman konvertazlarının adlandırılması (C4b2a ya da C4b2b) kaynaklar arasında farklılık gösterir; HLA-hastalık ilişkileri risk artışını anlatır, tanı koydurmaz. Örnek vakalar kurgusaldır ve gerçek hasta bilgisi içermez.
:::
