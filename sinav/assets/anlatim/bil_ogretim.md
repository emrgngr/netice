:::bilgi Bu konuda neler öğreneceksiniz?
- Bilgi işlemsel düşünmenin tanımı, bileşenleri ve sınıf içi örnekleri
- Programlama öğretiminde fişsiz etkinlikler, blok tabanlı ortamlar, eşli programlama ve robotik
- Bilişim teknolojileri derslerinde kullanılan öğretim yöntem ve teknikleri
- Eğitsel yazılım türleri ve seçim ölçütleri
- Öğretim tasarımı modelleri: ADDIE, ASSURE, Gagné'nin öğretim olayları, ARCS
- Çoklu ortam tasarım ilkeleri ve bilişsel yük kuramı; TPACK ve SAMR
- Ölçme ve değerlendirmede süreç odaklı araçlar
- Bilişim etiği, fikrî mülkiyet, lisanslar ve dijital vatandaşlık
:::

## 1. Bilgi İşlemsel Düşünme

**Bilgi işlemsel düşünme** (computational thinking), problemleri bir insanın ya da bilgisayarın etkili biçimde çözebileceği şekilde formüle etme ve çözüm üretme sürecidir. Kavram, Jeannette Wing'in 2006 yılında yayımladığı makaleyle geniş bir eğitim gündemine taşınmıştır. Wing'e göre bu beceri yalnızca bilgisayar bilimcilere değil, okuma-yazma ve aritmetik gibi herkese gerekli temel bir beceridir. Bilgi işlemsel düşünme "bilgisayar gibi düşünmek" değil, bilgisayar biliminin kavramlarını kullanarak insanın düşünmesidir.

### Bileşenler

| Bileşen | Anlamı | Sınıf örneği |
|---|---|---|
| Ayrıştırma | Karmaşık problemi küçük, yönetilebilir parçalara bölme | Bir oyunu karakter, puan, seviye, ses parçalarına ayırma |
| Örüntü tanıma | Problemler ya da parçalar arasındaki benzerlikleri fark etme | Farklı çokgen çizimlerinde aynı "tekrarla" yapısını görme |
| Soyutlama | Gereksiz ayrıntıyı ayıklayıp temel özelliğe odaklanma | Metro haritası; bir öğrenci nesnesinde yalnız ad ve numarayı tutma |
| Algoritma tasarımı | Çözümü adım adım, sıralı biçimde ifade etme | Çay demleme ya da labirent çıkış adımlarını yazma |
| Değerlendirme | Çözümün doğruluğunu ve verimliliğini sınama | İki farklı algoritmanın adım sayılarını karşılaştırma |
| Genelleme | Bir çözümü benzer problemlere uyarlama | Kare çizen kodu n kenarlı çokgene genişletme |

Kaynaklar bileşenleri farklı sayıda ve adlarla verebilir; ayrıştırma, örüntü tanıma, soyutlama ve algoritma dörtlüsü en sık karşılaşılan çekirdektir. Bazı çerçeveler ayrıca veri toplama-çözümleme-gösterme, paralellik, otomasyon ve hata ayıklamayı da sayar.

Bilgi işlemsel düşünme yalnız bilişim dersine ait değildir. Matematikte örüntü bulma, fen bilimlerinde deney adımlarını planlama, Türkçede bir metni bölümlerine ayırma da aynı becerileri kullanır. Bu yüzden disiplinler arası etkinlikler bu becerinin aktarımını kolaylaştırır.

:::ornek Örnek 1 — bileşen belirleme
Bir öğretmen öğrencilerinden okulun servis güzergâhını planlamalarını istiyor. Öğrenciler önce haritadan binaların renkleri, ağaçlar ve dükkân adları gibi bilgileri çıkarıp yalnızca durakları ve aralarındaki yolları gösteren bir çizim hazırlıyor. Öğrencilerin bu adımda kullandığı beceri hangisidir?
A) Ayrıştırma
B) Soyutlama
C) Örüntü tanıma
D) Hata ayıklama
E) Paralellik
---
**Doğru cevap: B.** Problemin çözümü için gerekli olmayan ayrıntıları (renk, ağaç, dükkân adı) atıp yalnızca gerekli öğelere (durak ve yol) odaklanmak soyutlamadır; ortaya çıkan çizim aslında bir graftır. Ayrıştırma problemi alt problemlere bölmek, örüntü tanıma benzerlikleri bulmak olurdu.
:::

**Sınav ipucu:** Senaryoda "parçalara böldü" → ayrıştırma, "benzerliği fark etti" → örüntü tanıma, "gereksiz ayrıntıyı attı" → soyutlama, "adımları sıraladı" → algoritma.

## 2. Programlama Öğretiminde Yaklaşımlar

### Fişsiz (unplugged) etkinlikler

Bilgisayar bilimi kavramlarının bilgisayarsız; kartlar, oyunlar, bulmacalar ve beden hareketleriyle öğretilmesidir. Örneğin noktalı kartlarla ikilik sayılar, öğrencilerin sıra olup karşılaştırma yapmasıyla sıralama ağları, "robot öğretmen" oyunuyla algoritma ve komut kesinliği öğretilebilir. Yararları: soyut kavramları somutlaştırır, donanım gerektirmez, küçük yaş gruplarına uygundur, iş birliğini artırır. Sınırlılığı, programlama becerisinin kendisini tek başına kazandırmamasıdır.

### Blok tabanlı programlama

Scratch (MIT Media Lab), Code.org etkinlikleri, App Inventor gibi ortamlarda komutlar yapboz parçası gibi birleştirilir.

- Sözdizimi hataları büyük ölçüde ortadan kalkar; öğrenci mantığa ve algoritmaya odaklanır.
- Anında görsel çıktı motivasyonu artırır.
- Yeni başlayanların bilişsel yükünü azaltır.
- Metin tabanlı dillere (Python vb.) geçişte köprüdür; onların yerini tutmaz.

### Eşli programlama

İki öğrenci tek bilgisayarda çalışır: **Sürücü** klavyeyi kullanıp kodu yazar; **gözlemci (yol gösterici)** kodu anlık inceler, hataları yakalar, stratejiyi düşünür. Roller düzenli aralıklarla değiştirilir. İş birliği, iletişim ve kod kalitesini artırır; öğretmen rollerin gerçekten değiştiğini izlemelidir.

### Fiziksel programlama ve robotik

Arduino, micro:bit gibi kartlar ve eğitsel robot setleri; algılayıcı (sensör) ve eyleyicilerle (motor, LED) programlamayı somut hâle getirir. STEM/STEAM yaklaşımıyla fen, matematik, mühendislik ve sanatla bütünleştirilir.

### Programlama öğretiminde sık görülen kavram yanılgıları

- Değişkenin aynı anda birden çok değer tutabildiğini sanmak.
- Atamayı (x ← x + 1) matematiksel eşitlik gibi yorumlamak.
- Bilgisayarın programcının "niyetini" anlayacağını düşünmek (komutun kesinliği).
- Döngü sınırlarında bir eksik/bir fazla hataları.

Öğretmen bu yanılgıları izleme tabloları, tahmin et-çalıştır-incele etkinlikleri ve hatalı kod ayıklama görevleriyle giderebilir.

:::ornek Örnek 2 — yöntem seçimi
Okulunda bilgisayar laboratuvarı bulunmayan bir öğretmen, 5. sınıf öğrencilerine algoritmanın kesin ve sıralı adımlardan oluşması gerektiğini kavratmak istiyor. Bunun için öğrencilerden birinin "robot", diğerlerinin "programcı" olduğu ve robotun yalnızca verilen komutları harfiyen uyguladığı bir oyun planlıyor. Bu etkinlik için aşağıdakilerden hangisi söylenemez?
A) Fişsiz (unplugged) bir etkinliktir.
B) Komutların belirli ve tek anlamlı olması gerektiğini somutlaştırır.
C) Donanım olanağı sınırlı ortamlarda uygulanabilir.
D) Öğrencilerin metin tabanlı bir dilde sözdizimi kurallarını öğrenmesini sağlar.
E) Oyunlaştırma öğeleriyle motivasyonu destekleyebilir.
---
**Doğru cevap: D.** Etkinlikte hiçbir programlama dili kullanılmaz; amaç sözdizimi değil algoritmik düşünme ve komut kesinliğidir. A, B, C ve E fişsiz etkinliklerin bilinen özellikleridir.
:::

**Sınav ipucu:** Senaryoda "bilgisayar kullanılmadan" ifadesi fişsiz etkinliği; "sürücü-gözlemci" eşli programlamayı; "sürükle-bırak" blok tabanlı ortamı işaret eder.

## 3. Öğretim Yöntem ve Teknikleri

| Yöntem / teknik | Temel özellik | Bilişim dersinde örnek |
|---|---|---|
| Düz anlatım | Öğretmen merkezli bilgi aktarımı | Ağ katmanlarının tanıtılması |
| Gösterip yaptırma | Beceri gösterilir, öğrenci hemen uygular | Kablo kesme ve RJ-45 takma |
| Proje tabanlı öğrenme | Uzun süreli çalışma, somut ürün | Okul için web sitesi geliştirme |
| Probleme dayalı öğrenme | Yapılandırılmamış gerçek problem öğrenmeyi başlatır | "Okulda internet neden yavaş?" sorusunun çözümü |
| İş birlikli öğrenme | Ortak amaç, bireysel sorumluluk, olumlu bağımlılık | Grup hâlinde oyun tasarımı |
| Ters yüz sınıf | Anlatım evde (video), uygulama sınıfta | Döngü videoları evde, problemler sınıfta |
| Harmanlanmış öğrenme | Yüz yüze ve çevrim içi öğrenmenin birleşimi | Yüz yüze ders + çevrim içi alıştırma platformu |
| Oyunlaştırma | Oyun öğeleri (puan, rozet, seviye) oyun dışı bağlamda | Kodlama görevlerine rozet verme |
| Oyun tabanlı öğrenme | Öğrenme bir oyunun kendisiyle | Eğitsel kodlama oyunu oynama |
| Tasarım odaklı düşünme | Empati, tanımlama, fikir üretme, prototip, test | Engelli öğrenciler için uygulama tasarımı |

**Oyunlaştırma** ile **oyun tabanlı öğrenme** sık karıştırılır: Oyunlaştırmada etkinlik oyun değildir, yalnızca oyun öğeleri eklenir; oyun tabanlı öğrenmede öğrenme aracı bir oyundur.

**Proje tabanlı** ile **probleme dayalı** öğrenme de karıştırılır: Proje tabanlıda vurgu ortaya konan üründedir; probleme dayalıda süreç yapılandırılmamış bir problemle başlar ve çözüm sürecindeki araştırma ön plandadır.

:::ornek Örnek 3 — vaka
Bir öğretmen sınıfında sıralama algoritmalarını öğrettikten sonra öğrencilerin her doğru çözdüğü problemde puan topladığı, belirli puanlara ulaşınca "Algoritma Ustası" gibi rozetler kazandığı ve haftalık liderlik tablosunun panoya asıldığı bir sistem kuruyor. Problemlerin kendisi oyun değil, standart alıştırmalardır. Öğretmenin uyguladığı yaklaşım hangisidir?
A) Oyun tabanlı öğrenme
B) Oyunlaştırma
C) Benzetim
D) Probleme dayalı öğrenme
E) Ters yüz sınıf
---
**Doğru cevap: B.** Etkinliklerin kendisi oyun değildir; puan, rozet ve liderlik tablosu gibi oyun öğeleri oyun dışı bir bağlama eklenmiştir. Bu oyunlaştırmadır. Oyun tabanlı öğrenmede öğrenci bir oyunu oynayarak öğrenir. Probleme dayalı öğrenme yapılandırılmamış problemle başlar.
:::

## 4. Eğitsel Yazılım Türleri

| Tür | Amaç | Özellik |
|---|---|---|
| Alıştırma-uygulama | Önceden öğrenileni pekiştirme | Çok sayıda soru, anında dönüt; davranışçı temelli |
| Öğretici (tutorial) | Yeni bilgiyi sunma | Sunum – soru – dönüt döngüsü; öğretmen gibi davranır |
| Benzetim (simülasyon) | Gerçek sistemi modelleme | Tehlikeli, pahalı ya da uzun süreçleri deneyimletir |
| Eğitsel oyun | Eğlenerek öğrenme | Kurallar, hedef, rekabet ya da iş birliği |
| Problem çözme | Üst düzey düşünme | Öğrenci stratejiyi kendi geliştirir |
| Mikro dünya | Keşfederek öğrenme | Kuralları belli, keşfe açık ortam (LOGO kaplumbağası gibi) |

### Eğitsel yazılım seçim ölçütleri

- Öğretim programındaki kazanımlara ve öğrencilerin düzeyine uygunluk
- İçerik doğruluğu ve güncelliği
- Kullanılabilirlik: kolay gezinme, açık yönergeler
- Etkileşim ve dönüt kalitesi
- Erişilebilirlik: altyazı, ekran okuyucu desteği, renk körlüğüne uygun tasarım
- Teknik uyumluluk, lisans ve maliyet
- Kişisel veri güvenliği ve reklam içeriği

:::ornek Örnek 4 — yazılım türü eşleştirme
Aşağıdaki durum-yazılım türü eşleştirmelerinden hangisi yanlıştır?
A) Öğrencilerin sanal bir devrede direnç değerlerini değiştirip akımı gözlemlemesi – benzetim
B) Kısayol tuşlarının çok sayıda tekrarla ve anında dönütle pekiştirilmesi – alıştırma-uygulama
C) Yeni bir konunun ekran ekran anlatılıp ara sorularla denetlenmesi – öğretici
D) Kaplumbağa komutlarıyla geometrik şekillerin keşfedildiği ortam – mikro dünya
E) Daha önce görülmemiş bir konunun ilk kez öğretilmesi için yalnızca tekrar sorularından oluşan yazılım – öğretici
---
**Doğru cevap: E.** Yalnızca tekrar sorularından oluşan yazılım alıştırma-uygulama türündedir ve yeni bilgi öğretmek için uygun değildir; öğretici yazılım bilgiyi önce sunar. Diğer eşleştirmeler doğrudur.
:::

**Sınav ipucu:** "Yeni bilgi" → öğretici; "pekiştirme, tekrar" → alıştırma-uygulama; "model, değişken değiştirme, tehlikesiz deneyim" → benzetim.

## 5. Öğretim Tasarımı Modelleri

### ADDIE

Pek çok öğretim tasarımı modelinin ortak çerçevesi olarak kabul edilir.

| Aşama | Yapılanlar |
|---|---|
| Analiz | İhtiyaç analizi, hedef kitle özellikleri, içerik ve görev analizi, ortam ve kaynakların belirlenmesi |
| Tasarım | Öğrenme hedeflerinin yazılması, öğretim stratejileri, senaryo taslağı (storyboard), ölçme araçlarının planlanması |
| Geliştirme | Materyalin üretilmesi, pilot uygulama ve düzeltmeler |
| Uygulama | Öğretimin hedef ortamda gerçekleştirilmesi, öğretmen ve öğrencilerin hazırlanması |
| Değerlendirme | Biçimlendirici (süreç içinde) ve düzey belirleyici (sonunda) değerlendirme |

Biçimlendirici değerlendirme her aşamada yapılır ve önceki aşamalara geri dönülmesini sağlar; bu nedenle ADDIE doğrusal değil, döngüsel bir süreç olarak da yorumlanır.

### ASSURE

Heinich, Molenda, Russell ve Smaldino tarafından geliştirilen, sınıf düzeyinde teknoloji ve medya kullanımını planlamaya yönelik bir modeldir.

| Harf | Aşama | Açıklama |
|---|---|---|
| A | Analyze learners – Öğrenenleri çözümle | Genel özellikler, giriş yeterlilikleri, öğrenme stilleri |
| S | State objectives – Hedefleri belirle | ABCD biçiminde yazılır |
| S | Select methods, media and materials – Yöntem, medya ve materyal seç | Var olanı seç, uyarla ya da yeni tasarla |
| U | Utilize media and materials – Medya ve materyali kullan | Önizle, ortamı ve öğrencileri hazırla, deneyimi sun |
| R | Require learner participation – Öğrenen katılımını sağla | Uygulama, etkileşim, dönüt |
| E | Evaluate and revise – Değerlendir ve gözden geçir | Öğrenci başarısı, yöntem ve medyanın etkililiği |

**ABCD hedef yazımı:**

- **A (Audience):** Hedef kitle – "7. sınıf öğrencileri"
- **B (Behavior):** Gözlenebilir davranış – "bir web sayfası tasarlar"
- **C (Condition):** Koşul – "verilen şablonu kullanarak"
- **D (Degree):** Ölçüt – "en az üç bağlantı içerecek biçimde, hatasız"

:::ornek Örnek 5 — ASSURE aşaması
Bir öğretmen, ağ topolojileri dersinde kullanacağı benzetim yazılımını derse girmeden önce kendisi denemiş, laboratuvardaki bilgisayarların yazılımı çalıştırdığını kontrol etmiş ve öğrencilere yazılımın nasıl kullanılacağını kısaca tanıtmıştır. Öğretmenin bu davranışları ASSURE modelinin hangi aşamasına aittir?
A) Öğrenenleri çözümleme
B) Hedefleri belirleme
C) Yöntem, medya ve materyal seçme
D) Medya ve materyali kullanma
E) Değerlendirme ve gözden geçirme
---
**Doğru cevap: D.** "Kullanma" aşaması materyalin önizlenmesini, ortamın ve öğrencilerin hazırlanmasını ve öğrenme deneyiminin sunulmasını kapsar. Materyalin seçimi daha önceki aşamada yapılmıştır; burada seçilen materyalin kullanıma hazırlanması söz konusudur. Öğrencinin materyalle etkin çalışıp dönüt alması ise R aşamasıdır.
:::

### Gagné'nin dokuz öğretim olayı

1. Dikkat çekme
2. Hedeften haberdar etme
3. Ön öğrenmeleri hatırlatma
4. Uyarıcı materyali sunma
5. Öğrenme rehberliği sağlama
6. Performansı ortaya çıkarma
7. Dönüt verme
8. Performansı değerlendirme
9. Kalıcılığı ve transferi sağlama

### Keller'in ARCS motivasyon modeli

| Bileşen | Soru | Strateji örneği |
|---|---|---|
| Dikkat (Attention) | İlgi nasıl uyandırılır? | Şaşırtıcı soru, kısa video, merak |
| İlgi / uygunluk (Relevance) | Konu öğrencinin ne işine yarar? | Günlük yaşam ve meslek bağlantısı |
| Güven (Confidence) | Öğrenci başarabileceğine inanıyor mu? | Açık ölçütler, kolaydan zora görevler |
| Doyum (Satisfaction) | Öğrenci sonuçtan memnun mu? | Öğrendiğini kullanma fırsatı, takdir |

Dick ve Carey modeli ise sistem yaklaşımına dayanan, hedeflerin belirlenmesinden düzey belirleyici değerlendirmeye kadar ayrıntılı adımlar içeren bir başka tanınmış öğretim tasarımı modelidir; Kemp modeli öğelerin esnek ve döngüsel sırayla ele alınmasını vurgular.

:::ornek Örnek 6 — hedef yazımı (ABCD)
"Bilişim teknolojileri dersi 8. sınıf öğrencileri, bir elektronik tablo programında verilen not listesini kullanarak, her öğrencinin ortalamasını hesaplar." hedef ifadesiyle ilgili hangisi doğrudur?
A) Hedef kitle belirtilmemiştir.
B) Davranış gözlenebilir değildir.
C) Koşul belirtilmemiştir.
D) Ölçüt (derece) belirtilmemiştir.
E) ABCD öğelerinin tümü eksiksiz yer almaktadır.
---
**Doğru cevap: D.** Hedef kitle (8. sınıf öğrencileri), koşul (elektronik tablo programında, verilen not listesini kullanarak) ve gözlenebilir davranış (ortalamayı hesaplar) vardır. Davranışın hangi düzeyde başarılı sayılacağı (örneğin "formül kullanarak ve hatasız") belirtilmemiştir.
:::

**Sınav ipucu:** ADDIE'de "storyboard" tasarım, "pilot deneme" geliştirme aşamasıdır; ASSURE'de "katılım ve dönüt" R, "önizleme ve hazırlık" U aşamasıdır.

## 6. Çoklu Ortam Tasarımı ve Teknoloji Entegrasyonu

### Bilişsel yük kuramı

Sweller'in kuramına göre çalışma belleğinin kapasitesi sınırlıdır.

| Yük türü | Kaynağı | Tasarımcının hedefi |
|---|---|---|
| İçsel | Konunun doğal karmaşıklığı ve öğelerin etkileşimi | Ön bilgiyle ve parçalayarak yönetmek |
| Dışsal | Kötü öğretim tasarımı (dağınık sayfa, gereksiz öğe) | En aza indirmek |
| Etkili (germane) | Şema oluşturmaya harcanan verimli çaba | Desteklemek |

### Mayer'in çoklu ortam ilkeleri (seçme)

| İlke | Öneri |
|---|---|
| Çoklu ortam | Sözcük ve görsel birlikte, yalnız sözcükten iyidir |
| Tutarlılık (coherence) | İlgisiz metin, ses, müzik ve görseller çıkarılmalı |
| İşaretleme (signaling) | Önemli bilgiler vurgulanmalı (ok, renk, başlık) |
| Artıklık (redundancy) | Görsel + sesli anlatıma aynı metni ekranda eklemek gereksizdir |
| Mekânsal yakınlık | İlgili metin ve görsel ekranda yakın olmalı |
| Zamansal yakınlık | İlgili anlatım ve görsel aynı anda sunulmalı |
| Bölümleme | Karmaşık içerik öğrencinin denetlediği parçalara ayrılmalı |
| Ön eğitim | Temel kavramlar önceden tanıtılmalı |
| Kipler (modality) | Görsel, ekran metni yerine sesli anlatımla desteklenmeli |
| Kişiselleştirme | Resmî yerine sohbet havasında dil |

### TPACK

Mishra ve Koehler'in çerçevesi, Shulman'ın pedagojik alan bilgisi kavramına teknolojiyi ekler. Üç temel bilgi alanı (teknoloji, pedagoji, alan) ve kesişimleri vardır. Etkili teknoloji entegrasyonu, üçünün kesişimindeki **teknolojik pedagojik alan bilgisini** gerektirir: Belirli bir içeriğin, belirli bir öğretim yaklaşımıyla ve uygun teknolojiyle nasıl öğretileceğini bilmek.

### SAMR

Puentedura'nın modeli teknoloji kullanımını dört düzeyde sınıflar:

| Düzey | Tanım | Örnek |
|---|---|---|
| Yer değiştirme (Substitution) | Teknoloji araç yerine geçer, işlev değişmez | Kâğıt yerine kelime işlemcide yazma |
| Genişletme (Augmentation) | İşlevsel iyileşme vardır | Yazım denetimi ve kelime sayacı kullanma |
| Değişiklik (Modification) | Görev önemli ölçüde yeniden tasarlanır | Ortak belge üzerinde eşzamanlı yazma ve akran yorumu |
| Yeniden tanımlama (Redefinition) | Teknoloji olmadan düşünülemeyecek yeni görev | Başka ülkedeki okulla ortak dijital proje ve video konferans |

İlk iki düzey **geliştirme**, son iki düzey **dönüştürme** olarak gruplanır.

:::ornek Örnek 7 — çoklu ortam ilkesi
Bir öğretmen, TCP üçlü el sıkışmasını anlatan animasyonunda adımları sesli olarak anlatmakta ve aynı anda bu anlatımın tam metnini ekranın altına yazdırmaktadır. Öğrencilerin animasyonu izlerken zorlandığı gözlenmiştir. Mayer'in ilkelerine göre öğretmen ne yapmalıdır?
A) Ekran metnini kaldırıp animasyonu sesli anlatımla sunmalıdır (artıklık ilkesi).
B) Sesli anlatımı kaldırıp yalnız ekran metnini bırakmalıdır.
C) Animasyona arka plan müziği eklemelidir.
D) Animasyonu tek ve uzun bir video olarak, durdurma seçeneği olmadan sunmalıdır.
E) Animasyonu kaldırıp yalnız sesli anlatım kullanmalıdır.
---
**Doğru cevap: A.** Animasyon, sesli anlatım ve aynı içerikli ekran metni birlikte sunulduğunda öğrenci hem animasyonu hem metni görsel kanaldan izlemeye çalışır; bu dışsal yük oluşturur (artıklık ilkesi). Sesli anlatım kalmalı, ekran metni kaldırılmalıdır. B kipler ilkesine, C tutarlılık ilkesine, D bölümleme ilkesine aykırıdır; E çoklu ortam ilkesine aykırıdır.
:::

**Sınav ipucu:** "Müzik ve süs" → tutarlılık; "aynı metin hem seste hem ekranda" → artıklık; "ekran metni yerine ses" → kipler; "öğrenci kendi hızında ilerlesin" → bölümleme.

## 7. Ölçme ve Değerlendirme

Bilişim derslerinde bilgi kadar beceri ve süreç de önemlidir; bu nedenle geleneksel testler tamamlayıcı araçlarla desteklenir.

- **Dereceli puanlama anahtarı (rubrik):** Ürün ya da performansı ölçütlere ve düzeylere göre değerlendirir. **Analitik** rubrik her ölçütü ayrı puanlar ve ayrıntılı dönüt verir; **bütüncül** rubrik ürünü tek bir genel puanla değerlendirir.
- **Kontrol listesi:** Davranışın varlığını ya da yokluğunu (evet/hayır) işaretler.
- **Dereceleme ölçeği:** Davranışın düzeyini (her zaman, bazen, hiçbir zaman) belirler.
- **Elektronik ürün dosyası (e-portfolyo):** Öğrencinin süreçteki çalışmaları ve öz yansıtmaları; gelişimi gösterir.
- **Öz ve akran değerlendirme:** Öğrencinin kendi ve arkadaşlarının çalışmasını ölçütlere göre değerlendirmesi; üst bilişi destekler.
- **Performans görevi ve proje:** Gerçek yaşama yakın bir görevle becerinin ortaya konması.

**Biçimlendirici değerlendirme** öğrenme sürecinde eksikleri belirleyip dönüt vermeye, **düzey belirleyici (özetleyici) değerlendirme** süreç sonunda başarıyı belirlemeye, **tanıma (tanılayıcı) değerlendirme** ise öğretim öncesinde ön bilgiyi ve öğrenme güçlüklerini belirlemeye yöneliktir.

## 8. Bilişim Etiği ve Dijital Vatandaşlık

### Mason'ın PAPA çerçevesi

| Başlık | Soru |
|---|---|
| Gizlilik (Privacy) | Kişi hangi bilgisini kimlerle paylaşmak zorundadır? |
| Doğruluk (Accuracy) | Bilginin doğruluğundan kim sorumludur? |
| Mülkiyet (Property) | Bilginin sahibi kimdir, kullanım bedeli nedir? |
| Erişim (Accessibility) | Kim hangi bilgiye hangi koşullarla erişebilir? |

### Fikrî mülkiyet, lisanslar ve intihal

Bilgisayar programları fikir ve sanat eseri olarak korunur. **İntihal**, başkasının eserini ya da kodunu kaynak göstermeden kendi eseri gibi sunmaktır. **Korsan yazılım** lisanssız kopyalama ve kullanımdır.

| Yazılım türü | Özellik |
|---|---|
| Ticari (özel mülk) | Lisansla kullanım hakkı satın alınır; kaynak kodu genellikle kapalı |
| Paylaşılan (shareware) | Deneme sürümü; süre ya da özellik sınırlı, sonra ücret |
| Ücretsiz (freeware) | Ücretsiz; kaynak kodu açık olmak zorunda değil |
| Açık kaynak | Kaynak kodu erişilebilir; lisansa göre değiştirilip dağıtılabilir (GPL, MIT vb.) |
| Kamu malı | Telif hakları kullanılmaz; serbestçe kullanılabilir |

**Creative Commons** lisans öğeleri:

- **BY (Atıf):** Eser sahibinin adı belirtilmeli.
- **NC (Gayri ticari):** Ticari amaçla kullanılamaz.
- **ND (Türetilemez):** Değiştirilemez, uyarlanamaz.
- **SA (Aynı lisansla paylaş):** Uyarlamalar aynı lisansla paylaşılmalı.

ND ile SA birlikte kullanılmaz; çünkü türetmeye izin verilmeyen eserin uyarlaması olamaz. **CC0** ise eser sahibinin haklarından olabildiğince vazgeçtiğini gösterir.

:::ornek Örnek 8 — lisans yorumu
Bir öğretmen CC BY-SA lisanslı bir ders sunumunu indirip kendi sınıfına göre yeni örnekler ekleyerek güncellemiş ve okul web sitesinde paylaşmak istiyor. Öğretmenin uyması gereken koşullar hangisinde doğru verilmiştir?
A) Hiçbir koşul yoktur; eser serbestçe kullanılabilir.
B) Eserde değişiklik yapamaz.
C) Asıl eser sahibine atıf yapmalı ve uyarladığı sunumu aynı (CC BY-SA) lisansla paylaşmalıdır.
D) Atıf yapmasına gerek yoktur, ancak ticari kullanım yasaktır.
E) Uyarlamayı yalnızca ücretli olarak paylaşabilir.
---
**Doğru cevap: C.** BY atıf zorunluluğu, SA ise uyarlamanın aynı lisansla paylaşılması koşulunu getirir. Lisansta ND olmadığı için değiştirme serbesttir; NC olmadığı için ticari kullanım da yasak değildir, ancak D atıf zorunluluğunu yok saydığı için yanlıştır.
:::

### Dijital vatandaşlık

Ribble'ın dijital vatandaşlık öğeleri:

| Öğe | Kapsam |
|---|---|
| Dijital erişim | Teknolojiye eşit erişim; dijital uçurumun azaltılması |
| Dijital ticaret | Güvenli çevrim içi alışveriş |
| Dijital iletişim | Uygun iletişim aracı ve dilin seçimi |
| Dijital okuryazarlık | Teknolojiyi ve bilgiyi etkili kullanma, bilgiyi sorgulama |
| Dijital görgü (etik) | Netiket, saygılı çevrim içi davranış |
| Dijital hukuk | Yasalara uygun kullanım; korsan, yasa dışı içerik |
| Dijital haklar ve sorumluluklar | İfade özgürlüğü, gizlilik hakkı ve sorumluluklar |
| Dijital sağlık ve esenlik | Ergonomi, göz sağlığı, bağımlılık, ekran süresi |
| Dijital güvenlik | Parola, virüs koruması, yedekleme, kişisel veri koruma |

**Dijital ayak izi** çevrim içi etkinliklerin bıraktığı kalıcı izlerdir; etkin (bilerek paylaşılan) ve edilgen (haberimiz olmadan toplanan) olarak ayrılır. **Siber zorbalık** dijital araçlarla tekrarlı biçimde birine zarar verme, aşağılama, dışlamadır; mağdura kanıtları saklama, karşılık vermeme, engelleme, bildirme ve güvenilir bir yetişkinden destek alma önerilir. **Dijital uçurum**, bireyler ve toplumlar arasında teknolojiye erişim ve kullanım becerisindeki eşitsizliktir.

Okullarda öğrencilere ait kişisel veriler 6698 sayılı Kişisel Verilerin Korunması Kanunu kapsamında korunur; öğretmen öğrenci fotoğraflarını ve bilgilerini paylaşırken bu yükümlülükleri göz önünde bulundurmalıdır.

:::ornek Örnek 9 — öncüllü soru
Bir bilişim teknolojileri öğretmeni dijital vatandaşlık haftası için şu etkinlikleri planlıyor:

I. Öğrencilerin bir haftalık ekran sürelerini kaydedip duruş ve göz sağlığı önerileri hazırlaması

II. Haber sitelerindeki bir iddianın doğruluğunu farklı kaynaklardan sınama çalışması

III. Okul forumunda saygılı yorum yazma kurallarının belirlenmesi

Bu etkinlikler sırasıyla Ribble'ın hangi dijital vatandaşlık öğeleriyle en çok ilişkilidir?
A) Dijital sağlık ve esenlik – dijital okuryazarlık – dijital görgü
B) Dijital güvenlik – dijital hukuk – dijital iletişim
C) Dijital erişim – dijital okuryazarlık – dijital ticaret
D) Dijital sağlık ve esenlik – dijital ticaret – dijital hukuk
E) Dijital haklar – dijital güvenlik – dijital görgü
---
**Doğru cevap: A.** Ekran süresi, duruş ve göz sağlığı dijital sağlık ve esenliktir. Bilgiyi sorgulayıp doğrulamak dijital okuryazarlığın temel boyutudur. Çevrim içi saygılı davranış kuralları dijital görgü (netiket) kapsamındadır.
:::

:::dikkat Sık yapılan hata
"İnternette herkese açık olan her içerik serbestçe kullanılabilir" düşüncesi yanlıştır. Bir eserin erişilebilir olması kullanım izni anlamına gelmez; lisans koşullarına bakılmalıdır. Benzer biçimde "ücretsiz yazılım = açık kaynak" eşitliği de yanlıştır: Ücretsiz bir yazılımın kaynak kodu kapalı olabilir.
:::

:::dikkat Model karışıklığı
ADDIE genel bir öğretim tasarımı çerçevesidir ve "Uygulama" (Implementation) aşaması içerir. ASSURE ise sınıf içi medya planlamasına yöneliktir ve "U" harfi "Utilize" (kullan) anlamına gelir. ARCS bir öğretim tasarımı değil, motivasyon tasarımı modelidir. SAMR teknoloji kullanım düzeyini, TPACK öğretmen bilgisini anlatır.
:::

## 9. Özet Tablo

| Kavram | Anahtar bilgi |
|---|---|
| Bilgi işlemsel düşünme | Ayrıştırma, örüntü tanıma, soyutlama, algoritma |
| Fişsiz etkinlik | Bilgisayarsız kavram öğretimi |
| Eşli programlama | Sürücü + gözlemci, roller değişir |
| Eğitsel yazılım | Alıştırma, öğretici, benzetim, oyun |
| ADDIE | Analiz, tasarım, geliştirme, uygulama, değerlendirme |
| ASSURE | A-S-S-U-R-E; hedefler ABCD |
| ARCS | Dikkat, ilgi, güven, doyum |
| Mayer | Tutarlılık, artıklık, kipler, işaretleme |
| SAMR / TPACK | Kullanım düzeyi / öğretmen bilgisi |
| Etik | PAPA; CC lisansları; dijital vatandaşlık |

:::akilda Akılda kalsın
- Soyutlama "at", ayrıştırma "böl", örüntü tanıma "benzet", algoritma "sırala".
- Oyunlaştırmada oyun yok, oyun öğesi var.
- ADDIE'de storyboard tasarımda, pilot deneme geliştirmede.
- ASSURE'de U "kullan", R "katılımı sağla".
- ND türetme yasağıdır; SA türetileni aynı lisansla paylaştırır.
:::

## 10. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık karşılaşılan soru tipleri

1. **Senaryodan kavram bulma:** Öğretmen davranışından bilgi işlemsel düşünme bileşeni, yöntem, ASSURE/ADDIE aşaması, Gagné olayı ya da ARCS bileşeni çıkarma.
2. **Model-kuramcı eşleştirme:** ASSURE – Heinich ve arkadaşları; ARCS – Keller; TPACK – Mishra ve Koehler; SAMR – Puentedura; bilişsel yük – Sweller; çoklu ortam ilkeleri – Mayer; bilgi işlemsel düşünme – Wing.
3. **Hedef yazımı:** ABCD öğelerinden eksik olanı bulma.
4. **Materyal tasarımı:** Kusurlu bir materyalin hangi çoklu ortam ilkesine göre düzeltileceği.
5. **Yazılım ve lisans:** Yazılım türü ve lisans koşulu yorumlama.
6. **Etik vakalar:** Siber zorbalık, intihal, kişisel veri, dijital ayak izi senaryoları; "hangisi uygun değildir" soruları.

### Çözüm stratejileri

- Senaryo sorularında öğretmenin yaptığı eylemin fiilini bulun (çözümledi, seçti, hazırladı, katılım sağladı) ve modeldeki aşama adıyla eşleştirin.
- Model sorularında aşamaların sırasını harflerden hatırlayın (ADDIE, ASSURE, ARCS).
- Mayer ilkelerinde "ne eklenmiş, ne çıkarılmalı" sorusunu sorun.
- Etik sorularında en güvenli ve yasal davranışı seçin; "karşılık verme", "izin almadan paylaşma" gibi seçenekler çoğunlukla yanlıştır.

:::dayanak Kaynak ve dayanak
Bu anlatım, ÖABT Bilişim Teknolojileri Öğretmenliği alan eğitimi kapsamı ile MEB Bilişim Teknolojileri ve Yazılım dersi öğretim programının bilgi işlemsel düşünme, problem çözme ve programlama, etik ve güvenlik alanları göz önünde bulundurularak; Wing'in bilgi işlemsel düşünme yaklaşımı, Heinich ve arkadaşlarının ASSURE modeli, Gagné'nin öğretim olayları, Keller'in ARCS modeli, Mayer'in çoklu ortam öğrenme ilkeleri, Sweller'in bilişsel yük kuramı, Mishra ve Koehler'in TPACK çerçevesi, Puentedura'nın SAMR modeli, Mason'ın PAPA çerçevesi ve Ribble'ın dijital vatandaşlık öğeleri gibi alanyazında yaygın kabul gören çalışmalar doğrultusunda özgün olarak hazırlanmıştır. Bileşen ve aşamaların adları ile sayıları kaynaklara göre farklılık gösterebilir. Kişisel verilere ilişkin bilgi 6698 sayılı Kanun'un konusuyla sınırlıdır.
:::
