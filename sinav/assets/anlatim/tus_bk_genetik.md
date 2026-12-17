:::bilgi Bu konuda neler öğreneceksiniz?
- Nükleik asitlerle çalışan temel yöntemler: restriksiyon enzimleri, Southern-Northern-Western blot, FISH
- PCR, ters transkripsiyon PCR ve gerçek zamanlı (kantitatif) PCR; döngü hesabı ve Ct yorumu
- Sanger dizileme, yeni nesil dizileme, ekzom dizileme ve kromozomal mikroarrayin güçlü ve zayıf yanları
- CRISPR-Cas9 ile gen düzenlemenin mantığı ve klinik uygulaması
- Otozomal dominant, otozomal resesif, X'e bağlı ve mitokondriyal kalıtım; risk hesapları ve Hardy-Weinberg
- Genomik imprinting, uniparental dizomi, mozaisizm ve trinükleotid tekrar hastalıkları
- Sayısal ve yapısal kromozom anomalileri, sitogenetik adlandırma ve tekrarlama riski
:::

TUS'ta ayrı bir tıbbi biyoloji ya da genetik testi yoktur; bu konudaki sorular Temel Tıp Bilimleri testinde biyokimya içinde, Klinik Tıp Bilimleri testinde ise çoğunlukla pediatri içinde gelir. Biyokimya soruları yöntemin ilkesini ("hangi molekül saptanır, hangi değişiklik görünmez"), pediatri soruları ise vaka üzerinden sendromu ve kalıtım biçimini sorar. Bu anlatım her iki bakışı birleştirir.

## 1. Restriksiyon enzimleri, blot yöntemleri ve FISH

**Restriksiyon endonükleazları** bakterilerden elde edilen, DNA'yı belirli (çoğunlukla 4–8 baz çiftlik ve palindromik) dizilerden kesen enzimlerdir. Palindromik dizi, iki zincir 5'→3' yönünde okunduğunda aynı olan dizidir (ör. GAATTC). Bir nokta mutasyonu kesim bölgesini ortadan kaldırır ya da yeni bir bölge yaratırsa fragman boyları değişir; bu farka **restriksiyon fragman uzunluk polimorfizmi (RFLP)** denir. Orak hücre mutasyonu, bir restriksiyon bölgesini bozduğu için klasik RFLP örneğidir.

**Blot yöntemlerinin ortak mantığı:** molekül elektroforezle büyüklüğüne göre ayrılır, naylon ya da nitroselüloz zara aktarılır ve özgül bir "tanıyıcı" ile gösterilir.

| Yöntem | Saptanan molekül | Tanıyıcı |
|---|---|---|
| Southern blot | DNA | İşaretli DNA probu |
| Northern blot | RNA (mRNA) | İşaretli DNA/RNA probu |
| Western blot | Protein | Primer antikor + işaretli ikincil antikor |
| Southwestern blot | DNA bağlayan protein | İşaretli oligonükleotit |

Akılda tutmak için "SNoW DRoP" kısaltması kullanılır: **S**outhern–**D**NA, **No**rthern–**R**NA, **W**estern–**P**rotein. Southern blot günümüzde yerini büyük ölçüde PCR'ye bırakmıştır; ancak PCR'nin zorlandığı çok uzun tekrar genişlemelerinde (frajil X tam mutasyonu) ve metilasyon durumunun birlikte gösterilmesi gerektiğinde hâlâ klasik yöntemdir. Western blot, bir proteinin hem varlığını hem molekül ağırlığını gösterir; ELISA ise miktar ölçer ama büyüklük bilgisi vermez.

**FISH (floresan in situ hibridizasyon):** Floresan işaretli DNA probu metafaz kromozomlarına ya da interfaz çekirdeğine bağlanır. Avantajı, bölünen hücreye gerek duymadan (interfaz FISH) hızlı sonuç vermesi ve standart karyotipin göremeyeceği küçük delesyonları (22q11.2, 7q11.23) göstermesidir. Yalnızca prob seçilen bölgeyi inceler; yani "bakılan yeri" gösterir, genom taraması yapmaz.

:::ornek Örnek 1 — yöntem seçimi
Bir araştırmacı, karaciğer dokusunda belirli bir enzim proteininin bulunup bulunmadığını ve molekül ağırlığının beklenen değerde olup olmadığını aynı deneyde göstermek istiyor. En uygun yöntem hangisidir?
A) Southern blot
B) Northern blot
C) Western blot
D) Sanger dizilemesi
E) FISH
---
Doğru cevap **C**. Protein önce SDS-PAGE ile molekül ağırlığına göre ayrılır, zara aktarılır, ardından özgül antikorla gösterilir; bant yeri molekül ağırlığını verir. Southern DNA'yı, Northern RNA'yı saptar; mRNA'nın varlığı proteinin yapıldığını kanıtlamaz. Dizileme nükleotit dizisini, FISH kromozom üzerindeki DNA bölgesini gösterir; ikisi de protein büyüklüğü hakkında bilgi vermez.
:::

**Sınav ipucu:** Soru kökündeki hedef molekülü bulun: DNA ise Southern ya da PCR, RNA ise Northern ya da RT-PCR, protein ise Western ya da ELISA. "Küçük delesyon, karyotip normal" ifadesi FISH ya da mikroarraye götürür.

## 2. PCR, RT-PCR ve gerçek zamanlı PCR

**Polimeraz zincir tepkimesi (PCR)**, iki primer arasında kalan DNA bölgesini milyonlarca kez çoğaltır. Gereken bileşenler: kalıp DNA, hedefin iki ucuna tamamlayıcı iki primer, dört deoksinükleotit (dNTP), Mg²⁺ ve ısıya dayanıklı DNA polimeraz (termofilik bakteriden elde edilen **Taq polimeraz**). Bir döngü üç basamaktan oluşur:

1. **Denatürasyon** (yaklaşık 94–95 °C): Hidrojen bağları kopar, çift zincir ayrılır.
2. **Bağlanma (annealing)** (yaklaşık 50–65 °C, primerin erime sıcaklığına göre): Primerler tamamlayıcı dizilere hibridize olur.
3. **Uzama** (yaklaşık 72 °C): Taq polimeraz primerin 3'-OH ucundan 5'→3' yönünde sentez yapar.

İdeal koşulda her döngüde hedef dizi iki katına çıkar: **kopya sayısı = başlangıç kopya × 2ⁿ**. 30 döngü teorik olarak yaklaşık bir milyar katlık çoğalma demektir; gerçekte verim %100'ün altındadır ve reaktifler tükendikçe tepkime plato evresine girer.

**RT-PCR (ters transkripsiyon PCR):** RNA doğrudan çoğaltılamaz; önce **ters transkriptaz** ile tamamlayıcı DNA (cDNA) yapılır. RNA virüslerinin (HIV, HCV, SARS-CoV-2) saptanması ve gen ifadesinin (mRNA düzeyinin) ölçülmesi bu yolla yapılır. "RT" kısaltmasının bazen "real-time" için de kullanıldığını unutmayın; soru kökünü dikkatle okuyun.

**Gerçek zamanlı (kantitatif) PCR:** Çoğalma her döngüde floresan sinyalle izlenir. Sinyalin eşik değeri geçtiği döngüye **Ct (eşik döngü)** denir. Başlangıçta çok hedef varsa eşik erken aşılır: **Ct ile başlangıç miktarı ters orantılıdır.** Verim tam kabul edilirse her bir döngü farkı yaklaşık iki kat farka karşılık gelir. Viral yük izlemi, BCR-ABL1 transkript düzeyinin izlenmesi ve gen ifadesi çalışmaları bu yöntemle yapılır.

:::ornek Örnek 2 — hesaplama
Bir örnekte hedef diziden 5 kopya bulunmaktadır. Her döngüde verimin %100 olduğu kabul edilirse 12 döngü sonunda teorik kopya sayısı kaçtır?
A) 60
B) 4096
C) 8192
D) 20480
E) 40960
---
Doğru cevap **D**. Kopya sayısı = başlangıç × 2ⁿ = 5 × 2¹² = 5 × 4096 = 20480. 60, doğrusal artış varsayımıyla (5 × 12) bulunur; PCR üssel çoğaltır. 4096 başlangıç kopyasını hesaba katmamak, 40960 ise bir döngü fazla saymak (5 × 2¹³) hatasıdır.
:::

:::dikkat Sık yapılan hata
Ct değeri yüksek olan örnek "daha çok virüs içerir" sanılır. Tersine, Ct yüksekse eşik geç aşılmıştır; başlangıçtaki hedef miktarı azdır. Aynı protokolde Ct'de 3,3 döngülük fark yaklaşık 10 katlık (2³'³ ≈ 10) miktar farkına karşılık gelir.
:::

**Sınav ipucu:** PCR sorularında üç tuzak vardır: basamakların sıcaklık sırası (yüksek → düşük → orta), RNA'nın önce cDNA'ya çevrilmesi gerektiği ve Ct'nin miktarla ters ilişkisi. Hesap sorularında 2ⁿ'yi başlangıç kopya sayısıyla çarpmayı unutmayın.

## 3. Dizileme, ekzom-genom analizi, karyotip ve mikroarray

**Sanger (zincir sonlandırma) dizilemesi:** Normal dNTP'lerin yanında az miktarda floresan işaretli **dideoksinükleotit (ddNTP)** kullanılır. ddNTP'de şekerin 3' karbonunda hidroksil grubu olmadığından zincire katıldığı yerde sentez durur. Farklı uzunlukta parçalar kapiller elektroforezle ayrılır ve dizi okunur. Tek gen ya da bilinen bir varyantın doğrulanması için hâlâ altın standarttır.

**Yeni nesil dizileme (NGS):** Milyonlarca kısa DNA parçası paralel olarak okunur. Uygulamaları: gen panelleri, **tüm ekzom dizilemesi** (genomun yaklaşık %1–2'sini oluşturan protein kodlayan bölgeler) ve tüm genom dizilemesi. Kısa okumalar nedeniyle şunları kaçırabilir ya da güç saptar: **trinükleotid tekrar genişlemeleri** (frajil X, Huntington, miyotonik distrofi), dengeli translokasyon ve inversiyonlar, psödogeni olan bölgeler, derin intronik varyantlar, düşük düzeyli mozaisizm.

**Karyotip (G-bantlama):** Metafazdaki kromozomlar bantlanarak sayılır ve incelenir. Sayısal anomalileri ve genellikle 5–10 Mb'den büyük yapısal değişiklikleri gösterir. **Dengeli translokasyon ve inversiyonları gösteren klasik yöntemdir**; tekrarlayan düşük öyküsünde ebeveyn karyotipi bu yüzden istenir.

**Kromozomal mikroarray (array-CGH, SNP array):** Hasta DNA'sı referans DNA ile karşılaştırılarak genom boyunca **kopya sayısı değişiklikleri** (mikrodelesyon, mikroduplikasyon, trizomi) yüksek çözünürlükle saptanır. Açıklanamayan gelişme geriliği, otizm spektrum bozukluğu ve çoklu konjenital anomalide ilk basamak test olarak önerilir. **Göremediği değişiklikler:** dengeli translokasyon ve inversiyon (kopya sayısı değişmez), nokta mutasyonları, tekrar genişlemeleri. SNP array ek olarak heterozigotluk kaybını gösterir; bu sayede **uniparental izodizomi** ve akrabalık izlerini yakalayabilir.

| Yöntem | İyi saptar | Kaçırır |
|---|---|---|
| Karyotip | Sayısal anomali, dengeli translokasyon | Mikrodelesyon, nokta mutasyonu |
| FISH | Hedeflenen delesyon/füzyon | Prob dışı bölgeler |
| Mikroarray | Mikrodelesyon/duplikasyon | Dengeli yeniden düzenlenme, tekrar |
| Ekzom dizileme | Nokta mutasyonu, küçük indel | Tekrar genişlemesi, yapısal değişiklik |

:::ornek Örnek 3 — yöntem seçimi
Üç kez ilk trimester düşüğü olan ve başka bir neden saptanmayan bir çiftte, ebeveynlerden birinde dengeli bir kromozom yeniden düzenlenmesi aranacaktır. En uygun ilk test hangisidir?
A) Ebeveynlerde periferik kan karyotipi
B) Ebeveynlerde kromozomal mikroarray
C) Ebeveynlerde tüm ekzom dizilemesi
D) Ebeveynlerde mitokondriyal DNA analizi
E) Ebeveynlerde Western blot
---
Doğru cevap **A**. Dengeli translokasyon ya da inversiyon taşıyıcısı fenotipik olarak normaldir, ama dengesiz gametler düşüğe yol açar. Bu değişikliklerde genetik materyal kaybı ya da kazancı olmadığından mikroarray ve ekzom dizilemesi göremez; karyotip ise kromozomların düzenini doğrudan gösterir. Mitokondriyal DNA ve protein analizi bu soruyla ilgisizdir.
:::

**Sınav ipucu:** "Hangi yöntem saptayamaz?" sorularında kopya sayısını düşünün: kopya değişmiyorsa mikroarray kördür; tekrar dizisi çok uzunsa kısa okumalı dizileme kördür; bölge çok küçükse karyotip kördür.

## 4. CRISPR-Cas9 ve gen tedavisinin ilkeleri

**CRISPR-Cas9**, bakterilerin virüslere karşı kullandığı edinsel bağışıklık sisteminden uyarlanmış bir gen düzenleme aracıdır. Bileşenleri:
- **Kılavuz RNA (gRNA):** Yaklaşık 20 nükleotitlik dizisiyle hedef DNA'ya baz eşleşmesi yapar.
- **Cas9 nükleazı:** gRNA'nın yönlendirdiği yerde, kısa bir **PAM** dizisinin (yaygın kullanılan Cas9 için NGG) hemen yanında **çift zincir kırığı** oluşturur.

Kırık iki yolla onarılır:
1. **Homolog olmayan uç birleştirme (NHEJ):** Hızlı ama hataya yatkındır; küçük insersiyon-delesyonlar (indel) çerçeve kaymasıyla geni işlevsiz bırakır (gen "knock-out").
2. **Homolog yönelimli onarım (HDR):** Dışarıdan bir kalıp DNA verilirse hücre bu kalıbı kullanarak hassas düzeltme ya da ekleme yapar; daha çok bölünen hücrelerde etkindir.

**Klinik uygulama:** Orak hücre hastalığı ve transfüzyon bağımlı β-talasemide onay alan ex vivo tedavide hastanın hematopoetik kök hücreleri alınır, CRISPR-Cas9 ile **BCL11A'nın eritroid güçlendiricisi** bozulur ve hücreler miyeloablatif hazırlıktan sonra geri verilir. BCL11A, γ-globin genlerini baskıladığından bu baskı kalkınca **HbF** artar. Bu tedavi mutant β-globin genini düzeltmez; HbF'yi artırarak hastalığı hafifletir. Hidroksiürenin HbF'yi artırma mantığıyla akrabadır.

Gen tedavisinde başka yaklaşımlar da vardır: viral vektörlerle (AAV, lentivirüs) işlevli gen kopyası eklenmesi (ör. spinal müsküler atrofide SMN1), antisens oligonükleotitlerle ekleme (splicing) düzenlenmesi (ör. SMN2'de ekzon 7'nin dahil edilmesi; Duchenne'de ekzon atlatma), RNA interferansı ile gen susturma.

:::ornek Örnek 4 — mekanizma
Bir laboratuvar, hücre kültüründe belirli bir geni işlevsiz bırakmak için CRISPR-Cas9 uyguluyor ve dışarıdan onarım kalıbı vermiyor. Gen işlevinin kaybolmasının en olası nedeni hangisidir?
A) Cas9'un hedef mRNA'yı yıkması
B) Çift zincir kırığının NHEJ ile onarılırken çerçeve kayması yapan insersiyon-delesyonlar oluşması
C) Kılavuz RNA'nın ribozoma bağlanıp translasyonu durdurması
D) Promotor bölgesinin kalıcı olarak hipermetillenmesi
E) Homolog yönelimli onarımla gene durdurma kodonu eklenmesi
---
Doğru cevap **B**. Kalıp verilmediğinde kırık esas olarak NHEJ ile birleştirilir; bu yol sıklıkla birkaç bazlık ekleme ya da kayıp bırakır ve okuma çerçevesini bozarak geni susturur. Cas9 DNA'yı keser, mRNA'yı yıkmaz (RNA interferansı ayrı bir yöntemdir). HDR için kalıp gerekir. Kılavuz RNA translasyonu engellemez; metilasyon CRISPR-Cas9'un olağan sonucu değildir.
:::

**Sınav ipucu:** CRISPR sorularında "kılavuz RNA yönlendirir, Cas9 keser, PAM gerekir, NHEJ bozar, HDR düzeltir" zincirini sırayla kurun. Orak hücre tedavisi sorulursa cevap "mutasyonun düzeltilmesi" değil "HbF artışı"dır.

## 5. Mendel kalıtımı, temel kavramlar ve risk hesapları

**Otozomal dominant (OD):** Her kuşakta hasta (dikey geçiş), kadın ve erkek eşit etkilenir, babadan oğula geçiş görülür, heterozigot ebeveynin her çocuğu için risk %50'dir. Çoğu yapısal protein, reseptör ya da tümör baskılayıcı gen hastalığıdır (familyal hiperkolesterolemi, Marfan, NF1, Huntington, ADPKD, akondroplazi). Yeni mutasyon oranı yüksek olabilir (akondroplazide olguların çoğu sağlıklı ebeveynden yeni mutasyondur; ileri baba yaşı riski artırır).

**Otozomal resesif (OR):** Hastalar genellikle bir kardeşlikte toplanır (yatay dağılım), ebeveynler sağlıklı taşıyıcıdır, akraba evliliği riski artırır. Her gebelikte %25 hasta, %50 taşıyıcı, %25 normal. Enzim eksikliklerinin çoğu (fenilketonüri, galaktozemi, lizozomal depo hastalıkları) ve kistik fibroz bu gruptadır.

**X'e bağlı resesif (XR):** Çoğunlukla erkekler etkilenir; babadan oğula geçiş olmaz; hasta babanın tüm kızları taşıyıcıdır; taşıyıcı annenin oğullarının yarısı hasta, kızlarının yarısı taşıyıcıdır. Hemofili A ve B, Duchenne-Becker, G6PD eksikliği, Fabry, Hunter, Lesch-Nyhan, kronik granülomatöz hastalığın klasik formu, Bruton agamaglobulinemisi örneklerdir. Taşıyıcı kadınlarda **yanlı (çarpık) X inaktivasyonu** hafif ya da belirgin bulgu yapabilir.

**X'e bağlı dominant (XD):** Hasta babanın bütün kızları hasta, hiçbir oğlu hasta değildir; hasta annenin çocuklarının yarısı hastadır. Örnekler: X'e bağlı hipofosfatemik raşitizm (PHEX), inkontinensiya pigmenti ve Rett sendromu (erkekte genellikle ölümcül), Alport sendromunun X'e bağlı formu.

**Temel kavramlar:**
- **Penetrans:** Varyant taşıyanların yüzde kaçında bulgu olduğu. Eksik penetransta taşıyıcı hiç bulgu göstermeyebilir (ör. BRCA1, RB1 taşıyıcılarının bir kısmı).
- **Değişken ekspresivite:** Bulgu olan bireyler arasında ağırlık farkı (NF1, Marfan).
- **Pleiotropi:** Tek gen kusurunun çok sistemi etkilemesi (Marfan'da göz, iskelet, aort; fenilketonüride beyin ve pigment).
- **Lokus heterojenitesi:** Farklı genlerin aynı fenotipi oluşturması (tüberoz sklerozda TSC1/TSC2; osteogenezis imperfektada COL1A1/COL1A2).
- **Alelik heterojenite:** Aynı gende farklı varyantlar (kistik fibrozda yüzlerce CFTR varyantı; β-talasemide çok sayıda HBB varyantı).

**Hardy-Weinberg ilkesi:** Rastgele çiftleşen, büyük, göç ve seçilimin olmadığı bir toplumda p + q = 1 ve p² + 2pq + q² = 1. Otozomal resesif hastalık sıklığı q²'dir; nadir hastalıklarda p ≈ 1 alındığında taşıyıcı sıklığı ≈ 2q olur. X'e bağlı hastalıklarda erkeklerde hastalık sıklığı doğrudan q'ya eşittir.

:::ornek Örnek 5 — risk hesabı
Kistik fibrozlu bir çocuğun sağlıklı erkek kardeşi, aile öyküsü olmayan bir kadınla evleniyor. Toplumda taşıyıcı sıklığı 1/25 kabul edilirse bu çiftin ilk çocuğunun kistik fibrozlu olma olasılığı kaçtır?
A) 1/50
B) 1/100
C) 1/150
D) 1/300
E) 1/625
---
Doğru cevap **C**. Sağlıklı kardeşin taşıyıcı olma olasılığı 2/3, eşin taşıyıcı olma olasılığı 1/25, iki taşıyıcının çocuğunun hasta olma olasılığı 1/4'tür. Çarpım: 2/3 × 1/25 × 1/4 = 2/300 = 1/150. Kardeşin taşıyıcılık olasılığını 1/2 almak 1/200, hiç hesaba katmamak 1/100 sonucunu verir.
:::

:::ornek Örnek 6 — soy ağacı yorumu
Bir soy ağacında hastalığın yalnız erkeklerde görüldüğü, hasta erkeklerin çocuklarında hasta bulunmadığı, ancak hasta erkeklerin kızlarının oğullarında hastalığın yeniden ortaya çıktığı izleniyor. En olası kalıtım biçimi hangisidir?
A) Otozomal dominant
B) Otozomal resesif
C) X'e bağlı resesif
D) X'e bağlı dominant
E) Mitokondriyal
---
Doğru cevap **C**. Hasta erkek X'ini kızlarına verir; kızlar taşıyıcı olur ve oğullarının yarısı hasta olur. Kuşak atlayan, yalnız erkekleri etkileyen ve "dededen toruna" annenin üzerinden geçen tablo X'e bağlı resesiftir. XD'de hasta babanın kızları hasta olurdu; mitokondriyal kalıtımda erkekler hastalığı hiç aktarmazdı; OD'de babadan oğula geçiş görülürdü.
:::

**Sınav ipucu:** Soy ağacı sorularında önce babadan oğula geçiş olup olmadığına bakın: varsa X'e bağlı ve mitokondriyal kalıtım dışlanır. Sonra hasta babaların kızlarına bakın: hepsi hastaysa XD, hepsi taşıyıcı ve sağlıklıysa XR düşünülür.

## 6. Mitokondriyal kalıtım

**Mitokondriyal DNA (mtDNA)** yaklaşık 16,5 kb'lik halkasal bir moleküldür ve 37 gen taşır: oksidatif fosforilasyonun 13 polipeptidi (kompleks I, III, IV ve ATP sentazın bazı alt birimleri), 2 rRNA ve 22 tRNA. Kompleks II'nin tüm alt birimleri çekirdek genlerince kodlanır. mtDNA histonla korunmaz, onarım sistemi sınırlıdır ve reaktif oksijen türlerine yakındır; bu yüzden mutasyon hızı yüksektir.

Kalıtım **yalnız anneden** olur; çünkü zigottaki mitokondrilerin neredeyse tamamı oositten gelir. Hasta annenin tüm çocukları mutant mtDNA alabilir, hasta babanın çocuklarının hiçbiri almaz. Ancak klinik tablo çok değişkendir:
- **Heteroplazmi:** Hücrede normal ve mutant mtDNA birlikte bulunur.
- **Eşik etkisi:** Mutant oranı dokuya özgü eşiği aşınca bulgu çıkar; enerji gereksinimi yüksek dokular (beyin, kas, kalp, retina, iç kulak) önce etkilenir.
- **Replikatif ayrışma:** Hücre bölünmelerinde mutant oranı rastgele değişir; aynı annenin çocukları farklı ağırlıkta hastalanabilir.

Klasik mitokondriyal hastalıklar (MELAS, MERRF, Leber herediter optik nöropatisi, Kearns-Sayre) biyoenerjetik konusunda ayrıntılı işlenmiştir. Burada vurgulanması gereken genetik ilke şudur: **çekirdek genlerince kodlanan mitokondriyal proteinlerin hastalıkları** (ör. piruvat dehidrogenaz eksikliğinin çoğu, kompleks II eksikliği, yağ asidi oksidasyon bozuklukları) Mendel kalıtımı gösterir, anneden geçiş kuralına uymaz.

:::ornek Örnek 7 — öncüllü
Mitokondriyal DNA kalıtımıyla ilgili aşağıdaki ifadelerden hangileri doğrudur?
I. Hasta bir erkeğin çocuklarına mutant mtDNA geçmez.
II. Hasta bir annenin bütün çocukları aynı ağırlıkta hastalanır.
III. Mitokondride görev yapan her proteinin geni mtDNA'dadır.
A) Yalnız I
B) Yalnız II
C) I ve II
D) I ve III
E) II ve III
---
Doğru cevap **A**. Spermin mitokondrileri zigotta elenir; bu nedenle babadan geçiş beklenmez. Heteroplazmi ve replikatif ayrışma yüzünden aynı annenin çocuklarında ağırlık çok farklı olabilir, II yanlıştır. Mitokondriyal proteinlerin büyük çoğunluğu (bin civarı) çekirdek genlerince kodlanır; mtDNA yalnız 13 polipeptit kodlar, III de yanlıştır.
:::

**Sınav ipucu:** "Hasta erkeklerin hiçbir çocuğu etkilenmiyor, hasta kadınların tüm çocukları risk altında, ağırlık çok değişken" ifadesi mitokondriyal kalıtımdır. Kas biyopsisinde düzensiz kırmızı lifler ve laktik asidoz eşlik edebilir.

## 7. Genomik imprinting, uniparental dizomi ve mozaisizm

**Genomik imprinting**, bazı genlerin ebeveyn kökenine göre farklı metillenmesi ve yalnız bir alelin ifade edilmesidir. Bu bölgelerde tek ifade edilen alelin kaybı hastalık yapar; diğer alel sessiz olduğu için yerini tutamaz.

**15q11–q13 bölgesi** iki ayrı sendromun kaynağıdır:

| Özellik | Prader-Willi | Angelman |
|---|---|---|
| Eksik olan | Paternal bölge (SNRPN, snoRNA kümeleri) | Maternal UBE3A |
| Delesyon | Paternal (yaklaşık %65–75) | Maternal (yaklaşık %70) |
| UPD | Maternal UPD 15 | Paternal UPD 15 |
| Diğer | İmprinting merkezi kusuru | UBE3A mutasyonu, imprinting kusuru |
| Klinik | Yenidoğan hipotonisi, sonra hiperfaji, obezite, hipogonadizm, küçük el-ayak | Ağır zihinsel yetersizlik, konuşma yok, ataksi, nöbet, mutlu görünüm |

Prader-Willi için ilk ve en duyarlı test **metilasyon analizidir**; delesyon, UPD ve imprinting kusurunun hepsini gösterir (yaklaşık %99). Angelman'da metilasyon testi UBE3A nokta mutasyonlarını göstermez; normal sonuç Angelman'ı dışlamaz.

**Beckwith-Wiedemann sendromu:** 11p15.5 imprinting bölgesinin bozukluğudur (IGF2 aşırı ifadesi, CDKN1C kaybı, paternal UPD 11 gibi). Makrozomi, makroglossi, omfalosel, hemihipertrofi, kulak memesinde çentikler, hiperinsülinizme bağlı yenidoğan hipoglisemisi; Wilms tümörü ve hepatoblastom riski nedeniyle çocukluk boyunca karın ultrasonografisi ve AFP ile izlenir. Aynı bölgenin karşıt yöndeki bozukluğu **Silver-Russell sendromunu** (intrauterin ve postnatal büyüme geriliği, göreli makrosefali, üçgen yüz, vücut asimetrisi) oluşturur.

**Uniparental dizomi (UPD):** Bir kromozom çiftinin ikisinin de aynı ebeveynden gelmesidir. Genellikle trizomik zigotun bir kromozomu kaybetmesiyle ("trizomi kurtarılması") oluşur.
- **Heterodizomi:** Ebeveynin iki farklı homoloğu gelir (mayoz I hatası).
- **İzodizomi:** Aynı homoloğun iki özdeş kopyası gelir (mayoz II hatası ya da monozomi kurtarılması). İzodizomi, yalnız bir ebeveyni taşıyıcı olan çocukta **otozomal resesif hastalığa** neden olabilir; kistik fibrozda maternal UPD 7 klasik örnektir.

**Mozaisizm:** Aynı bireyde farklı genetik yapıda iki ya da daha fazla hücre dizisi bulunmasıdır. **Somatik mozaisizm** hastalığı hafifletebilir ya da segmental tablo yapabilir (McCune-Albright sendromunda GNAS'ı aktive eden varyant, segmental NF1). **Germ hattı (gonadal) mozaisizmi** ise sağlıklı ebeveynlerin birden fazla çocuğunda "yeni" dominant ya da X'e bağlı varyantın tekrarlamasını açıklar (osteogenezis imperfekta tip II, Duchenne). Bu nedenle yeni mutasyon olgularında bile tekrarlama riski genel toplumdan yüksektir.

:::ornek Örnek 8 — vaka
Annesi 15. kromozomun dengeli bir yeniden düzenlenmesini taşıyan 2 yaşındaki çocukta ağır gelişme geriliği, hiç konuşamama, geniş tabanlı sarsak yürüme, sık gülme atakları ve mikrosefali vardır. Metilasyon analizinde 15q11–q13 bölgesinde yalnız paternal metilasyon paterni saptanıyor. En olası tanı ve mekanizma hangisidir?
A) Prader-Willi sendromu; maternal UPD 15
B) Angelman sendromu; maternal kopyanın kaybı (maternal delesyon ya da paternal UPD)
C) Angelman sendromu; UBE3A nokta mutasyonu
D) Prader-Willi sendromu; paternal delesyon
E) Beckwith-Wiedemann sendromu; paternal UPD 11
---
Doğru cevap **B**. Klinik tablo Angelman sendromudur. Metilasyon analizinde maternal paternin hiç görülmemesi, anneden gelen bölgenin bulunmadığını gösterir; bu da maternal delesyon, paternal UPD ya da imprinting kusuruyla olur. UBE3A nokta mutasyonunda metilasyon paterni normal kalır, C bu yüzden yanlıştır. Prader-Willi'de tersine yalnız maternal patern görülür.
:::

:::dikkat Sık yapılan hata
"Maternal UPD 15" ifadesini Angelman ile eşleştirmek çok sık yapılan hatadır. Kural: hastalığın adı **eksik olan** ebeveyne göre düşünülür. Maternal UPD'de babanın kopyası yoktur, yani tablo Prader-Willi'dir; paternal UPD'de annenin kopyası yoktur, tablo Angelman'dır.
:::

**Sınav ipucu:** İmprinting sorusunda tabloyu iki adımda çözün: önce klinikten sendromu bulun (hiperfaji ve hipogonadizm → Prader-Willi; gülme, ataksi, nöbet → Angelman), sonra "hangi ebeveynin kopyası yok?" diye sorun.

## 8. Trinükleotid tekrar hastalıkları

Bazı genlerde üç nükleotitlik tekrarlar belirli bir sınırı aşınca kararsızlaşır ve kuşaktan kuşağa uzar. Uzayan tekrar hastalığın **daha erken yaşta ve daha ağır** başlamasına neden olur; buna **antisipasyon** denir. Tekrarın gen içindeki yeri hastalık mekanizmasını belirler.

| Hastalık | Tekrar ve yeri | Kalıtım ve özellik |
|---|---|---|
| Huntington | CAG, HTT kodlayan bölge | OD; poliglutamin; babadan geçişte genişleme |
| Spinoserebellar ataksiler (çoğu), spinobulber müsküler atrofi | CAG, kodlayan bölge | OD (SBMA X'e bağlı); poliglutamin |
| Frajil X | CGG, FMR1 5' UTR | X'e bağlı; annede genişleme; hipermetilasyon ve susturma |
| Miyotonik distrofi tip 1 | CTG, DMPK 3' UTR | OD; toksik RNA, ekleme bozukluğu; konjenital form anneden |
| Friedreich ataksisi | GAA, FXN intron 1 | OR; frataksin eksikliği, mitokondriyal demir birikimi |

**Huntington hastalığı:** Kromozom 4'teki HTT genindeki CAG tekrarı uzar; mutant huntingtin özellikle striatumdaki (kaudat ve putamen) GABAerjik nöronları etkiler. Koreya, psikiyatrik bulgular ve demans; MR'de kaudat atrofisi. Tekrar sayısı arttıkça başlangıç yaşı düşer; babadan geçişte genişleme eğilimi daha fazladır ve jüvenil form çoğunlukla babadan geçer.

**Frajil X sendromu:** Kalıtsal zihinsel yetersizliğin en sık tek gen nedenidir. FMR1 genindeki CGG tekrarı **tam mutasyon** düzeyine (>200) ulaşınca promotor hipermetillenir, FMRP yapılamaz. Erkekte zihinsel yetersizlik, otizm benzeri davranış, uzun yüz, büyük kulaklar, ergenlik sonrası makroorşidizm, eklem hipermobilitesi ve mitral kapak prolapsusu görülür. **Premutasyon** (yaklaşık 55–200) taşıyan kadınlarda primer over yetmezliği, erkeklerde ileri yaşta frajil X ilişkili tremor-ataksi sendromu (FXTAS) gelişebilir. Premutasyonun tam mutasyona genişlemesi kadın germ hattında olur.

**Miyotonik distrofi tip 1:** DMPK geninin 3' çevrilmeyen bölgesindeki CTG tekrarı RNA düzeyinde hücre çekirdeğinde birikir, ekleme düzenleyici proteinleri tutar ve çok sayıda genin (klorür kanalı, insülin reseptörü gibi) ekleme paternini bozar. Miyotoni (kavradığı eli bırakamama), distal kas güçsüzlüğü, katarakt, ön saçlı deride dökülme, testis atrofisi, insülin direnci ve kalp ileti bozuklukları görülür. Konjenital ağır form hemen her zaman etkilenmiş anneden geçer.

**Friedreich ataksisi:** Tekrar hastalıkları içindeki klasik otozomal resesif örnektir. Ataksi, arefleksi, derin duyu kaybı, Babinski bulgusu, pes kavus, skolyoz, hipertrofik kardiyomiyopati (en sık ölüm nedeni) ve diyabet görülür.

:::ornek Örnek 9 — vaka
55 yaşında başlayan tremor ve yürüme dengesizliği olan bir erkeğin kızının oğlunda zihinsel yetersizlik, uzun yüz ve makroorşidizm vardır. Dedede bulunması en olası genetik durum hangisidir?
A) FMR1 premutasyonu
B) FMR1 tam mutasyonu
C) HTT geninde CAG genişlemesi
D) DMPK geninde CTG genişlemesi
E) FXN geninde homozigot GAA genişlemesi
---
Doğru cevap **A**. Torunda frajil X sendromu, dedede ileri yaşta tremor-ataksi tablosu FMR1 premutasyonuna bağlı FXTAS'ı düşündürür. Dedenin premutasyonu kızına (zorunlu taşıyıcı) geçmiş, kızının germ hattında tam mutasyona genişlemiştir. Tam mutasyonlu erkek zihinsel yetersizlikle tanınırdı; Huntington ve miyotonik distrofi frajil X'i açıklamaz.
:::

**Sınav ipucu:** Tekrar hastalığı sorusunda dört soruyu sorun: hangi tekrar, genin neresinde, hangi kalıtım, hangi ebeveynden genişleme? CAG–kodlayan bölge–poliglutamin–baba; CGG ve CTG–anne; GAA–resesif.

## 9. Kromozom anomalileri ve sitogenetik

**Sitogenetik adlandırma:** Önce toplam kromozom sayısı, sonra cinsiyet kromozomları, sonra anomali yazılır: 47,XY,+21 (erkek, trizomi 21); 45,X (Turner); 46,XX,del(5)(p15) (5p delesyonu); 45,XY,rob(14;21)(q10;q10) (dengeli Robertson taşıyıcısı); 46,XY,t(9;22)(q34;q11) (Philadelphia). "p" kısa kol, "q" uzun koldur.

**Sayısal anomalilerin mekanizması:** Ayrılmama (nondisjunction) mayoz I ya da mayoz II'de olabilir. Trizomi 21'in yaklaşık %95'i ayrılmamadır ve çoğunlukla anne mayoz I hatasıdır; risk anne yaşıyla artar. Yaklaşık %4'ü Robertson translokasyonu, yaklaşık %1–2'si mozaisizmdir. Translokasyon Down sendromunda ebeveyn karyotipi mutlaka bakılır; çünkü tekrarlama riski taşıyıcılığa göre belirgin değişir.

**Otozomal trizomiler:**
- **Trizomi 21 (Down):** Hipotoni, yassı yüz, yukarı eğik palpebral aralık, epikantus, tek palmar çizgi, sandal aralığı; atriyoventriküler septal defekt, duodenal atrezi, Hirschsprung, hipotiroidi, lösemi (ALL ve yenidoğanda geçici miyeloproliferatif bozukluk, AML-M7) ve erken Alzheimer riski (APP geni 21. kromozomdadır).
- **Trizomi 18 (Edwards):** Kenetlenmiş ellerde üst üste binen parmaklar, sallanan sandalye ayak, belirgin oksiput, mikrognati, VSD; yaşam süresi çok kısıtlı.
- **Trizomi 13 (Patau):** Holoprozensefali, mikroftalmi, yarık dudak-damak, polidaktili, kutis aplazi konjenita.

**Cinsiyet kromozomu anomalileri:**
- **45,X (Turner):** Yenidoğanda el-ayak sırtında lenfödem, boyunda pterjiyum, geniş göğüs, kısa boy (SHOX), çizgi gonad ve primer over yetmezliği, biküspit aort kapağı ve koarktasyon, at nalı böbrek, hipotiroidi. Zekâ genellikle normaldir. Y materyali taşıyan mozaiklerde gonadoblastom riski nedeniyle gonadektomi önerilir.
- **47,XXY (Klinefelter):** Uzun boy, küçük sert testisler, azospermi, jinekomasti; hipergonadotropik hipogonadizm (FSH ve LH yüksek, testosteron düşük). Erkek infertilitesinin sık genetik nedenidir.
- **47,XYY** ve **47,XXX** çoğunlukla hafif bulgularla ya da bulgusuz seyreder.

**Barr cisimciği** sayısı X sayısının bir eksiğidir; bu kural sayısal cinsiyet kromozomu anomalilerinde hızlı bir kontroldür.

**Yapısal anomaliler:**
- **Delesyonlar:** 5p− (kedi miyavlaması), 4p− (Wolf-Hirschhorn), 7q11.23 (Williams; elastin), 22q11.2 (DiGeorge/velokardiyofasiyal; TBX1), 15q11–q13 (imprinting sendromları).
- **Robertson translokasyonu:** Akrosentrik kromozomlar arasında; dengeli taşıyıcı 45 kromozomludur. rob(21;21) taşıyıcısının canlı doğan tüm çocukları Down sendromludur.
- **Resiprokal translokasyon:** İki kromozom arasında parça değişimi; dengeli taşıyıcı sağlıklıdır, tekrarlayan düşük ve dengesiz çocuk riski vardır.
- **İnversiyon ve halka kromozom:** İnversiyonlarda mayoz sırasında döngü oluşumu dengesiz gametlere yol açabilir.

**22q11.2 delesyon sendromu** için "CATCH-22" kısaltması kullanılır: kalp anomalisi (konotrunkal: trunkus arteriyozus, Fallot tetralojisi, kesintili aortik ark tip B), anormal yüz, timus hipoplazisi (T hücre eksikliği), yarık damak, hipokalsemi (paratiroid hipoplazisi). Üçüncü ve dördüncü faringeal kese gelişimi bozulmuştur.

:::ornek Örnek 10 — tekrarlama riski
Translokasyon tipi Down sendromlu bir bebeğin annesinin karyotipi 45,XX,rob(14;21)(q10;q10), babanınki 46,XY bulunuyor. Bu çiftin danışmanlığında aşağıdakilerden hangisi doğrudur?
A) Annenin kromozom sayısı 45 olduğu için kendisinde de Down sendromu bulguları beklenir
B) Bir sonraki gebelikte Down sendromu riski anne yaşına bağlı toplum riskinden belirgin yüksektir
C) Bir sonraki çocukta risk %100'dür
D) Risk yalnız erkek fetüslerde artar
E) Annenin karyotipi tekrarlama riskini etkilemez, yalnız anne yaşı önemlidir
---
Doğru cevap **B**. Anne dengeli taşıyıcıdır; genetik materyal kaybı ya da kazancı olmadığı için sağlıklıdır. Gametlerinden bir kısmı translokasyon kromozomuyla birlikte serbest bir 21 taşır ve trizomi 21'e yol açar; annede canlı doğumlarda gözlenen risk yaklaşık %10–15'tir. %100 risk rob(21;21) taşıyıcılığı içindir. Risk cinsiyetten bağımsızdır.
:::

:::ornek Örnek 11 — vaka
Primer amenore nedeniyle değerlendirilen 16 yaşındaki kızın boyu 142 cm'dir; meme gelişimi yoktur, FSH belirgin yüksektir. Karyotipte 45,X saptanıyor. Bu hastada aşağıdakilerden hangisi beklenmez?
A) At nalı böbrek
B) Biküspit aort kapağı
C) Hipergonadotropik hipogonadizm
D) Belirgin zihinsel yetersizlik
E) Otoimmün tiroidit sıklığında artış
---
Doğru cevap **D**. Turner sendromunda genel zekâ çoğunlukla normaldir; görsel-uzaysal ve matematiksel alanlarda özgül öğrenme güçlükleri görülebilir, ama belirgin zihinsel yetersizlik tipik değildir. At nalı böbrek, biküspit aort kapağı, çizgi gonadlara bağlı hipergonadotropik hipogonadizm ve otoimmün tiroidit Turner'da beklenen bulgulardır.
:::

:::ornek Örnek 12 — kavram
Klinefelter sendromlu hastalarda olguların bir kısmında fazla X kromozomunun babadan geldiği gösterilmiştir. 47,XXY karyotipinin babadan kaynaklanması için ayrılmama hangi aşamada olmalıdır?
A) Babada mayoz I'de X ve Y'nin ayrılmaması
B) Babada mayoz II'de Y kromatitlerinin ayrılmaması
C) Annede mayoz II'de X kromatitlerinin ayrılmaması
D) Zigotta ilk mitozda Y'nin kaybı
E) Babada mayoz II'de X kromatitlerinin ayrılmaması
---
Doğru cevap **A**. XXY'nin babadan gelmesi için spermin hem X hem Y taşıması gerekir; bu da yalnızca mayoz I'de X ile Y homologlarının ayrılmamasıyla olur. Babada mayoz II'de X kromatitlerinin ayrılmaması XX sperm verir ve normal yumurtayla 47,XXX oluşur; Y kromatitlerinin ayrılmaması YY sperm verir ve 47,XYY oluşur. Annedeki hata fazla X'i anneden getirir.
:::

:::dikkat Sık yapılan hata
"Dengeli taşıyıcı" ile "dengesiz karyotipli hasta" karıştırılır. 45,XX,rob(14;21) taşıyıcısı sağlıklıdır, çünkü 21. kromozom uzun kolundan iki kopya taşır. Çocuktaki 46,XX,+21,rob(14;21) ise üç kopya 21q taşır ve Down sendromludur; kromozom sayısının 46 olması sizi yanıltmamalıdır.
:::

**Sınav ipucu:** Kromozom anomalisi vakasında tek ve en özgül bulguyu yakalayın: kenetlenmiş el ve sallanan sandalye ayak → 18; holoprozensefali ve polidaktili → 13; kedi ağlaması → 5p−; supravalvüler aort stenozu → Williams; konotrunkal anomali ve hipokalsemi → 22q11.2; biküspit aort ve lenfödem → Turner.

## 10. Özet tablo ve akılda kalması gerekenler

| Konu | Anahtar bilgi |
|---|---|
| PCR | 95 → 55–65 → 72 °C; kopya = başlangıç × 2ⁿ |
| qPCR | Ct düşük → başlangıç miktarı fazla |
| Blotlar | Southern DNA, Northern RNA, Western protein |
| Sanger | ddNTP'de 3'-OH yok, zincir sonlanır |
| Mikroarray | Kopya sayısı; dengeli değişikliği göremez |
| Ekzom | Nokta mutasyonu; tekrar genişlemesini kaçırır |
| CRISPR | gRNA + PAM + Cas9; NHEJ bozar, HDR düzeltir |
| OR risk | Sağlıklı kardeşte taşıyıcılık 2/3 |
| XD | Hasta babanın kızları hep hasta, oğulları sağlıklı |
| Mitokondriyal | Yalnız anneden; heteroplazmi, eşik etkisi |
| PWS/AS | Paternal kayıp PWS, maternal UBE3A kaybı AS |
| Tekrar | Huntington CAG (baba), frajil X CGG ve DM1 CTG (anne), Friedreich GAA (OR) |
| Down | %95 ayrılmama; rob(21;21) taşıyıcısında %100 |

:::akilda Akılda kalsın
- SNoW DRoP: Southern–DNA, Northern–RNA, Western–protein.
- PCR'de çoğalma üsseldir (2ⁿ); RT-PCR'de önce cDNA yapılır; Ct ile miktar ters orantılıdır.
- Mikroarray kopya sayısını görür, dengeli translokasyonu ve tekrar genişlemesini göremez.
- Ekzom negatif zihinsel yetersizlikli erkekte frajil X ayrıca test edilmelidir.
- CRISPR orak hücre tedavisi mutasyonu düzeltmez, BCL11A üzerinden HbF'yi artırır.
- Maternal UPD 15 → Prader-Willi; paternal UPD 15 → Angelman.
- İzodizomi, tek taşıyıcı ebeveynden resesif hastalık; germ hattı mozaisizmi, sağlıklı ebeveynden tekrarlayan dominant hastalık.
- Barr cisimciği = X sayısı − 1.
- Turner: biküspit aort; Williams: supravalvüler aort stenozu; Down: AV septal defekt; 22q11.2: konotrunkal anomali.
:::

**Sınav ipucu:** Özet tablodaki her satırı bir soru köküne dönüştürüp kendinize sorun ("hangi yöntem dengeli translokasyonu göremez?"); bu konu, ezberden çok ilkeyi uygulamayı ölçer.

## 11. Sınava hazırlık: soru tipleri ve stratejiler

1. **Yöntem seçimi ve sınırları:** "Hangi yöntemle saptanır / saptanamaz?" kökünde hedef molekülü (DNA, RNA, protein) ve değişikliğin türünü (nokta mutasyonu, kopya sayısı, dengeli yeniden düzenlenme, tekrar genişlemesi) belirleyin; tabloyla eşleştirin.
2. **Hesaplama soruları:** PCR'de başlangıç × 2ⁿ; Hardy-Weinberg'de q² hastalık, 2pq taşıyıcı; koşullu olasılıkta sağlıklı kardeş için 2/3. Her basamağı ayrı yazıp çarpın; kesirleri sadeleştirmeyi unutmayın.
3. **Soy ağacı yorumu:** Babadan oğula geçiş, hasta babanın kızları ve kuşak atlama olup olmadığı üç kontrol noktasıdır.
4. **Vaka → sendrom → mekanizma:** Pediatri tarzı sorularda önce sendromu, sonra genetik mekanizmayı (delesyon, UPD, tekrar, ayrılmama) bulun. "En sık neden" sorulduğunda oranları bilmek gerekir (Prader-Willi'de paternal delesyon, Down'da maternal mayoz I ayrılmaması).
5. **Kavram ayrımı:** Penetrans–ekspresivite, lokus–alelik heterojenite, pleiotropi, antisipasyon, mozaisizm tanımlarını örnekleriyle eşleştirin; "hangisi yanlış eşleştirilmiştir" kalıbı sık kullanılır.
6. **Danışmanlık ve tekrarlama riski:** Translokasyon taşıyıcılığı, germ hattı mozaisizmi ve UPD gibi "beklenmeyen" durumlar sık sorulur; ebeveyn karyotipinin ne zaman isteneceğini bilin.
7. **Tarama ve tanı ayrımı:** NIPT ve serum taramaları tarama testidir; pozitif sonuç invazif tanısal testle doğrulanır.

:::dikkat Sık yapılan hata
"Antisipasyon" yalnızca tekrar genişlemesiyle açıklanabilen gerçek bir biyolojik olgudur; ancak aile öyküsünde sonraki kuşakların daha erken tanı alması tarama yanlılığından da kaynaklanabilir. Sınavda antisipasyon görüldüğünde önce trinükleotid tekrar hastalıklarını düşünün; Friedreich ataksisi resesif olduğu için antisipasyon örneği olarak verilmez.
:::

**Sınav ipucu:** Genetik sorularında şıklar çoğu zaman birbirinin "ayna görüntüsüdür" (maternal–paternal, mayoz I–mayoz II, Southern–Northern). Kökteki anahtar kelimeyi bulduktan sonra ayna şıkkı eleyin; kalan şıklar arasında seçim çok kolaylaşır.

:::dayanak Kaynak ve dayanak
- Nussbaum RL, McInnes RR, Willard HF. Thompson & Thompson Genetics in Medicine (kalıtım paternleri, imprinting, UPD, mozaisizm, tekrar hastalıkları, kromozom anomalileri, genom analizi yöntemleri).
- Nelson DL, Cox MM. Lehninger Biyokimyanın İlkeleri (DNA teknolojileri, PCR, dizileme, CRISPR).
- Rodwell VW ve ark. Harper'ın Resimli Biyokimyası (rekombinant DNA teknolojisi, blot yöntemleri).
- Kliegman RM ve ark. Nelson Pediatri Kitabı (kromozom anomalileri, imprinting sendromları, 22q11.2 delesyon sendromu).
- Kumar V, Abbas AK, Aster JC. Robbins Temel Patoloji (genetik hastalıklar, sitogenetik bozukluklar, lösemilerde translokasyonlar).
- Harrison İç Hastalıklarının İlkeleri (hemoglobinopatilerde gen tedavisi, ataksiler).
- ACOG Practice Bulletin 226 (2020): fetal kromozom anomalilerinin taraması.
- ÖSYM TUS kapsamında ayrı bir genetik testi yoktur; konu biyokimya ve pediatri içinde sorulmaktadır. Oranlar (ör. Prader-Willi'de delesyon yüzdesi, translokasyon taşıyıcılığında tekrarlama riski) kaynaklar arasında küçük farklar gösterdiğinden yaklaşık değerler verilmiştir.
:::
