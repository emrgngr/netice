:::bilgi Bu konuda neler öğreneceksiniz?
- Mekanik dalgaların türlerini, temel büyüklüklerini ve dalga fonksiyonunu okumayı
- Lineer dalga denklemini ve ilerleyen dalgaların matematiksel biçimini
- Gergin ipte dalga süratini, enerji ve güç aktarımını, sınırda yansıma ve iletimi
- Süperpozisyon ilkesini, girişimi, faz farkını ve vuruları
- Duran dalgaları, tellerde ve borularda harmonikleri
- Ses dalgalarının süratini, basınç-yer değiştirme ilişkisini, şiddetini ve desibel ölçeğini
- Doppler olayını, hareketli yüzeyden yansımayı ve şok dalgalarını
- Dalgalar ve sesle ilgili kavram yanılgılarını ve öğretim yaklaşımlarını
:::

Dalgalar, mekanikten optiğe ve kuantum fiziğine uzanan ortak bir dildir; ÖABT Fizik testinde hem bağımsız bir konu olarak hem de ışık ve modern fizik sorularının altyapısı olarak karşımıza çıkar. Bu bölümden gelen sorular çoğunlukla dalga fonksiyonu okuma, duran dalga ve boru-tel harmonikleri, desibel hesabı ve Doppler olayı üzerinde yoğunlaşır. Ortaöğretimde nitel olarak işlenen bu kavramlar lisans düzeyinde dalga denklemi, güç ve faz ilişkileriyle nicel hâle gelir. Bu anlatım Serway-Jewett, Halliday-Resnick-Walker ve Young-Freedman ders kitaplarının dalga ve ses bölümleri düzeyindedir. Aksi belirtilmedikçe sesin havadaki sürati 340 m/s ve I₀ = 10⁻¹² W/m² alınacaktır.

## 1. Dalga Hareketinin Temelleri

**Dalga**, bir ortamda ya da alanda oluşan bir bozulmanın enerji ve momentum taşıyarak yayılmasıdır. Mekanik dalgalar (ip, ses, su dalgaları) maddesel bir ortam gerektirir; elektromanyetik dalgalar ise boşlukta da yayılır. Dalga ilerlerken ortamın parçacıkları denge konumları çevresinde titreşir; net olarak taşınmazlar. Taşınan, enerji ve momentumdur.

Titreşim doğrultusuna göre iki tür dalga vardır:

- **Enine dalga:** Parçacıklar yayılma doğrultusuna dik titreşir (gergin ipteki dalga, elektromanyetik dalga). Kutuplanabilir.
- **Boyuna dalga:** Parçacıklar yayılma doğrultusunda titreşir; sıkışma ve seyrelmeler oluşur (gazlardaki ses). Kutuplanamaz.

Su yüzeyindeki dalgalarda parçacıklar yaklaşık dairesel yörünge çizer; bu nedenle hem enine hem boyuna bileşen içerir. Katılarda ses hem boyuna (P) hem enine (S) dalga olarak yayılabilir; deprem dalgalarının iki türü buna örnektir.

**Temel büyüklükler:**

| Büyüklük | Tanım | Bağıntı |
|---|---|---|
| Dalga boyu λ | Aynı fazdaki ardışık iki nokta arası uzaklık | λ = 2π/k |
| Periyot T, frekans f | Bir tam titreşim süresi ve tersi | f = 1/T = ω/2π |
| Dalga sayısı k | Birim uzunluktaki faz değişimi | k = 2π/λ |
| Sürat v | Dalga cephesinin ilerleme sürati | v = λf = ω/k |

**Önemli ilke:** Dalganın sürati ortamın özelliklerine, frekansı kaynağa bağlıdır. Dalga bir ortamdan diğerine geçerken frekans değişmez; sürat ve dalga boyu değişir. Aynı ortamda kaynağın frekansı artırılırsa sürat aynı kalır, dalga boyu kısalır.

:::ornek Örnek 1 — Dalga fonksiyonunu okuma
Bir ipte ilerleyen dalga y(x, t) = 0,03·sin(10πx − 400πt) (SI) ile veriliyor. Dalganın sürati kaç m/s'dir?

A) 0,025
B) 20
C) 40
D) 80
E) 400
---
Fonksiyondan k = 10π rad/m ve ω = 400π rad/s okunur. v = ω/k = 400π/10π = 40 m/s. Ayrıca λ = 2π/k = 0,2 m ve f = ω/2π = 200 Hz olduğundan v = λf = 40 m/s ile doğrulanır. Dalga +x yönünde ilerler, genliği 0,03 m'dir.

0,025, k/ω oranını almaktır; 400 ise açısal frekansı sürat sanmaktır. 20 m/s ve 80 m/s, ω veya k'dan birini π'siz okumaktan doğan yarım/iki kat hatalarıdır. **Doğru cevap: C.**
:::

**Sınav ipucu:** "Frekans artarsa sürat ne olur?" sorusunda cevap neredeyse her zaman "değişmez"dir (dağınımsız ortam). Sürati değiştirmek için ortamı (gerilme, yoğunluk, sıcaklık, derinlik) değiştirmek gerekir.

## 2. Dalga Fonksiyonu ve Dalga Denklemi

Biçimini koruyarak +x yönünde v süratiyle ilerleyen bir atma y(x, t) = f(x − vt), −x yönünde ilerleyen atma y = f(x + vt) ile verilir. Sinüzoidal (harmonik) ilerleyen dalga:

y(x, t) = A·sin(kx − ωt + φ)

Burada A genlik, (kx − ωt + φ) faz, φ başlangıç fazıdır. Zaman terimi eksi ise dalga +x, artı ise −x yönünde ilerler.

**Parçacık hızı ve ivmesi:** Ortamdaki bir noktanın enine hızı v_y = ∂y/∂t = −Aω·cos(kx − ωt), ivmesi a_y = −ω²y'dir. Her nokta basit harmonik hareket yapar; en büyük hız Aω, en büyük ivme Aω²'dir. Bu hız dalganın yayılma süratinden tamamen farklıdır.

**Lineer dalga denklemi:** f(x ∓ vt) biçimindeki her fonksiyon

∂²y/∂x² = (1/v²)·∂²y/∂t²

denklemini sağlar. Gergin ip için bu denklem Newton'un ikinci yasası küçük bir ip parçasına uygulanarak türetilir ve v = √(T/μ) bulunur. Denklemin doğrusal olması süperpozisyon ilkesinin temelidir: iki çözümün toplamı da çözümdür.

**Faz farkı:** Aynı dalga üzerinde Δx uzaklıktaki iki noktanın faz farkı Δφ = 2π·Δx/λ'dır; aynı noktada Δt aralıklı iki anın faz farkı ise Δφ = 2π·Δt/T'dir.

:::ornek Örnek 2 — Dalga denklemini sağlama
Aşağıdaki fonksiyonlardan hangisi lineer dalga denklemini sağlayan, −x yönünde 3 m/s süratle ilerleyen bir dalgayı tanımlar? (x metre, t saniye)

A) y = 2·sin(3x − t)
B) y = 4e^(−(x − 3t)²)
C) y = (x + 3t)²
D) y = 2·sin(x)·cos(3t)
E) y = 5·sin(x² + 3t)
---
Dalga denklemini sağlayan ilerleyen dalgalar yalnız x + vt (ya da x − vt) birleşimine bağlı olmalıdır. (x + 3t)² fonksiyonu f(x + 3t) biçimindedir: −x yönünde 3 m/s süratle ilerler. ∂²y/∂x² = 2 ve ∂²y/∂t² = 18 olduğundan 2 = 18/9 denklemi sağlanır.

Gauss atması +x yönünde ilerler. sin(3x − t) için v = ω/k = 1/3 m/s'dir. sin(x)cos(3t) bir duran dalgadır; dalga denklemini sağlar ama ilerlemez. sin(x² + 3t) ise x²'ye bağlı olduğu için dalga denklemini sağlamaz. **Doğru cevap: C.**
:::

**Sınav ipucu:** Dalga fonksiyonu sorularında önce sin parantezini "k·x ± ω·t" biçimine getirin; π gibi ortak çarpanları dışarı almayın. Sürat ω/k, yön ise zaman teriminin işaretiyle belirlenir.

## 3. Gergin İpte Dalgalar: Sürat, Enerji ve Sınırlar

Gerilmesi T, doğrusal kütle yoğunluğu μ olan bir ipte enine dalga sürati:

v = √(T/μ)

Sürat gerilmeyle artar, yoğunlukla azalır. Gerilme 4 katına çıkarsa sürat 2 katına çıkar.

**Enerji ve güç:** Sinüzoidal dalganın bir dalga boyundaki enerjisi E_λ = ½μω²A²λ'dır; ipte iletilen ortalama güç

P = ½μω²A²v

olup genliğin ve açısal frekansın karesiyle orantılıdır. Aynı genlikte frekansı iki katına çıkan dalga dört kat güç taşır.

**Sınırda yansıma ve iletim:**

| Sınır | Yansıyan dalga | İletilen dalga |
|---|---|---|
| Sabit uç | Ters döner (π faz) | Yok |
| Serbest uç | Ters dönmez | Yok |
| Hafif → yoğun ip | Ters döner | Ters dönmez, daha yavaş |
| Yoğun → hafif ip | Ters dönmez | Ters dönmez, daha hızlı |

Sınırdan geçişte frekans korunur; bu nedenle yavaş ortamda dalga boyu kısalır.

:::ornek Örnek 3 — İpte iletilen güç
Doğrusal yoğunluğu 0,05 kg/m olan gergin bir ipte dalga sürati 40 m/s'dir. İpte genliği 1 cm, frekansı 50 Hz olan sinüzoidal dalga üretiliyor. İpte iletilen ortalama güç yaklaşık kaç W'tır?

A) 0,1
B) 2,5
C) 4,9
D) 9,9
E) 19,7
---
ω = 2πf = 100π rad/s. P = ½μω²A²v = 0,5·0,05·(100π)²·(0,01)²·40 ≈ 0,5·0,05·98 696·10⁻⁴·40 ≈ 9,9 W.

½ çarpanını unutmak 19,7 W, genliği santimetre olarak almak çok büyük, ω yerine f kullanmak ise yaklaşık 0,25 W gibi küçük değerler verir; 4,9 W ise sonucu ikiye bölerek ½ çarpanını iki kez uygulamaktır. **Doğru cevap: D.**
:::

**Sınav ipucu:** Güç ve enerji sorularında oranlamayı kullanın: P ∝ A²ω²v ve v ∝ √(T/μ). Hangi büyüklüğün sabit tutulduğunu belirleyin; sayısal hesap çoğu zaman gerekmez.

## 4. Süperpozisyon, Girişim ve Vurular

**Süperpozisyon ilkesi:** Doğrusal bir ortamda aynı anda bulunan dalgaların bileşke yer değiştirmesi, tek tek yer değiştirmelerin cebirsel toplamıdır. Dalgalar birbirinin içinden geçer ve sonra biçimlerini koruyarak yollarına devam eder.

**Aynı frekanslı iki dalganın girişimi:** y₁ = A·sin(kx − ωt) ve y₂ = A·sin(kx − ωt + φ) toplanırsa

y = 2A·cos(φ/2)·sin(kx − ωt + φ/2)

Bileşke genlik 2A·cos(φ/2)'dir: φ = 0, 2π, ... için 2A (tam yapıcı), φ = π, 3π, ... için 0 (tam yıkıcı).

**Yol farkı ile girişim:** Aynı fazda çalışan iki kaynaktan gelen dalgalar için

- Yol farkı Δ = nλ (n = 0, 1, 2, ...) → yapıcı girişim
- Yol farkı Δ = (n + ½)λ → yıkıcı girişim

Kaynaklar zıt fazdaysa koşullar yer değiştirir.

**Vurular:** Frekansları yakın (f₁ ≈ f₂) iki ses dalgası üst üste gelince genlik zamanla periyodik olarak artıp azalır. Vuru frekansı f_vuru = ∣f₁ − f₂∣, algılanan ses frekansı (f₁ + f₂)/2'dir. Müzisyenler çalgılarını, vuru kaybolana kadar ayarlayarak akort eder.

:::ornek Örnek 4 — Yıkıcı girişim için en küçük frekans
Aynı fazda çalışan iki hoparlörden birine 3,0 m, diğerine 3,5 m uzaklıkta duran bir dinleyici, belirli bir frekansta ses duymuyor. Dinleyicinin ses duymadığı en küçük frekans kaç Hz'dir?

A) 170
B) 340
C) 510
D) 680
E) 1020
---
Yol farkı 0,5 m'dir. Yıkıcı girişim için Δ = (n + ½)λ; en küçük frekans en büyük dalga boyuna, yani n = 0'a karşılık gelir: λ/2 = 0,5 m, λ = 1 m ve f = 340/1 = 340 Hz. Sonraki sessizlik frekansları 3·340 = 1020 Hz, 5·340 = 1700 Hz'dir.

680 Hz, yol farkını λ'ya eşitlemektir; bu yapıcı girişim verir. 170 Hz ise yol farkını λ/4'e eşitlemekten doğar. **Doğru cevap: B.**
:::

:::ornek Örnek 5 — Akort ve vuru
Bir gitarist teli 440 Hz'lik diyapazonla karşılaştırıyor ve saniyede 6 vuru duyuyor. Teli biraz germesiyle vuru sayısı azalıyor. Telin başlangıçtaki frekansı kaç Hz'dir?

A) 428
B) 434
C) 440
D) 446
E) 452
---
Vuru frekansından tel 434 Hz ya da 446 Hz olabilir. Teli germek dalga süratini ve dolayısıyla telin frekansını artırır. Frekans artarken vuru azalıyorsa tel frekansı 440 Hz'e yaklaşıyordur; yani başlangıçta 440'tan küçüktür: 434 Hz.

446 Hz olsaydı germek frekansı 440'tan daha da uzaklaştırır ve vuru artardı. Bu tür sorularda değişkenin frekansı hangi yöne kaydırdığını bilmek (germek ↑, mum eklemek ↓) belirleyicidir. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata
Girişimde yalnız yol farkına bakıp kaynakların faz ilişkisini unutmak. Zıt fazlı kaynaklarda (ör. hoparlörlerden birinin kabloları ters bağlanmışsa) yol farkı sıfır olan orta noktada yıkıcı girişim olur. Ayrıca bileşke genlik formülünde φ değil φ/2 kullanılır; 2π/3 faz farkı genliği yarıya değil A'ya (tek dalganın genliğine) indirir.
:::

**Sınav ipucu:** Vuru sorularında iki aday frekansı yazın ve verilen değişikliğin (germek, gevşetmek, mum eklemek, kısaltmak) frekansı hangi yöne kaydırdığına göre adaylardan birini eleyin.

## 5. Duran Dalgalar, Teller ve Borular

Aynı genlik ve frekansta, zıt yönlerde ilerleyen iki dalga üst üste gelince **duran dalga** oluşur:

y = 2A·sin(kx)·cos(ωt)

Bu ifadede konum ve zaman ayrılmıştır; dalga ilerlemez. Genlik 2A·∣sin(kx)∣ konuma bağlıdır:

- **Düğümler** (genlik sıfır): kx = nπ, aralarında λ/2.
- **Karınlar** (genlik 2A): kx = (n + ½)π; düğüm ile komşu karın arası λ/4.
- İki ardışık düğüm arasındaki tüm noktalar aynı fazda, bir düğümün iki yanındakiler zıt fazda titreşir.
- Duran dalga net enerji taşımaz; enerji düğümler arasında kinetik ve potansiyel biçimler arasında gidip gelir.

**İki ucu sabit tel:** Uçlar düğüm olduğundan L = nλ/2:

fₙ = n·v/(2L) = (n/2L)·√(T/μ), n = 1, 2, 3, ...

n'inci harmonikte n karın ve n + 1 düğüm (uçlar dahil) vardır.

**Borular (hava sütunları):** Açık uç basınç düğümü (yer değiştirme karnı), kapalı uç yer değiştirme düğümüdür (basınç karnı).

| Sistem | Koşul | Frekanslar |
|---|---|---|
| İki ucu sabit tel | L = nλ/2 | fₙ = nv/2L, tüm harmonikler |
| İki ucu açık boru | L = nλ/2 | fₙ = nv/2L, tüm harmonikler |
| Bir ucu kapalı boru | L = nλ/4, n tek | fₙ = nv/4L, yalnız tek harmonikler |

Aynı uzunluktaki bir ucu kapalı borunun temel frekansı, iki ucu açık borunun yarısıdır. Gerçek borularda açık uçta küçük bir **uç düzeltmesi** (yaklaşık 0,6 × yarıçap) eklenir.

:::ornek Örnek 6 — Telin temel frekansı
Doğrusal yoğunluğu 0,02 kg/m olan, 0,5 m uzunluğundaki bir tel iki ucundan sabitlenip 50 N kuvvetle geriliyor. Telin temel frekansı kaç Hz'dir?

A) 25
B) 50
C) 100
D) 250
E) 500
---
Dalga sürati v = √(T/μ) = √(50/0,02) = √2500 = 50 m/s. Temel frekans f₁ = v/(2L) = 50/1 = 50 Hz. İkinci harmonik 100 Hz, üçüncü harmonik 150 Hz'dir.

100 Hz, 2L yerine L kullanmaktır; 25 Hz ise 4L ile bölerek kapalı boru formülünü tele uygulamaktır. **Doğru cevap: B.**
:::

:::ornek Örnek 7 — Boru ucunu kapatma
İki ucu açık bir borunun temel frekansı 680 Hz'dir. Borunun bir ucu kapatılırsa yeni temel frekans ve hemen sonraki rezonans frekansı ne olur?

A) 340 Hz ve 680 Hz
B) 340 Hz ve 1020 Hz
C) 1360 Hz ve 2720 Hz
D) 680 Hz ve 2040 Hz
E) 170 Hz ve 510 Hz
---
İki ucu açık boruda f₁ = v/2L = 680 Hz'dir. Bir ucu kapatılınca f₁′ = v/4L = 340 Hz olur. Bir ucu kapalı boruda yalnız tek harmonikler bulunduğundan sonraki rezonans 3·340 = 1020 Hz'dir.

340 ve 680 Hz seçeneği, kapalı boruda çift harmoniklerin de bulunduğunu varsaymaktır. Ucu kapatmanın frekansı artırdığını düşünmek ise 1360 Hz çeldiricisine götürür. **Doğru cevap: B.**
:::

:::ornek Örnek 8 — Harmonikte düğüm ve karın sayısı
İki ucu sabit bir telde dördüncü harmonik oluşturuluyor. Teldeki düğüm (uçlar dahil) ve karın sayıları sırasıyla nedir?

A) 4 ve 4
B) 5 ve 4
C) 4 ve 5
D) 3 ve 4
E) 5 ve 5
---
n'inci harmonikte tele n tane yarım dalga boyu (ilmek) sığar. Her ilmeğin ortasında bir karın bulunduğundan 4 karın vardır. İlmekler düğümlerle ayrılır ve uçlar da düğüm olduğundan düğüm sayısı n + 1 = 5'tir.

Uçları düğüm olarak saymayı unutmak 3 düğüm verir. Karın ve düğüm sayısının eşit olduğu durum yalnız bir ucu kapalı borularda görülür. **Doğru cevap: B.**
:::

**Sınav ipucu:** Boru ve tel sorularında önce bir şekil çizin: sabit ve kapalı uçlara düğüm, açık uçlara karın koyun, aradaki ilmekleri sayın. Ardışık iki rezonans frekansının farkı iki ucu açık ya da sabitte f₁, bir ucu kapalıda 2f₁'dir.

## 6. Ses Dalgaları

Ses, gazlarda boyuna mekanik dalgadır. Sürati ortamın esnekliğine ve yoğunluğuna bağlıdır:

- Akışkanlarda v = √(B/ρ) (B: hacim esneklik modülü)
- Katı çubukta v = √(Y/ρ) (Y: Young modülü)
- İdeal gazda v = √(γRT/M)

İdeal gazda sürat mutlak sıcaklığın kareköküyle orantılıdır ve sabit sıcaklıkta basınçtan bağımsızdır. Havada oda sıcaklıkları civarında v ≈ 331 + 0,6·t (t: °C) yaklaşık bağıntısı kullanılır. Ses genellikle katılarda en hızlı, gazlarda en yavaştır. Hafif gazlarda (helyum) ses daha hızlıdır; helyum solunduğunda sesin incelmesi, ses yolundaki rezonans frekanslarının artmasındandır.

**Yer değiştirme ve basınç dalgaları:** Yer değiştirme s(x, t) = s_max·cos(kx − ωt) ise basınç değişimi ΔP = ΔP_max·sin(kx − ωt) olur; ΔP_max = ρvω·s_max. İki dalga arasında 90° faz farkı vardır: yer değiştirmenin sıfır olduğu yerde basınç değişimi en büyüktür.

**Şiddet:** Birim alandan geçen ortalama güçtür: I = P/A. Sinüzoidal ses dalgasında I = ½ρvω²s_max² = ΔP_max²/(2ρv). Noktasal kaynakta I = P/(4πr²) olup **ters kare yasası** geçerlidir.

**Şiddet düzeyi (desibel):** İnsan kulağı 10⁻¹² W/m²'den yaklaşık 1 W/m²'ye kadar çok geniş bir aralığı algıladığından logaritmik ölçek kullanılır:

β = 10·log(I/I₀), I₀ = 10⁻¹² W/m²

| Şiddet değişimi | Düzey değişimi |
|---|---|
| 2 katı | +3 dB |
| 10 katı | +10 dB |
| 100 katı | +20 dB |
| Uzaklık 2 katı (noktasal) | −6 dB |
| Uzaklık 10 katı (noktasal) | −20 dB |

**İşitme:** Sağlıklı kulak yaklaşık 20 Hz–20 kHz arasını işitir; altı infrases, üstü ultrasestir. Sesin yüksekliği (ince-kalın) frekansla, ses yüksekliği algısı (gürlük) şiddetle, tını ise harmonik içerikle ilgilidir.

:::ornek Örnek 9 — Şiddet oranı
Şiddet düzeyi 60 dB olan bir konuşma ile 40 dB olan bir fısıltının şiddetleri oranı kaçtır?

A) 1,5
B) 2
C) 20
D) 100
E) 1000
---
Düzey farkı β₁ − β₂ = 10·log(I₁/I₂) = 20 dB olduğundan log(I₁/I₂) = 2 ve I₁/I₂ = 100'dür.

1,5, desibel değerlerini doğrudan oranlamaktır; 20 ise farkı oran sanmaktır. Logaritmik ölçekte her 10 dB, şiddette 10 katlık bir çarpana karşılık gelir. **Doğru cevap: D.**
:::

:::ornek Örnek 10 — Uzaklıkla düzey değişimi
Noktasal bir ses kaynağından 2 m uzaklıkta şiddet düzeyi 80 dB'dir. Soğurma ihmal edilirse 16 m uzaklıkta düzey yaklaşık kaç dB'dir?

A) 10
B) 62
C) 64
D) 72
E) 77
---
Uzaklık 8 katına çıkınca şiddet 64 kat azalır. Düzey düşüşü 10·log64 = 20·log8 ≈ 18 dB'dir; yeni düzey 80 − 18 ≈ 62 dB olur. Kısa yol: her uzaklık ikiye katlanması −6 dB; 2 → 4 → 8 → 16 m üç katlama, toplam −18 dB.

10 dB, desibeli şiddet gibi 8'e bölmektir. 72 dB ise şiddetin uzaklıkla ters orantılı azaldığını (10·log8 ≈ 9 dB) varsaymaktır. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata
Desibelleri toplamak ya da bölmek. 70 dB'lik iki kaynak 140 dB değil, yaklaşık 73 dB oluşturur; çünkü toplanan şiddetlerdir. Benzer biçimde şiddetin yarıya inmesi düzeyi yarıya değil 3 dB düşürür. Desibel sorularında her zaman önce şiddete dönün, işlemi şiddetle yapın, sonra yeniden desibele çevirin.
:::

**Sınav ipucu:** Desibel sorularında log2 ≈ 0,3 ve log3 ≈ 0,48 değerlerini bilmek yeterlidir; 2, 4, 8 katları için 3, 6, 9 dB; 10, 100, 1000 katları için 10, 20, 30 dB kalıplarını ezberleyin.

## 7. Doppler Olayı ve Şok Dalgaları

Kaynak ile gözlemci ortama göre birbirine yaklaşırken algılanan frekans artar, uzaklaşırken azalır. Ses için genel bağıntı:

f′ = f·(v ± v_g)/(v ∓ v_k)

Payda gözlemcinin, paydada kaynağın sürati vardır. Yaklaşma durumunda payda +v_g, paydada −v_k; uzaklaşmada tersi kullanılır. Hatırlatıcı: yaklaşma frekansı artıracak işaretleri seçin.

- **Hareketli kaynak:** Kaynak önündeki dalga cepheleri sıkışır; ortamdaki dalga boyu kısalır.
- **Hareketli gözlemci:** Ortamdaki dalga boyu değişmez; gözlemci dalga cephelerine daha sık rastlar.

Bu iki durum, aynı bağıl sürat için bile farklı sonuç verir; çünkü ses bir ortamda yayılır ve ortama göre hareket önemlidir. Işıkta ortam olmadığından yalnız bağıl hız önemlidir (göreli Doppler).

**Hareketli yüzeyden yansıma:** Yansıtan cisim önce hareketli gözlemci olarak sesi alır, sonra hareketli kaynak olarak yansıtır; iki aşamalı Doppler uygulanır. Yaklaşık olarak frekans kayması tek aşamalının iki katıdır.

**Şok dalgaları:** Kaynak sürati dalga süratini aşınca (v_k > v) dalga cepheleri bir koni üzerinde üst üste biner. Mach konisinin yarı tepe açısı sinθ = v/v_k'dir; v_k/v oranı Mach sayısıdır. Ses duvarını aşan uçakların sonik patlaması ve teknenin arkasındaki V biçimli iz bu olaya örnektir.

:::ornek Örnek 11 — Uzaklaşan kaynak
1000 Hz frekanslı ses yayan bir kaynak, durgun bir gözlemciden 20 m/s süratle uzaklaşıyor. Gözlemcinin algıladığı frekans yaklaşık kaç Hz'dir?

A) 941
B) 944
C) 1000
D) 1059
E) 1062
---
Uzaklaşan kaynakta payda v + v_k olur: f′ = 1000·340/(340 + 20) = 1000·340/360 ≈ 944 Hz.

941 Hz, hareketli gözlemci formülünü (f(v − v_g)/v) kullanmaktır; 1059 ve 1062 Hz yaklaşma durumunun değerleridir. İki formülün sonuçları arasındaki fark küçüktür, ancak seçenekler bu farkı ayırt edecek biçimde verildiğinde doğru formül belirleyici olur. **Doğru cevap: B.**
:::

:::ornek Örnek 12 — Hareketli yansıtıcı
Durgun bir hoparlör 1000 Hz frekanslı ses yayıyor. Hoparlöre doğru 20 m/s süratle yaklaşan bir aracın gövdesinden yansıyan ses hoparlörün yanındaki durgun mikrofonda kaç Hz olarak algılanır?

A) 1059
B) 1063
C) 1118
D) 1125
E) 1176
---
Araç hareketli gözlemci olarak f₁ = 1000·(340 + 20)/340 ≈ 1058,8 Hz alır. Ardından bu frekansı hareketli kaynak olarak yansıtır: f₂ = f₁·340/(340 − 20). Birleştirince f₂ = 1000·360/320 = 1125 Hz.

1059 Hz yalnız ilk aşamayı hesaplamaktır. 1118 Hz, kaymanın tam iki katını (2·58,8) eklemek gibi bir yaklaşıklıktır; tam sonuç 1125 Hz'dir. **Doğru cevap: D.**
:::

:::ornek Örnek 13 — Mach konisi
Bir jet uçağının oluşturduğu şok dalgası konisinin yarı tepe açısı 45° ölçülüyor. Uçağın Mach sayısı yaklaşık kaçtır?

A) 0,71
B) 1
C) 1,41
D) 2
E) 2,83
---
sinθ = 1/Mach bağıntısından Mach = 1/sin45° = √2 ≈ 1,41.

0,71, sin45°'nin kendisidir ve sesten yavaş bir uçakta şok dalgası oluşmaz. Mach 2, yarı açı 30° için doğru olurdu. Mach sayısı arttıkça koni daralır. **Doğru cevap: C.**
:::

**Sınav ipucu:** Doppler sorularında işaret seçimi için tek kural yeterlidir: yaklaşma frekansı artırır, uzaklaşma azaltır. Formülü ezberlemek yerine pay ve paydadaki işaretleri bu kurala göre seçin; yansıma sorularında iki aşamayı ayrı yazın.

## 8. Alan Eğitimi: Dalgalar ve Seste Kavram Yanılgıları

Dalgalar, öğrencilerin gündelik deneyimlerinden güçlü ama hatalı sezgiler geliştirdiği bir konudur. Wittmann, Steinberg ve Redish'in (1999) çalışması, öğrencilerin dalgaları sıklıkla "nesne" gibi düşündüğünü, örneğin daha kuvvetli itilen atmanın daha hızlı gideceğini sandıklarını göstermiştir.

| Yanılgı | Bilimsel açıklama |
|---|---|
| Dalga maddeyi taşır. | Dalga enerji ve momentum taşır; parçacıklar yerinde titreşir. |
| Frekans ya da genlik artınca sürat artar. | Sürat ortamın özelliğidir. |
| Ses boşlukta da yayılır. | Mekanik dalga ortam gerektirir (vakumlu kapta zil deneyi). |
| Yaklaşan kaynağın frekansı giderek artar. | Sabit süratte algılanan frekans sabittir; artan şiddettir. |
| Ses yüksekliği (incelik) şiddetle ilgilidir. | İncelik frekansla, gürlük şiddetle ilgilidir. |
| Duran dalgada düğüm noktalarından enerji akar. | Duran dalga net enerji taşımaz. |

Yanılgıları gidermek için **modeller** (slinky, dalga leğeni, dalga makinesi), **benzetimler** (bilgisayar simülasyonları), **Tahmin-Gözlem-Açıklama** ve **5E öğrenme modeli** (Girme, Keşfetme, Açıklama, Derinleştirme, Değerlendirme) etkili biçimde kullanılır. 5E'de öğrenciler önce keşfetme aşamasında doğrudan deneyim kazanır, öğretmen kavramı ancak açıklama aşamasında bilimsel terimlerle sunar.

:::ornek Örnek 14 — Yanılgıyı sınayan deney
Bir öğrenci "Ses dalgaları uzayda da yayılır; yalnızca uzak olduğu için duymayız." diyor. Bu yanılgıyı doğrudan sınamak için en uygun deney hangisidir?

A) Diyapazonu suya batırıp su sıçramalarını gözlemek
B) Çalan bir zili cam fanus içine koyup fanusun havasını vakum pompasıyla boşaltırken sesi dinlemek
C) İki diyapazonla vuru oluşturmak
D) Telin gerilmesini değiştirip frekans ölçmek
E) Slinky ile enine dalga oluşturmak
---
Fanustaki hava boşaltıldıkça zil çalmaya devam ettiği (çekicin hareketi görüldüğü) hâlde ses giderek zayıflar ve neredeyse duyulmaz olur. Bu gözlem, sesin yayılması için maddesel ortam gerektiğini doğrudan gösterir ve öğrencinin "uzaklık" açıklamasını sınar; çünkü uzaklık değişmemiştir.

Diğer etkinlikler ses ya da dalgalarla ilgili olsa da ortam gerekliliğini sınamaz. **Doğru cevap: B.**
:::

**Sınav ipucu:** Alan eğitimi sorularında öğrencinin ifadesindeki değişkeni belirleyin (ortam, frekans, şiddet, sürat) ve yalnız o değişkeni değiştirip diğerlerini sabit tutan deneyi seçin; bu, değişken kontrolü ilkesinin doğrudan uygulamasıdır.

## 9. Özet Tablo

| Kavram | Temel bağıntı |
|---|---|
| Dalga sürati | v = λf = ω/k |
| İlerleyen dalga | y = A·sin(kx − ωt), parçacık en çok Aω |
| Dalga denklemi | ∂²y/∂x² = (1/v²)∂²y/∂t² |
| Gergin ip | v = √(T/μ) ; P = ½μω²A²v |
| Girişim | A_b = 2A·cos(φ/2) ; Δφ = 2πΔx/λ |
| Vuru | f_v = ∣f₁ − f₂∣ |
| Duran dalga | y = 2A·sin(kx)cos(ωt) ; düğümler arası λ/2 |
| Tel / açık boru | fₙ = nv/2L |
| Kapalı boru | fₙ = nv/4L, n tek |
| Ses sürati | v = √(B/ρ) ; gazda ∝ √T |
| Şiddet düzeyi | β = 10·log(I/I₀) ; I = P/4πr² |
| Doppler | f′ = f(v ± v_g)/(v ∓ v_k) |
| Mach konisi | sinθ = v/v_k |

:::akilda Akılda kalsın
- Sürat ortamdan, frekans kaynaktan gelir; ortam değişince frekans korunur.
- Yoğun ortamdan ya da sabit uçtan yansıyan dalga ters döner; iletilen hiçbir zaman ters dönmez.
- Kapalı boruda yalnız tek harmonikler; ardışık rezonans farkı 2f₁.
- Şiddet 2 kat → +3 dB; uzaklık 2 kat → −6 dB.
- Doppler: yaklaşma ↑, uzaklaşma ↓; sabit süratte frekans sabit.
- Duran dalga enerji taşımaz; iki düğüm arası aynı faz.
:::

**Sınav ipucu:** Tablodaki bağıntılar arasında geçişi pratik edin: bir telin frekansını v = √(T/μ) ve fₙ = nv/2L ile, bir borununkini sesin sıcaklığa bağlı sürati ve fₙ = nv/4L ile birlikte kullanan çok adımlı sorular ÖABT'de sık görülür.

## 10. Sınava Hazırlık: Soru Tipleri ve Stratejiler

ÖABT'de bu konudan gelen sorular şu kalıplarda yoğunlaşır:

1. **Dalga fonksiyonu okuma:** A, k, ω, λ, f, v ve yön. Strateji: parantezi kx ± ωt biçimine getirin.
2. **Dalga denklemi ve atma biçimi:** Hangi fonksiyon dalgadır, sürati nedir? Strateji: x ∓ vt birleşimini arayın.
3. **İpte sürat ve güç:** v = √(T/μ), P ∝ A²ω². Strateji: oranlama.
4. **Girişim ve vuru:** Yol farkı, faz farkı, akort. Strateji: λ'yı bulup yol farkını λ cinsinden yazın.
5. **Duran dalga ve harmonikler:** Tel, açık ve kapalı boru, ardışık rezonanslar, ilmek sayısı-gerilme ilişkisi. Strateji: şekil çizip düğüm-karın yerleştirin.
6. **Desibel ve ters kare yasası:** Strateji: önce şiddete dönün.
7. **Doppler:** Hareketli kaynak, gözlemci, ikisi birden ve yansıma. Strateji: işaretleri yaklaşma/uzaklaşma kuralına göre seçin.
8. **Kavramsal öncüllü sorular:** Enine-boyuna dalga, kutuplanma, basınç-yer değiştirme fazı, yansımada faz değişimi.
9. **Alan eğitimi:** Yanılgı belirleme, uygun deney ya da model seçimi, 5E aşamaları.

:::dikkat Sık yapılan hata
Rezonans tüpü ve boru sorularında ilk rezonans uzunluğunu doğrudan λ/4 kabul etmek. Uç düzeltmesi nedeniyle ilk uzunluk λ/4'ten biraz kısadır; bu yüzden deneyde ardışık iki rezonans uzunluğunun farkı (λ/2) kullanılır. Fark yöntemi uç düzeltmesini ortadan kaldırır ve daha doğru sürat değeri verir.
:::

**Sınav ipucu:** Bu konuda şıklar genellikle tipik hatalara göre hazırlanır (2 kat, yarısı, π çarpanı eksik, kapalı-açık boru karışıklığı). Sonucunuzu bulduktan sonra en yakın çeldiricinin hangi hatadan doğduğunu düşünmek, cevabınızı kontrol etmenin hızlı bir yoludur.

:::dayanak Kaynak ve dayanak
- Serway, R. A. ve Jewett, J. W. Fen ve Mühendislik için Fizik, Cilt 1 (dalga hareketi; ses dalgaları; süperpozisyon ve duran dalgalar).
- Halliday, D., Resnick, R. ve Walker, J. Fiziğin Temelleri, Cilt 1 (dalgalar I ve II).
- Young, H. D. ve Freedman, R. A. Üniversite Fiziği, Cilt 1 (mekanik dalgalar; ses ve işitme).
- Wittmann, M. C., Steinberg, R. N. ve Redish, E. F. (1999). Making sense of how students make sense of mechanical waves. The Physics Teacher.
- Bybee, R. W. ve ark. (2006). The BSCS 5E Instructional Model: Origins and Effectiveness.
- ÖSYM KPSS ÖABT Fizik testi alan bilgisi kapsamı (dalgalar ve ses). Örnekler bu anlatım için özgün olarak hazırlanmıştır.
:::
