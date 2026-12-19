:::bilgi Bu konuda neler öğreneceksiniz?
- Denge sabitini (Kc, Kp), tepkime bölümünü (Q) ve denge sabitlerinin birleştirilmesini
- Değişim tablosuyla denge derişimlerini hesaplamayı ve yaklaşımların geçerliliğini denetlemeyi
- Le Chatelier ilkesini ve dengenin termodinamiğini (ΔG° = −RT lnK, van't Hoff eşitliği)
- Asit-baz kuramlarını, asit kuvvetini, zayıf asit-baz ve tuz çözeltilerinde pH hesabını
- Tampon çözeltileri, tampon kapasitesini ve titrasyon eğrilerini
- Çözünürlük çarpımını, ortak iyon etkisini, çökelme ve seçimli çöktürmeyi
- Kompleks iyon dengelerini, EDTA'yı, aktiflik ve iyonik şiddeti
- Denge ve asit-baz konularındaki kavram yanılgılarını
:::

Kimyasal denge, ÖABT Kimya testinde genel kimya, analitik kimya ve fizikokimya sorularının kesiştiği konudur. Sınavda denge sabiti hesapları kadar pH, tampon, titrasyon eğrisi ve çözünürlük sorularının ağırlığı büyüktür. Bu anlatım Petrucci Genel Kimya ile Skoog Analitik Kimyanın Temelleri düzeyindedir. Aksi belirtilmedikçe sıcaklık 25 °C, Kw = 1,0·10⁻¹⁴, R = 8,314 J/(mol·K) = 0,082 L·atm/(mol·K) alınacaktır.

## 1. Denge Sabiti ve Tepkime Bölümü

Tersinir bir tepkimede ileri ve geri tepkime hızları eşitlendiğinde **dinamik denge** kurulur: tepkimeler sürer, ancak makroskobik özellikler (derişim, basınç, renk) sabit kalır. aA + bB ⇌ cC + dD tepkimesi için:

Kc = [C]ᶜ[D]ᵈ / ([A]ᵃ[B]ᵇ)

Gaz tepkimelerinde kısmi basınçlarla Kp yazılır ve iki sabit Kp = Kc·(RT)^Δn ile bağlanır; Δn yalnız gaz katsayıları farkıdır. Saf katı ve saf sıvıların aktifliği 1 olduğundan ifadeye yazılmaz; seyreltik çözeltilerde çözücü su da yazılmaz.

### Denge sabitlerinin birleştirilmesi

- Tepkime ters çevrilirse yeni K = 1/K.
- Tepkime n ile çarpılırsa yeni K = Kⁿ (yarıya bölünürse √K).
- Tepkimeler toplanırsa denge sabitleri çarpılır.

### Tepkime bölümü (Q)

Q, denge ifadesinin herhangi bir andaki değeridir. Q < K ise tepkime ileri, Q > K ise geri yönde ilerler; Q = K ise sistem dengededir. Q-K karşılaştırması çökelme sorularında (Q ile Kçç) da aynı mantıkla kullanılır.

:::ornek Örnek 1 — Dengede Kc hesabı
1,0 L'lik bir kaba 2,0 mol NOCl konuluyor ve 2NOCl(g) ⇌ 2NO(g) + Cl₂(g) dengesi kuruluyor. Dengede NOCl'nin %20'si ayrıştığına göre Kc kaçtır?

A) 0,0125
B) 0,025
C) 0,050
D) 0,10
E) 0,25
---
Ayrışan NOCl 0,40 mol'dür. Dengede [NOCl] = 1,6 M, [NO] = 0,40 M ve katsayı oranına göre [Cl₂] = 0,20 M'dir. Kc = (0,40)²·0,20/(1,6)² = 0,032/2,56 = 0,0125 bulunur.

Cl₂'yi NO ile eşit (0,40) almak 0,025 sonucunu verir; katsayılardan gelen kuvvetleri yazmamak ise 0,050 gibi değerlere götürür. **Doğru cevap: A.**
:::

:::ornek Örnek 2 — Kp ile Kc dönüşümü
N₂(g) + 3H₂(g) ⇌ 2NH₃(g) tepkimesinin 673 K'deki Kc değeri 0,50'dir. Bu sıcaklıkta Kp yaklaşık kaçtır? (R = 0,0821 L·atm/(mol·K))

A) 1,6·10⁻⁴
B) 9,0·10⁻³
C) 0,50
D) 27,6
E) 1,5·10³
---
Δn = 2 − (1 + 3) = −2'dir. Kp = Kc·(RT)^Δn = 0,50·(0,0821 · 673)⁻² = 0,50/(55,3)² ≈ 1,6·10⁻⁴ bulunur.

Δn'nin işaretini pozitif almak 1,5·10³ verir; Δn = −1 almak 9,0·10⁻³ sonucuna götürür. Gaz mol sayısı azalan tepkimelerde Kp < Kc'dir (RT > 1 olduğunda). **Doğru cevap: A.**
:::

**Sınav ipucu:** Denge sabiti sorularında önce katı ve sıvıları ifadeden çıkarın, sonra Δn'yi yalnız gazlar için hesaplayın; işlem çoğu zaman tek satırlıktır.

## 2. Denge Hesapları ve Yaklaşımlar

Değişim tablosu (başlangıç-değişim-denge) yöntemi, bütün denge hesaplarının ortak aracıdır. Değişimler stokiyometrik katsayılarla orantılı yazılır ve denge değerleri K ifadesine konur. K küçükse (genellikle K/C < 10⁻³) ayrışan x başlangıç derişimi yanında ihmal edilebilir; sonuç bulunduktan sonra x/C < %5 koşulu denetlenmelidir. Koşul sağlanmıyorsa ikinci dereceden denklem çözülür ya da ardışık yaklaşım yöntemi uygulanır.

Kare kökü alınabilen simetrik durumlar (H₂ + I₂ ⇌ 2HI gibi eşit başlangıçlı tepkimeler) hesap yükünü azaltır. Çok küçük K'lı tepkimelerde ise tersini düşünmek yararlıdır: tepkimenin önce tamamlandığı, sonra az miktarda geri döndüğü varsayılır.

:::ornek Örnek 3 — Yaklaşımın sınanması
0,010 M HF çözeltisinin pH değeri için %5 yaklaşımıyla bulunan sonuç ile ikinci dereceden denklemin tam çözümü karşılaştırılıyor (Ka = 6,8·10⁻⁴). Aşağıdakilerden hangisi doğrudur?

A) Yaklaşık sonuç 2,58, tam sonuç 2,64'tür; yaklaşım geçerli değildir.
B) Yaklaşık ve tam sonuç 2,58'dir; yaklaşım geçerlidir.
C) Yaklaşık sonuç 2,64, tam sonuç 2,58'dir.
D) Yaklaşık sonuç 3,17, tam sonuç 2,64'tür.
E) HF kuvvetli asit olduğundan pH 2,00'dir.
---
Yaklaşımla [H₃O⁺] = √(6,8·10⁻⁴ · 0,010) ≈ 2,6·10⁻³ M ve pH ≈ 2,58 bulunur. Ancak x/C ≈ %26 olduğundan yaklaşım geçerli değildir. x²/(0,010 − x) = 6,8·10⁻⁴ denklemi çözülürse x ≈ 2,29·10⁻³ M ve pH ≈ 2,64 olur. Ka büyük ve derişim küçük olduğunda tam çözüm şarttır. HF, H−F bağının güçlü olması nedeniyle zayıf asittir. **Doğru cevap: A.**
:::

**Sınav ipucu:** Seçeneklerde birbirine çok yakın iki değer (ör. 2,58 ve 2,64) varsa soru büyük olasılıkla yaklaşımın geçerliliğini sınıyordur; x/C oranını mutlaka hesaplayın.

## 3. Le Chatelier İlkesi ve Dengenin Termodinamiği

Le Chatelier ilkesine göre dengedeki bir sisteme dışarıdan etki yapıldığında sistem bu etkiyi azaltacak yönde tepki verir.

| Etki | Dengenin tepkisi | K değişir mi? |
|---|---|---|
| Girene madde ekleme | Ürünler yönüne kayar | Hayır |
| Hacmi küçültme (gazlar) | Gaz mol sayısı az olan yöne kayar | Hayır |
| Sabit hacimde soy gaz ekleme | Kaymaz | Hayır |
| Sabit basınçta soy gaz ekleme | Gaz mol sayısı çok olan yöne kayar | Hayır |
| Sıcaklığı artırma | Endotermik yöne kayar | Evet |
| Katalizör ekleme | Kaymaz; dengeye daha hızlı ulaşılır | Hayır |

Katı ya da saf sıvı eklemek dengeyi etkilemez; Δn = 0 olan gaz tepkimelerinde hacim değişikliği dengeyi kaydırmaz.

### Termodinamik bağlantı

ΔG = ΔG° + RT lnQ'dur; dengede ΔG = 0 ve Q = K olduğundan ΔG° = −RT lnK bulunur. ΔG° < 0 ise K > 1'dir. K'nın sıcaklıkla değişimi **van't Hoff eşitliğiyle** verilir:

ln(K₂/K₁) = −(ΔH°/R)·(1/T₂ − 1/T₁)

Endotermik tepkimede (ΔH° > 0) sıcaklık artınca K büyür, ekzotermik tepkimede küçülür. lnK'nın 1/T'ye karşı grafiği eğimi −ΔH°/R olan bir doğrudur.

:::ornek Örnek 4 — ΔG° ile K
25 °C'de denge sabiti 1,0·10⁻⁵ olan bir tepkimenin standart Gibbs enerjisi değişimi yaklaşık kaç kJ/mol'dür?

A) −28,5
B) −11,5
C) +5,0
D) +11,5
E) +28,5
---
ΔG° = −RT lnK = −8,314 · 298 · ln(1,0·10⁻⁵) = −8,314 · 298 · (−11,51) ≈ +28 500 J/mol = +28,5 kJ/mol'dür. K < 1 olduğu için ΔG° pozitif olmalıdır; bu ölçüt negatif seçenekleri hemen eler. 11,5 değeri lnK'nın mutlak değeridir; log ile ln karıştırılırsa +12,4 gibi değerler bulunur. **Doğru cevap: E.**
:::

:::ornek Örnek 5 — Öncüllü Le Chatelier
C(k) + H₂O(g) ⇌ CO(g) + H₂(g), ΔH° > 0 dengesiyle ilgili
I. Kaba bir miktar daha C(k) eklenirse H₂ miktarı artar.
II. Sıcaklık artırılırsa K büyür.
III. Kabın hacmi büyütülürse CO miktarı artar.
ifadelerinden hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve II
D) II ve III
E) I, II ve III
---
Katının aktifliği sabit olduğundan C eklemek dengeyi kaydırmaz; I yanlıştır. Tepkime endotermik olduğundan sıcaklık artışı K'yı büyütür; II doğrudur. Gaz mol sayısı girenlerde 1, ürünlerde 2'dir; hacim büyütülünce basınç düşer ve denge mol sayısı çok olan ürünler yönüne kayar, CO artar; III doğrudur. Katı miktarının dengeyi etkilediği düşüncesi sık görülen bir yanılgıdır. **Doğru cevap: D.**
:::

**Sınav ipucu:** Le Chatelier sorusunda her etki için iki soru sorun: "Q değişti mi?" ve "K değişti mi?". Yalnız sıcaklık K'yı değiştirir; diğer etkiler Q'yu değiştirerek dengeyi kaydırır.

## 4. Asit-Baz Kuramları ve Asit Kuvveti

- **Arrhenius:** Suda H⁺ veren asit, OH⁻ veren bazdır; yalnız sulu çözeltilerle sınırlıdır.
- **Brønsted-Lowry:** Proton veren asit, proton alan bazdır. Her asidin bir eşlenik bazı vardır; kuvvetli asidin eşlenik bazı zayıftır. Su, HCO₃⁻ ve H₂PO₄⁻ amfiprotiktir.
- **Lewis:** Elektron çifti alan asit (BF₃, AlCl₃, Fe³⁺, CO₂), elektron çifti veren bazdır (NH₃, H₂O, F⁻). Kompleks oluşumu bir Lewis asit-baz tepkimesidir.

### Asit kuvvetini belirleyen etkenler

- **İkili asitler (HX):** Grupta aşağı bağ zayıfladığı için asitlik artar (HF < HCl < HBr < HI); periyotta elektronegatiflik arttıkça artar (CH₄ < NH₃ < H₂O < HF).
- **Oksiasitler:** Merkez atomun elektronegatifliği arttıkça (HOI < HOBr < HOCl) ve H taşımayan O sayısı arttıkça (HClO < HClO₂ < HClO₃ < HClO₄) asitlik artar.
- **Hidratlaşmış metal iyonları:** Yük yoğunluğu büyük katyonlar (Al³⁺, Fe³⁺) koordine sudan proton kopararak çözeltiyi asitleştirir.

**Seviyeleme etkisi:** Suda H₃O⁺'dan kuvvetli bütün asitler tamamen iyonlaşır ve kuvvetleri ayırt edilemez; ayırt etmek için daha zayıf bazik çözücü (susuz asetik asit) kullanılır.

25 °C'de Ka·Kb = Kw ve pKa + pKb = 14,00'tür. Kw endotermik öz iyonlaşmaya ait olduğundan sıcaklıkla artar; nötr pH sıcaklıkla değişir.

:::dikkat Sık yapılan hata
"Kuvvetli asit" ile "derişik asit" aynı şey değildir. Kuvvet iyonlaşma derecesini, derişim birim hacimdeki çözünen miktarını anlatır: 0,001 M HCl kuvvetli ve seyreltik, 6 M CH₃COOH zayıf ve derişiktir. Benzer biçimde "pH 7 her zaman nötrdür" ifadesi yalnız 25 °C için doğrudur; nötrlüğün ölçütü [H₃O⁺] = [OH⁻] eşitliğidir.
:::

**Sınav ipucu:** Asit kuvveti sıralama sorularında önce asit türünü (ikili asit mi, oksiasit mi?) belirleyin; ikili asitte bağ gücü, oksiasitte oksijen sayısı ve merkez atom elektronegatifliği belirleyicidir.

## 5. Asit, Baz ve Tuz Çözeltilerinde pH

| Çözelti | Yaklaşık bağıntı |
|---|---|
| Kuvvetli asit (C) | [H₃O⁺] = C; C < 10⁻⁶ M ise su katkısı eklenir |
| Zayıf asit | [H₃O⁺] ≈ √(Ka·C) |
| Zayıf baz | [OH⁻] ≈ √(Kb·C) |
| Zayıf asidin tuzu (NaA) | [OH⁻] ≈ √((Kw/Ka)·C) |
| Zayıf bazın tuzu (BHCl) | [H₃O⁺] ≈ √((Kw/Kb)·C) |
| Amfiprotik tür (NaHA) | pH ≈ (pKa₁ + pKa₂)/2 |

Tuz çözeltilerinde yalnız zayıf bir asit ya da bazın eşlenik iyonu hidrolize uğrar; kuvvetli asit ve bazların eşlenik iyonları (Cl⁻, NO₃⁻, Na⁺, K⁺) nötrdür. Zayıf asit-zayıf baz tuzlarında Ka ile Kb karşılaştırılır.

**Çok protonlu asitler:** Ka₁ ≫ Ka₂ ise pH yalnız birinci basamaktan hesaplanır ve iki değerlikli anyonun derişimi yaklaşık Ka₂'ye eşittir. Zayıf asit seyreltildikçe iyonlaşma yüzdesi artar, ancak [H₃O⁺] azalır.

:::ornek Örnek 6 — Tuz çözeltisinin pH'ı
0,10 M NH₄Cl çözeltisinin pH değeri yaklaşık kaçtır? (NH₄⁺ için Ka = 5,6·10⁻¹⁰)

A) 1,00
B) 4,63
C) 5,13
D) 7,00
E) 8,87
---
NH₄⁺ zayıf bir asittir: [H₃O⁺] ≈ √(5,6·10⁻¹⁰ · 0,10) ≈ 7,5·10⁻⁶ M ve pH ≈ 5,13'tür. 7,00 seçeneği tuzların nötr olduğu yanılgısını, 8,87 ise çözeltiyi bazik sanmayı yansıtır. 1,00, NH₄Cl'yi kuvvetli asit gibi düşünmekten doğar. Aynı derişimdeki asetat çözeltisinin pH'ının 8,87 olması iki iyonun simetrik davranışını gösterir. **Doğru cevap: C.**
:::

**Sınav ipucu:** pH sorusunda önce çözeltide baskın türü belirleyin (kuvvetli asit, zayıf asit, eşlenik baz, tampon, amfiprotik); doğru formül seçildiğinde işlem tek satıra iner.

## 6. Tampon Çözeltiler

Tampon, zayıf bir asit ile eşlenik bazının (ya da zayıf bir baz ile eşlenik asidinin) karışımıdır; az miktarda asit ya da baz eklendiğinde pH'ı küçük ölçüde değişir. Eklenen H₃O⁺ eşlenik bazla, eklenen OH⁻ zayıf asitle tepkimeye girer. pH **Henderson-Hasselbalch eşitliğiyle** hesaplanır:

pH = pKa + log([A⁻]/[HA])

Eşitlikte mol oranı da kullanılabilir, çünkü iki bileşen aynı hacimdedir. Tampon hazırlamanın iki yolu vardır: zayıf asit ile tuzunu karıştırmak ya da zayıf asidin bir kısmını kuvvetli bazla nötrleştirmek.

**Tampon kapasitesi**, pH'ı bir birim değiştirmek için gereken asit ya da baz miktarıdır; bileşen derişimleri arttıkça ve [A⁻]/[HA] oranı 1'e yaklaştıkça büyür. Etkin tampon aralığı pKa ± 1'dir. Tampon seyreltildiğinde oran değişmediği için pH yaklaşık sabit kalır, ama kapasite düşer. Kan, H₂CO₃/HCO₃⁻ ve H₂PO₄⁻/HPO₄²⁻ çiftleriyle pH 7,4 civarında tamponlanır.

:::ornek Örnek 7 — Kuvvetli bazla tampon hazırlama
0,20 mol asetik asit içeren çözeltiye pH'ın 5,04 olması için kaç mol NaOH eklenmelidir? (pKa = 4,74; hacim değişimi önemsizdir)

A) 0,050
B) 0,067
C) 0,10
D) 0,13
E) 0,20
---
pH − pKa = 0,30 olduğundan [A⁻]/[HA] = 10⁰·³⁰ ≈ 2'dir. Eklenen n mol NaOH, n mol A⁻ oluşturur ve 0,20 − n mol HA bırakır: n/(0,20 − n) = 2 eşitliğinden n ≈ 0,13 mol bulunur. 0,067 oranı ters almaktan, 0,10 ise yarı nötrleştirmeyi (pH = pKa) seçmekten gelir; 0,20 mol eklenirse tampon kalmaz, yalnız asetat çözeltisi oluşur. **Doğru cevap: D.**
:::

:::dikkat Sık yapılan hata
Henderson-Hasselbalch eşitliğinde oran her zaman eşlenik baz/asit biçimindedir. Asit fazlaysa pH pKa'dan küçük, baz fazlaysa büyük çıkmalıdır; bu denetim oran ters alındığında hatayı hemen gösterir. Tampona kuvvetli asit ya da baz eklendiğinde önce stokiyometrik tepkime tamamlanır, ardından yeni mol oranı eşitliğe konur.
:::

**Sınav ipucu:** Tampon sorularında derişim yerine mol sayısıyla çalışmak hacim hesaplarını gereksiz kılar; eklenen asit ya da bazı önce "tamamen tepkimeye girer" kabul edip yeni mol sayılarını bulun.

## 7. Nötrleşme Titrasyonları ve Titrasyon Eğrileri

Titrasyon eğrisi, eklenen titrant hacmine karşı pH grafiğidir. Hesap dört bölgede yapılır: başlangıç, eşdeğerlik öncesi, eşdeğerlik noktası ve eşdeğerlik sonrası.

| Titrasyon türü | Eşdeğerlik pH'ı | Uygun indikatör |
|---|---|---|
| Kuvvetli asit - kuvvetli baz | 7,00 | Fenolftalein, bromtimol mavisi, metil kırmızısı |
| Zayıf asit - kuvvetli baz | > 7 | Fenolftalein |
| Zayıf baz - kuvvetli asit | < 7 | Metil kırmızısı, metil oranj |

Zayıf asit titrasyonunda eşdeğerlik öncesi bölge bir tampondur; **yarı eşdeğerlik noktasında pH = pKa** olur. Asit zayıfladıkça ve derişim azaldıkça eşdeğerlik çevresindeki dik bölge kısalır; Ka·C yaklaşık 10⁻⁸'in altına inerse sulu ortamda belirgin bir dönüm noktası gözlenmez. Çok protonlu asitlerde pKa'lar arasında yeterli fark (yaklaşık 4 birim) varsa birden çok eşdeğerlik noktası görülür; H₃PO₄ suda iki belirgin dönüm noktası verir.

**İndikatör seçimi:** HIn ⇌ H⁺ + In⁻ dengesinde renk değişimi pH ≈ pK(In) ± 1 aralığında gözlenir. Bu aralık eşdeğerlik noktasındaki dik sıçramanın içinde kalmalıdır.

:::ornek Örnek 8 — Titrasyon eğrisi üzerinde nokta
50,0 mL 0,100 M HA (pKa = 4,74) çözeltisine 0,100 M NaOH'tan 10,0 mL ekleniyor. Çözeltinin pH'ı yaklaşık kaçtır?

A) 2,87
B) 4,14
C) 4,74
D) 5,34
E) 8,72
---
Başlangıçta 5,00 mmol HA vardır; 1,00 mmol OH⁻ eklenince 4,00 mmol HA ve 1,00 mmol A⁻ oluşur. pH = 4,74 + log(1,00/4,00) = 4,74 − 0,60 ≈ 4,14'tür. 5,34 oranı ters almaktan, 4,74 yarı eşdeğerlik noktasıyla (25,0 mL) karıştırmaktan doğar. 2,87 başlangıç pH'ı, 8,72 ise eşdeğerlik noktası pH'ıdır. **Doğru cevap: B.**
:::

:::ornek Örnek 9 — İndikatör seçimi ve eğri yorumu
Bir öğrenci 0,1 M bir zayıf bazı 0,1 M HCl ile titre ediyor ve indikatör olarak fenolftalein kullanıyor. Öğrencinin bulacağı sonuç için aşağıdakilerden hangisi doğrudur?

A) Fenolftalein rengini eşdeğerlik noktasında değiştirir; sonuç doğrudur.
B) Fenolftalein eşdeğerlik noktasından önce renksizleşir; harcanan asit hacmi gerçekte olduğundan küçük bulunur.
C) Fenolftalein hiç renk değiştirmez.
D) Fenolftalein eşdeğerlik noktasından sonra renk değiştirir; harcanan hacim büyük bulunur.
E) İndikatör seçimi titrasyon sonucunu etkilemez.
---
Zayıf baz-kuvvetli asit titrasyonunda eşdeğerlik pH'ı yaklaşık 5'tir. Fenolftaleinin dönüm aralığı pH 8,3–10,0 olduğundan, çözelti henüz tamponlu bölgedeyken pH 8'in altına iner ve indikatör renksizleşir. Titrasyon erken durdurulur, harcanan asit hacmi ve bazın hesaplanan derişimi küçük çıkar. Doğru seçim metil kırmızısıdır. **Doğru cevap: B.**
:::

**Sınav ipucu:** Titrasyon eğrisi sorularında önce kaç mmol asit ve baz bulunduğunu yazın, sonra hangi bölgede olduğunuzu belirleyin; her bölgenin hesap yöntemi farklıdır.

## 8. Çözünürlük Dengesi ve Çökelme

Az çözünen AₘBₙ tuzu için AₘBₙ(k) ⇌ mAⁿ⁺ + nBᵐ⁻ dengesinin sabiti çözünürlük çarpımıdır: Kçç = [Aⁿ⁺]ᵐ[Bᵐ⁻]ⁿ. Molar çözünürlük s ile ilişki tuzun türüne bağlıdır:

| Tuz türü | Kçç–s ilişkisi | Örnek |
|---|---|---|
| AB | Kçç = s² | AgCl, BaSO₄ |
| AB₂ / A₂B | Kçç = 4s³ | CaF₂, Ag₂CrO₄ |
| AB₃ / A₃B | Kçç = 27s⁴ | Fe(OH)₃, Ag₃PO₄ |
| A₃B₂ | Kçç = 108s⁵ | Ca₃(PO₄)₂ |

**Ortak iyon etkisi:** Tuzun iyonlarından birini içeren çözeltide çözünürlük azalır. **Çökelme ölçütü:** İyonlar çarpımı Q > Kçç ise çökelme olur, Q < Kçç ise çözelti doymamıştır. Karıştırma sorularında önce seyreltme hesaba katılmalıdır.

**pH etkisi:** Anyonu zayıf asidin eşlenik bazı olan tuzlar (OH⁻, F⁻, CO₃²⁻, S²⁻, PO₄³⁻) asidik ortamda daha çok çözünür. Hidroksitlerin çözünürlüğü pH'a doğrudan bağlıdır: s = Kçç/[OH⁻]ⁿ. **Seçimli çöktürme:** Aynı çöktürücüyle çöken iyonlardan, çökmesi için en az çöktürücü gerektiren önce çöker; nitel analizdeki grup ayırmaları bu ilkeye dayanır.

:::ornek Örnek 10 — pH'tan Kçç bulma
Mg(OH)₂ ile doyurulmuş bir sulu çözeltinin pH'ı 10,52 olarak ölçülüyor. Mg(OH)₂'nin Kçç değeri yaklaşık kaçtır?

A) 1,1·10⁻⁷
B) 5,5·10⁻⁸
C) 3,6·10⁻¹¹
D) 1,8·10⁻¹¹
E) 4,5·10⁻¹²
---
pOH = 14,00 − 10,52 = 3,48 ve [OH⁻] = 10⁻³·⁴⁸ ≈ 3,3·10⁻⁴ M'dir. Her Mg(OH)₂ iki OH⁻ verdiğinden [Mg²⁺] = 1,65·10⁻⁴ M'dir. Kçç = [Mg²⁺][OH⁻]² = 1,65·10⁻⁴ · (3,3·10⁻⁴)² ≈ 1,8·10⁻¹¹ bulunur. [Mg²⁺]'yı [OH⁻]'ye eşit almak 3,6·10⁻¹¹, karesini almamak 5,5·10⁻⁸ verir. **Doğru cevap: D.**
:::

:::ornek Örnek 11 — Karıştırmada çökelme
100 mL 0,010 M BaCl₂ çözeltisi ile 100 mL 0,0020 M Na₂SO₄ çözeltisi karıştırılıyor. BaSO₄ için Kçç = 1,1·10⁻¹⁰ olduğuna göre aşağıdakilerden hangisi doğrudur?

A) Q = 2,0·10⁻⁵ olup çökelme olmaz.
B) Q = 5,0·10⁻⁶ > Kçç olduğundan BaSO₄ çöker.
C) Q = 5,0·10⁻⁶ < Kçç olduğundan çözelti doymamıştır.
D) Q = Kçç olduğundan çözelti tam doygundur.
E) Na⁺ ve Cl⁻ iyonları NaCl olarak çöker.
---
Hacim iki katına çıktığı için derişimler yarıya iner: [Ba²⁺] = 5,0·10⁻³ M, [SO₄²⁻] = 1,0·10⁻³ M. Q = 5,0·10⁻³ · 1,0·10⁻³ = 5,0·10⁻⁶ olup Kçç'den çok büyüktür; BaSO₄ çöker. Seyreltme ihmal edilirse Q = 2,0·10⁻⁵ bulunur, ama sonuç yine çökelmedir. NaCl suda çok çözünür. **Doğru cevap: B.**
:::

**Sınav ipucu:** Kçç sorularında tuz türüne göre s bağıntısını yazın ve "farklı stokiyometrili tuzlarda Kçç doğrudan karşılaştırılamaz" ilkesini hatırlayın; bu, öncüllü soruların klasik tuzağıdır.

## 9. Kompleks İyon Dengeleri, Aktiflik ve Sistematik Çözüm

### Kompleks oluşumu

Metal iyonu (Lewis asidi) ile ligandlar (Lewis bazı) arasında kompleks oluşur. Basamak oluşum sabitleri K₁, K₂ … ve toplam oluşum sabiti βₙ = K₁·K₂·…·Kₙ ile tanımlanır; ayrışma (kararsızlık) sabiti oluşum sabitinin tersidir. Kompleks oluşumu az çözünen tuzların çözünürlüğünü artırır: AgCl'nin amonyakta, AgBr'nin tiyosülfatta (fotoğrafçılıkta sabitleme) çözünmesi bunun örnekleridir. Bu tür problemlerde toplam K = Kçç·Koluşum yazılır.

**Amfoter hidroksitler** (Al(OH)₃, Zn(OH)₂, Cr(OH)₃) hem asitte hem de fazla bazda hidrokso kompleksleri oluşturarak çözünür; nitel analizde Al³⁺ ve Zn²⁺'yi Fe³⁺'ten ayırmak için kullanılır.

### EDTA

EDTA (H₄Y) altı dişli bir şelat ligandıdır ve metal iyonlarıyla yükten bağımsız olarak 1:1 kompleks oluşturur. Kompleksleşen tür Y⁴⁻'tür; bunun toplam EDTA içindeki kesri α₄ pH ile artar. **Koşullu oluşum sabiti** K' = α₄·Kf'dir. Titrasyonlar genellikle pH 10 amonyak tamponunda yapılır; Eriokrom siyahı T gibi metal indikatörleri kullanılır.

:::ornek Örnek 12 — Serbest metal iyonu derişimi
0,010 M AgNO₃ ve 1,0 M NH₃ içeren bir çözeltide serbest Ag⁺ derişimi yaklaşık kaç mol/L'dir? (Ag(NH₃)₂⁺ için Koluşum = 1,7·10⁷)

A) 6,1·10⁻¹⁰
B) 5,9·10⁻¹⁰
C) 6,1·10⁻⁸
D) 1,7·10⁻⁵
E) 0,010
---
Koluşum çok büyük ve NH₃ fazla olduğundan Ag⁺'nın neredeyse tamamı kompleksleşir: [Ag(NH₃)₂⁺] ≈ 0,010 M, [NH₃] ≈ 1,0 − 0,020 = 0,98 M. [Ag⁺] = 0,010/(1,7·10⁷ · 0,98²) ≈ 6,1·10⁻¹⁰ M bulunur. Tüketilen amonyağı ihmal etmek yaklaşık 5,9·10⁻¹⁰ verir ve fark küçüktür; asıl hata serbest Ag⁺'yı 0,010 M kabul etmektir. **Doğru cevap: A.**
:::

### Aktiflik ve iyonik şiddet

Gerçek çözeltilerde iyonlar iyon atmosferleriyle çevrilidir; denge sabitleri derişim yerine aktiflikle (a = γ·c) yazılmalıdır. İyonik şiddet μ = ½ Σ cᵢ·zᵢ² ile hesaplanır. Debye-Hückel kuramına göre iyonik şiddet arttıkça ve iyon yükü büyüdükçe aktiflik katsayısı düşer. Bunun sonucu **tuz (elektrolit) etkisidir**: ortak iyon içermeyen bir elektrolit, az çözünen tuzların çözünürlüğünü ve zayıf asitlerin iyonlaşmasını artırır.

### Sistematik yöntem

Karmaşık denge problemleri şu adımlarla çözülür: tepkimeleri yaz, denge ifadelerini yaz, **kütle denkliği** (analitik derişim tüm türlerin toplamıdır) ve **yük denkliği** (Σ pozitif yük = Σ negatif yük; derişimler yük büyüklüğüyle çarpılır) eşitliklerini kur, bilinmeyen sayısı kadar eşitlik olduğunu denetle, uygun yaklaşımlarla çöz.

:::ornek Örnek 13 — Koşullu oluşum sabiti
CaY²⁻ kompleksinin oluşum sabiti 5,0·10¹⁰'dur. pH 10'da EDTA'nın Y⁴⁻ kesri α₄ = 0,35 ise koşullu oluşum sabiti kaçtır?

A) 1,4·10¹¹
B) 5,0·10¹⁰
C) 1,8·10¹⁰
D) 7,0·10⁻¹²
E) 1,8·10⁹
---
K' = α₄·Kf = 0,35 · 5,0·10¹⁰ = 1,75·10¹⁰ ≈ 1,8·10¹⁰ bulunur. Bölme yapmak 1,4·10¹¹ verir; α₄ 1'den küçük olduğu için koşullu sabit gerçek sabitten büyük olamaz. Değerin hâlâ çok büyük olması, pH 10'da kalsiyum titrasyonunun keskin dönüm noktası vereceğini gösterir. Daha düşük pH'ta α₄ hızla küçülür. **Doğru cevap: C.**
:::

**Sınav ipucu:** Kompleks sorularında "ligant fazla ve K çok büyük" ifadesini görünce metalin tamamen kompleksleştiğini kabul edin, sonra serbest iyon derişimini oluşum sabiti ifadesinden geri hesaplayın.

## 10. Alan Eğitimi: Denge ve Asit-Baz Yanılgıları

Denge ve asit-baz konuları soyut, matematiksel ve tanecik düzeyinde düşünmeyi gerektirdiği için kavram yanılgılarının yoğun olduğu konulardır. Alanyazında (Hackling ve Garnett, 1985; Banerjee, 1991) sık bildirilen yanılgılar:

- Dengede tepkimeler durur; girenlerle ürünlerin derişimleri eşittir.
- Le Chatelier ilkesi her durumda uygulanır; dengeye eklenen katı dengeyi kaydırır.
- Katalizör ürün verimini artırır; sıcaklık artışı her zaman ileri tepkimeyi hızlandırır ama geri tepkimeyi yavaşlatır.
- Kuvvetli asit derişik asittir; tuzların sulu çözeltileri nötrdür; nötrleşmede pH her zaman 7'dir.
- Tamponun pH'ı hiç değişmez; Kçç'si küçük olan tuz her zaman daha az çözünür.

Önerilen öğretim yaklaşımları: dinamik dengeyi canlandırmalar ve benzetmelerle (iki kap arasında su aktarma, izotop etiketleme) görünür kılmak; tahmin-gözlem-açıklama (TGA) etkinlikleri; mikro ölçekli titrasyon deneyleri ve pH metre verileriyle titrasyon eğrisi çizdirmek; kavram karikatürleri ve iki aşamalı tanı testleri. Johnstone'un üç düzeyine uygun olarak makroskobik gözlem (renk değişimi), tanecik çizimi ve sembolik gösterim (K ifadesi) birlikte kullanılmalıdır.

:::ornek Örnek 14 — Vaka analizi
Bir öğretmen, Fe³⁺ + SCN⁻ ⇌ FeSCN²⁺ dengesindeki renk değişimlerini kullanarak Le Chatelier ilkesini öğretiyor. Öğrenciler önce dengeye SCN⁻ eklenirse ne olacağını tahmin edip gerekçesini yazıyor, ardından deneyi yapıp gözlemlerini tahminleriyle karşılaştırıyor. Öğretmenin kullandığı strateji aşağıdakilerden hangisidir?

A) Düz anlatım
B) Tahmin-gözlem-açıklama
C) Beyin fırtınası
D) Gösterip yaptırma
E) Altı şapka tekniği
---
Öğrencilerin önce tahminde bulunup gerekçelendirmesi, sonra gözlem yapması ve tahminle gözlem arasındaki farkı açıklaması tahmin-gözlem-açıklama (TGA) stratejisinin üç aşamasıdır. Strateji, tahminle çelişen gözlem aracılığıyla bilişsel çatışma yaratarak kavramsal değişimi destekler. Gösterip yaptırma beceri öğretimine, beyin fırtınası fikir üretmeye, altı şapka ise farklı bakış açılarıyla düşünmeye yöneliktir. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata
Alan eğitimi sorularında kavram yanılgısı ile bilgi eksikliği karıştırılmamalıdır. Yanılgı, öğrencinin tutarlı ama bilimsel olarak yanlış bir açıklamaya sahip olmasıdır ve tanımı tekrarlamakla düzelmez. Doğru seçenek genellikle öğrencinin düşüncesini açığa çıkaran (tahmin, çizim) ve onu sınayan (deney, veri) etkinliği içerir.
:::

**Sınav ipucu:** Vaka sorularında stratejinin aşamalarını metinde arayın: tahmin + gerekçe + gözlem + açıklama TGA'dır; yanılgının adı soruluyorsa öğrencinin cümlesindeki anahtar kelimeyi (durur, eşittir, hiç değişmez) yakalayın.

## 11. Özet Tablo ve Akılda Kalsın

| Konu | Anahtar bağıntı ya da ölçüt |
|---|---|
| Denge sabiti | Kp = Kc(RT)^Δn; ters tepkime 1/K, n katı Kⁿ |
| Yön | Q < K ileri, Q > K geri |
| Termodinamik | ΔG° = −RT lnK; van't Hoff eşitliği |
| Zayıf asit | [H₃O⁺] ≈ √(Ka·C); %5 kuralını denetle |
| Tampon | pH = pKa + log([A⁻]/[HA]); aralık pKa ± 1 |
| Titrasyon | Yarı eşdeğerlikte pH = pKa; eşdeğerlik pH'ı tuzun türüne bağlı |
| Çözünürlük | AB: s = √Kçç; AB₂: s = (Kçç/4)^(1/3) |
| Çökelme | Q > Kçç ise çökelme |
| Kompleks | K(toplam) = Kçç·Koluşum; K' = α₄·Kf |
| Aktiflik | μ = ½Σcz²; iyonik şiddet artınca çözünürlük artar |

:::akilda Akılda kalsın
- Denge dinamiktir; derişimler sabittir ama eşit değildir.
- K yalnız sıcaklıkla değişir; katalizör, basınç, hacim ve derişim K'yı değiştirmez.
- Zayıf asidin seyreltilmesi iyonlaşma yüzdesini artırır, [H₃O⁺]'yı azaltır.
- Tampon kapasitesi pH = pKa'da en büyüktür; seyreltme pH'ı değil kapasiteyi azaltır.
- Zayıf asit-kuvvetli baz titrasyonunda fenolftalein, zayıf baz-kuvvetli asitte metil kırmızısı kullanılır.
- Kçç küçük diye tuz daha az çözünür denemez; stokiyometriye bakılır.
- Ortak iyon çözünürlüğü azaltır; asit (zayıf asit anyonlarında), kompleks oluşumu ve tuz etkisi artırır.
:::

**Sınav ipucu:** Bu tabloyu her çalışmanın sonunda kendiniz doldurun; sınavda formül değil formülün hangi durumda geçerli olduğu sorulur.

## 12. Sınava hazırlık: soru tipleri ve stratejiler

Bu konudan ÖABT'de gelen sorular şu kalıplarda toplanır:

- **Hesaplama soruları:** Kc-Kp dönüşümü, değişim tablosu, pH (zayıf asit, tuz, tampon, titrasyon noktaları), Kçç-çözünürlük, çökelme kontrolü, kompleksle çözünürlük. Sayısal seçenekler genellikle küçükten büyüğe sıralanır; çeldiriciler pOH-pH karışıklığından, oranı ters almaktan, seyreltmeyi ya da katsayıyı unutmaktan üretilir.
- **Öncüllü sorular:** Le Chatelier etkileri, tampon özellikleri, çözünürlüğü asitten etkilenen tuzlar, Kçç karşılaştırmaları.
- **Grafik ve veri yorumu:** Titrasyon eğrisinden pKa okuma, indikatör seçimi, lnK-1/T grafiğinden ΔH° işareti, dağılım diyagramından baskın tür belirleme.
- **Kavramsal "hangisi yanlıştır" soruları:** Seviyeleme etkisi, tuz etkisi, aktiflik, yük denkliği.
- **Alan eğitimi:** Yanılgı tanılama, TGA ve bilişsel çatışma etkinlikleri, laboratuvar etkinliği seçimi.

### Strateji önerileri

- Her pH sorusunda önce "çözeltide ne var?" sorusunu yanıtlayın; stokiyometrik tepkimeyi tamamlamadan denge hesabına geçmeyin.
- Sonucun mantığını denetleyin: asit çözeltisinin pH'ı 7'nin üstünde olamaz, ekzotermik tepkimede sıcaklık artınca K büyüyemez, koşullu sabit gerçek sabitten büyük olamaz.
- Logaritma için kısa tablolar ezberleyin: log 2 ≈ 0,30, log 3 ≈ 0,48, log 5 ≈ 0,70; bu değerler seçenekler arasındaki farkları hızla görmenizi sağlar.

**Sınav ipucu:** Denge sorularında zaman kaybının ana nedeni gereksiz tam çözümdür; önce yaklaşımla çözüp x/C oranını denetlemek çoğu soruda yeterlidir.

:::dayanak Kaynak ve dayanak
Bu anlatım; Petrucci, Herring, Madura ve Bissonnette, Genel Kimya: İlkeler ve Modern Uygulamalar (kimyasal denge, asitler ve bazlar, sulu çözelti dengelerinin diğer yönleri, çözünürlük ve kompleks iyon dengeleri bölümleri) ile Skoog, West, Holler ve Crouch, Analitik Kimyanın Temelleri (sulu çözeltiler ve kimyasal denge, elektrolitlerin dengeye etkisi, sistematik denge çözümü, nötrleşme ve kompleksleşme titrasyonları bölümleri) esas alınarak hazırlanmıştır. Ka, Kb, Kçç ve oluşum sabitleri ders kitabı tablolarından yuvarlanarak alınmıştır; kaynaklar arasında küçük farklar olabilir. Alan eğitimi bölümü Hackling ve Garnett (1985) ve Banerjee (1991) çalışmaları ile Johnstone'un kimyanın üç düzeyi yaklaşımına dayanır. Kapsam ÖSYM ÖABT Kimya testinin alan bilgisi ve alan eğitimi bölümlerine göre belirlenmiştir. Örneklerin tamamı özgündür; sayısal sonuçlar hesaplanarak denetlenmiştir.
:::
