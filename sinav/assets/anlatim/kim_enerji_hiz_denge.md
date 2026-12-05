:::bilgi Bu konuda neler öğreneceksiniz?
- Sistem, ortam, entalpi; ekzotermik ve endotermik olaylar ve potansiyel enerji diyagramları
- Standart oluşum entalpisi, Hess yasası, bağ enerjileri ve kalorimetri ile tepkime ısısı hesabı
- Tepkime hızı, çarpışma teorisi, aktifleşme enerjisi ve aktifleşmiş kompleks
- Hıza etki eden faktörler: madde türü, derişim, sıcaklık, temas yüzeyi, katalizör
- Hız ifadesi, tepkime derecesi, deney verilerinden hız denklemi; mekanizma ve hız belirleyen basamak
- Kimyasal denge, Kc ve Kp, denge hesapları ve tepkime oranı (Q)
- Le Chatelier ilkesi ve endüstriyel uygulamalar; çözünürlük dengesine (Kçç) giriş
:::

## 1. Tepkimelerde Enerji: Temel Kavramlar

Her kimyasal ve fiziksel değişim bir enerji değişimiyle birlikte gerçekleşir. Bu enerjinin kaynağı, bağların kırılması ve oluşmasıdır: **Bağ kırmak her zaman enerji gerektirir; bağ oluşumu her zaman enerji açığa çıkarır.** Bir tepkimenin ısı alıp vermesi, bu iki etkiden hangisinin büyük olduğuna bağlıdır.

### Sistem ve ortam

İncelenen madde ya da tepkime **sistem**, sistemin dışında kalan her şey **ortam**dır. Sistem ile ortam arasında madde ve enerji alışverişine göre açık, kapalı ve yalıtılmış sistemlerden söz edilir.

### Entalpi (H) ve tepkime entalpisi (ΔH)

Sabit basınçta bir sistemin ısı içeriğine **entalpi** denir. Entalpinin mutlak değeri ölçülemez; ölçülen, tepkimedeki değişimidir:

**ΔH = H(ürünler) − H(girenler)**   (birimi kJ ya da kJ/mol)

- **Ekzotermik (ısı veren) olay:** ΔH < 0. Ürünlerin potansiyel enerjisi girenlerinkinden düşüktür; ortam ısınır. Örnekler: yanma (N₂'nin yanması hariç), nötrleşme, solunum, paslanma, donma, yoğuşma, kırağılaşma, atomlardan molekül oluşumu, gaz atomunun elektron alması (çoğu element için).
- **Endotermik (ısı alan) olay:** ΔH > 0. Ürünlerin enerjisi daha yüksektir; ortam soğur. Örnekler: erime, buharlaşma, süblimleşme, elektroliz, fotosentez, bağ kırılması, iyonlaşma, N₂ + O₂ → 2NO, CaCO₃'ın ısıyla ayrışması.

Termokimyasal denklemde ısı ya ΔH ile ya da denklemin içinde yazılır:

CH₄(g) + 2O₂(g) → CO₂(g) + 2H₂O(s)   ΔH = −891 kJ
ya da CH₄(g) + 2O₂(g) → CO₂(g) + 2H₂O(s) + 891 kJ

Isı **ürünler tarafında** yazılıyorsa tepkime ekzotermiktir. Ayrıca **maddelerin fiziksel hâli ΔH'yi değiştirir**: Aynı tepkimede H₂O(s) oluşumu, H₂O(g) oluşumundan daha fazla ısı verir, çünkü buharın yoğuşması da ısı verir.

### Entalpi bir kapasite özelliğidir

Açığa çıkan ya da alınan ısı **madde miktarıyla doğru orantılıdır**. 1 mol C'nin yanması 394 kJ ısı veriyorsa 24 g (2 mol) C'nin yanması 788 kJ verir.

:::ornek Örnek 1 — Ekzotermik ve endotermik olaylar
Aşağıdaki olaylardan hangisinin ΔH değeri **pozitiftir**?

A) H₂(g) + ½O₂(g) → H₂O(s)
B) H₂O(g) → H₂O(s)
C) Na(g) → Na⁺(g) + e⁻
D) H⁺(suda) + OH⁻(suda) → H₂O(s)
E) 2H(g) → H₂(g)
---
- A: Hidrojenin yanmasıdır; ekzotermiktir (ΔH < 0).
- B: Yoğuşmadır; tanecikler arası çekim oluşur, ısı verilir.
- C: **İyonlaşmadır.** Elektronu çekirdeğin çekiminden koparmak enerji ister; her iyonlaşma enerjisi pozitiftir, olay endotermiktir.
- D: Nötrleşmedir; ekzotermiktir.
- E: Atomlardan bağ oluşumudur; ısı verir.

**Doğru cevap: C.**
:::

## 2. Tepkime Isısının Hesaplanması

### Standart oluşum entalpisi (ΔH°f)

**1 mol bileşiğin, standart koşullarda (25 °C, 1 atm) en kararlı hâldeki elementlerinden oluşması sırasındaki entalpi değişimidir.**

- Elementlerin **en kararlı hâllerinin** ΔH°f değeri **sıfır** kabul edilir: H₂(g), O₂(g), N₂(g), C(grafit), Br₂(s), Fe(k), Na(k).
- Aynı elementin kararsız allotropu ya da farklı hâli için ΔH°f sıfır değildir: O₃(g), C(elmas), Br₂(g), H(g) gibi.
- "1 mol bileşik" şartına dikkat: 2H₂ + O₂ → 2H₂O tepkimesinin ΔH'si, suyun oluşum entalpisinin **iki katıdır**.

Oluşum entalpileri biliniyorsa:

**ΔH(tepkime) = Σ n·ΔH°f(ürünler) − Σ n·ΔH°f(girenler)**

:::ornek Örnek 2 — Oluşum entalpileriyle ΔH
C₂H₅OH(s) + 3O₂(g) → 2CO₂(g) + 3H₂O(s)

tepkimesine göre 9,2 g etil alkol tamamen yandığında kaç kJ ısı açığa çıkar? (ΔH°f: C₂H₅OH(s) = −278 kJ/mol; CO₂(g) = −394 kJ/mol; H₂O(s) = −286 kJ/mol. H: 1, C: 12, O: 16)

A) 136,8
B) 273,6
C) 547,2
D) 1368
E) 2736
---
**1. adım — Ürünlerin toplamı:** 2·(−394) + 3·(−286) = −788 − 858 = −1646 kJ.

**2. adım — Girenlerin toplamı:** −278 + 3·0 = −278 kJ (O₂ element olduğundan 0).

**3. adım — Molar ΔH:** ΔH = −1646 − (−278) = −1368 kJ (1 mol alkol için).

**4. adım — Miktar:** M(C₂H₅OH) = 46 g/mol; 9,2 / 46 = 0,2 mol. Isı = 0,2 · 1368 = 273,6 kJ.

**Kontrol:** İşaret negatif çıktı; yanma ekzotermiktir ✓. D, 1 mol için bulunan değerdir; soru 0,2 mol sormaktadır. **Doğru cevap: B.**
:::

### Hess yasası

**Bir tepkimenin entalpi değişimi, tepkimenin tek basamakta ya da birçok basamakta gerçekleşmesine bağlı değildir**; yalnız başlangıç ve son hâle bağlıdır (entalpi bir **hâl fonksiyonudur**). Uygulama kuralları:

1. Tepkime **ters çevrilirse** ΔH'nin **işareti** değişir.
2. Tepkime n ile çarpılırsa (ya da bölünürse) ΔH de n ile çarpılır (bölünür).
3. Tepkimeler **toplanırsa** ΔH'ler de toplanır.

Strateji: Hedef tepkimedeki her maddeyi, verilen tepkimelerden **yalnız birinde** geçtiği yerden yakalayın; hedefte doğru tarafta ve doğru katsayıda olacak şekilde ters çevirin ya da çarpın.

:::ornek Örnek 3 — Hess yasası
C(grafit) + O₂(g) → CO₂(g)   ΔH₁ = −394 kJ
CO(g) + ½O₂(g) → CO₂(g)   ΔH₂ = −283 kJ

Buna göre C(grafit) + ½O₂(g) → CO(g) tepkimesinin ΔH değeri kaç kJ'dir?

A) −677
B) −111
C) +111
D) −283
E) +677
---
**1. adım:** Hedefte C solda; birinci tepkime olduğu gibi alınır: ΔH = −394 kJ.

**2. adım:** Hedefte CO sağda; ikinci tepkime ters çevrilir: CO₂ → CO + ½O₂, ΔH = +283 kJ.

**3. adım — Toplama:** C + O₂ + CO₂ → CO₂ + CO + ½O₂. CO₂'ler sadeleşir, O₂'den ½O₂ kalır: C + ½O₂ → CO.

**4. adım:** ΔH = −394 + 283 = −111 kJ.

**Kontrol:** C'nin CO'ya yanması CO₂'ye yanmasından daha az ısı vermelidir (eksik yanma) ✓. Karbonun doğrudan CO'ya dönüşen saf bir yanmasını ölçmek zordur; Hess yasası bu tür ölçülemeyen ısıları hesaplamaya yarar. **Doğru cevap: B.**
:::

### Bağ enerjileri

**Bağ enerjisi**, gaz hâlindeki 1 mol bağı kırmak için gereken enerjidir; daima pozitiftir. Kırılan bağlar enerji alır, oluşan bağlar enerji verir:

**ΔH = Σ(kırılan bağların enerjisi) − Σ(oluşan bağların enerjisi)**

Bu formülde sıra, oluşum entalpisi formülünün **tersidir** (girenler önce gelir). Bu yöntem gaz fazındaki tepkimeler için yaklaşık sonuç verir, çünkü tablolardaki bağ enerjileri ortalama değerlerdir.

:::ornek Örnek 4 — Bağ enerjisiyle ΔH
C₂H₄(g) + H₂(g) → C₂H₆(g) tepkimesinin ΔH değeri kaç kJ'dir? (Bağ enerjileri, kJ/mol: C=C 614; C−C 348; C−H 413; H−H 436)

A) −124
B) +124
C) −290
D) +290
E) −702
---
**1. adım — Kırılan bağlar:** Eten (H₂C=CH₂) içinde 1 C=C ve 4 C−H; H₂'de 1 H−H. Etan oluşurken C−H bağları bozulmadan kalır, bu nedenle değişen bağlara bakmak yeterlidir: kırılan 1 C=C + 1 H−H = 614 + 436 = 1050 kJ.

**2. adım — Oluşan bağlar:** 1 C−C + 2 yeni C−H = 348 + 2·413 = 1174 kJ.

**3. adım:** ΔH = 1050 − 1174 = −124 kJ.

**Kontrol (bütün bağlarla):** Kırılan: 614 + 4·413 + 436 = 2702; oluşan: 348 + 6·413 = 2826; fark −124 kJ ✓. Katılma tepkimeleri genellikle ekzotermiktir. Formülü ters kuran aday B'yi bulur. **Doğru cevap: A.**
:::

### Kalorimetri

Tepkime ısısı deneysel olarak **kalorimetre** kabında ölçülür. Tepkimenin verdiği ısı suyun (ve kabın) sıcaklığını artırır:

**q = m · c · ΔT**   (m: g, c: J/(g·°C), ΔT: °C)

Suyun öz ısısı c ≈ 4,18 J/(g·°C) (1 cal/(g·°C))'tir. Örneğin 0,1 mol bir yakıt yakıldığında 1000 g suyun sıcaklığı 10 °C artıyorsa q = 1000 · 4,18 · 10 = 41 800 J = 41,8 kJ olur; 1 mol yakıt için 418 kJ ısı açığa çıkar (ısı kaybı ihmal edilirse).

## 3. Tepkime Hızı

### Hızın tanımı

**Tepkime hızı**, birim zamanda girenlerin derişimindeki azalma ya da ürünlerin derişimindeki artıştır. Birimi genellikle **mol/(L·s)** ya da M/s'dir. aA + bB → cC + dD tepkimesi için:

**Hız = −(1/a)·Δ[A]/Δt = −(1/b)·Δ[B]/Δt = (1/c)·Δ[C]/Δt = (1/d)·Δ[D]/Δt**

Eksi işareti, girenlerin derişimi azaldığı hâlde hızın pozitif çıkması içindir. **Katsayılar oranında** maddelerin harcanma ve oluşma hızları farklıdır: N₂ + 3H₂ → 2NH₃ tepkimesinde NH₃ 0,4 M/s hızla oluşuyorsa H₂ 0,6 M/s, N₂ 0,2 M/s hızla harcanır.

**Hız nasıl ölçülür?** Zamanla değişen ve ölçülebilen bir özellik izlenir: renk (Br₂'nin kızıl kahverengisinin kaybolması), gaz hacmi ya da basıncı (kapalı kapta mol sayısı değişiyorsa), iletkenlik (iyon sayısı değişiyorsa), pH, kütle kaybı (gaz çıkıyorsa).

### Çarpışma teorisi

Bir tepkimenin gerçekleşmesi için tanecikler:

1. **Çarpışmalıdır,**
2. **Uygun geometride (doğru yönelimle)** çarpışmalıdır,
3. **Yeterli kinetik enerjiye** (eşik enerjisine) sahip olmalıdır.

Bu üç koşulu sağlayan çarpışmalara **etkin çarpışma** denir. Çarpışmaların yalnız çok küçük bir kesri etkindir; bu nedenle tepkime hızları, çarpışma sayısından çok daha düşüktür.

### Aktifleşme enerjisi ve aktifleşmiş kompleks

- **Aktifleşme enerjisi (Ea):** Tepkimenin gerçekleşmesi için girenlerin aşması gereken en düşük enerji engelidir. Ea küçükse tepkime hızlıdır.
- **Aktifleşmiş kompleks:** Etkin çarpışma anında oluşan, eski bağların zayıfladığı yeni bağların kısmen oluştuğu, **çok yüksek enerjili ve kararsız** geçiş yapısıdır; ayrılamaz ve depolanamaz. Potansiyel enerji diyagramının tepe noktasında yer alır.

Potansiyel enerji (PE) diyagramından okunan bağıntılar:

- Ea(ileri) = PE(aktifleşmiş kompleks) − PE(girenler)
- Ea(geri) = PE(aktifleşmiş kompleks) − PE(ürünler)
- **ΔH = Ea(ileri) − Ea(geri)**

Ekzotermik tepkimede Ea(geri) > Ea(ileri); endotermik tepkimede Ea(ileri) > Ea(geri).

:::ornek Örnek 5 — Potansiyel enerji diyagramı
Bir tepkimede girenlerin potansiyel enerjisi 40 kJ, aktifleşmiş kompleksin 140 kJ, ürünlerin 80 kJ'dir. Aynı tepkimeye katalizör eklendiğinde ileri aktifleşme enerjisi 70 kJ'ye düşüyor. Buna göre aşağıdakilerden hangisi **yanlıştır**?

A) Katalizörsüz ileri aktifleşme enerjisi 100 kJ'dir.
B) Tepkime endotermiktir ve ΔH = +40 kJ'dir.
C) Katalizörsüz geri aktifleşme enerjisi 60 kJ'dir.
D) Katalizörlü geri aktifleşme enerjisi 30 kJ'dir.
E) Katalizör tepkimenin ΔH değerini +10 kJ'ye düşürür.
---
**1. adım:** Ea(ileri) = 140 − 40 = 100 kJ (A doğru).

**2. adım:** ΔH = 80 − 40 = +40 kJ; ürünlerin enerjisi yüksek olduğundan endotermiktir (B doğru).

**3. adım:** Ea(geri) = 140 − 80 = 60 kJ (C doğru). Kontrol: Ea(ileri) − Ea(geri) = 100 − 60 = 40 = ΔH ✓.

**4. adım — Katalizörlü:** Aktifleşmiş kompleksin enerjisi 40 + 70 = 110 kJ'ye iner; Ea(geri) = 110 − 80 = 30 kJ (D doğru).

**5. adım:** Katalizör girenlerin ve ürünlerin enerjisini değiştirmez; **ΔH +40 kJ olarak kalır**. Katalizör ileri ve geri Ea'yı **aynı miktarda** (30 kJ) düşürür. **Doğru cevap: E.**
:::

## 4. Tepkime Hızına Etki Eden Faktörler

| Faktör | Etkisi | Açıklama |
|---|---|---|
| Madde türü | Zıt yüklü iyonlar arası tepkimeler hızlı; çok bağ kırılan tepkimeler yavaş | Ea farklıdır |
| Derişim (gazlarda basınç) | Artınca hız artar | Birim hacimdeki tanecik ve çarpışma sayısı artar |
| Sıcaklık | Artınca **her** tepkimenin hızı artar | Eşik enerjisini aşan tanecik kesri artar; k büyür |
| Temas yüzeyi | Artınca hız artar (toz > parça) | Heterojen tepkimelerde çarpışma alanı artar |
| Katalizör | Hızı artırır | Ea'sı düşük yeni bir mekanizma sağlar; k büyür |
| İnhibitör | Hızı azaltır | Tepkimeyi yavaşlatır; gıda koruyucuları buna örnektir |

### Sıcaklığın etkisi ayrıntılı

Belirli bir sıcaklıkta taneciklerin kinetik enerjileri aynı değildir; enerji dağılım eğrisi (Maxwell-Boltzmann dağılımı) çan biçimindedir. Sıcaklık artınca eğri yayvanlaşıp yüksek enerjiye kayar ve **Ea'yı aşan taneciklerin kesri** belirgin şekilde artar. **Ea değişmez.** Bu nedenle sıcaklık artışı ekzotermik ve endotermik tepkimelerin **ikisini de** hızlandırır; ancak endotermik yönü daha çok hızlandırdığı için dengeyi endotermik yöne kaydırır (bkz. Le Chatelier).

### Katalizör ayrıntılı

- Tepkimeye girer ama tepkime sonunda **değişmeden** çıkar; az miktarı yeterlidir.
- Ea'yı düşürür; **ΔH, K ve denge konumunu değiştirmez.** İleri ve geri tepkimeyi aynı oranda hızlandırır; dengeye ulaşma süresini kısaltır.
- **Homojen katalizör** girenlerle aynı fazdadır; **heterojen katalizör** farklı fazdadır (otomobillerin katalitik konvertöründeki Pt, Pd, Rh metalleri; Haber yönteminde demir).
- Canlılardaki biyolojik katalizörlere **enzim** denir.

:::dikkat Sık yapılan hata: Katalizörün yaptıkları ve yapmadıkları
Katalizör **ΔH'yi değiştirmez**, **denge sabitini değiştirmez**, **dengeyi kaydırmaz**, **verimi (denge miktarını) artırmaz**; yalnız Ea'yı düşürüp hızı artırır ve hız sabiti k'yi büyütür. Ayrıca katalizör "tepkimeye girmez" ifadesi yanlıştır: Mekanizmada girer, sonra geri oluşur. Sıcaklık için de benzer bir tuzak vardır: Sıcaklık Ea'yı **düşürmez**; Ea'yı aşan tanecik sayısını artırır.
:::

## 5. Hız İfadesi, Tepkime Derecesi ve Mekanizma

### Hız ifadesi (hız denklemi)

**Tek basamakta (elementer) gerçekleşen** aA + bB → ürünler tepkimesinin hızı:

**Hız = k · [A]ᵃ · [B]ᵇ**

- **k (hız sabiti):** Tepkimeye özgüdür; **yalnız sıcaklık ve katalizörle** değişir, derişimle değişmez.
- **Tepkime derecesi:** Üslerin toplamıdır (a + b). Her maddeye göre ayrı derece de tanımlanır.
- **Katılar ve saf sıvılar** (H₂O(s) gibi) derişimleri sabit olduğundan hız ifadesine yazılmaz.
- Gaz tepkimelerinde **kabın hacmi yarıya inerse** bütün gazların derişimi 2 katına çıkar.

Çok basamaklı tepkimelerde üsler katsayılardan **değil**, deney verilerinden ya da yavaş basamaktan belirlenir.

### Deney verilerinden hız ifadesi bulma

Bir maddenin derişimi değişirken diğerleri sabit tutulan iki deney karşılaştırılır: Derişim x katına çıkınca hız y katına çıkıyorsa xⁿ = y bağıntısından o maddenin derecesi n bulunur.

:::ornek Örnek 6 — Deney tablosundan hız ifadesi
2A(g) + B(g) → ürünler tepkimesi için sabit sıcaklıkta yapılan deneylerin sonuçları aşağıdadır:

- Deney 1: [A] = 0,1 M, [B] = 0,1 M, hız = 2·10⁻³ M/s
- Deney 2: [A] = 0,2 M, [B] = 0,1 M, hız = 8·10⁻³ M/s
- Deney 3: [A] = 0,2 M, [B] = 0,2 M, hız = 8·10⁻³ M/s

Buna göre hız ifadesi ve hız sabiti k aşağıdakilerin hangisinde birlikte doğru verilmiştir?

A) Hız = k[A]²[B]; k = 2
B) Hız = k[A][B]; k = 0,2
C) Hız = k[A]²; k = 0,2
D) Hız = k[A]²; k = 2·10⁻³
E) Hız = k[B]; k = 0,02
---
**1. adım — A'nın derecesi (deney 1 → 2):** [B] sabit, [A] 2 katına çıkmış, hız 8·10⁻³ / 2·10⁻³ = 4 katına çıkmış. 2ⁿ = 4 → n = 2.

**2. adım — B'nin derecesi (deney 2 → 3):** [A] sabit, [B] 2 katına çıkmış, hız değişmemiş. 2ᵐ = 1 → m = 0.

**3. adım — Hız ifadesi:** Hız = k[A]²; tepkime toplam 2. derecedir. Tepkime denklemindeki B'nin katsayısı 1 olduğu hâlde B hız ifadesinde yer almaz; demek ki tepkime **çok basamaklıdır**.

**4. adım — k:** Deney 1'den 2·10⁻³ = k · (0,1)² → k = 2·10⁻³ / 10⁻² = 0,2 (birimi M⁻¹·s⁻¹).

**Kontrol (deney 3):** 0,2 · (0,2)² = 0,2 · 0,04 = 8·10⁻³ ✓. A seçeneği hız ifadesini denklem katsayılarından yazan adayın tuzağıdır. **Doğru cevap: C.**
:::

### Mekanizma ve hız belirleyen basamak

Birçok tepkime ardışık **elementer basamaklar** üzerinden yürür; bu basamakların bütününe **mekanizma** denir.

- Basamaklar toplanınca net tepkime elde edilir.
- **Hızı en yavaş basamak belirler**; hız ifadesi yavaş basamağın girenlerine göre yazılır.
- **Ara ürün:** Bir basamakta oluşup sonraki basamakta harcanan türdür; net tepkimede görünmez.
- **Katalizör:** İlk basamakta harcanıp sonraki basamakta geri oluşan türdür; net tepkimede görünmez.
- Yavaş basamağın Ea'sı en büyüktür; PE diyagramında en yüksek tepe ona aittir. Diyagramda tepe sayısı basamak sayısını verir.

:::ornek Örnek 7 — Mekanizma çözümlemesi
Üst atmosferde gerçekleştiği kabul edilen iki basamaklı bir tepkime şöyledir:

1. Cl(g) + O₃(g) → ClO(g) + O₂(g)   (yavaş)
2. ClO(g) + O(g) → Cl(g) + O₂(g)   (hızlı)

Buna göre aşağıdakilerden hangisi **yanlıştır**?

A) Net tepkime O₃ + O → 2O₂'dir.
B) Cl katalizör olarak davranmıştır.
C) ClO bir ara üründür.
D) Tepkimenin hız ifadesi Hız = k[Cl][O₃]'tür.
E) Hız ifadesine O derişimi de yazılmalıdır.
---
**1. adım — Toplama:** Cl + O₃ + ClO + O → ClO + O₂ + Cl + O₂. Her iki tarafta Cl ve ClO sadeleşir: **O₃ + O → 2O₂** (A doğru).

**2. adım — Türler:** Cl birinci basamakta harcanıp ikincide geri oluşur → katalizör (B doğru). ClO birincide oluşup ikincide harcanır → ara ürün (C doğru).

**3. adım — Hız:** Yavaş basamak birincidir; Hız = k[Cl][O₃] (D doğru). O yalnız hızlı basamakta yer aldığı için hız ifadesine girmez; E yanlıştır.

Bu mekanizma, klor atomlarının ozon tabakasını neden bu kadar etkili biçimde incelttiğini açıklar: Tek bir Cl atomu tükenmeden çok sayıda O₃ molekülünü parçalayabilir. **Doğru cevap: E.**
:::

## 6. Kimyasal Denge

### Dengenin tanımı ve koşulları

Kapalı bir kapta tersinir bir tepkime başladığında ileri tepkimenin hızı azalır, geri tepkimenin hızı artar. **İleri ve geri tepkime hızları eşitlendiğinde sistem dengeye ulaşır.** Dengede:

- Gözlenebilir (makroskobik) özellikler (renk, basınç, derişim) **sabit kalır**.
- Tepkimeler **durmaz**; ileri ve geri tepkimeler aynı hızla sürer (**dinamik denge**). Örneğin dengedeki bir sisteme radyoaktif işaretli atom eklenirse bu atom zamanla hem girenlerde hem ürünlerde görülür.
- Derişimlerin **eşit** olması gerekmez; **sabit** olması gerekir.
- Denge, kapalı sistemde ve sabit sıcaklıkta kurulur; dengeye girenlerden de ürünlerden de başlanarak ulaşılabilir.

Dengeler **fiziksel** (kapalı kapta su ⇌ su buharı; doymuş çözeltide çözünme-çökelme) ya da **kimyasal** olabilir; tüm maddeler aynı fazdaysa **homojen**, farklı fazdaysa **heterojen** dengedir.

### Denge sabiti (Kc ve Kp)

aA + bB ⇌ cC + dD tepkimesi için **derişimler cinsinden denge sabiti**:

**Kc = [C]ᶜ·[D]ᵈ / ([A]ᵃ·[B]ᵇ)**

Hız ifadesinden farklı olarak denge ifadesinde üsler **her zaman denkleştirilmiş denklemdeki katsayılardır**. **Katılar ve saf sıvılar yazılmaz**: CaCO₃(k) ⇌ CaO(k) + CO₂(g) için Kc = [CO₂].

Gaz tepkimelerinde **kısmi basınçlar cinsinden** denge sabiti Kp kullanılır. İki sabit arasındaki bağıntı:

**Kp = Kc · (R·T)^Δn**   (Δn = ürünlerdeki gaz mol sayısı − girenlerdeki gaz mol sayısı)

Δn = 0 ise (H₂ + Cl₂ ⇌ 2HCl gibi) Kp = Kc'dir.

### K'nin yorumu ve manipülasyonu

- K çok büyükse (ör. 10¹⁰) denge **ürünler** lehinedir; tepkime neredeyse tamamlanır. K çok küçükse girenler lehinedir.
- K **birimsiz** düşünülür ve **yalnız sıcaklıkla** değişir.
- Tepkime **ters çevrilirse** yeni K = **1/K**.
- Katsayılar **n ile çarpılırsa** yeni K = **Kⁿ** (½ ile çarpılırsa √K).
- Tepkimeler **toplanırsa** denge sabitleri **çarpılır**: K(toplam) = K₁ · K₂.

Bu kurallar Hess yasasındaki ΔH kurallarına benzer; farkı, toplamanın yerini çarpmanın, işaret değişiminin yerini ters almanın, çarpmanın yerini üs almanın almasıdır.

### Denge hesapları: başlangıç-değişim-denge tablosu

Denge problemlerinde üç satırlık bir tablo kurulur: **başlangıç** miktarları, katsayılarla orantılı **değişim** (girenler −, ürünler +) ve **denge** miktarları. Kc'de **derişim** (mol / hacim) kullanılır; kap hacmi 1 L değilse mol sayıları hacme bölünmelidir.

:::ornek Örnek 8 — Denge derişimlerinin bulunması
H₂(g) + I₂(g) ⇌ 2HI(g) tepkimesi için belirli bir sıcaklıkta Kc = 64'tür. 1 L'lik kapalı bir kaba 0,5 mol H₂ ve 0,5 mol I₂ konuyor. Denge kurulduğunda kapta kaç mol HI bulunur?

A) 0,1
B) 0,4
C) 0,5
D) 0,8
E) 1,0
---
**1. adım — Tablo (1 L olduğu için mol = derişim):** Başlangıç → değişim → denge

- H₂: 0,5 → −x → 0,5 − x
- I₂: 0,5 → −x → 0,5 − x
- HI: 0 → +2x → 2x

**2. adım — Kc ifadesi:** 64 = (2x)² / [(0,5 − x)(0,5 − x)] = (2x)² / (0,5 − x)².

**3. adım — Karekök:** 8 = 2x / (0,5 − x) → 4 − 8x = 2x → 10x = 4 → x = 0,4.

**4. adım — Denge:** HI = 2 · 0,4 = 0,8 mol; H₂ = I₂ = 0,1 mol.

**Kontrol:** Kc = 0,8² / (0,1 · 0,1) = 0,64 / 0,01 = 64 ✓. B seçeneği x'in kendisidir; HI'nın katsayısı 2 olduğu için değişim 2x'tir. **Doğru cevap: D.**
:::

Bir başka örnek: 2 L'lik kapta 2 mol PCl₅(g) ısıtıldığında %50'si ayrışıyorsa (PCl₅ ⇌ PCl₃ + Cl₂) dengede 1'er mol PCl₅, PCl₃ ve Cl₂ bulunur. Derişimler 0,5'er M'dir ve Kc = (0,5 · 0,5) / 0,5 = 0,5'tir. Burada mol sayısını doğrudan yazıp Kc = 1 bulmak, hacmi hesaba katmamaktan doğan tipik bir hatadır.

### Tepkime oranı (Q)

Dengede olup olmadığı bilinmeyen bir anda Kc ifadesindeki gibi hesaplanan değere **tepkime oranı (Q)** denir.

| Durum | Anlamı | Tepkimenin yönü |
|---|---|---|
| Q < K | Ürünler henüz az | İleri (ürünler yönü) |
| Q = K | Sistem dengede | Net değişim yok |
| Q > K | Ürünler fazla | Geri (girenler yönü) |

:::ornek Örnek 9 — Q ile yön tayini
H₂(g) + I₂(g) ⇌ 2HI(g) tepkimesi için belirli bir sıcaklıkta Kc = 16'dır. 1 L'lik kapta herhangi bir anda 0,1 mol H₂, 0,1 mol I₂ ve 0,6 mol HI bulunuyor. Buna göre aşağıdakilerden hangisi doğrudur?

A) Sistem dengededir.
B) Q = 6'dır; tepkime ileri yönde ilerler.
C) Q = 36'dır; tepkime girenler yönünde ilerler.
D) Q = 36'dır; Kc bu değere yükselir.
E) Q = 60'tır; tepkime ileri yönde ilerler.
---
**1. adım:** Q = [HI]² / ([H₂][I₂]) = 0,6² / (0,1 · 0,1) = 0,36 / 0,01 = 36.

**2. adım:** Q (36) > Kc (16); ürünler dengedekinden fazladır. Sistem HI harcayarak **geri yönde** ilerler; Q azalarak 16'ya iner.

**3. adım:** K sıcaklık sabit olduğu için değişmez (D yanlış). E, HI'nın karesini almayan adayın bulduğu değerdir.

**Kontrol:** HI 0,4 mol olsaydı Q = 0,16 / 0,01 = 16 = Kc olurdu ve sistem dengede olurdu. **Doğru cevap: C.**
:::

## 7. Le Chatelier İlkesi

**Dengedeki bir sisteme dışarıdan bir etki yapılırsa sistem, bu etkiyi azaltacak yönde kayarak yeni bir dengeye ulaşır.**

Aşağıdaki tablo, N₂(g) + 3H₂(g) ⇌ 2NH₃(g)   ΔH < 0 dengesi üzerinden hazırlanmıştır:

| Etki | Dengenin kayma yönü | K |
|---|---|---|
| N₂ ya da H₂ eklemek | İleri (NH₃ yönü) | Değişmez |
| NH₃'ü ortamdan uzaklaştırmak | İleri | Değişmez |
| Hacmi küçültmek (basıncı artırmak) | Gaz mol sayısı az olan yön: ileri (4 mol → 2 mol) | Değişmez |
| Hacmi büyütmek | Gaz mol sayısı çok olan yön: geri | Değişmez |
| Sıcaklığı artırmak | Endotermik yön: geri | **Küçülür** |
| Sıcaklığı düşürmek | Ekzotermik yön: ileri | **Büyür** |
| Katalizör eklemek | Kaymaz; dengeye daha hızlı ulaşılır | Değişmez |
| Sabit hacimde soy gaz (He) eklemek | Kaymaz (kısmi basınçlar değişmez) | Değişmez |

Ek kurallar:

- **Δn(gaz) = 0** olan dengelerde (H₂ + I₂ ⇌ 2HI) hacim ya da basınç değişimi dengeyi kaydırmaz; ancak derişimler hep birlikte değişir.
- **Katı ya da saf sıvı eklemek veya çıkarmak** (yeterli miktar kaldığı sürece) dengeyi kaydırmaz.
- Endotermik bir tepkimede sıcaklık artışı **K'yi büyütür**; ekzotermikte küçültür. K'yi değiştiren **tek etken sıcaklıktır**.
- Renk değişimiyle gözlenen klasik örnek: N₂O₄(g, renksiz) ⇌ 2NO₂(g, kırmızı-kahverengi), ΔH > 0. Isıtılan tüpün rengi koyulaşır, soğutulan tüpün rengi açılır.

### Endüstriyel uygulama: Haber-Bosch yöntemi

Amonyak üretiminde (N₂ + 3H₂ ⇌ 2NH₃, ekzotermik) yüksek basınç dengeyi ürünlere kaydırır. Düşük sıcaklık da ürünleri lehine olsa da tepkimeyi çok yavaşlatır; bu nedenle **orta-yüksek bir sıcaklık** ve **demir esaslı katalizör** seçilerek hız ile verim arasında bir denge kurulur. Oluşan NH₃'ün sıvılaştırılıp ortamdan uzaklaştırılması da dengeyi ileri yöne çeker.

:::dikkat Sık yapılan hata: "Denge kayar" ile "K değişir"i karıştırmak
Derişim, basınç ve hacim değişimleri dengeyi **kaydırabilir** ama **K'yi değiştirmez**; sistem yeni derişimlerle **aynı K değerine** geri döner. K yalnız **sıcaklıkla** değişir. Bir diğer tuzak: Sıcaklık artışı dengeyi geri yöne kaydırsa bile **ileri ve geri tepkime hızlarının ikisi de artar**; yalnız geri tepkime (endotermik yön) daha çok artar.
:::

:::ornek Örnek 10 — Le Chatelier yargıları
2SO₂(g) + O₂(g) ⇌ 2SO₃(g)   ΔH < 0

dengesi ile ilgili

I. Sabit sıcaklıkta kabın hacmi küçültülürse SO₃'ün mol sayısı artar.
II. Sıcaklık artırılırsa Kc küçülür.
III. Sabit hacimde ortama O₂ eklenirse SO₂'nin mol sayısı azalır.
IV. Katalizör eklenirse dengedeki SO₃ miktarı artar.

yargılarından hangileri doğrudur?

A) Yalnız I
B) I ve II
C) II ve IV
D) I, II ve III
E) I, II, III ve IV
---
- **I. Doğru:** Hacim küçülünce basınç artar; denge gaz mol sayısının az olduğu yöne (3 molden 2 mole, ileri) kayar; SO₃ artar.
- **II. Doğru:** Tepkime ileri yönde ekzotermiktir; sıcaklık artınca denge geri kayar ve Kc küçülür.
- **III. Doğru:** O₂ eklenince denge O₂'yi harcayacak yöne (ileri) kayar; SO₂ harcanır, mol sayısı azalır.
- **IV. Yanlış:** Katalizör dengeyi kaydırmaz; yalnız dengeye daha kısa sürede ulaşılmasını sağlar.

**Doğru cevap: D.**
:::

## 8. Çözünürlük Dengesine Giriş (Kçç)

Suda az çözünen bir iyonik katı, doymuş çözeltisinde iyonlarıyla heterojen bir denge kurar. Bu dengenin sabitine **çözünürlük çarpımı (Kçç, Ksp)** denir. Katı ifadeye yazılmaz:

- AgCl(k) ⇌ Ag⁺(suda) + Cl⁻(suda)   **Kçç = [Ag⁺][Cl⁻] = s²**
- PbI₂(k) ⇌ Pb²⁺(suda) + 2I⁻(suda)   **Kçç = [Pb²⁺][I⁻]² = s · (2s)² = 4s³**

Burada **s**, molar çözünürlüktür (mol/L). Örneğin AgCl için Kçç = 1·10⁻¹⁰ ise s = 1·10⁻⁵ M'dir. Bir çözeltideki iyonların çarpımı (Q) Kçç'yi aşarsa **çökelme** olur. Çözeltiye ortak bir iyon eklenmesi (AgCl çözeltisine NaCl eklemek) dengeyi sola kaydırır ve çözünürlüğü azaltır; buna **ortak iyon etkisi** denir. Bu konu, AYT'de "sulu çözelti dengeleri" başlığı altında ayrıntılandırılır.

:::ornek Örnek 11 — Çözünürlük çarpımı (açık uçlu)
Belirli bir sıcaklıkta XY₂ tuzunun sudaki molar çözünürlüğü 1·10⁻³ mol/L'dir. (a) Tuzun Kçç değerini bulunuz. (b) Aynı sıcaklıkta 0,1 M Y⁻ iyonu içeren bir çözeltide çözünürlük artar mı, azalır mı?
---
**(a)** XY₂(k) ⇌ X²⁺(suda) + 2Y⁻(suda). Çözünürlük s = 10⁻³ ise [X²⁺] = 10⁻³ M, [Y⁻] = 2·10⁻³ M.

Kçç = [X²⁺][Y⁻]² = 10⁻³ · (2·10⁻³)² = 10⁻³ · 4·10⁻⁶ = **4·10⁻⁹**.

**(b)** Ortamda zaten Y⁻ iyonu bulunduğundan denge sola kayar (ortak iyon etkisi); **çözünürlük azalır**. Yaklaşık hesap: Kçç = s · (0,1)² → s = 4·10⁻⁹ / 10⁻² = 4·10⁻⁷ M; saf sudakinden (10⁻³ M) çok daha küçüktür.

**Kontrol:** Y⁻ derişimini 2s yerine s almak, Kçç'yi 10⁻⁹ bulduran en sık hatadır.
:::

## 9. Özet Tablo

| Kavram | Formül / kural |
|---|---|
| Ekzotermik / endotermik | ΔH < 0 / ΔH > 0 |
| Oluşum entalpisiyle ΔH | Σ ΔH°f(ürün) − Σ ΔH°f(giren) |
| Bağ enerjisiyle ΔH | Σ kırılan − Σ oluşan |
| Hess yasası | Ters: işaret değişir; ×n: ΔH×n; topla: ΔH topla |
| Kalorimetri | q = m·c·ΔT |
| Diyagram | ΔH = Ea(ileri) − Ea(geri) |
| Hız ifadesi | Hız = k[A]ᵃ[B]ᵇ (elementer ya da yavaş basamak); katı/saf sıvı yazılmaz |
| k | Yalnız sıcaklık ve katalizörle değişir |
| Mekanizma | Hızı yavaş basamak belirler; ara ürün oluşur-harcanır, katalizör harcanır-geri oluşur |
| Denge sabiti | Kc = [ürünler]^katsayı / [girenler]^katsayı |
| Kp - Kc | Kp = Kc(RT)^Δn |
| K manipülasyonu | Ters: 1/K; ×n: Kⁿ; toplama: K₁·K₂ |
| Q | Q < K ileri; Q > K geri; Q = K denge |
| K'yi değiştiren | Yalnız sıcaklık |
| Kçç (XY₂ türü) | 4s³ |

:::akilda Akılda kalsın
- **Katalizör "hız" işidir, "denge" işi değildir:** Ea ve k değişir; ΔH, K ve denge konumu değişmez.
- **Sıcaklık hem hızı hem K'yi değiştiren tek etkendir.**
- **Hız ifadesinde üs deneyden, denge ifadesinde üs denklemden gelir.**
- **Hess'te toplama, dengede çarpma:** ΔH'ler toplanır, K'ler çarpılır.
- **Katı ve saf sıvı hiçbir ifadeye girmez:** ne hız ne denge.
:::

## 10. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Olay sınıflandırma:** Ekzotermik-endotermik ayrımı; istisnalar (N₂'nin yanması endotermik, iyonlaşma endotermik).
2. **ΔH hesapları:** Oluşum entalpisi, Hess yasası, bağ enerjisi; çoğunlukla bir de "kaç gram ... kaç kJ" adımı eklenir.
3. **PE diyagramı:** Ea(ileri), Ea(geri), ΔH ve katalizörün etkisi; çok basamaklı diyagramda yavaş basamak (en yüksek tepe).
4. **Hız faktörleri ve hız ifadesi:** Deney tablosundan derece bulma; hacim değişince hızın kaç katına çıktığı.
5. **Mekanizma:** Net tepkime, ara ürün, katalizör, hız ifadesi.
6. **Denge:** Kc/Kp yazma, başlangıç-değişim-denge tablosu, K manipülasyonu, Q ile yön tayini.
7. **Le Chatelier:** Çoklu yargı soruları (I, II, III); her etkinin K'ye etkisini ayrıca sorgulayın.

### Çözüm stratejileri

- ΔH sorularında **formülün sırasını** kontrol edin: Oluşum entalpisinde "ürün − giren", bağ enerjisinde "kırılan − oluşan".
- Hacim değişimi sorularında önce **derişimin kaç katına çıktığını** yazın; sonra hız ifadesindeki üslere uygulayın. Örneğin tek basamaklı 2NO + O₂ → 2NO₂ tepkimesinde hacim yarıya inerse hız 2² · 2 = 8 katına çıkar.
- Denge tablosunda **hacmi** unutmayın ve sonucu K'ye geri koyarak kontrol edin.
- Le Chatelier sorularında üç ayrı soru sorun: "Denge hangi yöne kayar? Hangi madde artar/azalır? K değişir mi?"

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Kimya Dersi Öğretim Programı'nın 11. sınıf "Kimyasal Tepkimelerde Enerji", "Kimyasal Tepkimelerde Hız" ve "Kimyasal Tepkimelerde Denge" ünitelerinin kazanımları ile YKS (AYT) Kimya kapsamı esas alınarak özgün olarak hazırlanmıştır. Oluşum entalpisi ve bağ enerjisi değerleri, sınavlarda yaygın kullanılan yuvarlanmış değerlerdir; bağ enerjileri ortalama değer olduğundan bu yolla bulunan ΔH yaklaşık sonuçtur. Örneklerdeki K ve Kçç değerleri hesap amaçlıdır.
:::
