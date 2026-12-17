:::bilgi Bu konuda neler öğreneceksiniz?
- Enzimlerin genel özellikleri, aktif bölge, kofaktör-koenzim kavramları ve enzim sınıfları
- Michaelis-Menten kinetiği, Km ve Vmax'ın anlamı, Lineweaver-Burk grafiğinin yorumu ve hesap soruları
- Yarışmalı, yarışmasız, yarı yarışmalı ve geri dönüşümsüz inhibisyon; her birine ilaç örnekleri
- Allosterik düzenleme, kovalent düzenleme (fosforilasyon, zimojen aktivasyonu) ve enzim indüksiyonu
- İzoenzimler ve klinikte kullanılan enzimler (LDH, CK, ALT-AST, ALP-GGT, amilaz-lipaz)
- Suda ve yağda eriyen vitaminlerin koenzim biçimleri, işlevleri, eksiklik ve fazlalık tabloları
- Demir, çinko, bakır, selenyum ve iyot metabolizması ile ilgili hastalıklar
:::

Kinetik sorular kısa bir hesap ya da grafik yorumu, vitamin soruları ise çoğunlukla bir vaka üzerinden eksik koenzimi ve etkilenen enzimi sorar.

## 1. Enzimlerin temel özellikleri ve sınıflaması

Enzimler **aktivasyon enerjisini düşürerek** tepkimeyi hızlandırır; denge sabitini ve ΔG'yi **değiştirmez**. Substrat **aktif bölgeye** bağlanır (uyarılmış uyum modeli).

**Kofaktör ve koenzim:** Metal iyonları (Zn²⁺, Mg²⁺, Fe²⁺, Cu²⁺, Mn²⁺, Se) **kofaktör**, organik moleküller (çoğunlukla vitamin türevleri) **koenzim**dir. Enzime sıkı ya da kovalent bağlı koenzime **prostetik grup** denir (FAD, biyotin, piridoksal fosfat). Protein kısmına **apoenzim**, apoenzim ile kofaktörün bütününe **holoenzim** denir.

**Uluslararası sınıflama (EC):**

| Sınıf | Yaptığı iş | Örnek |
|---|---|---|
| 1. Oksidoredüktaz | Elektron/hidrojen aktarımı | Laktat dehidrogenaz, sitokrom oksidaz |
| 2. Transferaz | Grup aktarımı | ALT, AST, heksokinaz (kinazlar) |
| 3. Hidrolaz | Su ile bağ kırma | Lipaz, proteazlar, fosfatazlar |
| 4. Liyaz | Su ya da oksidasyon olmadan bağ kırma/çift bağ oluşturma | Aldolaz, fumaraz, sitrat liyaz |
| 5. İzomeraz | Molekül içi düzenleme | Fosfoheksoz izomeraz, mutazlar |
| 6. Ligaz | ATP harcayarak bağ kurma | Piruvat karboksilaz, DNA ligaz, açil-KoA sentetaz |
| 7. Translokaz | Molekülleri zardan geçirme | Bazı ATP bağımlı taşıyıcılar |

"Sentaz" ile "sentetaz" ayrımı sık sorulur: **sentetazlar** ATP gibi bir nükleozit trifosfat kullanır (ligaz), **sentazlar** kullanmayabilir (ör. sitrat sentaz bir transferaz olarak sınıflanır). Kinazlar fosfat grubunu ATP'den başka bir moleküle aktardıkları için transferazdır.

:::ornek Örnek 1 — sınıflama
Aşağıdaki enzim–sınıf eşleştirmelerinden hangisi yanlıştır?
A) Glukokinaz – transferaz
B) Fumaraz – liyaz
C) Glukoz-6-fosfataz – hidrolaz
D) Fosfoglukomutaz – izomeraz
E) Malat dehidrogenaz – ligaz
---
Doğru cevap **E**. Malat dehidrogenaz NAD⁺ kullanarak malatı oksaloasetata yükseltger; bir oksidoredüktazdır. Kinazlar fosfat aktardığı için transferaz, fumaraz su ekleyip çıkarabilen (çift bağ üzerinde çalışan) bir liyaz, fosfatazlar hidrolaz, mutazlar molekül içi grup yer değiştirdiği için izomerazdır.
:::

**Sınav ipucu:** Enzim adındaki son eke bakın: "-dehidrogenaz/-oksidaz/-redüktaz" oksidoredüktaz, "-kinaz/-transferaz" transferaz, "-az" ile biten sindirim enzimleri ve "-fosfataz" hidrolaz, "-mutaz/-izomeraz" izomeraz, "-sentetaz/-karboksilaz (ATP'li)" ligazdır.

## 2. Michaelis-Menten kinetiği ve Lineweaver-Burk grafiği

Tek substratlı basit bir enzim tepkimesinde başlangıç hızı (v) substrat derişimine hiperbolik olarak bağlıdır:

**v = Vmax·[S] / (Km + [S])**

- **Vmax:** Enzim substratla doyduğunda ulaşılan en yüksek hızdır. Vmax = kcat·[E]t olduğundan **enzim miktarıyla doğru orantılıdır**. kcat (devir sayısı), bir aktif bölgenin birim zamanda ürüne çevirdiği substrat sayısıdır.
- **Km (Michaelis sabiti):** Hızın Vmax'ın yarısı olduğu substrat derişimidir. Enzim miktarından bağımsızdır; düşük Km yüksek afinite, yüksek Km düşük afinite anlamına gelir (yaklaşık bir ilişki).
- **kcat/Km:** Katalitik verimliliktir; düşük substrat derişimlerinde enzimin etkinliğini gösterir.

**Pratik oranlar:** [S] = Km → v = 0,5 Vmax; [S] = 3Km → 0,75 Vmax; [S] = 4Km → 0,8 Vmax; [S] = 9Km → 0,9 Vmax; [S] ≪ Km iken hız substratla yaklaşık doğrusal (birinci derece), [S] ≫ Km iken substrattan bağımsızdır (sıfırıncı derece).

**Klinik örnek:** Heksokinazın glukoz için Km'si çok düşük, glukokinazınki yüksektir (yaklaşık 10 mM); glukokinaz glukozu ancak tokluk düzeylerinde yoğun biçimde tutar. Etanol yıkımında alkol dehidrogenaz düşük Km'li olduğundan çok düşük kan alkol düzeylerinde doyar; bu yüzden etanol yıkımı **sıfırıncı derece kinetik** gösterir.

**Lineweaver-Burk (çift ters) grafiği:** Denklemin iki tarafının tersi alınır:

**1/v = (Km/Vmax)·(1/[S]) + 1/Vmax**

Bu doğruda **y kesişimi 1/Vmax**, **x kesişimi −1/Km**, **eğim Km/Vmax**'tır.

:::ornek Örnek 2 — hesaplama
Vmax değeri 100 µmol/dk, Km değeri 2 mM olan bir enzim için substrat derişimi 8 mM olduğunda başlangıç hızı kaç µmol/dk'dır?
A) 20
B) 50
C) 75
D) 80
E) 90
---
Doğru cevap **D**. v = 100 × 8 / (2 + 8) = 800 / 10 = 80 µmol/dk. Substrat Km'nin dört katı olduğundan hız Vmax'ın %80'idir. 50, [S] = Km durumudur; 75, [S] = 3Km; 90 ise [S] = 9Km olduğunda elde edilir. Hız substratla doğrusal artmadığından 8/2 = 4 kat artış gibi bir mantık kurulamaz.
:::

:::ornek Örnek 3 — grafik yorumu (metinle)
Aynı tepkimeyi katalizleyen iki izoenzimin Lineweaver-Burk grafiklerinde doğruların y eksenini aynı noktada kestiği, ancak birinci izoenzimin doğrusunun x eksenini −1 mM⁻¹'de, ikincisininkinin −0,1 mM⁻¹'de kestiği görülüyor. Bu bulgulara göre hangisi doğrudur?
A) İki izoenzimin Vmax değerleri farklıdır
B) Birinci izoenzimin Km'si 1 mM, ikincisininki 10 mM'dir; birincinin substrata afinitesi daha yüksektir
C) Birinci izoenzimin Km'si 10 mM'dir
D) İkinci izoenzim daha düşük substrat derişimlerinde doyar
E) İki izoenzimin eğimleri eşittir
---
Doğru cevap **B**. x kesişimi −1/Km olduğundan birinci izoenzimde Km = 1 mM, ikincide Km = 1/0,1 = 10 mM'dir. y kesişimleri aynı olduğu için Vmax'lar eşittir. Km'si düşük olan birinci izoenzim düşük substrat derişimlerinde doyar ve afinitesi yüksektir (heksokinaz-glukokinaz ilişkisine benzer). Km farklı, Vmax aynı olduğundan eğimler (Km/Vmax) de farklıdır.
:::

**Sınav ipucu:** Hesap sorularında formülü yazıp oranlarla çalışın; [S]/Km oranını bulduğunuzda hızın Vmax'a oranı n/(n+1) olur. Grafikte "y kesişimi Vmax, x kesişimi Km" kuralını ters alarak (1/Vmax, −1/Km) okumayı unutmayın.

## 3. İnhibisyon tipleri ve ilaç örnekleri

**Geri dönüşlü inhibisyon:**

| Tip | Bağlandığı yer | Km | Vmax | Çift ters grafik |
|---|---|---|---|---|
| Yarışmalı | Serbest enzimin aktif bölgesi | ↑ | Değişmez | Doğrular y ekseninde kesişir |
| Yarışmasız (saf) | Enzim ve ES kompleksine eşit | Değişmez | ↓ | Doğrular x ekseninde kesişir |
| Yarı yarışmalı (ankompetitif) | Yalnız ES kompleksi | ↓ | ↓ | Paralel doğrular |
| Karışık | Enzim ve ES'ye farklı afinite | ↑ ya da ↓ | ↓ | Eksen dışında kesişim |

- **Yarışmalı inhibitör** substrata yapısal olarak benzer; yüksek substrat derişimiyle aşılabilir. Görünür Km = Km·(1 + [I]/Ki). Örnekler: metotreksat (dihidrofolat redüktaz), statinler (HMG-KoA redüktaz), fomepizol ve etanol (metanol ya da etilen glikol zehirlenmesinde alkol dehidrogenaz), malonat (süksinat dehidrogenaz), sülfonamidler (bakteriyel dihidropteroat sentaz), allopurinol (ksantin oksidaz; aktif metaboliti oksipurinol enzime çok sıkı bağlanır), kaptopril (ACE).
- **Yarışmasız inhibitör** aktif bölge dışına bağlanır; substrat artırılsa da etkisi aşılamaz. Ağır metallerin sülfhidril gruplarına bağlanması klasik örnektir.
- **Yarı yarışmalı inhibitör** yalnız enzim-substrat kompleksine bağlanır; Km ve Vmax aynı oranda düşer. Lityumun inozitol monofosfatazı inhibe etmesi bilinen örnektir.

**Geri dönüşümsüz inhibisyon:** İnhibitör enzime kovalent bağlanır ya da enzim tarafından reaktif bir ara ürüne çevrilip aktif bölgeyi kalıcı olarak bozar (**intihar inhibisyonu**). Etkinin geçmesi için yeni enzim sentezi gerekir. Kinetik olarak Vmax düşer (etkin enzim miktarı azalır).

| İlaç/toksin | Hedef enzim | Not |
|---|---|---|
| Aspirin | COX-1, COX-2 (serin asetilasyonu) | Trombositte ömür boyu etki (çekirdeksiz) |
| Organofosfatlar | Asetilkolinesteraz | Pralidoksim erken dönemde enzimi yeniden etkinleştirir |
| Omeprazol ve diğer PPI'lar | H⁺/K⁺-ATPaz | Asidik ortamda etkin biçime dönüşür |
| 5-Florourasil (FdUMP) | Timidilat sentaz | Folat koenzimiyle üçlü kovalent kompleks |
| Disülfiram | Aldehit dehidrogenaz | Alkolle asetaldehit birikimi |
| Penisilinler | Transpeptidaz (PBP) | Hücre duvarı sentezi |
| Selejilin | MAO-B | İntihar inhibitörü |
| Eflornitin | Ornitin dekarboksilaz | İntihar inhibitörü |

:::ornek Örnek 4 — hesaplama
Km değeri 4 mM olan bir enzime, Ki değerinin üç katı derişimde yarışmalı bir inhibitör ekleniyor. Görünür Km kaç mM olur ve Vmax nasıl değişir?
A) 12 mM; Vmax azalır
B) 12 mM; Vmax değişmez
C) 16 mM; Vmax değişmez
D) 16 mM; Vmax azalır
E) 4 mM; Vmax üçte birine iner
---
Doğru cevap **C**. Görünür Km = Km·(1 + [I]/Ki) = 4 × (1 + 3) = 16 mM. Yarışmalı inhibitör aktif bölgeye substratla yarıştığından yeterince yüksek substrat derişiminde enzim yine doyar; Vmax değişmez. 12 mM, parantezdeki 1'in unutulmasıyla bulunur. Km'nin değişmeyip Vmax'ın azalması yarışmasız inhibisyonun özelliğidir.
:::

:::ornek Örnek 5 — klinik farmakoloji
Düşük doz aspirin kullanan bir hasta elektif cerrahi öncesinde ilacı bırakıyor. Antiagregan etkinin ilacın plazmadan temizlenmesinden çok sonra, yaklaşık bir hafta sürmesinin nedeni hangisidir?
A) Aspirinin yarı ömrünün bir hafta olması
B) Aspirinin COX-1'i yarışmalı inhibe etmesi
C) Çekirdeği olmayan trombositlerin geri dönüşümsüz asetillenmiş COX-1'in yerine yeni enzim sentezleyememesi
D) Aspirinin trombosit ADP reseptörünü bloke etmesi
E) Aspirinin karaciğerde COX-1 sentezini baskılaması
---
Doğru cevap **C**. Aspirin COX-1'in serin kalıntısını asetilleyerek kalıcı olarak inhibe eder. Endotel hücreleri yeni enzim yapabilir, ancak çekirdeksiz trombositler yapamaz; TXA2 yapımı trombositin ömrü (yaklaşık 7–10 gün) boyunca baskılı kalır ve etki yeni trombositler oluştukça kaybolur. Aspirinin plazma yarı ömrü kısadır; ADP reseptör blokajı klopidogrelin mekanizmasıdır.
:::

:::dikkat Sık yapılan hata
Yarışmasız ve yarı yarışmalı inhibisyon karıştırılır. "Yarışmasız"da Km değişmez çünkü inhibitör serbest enzime ve ES kompleksine eşit afiniteyle bağlanır; "yarı yarışmalı"da inhibitör yalnız ES'ye bağlandığı için hem Km hem Vmax düşer. Grafikte paralel doğru gördüğünüzde cevap her zaman yarı yarışmalıdır.
:::

**Sınav ipucu:** İnhibitör sorularında üç soru sorun: aktif bölgeye mi bağlanıyor (yarışmalı), substrat artışıyla aşılıyor mu (yarışmalı), etki enzim yenilenene kadar sürüyor mu (geri dönüşümsüz)? Metotreksatı "kovalent" sanmak sık bir tuzaktır; çok sıkı bağlanan yarışmalı bir inhibitördür.

## 4. Enzim etkinliğinin düzenlenmesi

**Allosterik düzenleme:** Efektör aktif bölgeden farklı bir düzenleyici bölgeye bağlanır ve enzimin konformasyonunu değiştirir. Allosterik enzimler genellikle çok alt birimlidir, **sigmoid** kinetik gösterir (yarım maksimum hız K0,5 ile ifade edilir) ve çoğunlukla yolun ilk özgün ya da hız kısıtlayıcı basamağında yer alır. **Geri bildirim inhibisyonu** yolun son ürününün ilk enzimi baskılamasıdır (CTP'nin aspartat transkarbamoilazı, kolesterolün HMG-KoA redüktaz ifadesini baskılaması). Pozitif efektörler (ör. PFK-1 için AMP ve fruktoz-2,6-bisfosfat) eğriyi sola, negatif efektörler (PFK-1 için ATP ve sitrat) sağa kaydırır.

**Kovalent düzenleme:**
- **Geri dönüşlü fosforilasyon:** Kinazlar serin, treonin ya da tirozine fosfat ekler; fosfatazlar çıkarır. Hormonal düzenlemenin temel mekanizmasıdır (glikojen fosforilaz, glikojen sentaz, piruvat dehidrogenaz).
- **Proteolitik aktivasyon (zimojenler):** İnaktif öncül kesilerek geri dönüşsüz biçimde etkinleşir. Pankreas proteazları (tripsinojen → tripsin, enteropeptidaz başlatır), pepsinojen → pepsin, pıhtılaşma faktörleri ve kompleman bileşenleri bu yolla çalışır. Tripsinin pankreas içinde erken etkinleşmesi akut pankreatitte otosindirim yapar.

**Enzim miktarının düzenlenmesi:** İndüksiyon ve baskılama (insülin glukokinazı, kortizol PEPCK'yi, rifampisin sitokrom P450'yi indükler).

:::ornek Örnek 6 — kavram
Aşağıdaki düzenleme örneklerinden hangisi geri dönüşümsüz bir kovalent düzenlemedir?
A) PKA'nın glikojen fosforilaz kinazı fosforillemesi
B) AMP'nin glikojen fosforilaza bağlanması
C) Kimotripsinojenin tripsinle kesilerek kimotripsine dönüşmesi
D) Sitratın asetil-KoA karboksilazı etkinleştirmesi
E) Fruktoz-2,6-bisfosfatın PFK-1'e bağlanması
---
Doğru cevap **C**. Zimojen aktivasyonu peptit bağlarının kesilmesiyle olur ve geri dönüşsüzdür; enzimin etkisi ancak inhibitörlerle ya da yıkımla sonlanır. Fosforilasyon kovalent ama geri dönüşlüdür (fosfatazlar tersine çevirir). AMP, sitrat ve fruktoz-2,6-bisfosfat kovalent olmayan allosterik efektörlerdir.
:::

**Sınav ipucu:** "Allosterik" kelimesini görünce sigmoid eğri, ayrı düzenleyici bölge ve hız kısıtlayıcı basamağı; "zimojen" kelimesini görünce proteolitik ve geri dönüşsüz aktivasyonu düşünün.

## 5. İzoenzimler ve klinik enzimler

**İzoenzimler** aynı tepkimeyi katalizleyen, farklı genlerce kodlanan ya da farklı alt birim bileşimine sahip, fiziksel ve kinetik özellikleri farklı enzim biçimleridir. Doku kökenini belirlemede kullanılırlar.

| Enzim | Başlıca kaynak | Klinik kullanım |
|---|---|---|
| LDH1 (H4) | Kalp, eritrosit, böbrek korteksi | Hemoliz, megaloblastik anemi (LDH1 > LDH2) |
| LDH5 (M4) | Karaciğer, iskelet kası | Karaciğer ve kas hasarı |
| CK-MM | İskelet kası | Rabdomiyoliz, kas distrofileri |
| CK-MB | Kalp (iskelet kasında az) | Miyokard hasarı; günümüzde troponin tercih edilir |
| CK-BB | Beyin, düz kas | Klinik kullanımı sınırlı |
| ALT | Karaciğer (sitozol) | Hepatosellüler hasara daha özgül |
| AST | Karaciğer (sitozol + mitokondri), kalp, kas, eritrosit | AST/ALT > 2 alkolik karaciğer hastalığı |
| ALP | Karaciğer, kemik, bağırsak, plasenta | Kolestaz, kemik yapımı artışı |
| GGT | Karaciğer, safra yolları | ALP'nin karaciğer kaynaklı olduğunu doğrular; alkolle indüklenir |
| Lipaz, amilaz | Pankreas (amilaz tükürük bezinde de) | Akut pankreatit; lipaz daha özgül |

**Miyokard hasarı:** Dördüncü evrensel miyokard enfarktüsü tanımı ve ESC kılavuzları kardiyak troponini tercih edilen belirteç olarak kabul eder; LDH ve AST artık bu amaçla kullanılmaz.

**ALP'nin kaynağı:** GGT kemikte bulunmaz; ALP yüksek, GGT normal ise kemik kaynağı (büyüme çağı, Paget hastalığı, osteoblastik metastaz, osteomalazi, iyileşen kırık) düşünülür. Kemik ALP'si ısıya en duyarlı, plasental ALP ısıya en dirençli izoenzimdir. Gebelikte plasental ALP nedeniyle total ALP fizyolojik olarak yükselir.

**Transaminazlar:** Her ikisi de piridoksal fosfat kullanır. Alkolik karaciğer hastalığında B6 eksikliğinin ALT'yi daha çok etkilemesi ve mitokondriyal AST salınımı nedeniyle AST/ALT oranı genellikle 2'nin üzerindedir. Viral hepatitte ise ALT çoğunlukla AST'den yüksektir.

:::ornek Örnek 7 — laboratuvar yorumu
68 yaşındaki erkekte kemik ağrısı, kafa çevresinde büyüme ve işitme kaybı var. Serum ALP 680 U/L, GGT normal, kalsiyum ve fosfat normal bulunuyor. ALP yüksekliğinin en olası kaynağı ve tanı hangisidir?
A) Karaciğer; primer biliyer kolanjit
B) Kemik; Paget hastalığı
C) Bağırsak; çölyak hastalığı
D) Plasenta; germ hücreli tümör
E) Karaciğer; alkolik hepatit
---
Doğru cevap **B**. Normal GGT, ALP'nin karaciğer dışı (burada kemik) kaynaklı olduğunu gösterir. Yaşlı hastada kemik ağrısı, kafatası büyümesi ve kraniyal sinir basısına bağlı işitme kaybı, normal kalsiyum-fosfat ve izole ALP yüksekliği Paget hastalığının tipik tablosudur; artmış kemik yeniden yapılanmasında osteoblast etkinliği ALP'yi yükseltir. Kolestatik hastalıklar ve alkol GGT'yi de yükseltirdi.
:::

**Sınav ipucu:** Klinik enzim sorularında iki adım vardır: enzimin hangi dokuda bulunduğunu belirleyin, sonra doku özgüllüğünü artıran eşlikçi testi (ALP için GGT, CK için izoenzim, amilaz için lipaz) bulun.

## 6. Suda eriyen vitaminler

Suda eriyen vitaminler sınırlı depolanır (B12 hariç; karaciğerde yıllarca yetecek depo vardır); toksisite nadirdir (niasin ve B6 istisna).

| Vitamin | Koenzim biçimi | Başlıca işlev | Eksiklik |
|---|---|---|---|
| B1 tiamin | Tiamin pirofosfat | PDH, α-KGDH, BCKDH, transketolaz | Beriberi, Wernicke-Korsakoff |
| B2 riboflavin | FAD, FMN | Oksidoredüktazlar | Keilozis, glossit, seboreik dermatit |
| B3 niasin | NAD⁺, NADP⁺ | Dehidrogenazlar | Pellagra: dermatit, diyare, demans |
| B5 pantotenik asit | KoA, açil taşıyıcı protein | Açil grubu taşınması | Nadir; ayaklarda yanma |
| B6 piridoksin | Piridoksal fosfat | Transaminasyon, dekarboksilasyon, ALA sentaz | Nöropati, nöbet, sideroblastik anemi |
| B7 biyotin | Biyotin (karboksilazlara bağlı) | Karboksilasyon | Dermatit, alopesi, nöbet |
| B9 folat | Tetrahidrofolat | Tek karbon aktarımı | Megaloblastik anemi, nöral tüp defekti |
| B12 kobalamin | Metilkobalamin, adenozilkobalamin | Metiyonin sentaz, metilmalonil-KoA mutaz | Megaloblastik anemi, subakut kombine dejenerasyon |
| C askorbat | Askorbat (indirgen) | Hidroksilazlar, demir emilimi | Skorbüt |

**Tiamin (B1):** Eksiklik alkol kullanımı, uzamış kusma, bariatrik cerrahi ve cilalı pirinçle beslenmede görülür. **Kuru beriberi** simetrik periferik nöropati, **yaş beriberi** periferik vazodilatasyonla yüksek debili kalp yetmezliği ve ödemdir. **Wernicke ensefalopatisi** konfüzyon, ataksi ve oftalmopleji (nistagmus) ile seyreder; mamiller cisimler ve talamus etkilenir. Tiamin eksikliği olan hastaya önce glukoz verilmesi, glukoz oksidasyonu tiamini hızla tükettiği için tabloyu kötüleştirebilir; tiamin glukozdan önce ya da birlikte verilir. Tiamin durumu eritrosit transketolaz etkinliğiyle değerlendirilir.

**Riboflavin (B2):** FAD ve FMN'nin yapısına girer; süksinat dehidrogenaz, açil-KoA dehidrogenaz, glutatyon redüktaz FAD kullanır. Eksiklik ağız köşelerinde çatlaklar, dudakta kızarıklık, glossit ve korneal vaskülarizasyon yapar. Durumu eritrosit glutatyon redüktazına FAD eklenerek değerlendirilir.

**Niasin (B3):** NAD⁺ ve NADP⁺'nin bileşenidir. Triptofandan da sentezlenir (yaklaşık 60 mg triptofan 1 mg niasine eşdeğerdir; B6 ve B2 gerekir). Pellagra (dermatit, diyare, demans, ölüm) mısıra dayalı beslenme, alkol, Hartnup hastalığı (nötral aminoasit taşınma kusuru), karsinoid sendrom (triptofanın serotonine kayması) ve izoniazid kullanımında görülür. Farmakolojik dozda niasin HDL'yi artırıp trigliseridi düşürür; prostaglandin aracılı kızarma, hiperürisemi, hiperglisemi ve hepatotoksisite yan etkileridir.

**Piridoksin (B6):** Piridoksal fosfat aminoasit metabolizmasının merkezindedir: transaminazlar, dekarboksilazlar (GABA, serotonin, dopamin, histamin sentezi), ALA sentaz, glikojen fosforilaz, sistatiyonin β-sentaz. İzoniazid, hidralazin ve penisilamin eksikliğe yol açar. Eksiklik periferik nöropati, nöbet (GABA azalması), sideroblastik anemi ve dermatit yapar.

**Biyotin (B7):** Dört karboksilazın koenzimidir: piruvat karboksilaz, asetil-KoA karboksilaz, propiyonil-KoA karboksilaz, 3-metilkrotonil-KoA karboksilaz. Çiğ yumurta akındaki avidin biyotini bağlar. **Biyotinidaz eksikliği** (otozomal resesif) biyotinin geri kazanımını bozar; nöbet, hipotoni, alopesi, dermatit, işitme kaybı ve organik asidüri yapar; erken başlanan biyotin tedavisi etkilidir.

**Folat (B9):** Dihidrofolat redüktaz folatı tetrahidrofolata (THF) indirger. THF, timidilat sentezi (dUMP → dTMP; N5,N10-metilen-THF), pürin sentezi (N10-formil-THF) ve metiyonin sentezi (N5-metil-THF) için tek karbon taşır. Eksiklik nedenleri: yetersiz alım (alkol, yaşlılık), artmış gereksinim (gebelik, hemolitik anemi), emilim bozukluğu (çölyak), ilaçlar (metotreksat, trimetoprim, fenitoin). Gebelikte nöral tüp defektlerinin önlenmesi için gebelik öncesinden başlanan folik asit desteği önerilir. Folat eksikliğinde homosistein artar, metilmalonik asit normaldir.

**Kobalamin (B12):** Emilimi çok basamaklıdır: midede proteinlerden ayrılır, haptokorrine (R proteini) bağlanır; duodenumda pankreas proteazları haptokorrini yıkar; B12 parietal hücrelerin salgıladığı **intrinsik faktöre** bağlanır ve **terminal ileumda** kubilin reseptörüyle emilir; kanda transkobalamin II ile taşınır. Eksiklik nedenleri: pernisiyöz anemi, gastrektomi, ileum rezeksiyonu ya da Crohn hastalığı, kör ans sendromu, Diphyllobothrium latum, sıkı vegan beslenme, metformin ve uzun süreli proton pompası inhibitörü kullanımı. İki enzimi:
1. **Metiyonin sentaz** (metilkobalamin): homosistein + N5-metil-THF → metiyonin + THF. Çalışmazsa folat N5-metil-THF biçiminde hapsolur (**metil-folat tuzağı**), DNA sentezi bozulur.
2. **Metilmalonil-KoA mutaz** (adenozilkobalamin): metilmalonil-KoA → süksinil-KoA. Çalışmazsa metilmalonik asit artar.

**C vitamini:** Prolil ve lizil hidroksilazların demirini Fe²⁺ durumunda tutar; dopamin β-hidroksilaz ve karnitin sentezi için gereklidir; demir emilimini artırır. Skorbütte diş eti şişliği ve kanaması, perifoliküler kanamalar, tirbuşon kıllar, yara iyileşmesinde gecikme, çocuklarda subperiostal kanama ve kemik ağrısı görülür.

:::ornek Örnek 8 — vaka
Kronik alkol kullanımı olan ve bilinç bulanıklığıyla acil servise getirilen hastada kan glukozu 54 mg/dL bulunuyor. Muayenede nistagmus ve geniş tabanlı yürüme dikkati çekiyor. İlk tedavide en uygun yaklaşım hangisidir?
A) Yalnız hipertonik glukoz verilmesi
B) Glukozdan önce ya da glukozla birlikte intravenöz tiamin verilmesi
C) Yalnız oral folik asit başlanması
D) Yalnız intramüsküler B12 verilmesi
E) Yalnız niasin verilmesi
---
Doğru cevap **B**. Alkol kullanan, beslenmesi bozuk hastada nistagmus ve ataksi Wernicke ensefalopatisini düşündürür. Hipoglisemi düzeltilmelidir, ancak tiamin desteği olmadan verilen glukoz piruvat dehidrogenaz ve α-ketoglutarat dehidrogenaz üzerinden kalan tiamini tüketerek nörolojik hasarı ağırlaştırabilir. Bu nedenle tiamin glukozdan önce ya da glukozla birlikte verilir. Diğer vitaminler bu acil tabloyu düzeltmez.
:::

:::ornek Örnek 9 — laboratuvar yorumu
Makrositer anemisi olan iki hastadan birincisinde serum homosistein ve metilmalonik asit birlikte yüksek, ikincisinde homosistein yüksek, metilmalonik asit normal bulunuyor. Bu bulgulara göre hangisi doğrudur?
A) Birinci hastada folat, ikincide B12 eksikliği vardır
B) Birinci hastada B12, ikincide folat eksikliği vardır
C) Her iki hastada da B6 eksikliği vardır
D) Birinci hastada demir eksikliği, ikincide talasemi vardır
E) Her iki hastada da yalnız B12 eksikliği vardır
---
Doğru cevap **B**. Homosisteinin metiyonine dönüşümü hem N5-metil-THF hem metilkobalamin gerektirir; bu yüzden iki eksiklikte de homosistein artar. Metilmalonil-KoA mutaz yalnız B12 (adenozilkobalamin) ister; metilmalonik asit artışı B12 eksikliğine özgüdür. B6 eksikliği megaloblastik değil sideroblastik (çoğunlukla mikrositer) anemi yapar.
:::

:::dikkat Sık yapılan hata
B12 eksikliği düşünülen hastada "anemi düzeldi" diye tedavinin yeterli sanılması tehlikelidir. Yalnız folik asit verilirse metil-folat tuzağı atlatılır ve kan tablosu düzelir, ancak nörolojik hasar (subakut kombine dejenerasyon) ilerler ve kalıcı olabilir. Megaloblastik anemide folat başlamadan önce B12 eksikliği mutlaka dışlanmalıdır.
:::

**Sınav ipucu:** Vitamin vakalarında "beslenme ya da ilaç öyküsü + organ bulgusu + laboratuvar" üçlüsünü arayın: alkol + oftalmopleji → B1; mısır + güneşte dermatit → B3; izoniazid + nöropati → B6; çiğ yumurta + alopesi → biyotin; vegan ya da gastrektomi + nöropati → B12.

## 7. Yağda eriyen vitaminler

Yağda eriyen vitaminler (A, D, E, K) yağlarla birlikte misellerle emilir, şilomikronlarla taşınır; **yağ emilim bozukluklarında** (kistik fibroz, kolestaz, çölyak, kısa barsak, abetalipoproteinemi) birlikte eksilir. Vücutta depolanabildikleri için **toksisite** (özellikle A ve D) görülebilir.

**A vitamini:** Retinol karaciğerde depolanır, retinol bağlayıcı proteinle taşınır. **11-cis retinal** opsinle birleşip rodopsini oluşturur; ışık 11-cis retinali tüm-trans biçime çevirerek görme kaskadını başlatır. **Retinoik asit**, RAR ve RXR nükleer reseptörleri üzerinden epitel farklılaşmasını, embriyonik gelişimi ve bağışıklığı düzenler.
- Eksiklik: gece körlüğü (ilk bulgu), kserozis, Bitot lekeleri, keratomalazi ve körlük; foliküler hiperkeratoz; enfeksiyonlara (özellikle kızamık) yatkınlık.
- Fazlalık: akut toksisitede baş ağrısı, kusma, kafa içi basınç artışı; kronik toksisitede psödotümör serebri, hepatotoksisite, kemik ağrısı, alopesi, deri kuruluğu. Retinoidler (izotretinoin, asitretin) güçlü **teratojendir**.
- Tedavide: tüm-trans retinoik asit, PML-RARA füzyonlu akut promiyelositik lösemide farklılaşmayı başlatır.

**D vitamini:** Deride UVB etkisiyle 7-dehidrokolesterolden kolekalsiferol (D3) oluşur; bitkisel kaynak ergokalsiferoldür (D2). Karaciğerde **25-hidroksilaz** ile 25(OH)D (depo ve ölçüm formu), böbrek proksimal tübülünde **1α-hidroksilaz** ile aktif **1,25(OH)2D** (kalsitriol) oluşur. 1α-hidroksilazı PTH ve hipofosfatemi uyarır; FGF23, hiperfosfatemi ve kalsitriol baskılar. Kalsitriol bağırsakta kalsiyum ve fosfat emilimini artırır.
- Eksiklik: çocukta raşitizm (kraniotabes, raşitik tespih, bilek genişlemesi, bacaklarda eğrilik), erişkinde osteomalazi; laboratuvarda kalsiyum normal-düşük, fosfat düşük, ALP ve PTH yüksek.
- D vitaminine bağımlı raşitizm tip 1 (1α-hidroksilaz eksikliği): 1,25(OH)2D düşük; kalsitriolle tedavi edilir. Tip 2 (reseptör kusuru): 1,25(OH)2D çok yüksek, sıklıkla alopesi.
- Fazlalık: hiperkalsemi, hiperkalsiüri, böbrek taşı, nefrokalsinoz. **Granülomatöz hastalıklar** (sarkoidoz, tüberküloz) ve bazı lenfomalarda makrofaj 1α-hidroksilazı PTH'den bağımsız çalışır; 1,25(OH)2D yükselir, PTH baskılanır.

**E vitamini:** α-tokoferol, zar lipitlerini peroksidasyondan koruyan başlıca yağda eriyen antioksidandır. Eksiklik yağ emilim bozukluklarında ve **α-tokoferol transfer protein (TTPA) eksikliğinde** görülür: spinoserebellar ataksi, arefleksi, derin duyu kaybı, retinopati (Friedreich ataksisini taklit eder), hemolitik anemi (özellikle prematürelerde). Çok yüksek doz E vitamini, K vitamini bağımlı pıhtılaşmayı bozarak varfarin kullananlarda kanama riskini artırabilir.

**K vitamini:** K1 (fillokinon, yeşil yapraklı sebzeler) ve K2 (menakinon, bağırsak bakterileri). **γ-Glutamil karboksilaz**, faktör II, VII, IX, X ile protein C ve S'nin (ve osteokalsinin) glutamat kalıntılarını γ-karboksiglutamata çevirir; bu kalıntılar kalsiyum bağlayarak fosfolipit yüzeylere tutunmayı sağlar. Tepkimede K vitamini epoksite dönüşür; **VKORC1** onu yeniden indirger. Varfarin VKORC1'i inhibe eder; etkisi PT/INR ile izlenir, antidotu K vitaminidir (acil durumda protrombin kompleks konsantresi). Yenidoğanlarda plasentadan geçişin azlığı, steril bağırsak ve anne sütündeki düşük K vitamini nedeniyle **K vitamini eksikliğine bağlı kanama** riski vardır; doğumda K vitamini proflaksisi uygulanır.

:::ornek Örnek 10 — vaka
Evde doğan ve doğumda hiçbir proflaksi yapılmayan, yalnız anne sütüyle beslenen 5 haftalık bebek, kusma ve fontanel kabarıklığı ile getiriliyor; görüntülemede kafa içi kanama saptanıyor. PT ve aPTT uzamış, trombosit sayısı ve fibrinojen normal. En olası mekanizma hangisidir?
A) Faktör VIII geninin X'e bağlı kusuru
B) K vitamini eksikliğine bağlı olarak faktör II, VII, IX ve X'un karboksillenememesi
C) Yaygın damar içi pıhtılaşma
D) İmmün trombositopeni
E) Von Willebrand faktör eksikliği
---
Doğru cevap **B**. Geç başlangıçlı K vitamini eksikliğine bağlı kanama, proflaksi yapılmamış ve yalnız anne sütüyle beslenen bebeklerde, çoğu zaman kafa içi kanamayla, 2–12. haftalar arasında görülür. K vitamini bağımlı faktörler hem dış (VII) hem ortak yolu (II, X) hem de iç yolu (IX) etkilediği için PT ve aPTT birlikte uzar. Trombosit ve fibrinojenin normal olması DIC ve trombositopeniyi dışlar; hemofili A ve von Willebrand hastalığında PT normaldir.
:::

:::ornek Örnek 11 — öncüllü
Uzun süreli kolestatik karaciğer hastalığı olan bir hastada aşağıdakilerden hangilerinin gelişmesi beklenir?
I. Gece körlüğü
II. Uzamış protrombin zamanı
III. Osteomalazi
IV. Pellagra
A) I ve II
B) II ve IV
C) I, II ve III
D) I, III ve IV
E) I, II, III ve IV
---
Doğru cevap **C**. Kolestazda safra asitleri bağırsağa yeterince ulaşmaz, misel oluşumu bozulur ve yağda eriyen vitaminler (A, D, E, K) emilemez: A eksikliği gece körlüğü, K eksikliği uzamış PT, D eksikliği osteomalazi yapar. Pellagra suda eriyen niasinin eksikliğidir ve yağ malabsorpsiyonunun tipik sonucu değildir.
:::

**Sınav ipucu:** Yağda eriyen vitamin sorularında önce yağ emilimini bozan bir durum (kistik fibroz, kolestaz, orlistat, abetalipoproteinemi) arayın; bu durumda dört vitaminin eksiklik bulguları birlikte sorulabilir.

## 8. Eser elementler

**Demir:** Hem demiri hem taşıyıcısıyla, hem dışı demir duodenumda emilir: sitokrom b (Dcytb) ve askorbat Fe³⁺'ü Fe²⁺'ye indirger, **DMT1** hücreye alır; demir ferritin olarak depolanır ya da bazolateral **ferroportin** ile kana verilir, bakırlı **hefestin** onu Fe³⁺'e yükseltger ve demir **transferrine** bağlanır. Hücreler transferrin reseptörüyle demir alır. İnsanda düzenlenmiş demir atılım yolu yoktur; denge emilim düzeyinde sağlanır.
- **Hepsidin** karaciğerde yapılır; ferroportini yıkıma göndererek emilimi ve makrofajlardan salınımı azaltır. Demir yükü ve inflamasyon (IL-6) hepsidini artırır; demir eksikliği, hipoksi ve artmış eritropoez azaltır.
- **Demir eksikliği:** ferritin ↓, TDBK ↑, transferrin satürasyonu ↓, eritrosit dağılım genişliği ↑. **Kronik hastalık anemisi:** ferritin normal-↑, TDBK ↓-normal, satürasyon ↓.
- **HFE hemokromatozu:** C282Y homozigotluğu, otozomal resesif; hepsidin göreli düşük, emilim artar. Karaciğer sirozu ve hepatoselüler karsinom, diyabet, bronz deri, kardiyomiyopati, hipogonadizm, ikinci-üçüncü MKF eklem artropatisi. Erken ve duyarlı test transferrin satürasyonudur; tedavi flebotomidir.

**Çinko:** Yüzlerce enzimin kofaktörüdür (karbonik anhidraz, ALP, alkol dehidrogenaz, Cu/Zn-SOD, metalloproteinazlar) ve çinko parmak motiflerinde yapısal rol oynar. Eksiklik: akral ve periorifisyal dermatit, alopesi, ishal, büyüme geriliği, hipogonadizm, tat ve koku bozukluğu, yara iyileşmesinde gecikme, bağışıklık bozukluğu. **Akrodermatitis enteropatika** ZIP4 (SLC39A4) taşıyıcısının kalıtsal kusurudur.

**Bakır:** Sitokrom c oksidaz, lizil oksidaz, tirozinaz, dopamin β-hidroksilaz, Cu/Zn-SOD, seruloplazmin (ferroksidaz) ve peptidilglisin α-amidasyon monooksijenaz bakır ister.
- **Menkes hastalığı** (ATP7A, X'e bağlı): bağırsaktan bakır çıkışı bozulur, sistemik bakır eksikliği gelişir; kıvırcık-kırılgan saç, hipotoni, nöbet, nörodejenerasyon, arter kıvrımlanması. Serum bakır ve seruloplazmin düşük.
- **Wilson hastalığı** (ATP7B, otozomal resesif): hepatositte bakırın seruloplazmine yüklenmesi ve safraya atılımı bozulur; karaciğer, beyin (bazal ganglionlar) ve korneada (Kayser-Fleischer halkası) bakır birikir. Serum seruloplazmin düşük, 24 saatlik idrar bakırı ve karaciğer bakırı yüksek. Tedavide şelatörler (penisilamin, trientin) ve çinko kullanılır.

**Selenyum:** Selenosistein olarak glutatyon peroksidaz, tiyoredoksin redüktaz ve iyodotironin deiyodinazlarda bulunur. Eksiklik: Keshan hastalığı (kardiyomiyopati), Kashin-Beck hastalığı (osteoartropati), uzun süreli eser elementsiz parenteral beslenmede kardiyomiyopati ve miyopati, tırnaklarda beyazlaşma.

**İyot:** Sodyum-iyot simporteriyle tiroid folikül hücresine alınır; apikal pendrin ile lümene geçer; **tiroid peroksidaz** iyodürü yükseltger, tiroglobulindeki tirozinlere bağlar (organifikasyon) ve iyodotirozinleri eşler (T3, T4). Tiyoamidler (metimazol, propiltiyourasil) tiroid peroksidazı inhibe eder. İyot eksikliği endemik guatr ve hipotiroidi; gebelikte ağır eksiklik kretinizm (zihinsel yetersizlik, kısa boy, sağırlık) yapar.

**Diğerleri:** **Molibden** ksantin oksidaz ve sülfit oksidazın kofaktörüdür. **Florür** diş minesinde floroapatit oluşturur; fazlası florozis yapar.

:::ornek Örnek 12 — ayırıcı tanı
Serum seruloplazmini düşük bulunan iki hastadan birincisi 3 aylık, hipotonik, nöbet geçiren ve kıvırcık saçlı bir erkek bebek; ikincisi el titremesi, konuşma bozukluğu ve karaciğer enzim yüksekliği olan 16 yaşında bir genç. Bu iki hastalık için aşağıdakilerden hangisi doğrudur?
A) Her ikisinde de vücut bakır yükü artmıştır
B) Birincide sistemik bakır eksikliği (ATP7A), ikincide karaciğer ve beyinde bakır birikimi (ATP7B) vardır
C) Her ikisi de X'e bağlı kalıtılır
D) Birincide 24 saatlik idrar bakırı yüksek, ikincide düşüktür
E) Her ikisinde de birinci basamak tedavi bakır şelatörüdür
---
Doğru cevap **B**. Menkes hastalığında ATP7A kusuru bakırın enterositten kana geçişini bozar; dokularda bakır eksikliği ve bakır bağımlı enzimlerin yetersizliği (lizil oksidaz, tirozinaz, sitokrom oksidaz) gelişir; kalıtım X'e bağlıdır. Wilson hastalığında ATP7B kusuru bakırın safraya atılımını bozar; karaciğer ve beyinde birikir, idrar bakırı yüksektir, kalıtım otozomal resesiftir. Şelasyon yalnız Wilson'da kullanılır; Menkes'te parenteral bakır denenir.
:::

:::dikkat Sık yapılan hata
"Seruloplazmin düşük = bakır birikimi" genellemesi yanlıştır. Seruloplazmin hem Wilson hem Menkes hastalığında düşüktür; ayrıca ağır protein kaybı, malnütrisyon ve ileri karaciğer yetmezliğinde de düşebilir. Ayırımı klinik tablo, idrar bakırı ve kalıtım biçimi yapar.
:::

**Sınav ipucu:** Eser element sorusunda önce etkilenen enzimi düşünün: kollajen-elastin çapraz bağı ve pigment → bakır; dermatit-ishal ve düşük ALP → çinko; kardiyomiyopati ve glutatyon peroksidaz → selenyum; guatr → iyot; ksantin oksidaz → molibden.

## 9. Özet tablo ve akılda kalması gerekenler

| Konu | Anahtar bilgi |
|---|---|
| Km | v = Vmax/2 olduğu [S]; enzim miktarından bağımsız |
| Vmax | Enzim miktarıyla doğru orantılı |
| Çift ters grafik | y = 1/Vmax, x = −1/Km, eğim = Km/Vmax |
| Yarışmalı | Km ↑, Vmax aynı; fomepizol, metotreksat, statin |
| Yarışmasız | Vmax ↓, Km aynı |
| Yarı yarışmalı | İkisi de ↓, paralel doğrular; lityum |
| Geri dönüşümsüz | Aspirin, organofosfat, PPI, 5-FU, disülfiram |
| Klinik enzim | Hemoliz LDH1; rabdomiyoliz CK-MM; kemik ALP (GGT normal) |
| B1 | PDH, α-KGDH, transketolaz; Wernicke, beriberi |
| B6 | ALA sentaz, transaminaz; izoniazid |
| B12 | Metiyonin sentaz + metilmalonil-KoA mutaz |
| D | 25(OH)D depo; sarkoidozda 1,25 ↑, PTH ↓ |
| K | γ-karboksilasyon; varfarin VKORC1 |
| Demir | Hepsidin ferroportini yıkar |
| Bakır | Menkes ATP7A eksiklik, Wilson ATP7B birikim |

:::akilda Akılda kalsın
- [S]/Km = n ise v/Vmax = n/(n+1).
- Yarışmalı inhibisyon substratla aşılır; geri dönüşümsüz inhibisyon ancak yeni enzimle geçer.
- Metotreksat sıkı bağlanan ama yarışmalı bir inhibitördür; lökovorin DHFR'yi atlatır.
- Ligazlar ATP harcar; kinazlar transferazdır.
- LDH1 hemolizde, CK-MM rabdomiyolizde, izole ALP yüksekliği (normal GGT) kemik hastalığında artar.
- Tiamin glukozdan önce; izoniazidle birlikte piridoksin.
- Metilmalonik asit artışı B12 eksikliğine özgüdür; homosistein iki eksiklikte de artar.
- Yağ emilimi bozulursa A, D, E ve K birlikte eksilir.
- Hepsidin inflamasyonda artar (kronik hastalık anemisi), hemokromatozda göreli düşüktür.
- Glutatyon peroksidaz selenyum, sitokrom oksidaz ve lizil oksidaz bakır ister.
:::

**Sınav ipucu:** Özet tablodaki her satırı bir vaka ya da hesapla eşleştirerek tekrar edin; enzim-vitamin soruları çoğunlukla bu satırlardan birini doğrudan yoklar.

## 10. Sınava hazırlık: soru tipleri ve stratejiler

1. **Kinetik hesaplar:** Michaelis-Menten formülünde [S]/Km oranını bulun; yarışmalı inhibitörde görünür Km = Km·(1 + [I]/Ki). Birimleri ve oranları kontrol edin, şıklardaki "yarı yol" hatalarını (1'i unutmak, doğrusal varsayım) eleyin.
2. **Grafik yorumu (metinle verilen):** Kesişim noktalarını tersine çevirerek okuyun; doğruların nerede kesiştiği inhibisyon tipini söyler.
3. **İlaç–enzim–inhibisyon tipi eşleştirmesi:** "Hangisi geri dönüşümsüz değildir?" kalıbında metotreksat, statin ve fomepizol gibi yarışmalı ilaçları ayırın.
4. **Klinik enzim yorumu:** Dokuya özgüllük (ALT > AST, lipaz > amilaz), eşlikçi test (ALP için GGT) ve izoenzim (LDH1, CK-MM) üzerinden kaynak belirleyin.
5. **Vitamin vakaları:** Beslenme-ilaç öyküsü, organ bulgusu ve laboratuvar ipucunu birleştirip koenzimi bulun; ardından etkilenen enzimi ve biriken metaboliti söyleyin.
6. **"Hangisi beklenmez" kökleri:** Yağ malabsorpsiyonunda suda eriyen vitamin bulgusu, kolestazda niasin eksikliği, izoniazidde B12 eksikliği gibi uyumsuz şıkları yakalayın.
7. **Eser element ve demir soruları:** Hepsidin–ferroportin ekseni, demir parametreleri tablosu, Wilson–Menkes ayrımı ve bakır/selenyum bağımlı enzim listeleri sık sorulur.

**Sınav ipucu:** Uzun vitamin köklerinde ilk cümledeki risk grubunu (alkol, vegan, gastrektomi, kistik fibroz, parenteral beslenme, izoniazid) yakalamak cevabın yarısıdır; ardından şıkları koenzim biçimine göre eleyin.

:::dayanak Kaynak ve dayanak
- Nelson DL, Cox MM. Lehninger Biyokimyanın İlkeleri (enzim kinetiği, inhibisyon, düzenleyici enzimler).
- Rodwell VW ve ark. Harper'ın Resimli Biyokimyası (enzimlerin sınıflandırılması, klinik enzimoloji, vitaminler ve mineraller).
- Ferrier DR. Lippincott Illustrated Reviews: Biyokimya (vitaminler, mineraller, demir metabolizması).
- Rifai N ve ark. Tietz Klinik Kimya ve Moleküler Tanı (klinik enzimler, izoenzimler).
- Harrison İç Hastalıklarının İlkeleri (vitamin ve eser element eksiklikleri, megaloblastik anemiler, demir eksikliği ve hemokromatoz, Wilson hastalığı).
- Katzung Temel ve Klinik Farmakoloji (enzim inhibitörü ilaçlar, varfarin, niasin, izotretinoin, antitiroid ilaçlar).
- Kliegman RM ve ark. Nelson Pediatri Kitabı (K vitamini eksikliğine bağlı kanama, biyotinidaz eksikliği, akrodermatitis enteropatika, raşitizm).
- Thygesen K ve ark. Dördüncü evrensel miyokard enfarktüsü tanımı (2018) ve ESC akut koroner sendrom kılavuzu (2023): troponinin tercih edilen belirteç olması.
- Vitamin dozları ve tedavi eşikleri kılavuzlar arasında farklılık gösterebildiğinden bu anlatımda doz verilmemiştir.
:::
