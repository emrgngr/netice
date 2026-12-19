:::bilgi Bu konuda neler öğreneceksiniz?
- Mol kavramını, kütlece yüzde bileşimden ve yakma analizinden formül bulmayı
- Denkleştirilmiş tepkimelerle stokiyometri hesaplarını, sınırlayıcı bileşeni ve yüzde verimi
- Molarite, molalite, seyreltme ve titrasyon stokiyometrisini
- Yükseltgenme basamaklarını, yükseltgen-indirgen kavramlarını ve disproporsiyonasyonu
- Redoks tepkimelerini asidik ve bazik ortamda iyon-elektron yöntemiyle denkleştirmeyi
- Galvanik hücreleri, standart elektrot potansiyellerini ve hücre gösterimini
- E°, ΔG° ve K arasındaki ilişkiyi, Nernst eşitliğini ve derişim hücrelerini
- Elektrolizi, Faraday yasalarını ve endüstriyel uygulamaları
- Pilleri, yakıt hücrelerini, korozyonu ve korozyondan korunmayı
- Stokiyometri ve elektrokimyadaki kavram yanılgılarını
:::

Kimyasal tepkimeler ve stokiyometri, ÖABT Kimya ile ÖABT Fen Bilimleri testlerinde neredeyse her hesap sorusunun altyapısıdır; redoks ve elektrokimya ise bu altyapının en çok soru üreten uygulama alanıdır. Bu anlatım Petrucci Genel Kimya düzeyindedir. Termokimya ve tepkime hızları "Termodinamik, Termokimya ve Kimyasal Kinetik", kimyasal denge ve asit-baz hesapları "Kimyasal Denge, Asit-Baz ve Çözünürlük Dengeleri" konularında ayrıntılı işlenmiştir; burada bu konularla yalnız elektrokimyanın kesiştiği noktalara (ΔG°, K, pH) değinilir. Aksi belirtilmedikçe sıcaklık 25 °C, F = 96 500 C/mol, Nₐ = 6,02·10²³ alınacaktır.

## 1. Mol Kavramı ve Formül Bulma

**Mol**, 6,02·10²³ (Avogadro sayısı) tanecik içeren madde miktarıdır. Bir maddenin mol kütlesi (g/mol), formüldeki atomların atom kütlelerinin toplamıdır. Temel dönüşümler şunlardır: n = m/M, tanecik sayısı = n·Nₐ, normal koşullarda (0 °C, 1 atm) ideal gaz için n = V/22,4.

Formül türleri:

- **Basit (kaba) formül:** Atomların en küçük tam sayılı oranı (glukoz için CH₂O).
- **Molekül formülü:** Gerçek atom sayıları; basit formülün tam katıdır (C₆H₁₂O₆).

Kütlece yüzde bileşimden formül bulmak için 100 g madde varsayılır, her elementin kütlesi mol sayısına çevrilir ve en küçüğe bölünür. **Yakma analizinde** karbonun tamamı CO₂'ye, hidrojenin tamamı H₂O'ya geçer: C kütlesi = m(CO₂)·12/44, H kütlesi = m(H₂O)·2/18; oksijen ise farktan bulunur.

:::ornek Örnek 1 — Atom sayısı
3,42 g sakkarozda (C₁₂H₂₂O₁₁, 342 g/mol) toplam kaç atom bulunur?

A) 6,02·10²¹
B) 6,02·10²²
C) 1,32·10²³
D) 2,71·10²³
E) 2,71·10²⁴
---
Sakkaroz 3,42/342 = 0,0100 mol'dür. Bir molekülde 12 + 22 + 11 = 45 atom bulunduğundan atom sayısı 0,0100 · 45 · 6,02·10²³ ≈ 2,71·10²³'tür.

6,02·10²¹ yalnız molekül sayısıdır. Sorunun "molekül" mü, "atom" mu, "iyon" mu istediğini okumak bu tür sorularda en önemli adımdır. **Doğru cevap: D.**
:::

:::ornek Örnek 2 — Basit formülden molekül formülüne
Kütlece %85,6 C ve %14,4 H içeren bir hidrokarbonun mol kütlesi 56 g/mol'dür. Molekül formülü hangisidir? (H: 1, C: 12)

A) CH₂
B) C₂H₄
C) C₃H₆
D) C₄H₈
E) C₄H₁₀
---
100 g'da 85,6/12 = 7,13 mol C ve 14,4/1 = 14,4 mol H vardır; oran 1 : 2 olduğundan basit formül CH₂'dir (14 g/mol). 56/14 = 4 olduğundan molekül formülü C₄H₈'dir (bir büten ya da siklobütan).

C₄H₁₀ mol kütlesi 58 g/mol olan bütandır; oranı tutmaz. CH₂ ise yalnız basit formüldür. **Doğru cevap: D.**
:::

**Sınav ipucu:** Mol oranları 1,5; 1,33 ya da 1,25 gibi değerlere çıkıyorsa yuvarlamayın; sırasıyla 2, 3 ve 4 ile çarparak tam sayıya ulaşın.

## 2. Tepkime Stokiyometrisi: Sınırlayıcı Bileşen ve Verim

Denkleştirilmiş bir tepkimenin katsayıları **mol oranını** verir. Stokiyometri hesabı üç adımlıdır: verilen miktar mole çevrilir, katsayı oranıyla istenen maddenin molü bulunur, mol istenen birime (kütle, hacim, tanecik) çevrilir.

**Sınırlayıcı bileşen**, tepkimede ilk tükenen ve ürün miktarını belirleyen girendir. Bulmak için her girenin mol sayısı kendi katsayısına bölünür; en küçük oranı veren madde sınırlayıcıdır. Kütlesi en az olan madde sınırlayıcı olmak zorunda değildir.

**Yüzde verim** = (gerçek ürün / kuramsal ürün)·100'dür. Kuramsal ürün sınırlayıcı bileşenden hesaplanır; yan tepkimeler, eksik tepkime ve ürün kayıpları verimi düşürür. Ardışık tepkimelerde toplam verim, basamak verimlerinin çarpımıdır.

:::ornek Örnek 3 — Sınırlayıcı bileşen
8,0 g CH₄ ile 24 g O₂, CH₄ + 2O₂ → CO₂ + 2H₂O tepkimesine göre tam verimle tepkimeye giriyor. Oluşan CO₂ kaç gramdır ve tepkime sonunda hangi madde artar? (H: 1, C: 12, O: 16)

A) 22 g; O₂ artar
B) 16,5 g; CH₄ artar
C) 22 g; CH₄ artar
D) 33 g; O₂ artar
E) 16,5 g; O₂ artar
---
CH₄ 0,50 mol, O₂ 0,75 mol'dür. Oranlar CH₄ için 0,50/1 = 0,50, O₂ için 0,75/2 = 0,375'tir; O₂ sınırlayıcıdır. Oluşan CO₂ = 0,75/2 = 0,375 mol, yani 16,5 g'dır. Harcanan CH₄ 0,375 mol olduğundan 0,125 mol (2,0 g) CH₄ artar.

CH₄'ü sınırlayıcı sanmak 22 g sonucunu verir. Kütlesi az olan CH₄'ün artması, sınırlayıcı bileşenin kütleyle değil mol ve katsayıyla belirlendiğini açıkça gösterir. **Doğru cevap: B.**
:::

**Sınav ipucu:** İki girenin miktarı verilmişse soru neredeyse her zaman sınırlayıcı bileşen sorusudur; ürünü hesaplamadan önce mutlaka mol/katsayı oranlarını karşılaştırın.

## 3. Çözeltiler ve Derişim Hesapları

| Birim | Tanım | Not |
|---|---|---|
| Molarite (M) | mol çözünen / L çözelti | Sıcaklıkla değişir |
| Molalite (m) | mol çözünen / kg çözücü | Sıcaklıktan bağımsızdır |
| Kütlece yüzde | g çözünen / g çözelti · 100 | Birimsizdir |
| Mol kesri (x) | mol bileşen / toplam mol | Toplamı 1'dir |

Seyreltmede çözünenin mol sayısı değişmez: M₁V₁ = M₂V₂. Aynı maddenin iki çözeltisi karıştırılırken toplam mol toplam hacme bölünür; sonuç iki derişim arasında, hacmi büyük olanın derişimine daha yakın çıkar. Molariteden molaliteye geçişte çözeltinin yoğunluğu gerekir.

**Titrasyon stokiyometrisinde** eşdeğerlik noktasında harcanan maddelerin mol oranı denkleştirilmiş tepkimenin katsayı oranına eşittir. Redoks titrasyonlarında bu oran aktarılan elektron sayısından gelir: MnO₄⁻ 5, Cr₂O₇²⁻ 6 elektron alır.

:::ornek Örnek 4 — Seyreltme
18 M derişik H₂SO₄'ten 500 mL 0,90 M çözelti hazırlamak için kaç mL derişik asit alınmalıdır?

A) 2,5
B) 9,0
C) 25
D) 50
E) 250
---
M₁V₁ = M₂V₂ eşitliğinden V₁ = 0,90 · 500/18 = 25 mL bulunur. Laboratuvarda bu asit, ısı açığa çıktığı için **suya yavaş yavaş eklenir**; suyu asidin üzerine dökmek sıçramaya yol açar.

2,5 mL ondalık kaydırma hatasıdır; 50 mL ise derişik asidin derişimini yarısı (9 M) gibi almaktan doğar. Seyreltme hesabında birimler iki tarafta aynı olduğu sürece mL ile çalışılabilir. **Doğru cevap: C.**
:::

:::ornek Örnek 5 — Molariteden molaliteye
2,00 M NaCl çözeltisinin yoğunluğu 1,08 g/mL'dir. Çözeltinin molalitesi yaklaşık kaç mol/kg'dır? (NaCl: 58,5 g/mol)

A) 1,85
B) 2,00
C) 2,08
D) 2,16
E) 2,25
---
1,00 L çözelti 1080 g'dır ve 2,00 mol (117 g) NaCl içerir. Çözücü kütlesi 1080 − 117 = 963 g'dır. m = 2,00/0,963 ≈ 2,08 mol/kg bulunur.

Çözücü yerine çözelti kütlesini kullanmak 2,00/1,080 ≈ 1,85 değerini verir. Seyreltik sulu çözeltilerde molalite ile molarite birbirine yakındır, derişim arttıkça fark büyür. **Doğru cevap: C.**
:::

**Sınav ipucu:** Molalite sorusunda "kg çözücü" ifadesini görünce çözünenin kütlesini çözelti kütlesinden çıkarmayı unutmayın; çeldiricilerin çoğu bu adımı atlayan öğrenciye göre hazırlanır.

## 4. Yükseltgenme Basamağı ve Redoks Kavramları

**Yükseltgenme** elektron kaybı (basamak artışı), **indirgenme** elektron kazancıdır (basamak azalışı). Elektron veren tür karşısındakini indirgediği için **indirgen**, elektron alan tür **yükseltgen**dir. Yani yükseltgen indirgenir, indirgen yükseltgenir.

Yükseltgenme basamağı kuralları:

- Elementel hâldeki atomun basamağı 0'dır.
- Tek atomlu iyonun basamağı yüküne eşittir.
- O genellikle −2'dir; peroksitlerde −1, OF₂'de +2'dir.
- H ametallerle +1, metal hidrürlerde (NaH) −1'dir.
- Nötr bileşikte basamakların toplamı 0, çok atomlu iyonda iyon yüküdür.

Kesirli basamak (Fe₃O₄'te +8/3, S₄O₆²⁻'de +2,5) aynı elementin farklı basamaklarda bulunduğu yapılarda ortalamayı gösterir. **Disproporsiyonasyonda** aynı tür hem yükseltgenir hem indirgenir: 2H₂O₂ → 2H₂O + O₂, Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O, 2Cu⁺ → Cu + Cu²⁺.

:::ornek Örnek 6 — Yükseltgenme basamakları (öncüllü)
I. K₂Cr₂O₇'de Cr: +6
II. NH₄⁺'de N: +3
III. H₂O₂'de O: −1
IV. LiAlH₄'te H: −1
Yukarıdaki eşleştirmelerden hangileri doğrudur?

A) I ve II
B) I ve III
C) II ve IV
D) I, III ve IV
E) I, II, III ve IV
---
K₂Cr₂O₇'de 2(+1) + 2x + 7(−2) = 0 ⇒ x = +6 (I doğru). NH₄⁺'de x + 4(+1) = +1 ⇒ x = −3'tür; II yanlıştır. Peroksitte O −1'dir (III doğru). LiAlH₄'te Li +1, Al +3 olduğundan H −1'dir (IV doğru); bu bileşik güçlü bir indirgendir.

Azotun amonyumdaki basamağını +3 sanmak, H'nin +1 olduğunu unutup işareti ters kurmaktan kaynaklanır. **Doğru cevap: D.**
:::

**Sınav ipucu:** "Yükseltgen" ve "indirgen" terimlerini tür için, "yükseltgenir" ve "indirgenir" fiillerini süreç için kullanın; seçeneklerdeki tuzak çoğu zaman bu iki terim çiftinin yer değiştirmesidir.

## 5. Redoks Tepkimelerinin Denkleştirilmesi

**İyon-elektron (yarı tepkime) yöntemi** asidik ortamda şu adımlarla uygulanır:

1. Tepkime yükseltgenme ve indirgenme yarı tepkimelerine ayrılır.
2. O ve H dışındaki atomlar denkleştirilir.
3. O atomları H₂O, H atomları H⁺ ile denkleştirilir.
4. Yükler elektron eklenerek denkleştirilir.
5. Elektron sayıları eşitlenecek biçimde yarı tepkimeler çarpılır ve toplanır; ortak türler sadeleştirilir.

**Bazik ortamda** önce asidik ortamdaki gibi denkleştirilir, sonra her iki tarafa H⁺ sayısı kadar OH⁻ eklenir; H⁺ + OH⁻ çiftleri H₂O'ya dönüştürülür ve su sadeleştirilir. Son adımda atom ve yük denkliği mutlaka kontrol edilir.

:::ornek Örnek 7 — Asidik ortamda denkleştirme
Bakırın seyreltik nitrik asitle tepkimesi Cu + NO₃⁻ → Cu²⁺ + NO biçimindedir. Tepkime asidik ortamda en küçük tam sayılarla denkleştirildiğinde H₂O'nun katsayısı kaç olur?

A) 1
B) 2
C) 3
D) 4
E) 8
---
Yükseltgenme: Cu → Cu²⁺ + 2e⁻. İndirgenme: NO₃⁻ + 4H⁺ + 3e⁻ → NO + 2H₂O. Elektronları eşitlemek için birincisi 3, ikincisi 2 ile çarpılır: 3Cu + 2NO₃⁻ + 8H⁺ → 3Cu²⁺ + 2NO + 4H₂O. Suyun katsayısı 4'tür.

Yük kontrolü: sol taraf −2 + 8 = +6, sağ taraf 3(+2) = +6. 8 değeri H⁺'nın katsayısıdır; 2 ise yarı tepkimeyi çarpmayı unutmaktan gelir. **Doğru cevap: D.**
:::

:::ornek Örnek 8 — Bazik ortamda denkleştirme
Bazik ortamda Cr(OH)₃ + ClO₃⁻ → CrO₄²⁻ + Cl⁻ tepkimesi en küçük tam sayılarla denkleştirildiğinde OH⁻ iyonunun katsayısı ve yeri nedir?

A) 4; girenler tarafında
B) 4; ürünler tarafında
C) 2; girenler tarafında
D) 5; ürünler tarafında
E) 10; girenler tarafında
---
Cr +3'ten +6'ya 3 elektron verir; Cl +5'ten −1'e 6 elektron alır. Asidik ortamda 2Cr(OH)₃ + ClO₃⁻ → 2CrO₄²⁻ + Cl⁻ + 4H⁺ + H₂O elde edilir. İki tarafa 4OH⁻ eklenip 4H⁺ + 4OH⁻ = 4H₂O yazılırsa: 2Cr(OH)₃ + ClO₃⁻ + 4OH⁻ → 2CrO₄²⁻ + Cl⁻ + 5H₂O.

Yük kontrolü: sol −1 − 4 = −5, sağ 2(−2) − 1 = −5. 5, suyun katsayısıdır ve ürünler tarafındadır; OH⁻ ile karıştırılmamalıdır. **Doğru cevap: A.**
:::

:::dikkat Sık yapılan hata
Denkleştirmede yalnız atom sayısını kontrol edip yük denkliğini unutmak, sınavda en çok puan kaybettiren hatadır. Atomları denk ama yükleri denk olmayan bir denklem yanlıştır; elektronlar ortadan kaybolamaz. Bazik ortamda ise öğrenciler sık sık H⁺'ları denklemde bırakır. Bazik çözeltide serbest H⁺ yazılmaz; son denklemde yalnız OH⁻ ve H₂O bulunmalıdır.
:::

**Sınav ipucu:** Katsayı soran seçeneklerde, cevabınızı bulduktan sonra yük toplamını iki tarafta da hesaplayın; bu on saniyelik kontrol çoğu çeldiriciyi eler.

## 6. Galvanik Hücreler ve Standart Elektrot Potansiyelleri

**Galvanik (volta) hücre** istemli bir redoks tepkimesinin kimyasal enerjisini elektrik enerjisine dönüştürür. Yükseltgenmenin olduğu elektrot **anot**, indirgenmenin olduğu elektrot **katot**tur. Galvanik hücrede anot negatif, katot pozitif kutuptur; elektronlar dış devrede anottan katoda akar. **Tuz köprüsü** (ör. KNO₃ ya da KCl) iki bölmenin elektriksel nötrlüğünü korur: anyonlar anoda, katyonlar katoda göç eder.

Hücre gösterimi anottan katoda yazılır: Zn(k) | Zn²⁺(suda) || Cu²⁺(suda) | Cu(k). Tek dikey çizgi faz sınırını, çift çizgi tuz köprüsünü gösterir; inert elektrot (Pt, grafit) gerektiğinde yazılır.

**Standart indirgenme potansiyelleri** (E°) 1 M derişim, 1 bar basınç ve 25 °C'de **standart hidrojen elektroduna** (SHE, E° = 0 V) göre ölçülür. E° büyük olan tür kolay indirgenir, yani güçlü yükseltgendir (F₂, MnO₄⁻); E° küçük olan türün indirgenmiş hâli güçlü indirgendir (Li, Na, Mg).

E°hücre = E°katot − E°anot

E° şiddet (intensif) özelliğidir: yarı tepkime bir sayıyla çarpıldığında değişmez; ters çevrildiğinde yalnız işareti değişir.

:::ornek Örnek 9 — Hücre potansiyeli ve ΔG°
Standart indirgenme potansiyelleri Al³⁺/Al için −1,66 V, Ni²⁺/Ni için −0,25 V'tur. 2Al(k) + 3Ni²⁺(suda) → 2Al³⁺(suda) + 3Ni(k) tepkimesine dayanan hücre için E° ve ΔG° hangi seçenekte doğru verilmiştir?

A) 1,41 V; −816 kJ
B) 1,41 V; −272 kJ
C) 1,91 V; −1106 kJ
D) 4,23 V; −2449 kJ
E) −1,41 V; +816 kJ
---
Al anot, Ni katottur: E° = −0,25 − (−1,66) = 1,41 V. Tepkimede 2 Al atomu 6 elektron verir (n = 6): ΔG° = −6 · 96 500 · 1,41 ≈ −8,16·10⁵ J = −816 kJ.

Potansiyeli katsayılarla çarpmak 4,23 V gibi değerlere, n'yi 2 almak −272 kJ'e götürür. 1,91 V iki potansiyelin mutlak değerlerini toplamaktan doğar. **Doğru cevap: A.**
:::

**Sınav ipucu:** Potansiyel tablosu verilen sorularda, istemli tepkimede "tablonun üstündeki yükseltgen, altındaki indirgenle" tepkimeye girer; bu çapraz kural seçenekleri saniyeler içinde eler.

## 7. Hücre Potansiyeli, Gibbs Enerjisi ve Denge Sabiti

Hücreden alınabilecek en büyük elektrik işi Gibbs enerjisi değişimine eşittir:

ΔG° = −nFE°

Bu bağıntı ΔG° = −RT ln K ile birleştirildiğinde:

E° = (RT/nF)·ln K = (0,0592/n)·log K (25 °C)

E° > 0 ⇔ ΔG° < 0 ⇔ K > 1'dir. Birkaç yüz milivoltluk potansiyel bile çok büyük K değerine karşılık gelir. Bu ilişki elektrokimyasal ölçümlerle çözünürlük çarpımı, kompleks oluşum sabiti ve asitlik sabiti bulmayı sağlar.

Yarı tepkimeler birleştirilerek **yeni bir yarı tepkime** elde ediliyorsa potansiyeller doğrudan toplanamaz; ΔG'ler toplanır: E°₃ = (n₁E°₁ + n₂E°₂)/n₃. Bu ilke Latimer diyagramlarının temelidir. İki yarı tepkimeden tam bir hücre tepkimesi elde edildiğinde ise elektronlar sadeleştiği için E°hücre = E°katot − E°anot doğrudan kullanılabilir.

:::ornek Örnek 10 — E°'den denge sabiti
Cu(k) + 2Ag⁺(suda) ⇌ Cu²⁺(suda) + 2Ag(k) tepkimesi için E° = 0,46 V'tur. 25 °C'de denge sabiti yaklaşık kaçtır?

A) 6,0·10⁷
B) 1,9·10⁸
C) 3,5·10¹⁵
D) 1,2·10³¹
E) 2,9·10⁻¹⁶
---
log K = nE°/0,0592 = 2 · 0,46/0,0592 ≈ 15,5 ve K ≈ 3,5·10¹⁵ bulunur. Bu çok büyük değer, gümüş iyonlarının bakırla neredeyse tamamen indirgendiğini gösterir (bakır telin gümüş nitrat çözeltisinde "gümüş ağacı" oluşturması).

n = 1 almak log K ≈ 7,8 ve yaklaşık 6·10⁷ sonucunu verir. Negatif üslü değer ise tepkimenin tersinin denge sabitidir. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata
E°'nin şiddet özelliği olması iki ayrı durumda farklı sonuç doğurur. Tam hücre tepkimesinde elektronlar sadeleştiği için E°hücre = E°katot − E°anot doğrudan kullanılır ve katsayılar potansiyeli değiştirmez. Ancak iki yarı tepkimeden **yeni bir yarı tepkime** türetiliyorsa (Fe³⁺/Fe²⁺ ve Fe²⁺/Fe'den Fe³⁺/Fe gibi) elektronlar sadeleşmez; bu durumda nE° değerleri toplanıp yeni n'ye bölünmelidir. İki durumu karıştırmak, Latimer diyagramı sorularındaki en yaygın hatadır.
:::

**Sınav ipucu:** Çözünürlük çarpımı ya da oluşum sabiti istenen elektrokimya sorularında, verilen iki yarı tepkimeyi çıkararak hedef dengeyi (ör. AgCl ⇌ Ag⁺ + Cl⁻) elde edin; elektronlar sadeleşiyorsa E°'ler doğrudan çıkarılabilir.

## 8. Nernst Eşitliği ve Derişim Hücreleri

Standart dışı koşullarda hücre potansiyeli **Nernst eşitliğiyle** hesaplanır:

E = E° − (RT/nF)·ln Q = E° − (0,0592/n)·log Q (25 °C)

Girenlerin derişimini artırmak ya da ürünleri seyreltmek Q'yu küçültür ve E'yi artırır. Pil çalıştıkça Q büyür, E azalır; dengede E = 0 ve Q = K olur, pil "biter".

**Derişim hücresinde** iki elektrot aynıdır, yalnız iyon derişimleri farklıdır; E° = 0'dır ve E = (0,0592/n)·log(derişik/seyreltik). Seyreltik bölmede metal çözünür (anot), derişik bölmede iyon indirgenir (katot); derişimler eşitlenince akım durur. Hidrojen elektrodunda E = −0,0592·pH olduğundan potansiyel ölçümü pH ölçümüne dönüşür; cam elektrotlu pH metre bu ilkeye dayanır.

:::ornek Örnek 11 — Nernst eşitliği
Cu(k) | Cu²⁺(0,10 M) || Ag⁺(0,010 M) | Ag(k) hücresinin 25 °C'deki potansiyeli yaklaşık kaç volttur? (E°hücre = 0,46 V)

A) 0,55
B) 0,46
C) 0,43
D) 0,40
E) 0,37
---
Tepkime Cu + 2Ag⁺ → Cu²⁺ + 2Ag, n = 2'dir. Q = [Cu²⁺]/[Ag⁺]² = 0,10/(0,010)² = 1,0·10³. E = 0,46 − (0,0592/2)·3 = 0,46 − 0,089 ≈ 0,37 V bulunur.

Ag⁺ derişiminin karesini almamak Q = 10 ve E ≈ 0,43 V verir; log Q teriminin işaretini ters kullanmak 0,55 V verir. Katot iyonunun seyreltik olması potansiyeli standart değerin altına düşürür. **Doğru cevap: E.**
:::

**Sınav ipucu:** Nernst sorularında önce yarı tepkimeleri yazıp n'yi ve Q'yu katsayılarla birlikte kurun; katı metaller Q'ya girmez, gazlar kısmi basınçla girer.

## 9. Elektroliz ve Faraday Yasaları

**Elektrolitik hücrede** dış güç kaynağı istemsiz bir redoks tepkimesini yürütür. Anot yine yükseltgenmenin olduğu elektrottur ama bu kez pozitif kutuptur. Erimiş tuz elektrolizinde katyon katotta indirgenir, anyon anotta yükseltgenir (erimiş NaCl → Na + Cl₂).

**Sulu çözelti elektrolizinde** suyun da yükseltgenip indirgenebileceği hesaba katılır:

- Katotta: Ag⁺, Cu²⁺ gibi soy metal katyonları indirgenir; Na⁺, K⁺, Ca²⁺, Al³⁺ gibi aktif metal katyonları yerine su indirgenir (H₂ ve OH⁻).
- Anotta: Cl⁻, Br⁻, I⁻ yükseltgenir (derişik çözeltide; aşırı gerilim nedeniyle Cl₂ çıkar); SO₄²⁻, NO₃⁻ gibi oksianyonlar yerine su yükseltgenir (O₂ ve H⁺).

**Faraday yasaları:** Elektrotta değişen madde miktarı geçen yükle orantılıdır. Q = I·t, mol e⁻ = Q/F ve mol madde = mol e⁻/z. Seri bağlı kaplardan aynı yük geçtiğinden aktarılan elektron molleri eşittir. Gerçek ürünün kuramsal ürüne oranı **akım verimi**dir.

Endüstriyel uygulamalar: alüminyumun Hall-Héroult yöntemiyle erimiş kriyolit içindeki Al₂O₃'ten üretimi, klor-alkali süreci (Cl₂, H₂, NaOH), bakırın elektrolitik arıtımı ve metal kaplama.

:::ornek Örnek 12 — Elektroliz ürünleri (öncüllü)
Sulu KI çözeltisi inert elektrotlarla elektroliz ediliyor. Buna göre;
I. Katotta potasyum metali birikir.
II. Anot çevresinde çözelti kahverengileşir.
III. Katot çevresine fenolftalein damlatılırsa pembe renk gözlenir.
ifadelerinden hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve II
D) II ve III
E) I, II ve III
---
K⁺ çok aktif bir metal katyonu olduğundan katotta su indirgenir: 2H₂O + 2e⁻ → H₂ + 2OH⁻. OH⁻ oluştuğu için katot çevresi bazikleşir ve fenolftalein pembeleşir (III). Anotta I⁻ yükseltgenir: 2I⁻ → I₂ + 2e⁻; I₂, I⁻ ile I₃⁻ oluşturarak çözeltiyi kahverengiye boyar (II). I yanlıştır.

Sulu çözeltide aktif metal katyonunun indirgendiğini düşünmek en yaygın elektroliz hatasıdır. **Doğru cevap: D.**
:::

:::ornek Örnek 13 — Faraday hesabı
Erimiş Al₂O₃'ün elektrolizinde 10,0 A'lik akımla 9,0 g alüminyum elde etmek yaklaşık kaç saat sürer? (Al: 27; F = 96 500 C/mol)

A) 0,89
B) 1,79
C) 2,68
D) 5,36
E) 8,04
---
9,0 g Al 1/3 mol'dür; Al³⁺ + 3e⁻ → Al olduğundan 1,0 mol elektron, yani 96 500 C gerekir. t = 96 500/10,0 = 9650 s ≈ 2,68 saattir.

Elektron sayısını 1 almak 0,89 saat, 2 almak 1,79 saat gibi değerler verir; 8,04 saat ise 3 ile bölmek yerine çarpmaktan doğar. Alüminyum üretiminin yüksek elektrik tüketimi, mol başına üç elektron gerekmesinin doğrudan sonucudur. **Doğru cevap: C.**
:::

**Sınav ipucu:** Faraday sorularını her zaman "yük → mol elektron → mol madde → kütle" zinciriyle çözün; zincirin her halkasını ayrı satıra yazmak z değerini karıştırma riskini ortadan kaldırır.

## 10. Piller, Yakıt Hücreleri ve Korozyon

| Pil | Anot / katot | Özellik |
|---|---|---|
| Kuru pil (Leclanché) | Zn / MnO₂ (grafit) | Birincil, yaklaşık 1,5 V |
| Alkali pil | Zn / MnO₂ (KOH) | Birincil, daha uzun ömür |
| Kurşun-asit aküsü | Pb / PbO₂ (H₂SO₄) | İkincil, hücre başına ~2 V |
| Li-iyon pil | Grafitte Li / metal oksit | İkincil, interkalasyon |
| H₂-O₂ yakıt hücresi | H₂ / O₂ | Reaktifler sürekli beslenir |

**Yakıt hücresinin** kuramsal verimi ΔG/ΔH'dir ve Carnot sınırına bağlı değildir; H₂-O₂ hücresi için yaklaşık %83'tür.

**Korozyon** bir elektrokimyasal süreçtir: demir yüzeyin bir bölgesinde anot olarak yükseltgenir (Fe → Fe²⁺ + 2e⁻), elektronlar metal içinden su damlasının kenarındaki katot bölgesine gider ve O₂'yi indirger (O₂ + 2H₂O + 4e⁻ → 4OH⁻). Fe²⁺ daha sonra pasa (Fe₂O₃·xH₂O) dönüşür. Tuzlu su iyon iletkenliğini artırarak korozyonu hızlandırır.

Korunma yöntemleri: boya ve kaplama (fiziksel engel), **galvanizleme** (çinko kaplama; çizilse bile Zn kurban anot olarak demiri korur), kalay kaplama (çizilirse demir anot olur ve korozyon hızlanır), **katodik koruma** (Mg ya da Zn kurban anot ya da dış akım uygulaması).

:::ornek Örnek 14 — Korozyon vakası
Bir öğretmen iki demir çividen birini çinkoyla kaplı (galvanizli), ötekini kalayla kaplı olarak hazırlıyor; iki çivinin yüzeyini de çizip tuzlu suya bırakıyor. Birkaç gün sonra yapılan gözlemle ilgili hangisi beklenir?

A) İki çivi de hiç paslanmaz, çünkü ikisi de kaplıdır.
B) Kalay kaplı çivide çizik bölgede pas oluşur; galvanizli çivide demir korunur.
C) Galvanizli çivide çizik bölgede pas oluşur; kalay kaplı çivi korunur.
D) İki çivi aynı hızda paslanır.
E) Kalay, demirden daha aktif olduğu için kalay kaplı çivi korunur.
---
Zn demirden daha aktiftir (E° = −0,76 V < −0,44 V); çizikte açığa çıkan demirle galvanik çift oluşturduğunda Zn anot olur ve demir katot olarak korunur. Kalay demirden daha soydur (E° = −0,14 V); çizikte demir anot olur ve korozyon hızlanır.

Kalayın demirden aktif olduğu ifadesi potansiyel tablosuyla çelişir. Konserve kutularının kalayla kaplanması, kalayın kendisinin besinlerle kolay tepkimeye girmemesindendir. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata
"Anot her zaman negatif kutuptur" ezberi elektroliz sorularında yanlış sonuca götürür. Anot ve katot **tepkimeyle** (yükseltgenme-indirgenme) tanımlanır; kutup işareti hücre türüne bağlıdır: galvanik hücrede anot (−), elektrolitik hücrede anot (+). İkinci yaygın hata, şarj edilen bir aküde anot ve katodun yer değiştirmediğini sanmaktır; şarj sırasında akü elektrolitik hücre gibi çalışır ve boşalmadaki katot şarjda anot olur.
:::

**Sınav ipucu:** Korozyon ve kaplama sorularında iki metalin standart potansiyellerini karşılaştırın; potansiyeli düşük olan metal anot olur ve feda edilir.

## 11. Alan Eğitimi: Stokiyometri ve Elektrokimya Yanılgıları

Elektrokimya, kimya eğitimi alanyazınında öğrencilerin en çok zorlandığı konular arasında gösterilir. Garnett ve Treagust (1992) ile sonraki çalışmaların belirlediği başlıca yanılgılar:

- Tuz köprüsünde ve çözeltide elektronlar akar.
- Anot her zaman negatif, katot her zaman pozitiftir.
- Elektrot potansiyelleri katsayılarla çarpılır; tek bir yarı hücrenin potansiyeli doğrudan ölçülebilir.
- Elektroliz sırasında sulu çözeltideki bütün katyonlar indirgenir.
- Pil "bittiğinde" içindeki elektronlar tükenmiştir.

Stokiyometride ise şu yanılgılar sık görülür: katsayılar kütle oranıdır; sınırlayıcı bileşen kütlesi az olandır; mol yalnız bir sayıdır, madde miktarıyla ilgisi yoktur; tepkimede toplam mol sayısı korunur.

Öğretim önerileri: Johnstone'un makroskobik-tanecik-sembolik düzeyleri arasında açık geçişler; iyon ve elektron hareketini gösteren canlandırmalar; limon pili, bakır-çinko hücresi gibi basit deneylerle **TGA** etkinlikleri; sınırlayıcı bileşen için tanecik çizimleri ve gündelik benzetimler (tarif, sandviç); kavram karikatürleri ve iki aşamalı tanı testleriyle yanılgıların belirlenmesi.

:::ornek Örnek 15 — Sınıf vakası
Öğretmen limon pili deneyinden sonra öğrencilere "Pil zayıflayınca neden lambanın ışığı azalır?" diye soruyor. Bir öğrenci "Limondaki elektronlar bitiyor." diyor. Öğretmenin bu yanılgıyı gidermek için vurgulaması gereken açıklama hangisidir?

A) Limon suyu elektron deposudur; tükenince akım kesilir.
B) Elektronlar elektrotlar arasındaki redoks tepkimesiyle aktarılır; tepkime ilerledikçe girenler azalır, ürünler artar ve hücre potansiyeli düşer.
C) Elektronlar tuz köprüsünden geçerken tükenir.
D) Lamba elektronları tüketir; dış devrede elektron sayısı azalır.
E) Pilin potansiyeli zamanla değil yalnız sıcaklıkla değişir.
---
Pil bir elektron deposu değildir; elektrik akımı anotta yükseltgenen türün verdiği elektronların dış devreden katoda aktarılmasıdır. Tepkime ilerledikçe Nernst eşitliğine göre Q büyür ve E azalır; girenlerden biri tükendiğinde ya da denge kurulduğunda akım durur. Dış devrede elektronlar "harcanmaz", yalnız enerjileri işe dönüşür.

Bu açıklama tanecik düzeyini (elektron aktarımı) sembolik düzeyle (Nernst eşitliği) ilişkilendirir. Diğer seçenekler yanılgıyı pekiştirir. **Doğru cevap: B.**
:::

**Sınav ipucu:** Alan eğitimi sorularında öğrencinin söylediği cümleyi bilimsel modelle karşılaştırın; doğru seçenek genellikle yanılgıyı tanecik düzeyinde açıklayan ve bilişsel çatışma yaratan seçenektir.

## 12. Özet Tablo ve Akılda Kalsın

| Konu | Temel bağıntı ya da kural |
|---|---|
| Mol | n = m/M = N/Nₐ |
| Sınırlayıcı bileşen | En küçük mol/katsayı oranı |
| Verim | gerçek/kuramsal · 100 |
| Derişim | M = n/V; m = n/kg çözücü; M₁V₁ = M₂V₂ |
| Redoks | Yükseltgen indirgenir, indirgen yükseltgenir |
| Denkleştirme | O → H₂O, H → H⁺, yük → e⁻; bazikte OH⁻ ekle |
| Hücre | E° = E°katot − E°anot; anotta yükseltgenme |
| Termodinamik | ΔG° = −nFE°; log K = nE°/0,0592 |
| Nernst | E = E° − (0,0592/n)·log Q |
| Faraday | Q = I·t; n = Q/(zF) |
| Korozyon | Aktif metal kurban anot olur |

:::akilda Akılda kalsın
- Katsayılar mol oranıdır; sınırlayıcı bileşen kütleyle değil mol/katsayı oranıyla bulunur.
- Molalite çözücünün kilogramıyla, molarite çözeltinin litresiyle tanımlanır.
- Denkleştirilmiş redoks tepkimesinde hem atomlar hem yükler denktir.
- E° şiddet özelliğidir; ΔG° yaygın özelliktir ve n ile orantılıdır.
- Galvanik hücrede anot (−), elektrolitik hücrede anot (+); anotta daima yükseltgenme olur.
- Derişim hücresinde E° = 0'dır; seyreltik taraf anottur.
- Sulu çözeltide aktif metal katyonu yerine su indirgenir, oksianyon yerine su yükseltgenir.
:::

**Sınav ipucu:** Özet tablodaki her satır için en az bir sayısal örneği kendiniz kurup çözün; sınavda bu bağıntılar çoğu zaman iki-üç adımlı zincirler hâlinde birlikte kullanılır.

## 13. Sınava hazırlık: soru tipleri ve stratejiler

Bu konudan ÖABT'de gelen sorular şu kalıplarda toplanır:

- **Stokiyometri işlemleri:** Formül bulma, sınırlayıcı bileşen, verim, karışım analizi, gaz hacmi, derişim dönüşümleri, geri titrasyon ve redoks titrasyonu. Çeldiriciler katsayı oranını kullanmamaktan, çözücü-çözelti karışıklığından ve sıcaklık koşulunu gözden kaçırmaktan üretilir.
- **Denkleştirme soruları:** Belirli bir türün katsayısı, katsayılar toplamı ya da aktarılan elektron sayısı istenir; bazik ortam soruları zor düzeydedir.
- **Elektrokimya hesapları:** E°hücre, ΔG°, K, Nernst, derişim hücresi, pH ölçümü, Latimer birleştirmesi, Faraday yasaları, akım verimi.
- **Öncüllü ve yorum soruları:** Hücre bileşenleri, tuz köprüsü, elektroliz ürünleri, akü tepkimeleri, korozyon ve korunma.
- **Alan eğitimi:** Yanılgı tanılama, düzeyler arası geçiş, deney temelli etkinlik seçimi.

### Strateji önerileri

- Her redoks sorusunda önce yükseltgenme basamaklarını yazın; aktarılan elektron sayısı sorunun anahtarıdır.
- Potansiyel tablosunda yükseltgen ve indirgenleri işaretleyin; istemli tepkimeyi çapraz kuralla bulun.
- Faraday sorularında birim zincirini yazın ve z değerini indirgenen türün basamak değişiminden alın.
- Sonuçları mantıkla sınayın: verim %100'ü aşamaz, karışım derişimi iki derişim arasında kalır, istemli hücrenin E°'si pozitiftir.

**Sınav ipucu:** Bu konudaki hesap soruları kısa ama tuzaklıdır; doğru cevabı bulduktan sonra en yakın çeldiricinin hangi hatadan üretildiğini tanımlayabiliyorsanız sonucunuza güvenebilirsiniz.

:::dayanak Kaynak ve dayanak
Bu anlatım; Petrucci, Herring, Madura ve Bissonnette, Genel Kimya: İlkeler ve Modern Uygulamalar (kimyasal bileşikler, kimyasal tepkimeler, sulu çözeltilerde tepkimeler, elektrokimya bölümleri), Atkins ve de Paula, Fizikokimya (elektrokimyasal hücreler ve elektrot potansiyelleri) ile Skoog, West, Holler ve Crouch, Analitik Kimyanın Temelleri (redoks titrasyonları) esas alınarak hazırlanmıştır. Standart elektrot potansiyelleri ders kitabı tablolarından yuvarlanarak alınmıştır; kaynaklar arasında küçük farklar olabilir. Alan eğitimi bölümü Garnett ve Treagust (1992) elektrokimya yanılgıları çalışması, Johnstone (1991) kimyanın üç düzeyi yaklaşımı ve White ve Gunstone (1992) TGA stratejisine dayanır. Kapsam ÖSYM ÖABT Kimya ve Fen Bilimleri testlerinin alan bilgisi ve alan eğitimi bölümlerine göre belirlenmiştir; termokimya ve kinetik "Termodinamik, Termokimya ve Kimyasal Kinetik", denge ve asit-baz hesapları "Kimyasal Denge, Asit-Baz ve Çözünürlük Dengeleri" konularında ayrıca işlenmiştir. Örneklerin tamamı özgündür; sayısal sonuçlar hesaplanarak denetlenmiştir.
:::
