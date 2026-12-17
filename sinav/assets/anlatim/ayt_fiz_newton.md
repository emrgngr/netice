:::bilgi Bu konuda neler öğreneceksiniz?
- Newton'un üç hareket yasasını ve bu yasalarla ilgili yaygın kavram yanılgılarını
- Net kuvveti vektörel olarak bulup ivmeyi hesaplamayı; serbest cisim diyagramı çizmeyi
- Statik ve kinetik sürtünme kuvvetini, açılı kuvvetlerde normal kuvvetin değişimini
- Bağlı cisimler, makaralı düzenekler ve eğik düzlemde ivme ile ip gerilmesi hesabını
- Asansörde görünür ağırlığı ve ivmeli araçta sarkacın sapmasını
- Sabit ivmeli hareketin dört denklemini, konum-hız-ivme grafiklerinin eğim ve alan yorumunu, yetişme ve karşılaşma problemlerini
:::

Newton'un hareket yasaları, klasik mekaniğin bel kemiğidir: bir cisme hangi kuvvetlerin etki ettiği bilinirse hareketinin nasıl değişeceği öngörülebilir. AYT Fizikte bu konu iki ayrı soru ailesi üretir. Birincisi **dinamik** sorularıdır: bağlı cisimler, eğik düzlem, sürtünme ve asansör. İkincisi **kinematik** sorularıdır: sabit ivmeli hareket denklemleri ve özellikle grafik yorumu. İki aile birleştiğinde, örneğin hız-zaman grafiğinden net kuvvet istenen sorular ortaya çıkar. Bu konuda başarının anahtarı, her soruda önce **kuvvet diyagramını** çizmek ve bir pozitif yön belirlemektir.

## 1. Kuvvet ve Newton'un Birinci Yasası

Kuvvet, bir cismin hareket durumunu ya da şeklini değiştirebilen etkidir; vektörel bir büyüklüktür ve birimi newtondur (N). Bir cisme etki eden tüm kuvvetlerin vektörel toplamına **net kuvvet** denir.

**Birinci yasa (eylemsizlik):** Bir cisme etki eden net kuvvet sıfırsa cisim durgunsa durgun kalır, hareketliyse sabit hızla doğrusal hareketine devam eder. Cismin hareket durumunu koruma eğilimine eylemsizlik, bu eğilimin ölçüsüne **kütle** denir.

Bu yasanın en önemli sonucu şudur: **hareket için kuvvet gerekmez, hareketin değişmesi için kuvvet gerekir.** Sabit hızla giden bir araçta motorun ürettiği itme, sürtünme ve hava direncini dengeler; net kuvvet sıfırdır. Aristoteles'ten kalan "hareket eden cisme hareket yönünde kuvvet etki eder" düşüncesi bugün hâlâ öğrencilerin en yaygın kavram yanılgısıdır.

:::ornek Örnek 1 — Denge ve sabit hız (öncüllü)
Hava direncinin önemsiz olduğu bir ortamda sabit hızla düşey olarak yükselen bir sıcak hava balonu için

I. Balona etki eden net kuvvet sıfırdır.
II. Balona etki eden kaldırma kuvveti, balonun toplam ağırlığına eşittir.
III. Balona hareket yönünde bir net kuvvet etki etmektedir.

yargılarından hangileri doğrudur?

A) Yalnız I
B) Yalnız III
C) I ve II
D) II ve III
E) I, II ve III
---
Sabit hız, ivmenin sıfır olduğunu gösterir; Newton'un birinci yasasına göre net kuvvet sıfırdır, I doğrudur. Hava direnci yoksa balona yalnız kaldırma kuvveti ve ağırlık etki eder; net kuvvetin sıfır olması bunların eşit olmasını gerektirir, II doğrudur. III, "hareket varsa net kuvvet vardır" yanılgısının ifadesidir ve yanlıştır. **Doğru cevap: C.**
:::

**Sınav ipucu:** Soru kökünde "sabit hızla" ifadesini gördüğünüz anda net kuvveti sıfır yazın; bu, sürtünme ya da çekme kuvvetini bulmanın en kısa yoludur.

## 2. İkinci Yasa: Net Kuvvet ve İvme

**İkinci yasa:** Bir cismin ivmesi, ona etki eden net kuvvetle doğru, kütlesiyle ters orantılıdır ve net kuvvetle aynı yöndedir:

F(net) = m·a

Bu bağıntıdan 1 N = 1 kg·m/s² olduğu görülür. Yasanın uygulanması için şu sıra izlenir:

1. Cismi seçin ve üzerine etki eden tüm kuvvetleri (ağırlık, normal kuvvet, sürtünme, ip gerilmesi, uygulanan kuvvet) çizin.
2. Bir pozitif yön belirleyin; genellikle hareket yönü seçilir.
3. Kuvvetleri bileşenlerine ayırın; ivme doğrultusundaki bileşenleri toplayın.
4. F(net) = m·a yazın. İvmeye dik doğrultuda net kuvvet sıfırdır.

**Ağırlık** G = m·g, Dünya'nın cisme uyguladığı çekim kuvvetidir; kütle ise cismin değişmez özelliğidir. Net kuvvet-ivme grafiği orijinden geçen bir doğrudur ve eğimi kütleyi verir. Aynı kuvvetin farklı kütlelere kazandırdığı ivmeler kütlelerle ters orantılıdır.

:::ornek Örnek 2 — Açılı kuvvetlerle ivme
Sürtünmesiz yatay düzlemdeki 4 kg kütleli cisme, aralarındaki açı 120° olan ve her biri 20 N büyüklüğünde iki yatay kuvvet uygulanıyor. Cismin ivmesi kaç m/s²'dir?

A) 2,5
B) 5
C) 5√3
D) 10
E) 0
---
Eşit iki kuvvet arasındaki açı 120° ise bileşke kuvvetlerden birinin büyüklüğüne eşittir: 2·20·cos60° = 20 N. İvme 20/4 = 5 m/s².

10 m/s², kuvvetleri aynı yönlü sanıp 40 N almaktan doğar; 5√3 ise 60°'lik açıyla karıştırmaktır. Sıfır seçeneği, 120°'lik üç eşit kuvvetin dengesini iki kuvvete uygulamaktır. **Doğru cevap: B.**
:::

**Sınav ipucu:** Seçeneklerde ivmenin hem büyük hem küçük "aşırı" değerleri bulunur; bileşke kuvveti bulmadan ivmeye geçmeyin ve kuvvetleri asla skaler toplamayın.

## 3. Üçüncü Yasa: Etki ve Tepki

**Üçüncü yasa:** A cismi B'ye bir kuvvet uyguluyorsa B de A'ya eşit büyüklükte ve zıt yönlü bir kuvvet uygular. Etki-tepki kuvvetlerinin özellikleri:

- Büyüklükleri eşit, yönleri zıttır; aynı anda oluşur, aynı anda kaybolurlar.
- **Farklı cisimlere** etki ederler; bu nedenle birbirlerini dengelemezler.
- Aynı türdendirler: kütle çekimine kütle çekimi, temas kuvvetine temas kuvveti karşılık gelir.

Yürümek, yüzmek, roketin yükselmesi ve silahın geri tepmesi bu yasayla açıklanır. Yürürken ayağımız yeri geriye iter; yer de bizi ileriye iter. Bizi hızlandıran, **bize etki eden** tepki kuvvetidir.

:::ornek Örnek 3 — Etki-tepki çiftini tanıma
Yatay bir masa üzerinde duran kitap için aşağıdaki kuvvet çiftlerinden hangisi bir etki-tepki çiftidir?

A) Kitabın ağırlığı ile masanın kitaba uyguladığı normal kuvvet
B) Kitabın ağırlığı ile kitabın Dünya'yı çekme kuvveti
C) Masanın kitaba uyguladığı normal kuvvet ile masanın ağırlığı
D) Kitabın ağırlığı ile masanın ağırlığı
E) Kitabın masaya uyguladığı kuvvet ile masanın ağırlığı
---
Ağırlık, Dünya'nın kitabı çekmesidir; tepkisi, kitabın Dünya'yı aynı büyüklükte çekmesidir. Bu iki kuvvet farklı cisimlere (kitap ve Dünya) etki eder ve aynı türdendir (kütle çekimi).

Ağırlık ile normal kuvvet aynı cisme (kitaba) etki eder ve türleri farklıdır; eşit olmaları birinci yasa (denge) sonucudur, üçüncü yasa değil. Normal kuvvetin tepkisi, kitabın masaya uyguladığı temas kuvvetidir. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata: Denge kuvvetlerini etki-tepki sanmak
Eşit büyüklükte ve zıt yönlü her kuvvet çifti etki-tepki çifti değildir. Testi şudur: iki kuvvet **aynı cisme** etki ediyorsa etki-tepki olamaz. Asansör ivmeli hareket ederken ağırlık ile normal kuvvet eşit bile değildir; ama etki-tepki çiftleri her koşulda eşit kalır.
:::

**Sınav ipucu:** Etki-tepki sorularında kuvvetleri "A'nın B'ye uyguladığı kuvvet" kalıbında yazın; tepkisi her zaman harflerin yer değiştirmesiyle elde edilir.

## 4. Sürtünme Kuvveti

Birbirine temas eden yüzeyler arasında, bağıl harekete ya da hareket eğilimine karşı koyan kuvvete sürtünme denir.

**Statik sürtünme:** Cisim kaymıyorken oluşur. Büyüklüğü sabit değildir; uygulanan kuvveti dengeleyecek kadar oluşur ve en çok f(s,max) = μs·N değerine ulaşır. Kuvvet bu sınırı aştığında cisim kaymaya başlar.

**Kinetik sürtünme:** Cisim kayarken oluşur: f(k) = μk·N. Genellikle μk < μs'dir; bu yüzden kaymaya başlatmak, kaymayı sürdürmekten daha zordur. Kinetik sürtünme yüzey alanına ve (makul hızlarda) cismin hızına bağlı değildir; yüzeylerin cinsine ve normal kuvvete bağlıdır.

**Normal kuvvet her zaman mg değildir.** Yatay düzlemde F kuvveti yatayla θ açısı yapacak biçimde:

- yukarı doğru çekilirse N = mg − F·sinθ (normal kuvvet ve sürtünme azalır),
- aşağı doğru itilirse N = mg + F·sinθ (normal kuvvet ve sürtünme artar).

Sürtünme kuvveti-uygulanan kuvvet grafiğinde önce 45°'lik bir doğru (statik bölge), sınır değerde bir tepe ve ardından yatay bir çizgi (kinetik bölge) görülür.

:::ornek Örnek 4 — Aşağı doğru itilen sandık
Yatay zemindeki 10 kg kütleli sandık, yatayla 37° açı yapan ve aşağı doğru yönelmiş 100 N'luk kuvvetle itiliyor. Sandık ile zemin arasındaki kinetik sürtünme katsayısı 0,2 olduğuna göre sandığın ivmesi kaç m/s²'dir? (g = 10 m/s²; sin37° = 0,6; cos37° = 0,8)

A) 4,8
B) 6
C) 6,8
D) 8
E) 3,2
---
Düşey bileşen 100·0,6 = 60 N sandığı zemine bastırır: N = 100 + 60 = 160 N. Sürtünme 0,2·160 = 32 N. Yatay bileşen 100·0,8 = 80 N. İvme (80 − 32)/10 = 4,8 m/s².

N'yi ağırlığa eşit alırsanız sürtünme 20 N ve ivme 6 m/s² çıkar. 6,8 m/s² ise normal kuvveti azalmış sanmaktır (100 − 60 = 40 N). Aşağı itme normal kuvveti artırır; bu yüzden el arabasını itmek yerine çekmek daha kolaydır. **Doğru cevap: A.**
:::

:::dikkat Sık yapılan hata: Statik sürtünmeyi her zaman μs·N almak
Duran bir cisme 15 N kuvvet uygulanıyorsa ve μs·N = 20 N ise sürtünme 20 N değil 15 N'dur. μs·N yalnızca kaymanın eşiğindeki **en büyük** değerdir. Eğik düzlemde duran cisimde de sürtünme mg·sinθ kadardır, μs·mg·cosθ değil.
:::

**Sınav ipucu:** Sürtünmeli soruda önce cismin kayıp kaymadığını kontrol edin: uygulanan kuvveti μs·N ile karşılaştırın. Kaymıyorsa ivme sıfır ve sürtünme uygulanan kuvvete eşittir.

## 5. Bağlı Cisimler ve Makaralar

İple ya da temasla birbirine bağlı cisimler aynı büyüklükte ivmeyle hareket eder (ip gerilmez ve kopmazsa). İki yaklaşım vardır:

**Sistem yaklaşımı:** Tüm cisimler tek bir cisim gibi düşünülür. İç kuvvetler (ip gerilmeleri, temas kuvvetleri) birbirini götürür:

a = (hareket ettirici kuvvetler − engelleyici kuvvetler) / toplam kütle

**Tek cisim yaklaşımı:** İp gerilmesi gibi iç kuvvetler, sistemdeki tek bir cisme F(net) = m·a yazılarak bulunur. Pratik kural: **bir ip, arkasında kalan bütün kütleyi hızlandırır.** Sürtünmesiz düzlemde F kuvvetiyle çekilen bir dizide ip gerilmesi T = F·(arkadaki kütle)/(toplam kütle)'dir.

### Makaralı düzenekler

Ağırlıksız ve sürtünmesiz makara ipin yönünü değiştirir ama gerilmesini değiştirmez. **Atwood düzeneğinde** (iki ucunda m₁ > m₂ kütleleri sarkan makara):

a = (m₁ − m₂)·g/(m₁ + m₂), T = 2m₁m₂g/(m₁ + m₂)

Gerilme her zaman iki ağırlığın arasındadır: hafif cismi hızlandıracak kadar büyük, ağır cismin düşmesine izin verecek kadar küçük.

:::ornek Örnek 5 — Masa ve sarkan cisim
Sürtünmesiz yatay masa üzerindeki 8 kg kütleli cisim, masanın kenarındaki makaradan geçen iple 2 kg kütleli sarkan bir cisme bağlıdır. Sistem serbest bırakıldığında ipteki gerilme kuvveti kaç N'dur? (g = 10 m/s²)

A) 20
B) 16
C) 10
D) 8
E) 4
---
Hareket ettirici kuvvet sarkan cismin ağırlığıdır: 20 N. Toplam kütle 10 kg, ivme 2 m/s². İp masadaki cismi hızlandırır: T = 8·2 = 16 N.

Kontrol: sarkan cisim için 20 − T = 2·2 → T = 16 N. Gerilmeyi sarkan cismin ağırlığına (20 N) eşit almak, sistemi duruyor sanmaktır; hareket varken gerilme bu değerden küçüktür. **Doğru cevap: B.**
:::

:::ornek Örnek 6 — Makarayı taşıyan ip
Tavana bir iple asılı, ağırlıksız ve sürtünmesiz bir makaranın iki yanından 6 kg ve 4 kg kütleli cisimler sarkmaktadır. Sistem serbest bırakıldığında makarayı tavana bağlayan ipteki gerilme kuvveti kaç N olur? (g = 10 m/s²)

A) 100
B) 96
C) 48
D) 120
E) 80
---
İvme a = (60 − 40)/10 = 2 m/s². Hafif cisim için T − 40 = 4·2 → T = 48 N. Makaraya aşağı yönde iki ip parçası (her biri 48 N) etki eder; tavan ipindeki gerilme 2·48 = 96 N olur.

100 N, cisimlerin toplam ağırlığıdır; bu değer ancak sistem dengede olsaydı geçerliydi. Sistem ivmeli hareket ederken ağır cisim aşağı inip hafif cisim yükseldiği için kütle merkezi aşağı ivmelenir ve tavan ipi toplam ağırlıktan daha az gerilir. **Doğru cevap: B.**
:::

**Sınav ipucu:** Bağlı cisim sorularında önce sistem ivmesini bulun, sonra en az kuvvetin etki ettiği cismi seçerek gerilmeyi hesaplayın; bu, işlem sayısını en aza indirir.

## 6. Eğik Düzlem

Eğim açısı θ olan bir düzlemde ağırlık iki bileşene ayrılır:

- Düzleme paralel bileşen: mg·sinθ (cismi aşağı kaydırmaya çalışır)
- Düzleme dik bileşen: mg·cosθ (normal kuvveti belirler: N = mg·cosθ)

| Durum | İvme |
|---|---|
| Sürtünmesiz, serbest bırakılan | a = g·sinθ |
| Sürtünmeli, aşağı kayan | a = g(sinθ − μ·cosθ) |
| Sürtünmeli, yukarı fırlatılan (çıkış) | a = g(sinθ + μ·cosθ), yavaşlatıcı |
| Kaymama koşulu | μs ≥ tanθ |

Sürtünmesiz eğik düzlemde ivme kütleden bağımsızdır. Sürtünme her zaman bağıl harekete zıttır: çıkışta aşağı, inişte yukarı yönlüdür. Bu yüzden yukarı fırlatılan cismin çıkış ivmesi iniş ivmesinden büyüktür ve çıkış süresi iniş süresinden kısadır.

:::ornek Örnek 7 — Sürtünmeli eğik düzlemde iniş
Eğim açısı 37° olan eğik düzlemin tepesinden durgun hâlde bırakılan cisim, düzlem boyunca 8 m kayıyor. Kinetik sürtünme katsayısı 0,25 olduğuna göre cismin bu noktadaki hızı kaç m/s'dir? (g = 10 m/s²; sin37° = 0,6; cos37° = 0,8)

A) 4
B) 4√6
C) 8
D) 4√3
E) 16
---
a = g(sinθ − μ·cosθ) = 10(0,6 − 0,25·0,8) = 10·0,4 = 4 m/s². v² = 2·4·8 = 64 → v = 8 m/s.

Sürtünme ihmal edilirse a = 6 m/s² ve v = √96 = 4√6 m/s olur; bu, en güçlü çeldiricidir. 16 m/s ise v² yerine v = 2ax yazmanın sonucudur. **Doğru cevap: C.**
:::

:::ornek Örnek 8 — Sabit hızla yukarı çekme
Eğim açısı 37° olan eğik düzlemde 10 kg kütleli bir kutu, düzleme paralel F kuvvetiyle sabit hızla yukarı çekiliyor. Kinetik sürtünme katsayısı 0,5 olduğuna göre F kaç N'dur? (g = 10 m/s²; sin37° = 0,6; cos37° = 0,8)

A) 20
B) 40
C) 60
D) 80
E) 100
---
Sabit hız → net kuvvet sıfır. Aşağı yönde iki kuvvet vardır: paralel bileşen 100·0,6 = 60 N ve sürtünme 0,5·100·0,8 = 40 N. F = 60 + 40 = 100 N.

60 N sürtünmeyi unutmaktır; 20 N ise sürtünmeyi yukarı yönde düşünmektir (60 − 40). Kutu yukarı hareket ettiği için sürtünme aşağı yönlüdür. **Doğru cevap: E.**
:::

**Sınav ipucu:** Eğik düzlemde ilk iş sürtünmenin yönünü belirlemektir: önce cismin hangi yöne hareket ettiğini (ya da etme eğiliminde olduğunu) bulun, sürtünmeyi tersine çizin.

## 7. Asansör, Görünür Ağırlık ve İvmeli Araçlar

Baskül, üzerindeki kişiye uyguladığı normal kuvveti gösterir. Yukarı yön pozitif alınırsa N − mg = m·a, yani:

N = m(g + a)

| Asansörün hareketi | İvme yönü | Baskül |
|---|---|---|
| Yukarı hızlanıyor | Yukarı | mg'den büyük |
| Yukarı yavaşlıyor | Aşağı | mg'den küçük |
| Aşağı hızlanıyor | Aşağı | mg'den küçük |
| Aşağı yavaşlıyor | Yukarı | mg'den büyük |
| Sabit hız ya da durgun | Yok | mg |
| Serbest düşme | g, aşağı | 0 |

Baskülün gösterdiği değere **görünür ağırlık** denir; gerçek ağırlık (mg) değişmez.

**İvmeli araçta sarkaç:** a ivmesiyle hızlanan bir aracın tavanından sarkan cisim, ivmenin tersine doğru sapar ve araca göre dengede kaldığında düşeyle yaptığı açı tanθ = a/g bağıntısını sağlar. Bu düzenek basit bir ivmeölçerdir.

:::ornek Örnek 9 — Baskülden hareketi yorumlama
Kütlesi 50 kg olan bir öğrenci, hareket eden bir asansördeki baskülde ağırlığını 400 N olarak okuyor. Buna göre asansörün hareketi için

I. Yukarı yönde yavaşlıyor olabilir.
II. Aşağı yönde hızlanıyor olabilir.
III. İvmesinin büyüklüğü 2 m/s²'dir.

yargılarından hangileri doğrudur? (g = 10 m/s²)

A) Yalnız III
B) I ve II
C) I ve III
D) II ve III
E) I, II ve III
---
Gerçek ağırlık 500 N, görünür ağırlık 400 N'dur. mg − N = m·a → 100 = 50·a → a = 2 m/s², yönü aşağıdır. Aşağı yönlü ivme iki hareketle sağlanır: yukarı giderken yavaşlama ya da aşağı giderken hızlanma. Üç yargı da doğrudur.

Baskül bilgisi yalnız ivmeyi verir; hızın yönü hakkında tek başına bilgi vermez. "Görünür ağırlık azaldıysa asansör aşağı iniyordur" yargısı bu yüzden kesin değildir. **Doğru cevap: E.**
:::

:::dikkat Sık yapılan hata: Hareket yönünü ivme yönü sanmak
"Asansör yukarı çıkıyor, öyleyse baskül fazla gösterir" düşüncesi yanlıştır. Yukarı çıkarken yavaşlayan asansörde ivme aşağı yönlüdür ve baskül **az** gösterir. Asansör sorularında her zaman ivmenin yönünü belirleyin; hızın yönü yalnızca ivmenin işaretini bulmak için kullanılır.
:::

**Sınav ipucu:** Asansör hız-zaman grafiğiyle verilmişse her aralıkta eğimi (ivmeyi) okuyup N = m(g + a) yazın; grafiğin yükselen, yatay ve inen parçaları sırasıyla fazla, normal ve az ağırlığa karşılık gelir (yukarı hareket için).

## 8. Sabit İvmeli Hareket Denklemleri

İvmenin büyüklüğü ve yönü değişmiyorsa hareket sabit ivmelidir. Dört temel denklem:

- v = v₀ + a·t
- x = v₀·t + ½·a·t²
- v² = v₀² + 2·a·x (zamansız hız denklemi)
- x = [(v₀ + v)/2]·t (ortalama hız ile yol)

Bilinen ve istenen büyüklüklere göre denklem seçilir: zaman verilmemiş ve istenmiyorsa üçüncü denklem, ivme bilinmiyorsa dördüncü denklem en hızlısıdır.

### Kullanışlı sonuçlar

- Durgun hâlden başlayan harekette ardışık eşit zaman aralıklarında alınan yollar 1 : 3 : 5 : 7 … oranındadır; ilk t, 2t, 3t sürelerinde alınan toplam yollar ise 1 : 4 : 9 oranındadır.
- n. saniyede alınan yol: x(n) = v₀ + a(2n − 1)/2.
- Düzgün yavaşlayıp duran hareket, zamanda tersine çevrilince durgun hâlden hızlanan harekete dönüşür. Son saniyedeki yol ½·a'dır.
- Duruş mesafesi x = v₀²/(2a): hız iki katına çıkarsa mesafe dört katına çıkar.
- Toplam duruş mesafesi = tepki mesafesi (v·t(tepki)) + fren mesafesi (v²/2a).

:::ornek Örnek 10 — Zamansız hız denklemi
Bir yarış aracının hızı 100 m'lik düz bir yol boyunca düzgün olarak 10 m/s'den 30 m/s'ye çıkıyor. Aracın ivmesi kaç m/s²'dir?

A) 2
B) 4
C) 5
D) 8
E) 0,2
---
Süre verilmediği için v² = v₀² + 2ax kullanılır: 900 = 100 + 2·a·100 → 200a = 800 → a = 4 m/s².

Kontrol: ortalama hız 20 m/s, süre 100/20 = 5 s, ivme (30 − 10)/5 = 4 m/s² ✓. 2 m/s², hız farkını yola bölmekten (20/10) doğan bir karışıklıktır. **Doğru cevap: B.**
:::

:::ornek Örnek 11 — Son saniyedeki yol
Sabit ivmeyle yavaşlayarak duran bir bisikletli, durmadan önceki son 1 saniyede 2 m yol alıyor. Bisikletlinin yavaşlama ivmesinin büyüklüğü kaç m/s²'dir?

A) 1
B) 2
C) 4
D) 6
E) 8
---
Hareketi zamanda tersine çevirin: bisikletli durgun hâlden a ivmesiyle hızlanıyormuş gibi düşünülür. İlk 1 s'deki yol ½·a·1² = 2 m → a = 4 m/s².

2 m/s² seçeneği yolu doğrudan ivme sanmaktır. Bu tersine çevirme yöntemi, ilk hızı bilinmeyen yavaşlama sorularında işlemi tek satıra indirir. **Doğru cevap: C.**
:::

**Sınav ipucu:** Denklem seçmeden önce v₀, v, a, x ve t'den hangi üçünün bilindiğini yazın; istenen dördüncü büyüklüğü içeren ve beşinciyi içermeyen denklemi seçin.

## 9. Hareket Grafikleri

Grafik soruları AYT Fizikte mekaniğin en sık sorulan biçimidir. Üç grafik ve iki işlem (eğim, alan) bilinmelidir.

| Grafik | Eğim | Alan |
|---|---|---|
| Konum-zaman | Hız | Anlamsız |
| Hız-zaman | İvme | Yer değiştirme |
| İvme-zaman | (Sınav kapsamı dışı) | Hız değişimi |

### Konum-zaman grafiği

Düz doğru sabit hızı, yatay doğru durgunluğu gösterir. Eğri ise ivmeli harekettir: eğimi artan eğri hızlanmayı, eğimi azalan eğri yavaşlamayı anlatır. Sabit ivmeli hareketin konum-zaman grafiği paraboldür; parabolün tepe noktasında hız sıfırdır ve cisim yön değiştirir. İki grafiğin kesiştiği an cisimler aynı konumdadır.

### Hız-zaman grafiği

Eğim ivmeyi, eğrinin altında kalan alan yer değiştirmeyi verir. Zaman ekseninin altındaki alan negatif yer değiştirmedir. Grafik zaman eksenini kestiği anda cisim **yön değiştirir**. Alınan yol ise alanların mutlak değerlerinin toplamıdır. İki hız-zaman grafiğinin kesiştiği an hızlar eşittir; cisimlerin yan yana olduğu anlamına gelmez.

### İvme-zaman grafiği

Alan hız değişimini verir. Hızın kendisini bulmak için başlangıç hızı bilinmelidir. Negatif ivme her zaman yavaşlama anlamına gelmez: hız da negatifse cisim hızlanır. Hızlanma ya da yavaşlama, hız ile ivmenin işaretlerinin aynı ya da zıt olmasına bağlıdır.

:::ornek Örnek 12 — Hız-zaman grafiği yorumu (öncüllü)
Doğrusal yolda hareket eden bir cismin hızı t = 0 anında −4 m/s'dir ve düzgün artarak t = 4 s anında +4 m/s olmaktadır. Buna göre

I. Cisim t = 2 s anında yön değiştirir.
II. Cismin ivmesi +2 m/s²'dir ve sabittir.
III. Cismin 0–4 s aralığındaki yer değiştirmesi sıfırdır.

yargılarından hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve III
D) II ve III
E) I, II ve III
---
Hız t = 2 s'de sıfırdan geçer ve işaret değiştirir; cisim yön değiştirir, I doğrudur. Eğim (4 − (−4))/4 = +2 m/s² sabittir, II doğrudur. 0–2 s'deki alan −4 m, 2–4 s'deki alan +4 m'dir; toplam yer değiştirme sıfır, III doğrudur. Alınan yol ise 8 m'dir.

İlk 2 s'de ivme pozitif olduğu hâlde cisim yavaşlar, çünkü hız negatiftir. **Doğru cevap: E.**
:::

:::ornek Örnek 13 — İvme-zaman grafiğinden yol
Durgun hâlden harekete başlayan bir cismin ivmesi 0–2 s aralığında +3 m/s², 2–4 s aralığında sıfır, 4–5 s aralığında −6 m/s²'dir. Cismin 0–5 s aralığında aldığı yol kaç metredir?

A) 12
B) 15
C) 18
D) 21
E) 24
---
Önce hızlar: v(2) = 3·2 = 6 m/s; 2–4 s'de hız 6 m/s sabit; v(5) = 6 − 6·1 = 0.

Yollar: 0–2 s'de ½·3·4 = 6 m; 2–4 s'de 6·2 = 12 m; 4–5 s'de ortalama hız 3 m/s ile 3 m. Toplam 6 + 12 + 3 = 21 m.

İvme-zaman grafiğinin alanını yol sanmak (6 + 0 + 6 = 12) en sık hatadır; o alan hız değişimini verir. Hız-zaman grafiğini çizip altındaki alanı bulmak en güvenli yoldur. **Doğru cevap: D.**
:::

:::dikkat Sık yapılan hata: Kesişme noktalarını karıştırmak
Konum-zaman grafiklerinin kesişmesi **aynı konum** (karşılaşma), hız-zaman grafiklerinin kesişmesi **aynı hız** demektir. Hız-zaman grafiğinde kesişme anında cisimler çoğu zaman yan yana değildir; aralarındaki uzaklık o anda en büyük ya da en küçük olur.
:::

**Sınav ipucu:** Grafik sorusunda önce eksenleri okuyun ve "eğim ne, alan ne?" sorusunu cevaplayın. Gerekirse verilen grafiği hız-zaman grafiğine dönüştürün; en çok bilgiyi bu grafik taşır.

## 10. İki Cismin Hareketi: Yetişme ve Karşılaşma

İki cisim problemlerinde her cisim için ayrı konum denklemi yazılır ve ortak bir başlangıç noktası seçilir.

- **Yetişme / karşılaşma:** x(K) = x(L) eşitliği kurulur.
- **En büyük ya da en küçük uzaklık:** Hızların eşit olduğu anda gerçekleşir. Hız-zaman grafiğinde bu, iki doğrunun kesiştiği andır; uzaklık iki grafik arasındaki alandır.
- Zıt yönde birbirine yaklaşan cisimlerde aldıkları yolların toplamı aradaki uzaklığa eşittir.

:::ornek Örnek 14 — Birbirine doğru hareket
Aralarında 200 m bulunan K ve L araçlarından K durgun hâlden 2 m/s² sabit ivmeyle L'ye doğru harekete başladığı anda L, K'ye doğru 10 m/s sabit hızla geçiyor. Araçlar kaç saniye sonra karşılaşır?

A) 5
B) 8
C) 10
D) 12
E) 20
---
Aldıkları yolların toplamı 200 m olmalıdır: ½·2·t² + 10·t = 200 → t² + 10t − 200 = 0 → (t + 20)(t − 10) = 0 → t = 10 s.

Kontrol: K'nin yolu 100 m, L'nin yolu 100 m; toplam 200 m ✓. 20 s seçeneği L'nin tek başına 200 m'yi alma süresidir. **Doğru cevap: C.**
:::

:::ornek Örnek 15 — Hız-zaman grafiğiyle yetişme
Aynı noktadan aynı anda aynı yönde harekete başlayan K ve L araçlarından K 12 m/s sabit hızla, L durgun hâlden 3 m/s² sabit ivmeyle hareket ediyor. L, K'ye kaçıncı saniyede yetişir?

A) 4
B) 6
C) 8
D) 12
E) 16
---
Yetişme anında yer değiştirmeler eşittir: 12t = ½·3·t² → t = 8 s.

4 s, hızların eşitlendiği andır (3t = 12); o anda araçlar yan yana değil, aralarındaki uzaklık en büyüktür (12·4 − 24 = 24 m). Hız-zaman grafiğinde 8 s'ye kadar iki grafiğin altındaki alanlar eşitlenir. **Doğru cevap: C.**
:::

**Sınav ipucu:** "Yetişir", "karşılaşır", "yan yana gelir" ifadeleri konum eşitliğini; "en uzak", "en yakın" ifadeleri hız eşitliğini çağırır. Bu ayrım seçeneklerdeki ana tuzağı etkisiz kılar.

## 11. Özet Tablo

| Konu | Bağıntı / Kural |
|---|---|
| İkinci yasa | F(net) = m·a |
| Sürtünme | f(k) = μk·N; f(s) ≤ μs·N |
| Açılı çekme | N = mg ∓ F·sinθ |
| Bağlı cisimler | a = F(net)/Σm |
| Atwood | a = (m₁ − m₂)g/(m₁ + m₂) |
| Eğik düzlem | a = g(sinθ ∓ μcosθ) |
| Kaymama | μs ≥ tanθ |
| Asansör | N = m(g + a) |
| İvmeli araçta sarkaç | tanθ = a/g |
| Hız | v = v₀ + at |
| Konum | x = v₀t + ½at² |
| Zamansız | v² = v₀² + 2ax |
| Ardışık yollar | 1 : 3 : 5 : 7 |

:::akilda Akılda kalsın
Hareket için değil, hareketin **değişmesi** için kuvvet gerekir. İvme net kuvvetle aynı yöndedir; hız başka yönde olabilir. Etki-tepki çiftleri farklı cisimlere etki eder. Statik sürtünme gerektiği kadardır. Baskül ivmenin yönünü gösterir, hareketin yönünü değil. Hız-zaman grafiğinde eğim ivme, alan yer değiştirmedir; grafik zaman eksenini kesince cisim yön değiştirir.
:::

**Sınav ipucu:** Özet tablodaki eğik düzlem ve asansör satırlarındaki işaretleri (∓) koşullarıyla birlikte ezberleyin; sorularda kayıp puanların çoğu bu işaretlerden gelir.

## 12. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık karşılaşılan soru tipleri

1. **Kavram yanılgısı soruları:** "Hareket varsa kuvvet vardır", "ağırlık ile normal kuvvet etki-tepkidir" gibi yanlış yargıları içeren öncüllü sorular.
2. **Bağlı cisim hesapları:** Yatay düzlem, masa-sarkan cisim, Atwood, eğik düzlem-sarkan cisim; ivme, gerilme ya da belirli sürede alınan yol.
3. **Sürtünme analizi:** Kayıp kaymadığının kontrolü, açılı kuvvetle normal kuvvetin değişimi, kuvvet-ivme grafiğinden μ.
4. **Asansör:** Hız-zaman grafiği ya da baskül değerleri verilir; aralıklara göre görünür ağırlık veya mümkün hareketler istenir.
5. **Grafik dönüşümü:** Hız-zaman grafiğinden konum, ivme-zaman grafiğinden hız ya da yol; grafikten net kuvvet.
6. **İki araç problemleri:** Yetişme, karşılaşma, en büyük uzaklık.
7. **Günlük yaşam bağlamı:** Duruş mesafesi, tepki süresi, emniyet kemeri ve hava yastığı.

### Strateji önerileri

- **Diyagram önce:** Her cisim için kuvvetleri ayrı çizin; sistem yaklaşımı ile tek cisim yaklaşımını birbirini kontrol etmek için kullanın.
- **Sınır kontrolü:** Bulduğunuz gerilme iki ağırlık arasında mı? Sürtünmeli ivme sürtünmesizden küçük mü? Bu sorular hatayı yakalar.
- **Grafiği dönüştürün:** Karmaşık grafiklerde tek bir hız-zaman grafiği çizmek, eğim ve alan işlemlerini görünür kılar.
- **Simetri ve tersine çevirme:** Duran cisimlerde hareketi zamanda tersine çevirmek, son saniye sorularını hızla çözer.
- **Birim ve büyüklük kontrolü:** İvme değerleri genellikle g'den küçüktür (eğik düzlem ve bağlı cisimlerde ivme hiçbir zaman g'yi aşmaz, dışarıdan ek kuvvet yoksa).

### Çalışma önerisi

Önce tek cisim üzerinde kuvvet diyagramı çizme alışkanlığını kazanın, ardından bağlı cisimlere ve eğik düzleme geçin. Grafik sorularını her gün kısa setler hâlinde çözün; özellikle hız-zaman grafiğinin "yön değiştirme" ve "alan" yorumunu otomatikleştirin. Bu konu, atışlar ve enerji konularının da temelidir.

**Sınav ipucu:** AYT'de bu konudan gelen sorular çoğunlukla iki adımlıdır: önce ivme, sonra istenen büyüklük. İlk adımı doğru yapmak için kuvvet diyagramına ayırdığınız on saniye, sorunun tamamında zaman kazandırır.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Fizik Dersi Öğretim Programı'nın kuvvet ve hareket ünitesindeki Newton'un hareket yasaları, sürtünme kuvveti ve bir boyutta sabit ivmeli hareket kazanımları (ağırlıkla 11. sınıf; temel kavramlar 9. sınıfta) ile ÖSYM YKS AYT Fizik testinin kapsamı esas alınarak hazırlanmıştır. Türkiye Yüzyılı Maarif Modeli ile yenilenen programda ünite adları ve sınıf dağılımı değişebileceğinden güncel öğretim programı ve ÖSYM kılavuzu izlenmelidir. Örnek soruların tamamı özgündür; sayısal sonuçlar ayrıca hesaplanarak denetlenmiştir.
:::
