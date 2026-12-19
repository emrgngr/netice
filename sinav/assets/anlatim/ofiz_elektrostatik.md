:::bilgi Bu konuda neler öğreneceksiniz?
- Elektrik yükünün özelliklerini, Coulomb yasasını ve kuvvetlerin vektörel toplanmasını
- Noktasal yük, dipol ve sürekli yük dağılımlarının elektrik alanını
- Elektrik akısını ve Gauss yasasının küresel, silindirik ve düzlemsel simetrilere uygulanmasını
- Elektrostatik dengedeki iletkenlerin özelliklerini
- Elektrik potansiyelini, potansiyel enerjiyi ve alan ile potansiyel arasındaki E = −∇V ilişkisini
- Sığayı, sığaç bağlamalarını, depolanan enerjiyi ve dielektriklerin etkisini
- Akım, sürüklenme hızı, direnç, özdirenç ve Ohm yasasını
- Doğru akım devrelerini, Kirchhoff kurallarını, iç direnci ve güç aktarımını
- RC devrelerinde dolma ve boşalmayı
- Basit elektrik devreleriyle ilgili kavram yanılgılarını ve öğretim stratejilerini
:::

Elektrostatik ve doğru akım devreleri, ÖABT Fizik testinin elektrik ve manyetizma bölümünün temelidir. Bu bölümden gelen sorular iki ana gruba ayrılır: Gauss yasası, potansiyel ve sığaç gibi lisans düzeyinde işlem gerektiren sorular ile "hangisi değişmez", "hangileri doğrudur" biçiminde kavramsal karşılaştırma soruları. Alan eğitimi sorularında ise basit devrelerle ilgili kavram yanılgıları sıkça kullanılır. Bu anlatım lisans Genel Fizik II düzeyindedir (Serway-Jewett, Halliday-Resnick-Walker, Young-Freedman). Aksi belirtilmedikçe k = 1/(4πε₀) = 9×10⁹ N·m²/C², ε₀ = 8,85×10⁻¹² C²/N·m² ve e = 1,6×10⁻¹⁹ C alınacaktır.

## 1. Elektrik Yükü ve Coulomb Yasası

Elektrik yükü maddenin temel bir özelliğidir ve iki türü vardır: pozitif ve negatif. Aynı işaretli yükler birbirini iter, zıt işaretli yükler çeker. Yükün iki temel özelliği sınavlarda sıkça yoklanır:

- **Kuantumluluk:** Serbest hâlde gözlenen her yük temel yükün tam katıdır: q = n·e. Bir cisim ancak elektron alıp vererek yüklenir.
- **Korunum:** Yalıtılmış bir sistemin net yükü değişmez. Sürtünmeyle yükleme yük üretmez, yalnız yükü bir cisimden diğerine aktarır.

Maddeler yük taşıyıcılarının hareket serbestliğine göre iletken, yalıtkan ve yarı iletken olarak ayrılır. Yükleme üç yolla yapılır: sürtünme, dokunma ve etki (indüksiyon). Etkiyle yüklemede yüklü cisim iletkene dokunmaz; iletken topraklanıp bağlantı kesilirse iletkende yaklaştırılan cisme zıt işaretli yük kalır. Dokunmayla yüklemede ise yük, yüklü cisimle aynı işaretlidir.

**Coulomb yasası** iki noktasal yük arasındaki kuvveti verir:

F = k·∣q₁∣∣q₂∣/r²

Kuvvet iki yükü birleştiren doğru boyuncadır. Birden fazla yük varsa **süperpozisyon ilkesi** geçerlidir: bir yüke etkiyen net kuvvet, diğer yüklerin her birinin tek başına uyguladığı kuvvetlerin vektörel toplamıdır. Newton'un üçüncü yasası gereği q₁'in q₂'ye uyguladığı kuvvet, q₂'nin q₁'e uyguladığı kuvvete eşit büyüklükte ve zıt yönlüdür; büyük yükün daha büyük kuvvet uyguladığı düşüncesi yanlıştır.

:::ornek Örnek 1 — Vektörel kuvvet toplamı
Dik koordinat sisteminde başlangıç noktasına q₁ = +3 μC, (0,3 m; 0) noktasına q₂ = −4 μC ve (0; 0,3 m) noktasına q₃ = +4 μC yük yerleştiriliyor. q₁'e etkiyen net elektriksel kuvvetin büyüklüğü yaklaşık kaç N'dir?

A) 0
B) 1,2
C) 1,7
D) 2,4
E) 3,4
---
q₂ zıt işaretli olduğundan q₁'i +x yönünde çeker: F₁₂ = 9×10⁹·3×10⁻⁶·4×10⁻⁶/0,09 = 1,2 N. q₃ aynı işaretli olduğundan q₁'i −y yönünde iter: F₁₃ = 1,2 N. İki kuvvet dik olduğundan bileşke F = √(1,2² + 1,2²) = 1,2√2 ≈ 1,7 N olur.

2,4 N kuvvetleri skaler toplamaktır; 0 ise q₂ ile q₃'ün zıt işaretli olduğuna bakıp kuvvetlerin birbirini götürdüğünü sanmaktır. Kuvvetlerin yönleri, yüklerin işaretlerine göre tek tek belirlenmelidir. **Doğru cevap: C.**
:::

**Sınav ipucu:** Coulomb sorularında önce her kuvvetin yönünü bir şekil üzerinde çizin, büyüklüğü işaretsiz yüklerle hesaplayın; bileşenlere ayırarak toplayın. Denge noktası sorularında aynı işaretli yükler için nokta yüklerin arasında ve küçük yüke yakındır, zıt işaretli yükler için ise dışarıda ve küçük yüke yakındır.

## 2. Elektrik Alan ve Sürekli Yük Dağılımları

Bir noktadaki **elektrik alan**, oraya konan küçük pozitif deneme yükünün birim yük başına hissettiği kuvvettir: E = F/q₀. Birimi N/C ya da V/m'dir. Noktasal yükün alanı E = kq/r²'dir ve pozitif yükten dışa, negatif yüke doğru yönelir. Alan da süperpozisyonla toplanır.

**Alan çizgileri** pozitif yükten çıkar, negatif yükte biter; hiçbir zaman kesişmez; sık oldukları yerde alan büyüktür. Bir noktada çizginin teğeti alanın yönünü verir. Alan çizgisi, serbest bırakılan bir yükün yörüngesi değildir; yük ilk anda çizgiye teğet hızlanır, ancak çizgi eğriyse yük çizgiyi izlemez. Bu ayrım, alan eğitiminde sık yoklanan bir kavram yanılgısıdır.

### Elektrik dipolü

Aralarında d uzaklığı bulunan +q ve −q yüklerinden oluşan sistem dipoldür; dipol momenti p = q·d olup negatiften pozitife doğru yönelir. Dipolden uzakta alan 1/r³ ile azalır; eksen üzerinde E = 2kp/r³, dik orta düzlemde E = kp/r³'tür. Düzgün bir alanda dipole etkiyen net kuvvet sıfırdır; ancak tork τ = p × E (büyüklüğü pE·sinθ) ve potansiyel enerji U = −p·E = −pE·cosθ'dır. Dipol, momenti alan yönündeyken kararlı dengededir.

### Sürekli yük dağılımları

Yük bir çubuk, halka, disk ya da hacim üzerine yayılmışsa küçük parçalara ayrılır: dE = k·dq/r² ve E = ∫dE. Yoğunluklar şöyle tanımlanır: çizgisel λ = dq/dl, yüzeysel σ = dq/dA, hacimsel ρ = dq/dV. Simetri, bileşenlerin bir kısmını sıfırlar; örneğin halkanın ekseni üzerinde dik bileşenler birbirini götürür.

| Dağılım | Alan |
|---|---|
| Halka, eksen üzerinde x uzaklıkta | E = kQx/(x² + R²)^(3/2) |
| Sonsuz çizgi yükü | E = 2kλ/r = λ/(2πε₀r) |
| Sonsuz düzlem (yalıtkan levha) | E = σ/(2ε₀) |
| İletken yüzeyin hemen dışı | E = σ/ε₀ |
| Dipol (eksen, uzak) | E = 2kp/r³ |

:::ornek Örnek 2 — Halkanın eksen üzerindeki alanı
Yarıçapı 0,3 m olan ince bir halkaya düzgün dağılmış 10 nC yük vardır. Halkanın merkezinden eksen boyunca 0,4 m uzaklıktaki noktada elektrik alanın büyüklüğü kaç N/C'dir?

A) 0
B) 288
C) 360
D) 450
E) 562,5
---
Halkanın her parçası noktaya r = √(0,3² + 0,4²) = 0,5 m uzaklıktadır. Eksene dik bileşenler simetri nedeniyle birbirini götürür; yalnız eksen bileşenleri (cosθ = x/r çarpanıyla) toplanır: E = kQx/r³ = 9×10⁹·10⁻⁸·0,4/0,125 = 288 N/C.

360 N/C, cosθ çarpanını unutup kQ/r² almaktır; 562,5 N/C ise halkayı merkezdeki noktasal yük gibi düşünüp kQ/x² yazmaktır. Alan sıfır değildir; sıfır olan, halkanın tam merkezindeki alandır. x ≫ R olduğunda sonuç kQ/x²'ye yaklaşır. **Doğru cevap: B.**
:::

**Sınav ipucu:** Sürekli dağılım sorularında önce simetriyle hangi bileşenin sıfırlandığını belirleyin; sonra sınır durumlarını (x → 0, x ≫ R) kontrol ederek şıkları eleyin. Doğru ifade uzakta noktasal yük sonucuna dönüşmelidir.

## 3. Gauss Yasası ve İletkenler

**Elektrik akısı** bir yüzeyden geçen alan çizgilerinin ölçüsüdür: Φ = ∫E·dA. Düzgün alanda düz bir yüzey için Φ = EA·cosθ; θ, alan ile yüzey normali arasındaki açıdır. Kapalı yüzeylerde normal dışarı doğru alınır; dışarı çıkan akı pozitif, içeri giren akı negatiftir.

**Gauss yasası**, kapalı bir yüzeyden geçen net akının yüzeyin kuşattığı net yüke eşit olduğunu söyler:

∮E·dA = q_iç/ε₀

Yasa her zaman geçerlidir; ancak alanı hesaplamak için E'nin yüzey üzerinde sabit büyüklükte ve yüzeye dik (ya da paralel) olması gerekir. Bu yüzden yalnız üç simetride pratik bir araçtır: küresel (Gauss küresi), silindirik (eş eksenli silindir) ve düzlemsel ("hap kutusu" silindir).

| Simetri | Gauss yüzeyi | Sonuç |
|---|---|---|
| Noktasal yük, küresel kabuk (dışarıda) | Eş merkezli küre | E = kQ/r² |
| Düzgün yüklü yalıtkan dolu küre (içeride) | Eş merkezli küre | E = kQr/R³ |
| İnce küresel kabuk (içeride) | Eş merkezli küre | E = 0 |
| Sonsuz çizgi / silindir (dışarıda) | Eş eksenli silindir | E = 2kλ/r |
| Sonsuz levha | Hap kutusu | E = σ/2ε₀ |

:::dikkat Sık yapılan hata
"Gauss yüzeyi üzerindeki alan yalnız içerideki yüklerden kaynaklanır." Bu yanlıştır. Dış yükler yüzeyin bir bölümünden girip başka bölümünden çıkan akı oluşturdukları için net akıya katkı vermez; ancak yüzey üzerindeki alanı mutlaka etkiler. Gauss yasası net akı hakkında bilgi verir; alanı ancak simetri varsa verir.
:::

### Elektrostatik dengedeki iletkenler

Bir iletkende yükler hareket etmiyorsa iletken elektrostatik dengededir. Bu durumda:

1. İletkenin içindeki elektrik alan sıfırdır.
2. Fazla yük yalnız dış yüzeyde bulunur.
3. Yüzeyin hemen dışındaki alan yüzeye diktir ve büyüklüğü σ/ε₀'dır.
4. İletkenin tamamı eş potansiyeldir; yük yoğunluğu eğrilik yarıçapının küçük olduğu sivri uçlarda büyüktür.

İçi boş bir iletkenin oyuğunda yük yoksa oyuktaki alan da sıfırdır; dışarıdaki alanlar içeri sızmaz.

:::ornek Örnek 3 — Kalın iletken kabuk
Yüksüz, kalın duvarlı iletken bir küresel kabuğun boşluğunun merkezine +q noktasal yükü yerleştiriliyor. Buna göre,

I. Kabuğun iç yüzeyinde −q yükü toplanır.
II. Kabuğun dış yüzeyinde +q yükü toplanır.
III. Kabuğun iletken duvarı içinde elektrik alan sıfırdır.

ifadelerinden hangileri doğrudur?

A) Yalnız I
B) Yalnız III
C) I ve II
D) II ve III
E) I, II ve III
---
İletken duvarın içinde dengede alan sıfırdır (III doğru). Duvar içinden geçen bir Gauss küresi sıfır net yük kuşatmalıdır; bu nedenle iç yüzeyde −q toplanır (I doğru). Kabuk başlangıçta yüksüz olduğundan yük korunumu gereği dış yüzeyde +q kalır (II doğru). Dışarıdan bakıldığında alan, merkezde +q varmış gibi kq/r²'dir.

Kabuğun alanı "perdelediği" düşüncesiyle dış yüzeyde yük olmadığını sanmak yalnız I ve III'ü seçtirir; oysa kabuk yalnız dış alanı içeriye karşı perdeler, içerideki yükün etkisini dışarıya karşı perdelemez. **Doğru cevap: E.**
:::

:::ornek Örnek 4 — Yüklü iletken kürenin potansiyeli
Yarıçapı 10 cm olan yalıtılmış bir iletken kürenin potansiyeli 9000 V'tur. Kürenin taşıdığı yük kaç nC'dir?

A) 10
B) 50
C) 100
D) 900
E) 1000
---
İletken kürenin yüzeyindeki ve içindeki potansiyel V = kQ/R'dir. Q = VR/k = 9000·0,1/(9×10⁹) = 10⁻⁷ C = 100 nC bulunur. Yüzeydeki alan E = V/R = 9×10⁴ V/m'dir.

R'yi santimetre olarak bırakmak 1000 nC, R² ile çarpmak 10 nC verir. Kürenin içinde alan sıfır olduğu hâlde potansiyelin sıfır olmadığını, yüzeydeki değere eşit olduğunu unutmayın. **Doğru cevap: C.**
:::

**Sınav ipucu:** "İçeride alan" sorularında önce cismin iletken mi yalıtkan mı olduğuna bakın: iletkende alan sıfır, düzgün yüklü yalıtkan kürede alan merkezden doğrusal artar. Grafik sorularında E(r) iletken kürede yüzeyde sıçrama, yalıtkan kürede yüzeyde tepe noktası gösterir.

## 4. Elektrik Potansiyeli ve Potansiyel Enerji

Elektrostatik kuvvet korunumludur; bu yüzden bir potansiyel enerji tanımlanabilir. **Elektrik potansiyeli** birim yük başına potansiyel enerjidir: V = U/q₀. Birimi volt (J/C) olup skalerdir. İki nokta arasındaki potansiyel farkı:

ΔV = V_B − V_A = −∫E·dl (A'dan B'ye)

Noktasal yükün potansiyeli (sonsuzda sıfır kabulüyle) V = kq/r'dir; birden çok yükün potansiyeli işaretleriyle toplanır. Elektrik alanın bir q yükü üzerinde A'dan B'ye yaptığı iş W = q(V_A − V_B) = −ΔU'dur. Pozitif yükler kendiliğinden potansiyelin azaldığı, negatif yükler arttığı yönde hareket eder.

**Alan ile potansiyel arasındaki ilişki:** E = −∇V, yani Ex = −∂V/∂x, Ey = −∂V/∂y, Ez = −∂V/∂z. Düzgün alanda V = E·d. Alan, potansiyelin en hızlı azaldığı yönü gösterir. **Eş potansiyel yüzeyler** alan çizgilerine her yerde diktir; bir eş potansiyel yüzey üzerinde yük taşımak iş gerektirmez.

**Yük sisteminin potansiyel enerjisi**, yükleri sonsuzdan getirmek için gereken toplam iştir ve her çift için bir terim içerir: U = Σ kq_iq_j/r_ij (i < j). **Elektron volt** (eV), bir temel yükün 1 V potansiyel farkı altında kazandığı enerjidir: 1 eV = 1,6×10⁻¹⁹ J.

:::ornek Örnek 5 — Enerji korunumu ile hız
Potansiyeli 2 kV olan bir noktada durgun hâlden serbest bırakılan bir proton, potansiyeli 0 V olan noktaya ulaştığında sürati yaklaşık kaç m/s olur? (m_p = 1,67×10⁻²⁷ kg)

A) 3,1×10⁵
B) 6,2×10⁵
C) 8,8×10⁵
D) 1,2×10⁶
E) 3,8×10¹¹
---
Potansiyel enerjideki azalma kinetik enerjiye dönüşür: ½mv² = qΔV. v = √(2qΔV/m) = √(2·1,6×10⁻¹⁹·2000/1,67×10⁻²⁷) = √(3,83×10¹¹) ≈ 6,2×10⁵ m/s.

3,8×10¹¹ karekökü almayı unutmaktır; 3,1×10⁵ ise ½ çarpanını yanlış yere koymaktan doğar. Proton pozitif olduğundan yüksek potansiyelden düşük potansiyele kendiliğinden hızlanır; bir elektron aynı yolu ancak dış iş yapılırsa gider. **Doğru cevap: B.**
:::

:::ornek Örnek 6 — Potansiyelden alan bulma
Bir bölgede potansiyel V(x) = 5x² − 20x (V; x metre) ile veriliyor. Hangi noktada elektrik alan sıfırdır ve x = 0 noktasında alanın yönü nedir?

A) x = 2 m; +x yönünde
B) x = 2 m; −x yönünde
C) x = 4 m; +x yönünde
D) x = 0; alan her yerde sıfır
E) x = 4 m; −x yönünde
---
Ex = −dV/dx = −(10x − 20) = 20 − 10x. Alan x = 2 m'de sıfırdır. x = 0 noktasında Ex = +20 V/m olduğundan alan +x yönündedir. Potansiyelin sıfır olduğu yer (x = 0 ve x = 4 m) ile alanın sıfır olduğu yer farklıdır; alanın sıfır olduğu yer potansiyelin ekstremum noktasıdır.

x = 4 m'yi seçmek V = 0 ile E = 0 koşulunu karıştırmaktır; −x yönünü seçmek ise eksi işareti unutmaktır. **Doğru cevap: A.**
:::

:::dikkat Sık yapılan hata
Potansiyel ile alanı aynı kurallarla toplamak. Potansiyel skalerdir ve yük işaretleriyle cebirsel toplanır; alan vektördür. Bu yüzden eşit büyüklükte +q ve −q'nun ortasında V = 0 iken E ≠ 0; iki eşit +q'nun ortasında ise E = 0 iken V ≠ 0'dır. "Alan sıfırsa potansiyel de sıfırdır" çıkarımı yanlıştır; alan sıfırsa potansiyel yalnız sabittir.
:::

**Sınav ipucu:** İş ve enerji sorularında "alanın yaptığı iş" ile "dış kuvvetin yaptığı iş" ayrımına dikkat edin; yük sabit hızla taşınıyorsa ikisi eşit büyüklükte, zıt işaretlidir. Potansiyel enerji sorularında yük çiftlerini sayarak ilerleyin: n yük için n(n − 1)/2 terim vardır.

## 5. Sığaçlar ve Dielektrikler

**Sığaç**, birbirinden yalıtılmış ve eşit büyüklükte zıt yükler taşıyan iki iletkenden oluşur. Sığa C = Q/V olarak tanımlanır; birimi farad (F = C/V). Sığa yalnız geometriye ve iletkenler arasındaki ortama bağlıdır; yükten ve gerilimden bağımsızdır.

| Sığaç türü | Sığa |
|---|---|
| Paralel levha | C = ε₀A/d |
| Küresel (iç yarıçap a, dış b) | C = 4πε₀ab/(b − a) |
| Silindirik (uzunluk L) | C = 2πε₀L/ln(b/a) |
| Yalıtılmış iletken küre | C = 4πε₀R |

**Bağlamalar:** Paralel bağlamada gerilim ortaktır ve sığalar toplanır: C = C₁ + C₂ + ... Seri bağlamada yük ortaktır ve terslerin toplamı alınır: 1/C = 1/C₁ + 1/C₂ + ... Seri bağlı sığaçlarda gerilim sığayla ters orantılı paylaşılır: küçük sığalı sığaç büyük gerilim alır.

**Enerji:** Sığacı yüklemek için yapılan iş, alanda depolanır: U = ½CV² = Q²/2C = ½QV. Enerji yoğunluğu u = ½ε₀E²'dir. Sabit gerilimli bir üreteçle yükleme sırasında üreteç QV kadar iş yapar; bunun yarısı sığaçta depolanır, diğer yarısı dirençte ısıya dönüşür. Bu oran direncin değerinden bağımsızdır.

:::ornek Örnek 7 — Seri sığaçlarda gerilim paylaşımı
3 μF ve 6 μF'lık iki sığaç seri bağlanıp 12 V'luk bir üretece bağlanıyor. 3 μF'lık sığacın uçları arasındaki gerilim kaç volttur?

A) 4
B) 6
C) 8
D) 9
E) 12
---
Eşdeğer sığa C = 3·6/(3 + 6) = 2 μF; her sığacın yükü Q = 2 μF·12 V = 24 μC'dir. 3 μF'lık sığacın gerilimi V = Q/C = 24/3 = 8 V, 6 μF'lık sığacınki 4 V'tur.

4 V, gerilimin sığayla doğru orantılı paylaşıldığını sanmaktır; 6 V eşit paylaşım varsayımıdır. Seri sığaçlarda yük ortak olduğundan küçük sığa büyük gerilim alır (dirençlerde ise büyük direnç büyük gerilim alır). **Doğru cevap: C.**
:::

:::ornek Örnek 8 — Küresel sığaç
İç yarıçapı 10 cm, dış yarıçapı 20 cm olan eş merkezli iki ince iletken küresel kabuktan oluşan, arası hava dolu sığacın sığası yaklaşık kaç pF'dir?

A) 11,1
B) 22,2
C) 44,4
D) 88,8
E) 222
---
Küresel sığaç için C = 4πε₀ab/(b − a) = ab/[k(b − a)] = 0,1·0,2/(9×10⁹·0,1) ≈ 2,22×10⁻¹¹ F = 22,2 pF.

b → ∞ olduğunda formül yalıtılmış kürenin sığasına (4πε₀a = 11,1 pF) dönüşür; 11,1 pF, dış kabuğu yok saymaktır. Sınır durumu kontrolü formülü hatırlamanın da yoludur: b − a çok küçükse sonuç paralel levha sığacına yaklaşır. **Doğru cevap: B.**
:::

### Dielektrikler

Levhalar arasına dielektrik sabiti κ olan bir yalıtkan konunca moleküller alanda kutuplanır (kalıcı dipoller hizalanır veya dipoller oluşur). Dielektrik yüzeylerinde biriken **bağlı yükler** serbest yüklerin alanını kısmen dengeler; iç alan E = E₀/κ'ya düşer, sığa C = κC₀ olur. Dielektrik ayrıca levhaları mekanik olarak ayırır ve **dielektrik dayanımı** sayesinde daha yüksek gerilime dayanılmasını sağlar. Dielektrik dayanımı ile dielektrik sabiti farklı özelliklerdir.

| Durum | Q | V | E | U |
|---|---|---|---|---|
| Üretece bağlı (V sabit), dielektrik konur | κ kat artar | sabit | sabit | κ kat artar |
| Bağlantı kesik (Q sabit), dielektrik konur | sabit | κ kat azalır | κ kat azalır | κ kat azalır |
| Üretece bağlı, d iki katına çıkar | yarıya iner | sabit | yarıya iner | yarıya iner |
| Bağlantı kesik, d iki katına çıkar | sabit | 2 katına çıkar | sabit | 2 katına çıkar |

:::ornek Örnek 9 — Kısmen dolu sığaç
Paralel levhalı bir hava sığacının sığası C₀'dır. Levhalar arasındaki bölgenin, levha alanının yarısını kaplayacak ve levhadan levhaya uzanacak biçimde dielektrik sabiti 3 olan bir yalıtkanla doldurulmasıyla sığa kaç C₀ olur?

A) 3C₀/2
B) 2C₀
C) 3C₀
D) 3C₀/4
E) 4C₀
---
Dielektrik levhadan levhaya uzanıp alanın yarısını kapladığına göre iki bölgenin uçları aynı levhalara bağlıdır, yani iki sığaç paralel bağlıdır: her biri A/2 alanlıdır. C = C₀/2 + 3C₀/2 = 2C₀.

Dielektrik levhalara paralel bir tabaka olarak aralığın yarı kalınlığını doldursaydı iki sığaç seri olurdu ve C = 2C₀·6C₀/(8C₀) = 3C₀/2 bulunurdu; bu, en güçlü çeldiricidir. Geometriye bakarak bağlama türünü belirlemek gerekir. **Doğru cevap: B.**
:::

**Sınav ipucu:** Sığaç sorularında ilk iş "üreteç bağlı mı?" sorusunu yanıtlamaktır. Bağlıysa V, kopuksa Q sabittir; enerji için de buna uygun formülü (V sabitse ½CV², Q sabitse Q²/2C) seçin.

## 6. Akım, Direnç ve Ohm Yasası

**Elektrik akımı** bir kesitten birim zamanda geçen yüktür: I = dQ/dt; birimi amper (A = C/s). Akımın yönü, pozitif yüklerin hareket yönü olarak kabul edilir; metallerde elektronlar akıma zıt yönde sürüklenir. Mikroskobik olarak I = nqv_dA bağıntısı geçerlidir; burada n birim hacimdeki yük taşıyıcı sayısı, v_d sürüklenme hızıdır. Metallerde sürüklenme hızı yaklaşık 10⁻⁴ m/s mertebesindedir; elektronların ısıl hızı ise yaklaşık 10⁶ m/s'dir. Lambanın düğmeye basar basmaz yanması, alanın devre boyunca çok hızlı kurulmasındandır.

**Akım yoğunluğu** J = I/A'dır. Birçok malzemede J = σE (σ: iletkenlik) ilişkisi geçerlidir; bu, Ohm yasasının mikroskobik biçimidir. Makroskobik biçimi V = IR'dir. Direnç R = ρL/A olup ρ = 1/σ özdirençtir. Ohm yasası evrensel bir doğa yasası değil, belirli malzemelerin özelliğidir: diyotlar ve akkor lambalar ohmik değildir.

**Sıcaklık etkisi:** Metallerde direnç sıcaklıkla yaklaşık doğrusal artar: R = R₀[1 + α(T − T₀)]. Yarı iletkenlerde α negatiftir.

**Güç:** Bir elemana aktarılan elektrik gücü P = IV'dir; dirençte P = I²R = V²/R biçiminde ısıya dönüşür (Joule ısınması).

:::dikkat Sık yapılan hata
"Bir lambanın etiketindeki güç her devrede geçerlidir." Etiket değeri yalnız anma geriliminde geçerlidir. Farklı gerilimde direnç (yaklaşık) sabit kabul edilir ve güç P = V²/R ile yeniden hesaplanır. Seri bağlamada akım ortak olduğundan direnci büyük olan (etiket gücü küçük olan) lamba daha parlak yanar; paralel bağlamada ise gerilim ortak olduğundan etiket gücü büyük olan daha parlaktır.
:::

**Sınav ipucu:** Tel çekme sorularında hacmin sabit kaldığını unutmayın: boy n kat artarsa kesit n kat azalır ve direnç n² kat artar. Güç karşılaştırmalarında önce neyin ortak olduğunu (akım mı gerilim mi) belirleyip uygun formülü seçin.

## 7. Doğru Akım Devreleri ve Kirchhoff Kuralları

Gerçek bir üretecin **emk**'sı (ε), birim yük başına yapılan kimyasal ya da başka türden iştir. Üretecin iç direnci r olduğundan uç gerilimi V = ε − Ir'dir; üreteç akım vermiyorsa uç gerilimi emk'ya eşittir. Üreteç dışarıdan zorla yüklendiğinde (akım ters yönde geçtiğinde) uç gerilimi ε + Ir olur.

**Güç aktarımı:** Dış direnç R'ye aktarılan güç P = ε²R/(R + r)²'dir. Bu ifade R = r iken en büyük değeri P_max = ε²/4r'yi alır. Bu durumda verim %50'dir.

**Seri ve paralel dirençler:** Seri bağlamada R = R₁ + R₂ + ..., paralel bağlamada 1/R = 1/R₁ + 1/R₂ + ... Paralel kollarda akım dirençle ters orantılı paylaşılır.

**Kirchhoff kuralları** karmaşık devrelerin çözümünde kullanılır:

1. **Düğüm kuralı:** Bir düğüme giren akımların toplamı çıkanların toplamına eşittir (yük korunumu).
2. **Çevre kuralı:** Kapalı bir çevre boyunca potansiyel değişimlerinin toplamı sıfırdır (elektrostatik alanın korunumlu olması, enerji korunumu).

Uygulamada her kol için bir akım yönü varsayılır; sonuç negatif çıkarsa akım varsayılanın tersi yöndedir. Dirençten akım yönünde geçerken potansiyel IR kadar düşer; üreteçten eksi kutuptan artı kutba geçerken ε kadar artar.

:::ornek Örnek 10 — İki üreteçli devre
Emk'sı 10 V, iç direnci 2 Ω olan üreteç ile emk'sı 8 V, iç direnci 2 Ω olan üreteç, artı kutupları üst düğüme gelecek biçimde paralel bağlanmıştır. Üst ve alt düğümler arasında ayrıca 2 Ω'luk bir direnç vardır. Bu dirençten geçen akım kaç A'dir?

A) 1
B) 2
C) 3
D) 4,5
E) 9
---
Alt düğümü 0 V kabul edip üst düğüm potansiyeline V diyelim (düğüm yöntemi). Üst düğüme giren akımların toplamı çıkan akıma eşittir: (10 − V)/2 + (8 − V)/2 = V/2. Buradan 18 − 2V = V ve V = 6 V bulunur. Dirençten geçen akım 6/2 = 3 A'dir; 10 V'luk üreteç 2 A, 8 V'luk üreteç 1 A verir.

9 A, emk'ları toplayıp yalnız 2 Ω'a bölmektir; paralel üreteçlerin emk'ları toplanmaz. Düğüm yöntemi, iki çevre denklemi kurmaktan daha kısadır. **Doğru cevap: C.**
:::

:::ornek Örnek 11 — İç direnç ve uç gerilimi
Emk'sı 9 V, iç direnci 0,5 Ω olan bir üretece 4 Ω'luk bir direnç bağlanıyor. Üretecin uç gerilimi ve iç dirençte harcanan güç sırasıyla nedir?

A) 9 V; 0 W
B) 8 V; 2 W
C) 8 V; 4 W
D) 7 V; 2 W
E) 8 V; 16 W
---
Devre akımı I = ε/(R + r) = 9/4,5 = 2 A'dir. Uç gerilimi V = ε − Ir = 9 − 1 = 8 V, iç dirençte harcanan güç I²r = 4·0,5 = 2 W olur. Dış dirençteki güç I²R = 16 W'tır; toplam güç εI = 18 W ile tutarlıdır.

9 V; 0 W ideal üreteç varsayımıdır. 8 V; 16 W, dış güçle iç gücü karıştırmaktır. Enerji denkliğini (εI = I²R + I²r) kontrol etmek bu tür hataları yakalar. **Doğru cevap: B.**
:::

**Sınav ipucu:** Kirchhoff sorularında düğüm sayısı azsa düğüm potansiyeli yöntemini kullanın; tek bilinmeyenli bir denklemle çözüm çoğu zaman 30 saniyede biter. Wheatstone köprüsü dengedeyse ortadaki kolu tamamen silebilirsiniz.

## 8. RC Devreleri

Direnç ve sığacın seri bağlı olduğu devrelerde akım zamanla değişir. Çevre kuralı, yüklenme sırasında ε − iR − q/C = 0 biçimindedir; i = dq/dt yazılarak birinci mertebeden diferansiyel denklem elde edilir. Çözüm:

- **Dolma:** q(t) = Cε(1 − e^(−t/τ)), i(t) = (ε/R)e^(−t/τ)
- **Boşalma:** q(t) = Q₀e^(−t/τ), i(t) = −(Q₀/RC)e^(−t/τ)

Burada **zaman sabiti** τ = RC'dir (Ω·F = s). t = τ anında dolan sığaç son yükünün yaklaşık %63'üne ulaşır; boşalan sığaçta yükün %37'si kalır. Yarılanma süresi t½ = τ·ln2 ≈ 0,693τ'dur. Enerji U ∝ q² olduğundan boşalmada enerji e^(−2t/τ) ile, yani τ/2 zaman sabitiyle azalır.

**İki sınır durumu:** Anahtar kapandığı anda boş sığacın gerilimi sıfırdır; sığaç kısa devre (düz tel) gibi davranır. Uzun süre sonra sığaçtan akım geçmez; sığaç açık devre gibi davranır. Karmaşık devrelerde bu iki gözlem, diferansiyel denklem çözmeden ilk ve son akımları bulmayı sağlar.

:::ornek Örnek 12 — Dolmada akım
Boş bir 50 μF'lık sığaç 20 kΩ'luk dirençle seri bağlanıp 10 V'luk üretece bağlanıyor. Anahtar kapandıktan 1 s sonra devreden geçen akım yaklaşık kaç mA'dir? (e⁻¹ ≈ 0,368)

A) 0
B) 0,068
C) 0,184
D) 0,316
E) 0,5
---
τ = RC = 2×10⁴·5×10⁻⁵ = 1 s. İlk akım ε/R = 10/20000 = 0,5 mA'dir. t = τ anında i = 0,5·e⁻¹ ≈ 0,184 mA olur.

0,5 mA ilk andaki akımdır; 0,316 mA ise akımın %63 oranında arttığını sanmaktır. Dolma sırasında yük artar ama akım azalır; bu iki eğri birbirinin aynası değildir. **Doğru cevap: C.**
:::

:::ornek Örnek 13 — Dirençte harcanan enerji
Boş bir C sığacı, R direnci üzerinden emk'sı ε olan bir üreteçle tamamen dolduruluyor. Bu süreçte dirençte ısıya dönüşen toplam enerji için aşağıdakilerden hangisi doğrudur?

A) Sıfırdır.
B) ½Cε²'dir ve R'den bağımsızdır.
C) Cε²'dir.
D) R büyüdükçe artar.
E) R küçüldükçe artar.
---
Üretecin taşıdığı toplam yük Q = Cε olduğundan üreteç Qε = Cε² kadar iş yapar. Sığaçta ½Cε² depolanır; geri kalan ½Cε² dirençte ısıya dönüşür. ∫i²R dt integrali de aynı sonucu verir ve R sadeleşir: R büyükse akım küçük ama süre uzundur.

Cε² üretecin toplam işidir; R'ye bağlılık iddiaları ise yalnız akım büyüklüğüne bakıp süreyi hesaba katmamaktan doğar. **Doğru cevap: B.**
:::

**Sınav ipucu:** RC sorularında önce τ'yu hesaplayın ve sorulan sürenin τ'nun kaç katı olduğuna bakın; t = τ, 2τ, τ·ln2 gibi özel değerler hesap makinesiz çözüm sağlar. "Enerji yarıya" sorusunda zaman sabitini τ/2 almayı unutmayın.

## 9. Alan Eğitimi: Elektrik Devrelerinde Kavram Yanılgıları

Basit elektrik devreleri, fizik eğitimi alanyazınında kavram yanılgılarının en çok araştırıldığı konulardan biridir. Shipstone (1984) ve McDermott ile Shaffer (1992) gibi çalışmaların ortaya koyduğu başlıca modeller şunlardır:

| Öğrenci modeli | İçerik |
|---|---|
| Tek kutup (unipolar) | Ampulün yanması için pilden ampule tek tel yeter. |
| Çatışan akımlar | Pilin iki kutbundan çıkan akımlar ampulde karşılaşır. |
| Akımın tüketilmesi | Akım ampulden geçerken azalır, pile daha az döner. |
| Paylaşılan akım | Akım ampuller arasında eşit paylaşılır, sonra tükenir. |
| Sıralı (ardışık) akıl yürütme | Devrenin başındaki değişiklik yalnız sonraki elemanları etkiler; ilk ampul daha parlaktır. |
| Pil sabit akım kaynağıdır | Pil her devreye aynı akımı verir. |

Bu yanılgıları gidermek için önerilen stratejilerin ortak noktası, öğrencinin mevcut düşüncesini görünür kılmak ve onunla çelişen kanıt sunmaktır. **Tahmin-Gözlem-Açıklama (TGA)** stratejisinde öğrenci önce tahminini gerekçesiyle yazar, sonra deneyi gözler ve farkı açıklar. **Posner ve arkadaşlarının (1982) kavramsal değişim modeline** göre değişim için mevcut kavramdan memnuniyetsizlik duyulmalı; yeni kavram anlaşılır, akla yatkın ve verimli olmalıdır.

**Benzetmeler** (su devresi, tren modeli, kalabalık koridor modeli) soyut niceliklere somut karşılık sağlar. Su devresinde pompa pile, basınç farkı potansiyel farkına, debi akıma, dar boru dirence karşılık gelir. Ancak her benzetmenin sınırları vardır ve bu sınırlar öğrencilerle tartışılmalıdır.

:::ornek Örnek 14 — Kavram yanılgısı ve öğretim
Bir öğretmen, öğrencilerinin önemli bir kısmının "Devreye bağlanan ampul sayısı ne olursa olsun pil hep aynı akımı verir." düşüncesinde olduğunu belirliyor. Bu yanılgıyı gidermeye yönelik en uygun etkinlik aşağıdakilerden hangisidir?

A) Ohm yasasının formülünü yazdırıp ezberletmek
B) Pile önce bir, sonra seri bağlı iki ampul bağlatıp ampermetreyle akımları ölçtürmek ve sonuçları tahminleriyle karşılaştırmalarını istemek
C) Pilin iç yapısını anlatan bir video izletmek
D) Akımın tanımını sözlü olarak tekrar etmek
E) Öğrencilere doğru cevabı söyleyip konuyu kapatmak
---
Yanılgının hedef aldığı nicelik akımdır; bu nedenle akımı doğrudan ölçen ve öğrencinin tahminiyle çelişen bir deney en etkili yoldur. Seri ampul sayısı arttıkça toplam direnç artar ve ölçülen akım azalır; bu gözlem "pil sabit akım kaynağıdır" düşüncesinden memnuniyetsizlik yaratır ve TGA döngüsünü tamamlar.

Formül ezberletmek, video izletmek ya da doğru cevabı söylemek öğrencinin ön düşüncesini sınamadığı için kalıcı kavramsal değişim sağlamaz. **Doğru cevap: B.**
:::

**Sınav ipucu:** Alan eğitimi sorularında yanılgının adını içeriğinden tanıyın (ör. "akım azalır" → tüketilme; "ilk ampul parlak" → sıralı akıl yürütme) ve öğretim önerisinde öğrencinin tahmin etmesini ve kanıtla yüzleşmesini sağlayan seçeneği arayın.

## 10. Özet Tablo

| Kavram | Temel bağıntı |
|---|---|
| Coulomb yasası | F = kq₁q₂/r² |
| Noktasal yük alanı ve potansiyeli | E = kq/r², V = kq/r |
| Gauss yasası | ∮E·dA = q_iç/ε₀ |
| Dolu yalıtkan küre (içeride) | E = kQr/R³ |
| Çizgi yükü / sonsuz levha | E = 2kλ/r ; E = σ/2ε₀ |
| Alan-potansiyel | E = −∇V ; W_alan = q(V_A − V_B) |
| Dipol | p = qd, τ = pE·sinθ, U = −pE·cosθ |
| Paralel levha sığacı | C = ε₀A/d ; dielektrikle κC₀ |
| Sığaç enerjisi | U = ½CV² = Q²/2C ; u = ½ε₀E² |
| Akım ve direnç | I = nqv_dA ; R = ρL/A ; R = R₀(1 + αΔT) |
| Gerçek üreteç | V = ε − Ir ; P_max = ε²/4r |
| RC devresi | τ = RC ; t½ = τ·ln2 |

:::akilda Akılda kalsın
- Net akı yalnız iç yüke bağlıdır; yüzeydeki alan bütün yüklere bağlıdır.
- İletken içinde E = 0 ama V = sabit (sıfır olmak zorunda değil).
- Bağlı sığaç: V sabit. Kopuk sığaç: Q sabit.
- Seri sığaçta küçük C büyük gerilim alır; seri dirençte büyük R büyük gerilim alır.
- Sabit gerilimle dolan sığaçta enerjinin yarısı dirençte kaybolur, R ne olursa olsun.
- RC: τ'da %63 dolma, %37 kalma; enerji τ/2 ile azalır.
- Kirchhoff düğüm kuralı yük korunumu, çevre kuralı enerji korunumudur.
:::

**Sınav ipucu:** Özet tablodaki her bağıntının hangi koşulda geçerli olduğunu (noktasal yük, sonsuz uzunluk, simetri, durgun durum) da bilin; öncüllü sorulardaki yanlış ifadeler genellikle bir bağıntının geçerlilik koşulu dışına taşınmasından üretilir.

## 11. Sınava Hazırlık: Soru Tipleri ve Stratejiler

ÖABT'de bu konudan gelen sorular şu kalıplarda yoğunlaşır:

1. **Coulomb ve alan süperpozisyonu:** Üçgen ve kare köşelerindeki yükler, denge noktası. Strateji: önce yönleri çizin, simetriyle sıfırlanan bileşenleri atın.
2. **Gauss yasası uygulamaları:** Akı hesabı, iç/dış bölge alanı, değişken yoğunluklu küre. Strateji: kuşatılan yükü integral ile bulun, sonra simetrik yüzeyin alanına bölün.
3. **İletken özellikleri:** Öncüllü sorular (iç alan, yüzey yükü, sivri uç, oyuk). Strateji: dört temel özelliği ezbere bilin.
4. **Potansiyel ve enerji:** Skaler toplam, iş, hız bulma, E = −∇V. Strateji: işaretlere dikkat edin; "alanın işi" ile "dış işi" ayırın.
5. **Sığaç değişimleri:** "Hangisi değişmez" soruları. Strateji: bağlı/kopuk ayrımı ve tablodaki dört satır.
6. **Sığaç bağlama ve yük paylaşımı:** Yük korunur, enerji korunmaz.
7. **DC devre analizi:** Kirchhoff, iç direnç, maksimum güç, lamba parlaklığı.
8. **RC devreleri:** Zaman sabiti, yarılanma, ilk an–uzun süre analizi.
9. **Alan eğitimi:** Kavram yanılgısı adlandırma, TGA, kavramsal değişim koşulları, benzetmelerin sınırları.

:::dikkat Sık yapılan hata
Birim ön eklerini yanlış çevirmek bu konudaki en yaygın puan kaybıdır: μ = 10⁻⁶, n = 10⁻⁹, p = 10⁻¹²; 1 mm² = 10⁻⁶ m², 1 cm² = 10⁻⁴ m². Şıklar genellikle tam 10 veya 100 kat farkla verildiğinden, hesap sonunda mertebe kontrolü yapın.
:::

**Sınav ipucu:** İşlem sorularında önce sonucu sembolik olarak yazın (ör. V_C = εR₂/(R₁ + R₂)), sonra sayıları yerleştirin.

:::dayanak Kaynak ve dayanak
- Serway, R. A. ve Jewett, J. W. Fen ve Mühendislik için Fizik, Cilt 2 (elektrik alanları; Gauss yasası; elektrik potansiyeli; sığa ve dielektrikler; akım ve direnç; doğru akım devreleri).
- Halliday, D., Resnick, R. ve Walker, J. Fiziğin Temelleri, Cilt 2 (Coulomb yasası, Gauss yasası, sığa, devreler).
- Young, H. D. ve Freedman, R. A. Üniversite Fiziği, Cilt 2 (elektrostatik, DC devreler, RC devreleri).
- Shipstone, D. (1984). A study of children's understanding of electricity in simple DC circuits. European Journal of Science Education.
- McDermott, L. C. ve Shaffer, P. S. (1992). Research as a guide for curriculum development: An example from introductory electricity. American Journal of Physics.
- Posner, G. J., Strike, K. A., Hewson, P. W. ve Gertzog, W. A. (1982). Accommodation of a scientific conception: Toward a theory of conceptual change. Science Education.
- ÖSYM KPSS ÖABT Fizik testi alan bilgisi kapsamı (elektrik ve manyetizma). Örnekler bu anlatım için özgün olarak hazırlanmıştır.
:::
