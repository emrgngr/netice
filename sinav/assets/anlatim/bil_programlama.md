:::bilgi Bu konuda neler öğreneceksiniz?
- Algoritma kavramı, özellikleri ve gösterim biçimleri (doğal dil, sözde kod, akış şeması)
- Değişkenler, veri türleri, operatörler ve işlem önceliği
- Sıralı, seçimli ve tekrarlı kontrol yapıları; break ve continue
- Tek ve iki boyutlu diziler, adres hesabı
- Fonksiyonlar, parametre aktarımı, kapsam ve özyineleme
- Nesne yönelimli programlamanın temel kavramları
- Derleyici-yorumlayıcı, programlama paradigmaları ve hata türleri
- Sınavın en sevdiği soru tipi: kod izleme (trace) teknikleri
:::

## 1. Algoritma Kavramı ve Gösterim Biçimleri

**Algoritma**, bir problemi çözmek ya da bir işi yapmak için izlenecek, sonlu sayıda, açık ve sıralı adımlar dizisidir. Kelime, 9. yüzyıl matematikçisi el-Hârizmî'nin adından gelir. Algoritma bir programlama diline bağlı değildir; aynı algoritma Python, Java ya da C ile kodlanabilir.

İyi bir algoritmanın taşıması beklenen özellikler:

| Özellik | Anlamı |
|---|---|
| Sonluluk | Sonlu sayıda adımda biter |
| Belirlilik | Her adım açık, tek anlamlıdır |
| Giriş | Sıfır ya da daha fazla girdi alır |
| Çıkış | En az bir sonuç üretir |
| Etkinlik | Her adım uygulanabilir, temel işlemlerden oluşur |

### Gösterim biçimleri

1. **Doğal dil:** Adımlar günlük dille yazılır; kolaydır ama belirsizliğe açıktır.
2. **Sözde kod (pseudocode):** Programlama diline benzeyen ama söz dizimi kurallarına bağlı olmayan yarı biçimsel anlatım. Sınav sorularındaki kod parçalarının çoğu sözde koddur.
3. **Akış şeması:** Standart sembollerle görsel gösterim.

| Sembol | Kullanım |
|---|---|
| Yuvarlatılmış dikdörtgen (elips) | Başla / Bitir |
| Paralelkenar | Giriş / Çıkış (oku, yaz) |
| Dikdörtgen | İşlem, atama |
| Eşkenar dörtgen | Karar (koşul) |
| Küçük daire | Bağlantı noktası |
| Ok | Akış yönü |

Akış şemasında döngü, karar sembolünden geriye, daha önceki bir adıma dönen okla anlaşılır. Akış şeması sorularında genellikle "çıktı nedir?" ya da "boş bırakılan karar kutusuna hangi koşul yazılmalıdır?" sorulur.

:::ornek Örnek 1 — akış şeması yorumu
Bir akış şemasında sırasıyla şu adımlar vardır: Başla → N'yi oku → S ← 0, K ← 1 → [karar kutusu] → evet ise S ← S + K, K ← K + 1 ve karar kutusuna geri dön; hayır ise S'yi yaz → Bitir. Şemanın 1'den N'ye kadar olan sayıların toplamını doğru hesaplaması için karar kutusuna hangi koşul yazılmalıdır?
A) K < N
B) K ≤ N
C) K > N
D) S ≤ N
E) K = N
---
**Doğru cevap: B.** K, 1'den başlar ve her turda S'ye eklenip artırılır. N'nin de toplama girmesi için K = N iken döngü bir kez daha dönmelidir; bu nedenle koşul K ≤ N olmalıdır. K < N, N'yi toplamaz (bir eksik hata). K > N ve K = N ile döngü hiç dönmez ya da yalnız bir kez döner. S ≤ N koşulu toplamı değil sayacı denetlemesi gereken yerde yanlış değişkeni kullanır.
:::

**Sınav ipucu:** Döngü sınırlarında "bir eksik / bir fazla" hatası (off-by-one) en sık çeldiricidir; sınır değerini (K = N) ayrıca deneyin.

## 2. Değişkenler, Veri Türleri ve Operatörler

**Değişken**, programın çalışması sırasında değer tutan, adı ve türü olan bellek alanıdır. **Sabit** ise değeri değiştirilemeyen addır. Değişken adları rakamla başlayamaz, boşluk içeremez ve dilin ayrılmış sözcükleri (if, while gibi) olamaz.

Temel veri türleri: tam sayı (int), ondalıklı sayı (float/double), karakter (char), metin (string), mantıksal (boolean: doğru/yanlış). **Statik tipli** dillerde (C, Java) değişkenin türü derleme zamanında belirlenir; **dinamik tipli** dillerde (Python, JavaScript) tür çalışma zamanında değere göre belirlenir. **Tür dönüşümü** örtük (int → double) ya da açık (double → int, kesir atılır) olabilir.

### Operatörler ve öncelik

| Grup | Operatörler |
|---|---|
| Aritmetik | +, −, ×, /, mod (kalan), div (tam bölüm), üs |
| İlişkisel | =, ≠, <, >, ≤, ≥ |
| Mantıksal | DEĞİL, VE, VEYA |
| Atama | ← (sözde kodda), = (çoğu dilde) |

Genel öncelik sırası: parantez → üs → çarpma, bölme, mod → toplama, çıkarma → ilişkisel → DEĞİL → VE → VEYA. Örneğin 2 + 3 × 4 = 14; (2 + 3) × 4 = 20.

**mod ve div:** 17 mod 5 = 2, 17 div 5 = 3. Bir sayının çift olup olmadığı "n mod 2 = 0" ile, son basamağı "n mod 10" ile, son basamağı atılmış hâli "n div 10" ile bulunur. Basamak işlemleri sınavlarda çok sık sorulur.

**Kısa devre değerlendirme:** VE işleminde ilk koşul yanlışsa sonuç yanlıştır, ikinci koşula bakılmaz; VEYA işleminde ilk koşul doğruysa sonuç doğrudur. Bu, "x ≠ 0 VE 10 / x > 1" gibi ifadelerde sıfıra bölme hatasını önler.

:::ornek Örnek 2 — ifade değerlendirme
a = 7, b = 2 için (a mod b) + (a div b) × b ifadesinin değeri ve a / b işleminin tam sayı türünde tutulduğunda değeri sırasıyla nedir?
A) 7 ve 3
B) 8 ve 3,5
C) 7 ve 3,5
D) 4 ve 3
E) 9 ve 4
---
**Doğru cevap: A.** a mod b = 1; a div b = 3; 3 × 2 = 6; 1 + 6 = 7. Bu sonuç rastlantı değildir: Her tam sayı için a = (a div b) × b + (a mod b) özdeşliği geçerlidir (bölme algoritması). 7 / 2 = 3,5'tir ama tam sayı türüne atandığında kesir atılır ve 3 olur. E, yukarı yuvarlama varsayımından doğar.
:::

**Sınav ipucu:** Bölme sorusunda değişken türüne dikkat edin; tam sayı bölmesi kesri atar, yuvarlamaz.

## 3. Kontrol Yapıları

Böhm ve Jacopini'nin yapısal programlama sonucuna göre her algoritma yalnızca üç yapıyla kurulabilir: **sıralı, seçimli, tekrarlı**.

### Seçim yapıları

- **if:** Koşul doğruysa bloğu çalıştırır.
- **if-else:** İki yoldan birini seçer.
- **if-else if-else:** Birden çok koşulu sırayla dener; ilk doğru olan çalışır, gerisine bakılmaz.
- **switch-case:** Bir değişkenin belirli değerlerine göre dallanma; birçok dilde case sonunda break unutulursa sonraki case'ler de çalışır (fall-through).

Örnek: Not değerlendirmesi

| Satır | Kod |
|---|---|
| 1 | eğer not ≥ 85 ise yaz "pekiyi" |
| 2 | değilse eğer not ≥ 70 ise yaz "iyi" |
| 3 | değilse yaz "geliştirilmeli" |

not = 90 için yalnız "pekiyi" yazılır; ikinci koşul da doğru olduğu hâlde denetlenmez. Koşulların sırası ters yazılsaydı (önce ≥ 70) 90 alan öğrenci "iyi" alırdı. Bu tür **koşul sırası hataları** sorularda sık kullanılır.

### Döngüler

| Döngü | Denetim | En az çalışma |
|---|---|---|
| for | Başta, sayaçlı | 0 |
| while | Başta | 0 |
| do-while (repeat-until) | Sonda | 1 |

- **break:** Döngüyü tümüyle bitirir.
- **continue:** O turun kalanını atlar, bir sonraki tura geçer.
- **Sonsuz döngü:** Koşulu hiç yanlış olmayan döngü; çoğunlukla sayacın güncellenmesi unutulduğunda oluşur.

İç içe döngülerde dış döngünün her turu için iç döngü baştan sona çalışır. Dış döngü n, iç döngü m kez dönerse içteki işlem n × m kez yapılır. İç döngü dış döngünün değişkenine bağlıysa (j = i … n) toplam n(n + 1)/2 olur.

:::ornek Örnek 3 — kod izleme (trace)

| Satır | Kod |
|---|---|
| 1 | s ← 0 |
| 2 | i ← 10 |
| 3 | i > 0 olduğu sürece: |
| 4 | → eğer i mod 3 = 0 ise s ← s + i |
| 5 | → i ← i − 2 |
| 6 | yaz s |

Çıktı nedir?

A) 18
B) 6
C) 30
D) 12
E) 0
---
**Doğru cevap: B.** İzleme tablosu: i = 10 (3'e bölünmez), i = 8 (bölünmez), i = 6 (bölünür, s = 6), i = 4 (bölünmez), i = 2 (bölünmez), i = 0 → döngü biter. s = 6. 18, 3'ün katlarının (3, 6, 9) toplamıdır ama i yalnız çift değerler aldığı için 3 ve 9'a hiç uğramaz. 30, i'nin tüm değerlerinin toplamıdır.
:::

### İzleme tablosu tekniği

Kod izleme sorularında her değişken için bir sütun, her tur için bir satır açmak hata riskini büyük ölçüde azaltır:

| Tur | i | i mod 3 | s |
|---|---|---|---|
| 1 | 10 | 1 | 0 |
| 2 | 8 | 2 | 0 |
| 3 | 6 | 0 | 6 |
| 4 | 4 | 1 | 6 |
| 5 | 2 | 2 | 6 |

:::ornek Örnek 4 — break ve continue

| Satır | Kod |
|---|---|
| 1 | i 1'den 10'a kadar: |
| 2 | → eğer i mod 4 = 0 ise sonraki tura geç |
| 3 | → eğer i > 6 ise döngüden çık |
| 4 | → yaz i |

Ekrana kaç sayı yazılır?

A) 4
B) 5
C) 6
D) 7
E) 8
---
**Doğru cevap: B.** i = 1, 2, 3 yazılır. i = 4 atlanır (continue). i = 5, 6 yazılır. i = 7: 4'e bölünmez, 7 > 6 olduğundan döngüden çıkılır. Yazılanlar 1, 2, 3, 5, 6 → 5 sayı. 8'i atlanacak sayı sanıp devam etmek ya da break'i continue gibi yorumlamak 6–7 gibi sonuçlar doğurur.
:::

**Sınav ipucu:** İzleme sorularında her turda önce koşulu, sonra güncellemeyi yazın; döngünün çıkış anındaki değişken değeri sık sorulur.

## 4. Diziler

**Dizi**, aynı türden elemanları ortak bir ad altında, bellekte bitişik biçimde ve indeksle erişilerek tutan veri yapısıdır. Çoğu dilde indeks 0'dan başlar: n elemanlı dizinin indeksleri 0 … n − 1'dir. Diziye indeksle erişim sabit zamanlıdır, çünkü adres doğrudan hesaplanır: adres(A[i]) = taban + i × eleman boyutu.

Dizilerle yapılan tipik işlemler: toplam ve ortalama bulma, en büyük/en küçük elemanı bulma, sayma (koşulu sağlayanlar), ters çevirme, arama ve sıralama (veri yapıları konusunda ayrıntılı).

Ters çevirme algoritması (n elemanlı A için):

| Satır | Kod |
|---|---|
| 1 | i 0'dan (n div 2) − 1'e kadar: |
| 2 | → geçici ← A[i] |
| 3 | → A[i] ← A[n − 1 − i] |
| 4 | → A[n − 1 − i] ← geçici |

Döngü yalnızca dizinin yarısına kadar döner; sonuna kadar dönseydi elemanlar iki kez yer değiştirip eski hâline gelirdi. Bu, sınavlarda sevilen bir tuzaktır.

### İki boyutlu diziler

M[satır][sütun] biçiminde tablo yapısıdır. Bellekte tek boyutlu olarak saklanır:

- **Satır öncelikli** (C, Java, Python'daki listeler): adres(M[i][j]) = taban + (i × sütun sayısı + j) × boyut
- **Sütun öncelikli** (Fortran, MATLAB): adres(M[i][j]) = taban + (j × satır sayısı + i) × boyut

:::ornek Örnek 5 — dizi ve adres hesabı
4 satır, 5 sütunlu bir tam sayı matrisi satır öncelikli olarak saklanmakta, her eleman 2 bayt yer kaplamaktadır. M[0][0]'ın adresi 500 olduğuna göre (indeksler 0'dan başlar) M[3][2]'nin adresi kaçtır?
A) 517
B) 522
C) 528
D) 534
E) 540
---
**Doğru cevap: D.** Önündeki eleman sayısı = 3 × 5 + 2 = 17. Adres = 500 + 17 × 2 = 534. 517, boyutla çarpmayı unutmaktan; 522, sütun öncelikli formülü (2 × 4 + 3 = 11) kullanmaktan doğar. Formülde satır indeksi her zaman satırdaki eleman sayısıyla (sütun sayısı) çarpılır.
:::

## 5. Fonksiyonlar ve Özyineleme

**Fonksiyon (alt program)**, belirli bir görevi yapan, adı olan ve tekrar kullanılabilen kod bloğudur. Değer döndürmeyen alt programlara bazı dillerde **yordam (procedure)** denir. Fonksiyonlar modülerliği, okunabilirliği ve yeniden kullanımı artırır.

### Parametre aktarımı

- **Değerle aktarım (call by value):** Argümanın kopyası gönderilir; fonksiyon içindeki değişiklik dışarıyı etkilemez.
- **Başvuruyla aktarım (call by reference):** Argümanın adresi gönderilir; fonksiyon asıl değişkeni değiştirir. C'de işaretçiler, C++'ta & başvuruları, C#'ta ref anahtar sözcüğü bu amaçla kullanılır.

**Kapsam (scope):** Fonksiyon içinde tanımlanan **yerel değişken** yalnız o fonksiyonda geçerlidir ve fonksiyon bitince yok olur. **Genel (global) değişken** programın her yerinden erişilebilir. Yerel değişken genel değişkenle aynı adı taşıyorsa fonksiyon içinde yerel olan geçerlidir (gölgeleme).

### Özyineleme (recursion)

Bir fonksiyonun kendini çağırmasıdır. İki parçası olmalıdır:

1. **Temel durum:** Özyinelemenin durduğu, doğrudan sonuç döndüren koşul.
2. **Özyinelemeli adım:** Problemi küçültüp fonksiyonu yeniden çağıran adım.

Faktöriyel: fakt(n) = 1 (n ≤ 1 ise), değilse n × fakt(n − 1). fakt(4) = 4 × fakt(3) = 4 × 3 × fakt(2) = 4 × 3 × 2 × fakt(1) = 24.

Her çağrı **çağrı yığınına** bir çerçeve ekler; temel durum yoksa ya da hiç ulaşılamıyorsa yığın taşar (stack overflow). Özyineleme kısa ve okunabilir çözümler sağlar ama bellek ve zaman maliyeti döngüden fazla olabilir. Saf özyinelemeli Fibonacci aynı alt problemleri tekrar tekrar hesapladığı için üstel zaman alır; bu sorun sonuçları saklayarak (memoization) ya da döngüyle çözülür.

:::ornek Örnek 6 — özyineleme izleme

| Satır | Kod |
|---|---|
| 1 | fonksiyon f(n): |
| 2 | → eğer n = 0 ise döndür 1 |
| 3 | → döndür 2 × f(n − 1) |
| 4 | fonksiyon g(n): |
| 5 | → eğer n < 10 ise döndür n |
| 6 | → döndür g(n div 10) |

f(5) + g(3825) değeri kaçtır?

A) 33
B) 35
C) 37
D) 10
E) 40
---
**Doğru cevap: B.** f(n), 2ⁿ hesaplar: f(5) = 32. g(n) sayının son basamağını atarak tek basamağa iner ve ilk basamağı döndürür: g(3825) → g(382) → g(38) → g(3) = 3. Toplam 32 + 3 = 35. 37, g'nin son basamağı (5) döndürdüğünü sanmaktan doğar. f'nin 2ⁿ hesapladığını görmek için f(1) = 2, f(2) = 4 gibi küçük değerler denenebilir.
:::

:::dikkat Sık yapılan hata
Özyineleme izlemede çağrıların sonucu **geri dönüş sırasında** hesaplanır. Örneğin "yaz n; f(n − 1)" ile "f(n − 1); yaz n" farklı çıktılar verir: İlki n, n − 1, … 1 diye geri sayar; ikincisinde yazma işlemi alt çağrılar bittikten sonra yapıldığından 1, 2, … n diye ileri sayar. Yazma komutunun özyinelemeli çağrıdan önce mi sonra mı olduğuna mutlaka bakın.
:::

**Sınav ipucu:** Özyinelemeli fonksiyonun neyi hesapladığını (faktöriyel, üs, basamak toplamı, EBOB) önce küçük bir değerle anlayın; sonra istenen değeri hesaplayın.

## 6. Nesne Yönelimli Programlama (NYP)

NYP, programı veri ve davranışı bir arada tutan **nesneler** üzerine kurar.

- **Sınıf:** Nesnelerin şablonu; alanlar (nitelikler) ve yöntemler (davranışlar) içerir.
- **Nesne:** Sınıfın bellekteki somut örneği. Ogrenci bir sınıfsa "Ayşe" nesnesi onun bir örneğidir.
- **Yapıcı (constructor):** Nesne oluşturulurken çalışan, ilk değer atayan yöntem. **Yıkıcı (destructor)** nesne yok edilirken çalışır.
- **Statik üye:** Nesneye değil sınıfa ait olup tüm nesnelerce paylaşılan alan ya da yöntem.

### Dört temel ilke

| İlke | Açıklama | Örnek |
|---|---|---|
| Kapsülleme | Veriyi gizleme, erişimi yöntemlerle denetleme | private bakiye + paraYatir() |
| Kalıtım | Alt sınıfın üst sınıfın özelliklerini devralması (is-a) | Ogretmen extends Personel |
| Çok biçimlilik | Aynı arayüzün farklı davranışlar göstermesi | ciz() her şekilde farklı çalışır |
| Soyutlama | Gereksiz ayrıntıyı gizleyip temel özelliği sunma | Soyut sınıf, arayüz |

**Erişim belirleyiciler:** private (yalnız sınıf), protected (sınıf ve alt sınıflar), public (herkes).

**Çok biçimlilik türleri:**
- *Aşırı yükleme (overloading):* Aynı sınıfta aynı ad, farklı parametre listesi. Derleme zamanında çözülür.
- *Geçersiz kılma (overriding):* Alt sınıfın üst sınıf yöntemini aynı imzayla yeniden yazması. Çalışma zamanında, nesnenin gerçek türüne göre çözülür (dinamik bağlama).

**Soyut sınıf** doğrudan örneklenemez; soyut (gövdesiz) ve somut yöntemleri birlikte içerebilir. **Arayüz (interface)** ise bir sözleşmedir; sınıf onu uygulayarak tüm yöntemlerini gerçeklemeyi taahhüt eder. Java ve C# sınıflarda çoklu kalıtıma izin vermez ama bir sınıf birden çok arayüzü uygulayabilir.

**Kalıtım mı kompozisyon mu?** "X bir Y'dir" cümlesi anlamlıysa kalıtım (Kedi bir Hayvandır), "X'in bir Y'si vardır" cümlesi anlamlıysa kompozisyon (Bilgisayarın bir işlemcisi vardır) uygundur.

:::ornek Örnek 7 — kavram eşleştirme
Aşağıdaki durum-kavram eşleştirmelerinden hangisi yanlıştır?
A) Hesap sınıfında bakiye alanının private tanımlanması – kapsülleme
B) Ogrenci ve Ogretmen sınıflarının Kisi sınıfından türetilmesi – kalıtım
C) Aynı sınıfta alanHesapla(r) ve alanHesapla(a, b) yöntemlerinin bulunması – aşırı yükleme
D) Kopek sınıfının Hayvan sınıfındaki sesCikar() yöntemini yeniden yazması – geçersiz kılma
E) Okul sınıfının Sinif nesnelerinden oluşan bir listeyi alan olarak tutması – kalıtım
---
**Doğru cevap: E.** Okul sınıflara sahiptir (has-a); bu kompozisyon ya da birleştirmedir. Okul bir Sinif türü değildir. Diğer eşleştirmeler doğrudur: private alan kapsülleme, ortak üst sınıftan türetme kalıtım, aynı sınıfta farklı imza aşırı yükleme, alt sınıfta aynı imzayla yeniden yazma geçersiz kılmadır.
:::

:::ornek Örnek 8 — öncüllü soru

I. Bir soyut sınıftan doğrudan nesne oluşturulamaz.

II. Geçersiz kılınan yöntemin hangi sürümünün çalışacağı değişkenin tanımlandığı türe göre derleme zamanında belirlenir.

III. protected alanlara alt sınıflardan erişilebilir.

Yukarıdakilerden hangileri doğrudur?

A) Yalnız I
B) Yalnız III
C) I ve II
D) I ve III
E) I, II ve III
---
**Doğru cevap: D.** I doğrudur. II yanlıştır: Geçersiz kılmada çalışacak yöntem, değişkenin bildirilen türüne değil, gösterdiği nesnenin gerçek türüne göre çalışma zamanında belirlenir (dinamik bağlama). Derleme zamanı seçimi aşırı yüklemeye özgüdür. III doğrudur.
:::

**Sınav ipucu:** Senaryoda "aynı sınıf + farklı parametre" görürseniz aşırı yükleme, "alt sınıf + aynı imza" görürseniz geçersiz kılma deyin.

## 7. Çeviriciler, Paradigmalar ve Hata Türleri

### Derleyici ve yorumlayıcı

| | Derleyici | Yorumlayıcı |
|---|---|---|
| Çeviri | Tüm programı bir kez | Satır satır, çalışırken |
| Çıktı | Çalıştırılabilir dosya | Ayrı dosya yok |
| Hız | Çalışma genellikle hızlı | Görece yavaş |
| Hata bildirimi | Derleme sonunda toplu | Hatalı satıra gelince |

Java ve C# karma yaklaşım kullanır: Kaynak kod ara koda (bytecode/IL) derlenir, sanal makine bu kodu yorumlar ya da anında derler (JIT). **Bağlayıcı (linker)** derlenmiş modülleri ve kütüphaneleri birleştirir; **yükleyici (loader)** programı belleğe yükler.

Dil düzeyleri: makine dili (0-1) → assembly (anımsatıcı komutlar; assembler ile çevrilir) → yüksek düzeyli diller.

### Paradigmalar

| Paradigma | Temel fikir | Örnek diller |
|---|---|---|
| Yordamsal (prosedürel) | Adım adım komutlar, fonksiyonlar | C, Pascal |
| Nesne yönelimli | Nesneler ve sınıflar | Java, C#, C++ |
| Fonksiyonel | Saf fonksiyonlar, değişmez veri | Haskell, Lisp |
| Mantıksal | Olgular ve kurallardan çıkarım | Prolog |
| Bildirimsel | Ne istendiğini söyleme | SQL, HTML (biçimleme) |

Python ve JavaScript birden çok paradigmayı destekleyen (çok paradigmalı) dillerdir.

### Hata türleri

- **Sözdizimi (syntax) hatası:** Dil kurallarına aykırılık (eksik parantez, yanlış yazılmış anahtar sözcük). Derleyici/yorumlayıcı bildirir.
- **Çalışma zamanı hatası:** Program çalışırken oluşur (sıfıra bölme, dizi sınırı aşımı, olmayan dosyayı açma). İstisna yakalama (try-catch) ile yönetilir.
- **Mantık hatası:** Program çalışır ama yanlış sonuç verir (yanlış formül, yanlış koşul). En zor bulunan hatadır; test ve izleme gerektirir.

:::ornek Örnek 9 — vaka: hata türü belirleme
Bir öğretmen öğrencilerinin yazdığı üç programı inceliyor. Birinci programda "whlie" yazıldığı için program hiç çalışmıyor. İkinci program kullanıcı payda olarak 0 girdiğinde aniden sonlanıyor. Üçüncü program dairenin alanını hesaplarken 2πr kullandığı için yanlış sonuç veriyor. Hata türleri sırasıyla hangisidir?
A) Mantık – sözdizimi – çalışma zamanı
B) Sözdizimi – çalışma zamanı – mantık
C) Çalışma zamanı – sözdizimi – mantık
D) Sözdizimi – mantık – çalışma zamanı
E) Sözdizimi – çalışma zamanı – sözdizimi
---
**Doğru cevap: B.** Yanlış yazılan anahtar sözcük sözdizimi hatasıdır. Sıfıra bölme yürütme sırasında ortaya çıkan çalışma zamanı hatasıdır. Alan için πr² yerine çevre formülü kullanmak programın çalışmasını engellemez ama sonucu bozar; bu mantık hatasıdır.
:::

:::dikkat Sık yapılan hata
"Derlenen program hatasızdır" düşüncesi yanlıştır. Derleme yalnızca sözdizimi (ve dile göre tür) hatalarını yakalar; çalışma zamanı ve mantık hataları derlenmiş programda da bulunabilir. Ayrıca Python gibi yorumlanan dillerde sözdizimi hataları da program çalıştırılmak istendiğinde bildirilir; "yorumlayıcı sözdizimi hatası bulmaz" ifadesi yanlıştır.
:::

**Sınav ipucu:** Vaka sorularında "hiç çalışmıyor" → sözdizimi, "çalışırken çöküyor" → çalışma zamanı, "çalışıyor ama yanlış" → mantık eşleştirmesini kullanın.

## 8. Özet Tablo

| Kavram | Anahtar bilgi |
|---|---|
| Akış şeması | Karar eşkenar dörtgen, G/Ç paralelkenar |
| Döngüler | do-while en az bir kez; break çık, continue atla |
| mod / div | Son basamak n mod 10; basamak atma n div 10 |
| İç içe döngü | n × m ya da n(n + 1)/2 |
| Dizi | 0 … n − 1; satır öncelikli adres formülü |
| Parametre | Değerle kopya, başvuruyla asıl değişken |
| Özyineleme | Temel durum şart; yoksa yığın taşması |
| NYP | Kapsülleme, kalıtım, çok biçimlilik, soyutlama |
| Hatalar | Sözdizimi, çalışma zamanı, mantık |

:::akilda Akılda kalsın
- Algoritma dile bağlı değildir; sonlu, belirli, uygulanabilir adımlardır.
- İzleme tablosu kurmadan kod sorusu çözmeyin.
- Özyinelemede yazma komutu çağrıdan önceyse geri, sonraysa ileri sayar.
- is-a kalıtım, has-a kompozisyon.
- Overloading derleme zamanı, overriding çalışma zamanı.
:::

## 9. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık karşılaşılan soru tipleri

1. **Kod izleme:** Döngü, koşul ve dizi içeren sözde kodun çıktısı. İzleme tablosu kurun.
2. **Eksik kodu tamamlama:** Akış şemasındaki karar kutusu ya da döngü sınırı. Seçenekleri sınır değerlerinde deneyin.
3. **Özyineleme:** Fonksiyonun ne hesapladığını bulma ve değer hesaplama.
4. **Adres hesabı:** Tek ve iki boyutlu dizilerde eleman adresi.
5. **NYP kavramları:** Senaryo-kavram eşleştirme, "hangisi yanlıştır" ve öncüllü sorular.
6. **Hata türü ve çevirici:** Vaka üzerinden hata türü; derleyici-yorumlayıcı karşılaştırması.
7. **Paradigma eşleştirme:** Dil-paradigma eşleştirmesinde SQL ve HTML'nin bildirimsel olduğunu unutmayın.

### Çözüm stratejileri

- Kod sorusunda önce değişkenlerin başlangıç değerlerini yazın; sonra her turu bir satıra işleyin.
- Döngü bitiş koşulunu ayrıca denetleyin: Koşul tur başında mı sonunda mı denetleniyor?
- Seçeneklerde çıkan sayılar size ipucu verir: Biri "bir eksik", biri "bir fazla" sonuçsa sınır koşulunu yeniden okuyun.
- NYP sorularında kavramın tanımındaki anahtar sözcüğü (gizleme, devralma, aynı imza, farklı parametre) senaryoda arayın.

:::dayanak Kaynak ve dayanak
Bu anlatım, ÖABT Bilişim Teknolojileri Öğretmenliği alan bilgisi kapsamındaki algoritma ve programlama konuları ile MEB Bilişim Teknolojileri ve Yazılım dersi öğretim programının programlama kazanımları göz önünde bulundurularak, programlamanın temel ders kitaplarında yer alan genel kabul görmüş kavramlar doğrultusunda özgün olarak hazırlanmıştır. Sözde kod gösterimi sınav ve kaynaklara göre küçük farklılıklar gösterebilir; soru metnindeki tanımlar esas alınmalıdır.
:::
