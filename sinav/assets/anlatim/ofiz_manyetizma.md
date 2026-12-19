:::bilgi Bu konuda neler öğreneceksiniz?
- Hareketli yüke ve akım taşıyan tele etkiyen manyetik kuvveti, yüklü parçacığın manyetik alandaki hareketini
- Akım ilmeğine etkiyen torku ve manyetik momenti
- Biot-Savart ve Ampère yasalarıyla tel, halka, solenoid ve toroidin manyetik alanını
- Faraday ve Lenz yasalarını, hareket emk'sını ve jeneratör ilkesini
- Öz ve karşılıklı indüktansı, manyetik enerjiyi, RL ve LC devrelerini
- Alternatif akım devrelerini: reaktans, empedans, faz, güç ve rezonans; transformatörü
- Maxwell denklemlerini, yerdeğiştirme akımını ve elektromanyetik dalgaları
- Manyetizma ve indüksiyonla ilgili kavram yanılgılarını
:::

Manyetizma, indüksiyon ve alternatif akım, ÖABT Fizik testinde elektrik bölümüyle birlikte en yoğun soru gelen alanlardan biridir. Sorular hem formül uygulaması (Biot-Savart, Ampère, RLC) hem de yön ve faz ilişkileri üzerine kavramsal yorum (Lenz yasası, sağ el kuralı, rezonans) gerektirir. Maxwell denklemleri ise bu bölümü birleştiren çerçevedir: dört denklem, elektrik ve manyetik olayların tamamını ve ışığın elektromanyetik bir dalga olduğunu açıklar. Bu anlatım lisans Genel Fizik II ve giriş düzeyi elektromanyetik teori düzeyindedir. Aksi belirtilmedikçe μ₀ = 4π×10⁻⁷ T·m/A (μ₀/2π = 2×10⁻⁷), c = 3×10⁸ m/s ve e = 1,6×10⁻¹⁹ C alınacaktır.

## 1. Manyetik Kuvvet ve Yüklü Parçacıkların Hareketi

Manyetik alan B'nin birimi tesladır (T = N/(A·m)); 1 gauss = 10⁻⁴ T'dır. Bir q yükü v hızıyla hareket ederken manyetik alanda şu kuvveti hisseder:

F = q·v × B, büyüklüğü F = qvB·sinθ

Kuvvet hem hıza hem alana diktir; yönü pozitif yük için sağ el kuralıyla bulunur, negatif yük için tersine döner. Elektrik alan da varsa toplam kuvvet **Lorentz kuvvetidir**: F = q(E + v × B).

Manyetik kuvvetin en önemli özelliği **iş yapmamasıdır**: kuvvet her an hıza dik olduğundan parçacığın süratini ve kinetik enerjisini değiştirmez, yalnız hareket yönünü değiştirir.

**Dik giriş:** Hız alana dikse parçacık düzgün çembersel hareket yapar. qvB = mv²/r eşitliğinden:

- Yarıçap r = mv/(qB) = p/(qB)
- Periyot T = 2πm/(qB), siklotron frekansı f = qB/(2πm)

Periyot süratten bağımsızdır. **Eğik giriş:** Hızın alana paralel bileşeni değişmez, dik bileşeni çembersel hareket ürettiğinden parçacık **helis** (sarmal) çizer. Dünya'nın manyetik alanında kutuplara doğru sarmal çizen yüklü parçacıklar kutup ışıklarının nedenidir.

**Uygulamalar:**

- **Hız seçici:** Birbirine dik E ve B alanlarında yalnız v = E/B süratli parçacıklar sapmadan geçer.
- **Kütle spektrometresi:** Hız seçiciden çıkan iyonlar B alanında farklı yarıçaplı yörüngeler çizer; r ∝ m olduğundan izotoplar ayrılır.
- **Siklotron:** Periyodun süratten bağımsız olmasından yararlanılarak sabit frekanslı gerilimle parçacıklar hızlandırılır (göreli hızlara kadar).
- **Hall etkisi:** Akım taşıyan şeritte taşıyıcılar bir kenara itilir; Hall gerilimi V_H = IB/(nqt) taşıyıcı yoğunluğunu ve işaretini verir.

:::ornek Örnek 1 — Hızlandırılmış protonun yörüngesi
Durgun hâlden 5000 V potansiyel farkıyla hızlandırılan bir proton, büyüklüğü 0,1 T olan düzgün manyetik alana alana dik olarak giriyor. Protonun yörünge yarıçapı yaklaşık kaç cm'dir? (m_p = 1,67×10⁻²⁷ kg)

A) 1
B) 5
C) 10
D) 20
E) 100
---
Enerji korunumundan qV = ½mv²; v = √(2qV/m) = √(2·1,6×10⁻¹⁹·5000/1,67×10⁻²⁷) ≈ 9,8×10⁵ m/s. Yarıçap r = mv/(qB) = 1,67×10⁻²⁷·9,8×10⁵/(1,6×10⁻¹⁹·0,1) ≈ 0,10 m = 10 cm.

Genel bağıntı r = (1/B)·√(2mV/q) yarıçapın kütlenin karekökü ile arttığını gösterir; kütle spektrometresinde ağır izotop daha büyük yarıçaplı yay çizer. Hızı bulmadan doğrudan qV/B gibi boyutça tutarsız işlemler 5 cm veya 20 cm gibi çeldiricilere götürür. **Doğru cevap: C.**
:::

:::ornek Örnek 2 — Eğik giriş
Bir elektron düzgün bir manyetik alana, hızı alanla 60° açı yapacak biçimde giriyor. Elektronun sonraki hareketi için hangisi doğrudur?

A) Doğrusal yolda yavaşlar.
B) Alana dik düzlemde çember çizer.
C) Alan doğrultusunda eksenli bir helis çizer; sürati sabittir.
D) Alan doğrultusunda hızlanır.
E) Parabol çizer.
---
Hızın alana paralel bileşeni v·cos60° manyetik kuvvetten etkilenmez ve sabit kalır; dik bileşeni v·sin60° ise çembersel hareket üretir. İkisinin birleşimi alan doğrultusunda ilerleyen bir helistir. Manyetik kuvvet iş yapmadığından sürat sabittir.

Parabol, düzgün elektrik alanda (sabit kuvvet altında) görülür; manyetik alanda kuvvet yön değiştirdiği için parabol oluşmaz. Hızlanma ya da yavaşlama seçenekleri manyetik kuvvetin iş yaptığı yanılgısından doğar. **Doğru cevap: C.**
:::

### Akım taşıyan tele kuvvet ve ilmeğe tork

Akım taşıyan bir tel parçasına F = I·L × B kuvveti etkir. Düzgün alandaki kapalı bir akım ilmeğine net kuvvet sıfırdır, ancak **tork** vardır:

τ = μ × B, μ = N·I·A (manyetik dipol momenti)

μ, ilmek düzlemine dik olup yönü sağ el kuralıyla bulunur. Tork, μ ile B arasındaki açı 90° iken (ilmek düzlemi alana paralel) en büyüktür. Potansiyel enerji U = −μ·B'dir; ilmek μ alana paralel olacak biçimde dönmeye çalışır.

:::ornek Örnek 3 — Bobini döndürme işi
10 sarımlı, her sarımının alanı 0,05 m² olan bir bobinden 2 A akım geçmektedir. Bobin, 0,4 T'lık düzgün alanda manyetik momenti alanla aynı yönde olacak biçimde durmaktadır. Bobini manyetik momenti alana zıt olacak konuma getirmek için yapılması gereken en küçük iş kaç J'dir?

A) 0
B) 0,2
C) 0,4
D) 0,8
E) 1,6
---
μ = NIA = 10·2·0,05 = 1 A·m². Potansiyel enerji U = −μB·cosθ; θ = 0'da −0,4 J, θ = 180°'de +0,4 J'dir. Gereken iş ΔU = 2μB = 0,8 J.

0,4 J yalnız bir konumun enerjisidir. Başlangıçta tork sıfır olduğu için işin de sıfır olacağını düşünmek (0 seçeneği) yanlıştır; döndürme sırasında tork sıfırdan farklıdır. **Doğru cevap: D.**
:::

**Sınav ipucu:** Manyetik kuvvet sorularında önce "kuvvet iş yapmaz" ilkesini hatırlayın: sürat ve kinetik enerji değişmez. Yön sorularında yükün işaretini kontrol edin; elektron için sağ el kuralının sonucu tersine çevrilir.

## 2. Manyetik Alanın Kaynakları: Biot-Savart ve Ampère Yasaları

Manyetik alanın kaynağı hareketli yüklerdir. Durgun yük manyetik alan üretmez; Oersted deneyi akım taşıyan telin pusula iğnesini saptırdığını göstermiştir.

**Biot-Savart yasası:** Akım elemanı I·dl'nin r uzaklıkta oluşturduğu alan

dB = (μ₀/4π)·I·dl × r̂/r²

Bu yasa, Coulomb yasasının manyetik karşılığıdır ve her geometri için integral alınarak kullanılır.

| Kaynak | Manyetik alan |
|---|---|
| Sonsuz uzun düz tel (r uzaklıkta) | B = μ₀I/(2πr) |
| Çembersel halkanın merkezi | B = μ₀I/(2R) |
| Yarım halkanın merkezi | B = μ₀I/(4R) |
| Halkanın ekseni (x uzaklıkta) | B = μ₀IR²/[2(R² + x²)^(3/2)] |
| Uzun solenoid (içeride) | B = μ₀nI |
| Toroid (içeride) | B = μ₀NI/(2πr) |
| Dolu tel (içeride) | B = μ₀Ir/(2πR²) |

**Paralel akımlar:** Aralarında d uzaklığı bulunan iki uzun tel birim uzunlukta F/L = μ₀I₁I₂/(2πd) kuvvetiyle etkileşir. Aynı yönlü akımlar çeker, zıt yönlüler iter. Amperin eski tanımı bu kuvvete dayanıyordu; 2019'dan bu yana SI'da amper, temel yükün sabitlenmiş değeriyle tanımlanır.

**Ampère yasası:** Kapalı bir eğri boyunca B'nin çizgi integrali, eğrinin kuşattığı net akımla orantılıdır:

∮B·dl = μ₀I_iç

Gauss yasası gibi Ampère yasası da her zaman geçerlidir ama alanı hesaplamak için simetri gerekir: uzun düz tel (çembersel yol), solenoid (dikdörtgen yol), toroid (eş merkezli çember).

:::ornek Örnek 4 — Zıt akımlı tellerin ortası
Aralarında 20 cm uzaklık bulunan iki uzun paralel telden zıt yönlerde 10'ar A akım geçmektedir. Tellerin tam ortasındaki noktada manyetik alanın büyüklüğü kaç T'dır?

A) 0
B) 1×10⁻⁵
C) 2×10⁻⁵
D) 4×10⁻⁵
E) 8×10⁻⁵
---
Her telin orta noktada oluşturduğu alan B = 2×10⁻⁷·10/0,1 = 2×10⁻⁵ T'dır. Akımlar zıt yönlü olduğunda sağ el kuralıyla iki telin orta noktadaki alanları aynı yöne bakar ve toplanır: B = 4×10⁻⁵ T.

Sıfır, akımlar aynı yönlü olsaydı doğru olurdu; bu durumda alanlar orta noktada zıt yönlüdür. Uzaklığı 0,2 m almak 2×10⁻⁵ T verir; her telin orta noktaya uzaklığı 0,1 m'dir. **Doğru cevap: D.**
:::

:::ornek Örnek 5 — Eş eksenli kablo
Eş eksenli bir kablonun iç iletkeninden I akımı bir yönde, dış silindirik iletkeninden aynı büyüklükte akım ters yönde geçmektedir. Buna göre,

I. İki iletken arasındaki bölgede alan μ₀I/(2πr)'dir.
II. Kablonun dışında manyetik alan sıfırdır.
III. İç iletkenin ekseninde manyetik alan en büyüktür.

ifadelerinden hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve II
D) II ve III
E) I, II ve III
---
İletkenler arasındaki çembersel Ampère yolu yalnız iç akımı kuşattığından B = μ₀I/(2πr)'dir (I doğru). Dışarıdaki yol net sıfır akım kuşatır; simetriyle alan sıfırdır (II doğru). Bu, eş eksenli kabloların dış alan oluşturmamasının ve dış alandan etkilenmemesinin nedenidir. İç iletkenin ekseninde kuşatılan akım sıfır olduğundan alan sıfırdır; III yanlıştır.

Eksende alanın en büyük olduğunu düşünmek, dolu telin içinde alanın r ile arttığını unutmaktır. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata
Solenoid ve toroid formüllerinde n ile N'yi karıştırmak. Solenoidde n birim uzunluktaki sarım sayısıdır (n = N/ℓ); toroidde ise N toplam sarım sayısıdır ve alan ortalama yarıçapa bağlıdır. Ayrıca ideal solenoidin içindeki alan yarıçaptan bağımsızdır; kalın ya da ince solenoid aynı n ve I ile aynı iç alanı verir.
:::

**Sınav ipucu:** İki ya da daha fazla telin bileşke alanı sorulduğunda her telin alanının yönünü ayrı ayrı belirleyip vektörel toplayın. "Aynı yönlü akımlar çeker" kuralı kuvvet içindir; tellerin arasındaki noktada aynı yönlü akımların alanları birbirini zayıflatır.

## 3. Faraday ve Lenz Yasaları

**Manyetik akı** Φ_B = ∫B·dA olup birimi weberdir (Wb = T·m²). Düzgün alanda düz bir yüzey için Φ = BA·cosθ.

**Faraday yasası:** Bir devreden geçen manyetik akı değiştiğinde devrede emk indüklenir:

ε = −N·dΦ_B/dt

Akı üç yolla değişebilir: alanın büyüklüğü (B), yüzeyin alanı (A) ya da alan ile yüzey normali arasındaki açı (θ). Emk akının kendisine değil, değişim hızına bağlıdır.

**Lenz yasası:** İndüklenen akım, kendisini oluşturan akı değişimine karşı koyacak yöndedir; eksi işaretin anlamı budur. Lenz yasası enerji korunumunun sonucudur: indüklenen akım değişimi destekleseydi, sistem kendiliğinden sonsuz enerji üretirdi.

**Hareket emk'sı:** Manyetik alanda v hızıyla hareket eden L uzunluğundaki iletken çubukta ε = BLv emk oluşur. Çubuktaki yüklere etkiyen qv × B kuvveti, yükleri çubuğun uçlarına iter. Dönen bir çubukta (bir ucu etrafında ω ile) ε = ½BωL² olur.

**Jeneratör:** N sarımlı, A alanlı bobin B alanında ω ile dönerse Φ = NBA·cos(ωt) ve ε = NBAω·sin(ωt) olur. Emk akının sıfır olduğu anda en büyük, akının en büyük olduğu anda sıfırdır.

**Girdap (Foucault) akımları:** Değişen akı içindeki kütlesel iletkenlerde oluşan kapalı akımlardır. Manyetik frenleme, indüksiyon ocakları ve metal dedektörleri bu akımlara dayanır; transformatör çekirdeklerinin ince yalıtılmış levhalardan yapılması ise girdap kayıplarını azaltmak içindir.

:::ornek Örnek 6 — Zamanla değişen alan
Alanı 0,1 m² olan tek sarımlı bir halkanın düzlemine dik manyetik alan B(t) = 0,2 + 0,3t² (T; t saniye) ile değişmektedir. Halkanın direnci 2 Ω ise t = 2 s anında halkadan geçen akım kaç A'dir?

A) 0,03
B) 0,06
C) 0,12
D) 0,14
E) 0,6
---
dB/dt = 0,6t olduğundan t = 2 s'de 1,2 T/s'dir. Emk ε = A·dB/dt = 0,1·1,2 = 0,12 V, akım I = 0,12/2 = 0,06 A.

0,12 emk değeridir; 0,14 ise B'nin kendisini (0,2 + 1,2 = 1,4 T) alanla çarpıp dirence bölmekten çıkar. Emk alanın değerine değil, değişim hızına bağlıdır. **Doğru cevap: B.**
:::

:::ornek Örnek 7 — Dönen çubuk
0,5 m uzunluğundaki iletken bir çubuk, bir ucundan geçen ve 0,5 T'lık düzgün alana paralel bir eksen etrafında 40 rad/s açısal hızla dönüyor. Çubuğun uçları arasındaki emk kaç V'tur?

A) 1,25
B) 2,5
C) 5
D) 10
E) 20
---
Eksenden r uzaklıktaki parçanın hızı ωr'dir; dε = B·ωr·dr integrali ε = ½BωL² verir. ε = 0,5·0,5·40·0,25 = 2,5 V.

5 V, uç noktanın hızını (ωL = 20 m/s) tüm çubuğa uygulamaktır; doğru yaklaşım ortalama hız ωL/2'yi kullanmaktır. Faraday disk jeneratörü bu ilkeye dayanır. **Doğru cevap: B.**
:::

:::ornek Örnek 8 — Lenz yasasıyla yön
Sayfa düzleminde duran iletken bir halka, sayfadan dışarı doğru yönelmiş düzgün bir manyetik alan bölgesinden sağa doğru çekilerek çıkarılıyor. Halka alandan çıkarken halkada indüklenen akımın yönü ve halkaya etkiyen manyetik kuvvet için hangisi doğrudur?

A) Saat yönünde; kuvvet sağa
B) Saat yönünün tersine; kuvvet sola
C) Saat yönünde; kuvvet sola
D) Akım oluşmaz
E) Saat yönünün tersine; kuvvet sağa
---
Halka alandan çıkarken sayfadan dışarı yönelmiş akı azalır. Lenz yasasına göre indüklenen akım azalan akıyı desteklemek için halkanın içinde sayfadan dışarı alan üretmelidir; sağ el kuralıyla bu saat yönünün tersine akımdır. Manyetik kuvvet hareketin nedenine, yani çekilmeye karşı koyar ve sola yönelir.

Kuvvetin hareket yönünde olduğunu söyleyen seçenekler Lenz yasasını, dolayısıyla enerji korunumunu ihlal eder. **Doğru cevap: B.**
:::

**Sınav ipucu:** Lenz sorularını üç adımda çözün: (1) akı hangi yönde ve artıyor mu azalıyor mu? (2) indüklenen alan bu değişime zıt mı (artışta zıt, azalışta aynı yön)? (3) sağ el kuralıyla akım yönü. Kuvvet her zaman hareketi zorlaştırır.

## 4. İndüktans, RL ve LC Devreleri

**Öz indüktans:** Bir bobinden geçen akım değişirse kendi akısı da değişir ve bobinde emk indüklenir: ε = −L·dI/dt. L = NΦ/I olup birimi henridir (H). Uzun solenoid için L = μ₀N²A/ℓ = μ₀n²·(Aℓ). İndüktans geometriye ve çekirdek malzemesine bağlıdır; akımdan bağımsızdır.

**Karşılıklı indüktans:** Bir bobindeki akım değişimi yakındaki ikinci bobinde emk indükler: ε₂ = −M·dI₁/dt. Transformatör ve kablosuz şarj bu ilkeyle çalışır.

**Manyetik enerji:** Bobinde depolanan enerji U = ½LI², manyetik alanın enerji yoğunluğu u = B²/(2μ₀)'dır.

**RL devresi:** Üretece bağlanan RL devresinde akım anında yükselmez: i(t) = (ε/R)(1 − e^(−t/τ)), τ = L/R. İlk anda bobin açık devre gibidir (akım sıfır, bobin gerilimi ε); uzun süre sonra ideal bobin düz tel gibidir. İlk andaki akım değişim hızı di/dt = ε/L'dir.

**LC devresi:** Yüklü bir sığaç ideal bobine bağlanırsa enerji sığacın elektrik alanı ile bobinin manyetik alanı arasında gidip gelir. Devre denklemi L·d²q/dt² + q/C = 0 olup basit harmonik hareket denklemiyle aynı biçimdedir: q = Q₀cos(ωt), ω = 1/√(LC). En büyük akım I₀ = ωQ₀'dır.

| Mekanik (yay-kütle) | Elektrik (LC) |
|---|---|
| x (konum) | q (yük) |
| v (hız) | i (akım) |
| m (kütle) | L (indüktans) |
| k (yay sabiti) | 1/C |
| ½mv² | ½Li² |
| ½kx² | q²/2C |
| b (sönüm) | R (direnç) |

:::ornek Örnek 9 — LC devresinde en büyük akım
0,01 H'lik bir bobin ile 100 μF'lık bir sığaçtan oluşan ideal LC devresinde sığacın en büyük yükü 50 μC'dir. Devreden geçen en büyük akım kaç A'dir?

A) 0,005
B) 0,05
C) 0,5
D) 5
E) 50
---
ω = 1/√(LC) = 1/√(0,01·10⁻⁴) = 1000 rad/s. Enerji korunumundan Q₀²/2C = ½LI₀², yani I₀ = Q₀/√(LC) = ωQ₀ = 1000·5×10⁻⁵ = 0,05 A.

Yay-kütle benzeşimiyle bu, v_max = ωA bağıntısının karşılığıdır. ω yerine f = ω/2π kullanmak yaklaşık 0,008 A gibi küçük bir değer verir; 0,5 A ise mikro ön ekini yanlış çevirmekten doğar. **Doğru cevap: B.**
:::

:::ornek Örnek 10 — RL devresinin ilk anı
Öz indüktansı 2 H olan ideal bir bobin ile 4 Ω'luk direnç seri bağlanıp 12 V'luk üretece bağlanıyor. Anahtar kapandığı anda akımın artış hızı ve uzun süre sonra bobinde depolanan enerji sırasıyla nedir?

A) 6 A/s; 9 J
B) 3 A/s; 9 J
C) 6 A/s; 18 J
D) 0; 9 J
E) 24 A/s; 36 J
---
İlk anda akım sıfır olduğundan dirençte gerilim düşmez ve üretecin tüm gerilimi bobindedir: di/dt = ε/L = 12/2 = 6 A/s. Uzun süre sonra akım ε/R = 3 A ve enerji ½LI² = ½·2·9 = 9 J olur.

3 A/s son akımı ilk artış hızı sanmaktır; 18 J ise ½ çarpanını unutmaktır. İlk anda akım sıfır olsa da değişim hızı en büyüktür; "akım sıfırsa değişimi de sıfırdır" düşüncesi yanlıştır. **Doğru cevap: A.**
:::

**Sınav ipucu:** RC ve RL devrelerinin sınır davranışları tam tersidir: ilk anda sığaç kısa devre, bobin açık devre; uzun süre sonra sığaç açık devre, bobin kısa devre gibidir. Zaman sabitleri de RC ve L/R'dir.

## 5. Alternatif Akım Devreleri

Sinüzoidal gerilim v = V_max·sin(ωt) biçimindedir. Etkin (rms) değerler V_rms = V_max/√2 ve I_rms = I_max/√2 olup aynı dirençte aynı ortalama gücü üreten doğru akım değerleridir. Türkiye'de şebeke 50 Hz frekanslı ve yaklaşık 220–230 V etkin gerilimlidir.

| Eleman | Direnç benzeri büyüklük | Faz ilişkisi | Ortalama güç |
|---|---|---|---|
| Direnç | R | Aynı faz | I²R |
| Bobin | X_L = ωL | Akım 90° geride | 0 |
| Sığaç | X_C = 1/(ωC) | Akım 90° önde | 0 |

**Seri RLC devresi:** Gerilimler fazör olarak toplanır. Empedans ve faz açısı:

Z = √(R² + (X_L − X_C)²), tanφ = (X_L − X_C)/R

Ortalama güç P = V_rms·I_rms·cosφ = I_rms²R; cosφ = R/Z güç çarpanıdır. Bobin ve sığaç enerji depolayıp geri verir, ortalama güç harcamaz.

**Rezonans:** X_L = X_C koşulu ω₀ = 1/√(LC) frekansında sağlanır. Rezonansta empedans en küçük (Z = R), akım en büyük, faz farkı sıfırdır. Bobin ve sığaç gerilimleri eşit ve zıt fazlıdır; her biri kaynak geriliminden büyük olabilir. Rezonans eğrisinin keskinliği kalite çarpanı Q = ω₀L/R ile ölçülür. Radyo alıcılarında istasyon seçimi bu ilkeyle yapılır.

**Transformatör:** İdeal transformatörde V₂/V₁ = N₂/N₁ ve güç korunur (V₁I₁ = V₂I₂). Elektrik enerjisi yüksek gerilimle iletilir, çünkü aynı güç için akım küçülür ve hat kaybı I²R azalır.

:::ornek Örnek 11 — RC devresinde gerilimler
Seri bağlı 30 Ω'luk direnç ve sığasal reaktansı 40 Ω olan sığaç, etkin değeri 200 V olan alternatif gerilime bağlıdır. Sığacın uçları arasındaki etkin gerilim kaç V'tur?

A) 80
B) 114
C) 120
D) 160
E) 200
---
Z = √(30² + 40²) = 50 Ω, I = 200/50 = 4 A. Sığaç gerilimi V_C = I·X_C = 4·40 = 160 V, direnç gerilimi 120 V'tur. Bu gerilimler 90° faz farklı olduğundan √(120² + 160²) = 200 V ile kaynak gerilimini verir; cebirsel toplam (280 V) kaynak gerilimini aşar ve anlamsızdır. Akım gerilimden tan⁻¹(4/3) ≈ 53° öndedir.

114 V, kaynak gerilimini reaktansların oranıyla cebirsel bölmekten (200·40/70) doğan hatadır. **Doğru cevap: D.**
:::

:::ornek Örnek 12 — Rezonansta bobin gerilimi
Seri RLC devresinde R = 10 Ω, L = 0,5 H, C = 2 μF'tır. Devreye rezonans frekansında etkin değeri 50 V olan gerilim uygulanıyor. Bobinin uçları arasındaki etkin gerilim kaç V'tur?

A) 50
B) 250
C) 500
D) 2500
E) 5000
---
ω₀ = 1/√(LC) = 1/√(10⁻⁶) = 1000 rad/s. Rezonansta Z = R olduğundan I = 50/10 = 5 A. X_L = ω₀L = 500 Ω ve V_L = I·X_L = 2500 V.

Kalite çarpanı Q = ω₀L/R = 50 olduğundan bobin gerilimi kaynak geriliminin 50 katıdır. Bobin geriliminin kaynak geriliminden büyük olamayacağını düşünmek 50 V çeldiricisine götürür; V_L ve V_C zıt fazlı olduğundan birbirini götürür ve kaynak yalnız dirençteki gerilimi karşılar. **Doğru cevap: D.**
:::

:::ornek Örnek 13 — Enerji iletimi
100 kW'lık güç, toplam direnci 5 Ω olan bir hat üzerinden önce 1 kV, sonra 10 kV gerilimle iletiliyor. Hatta ısıya dönüşen güç ikinci durumda birinci durumun kaçta biridir?

A) 1/10
B) 1/20
C) 1/50
D) 1/100
E) 1/1000
---
Hat akımı I = P/V'dir: 1 kV'ta 100 A, 10 kV'ta 10 A. Kayıp güç I²R: 100²·5 = 50 kW ve 10²·5 = 500 W. Oran 1/100'dür; gerilim 10 kat artınca akım 10 kat, kayıp 100 kat azalır.

1/10, kaybın akımla doğrusal değiştiğini sanmaktır. Kaybı V²/R ile hesaplamak da yanlıştır, çünkü V iletim gerilimidir, hattın uçları arasındaki gerilim düşümü değildir. **Doğru cevap: D.**
:::

:::dikkat Sık yapılan hata
Alternatif akımda etkin gerilimleri cebirsel toplamak. Seri RLC devresinde V_R, V_L ve V_C farklı fazlarda olduğundan V = √(V_R² + (V_L − V_C)²) ile toplanır. Bu nedenle tek bir elemanın gerilimi kaynak geriliminden büyük olabilir; bu bir hata değil, fazör toplamanın sonucudur.
:::

**Sınav ipucu:** RLC sorularında önce X_L ve X_C'yi hesaplayın, farkını alın ve R ile birlikte dik üçgen kurun; 3-4-5, 6-8-10 gibi üçlüler sınavda sık kullanılır. Güç sorulursa yalnız direnci kullanın.

## 6. Maxwell Denklemleri ve Elektromanyetik Dalgalar

Maxwell, Ampère yasasının değişen elektrik alanlar için eksik olduğunu fark etti. Bir sığaç dolarken levhaların arasından geçen bir yüzey hiçbir iletim akımı kesmez; oysa levhaların dışındaki tel aynı çevrede akım taşır. Maxwell bu tutarsızlığı **yerdeğiştirme akımı** I_d = ε₀·dΦ_E/dt terimiyle giderdi. Sonuçta dört denklem elde edildi:

| Denklem | İntegral biçimi | Fiziksel anlamı |
|---|---|---|
| Gauss (elektrik) | ∮E·dA = q_iç/ε₀ | Yükler elektrik alanın kaynağıdır. |
| Gauss (manyetik) | ∮B·dA = 0 | Manyetik tek kutup yoktur. |
| Faraday | ∮E·dl = −dΦ_B/dt | Değişen manyetik akı elektrik alan üretir. |
| Ampère-Maxwell | ∮B·dl = μ₀I + μ₀ε₀dΦ_E/dt | Akım ve değişen elektrik akısı manyetik alan üretir. |

Bu denklemler Lorentz kuvvet yasasıyla birlikte klasik elektromanyetizmanın tamamını oluşturur.

**Elektromanyetik dalgalar:** Boşlukta (q = 0, I = 0) Faraday ve Ampère-Maxwell denklemleri birleştirilince E ve B için dalga denklemi elde edilir: ∂²E/∂x² = μ₀ε₀·∂²E/∂t². Dalga hızı c = 1/√(μ₀ε₀) ≈ 3×10⁸ m/s'dir; bu değerin ışık hızıyla örtüşmesi ışığın elektromanyetik dalga olduğunu gösterdi. Hertz, elektromanyetik dalgaları deneysel olarak üretip algıladı.

Düzlem elektromanyetik dalganın özellikleri:

1. E ve B birbirine ve yayılma yönüne diktir (enine dalga).
2. E ve B aynı fazdadır ve E = cB'dir.
3. Yayılma yönü E × B'nin yönüdür.
4. Enerji akısı **Poynting vektörü** S = (1/μ₀)E × B ile verilir; ortalama şiddet I = E₀B₀/(2μ₀) = ½cε₀E₀²'dir.
5. Elektrik ve manyetik enerji yoğunlukları eşittir.
6. Dalga momentum taşır: soğuran yüzeyde ışınım basıncı I/c, tamamen yansıtan yüzeyde 2I/c'dir.

İvmeli hareket eden yükler elektromanyetik dalga yayar; anten içinde salınan elektronlar radyo dalgalarını bu yolla üretir. Elektromanyetik spektrum dalga boyu azalan sırayla radyo, mikrodalga, kızılötesi, görünür ışık, morötesi, X ışınları ve gama ışınlarından oluşur; hepsi boşlukta aynı hızla yayılır.

:::ornek Örnek 14 — Noktasal kaynağın alanı
Gücü 100 W olan ve her yöne eşit ışıyan bir kaynaktan 2 m uzaklıkta elektromanyetik dalganın elektrik alan genliği yaklaşık kaç V/m'dir? (c = 3×10⁸ m/s, ε₀ = 8,85×10⁻¹² C²/N·m²)

A) 2
B) 19
C) 27
D) 39
E) 1500
---
Şiddet I = P/(4πr²) = 100/(16π) ≈ 1,99 W/m². I = ½cε₀E₀² bağıntısından E₀ = √(2I/(cε₀)) = √(2·1,99/(2,655×10⁻³)) ≈ √1499 ≈ 39 V/m.

½ çarpanını unutmak 27 V/m, karekök almamak 1500 gibi bir değer verir; 2 ise şiddeti alan genliği sanmaktır. Şiddet uzaklığın karesiyle, alan genliği ise uzaklıkla ters orantılı azalır. **Doğru cevap: D.**
:::

:::ornek Örnek 15 — Maxwell denklemlerini olaylarla eşleştirme
Aşağıdaki olaylardan hangisi doğrudan Faraday yasasıyla (∮E·dl = −dΦ_B/dt) açıklanır?

A) Mıknatıs kesildiğinde her parçanın iki kutuplu olması
B) Yüklü iletken kürenin içinde alanın sıfır olması
C) Transformatörün ikincil sargısında gerilim oluşması
D) Dolan sığacın levhaları arasında manyetik alan bulunması
E) Akım taşıyan telin çevresinde pusulanın sapması
---
Transformatörde birincil sargıdaki değişen akım çekirdekte değişen akı oluşturur; bu akı değişimi ikincil sargıda emk indükler. Bu, Faraday yasasının doğrudan uygulamasıdır.

Mıknatısın iki kutuplu kalması manyetik Gauss yasasıyla, iletken kürenin içi elektrik Gauss yasasıyla, sığaç içindeki manyetik alan Maxwell'in yerdeğiştirme terimiyle, pusula sapması ise Ampère yasasıyla açıklanır. **Doğru cevap: C.**
:::

**Sınav ipucu:** Maxwell denklemlerini sorularda "kaynak – alan" eşleştirmesi olarak düşünün: yük → E (Gauss), değişen B → E (Faraday), akım ve değişen E → B (Ampère-Maxwell), manyetik yük → yok. Bu dört cümleyi bilmek eşleştirme sorularının tamamını çözer.

## 7. Alan Eğitimi: Manyetizma ve İndüksiyonda Kavram Yanılgıları

Manyetizma, öğrencilerin elektrostatikle sık karıştırdığı bir konudur. Elektrik ve Manyetizmada Kavramsal Değerlendirme (CSEM) gibi ölçme araçlarıyla yapılan çalışmalar (Maloney ve ark., 2001), lisans öğrencilerinde bile şu yanılgıların yaygın olduğunu göstermiştir:

| Yanılgı | Bilimsel açıklama |
|---|---|
| Manyetik kutuplar ayrı ayrı bulunabilir. | Kesilen her parça yine iki kutupludur; ∮B·dA = 0. |
| Manyetik alan durgun yüke kuvvet uygular. | Manyetik kuvvet yalnız hareketli yüke etkir (qv × B). |
| Manyetik kuvvet alan çizgileri yönündedir. | Kuvvet hem hıza hem alana diktir. |
| Güçlü sabit alan emk indükler. | Emk akının değişimine bağlıdır, büyüklüğüne değil. |
| Bütün metaller mıknatısa çekilir. | Yalnız ferromanyetik maddeler (demir, nikel, kobalt) güçlü çekilir. |
| Transformatör doğru akımla da çalışır. | Akı değişimi olmadığından sürekli gerilim oluşmaz. |

Bu yanılgılara karşı en etkili stratejiler, öğrencinin tahminini aldıktan sonra deneyle sınamaktır: Oersted deneyi, bakır borudan düşen mıknatıs, Thomson halkası (sıçrayan alüminyum halka), elektron demetini mıknatısla saptırma. Yön kurallarının (sağ el) ezberlenmesi yerine vektörel çarpımın anlamı üzerinde durmak, öğrencilerin üç boyutlu düşünmesini destekler.

:::ornek Örnek 16 — Yanılgıyı tanıma
Bir öğrenci "Elektroskobu yüklü bir topun yanına güçlü bir mıknatıs koyarsam top mıknatısa doğru ya da ondan uzağa hareket eder." diyor. Öğrencinin düşüncesindeki temel yanılgı ve onu sınamak için en uygun etkinlik hangisidir?

A) Yanılgı yoktur; mıknatıs her yüke kuvvet uygular.
B) Öğrenci manyetik kuvvetin yalnız hareketli yüklere etkidiğini bilmemektedir; durgun yüklü cisimle ve sonra hareket eden yüklerle (ör. katot ışın tüpü) karşılaştırmalı gözlem yaptırılmalıdır.
C) Öğrenci kutupların ayrılabileceğini düşünmektedir; mıknatıs kesilmelidir.
D) Öğrenci yük korunumunu bilmemektedir; sürtünmeyle yükleme yaptırılmalıdır.
E) Öğrenci Coulomb yasasını bilmemektedir; formül tekrar edilmelidir.
---
Durgun yüklü bir cisme manyetik alan kuvvet uygulamaz (v = 0 ise F = qv × B = 0). Öğrenci elektrik ve manyetik etkileşimleri karıştırmaktadır. Durgun yüklü cisimde etki görülmemesi ile katot ışın tüpündeki elektron demetinin sapmasının karşılaştırılması, kuvvetin hıza bağlı olduğunu somut biçimde gösterir.

Diğer seçenekler öğrencinin ifadesindeki asıl karışıklığı (durgun yük – manyetik alan) hedef almaz. **Doğru cevap: B.**
:::

**Sınav ipucu:** Alan eğitimi sorularında öğrencinin cümlesindeki fiziksel hatayı tek bir kavrama indirgeyin (ör. "durgun yük", "sabit alan", "tek kutup"), ardından bu kavramı doğrudan sınayan deneyi seçin.

## 8. Özet Tablo

| Konu | Temel bağıntı |
|---|---|
| Manyetik kuvvet | F = qv × B ; F = IL × B |
| Çembersel hareket | r = mv/qB ; T = 2πm/qB |
| İlmek | μ = NIA ; τ = μ × B ; U = −μ·B |
| Düz tel / halka merkezi | μ₀I/2πr ; μ₀I/2R |
| Solenoid / toroid | μ₀nI ; μ₀NI/2πr |
| Paralel teller | F/L = μ₀I₁I₂/2πd |
| Faraday-Lenz | ε = −N dΦ/dt ; BLv ; NBAω |
| İndüktans | L = μ₀N²A/ℓ ; U = ½LI² ; u = B²/2μ₀ |
| RL / LC | τ = L/R ; ω = 1/√(LC) |
| RLC | Z = √(R² + (X_L − X_C)²) ; P = I²R ; ω₀ = 1/√(LC) |
| Transformatör | V₂/V₁ = N₂/N₁ ; V₁I₁ = V₂I₂ |
| EM dalga | c = 1/√(μ₀ε₀) ; E = cB ; I = ½cε₀E₀² |

:::akilda Akılda kalsın
- Manyetik kuvvet iş yapmaz; periyot süratten bağımsızdır.
- Aynı yönlü akımlar çeker; zıt yönlü akımlar iter.
- Emk akının değişimiyle oluşur; Lenz yasası enerji korunumudur.
- İlk anda: sığaç kısa devre, bobin açık devre. Uzun süre sonra tersi.
- Sığaçta akım önde (ICE), bobinde akım geride (ELI).
- Rezonansta Z = R, faz sıfır, akım en büyük.
- EM dalga: E ⊥ B ⊥ yayılma; E = cB; yön E × B.
:::

**Sınav ipucu:** Tablo bağıntılarını birbirine bağlayarak öğrenin: solenoidin alanı (μ₀nI) indüktansı, indüktans enerjiyi, enerji yoğunluğu (B²/2μ₀) ise elektromanyetik dalga şiddetini verir. Bu zincir, çok adımlı soruları hızlandırır.

## 9. Sınava Hazırlık: Soru Tipleri ve Stratejiler

ÖABT'de bu konudan gelen sorular şu kalıplarda yoğunlaşır:

1. **Yüklü parçacık hareketi:** Yarıçap, periyot, hız seçici, kütle spektrometresi. Strateji: qvB = mv²/r ve "kuvvet iş yapmaz".
2. **Biot-Savart uygulamaları:** Halka, yarım halka, düz tel parçaları birleşimi. Strateji: her parçanın merkezdeki katkısını ayrı yazın; düz parça kendi doğrultusundaki noktada alan oluşturmaz.
3. **Ampère yasası:** Dolu tel, eş eksenli kablo, solenoid, toroid. Strateji: kuşatılan akımı bulun.
4. **Faraday-Lenz:** Emk büyüklüğü ve akım yönü, hareket emk'sı, raylı çubuk, jeneratör. Strateji: akı değişiminin kaynağını belirleyin; yön için üç adımlı Lenz yöntemi.
5. **RL ve LC:** Zaman sabiti, ilk an–son durum, enerji alışverişi, mekanik benzeşim.
6. **AC ve RLC:** Empedans, faz, güç çarpanı, rezonans, transformatör. Strateji: fazör üçgeni.
7. **Maxwell denklemleri:** Denklem–olay eşleştirme, yerdeğiştirme akımı, öncüllü kavram soruları.
8. **EM dalgalar:** E = cB, yayılma yönü, şiddet, ışınım basıncı.
9. **Alan eğitimi:** Manyetik yanılgılar, Oersted ve Lenz deneyleri, bilişsel çatışma.

:::dikkat Sık yapılan hata
Torkta açıyı yanlış seçmek. τ = NIAB·sinθ bağıntısındaki θ, ilmek düzleminin normali (manyetik moment) ile alan arasındaki açıdır; ilmek düzlemi ile alan arasındaki açı değildir. "İlmek düzlemi alana paraleldir" ifadesi θ = 90° demektir ve tork en büyüktür.
:::

**Sınav ipucu:** Yön sorularında hızlı sonuç için vektörel çarpımın döngüsel sırasını kullanın: x̂ × ŷ = ẑ, ŷ × ẑ = x̂, ẑ × x̂ = ŷ. Sağ el kuralını bu sıra ile kontrol etmek, elektron gibi negatif yüklerde işaret hatalarını azaltır.

:::dayanak Kaynak ve dayanak
- Serway, R. A. ve Jewett, J. W. Fen ve Mühendislik için Fizik, Cilt 2 (manyetik alanlar; manyetik alan kaynakları; Faraday yasası; indüktans; alternatif akım devreleri; elektromanyetik dalgalar).
- Halliday, D., Resnick, R. ve Walker, J. Fiziğin Temelleri, Cilt 2 (manyetik alanlar, indüksiyon ve indüktans, elektromanyetik salınımlar ve alternatif akım, Maxwell denklemleri).
- Young, H. D. ve Freedman, R. A. Üniversite Fiziği, Cilt 2.
- Griffiths, D. J. Elektromanyetizmaya Giriş (Maxwell denklemleri, yerdeğiştirme akımı, elektromanyetik dalgalar).
- Maloney, D. P., O'Kuma, T. L., Hieggelke, C. J. ve Van Heuvelen, A. (2001). Surveying students' conceptual knowledge of electricity and magnetism. American Journal of Physics.
- ÖSYM KPSS ÖABT Fizik testi alan bilgisi kapsamı (elektrik ve manyetizma, elektromanyetik dalgalar). Örnekler bu anlatım için özgün olarak hazırlanmıştır.
:::
