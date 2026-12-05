:::bilgi Bu konuda neler öğreneceksiniz?
- Von Neumann mimarisi, CPU'nun bileşenleri ve getir-çöz-yürüt döngüsü
- Veri, adres ve denetim yolları; adreslenebilir bellek hesabı
- Bellek hiyerarşisi, önbellek ve yerellik ilkesi; RAM-ROM türleri, depolama birimleri ve RAID
- Sayı sistemleri arasında dönüşüm, ikiye tümleyen, kayan nokta ve karakter kodlama
- Mantık kapıları ve doğruluk tabloları
- İşletim sisteminin görevleri, süreç durumları, CPU zamanlama hesapları
- Kilitlenme koşulları, sanal bellek, sayfa değiştirme algoritmaları ve dosya sistemleri
:::

## 1. Bilgisayar Mimarisi ve Donanım

ÖABT Bilişim Teknolojileri sınavında donanım soruları iki biçimde gelir: kavram-işlev eşleştirmesi (hangi birim ne yapar?) ve küçük hesaplamalar (adres yolu, CPU süresi, veri boyutu). Bu nedenle tanımları kısa ve kesin bilmek, formülleri birimlerle birlikte kullanabilmek gerekir.

### Von Neumann mimarisi

Günümüz genel amaçlı bilgisayarlarının büyük çoğunluğu **Von Neumann mimarisine** dayanır. Bu mimarinin ayırt edici özelliği **komutların ve verilerin aynı bellekte** saklanmasıdır (depolanmış program kavramı). Temel bileşenler şunlardır:

- **Merkezî işlem birimi (CPU):** Komutları yorumlayıp yürütür.
- **Ana bellek:** Çalışan program ve verileri geçici olarak tutar.
- **Giriş-çıkış (G/Ç) birimleri:** Klavye, fare, ekran, yazıcı, ağ kartı gibi aygıtlar.
- **Sistem yolu (bus):** Bileşenleri birbirine bağlayan iletim hatları.

Komut ve veri aynı yoldan taşındığı için bellek ile CPU arasındaki aktarım hızı darboğaz oluşturur; buna **Von Neumann darboğazı** denir. **Harvard mimarisinde** ise komut ve veri belleği ile yolları ayrıdır; bu yapı özellikle mikrodenetleyicilerde ve sayısal sinyal işlemcilerde görülür.

### CPU'nun bileşenleri

| Bileşen | Görevi |
|---|---|
| ALU (aritmetik-mantık birimi) | Toplama, çıkarma, karşılaştırma, VE/VEYA gibi işlemler |
| CU (denetim birimi) | Komutu çözer, diğer birimlere denetim sinyali gönderir |
| PC (program sayacı) | Sıradaki komutun adresini tutar |
| IR (komut yazmacı) | O an yürütülen komutu tutar |
| MAR (bellek adres yazmacı) | Erişilecek bellek adresini tutar |
| MDR (bellek veri yazmacı) | Bellekten okunan ya da yazılacak veriyi tutar |
| Bayrak yazmacı | Sıfır, taşma, elde, işaret gibi durum bitleri |

CPU **getir-çöz-yürüt** döngüsünü sürekli tekrarlar: PC'deki adres MAR'a aktarılır, komut bellekten MDR'ye ve oradan IR'ye gelir, PC bir sonraki komutu gösterecek biçimde artırılır (getir); CU komutu çözer (çöz); ALU ya da ilgili birim işlemi yapar (yürüt).

### Sistem yolları

- **Veri yolu:** Veriyi taşır, çift yönlüdür. Genişliği bir seferde aktarılan bit sayısını belirler.
- **Adres yolu:** CPU'dan belleğe/aygıta tek yönlü adres taşır. **n bitlik adres yolu 2ⁿ farklı adres** üretir.
- **Denetim yolu:** Okuma/yazma, saat, kesme gibi denetim sinyallerini taşır.

Örneğin 20 bitlik adres yolu 2²⁰ = 1.048.576 adres verir; bayt adreslemede bu 1 MB demektir. 32 bitte 4 GB, 64 bitte kuramsal olarak 16 EB'ye ulaşılır. 32 bitlik işletim sistemlerinin 4 GB'tan fazla RAM'i doğrudan kullanamamasının nedeni budur.

### İşlemci performansı

İşlemci süresi şu formülle hesaplanır:

CPU süresi = Komut sayısı × CPI ÷ Saat frekansı

Burada CPI (cycles per instruction), komut başına ortalama saat çevrimidir. Saat frekansı 3 GHz ise bir çevrim 1/(3 × 10⁹) saniye sürer. Performansı artırmanın üç yolu vardır: komut sayısını azaltmak (derleyici, komut kümesi), CPI'yi düşürmek (boru hattı, mimari) ve frekansı artırmak.

**Boru hattı (pipelining):** Bir komutun aşamaları (getir, çöz, yürüt, belleğe eriş, geri yaz) farklı komutlar için örtüştürülerek eş zamanlı yürütülür. Tek bir komutun süresi kısalmaz; birim zamanda biten komut sayısı (iş hacmi) artar.

**RISC ve CISC:** RISC (indirgenmiş komut kümesi) az sayıda, sabit uzunlukta, çoğu tek çevrimde biten komutlar kullanır; bellek erişimini yalnız yükle/sakla komutlarıyla yapar (ARM bu yaklaşımın tipik örneğidir). CISC (karmaşık komut kümesi) çok sayıda, değişken uzunlukta, bellekle doğrudan işlem yapabilen komutlar içerir (x86 geleneksel örnektir).

:::ornek Örnek 1 — işlem gerektiren soru
Bir program 4 × 10⁹ komuttan oluşmaktadır. Komut başına ortalama çevrim sayısı 2, işlemcinin saat frekansı 2 GHz'dir. Programın çalışma süresi kaç saniyedir?
A) 1
B) 2
C) 4
D) 8
E) 16
---
**Doğru cevap: C.** CPU süresi = (4 × 10⁹ × 2) / (2 × 10⁹) = 8 × 10⁹ / 2 × 10⁹ = 4 s. A ve B seçenekleri CPI ya da frekansın ihmal edilmesinden; 16, frekansla bölmek yerine çarpmaktan doğar. Formülde frekans paydadadır: Frekans arttıkça süre kısalır.
:::

**Sınav ipucu:** Mimari sorularında "aynı bellek" ifadesi Von Neumann'ı, "ayrı komut ve veri belleği" Harvard'ı işaret eder; yazmaç sorularında PC = sıradaki adres, IR = şimdiki komut eşleşmesini unutmayın.

## 2. Bellek Hiyerarşisi ve Depolama

### Hiyerarşi ve yerellik ilkesi

Bellek türleri hız, kapasite ve maliyet bakımından bir piramit oluşturur:

| Düzey | Teknoloji | Özellik |
|---|---|---|
| Yazmaç | CPU içinde flip-flop | En hızlı, en küçük |
| Önbellek (L1, L2, L3) | SRAM | Çok hızlı, pahalı |
| Ana bellek | DRAM | Orta hız, uçucu |
| SSD | NAND flash | Kalıcı, mekanik parça yok |
| HDD | Manyetik plaka | Kalıcı, yavaş, ucuz |

Önbelleğin işe yaramasının nedeni **yerellik ilkesidir**. *Zamansal yerellik:* Yakın zamanda erişilen veriye yakında yeniden erişilmesi olasıdır (döngü değişkenleri). *Uzamsal yerellik:* Erişilen adresin yakınındaki adreslere de erişilmesi olasıdır (dizi elemanları). Aranan veri önbellekte bulunursa **isabet (hit)**, bulunmazsa **ıska (miss)** olur.

Ortalama erişim süresi basitçe şöyle yaklaşık hesaplanabilir: isabet süresi + ıska oranı × ıska cezası. Örneğin isabet süresi 2 ns, ıska oranı %5, ıska cezası 100 ns ise ortalama süre 2 + 0,05 × 100 = 7 ns olur.

### RAM ve ROM türleri

- **SRAM:** Flip-flop tabanlıdır, tazeleme gerektirmez, hızlıdır, önbellekte kullanılır.
- **DRAM:** Kapasitörde yük tutar, periyodik tazeleme gerekir, yoğun ve ucuzdur; ana bellektir.
- **ROM:** Üretimde yazılır, değiştirilemez.
- **PROM:** Bir kez programlanabilir.
- **EPROM:** Morötesi ışıkla silinebilir.
- **EEPROM:** Elektrikle silinip yazılabilir; **flash bellek** bunun blok tabanlı, hızlı türüdür. Günümüzde BIOS/UEFI yazılımı flash bellekte saklanır.

RAM **uçucudur** (güç kesilince içerik kaybolur); ROM türleri ve flash **kalıcıdır**.

### Disk ve RAID

HDD'de erişim süresi = arama süresi (kafanın ilgili izi bulması) + dönme gecikmesi (sektörün kafa altına gelmesi) + aktarım süresi. 7200 dev/dk dönen bir diskte bir tur 60/7200 s ≈ 8,33 ms sürer; ortalama dönme gecikmesi yarım tur, yani ≈ 4,17 ms'dir.

| RAID | Yöntem | Arıza toleransı |
|---|---|---|
| RAID 0 | Şeritleme | Yok; tek disk arızası tüm veriyi kaybettirir |
| RAID 1 | Yansıtma | Bir disk bozulsa diğerinde kopya var |
| RAID 5 | Şeritleme + dağıtılmış eşlik (en az 3 disk) | Tek disk arızası |
| RAID 10 | Yansıtma + şeritleme | Her yansıtma çiftinden bir disk |

:::dikkat Sık yapılan hata
"RAID bir yedekleme yöntemidir" ifadesi yanlıştır. RAID donanım arızasına karşı süreklilik sağlar; yanlışlıkla silinen ya da fidye yazılımıyla şifrelenen dosya tüm disklerde aynı anda değişir. Yedekleme ayrı bir ortamda, ayrı bir kopya tutmaktır. Ayrıca RAID 0'ın "0" değeri "sıfır yedeklilik" diye akılda tutulabilir.
:::

:::ornek Örnek 2 — öncüllü soru

I. Önbellek, uzamsal yerellik sayesinde dizi elemanlarına ardışık erişimde etkilidir.

II. DRAM, tazeleme gerektirmediği için SRAM'den hızlıdır.

III. Flash bellek, EEPROM teknolojisinin bir türevidir.

Yukarıdaki ifadelerden hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve III
D) II ve III
E) I, II ve III
---
**Doğru cevap: C.** I doğrudur: Önbellek blok hâlinde veri getirdiğinden ardışık dizi erişiminde isabet oranı yüksektir. II yanlıştır: Tazeleme gerektiren DRAM'dir ve SRAM'den yavaştır. III doğrudur: Flash, elektrikle blok blok silinebilen EEPROM türevidir.
:::

**Sınav ipucu:** "Uçucu/kalıcı", "tazeleme ister/istemez", "önbellek/ana bellek" üçlüsünü bir tabloda ezberleyin; çeldiriciler genellikle SRAM ile DRAM'in yer değiştirilmesidir.

## 3. Sayı Sistemleri ve Veri Gösterimi

### Taban dönüşümleri

Bir sayının değeri, basamaklarının taban kuvvetleriyle çarpımları toplamıdır. Örneğin 1011₂ = 1 × 2³ + 0 × 2² + 1 × 2¹ + 1 × 2⁰ = 11.

**Onluktan başka tabana (tam kısım):** Sayı tabana art arda bölünür, kalanlar **sondan başa** yazılır.

| Bölme | Bölüm | Kalan |
|---|---|---|
| 156 ÷ 2 | 78 | 0 |
| 78 ÷ 2 | 39 | 0 |
| 39 ÷ 2 | 19 | 1 |
| 19 ÷ 2 | 9 | 1 |
| 9 ÷ 2 | 4 | 1 |
| 4 ÷ 2 | 2 | 0 |
| 2 ÷ 2 | 1 | 0 |
| 1 ÷ 2 | 0 | 1 |

Kalanlar alttan üste okunursa 156 = 10011100₂ bulunur.

**Kesirli kısım:** Kesir tabanla art arda çarpılır, tam kısımlar **baştan sona** yazılır. 0,625 × 2 = 1,25 → 1; 0,25 × 2 = 0,5 → 0; 0,5 × 2 = 1,0 → 1. Sonuç 0,101₂.

**İkilikten sekizlik ve onaltılığa:** 2³ = 8 ve 2⁴ = 16 olduğundan bitler virgülden başlayarak üçlü ya da dörtlü gruplanır. 10011100₂ → 10 | 011 | 100 = 234₈; 1001 | 1100 = 9C₁₆. Onaltılıkta 10–15 değerleri A–F harfleriyle gösterilir.

### Bellek birimleri

1 bayt = 8 bit. İkili önekler (IEC): 1 KiB = 2¹⁰ bayt, 1 MiB = 2²⁰ bayt, 1 GiB = 2³⁰ bayt. Ondalık önekler (SI) ise 10³, 10⁶, 10⁹ değerindedir. Disk üreticilerinin "500 GB" diski işletim sisteminde yaklaşık 465 GiB görünür; fark bu iki önek sisteminden kaynaklanır. Sınav sorularında hangi önek kullanıldığı genellikle belirtilir; belirtilmemişse soru içindeki diğer verilere bakın.

### İşaretli sayılar

| Yöntem | +5 (8 bit) | −5 (8 bit) | Aralık (8 bit) |
|---|---|---|---|
| İşaret-büyüklük | 00000101 | 10000101 | −127 … +127 (iki sıfır) |
| Bire tümleyen | 00000101 | 11111010 | −127 … +127 (iki sıfır) |
| İkiye tümleyen | 00000101 | 11111011 | −128 … +127 (tek sıfır) |

**İkiye tümleyen** günümüz bilgisayarlarının standart yöntemidir: Pozitif sayının bitleri ters çevrilir ve 1 eklenir. Avantajları tek bir sıfır gösterimi ve çıkarmanın toplama devresiyle yapılabilmesidir. n bitte aralık −2ⁿ⁻¹ … 2ⁿ⁻¹ − 1'dir.

**Taşma (overflow):** İki pozitif sayının toplamı negatif ya da iki negatifin toplamı pozitif çıkarsa taşma vardır. 8 bitte 100 + 50 = 150 > 127 olduğundan sonuç negatif bir sayı gibi görünür.

### Kayan nokta

IEEE 754 tek duyarlıklı (32 bit) sayı: 1 işaret biti, 8 üs biti (sapma 127), 23 anlamlı kısım biti. Çift duyarlıkta (64 bit) 1 + 11 + 52 bit vardır, sapma 1023'tür. 0,1 gibi bazı onluk kesirler ikilikte sonlu yazılamadığından kayan noktalı hesaplarda küçük yuvarlama hataları görülür; bu nedenle para hesaplarında ondalık türler tercih edilir.

### Karakter kodlama

- **ASCII:** 7 bit, 128 karakter. 'A' = 65, 'a' = 97, '0' = 48. Büyük ve küçük harf arasındaki fark 32'dir.
- **Genişletilmiş ASCII / kod sayfaları:** 8 bit, 256 karakter; Türkçe için ISO-8859-9 ve Windows-1254 kullanılmıştır.
- **Unicode:** Tüm yazı sistemleri için tek kod alanı. **UTF-8** değişken uzunlukludur (1–4 bayt) ve ASCII ile uyumludur; **UTF-16** 2 ya da 4 bayt, **UTF-32** sabit 4 bayt kullanır.

Görüntü ve ses verisinin boyutu da sıkça sorulur. Sıkıştırılmamış görüntü boyutu = genişlik × yükseklik × renk derinliği (bit) ÷ 8 bayttır. Sıkıştırılmamış ses boyutu = örnekleme frekansı × bit derinliği × kanal sayısı × süre ÷ 8 bayttır. 44.100 Hz, 16 bit, stereo, 10 saniyelik ses: 44.100 × 16 × 2 × 10 / 8 = 1.764.000 bayt.

:::ornek Örnek 3 — dönüşüm
Onluk tabandaki 75 sayısının sekizlik ve onaltılık karşılıkları sırasıyla hangisidir?
A) 113 ve 4B
B) 113 ve 4D
C) 131 ve 4B
D) 115 ve 4B
E) 113 ve B4
---
**Doğru cevap: A.** 75 = 64 + 8 + 2 + 1 = 1001011₂. Sekizlik: 1 | 001 | 011 = 113₈ (sağlama 64 + 8 + 3 = 75). Onaltılık: 100 | 1011 = 4B₁₆ (4 × 16 + 11 = 75). E basamakları ters yazar; C sekizlik basamakları karıştırır; 4D = 77'dir.
:::

:::ornek Örnek 4 — ikiye tümleyen ve taşma
8 bitlik ikiye tümleyen aritmetiğinde 01100100 (100) ile 00110010 (50) toplanıyor. Sonuç ile ilgili hangisi doğrudur?
A) Sonuç 150'dir ve doğru gösterilir.
B) Sonuç 10010110 olur ve −106 olarak yorumlanır; taşma oluşmuştur.
C) Sonuç 00010110 olur; elde biti kaybolur ama sonuç doğrudur.
D) Taşma yalnız iki negatif sayı toplandığında olabilir.
E) Sonuç −150 olarak gösterilir.
---
**Doğru cevap: B.** 100 + 50 = 150 = 10010110₂. En anlamlı bit 1 olduğundan sayı negatif yorumlanır: tersi 01101001 + 1 = 01101010 = 106, yani −106. İki pozitifin toplamının negatif çıkması taşmadır; çünkü 150, 8 bitlik aralığın (+127) dışındadır. D yanlıştır; iki pozitifte de taşma olur.
:::

**Sınav ipucu:** Dönüşüm sorularında cevabı ters yönde sağlamak (örneğin 4B'yi onluğa çevirmek) 15 saniye sürer ve çeldiricilerin çoğunu eler.

## 4. Mantık Kapıları

| A | B | AND | OR | NAND | NOR | XOR |
|---|---|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 1 | 1 | 0 |
| 0 | 1 | 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 | 1 | 0 | 1 |
| 1 | 1 | 1 | 1 | 0 | 0 | 0 |

NOT kapısı tek girişlidir ve girişi tersler. XNOR, XOR'un değilidir; girişler eşitse 1 verir.

Önemli Boole özdeşlikleri: A + A' = 1, A · A' = 0, A + 1 = 1, A · 0 = 0, A + A·B = A (yutma). **De Morgan kuralları:** (A · B)' = A' + B' ve (A + B)' = A' · B'. Bu kurallar NAND ve NOR'un evrensel olmasını açıklar: (A · A)' = A' olduğundan girişleri birleştirilmiş bir NAND, NOT kapısı gibi çalışır.

**Yarım toplayıcı:** İki biti toplar; toplam = A XOR B, elde = A AND B. **Tam toplayıcı** üçüncü bir giriş olarak önceki eldeyi de alır.

:::ornek Örnek 5 — devre yorumu
Bir devrede A ve B girişleri önce bir XOR kapısına, XOR çıkışı ile C girişi ise bir AND kapısına bağlanmıştır. A = 1, B = 0, C = 1 için çıkış ve A = 1, B = 1, C = 1 için çıkış sırasıyla nedir?
A) 1 ve 1
B) 0 ve 1
C) 1 ve 0
D) 0 ve 0
E) Her iki durumda da C'ye eşittir.
---
**Doğru cevap: C.** İlk durumda 1 XOR 0 = 1, 1 AND 1 = 1. İkinci durumda 1 XOR 1 = 0, 0 AND 1 = 0. Çıkış (A ⊕ B) · C'dir; C = 1 iken çıkış XOR sonucuna eşittir, C'ye değil. E bu nedenle yanlıştır.
:::

**Sınav ipucu:** Kapı sorularında önce ara çıkışları yazın; XOR'u "farklıysa 1", XNOR'u "aynıysa 1" diye okuyun.

## 5. İşletim Sistemleri ve Süreç Yönetimi

### İşletim sisteminin görevleri

İşletim sistemi, donanım kaynaklarını yöneten ve kullanıcıya/uygulamaya hizmet sunan sistem yazılımıdır. Başlıca görevleri: süreç yönetimi, bellek yönetimi, dosya sistemi yönetimi, G/Ç ve aygıt yönetimi, güvenlik ve erişim denetimi, kullanıcı arayüzü sağlama. Uygulamalar donanıma doğrudan değil **sistem çağrıları** aracılığıyla erişir; CPU, kullanıcı kipi ile çekirdek kipi arasında geçiş yapar.

**Çekirdek türleri:** *Monolitik* çekirdekte sürücüler ve dosya sistemi dahil hizmetler çekirdek alanında çalışır (performans yüksek, bir hata tüm sistemi etkileyebilir; klasik Linux yapısı). *Mikroçekirdekte* yalnız temel işlevler çekirdektedir, diğer hizmetler kullanıcı alanında süreçtir (güvenilir, modüler, mesajlaşma yükü fazla). *Karma* çekirdek iki yaklaşımı birleştirir.

**Kesme (interrupt):** Bir aygıtın ya da olayın CPU'nun dikkatini istemesidir. CPU mevcut durumu kaydeder, kesme hizmet yordamını çalıştırır, sonra kaldığı yerden devam eder. **DMA** büyük veri aktarımlarını CPU'yu meşgul etmeden yapar; iş bitince kesme üretir. **Önyükleme** sürecinde BIOS/UEFI POST testini yapar, önyükleyiciyi bulur, önyükleyici de çekirdeği belleğe yükler.

### Süreç ve iş parçacığı

**Program** diskteki edilgen komut dosyası, **süreç** ise çalışmakta olan programdır. Her sürecin kendi adres alanı ve işletim sisteminin tuttuğu bir **süreç denetim bloğu (PCB)** vardır: süreç kimliği, durumu, program sayacı, yazmaçlar, bellek bilgisi, açık dosyalar.

Süreç durumları ve geçişler:

- Yeni → Hazır (kabul)
- Hazır → Çalışıyor (zamanlayıcı seçti)
- Çalışıyor → Hazır (zaman dilimi doldu ya da kesildi)
- Çalışıyor → Bekliyor (G/Ç ya da olay bekleme)
- Bekliyor → Hazır (olay tamamlandı)
- Çalışıyor → Sonlandı

Bekleyen bir süreç olay tamamlandığında **doğrudan çalışmaya geçmez**, hazır kuyruğuna döner. CPU'nun bir süreçten diğerine geçerken durumu kaydedip yüklemesine **bağlam değiştirme** denir; bu iş yararlı iş değildir, ek yüktür.

**İş parçacığı (thread)** sürecin içindeki yürütme birimidir. Aynı sürecin iş parçacıkları kod, veri ve dosyaları paylaşır; program sayacı, yazmaçlar ve yığın her birine özeldir. Oluşturulması ve geçişi süreçten ucuzdur.

### CPU zamanlama

Ölçütler: CPU kullanımı, iş hacmi, dönüş süresi (bitiş − varış), bekleme süresi (dönüş − çalışma süresi), yanıt süresi.

| Algoritma | Özellik |
|---|---|
| FCFS (ilk gelen ilk hizmet) | Kesintisiz; konvoy etkisi oluşabilir |
| SJF (en kısa iş önce) | Ortalama bekleme süresi en düşük; uzun işler açlık yaşayabilir |
| SRTF | SJF'nin kesintili hâli |
| Öncelik | Açlık riski; yaşlandırma (aging) ile çözülür |
| Round Robin | Zaman dilimli, kesintili; etkileşimli sistemlere uygun |
| Çok düzeyli kuyruk | Süreç sınıflarına ayrı kuyruk |

:::ornek Örnek 6 — zamanlama hesabı (Round Robin)
Hepsi 0 anında gelen P1 (5 ms), P2 (3 ms) ve P3 (1 ms) süreçleri, zaman dilimi 2 ms olan Round Robin ile P1, P2, P3 sırasıyla zamanlanıyor. Ortalama bekleme süresi kaç ms'dir?
A) 3
B) 13/3
C) 4
D) 5
E) 14/3
---
**Doğru cevap: B.** Gantt şeması: P1 (0–2), P2 (2–4), P3 (4–5, biter), P1 (5–7), P2 (7–8, biter), P1 (8–9, biter). Bitiş süreleri P1 = 9, P2 = 8, P3 = 5. Bekleme = bitiş − çalışma süresi: P1 = 4, P2 = 5, P3 = 4. Toplam 13, ortalama 13/3 ≈ 4,33 ms. Hesapta en sık hata, P3'ün ilk turda bittiğini gözden kaçırmaktır.
:::

### Senkronizasyon ve kilitlenme

Birden çok sürecin ortak veriye aynı anda erişmesi **yarış durumu** doğurabilir. Ortak veriye erişilen kod parçasına **kritik bölge** denir. Çözümler: karşılıklı dışlama sağlayan kilitler (mutex), **semaforlar** (Dijkstra; wait/P ve signal/V işlemleri), monitörler.

**Kilitlenme (deadlock):** Her birinin diğerinin tuttuğu kaynağı beklediği süreçlerin sonsuza dek beklemesidir. Coffman'ın dört koşulu aynı anda gerçekleşmelidir:

1. Karşılıklı dışlama: Kaynak aynı anda tek süreç tarafından kullanılabilir.
2. Tut ve bekle: Süreç bir kaynağı tutarken başkasını bekler.
3. Önalımsızlık: Kaynak, tutan süreçten zorla alınamaz.
4. Döngüsel bekleme: P1 → P2 → … → P1 biçiminde kapalı bekleme zinciri.

Yaklaşımlar: **önleme** (bir koşulu yapısal olarak kaldırmak, örneğin kaynakları sabit sırayla istemek döngüsel beklemeyi engeller), **kaçınma** (Bankacı algoritması: her istekte güvenli durum denetimi), **tespit ve kurtarma** (kaynak atama grafiğinde döngü arama, süreç sonlandırma), **göz ardı etme** (devekuşu yaklaşımı).

:::dikkat Kilitlenme ile açlık karıştırılmamalı
Açlıkta (starvation) sistem ilerler ama bir süreç sürekli ertelenir; kilitlenmede ise ilgili süreçlerin hiçbiri ilerleyemez. Açlık, öncelik ve SJF zamanlamasının yan etkisidir ve yaşlandırma ile giderilir; kilitlenmenin dört koşulu arasında açlık yoktur.
:::

:::ornek Örnek 7 — vaka
Bir okulun sunucusunda S1 süreci yazıcıyı tutup tarayıcıyı, S2 süreci tarayıcıyı tutup yazıcıyı beklemektedir. Sistem yöneticisi, tüm süreçlerin kaynakları önce yazıcı sonra tarayıcı sırasıyla istemesini zorunlu kılıyor. Bu önlem kilitlenmenin hangi koşulunu ortadan kaldırır?
A) Karşılıklı dışlama
B) Önalımsızlık
C) Döngüsel bekleme
D) Tut ve bekle
E) Açlık
---
**Doğru cevap: C.** Kaynaklara genel bir sıra konduğunda hiçbir süreç sıradaki daha "küçük" bir kaynağı beklerken daha "büyüğünü" tutamaz; kapalı bekleme zinciri kurulamaz. Tut ve bekleyi kaldırmak için süreç tüm kaynakları tek seferde istemeliydi. Karşılıklı dışlama yazıcı gibi paylaşılamayan kaynakta kaldırılamaz. Açlık koşul değildir.
:::

**Sınav ipucu:** "Sıralı kaynak isteme → döngüsel bekleme", "hepsini baştan iste → tut ve bekle", "kaynağı geri al → önalımsızlık" eşleştirmelerini hazır tutun.

## 6. Bellek Yönetimi ve Dosya Sistemleri

### Bitişik ayırma ve parçalanma

Değişken boyutlu bölümlemede boş alanlara yerleştirme stratejileri: **ilk uyan** (yetecek ilk boşluk, hızlı), **en iyi uyan** (yetecek en küçük boşluk, küçük artıklar bırakır), **en kötü uyan** (en büyük boşluk). Zamanla bellek küçük boşluklara bölünür; toplam boş alan yeterli olsa da bitişik olmadığı için kullanılamaz: buna **dış parçalanma** denir, **sıkıştırma** ile giderilir. Sabit boyutlu blokta kullanılmayan artığa ise **iç parçalanma** denir.

### Sayfalama ve sanal bellek

**Sayfalamada** mantıksal adres uzayı sayfalara, fiziksel bellek aynı boyutta çerçevelere bölünür; sayfa tablosu eşlemeyi tutar. Mantıksal adres = sayfa numarası + sayfa içi uzaklık. Sayfa boyutu 4 KB (2¹² bayt) ise adresin son 12 biti uzaklıktır. Adres çevirisini hızlandıran önbelleğe **TLB** denir. **Bölütleme** ise programı kod, veri, yığın gibi mantıksal ve değişken boyutlu bölütlere ayırır.

**Sanal bellek**, programın tamamı bellekte olmadan çalışabilmesini sağlar; gerekmeyen sayfalar diskte tutulur. Bellekte olmayan sayfaya erişim **sayfa hatası (page fault)** üretir; işletim sistemi sayfayı diskten getirir, gerekirse bir sayfayı dışarı atar.

| Algoritma | Kural | Not |
|---|---|---|
| FIFO | En önce gelen çıkar | Belady anomalisi görülebilir |
| LRU | En uzun süredir kullanılmayan çıkar | Uygulaması maliyetli |
| Optimal (OPT) | En uzun süre kullanılmayacak çıkar | Gelecek bilinmediğinden kuramsal ölçüt |

**Thrashing:** Süreçlere yetecek çerçeve olmadığında sistem sürekli sayfa taşır, CPU kullanımı düşer. Çoklu programlama derecesi azaltılarak çözülür.

:::ornek Örnek 8 — sayfa değiştirme
Üç çerçeveli, başlangıçta boş bir bellekte 1, 2, 3, 4, 1, 2, 5, 1, 2, 3 başvuru dizisi optimal algoritma ile işletilirse kaç sayfa hatası oluşur?
A) 5
B) 6
C) 7
D) 8
E) 9
---
**Doğru cevap: B.** 1, 2, 3 → 3 hata. 4: gelecekte 1 ve 2 yakında kullanılacak, 3 en geç (son başvuru) → 3 çıkar (4. hata). 1, 2 isabet. 5: gelecekte 1 ve 2 hemen kullanılacak, 4 hiç kullanılmayacak → 4 çıkar (5. hata). 1, 2 isabet. 3: çerçevelerde 1, 2, 5 var; hiçbiri sonra kullanılmıyor, herhangi biri çıkar (6. hata). Toplam 6.
:::

### Dosya sistemleri

| Dosya sistemi | Öne çıkan özellik |
|---|---|
| FAT32 | Basit, geniş uyumluluk; tek dosya en çok 4 GB |
| exFAT | Flash bellekler için; 4 GB sınırı yok |
| NTFS | Windows; günlükleme, erişim izinleri, şifreleme |
| ext4 | Linux; günlükleme, i-node yapısı |

**Günlükleme (journaling):** Yapılacak değişiklikler önce günlüğe yazılır; ani kapanmada dosya sistemi tutarlı duruma hızla döndürülür. Unix türevi sistemlerde dosya üst verisi (sahip, izinler, blok adresleri) **i-node** yapısında tutulur; dosya adı ise dizin girdisindedir. Dosya ayırma yöntemleri bitişik, bağlı (FAT bu yaklaşımın tablo biçimidir) ve dizinli (i-node) olarak sınıflanır.

Linux izinleri sahip-grup-diğerleri için okuma (4), yazma (2), çalıştırma (1) bitleriyle gösterilir: 754 → sahip rwx, grup r-x, diğerleri r--.

:::ornek Örnek 9 — "hangisi yanlıştır"
Aşağıdakilerden hangisi yanlıştır?
A) FIFO sayfa değiştirmede çerçeve sayısı artırılınca hata sayısı artabilir.
B) TLB, adres çevirisini hızlandıran bir önbellektir.
C) Sayfalama dış parçalanmaya yol açar.
D) Linux'ta 640 izni, diğer kullanıcılara hiçbir yetki vermez.
E) NTFS günlüklü bir dosya sistemidir.
---
**Doğru cevap: C.** Sayfalamada her boş çerçeve kullanılabildiği için dış parçalanma oluşmaz; görülen parçalanma iç parçalanmadır. A, Belady anomalisidir. D'de son basamak 0'dır; diğerleri için r, w, x yoktur. B ve E doğrudur.
:::

:::dikkat Sık yapılan hata
Sayfa hatası (page fault) bir yazılım hatası ya da program çökmesi değildir; sanal bellekte olağan bir olaydır. Sorun, hata sıklığının aşırı artarak thrashing'e dönüşmesidir. Ayrıca LRU "en az sıklıkla kullanılan" değil "en uzun süredir kullanılmayan" sayfayı çıkarır; en az sıklıkla kullanılan LFU'dur.
:::

**Sınav ipucu:** Sayfa değiştirme sorularında her adımı bir satıra çerçeve içerikleriyle yazın; LRU'da "geriye", OPT'de "ileriye" bakılır.

## 7. Özet Tablo

| Kavram | Anahtar bilgi |
|---|---|
| Adres yolu | n bit → 2ⁿ adres |
| CPU süresi | Komut × CPI ÷ frekans |
| Önbellek | SRAM, yerellik ilkesi |
| İkiye tümleyen | Ters çevir + 1; aralık −2ⁿ⁻¹ … 2ⁿ⁻¹ − 1 |
| Evrensel kapı | NAND, NOR |
| Süreç durumları | Yeni, hazır, çalışıyor, bekliyor, sonlandı |
| Zamanlama | SJF en düşük ortalama bekleme; RR adil |
| Kilitlenme | 4 koşul; Bankacı = kaçınma |
| Bellek | Sayfalama → iç, bölütleme → dış parçalanma |
| Dosya sistemi | FAT32 4 GB sınırı; NTFS/ext4 günlüklü |

:::akilda Akılda kalsın
- PC sonrakini, IR şimdikini gösterir.
- SRAM hızlı ve önbellekte; DRAM tazelenir ve ana bellektedir.
- Dönüşümde bölmede kalanlar alttan üste, çarpmada tam kısımlar üstten alta okunur.
- Bekleyen süreç hazır kuyruğuna döner, doğrudan çalışmaz.
- Belady yalnız FIFO'da; LRU geçmişe, OPT geleceğe bakar.
- RAID yedekleme değildir.
:::

## 8. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık karşılaşılan soru tipleri

1. **Dönüşüm ve aralık soruları:** Taban dönüşümü, ikiye tümleyen değeri, n bitlik aralık. Sonucu ters yönde sağlayın.
2. **Formül uygulamaları:** Adres yolu, CPU süresi, görüntü/ses boyutu, disk dönme gecikmesi. Bit-bayt dönüşümünü (÷ 8) atlamayın.
3. **Zamanlama tabloları:** FCFS, SJF, RR için Gantt şeması çizerek bekleme ve dönüş sürelerini hesaplayın.
4. **Sayfa değiştirme:** FIFO, LRU, OPT için adım adım çerçeve tablosu.
5. **Kavram eşleştirme:** Yazmaç-görev, RAID-yöntem, dosya sistemi-özellik, kilitlenme yaklaşımı-örnek.
6. **Öncüllü sorular:** Bellek türleri ve çekirdek mimarileri gibi konularda I-II-III ifadelerini tek tek sınayın.

### Çözüm stratejileri

- Hesap sorularında birimleri en başta yazın (bit mi bayt mı, KB mı KiB mi).
- Zamanlama sorularında her sürecin bitiş zamanını Gantt şemasından okuyun; bekleme = bitiş − varış − çalışma süresi.
- "Her zaman", "asla" gibi kesin ifadeler içeren seçenekleri özellikle sorgulayın; mimari karşılaştırmalarında genellikle ödünleşim (trade-off) vardır.
- Kavram sorularında çeldirici çoğunlukla yakın kavramdır (açlık-kilitlenme, iç-dış parçalanma, SRAM-DRAM); tanımın anahtar kelimesini arayın.

:::dayanak Kaynak ve dayanak
Bu anlatım, ÖABT Bilişim Teknolojileri Öğretmenliği alan bilgisi kapsamındaki bilgisayar donanımı, veri gösterimi ve işletim sistemleri konuları esas alınarak; bilgisayar mimarisi ve işletim sistemleri alanındaki genel kabul görmüş ders kitaplarında yer alan temel kavramlar doğrultusunda özgün olarak hazırlanmıştır. Dosya sistemi sınırları ve teknolojik ayrıntılar sürümlere göre değişebilir; soru metnindeki veriler her zaman önceliklidir.
:::
