/// Uygulama içi kullanma kılavuzu ve sık sorulan sorular.
library;

import '../l10n/l10n.dart';
import 'legal.dart' show applePlatform;

class GuideTopic {
  final String title;
  final List<String> steps;
  final String? tip;
  const GuideTopic(this.title, this.steps, {this.tip});
}

class GuideSection {
  final String title;
  final String icon; // help_screen'de ikon adına çevrilir
  final List<GuideTopic> topics;
  const GuideSection(this.title, this.icon, this.topics);
}

class Faq {
  final String category;
  final String q;
  final String a;
  const Faq(this.category, this.q, this.a);
}

List<GuideSection> get guideSections => <GuideSection>[
  GuideSection(tr('Başlarken'), 'start', [
    GuideTopic(tr('Kurum bilgilerini girin'), [
      tr('Ana ekrandaki dişli simgesine (Ayarlar) dokunun.'),
      tr('"Kurum bilgileri"ni açın; kurum türünü (okul, üniversite, Polis Akademisi, askerî okul, kurs…) seçin, kurum adını, ders, öğretmen ve amir bilgilerini yazın.'),
      tr('"Resmi yazı başlığı" açıksa tüm PDF raporların başında kurumunuzun resmi başlığı ve sonunda imza alanı çıkar. Türkiye dışında "Türkiye resmi yazı biçimi"ni kapatın.'),
    ]),
    GuideTopic(tr('Akıllı telefon kullanılmayan kurumlar'), [
      tr('Askerî okullar, polis akademisi, polis meslek yüksekokulları ve jandarma okullarında Netice\'nin bütün işleri bilgisayardan yapılır; öğretmen ya da öğrenci için telefon gerekmez.'),
      tr('Kurum bilgileri\'nde kurum türünü Polis Akademisi ya da askerî okul seçin. Jandarma Okulları gibi hazır başlıklar, rütbeler ve bölük, takım gibi grup adları gelir.'),
      tr('Optik formları kurumun tarayıcısında çok sayfalı PDF olarak tarayın; bilgisayardaki Netice her sayfayı ayrı kâğıt olarak okur.'),
      tr('Sonuçları "Toplu belge çıktısı" ile tek PDF olarak yazdırıp elden dağıtın: karne, işaretli kâğıt, değerlendirme kâğıdı.'),
      if (!applePlatform) tr('Netice\'yi Windows yüklü akıllı tahtada ya da tahtaya bağlı bilgisayarda açın; Analiz sekmesindeki soru soru başarıyı isim göstermeden sınıfla birlikte inceleyin.'),
    ], tip: tr('Netice internet ve hesap istemez; veriler kurumun bilgisayarında kalır. İnternete kapalı ağlarda da çalışır.')),
    GuideTopic(tr('Öğrencileri ekleyin'), [
      tr('Alttaki "Sınıflar" sekmesine geçin.'),
      tr('Tek tek eklemek için "+" düğmesini, toplu eklemek için "Excel / PDF aktar"ı kullanın.'),
      tr('Excel dosyasında "Okul No, Adı, Soyadı, Sınıf" sütunları olması yeterlidir. e-Okul\'dan aldığınız liste de doğrudan okunur.'),
      tr('Excel\'in yeni (.xlsx) ve eski (.xls) dosyaları, LibreOffice (.ods), CSV, PDF ve Word listeleri okunur.'),
      tr('Bütün sınıflar tek dosyada olabilir: Excel\'in her sayfası ya da PDF\'teki her "9. Sınıf / A Şubesi" başlığı ayrı sınıfa yazılır. Sınıf, sayfanın adından da alınır (ör. 9-A).'),
    ], tip: tr('Okul numarası doğru girilirse kâğıtlar öğrenciyle kendiliğinden eşleşir.')),
    GuideTopic(tr('Aradığınızı hemen bulun'), [
      tr('Ana sayfanın en üstündeki arama kutusuna bir öğrencinin, sınavın, sorunun ya da özelliğin adını yazın.'),
      tr('Sonuca dokunduğunuzda Netice sizi doğrudan o sayfaya götürür.'),
      tr('Bilgisayarda arama kutusu Ctrl+F (Mac\'te ⌘+F) ile açılır.'),
    ]),
    GuideTopic(tr('Örnek verileri silin'), [
      tr('Uygulama ilk açılışta örnek bir sınıf ve sınav gösterir.'),
      tr('Kendi verilerinizle çalışmaya başlamadan önce Ayarlar > "Örnek verileri sil" ile temizleyin.'),
    ]),
  ]),
  GuideSection(tr('Sınav hazırlama'), 'exam', [
    GuideTopic(tr('Yeni sınav oluşturun'), [
      tr('Ana ekranda "Yeni sınav"a dokunun.'),
      tr('Sınav adı, sınıf, tarih, soru sayısı ve şık sayısını seçin.'),
      tr('Cevap anahtarını şıklara dokunarak girin ya da "Fotoğraftan oku" ile doldurulmuş anahtar formunu okutun.'),
    ]),
    GuideTopic(tr('Puanlama ayarları'), [
      tr('Sınav ekranında sağ üstteki ayar simgesine dokunun.'),
      tr('Tam puan, geçme puanı ve "kaç yanlış bir doğruyu götürür" ayarlanabilir.'),
      tr('Bir soruyu iptal edebilir, birden çok doğru cevap verebilir, sorulara farklı puan ve kazanım kodu yazabilirsiniz.'),
    ]),
    GuideTopic(tr('Klasik (açık uçlu) sorular'), [
      tr('Sınav ayarlarında "Klasik sorular" kartından soru ekleyin ve her birinin puanını yazın.'),
      tr('Test kısmı kalan puana göre hesaplanır. Örnek: 100 puanlık sınavda 2 klasik soru 20\'şer puansa test 60 puan üzerinden değerlendirilir.'),
      tr('Kâğıtları okuttuktan sonra sınav ekranındaki "Klasik puan gir" ile her öğrencinin puanını yazın.'),
    ]),
    GuideTopic(tr('Kitapçık türleri (A, B, C…)'), [
      tr('Sınav ayarlarında "Kitapçık türü"nü açın ve kitapçık sayısını seçin (en fazla 8: A–H).'),
      tr('A dışındaki her kitapçık için soruların A\'daki numaralarını sırayla yazın (veya "Karışık sıra öner").'),
      tr('Öğrenci formunda kendi kitapçığını işaretler; uygulama cevapları kendiliğinden A sırasına çevirir ve doğru anahtarla puanlar.'),
      tr('Kitapçıkların soruları ayrı basıldıysa her kitapçığın kendi cevap anahtarını yazın: "A\'yı kopyala" ile başlayıp düzeltin ya da "Fotoğraftan oku" ile okutun. Bir kitapçığın anahtarı A\'nın ya da başka bir kitapçığın aynısıysa uyarı çıkar; ortak sınavda anahtar öbür şubelere de yazılır.'),
      tr('Sonuç listesinde her kâğıdın kitapçık harfi görünür. Kitapçık yanlış okunduysa kâğıdı açıp "Değiştir" ile yeniden okutmadan düzeltin.'),
    ]),
    GuideTopic(tr('Uzun sınavlar (160 soruya kadar)'), [
      tr('Yeni sınavda soru sayısını 100\'ün üstüne çıkarın; en fazla 160 soru olabilir.'),
      tr('100\'den çok soruda form daha küçük dairelerle 5 sütun hâlinde tek kâğıda basılır. Ad soyad ve kimlik alanları bu formda yer almaz; öğrenci numarasını kodlar.'),
      tr('Formu A4\'e, %100 ölçekle basın. Kâğıtlar telefonla ya da tarayıcıdan PDF ile her zamanki gibi okunur.'),
    ], tip: tr('TYT ve KPSS (120 soru) ile tüm AYT (160 soru) tek forma sığar. 100 soruya kadar olan formlar eskisi gibi büyük dairelidir.')),
    if (L10n.code == 'tr')
      GuideTopic(tr('MEBİ / ÖSYM denemesi (LGS, TYT, AYT, KPSS)'), [
        tr('Yeni sınav ekranında "MEBİ / ÖSYM denemesi uygula"ya dokunun ve sınav türünü seçin. Soru sayıları, dersler ve yanlış kuralı hazır gelir.'),
        tr('Kitapçığı ve cevap anahtarını MEBİ\'den ya da ÖSYM\'den indirip kitapçığı basın.'),
        tr('Cevap anahtarı PDF\'ini "Görselden / belgeden oku" ile ekleyin; anahtar ders ders doğru yere yerleşir.'),
        tr('Optik formları basın, kâğıtları okutun. Ders ders net, sıralama ve konu raporları hazırdır; zayıf konularda öğrenciye MEBİ önerilir.'),
      ], tip: tr('Sorular MEB ve ÖSYM\'ye aittir; Netice onları kopyalamaz ve dağıtmaz. Kitapçığı resmî siteden indirip yalnız kendi sınıfınızda kullanın.')),
  ]),
  GuideSection(tr('Form yazdırma'), 'print', [
    GuideTopic(tr('Başka firma formu (yayınevi formu) kullanma'), [
      tr('Ayarlar > "Başka firma formları" > "Yeni şablon"a dokunun ve formun fotoğrafını seçin. Kâğıdı koyu bir zemine koyun; dört kenarı görünsün.'),
      tr('Netice formdaki cevap dairelerini, öğrenci numarasını ve kitapçık türünü kendisi bulur. Renkli halkalar dairelerin üstündeyse doğru bulunmuştur; soru numarası farklıysa bloğa dokunup ilk soru numarasını değiştirin.'),
      tr('Formda ad soyad harf alanı, TC kimlik no gibi ikinci bir numara alanı varsa onları da bulur. Numara listede yoksa öğrenci TC numarasından ya da kâğıttaki adından tanınır; harfler uygulamanın diline göre seçilir.'),
      tr('Doğum tarihi, cinsiyet, eğitim, sınıf gibi diğer kodlama alanları da bulunur ve her kâğıtta okunur. "Diğer kodlama alanları" bölümünde alana ad verin; seçenekli alanlarda seçeneklerin adlarını sırayla yazın (örn. Kadın, Erkek). Okunanlar öğrencinin sonucunda ve Excel listesinde görünür.'),
      tr('Yanlış bulunan bloğu kaldırıp "Cevap bloğu ekle" ile elle işaretleyin: ilk sorunun A şıkkına, sonra son sorunun son şıkkına dokunun.'),
      tr('Dolu bir formun fotoğrafıyla "Bu fotoğrafla dene"ye basın; yeşil daireler doğru yerlerdeyse kaydedin.'),
      tr('Sınav ayarları > "Form türü"nden şablonu seçin. Okutma, Netice formundaki gibi çalışır.'),
      tr('Şablonu paylaş düğmesiyle diğer öğretmenlere gönderin; onlar "Şablon dosyası aç" ile ekler, formu yeniden tanıtmaları gerekmez.'),
    ], tip: tr('Netice formu köşe kareleri sayesinde daha hızlı ve güvenilir okunur; mümkünse Netice formunu basın.')),
    GuideTopic(tr('Optik formu yazdırın'), [
      tr('Sınav ekranında "Form yazdır"a dokunun.'),
      tr('"İsimli öğrenci formları" her öğrenci için adı ve numarası basılı bir sayfa üretir; "Boş öğrenci formu" ile istediğiniz kadar boş kâğıt alırsınız.'),
      tr('A4 kâğıda, ölçeklendirme yapmadan (gerçek boyut / %100) yazdırın.'),
      tr('Kütüphane › Logolar\'a logo yüklediyseniz "Kurum logosunu bas" ile formun üst bandına kurum adıyla birlikte basılır; okumayı etkilemez.'),
    ], tip: tr('Formun sol kenarındaki kareler makine kodudur (barkod). Sınavı ve öğrenciyi tanıtır; üzerine yazmayın.')),
    GuideTopic(tr('Toplu optik form'), [
      tr('Form yazdır penceresindeki "Toplu optik form" kartına ya da ana sayfadaki "Son sınavlar" başlığının yanındaki yazıcı simgesine dokunun.'),
      tr('Formu basılacak dersleri (sınavları) ve sınıfları seçin.'),
      tr('"Diğer seçenekler"de sıralamayı (sınıfa, derse ya da öğrenciye göre), ayırıcı sayfayı ve teslim listesini, yedek boş formu, çift yüzlü baskıyı ve yalnız kâğıdı okutulmamış öğrencileri seçin.'),
      tr('"Önizle ve yazdır" bütün formları sırayla tek PDF\'te verir.'),
      tr('Ders ders almak için sıralamada "Derse göre"yi seçin; "Çıktı"da "Ders başına ayrı PDF" her dersi ZIP içinde ayrı bir dosya olarak verir.'),
    ], tip: tr('Dersi olmayan bir sınıfı seçerseniz sınav o sınıf için ortak sınav olarak açılır; kâğıtlar yine doğru sınıfa okunur.')),
    GuideTopic(tr('Cevap anahtarı formu'), [
      tr('"Cevap anahtarı" seçeneği doğru cevapları işaretlenmiş bir form ve okunaklı bir liste verir.'),
      tr('"Boş cevap anahtarı formu"nu elle doldurup Sınav ayarlarındaki "Anahtarı fotoğraftan oku" ile uygulamaya aktarabilirsiniz.'),
    ]),
  ]),
  GuideSection(tr('Kâğıt okutma'), 'scan', [
    GuideTopic(tr('Kamerayla seri okuma'), [
      tr('Sınav ekranında "Okut"a dokunun.'),
      tr('Kâğıdı düz bir zemine koyun; dört köşedeki siyah kareler ekranda görünsün.'),
      tr('Kâğıt tanınınca uygulama kendiliğinden çeker, sesli/titreşimli onay verir ve bir sonraki kâğıdı bekler. Kâğıtları sırayla değiştirmeniz yeterli.'),
      tr('Aynı kâğıdı yanlışlıkla iki kez okutursanız ikinci okuma eklenmez. Aynı numarayla farklı cevaplı bir kâğıt gelirse "Kontrol" listesine alınır ve numarası en yakın öğrenciler önerilir.'),
      tr('Sonuç ekranında kâğıdı okutulmamış öğrenciler ayrıca listelenir.'),
      tr('Okuma gecikirse ekranın üstündeki sarı ampullü ipucuna bakın: "Biraz yaklaşın", "Telefonu kâğıda paralel tutun", "Işık yansıyor", "Ortam karanlık · feneri açın" gibi.'),
    ], tip: tr('Gölge düşürmemeye çalışın; gün ışığı veya tavan ışığı en iyisidir.')),
    GuideTopic(tr('Tüm sınıfları toplu okutun'), [
      tr('Aynı sınavı birden çok sınıfa verdiyseniz "Okut"a bastığınızda Netice nasıl okutmak istediğinizi sorar.'),
      tr('"Tüm sınıfları toplu okut" ile bütün sınıfların kâğıtlarını karışık okutun; her kâğıt öğrenci numarasından, şubesinden, kimlik numarasından ya da adından doğru sınıfa yerleşir.'),
      tr('"Sınıfları seçerek okut" yalnız seçtiğiniz sınıfları, "Yalnız … sınıfını okut" yalnız açık sınıfı okutur.'),
      tr('Sınıfı bulunamayan bir kâğıt olursa "Kâğıt kimin?" penceresinden öğrenciyi seçin.'),
      tr('Soru sayısı farklı derslerin formları tek PDF\'te karışık olsa da her kâğıt kendi dersine ve sınıfına yerleşir. PDF sayfaları aynı anda birkaç tane okunduğu için tarama hızlı biter.'),
    ], tip: tr('"Seçimimi hatırla" işaretlenirse bir daha sorulmaz. Ayarlar > Okuma bölümünden değiştirebilirsiniz.')),
    GuideTopic(tr('Telefonla okutun, bilgisayara düşsün'), [
      tr('Bilgisayarda sınavı açın, "Kâğıt okut" ekranında "Telefondan al"a basın; ekranda 4 haneli bir kod çıkar.'),
      tr('Telefonda ana sayfadaki "Okut"a dokunun ve listenin altındaki "Bilgisayara okut"u seçin.'),
      tr('Listede bilgisayara dokunup kodu yazın. Görünmezse "Adresi elle yaz" ile bilgisayardaki adresi girin.'),
      tr('Kâğıtları telefonun kamerasına gösterin; her sonuç anında bilgisayardaki sınava düşer.'),
    ], tip: tr('Telefon ile bilgisayar aynı Wi-Fi ağında olmalıdır. İnternet, hesap ya da dosya aktarma gerekmez.')),
    GuideTopic(tr('Fotoğraf veya PDF\'ten okuma'), [
      tr('Bilgisayarda "PDF / tarama yükle" ile tarayıcıdan aldığınız çok sayfalı PDF\'i veya fotoğrafları seçin.'),
      tr('Her sayfa ayrı bir kâğıt olarak okunur.'),
      tr('Telefonda okutma ekranındaki "Galeriden" ile önceden çektiğiniz fotoğrafların hepsini birden seçebilirsiniz. Uygulama hepsini sırayla okur, ilerlemeyi gösterir ve sonunda kaç kâğıdın okunduğunu, hangilerinin kontrol beklediğini özetler.'),
      tr('"Yalnızca sorunlular" ile okunamayan veya kontrol bekleyen kâğıtları ayıklayabilirsiniz.'),
    ]),
    GuideTopic(tr('Kontrol ve düzeltme'), [
      tr('Okunan bir kâğıda dokunun; işaretlenen şıklar görünür.'),
      tr('Belirsiz (iki şık işaretli veya çok silik) sorular sarı uyarıyla gösterilir; dokunarak düzeltebilirsiniz.'),
      tr('Eşleşmeyen kâğıtta öğrenciyi listeden seçin.'),
    ]),
    GuideTopic(tr('Okunamayan kâğıtlar'), [
      tr('Okunamayan her kâğıt görüntüsüyle saklanır ve yanında nedeni yazar: bulanık, soluk, çok karanlık, köşe kareleri bulunamadı ya da boş sayfa.'),
      tr('Her nedenin altında ne yapmanız gerektiği, ölçülen değer ve köşe kareleri haritası görünür. Bir nedene dokunursanız yalnız o nedenle okunamayan kâğıtlar listelenir.'),
      tr('"Tümünü yeniden oku" kâğıtları dört yönde yeniden okumayı dener. Okunamayan kâğıdı açıp cevaplarını elle de girebilirsiniz; elle girişte kitapçık türünü seçmek zorunludur.'),
      tr('Kâğıt başka bir öğrenciye eşleştiyse "Form bu öğrenciye aittir" ile doğru öğrenciye verin.'),
    ], tip: tr('Kitapçık türü boş ya da çift işaretli kâğıtlar ve aynı cevap anahtarına sahip kitapçıklar (ör. B ile G) için uyarı çıkar; bu kâğıtlar kontrol listesine düşer.')),
  ]),
  GuideSection(tr('Sonuçlar ve raporlar'), 'report', [
    GuideTopic(tr('Son sınavlar: Tümü, Sınıflar, Dersler'), [
      tr('Ana sayfadaki Son sınavlar bölümünü üç biçimde görebilirsiniz: Tümü (her sınav ayrı kart), Sınıflar (sınıfa göre gruplu) ve Dersler (aynı dersin bütün şubeleri tek kartta).'),
      tr('Ders kartında sınıf sayısı, okunan kâğıt, kontrol bekleyenler ve ortalama görünür; karta dokununca şubeler açılır.'),
      tr('En yeni, ada göre, ortalamaya göre ya da kontrol bekleyene göre sıralayın; tarih aralığı ve duruma göre süzün. Arama kutusuyla sınav adı, sınıf ya da ders bulun.'),
    ], tip: tr('Seçtiğiniz görünüm ve sıralama saklanır; uygulamayı yeniden açtığınızda aynı düzende gelir.')),
    GuideTopic(tr('Sınav raporu'), [
      tr('Sınav ekranındaki "Analiz" bölümünde ortalama, başarı dağılımı, soru analizi ve kazanım başarısı görünür.'),
      tr('"Sınav raporu" tüm bunları resmi formatta, yazdırılabilir şekilde verir.'),
    ]),
    GuideTopic(tr('Öğrenci karnesi ve veliye gönderme'), [
      tr('Sonuç listesinde bir öğrenciye dokunun.'),
      tr('"Karneyi önizle" ile PDF karnesini görün, "Karneyi veliye gönder" ile gönderim yolunu seçin: WhatsApp, e-posta, SMS, Telegram, Viber, LINE, paylaşım menüsü ya da PDF kaydet.'),
      tr('Bütün sınıf için sınav ekranındaki menüden "Velilere toplu gönder"i açın. "Sıradaki" her veliye kendi çocuğunun karnesini hazır mesajla açar; gönderip döndüğünüzde sıradaki kendiliğinden açılır.'),
      tr('Veli telefonu, 2. veli telefonu ve veli e-postasını öğrenciyi düzenleyerek ya da Excel sütunlarıyla girin. Mesajı "Mesajı düzenle" ile kendi şablonunuza çevirebilirsiniz.'),
      tr('Tüm sınıfın karnelerini tek PDF olarak almak için sınav ekranındaki "Öğrenci karnesi"ni kullanın.'),
    ]),
    GuideTopic(tr('Toplu belge çıktısı'), [
      tr('Sınav ekranındaki üç nokta menüsünden "Toplu belge çıktısı"nı ya da Sonuçlar listesinin üstündeki "Toplu çıktı"yı açın.'),
      tr('Hangi belgelerin çıkacağını işaretleyin: karne, öğrenci geçmişi ve gelişimi, işaretli kâğıt, cevap çizelgesi, tekrar testi, değerlendirme kâğıdı, dönem karnesi, tebrik belgesi.'),
      tr('Öğrencileri ve sıralamayı (numara, ad, soyad, puan) seçin; belgeler öğrenci öğrenci ya da belge belge dizilebilir.'),
      tr('Hepsini tek PDF olarak yazdırın, kaydedin ya da paylaşın. İsterseniz her öğrenci ayrı PDF olarak tek ZIP dosyasında gelir.'),
    ], tip: tr('"Çift taraflı baskıya hazırla" ile her öğrencinin belgeleri yeni yaprakta başlar; kâğıtlar karışmaz.')),
    GuideTopic(tr('Sınav menüsündeki diğer işler'), [
      tr('Sınav ekranının sağ üstündeki üç nokta menüsünde raporların yanında hazır işler de vardır.'),
      tr('"Classroom / Moodle\'a aktar" notları Google Classroom ya da Moodle\'ın içe aktarabildiği dosyaya kaydeder.'),
      tr('"Kişiye özel tekrar testi" her öğrenciye kendi yanlışlarına benzer sorulardan bir test hazırlar; "Eşdeğer telafi sınavı" sınava giremeyenler için aynı konu ve zorlukta yeni bir sınav kurar.'),
      tr('Sonuç etiketi, öğretim önerileri ve öğrenci değerlendirme kâğıdı da bu menüdedir.'),
    ]),
    GuideTopic(tr('Raporları yakınlaştırın'), [
      tr('Bütün rapor, karne ve belge önizlemelerinde sağ alt köşedeki + ve − düğmeleriyle yakınlaştırıp uzaklaştırın.'),
      tr('Telefonda iki parmakla ya da çift dokunarak, bilgisayarda Ctrl + fare tekerleği ya da Ctrl + / − / 0 ile de yakınlaştırabilirsiniz.'),
    ]),
    GuideTopic(tr('Okunan formlar toplu çıktı'), [
      tr('Sınav ekranındaki üç nokta menüsünden ya da Sınavlar listesinin üstündeki onay işaretli kâğıt simgesinden "Okunan formlar toplu çıktı"yı açın.'),
      tr('Dersleri (sınavları) ve sınıfları seçin; hepsi varsayılan olarak seçilidir.'),
      tr('Sıralamayı (sınıfa, derse ya da öğrenciye göre), öğrenci sırasını, sayfaya bir ya da iki kâğıt düzenini ve ayırıcı sayfayı seçin.'),
      tr('"Önizle ve yazdır" bütün okunan kâğıtları doğru ve yanlışları işaretlenmiş olarak tek PDF\'te verir. İsterseniz sınıf, ders ya da öğrenci başına ayrı PDF\'ler tek ZIP dosyasında gelir.'),
    ], tip: tr('Kâğıdın fotoğrafı okutulurken saklanır; fotoğrafı olmayan kâğıtlar çıktıya giremez.')),
    GuideTopic(tr('Excel ve e-Okul'), [
      tr('"Excel sonuç belgesi" kurum başlıklı, renkli başlık satırlı, sınıf ortalamalı ve imza alanlı bir Excel dosyası hazırlar. Ortak sınavda her sınıf ayrı sayfadadır; genel özet, tüm öğrencilerin sıralaması ve soru analizi sayfaları da eklenebilir.'),
      tr('Kaydetmeden önce ekrandaki önizlemede sayfaları tek tek görebilirsiniz. Bütün ayrıntıların düz listesi için "Düz liste (CSV)"yi kullanın.'),
      tr('"e-Okul listesi" okul numarasına göre sıralı, tam sayıya yuvarlanmış puanları verir; e-Okul\'a not girerken yanınızda açık tutun.'),
    ]),
    GuideTopic(tr('Dönem sonu raporu'), [
      tr('Ana ekrandaki "Dönem sonu raporu"nu açın; sınıfı ve dönemi seçin.'),
      tr('Dahil edilecek sınavları işaretleyin ve gerekirse ağırlık verin (1×, 2×, 3×).'),
      tr('"Not çizelgesi" dönem sonu notlarını, "Kazanım karneleri" her öğrencinin dönem boyunca kazanım başarısını verir.'),
    ]),
    GuideTopic(tr('Ülkenizin not sistemi'), [
      tr('Ayarlar > "Not sistemi"ni açın.'),
      tr('Hazır sistemlerden birini seçin (Türkiye 5\'li, üniversite AA–FF, ABD A–F, Almanya 1–6, Fransa 20 üzerinden ve diğerleri).'),
      tr('Listede yoksa "Kendim yazacağım" ile düzeylerin adını ve alt sınırını yazın (2–12 düzey).'),
      tr('Karneler, raporlar ve grafikler bu düzeylerle hazırlanır.'),
    ], tip: tr('Puanı 100 yerine 20 ya da 10 üzerinden vermek için Sınav ayarları > "Tam puan"ı değiştirin.')),
    GuideTopic(tr('Şube karşılaştırması'), [
      tr('Aynı sınavı birden çok şubede yaptıysanız ana ekrandaki "Şube karşılaştırması" şubeleri yan yana gösterir.'),
      tr('Öne çıkanlar, genel ortalamaya göre fark, geçme ve katılım oranı, özet tablo ve soru soru doğru oranları herkese açıktır.'),
      tr('Pro ile her şubenin puan yayılımı, başarı düzeyleri, doğru / yanlış / boş dağılımı, en çok ayrışan sorular ve sınıf birincileri de görünür.'),
    ]),
    GuideTopic(tr('Genel analiz'), [
      tr('Ana ekrandaki "Genel analiz" tüm sınıfların ve sınava giren tüm öğrencilerin sonuçlarını bir arada gösterir.'),
      tr('Üstten dönemi (tüm zamanlar, son 30 gün, son 90 gün) ve sınıfları seçerek daraltın.'),
      tr('Genel başarı, katılım, sınıf sıralaması, başarı düzeyleri ve sınav listesi herkese açıktır; Pro ile puan dağılımı, gelişim çizgileri, en başarılı, en çok gelişen ve desteğe ihtiyaç duyan öğrenciler ile kazanım özeti eklenir.'),
      tr('Sağ üstteki PDF düğmesiyle tüm istatistiği rapor olarak alabilirsiniz.'),
    ]),
  ]),
  GuideSection(tr('Sonuçlarım'), 'results', [
    GuideTopic(tr('Sonuçlarım karekodu'), [
      tr('Sınav ekranındaki menüden Sonuçlarım karekodu\'nu açın. Her öğrenci kendi sonucunu taşıyan şifreli bir karekod alır; sonuç hiçbir sunucuya gönderilmez.'),
      tr('Öğrencinin sonucu neyle açacağını seçin: kişisel şifre, okul numarası, veli telefonunun ya da kimlik numarasının son 4 hanesi ya da sınıfa ortak şifre.'),
      tr('Süreyi ve görünecek bilgileri (puan, net, sıra, kazanım…) seçtikten sonra karekod kartlarını önizleyin; sayfada 8 kart, 4 büyük kart ya da her öğrenciye bir sayfa.'),
      tr('Kartları yazdırın ya da PDF olarak kaydedin. Bağlantı listesi, karekod bağlantılarını Excel dosyası olarak verir.'),
    ], tip: tr('Öğrenci ya da veli karekodu telefon kamerasıyla okutur; sonuç neticeoptik.com/sonuc sayfasında ya da Netice uygulamasında Profil › Sonuçlarım\'da açılır. Hesap gerekmez.')),
    GuideTopic(tr('Telefonsuz sonuç dağıtımı'), [
      tr('Öğrencilerin akıllı telefon kullanmadığı askerî okul, polis ve jandarma okulları için. Sınav menüsünden Telefonsuz sonuç dağıtımı\'nı açın; her öğrenciye bu sınava özel bir sonuç kodu verilir.'),
      tr('Her öğrencinin adı ve sonuç kodu yazılı kartları basıp kesin, elden dağıtın.'),
      tr('Adı dışta, sonucu içeride kalan fişi katlayıp kenarlarından yapıştırın.'),
      tr('Ad yazmayan listeyi panoya asın ya da projeksiyonda gösterin; öğrenci kendini kodunun son 4 karakteriyle bulur.'),
    ], tip: tr('Sonuç köşesi ve akıllı tahtada öğrenci kodunu yazar, yalnız kendi sonucunu görür; ekran kendiliğinden kapanır. Tam ekrandan çıkmak için eğitmen şifresi koyabilirsiniz. İnternet ve sunucu gerekmez.')),
  ]),
  GuideSection(tr('Soru bankası ve kitapçık'), 'library', [
    GuideTopic(tr('Konudan sınava, tek yolda'), [
      tr('Ana sayfadaki yeşil "Konudan sınava" kartına ya da Kütüphane\'deki aynı adlı düğmeye dokunun.'),
      tr('1. adımda yapay zekâyla yeni bir ders notu yazdırın ya da kütüphanenizdeki bir notu seçin.'),
      tr('Sonra sırayla: istediğiniz sınav tarzında soru üretin, soruları bankaya ekleyin, kitapçığı hazırlayın, sınavı ve optik formu oluşturun, kâğıtları okutun, analizleri açın.'),
      tr('Her adımın yanında yaptığınız işin durumu görünür; kaldığınız yerden devam edersiniz.'),
    ], tip: tr('Bütün yol tek ekrandadır: konu → kaynakçalı not → soru → kitapçık → optik form → okuma → analiz.')),
    GuideTopic(tr('Yapay zekâyla ders notu hazırlayın'), [
      tr('Kütüphane\'de "Yapay zekâyla not hazırla"ya dokunun.'),
      tr('Konuyu, dersi ve sınıf düzeyini yazın. İsterseniz müfredatı ya da sınavı (MEB programı, LGS, IB, AP, A Level…) ve kazanımları ekleyin.'),
      tr('Not türünü (konu anlatımı, özet, hap bilgi, çalışma kâğıdı, ders planı, çalışma rehberi, soru-cevap, örnek olay) ve uzunluğu seçin. Örnekler, kavram sözlüğü, formüller, kavram yanılgıları gibi ekleri işaretleyin.'),
      tr('"İnternette güvenilir kaynak ara" açıkken yapay zekâ bakanlık, üniversite ve ansiklopedi gibi kaynakları bulur, metinde [1], [2] diye atıf yapar ve kaynakçayı ekler.'),
      tr('Kendi kaynaklarınızı (kütüphanedeki notlar ya da yapıştırdığınız metin) ve kendi not tarzınızı da ekleyebilirsiniz.'),
    ], tip: tr('Kaynaklar yalnız gerçek arama sonuçlarından alınır; uydurma kaynak eklenmez. Notu ve kaynakları yine de kontrol edin. Bir not 5 soru hakkı kullanır (çok uzun not 8).')),
    GuideTopic(tr('Hazırlayan, kaynakça ve atıf biçimi'), [
      tr('Not sizin adınızla kaydedilir. Adınız "Hazırlayan" alanında yazar; kurum bilgilerinizdeki öğretmen adı kendiliğinden gelir.'),
      tr('Notu düzenlerken "Kaynakça" bölümünden kaynak ekleyin, sıralayın ya da silin. Metinde [1], [2] diye atıf yapın; numara listedeki sıradır.'),
      tr('Atıf biçimini seçin: APA, MLA, Chicago, Harvard, IEEE, Vancouver, İSNAD, ISO 690, DIN 1505, ГОСТ, ABNT ya da Sade.'),
      tr('Notun PDF\'inde kapakta "Hazırlayan", sonda Kaynakça ve "© yıl Ad Soyad" satırı basılır.'),
    ]),
    GuideTopic(tr('Soru tarzı seçin (LGS, TYT, SAT, IB…)'), [
      tr('Nottan soru üretirken "Soru tarzı" satırına dokunun.'),
      tr('Hazır tarzlardan birini seçin: sınıf içi sınav, MEB yazılı, LGS, TYT, AYT, KPSS, ALES, YDS, MSÜ, Polis Akademisi ile PISA, TIMSS, SAT, ACT, AP, IB, IGCSE, A Level, Abitur, Bac, Gaokao, ENEM, JEE ve daha birçoğu.'),
      tr('İsterseniz soru biçimlerini (öncüllü, bağlamlı, veri/grafik okumalı, paragraflı, olumsuz kök, günlük hayat…) ve Bloom düşünme düzeyini seçin.'),
      tr('"Hangi konudan sorulsun?" ile notun yalnız bazı bölümlerinden ya da kendi yazdığınız bir odaktan soru isteyin.'),
    ], tip: tr('Sorular yalnız tarzı örnek alır; hiçbir sınavdan soru kopyalanmaz.')),
    GuideTopic(tr('Kendi sınav tarzınızı tanımlayın'), [
      tr('Soru tarzı penceresinde "Kendi tarzımı tanımla"ya dokunun.'),
      tr('Tarzınıza ad verin ve kendi sözlerinizle anlatın (ör. kökler kısa bir senaryoyla başlar, her testte iki grafik sorusu olur).'),
      tr('2–6 örnek soru yapıştırın ya da "Bankadaki sorularımdan örnek al" ile seçin. Şık sayısını, biçimleri ve şekilli soruları belirleyin.'),
      tr('Tarzınız "Tarzlarım" altında saklanır; her soru üretiminde tek dokunuşla seçersiniz.'),
    ], tip: tr('Hangi ülkede, hangi sınava hazırlarsanız hazırlayın tarzınızı tanımlayabilirsiniz. Yapay zekâ yeni sorular yazar; örneklerinizi kopyalamaz.')),
    GuideTopic(tr('Şekilli ve grafikli sorular'), [
      tr('Soru üretirken "Şekil, grafik ve tablolu sorular"ı açın.'),
      tr('Yapay zekâ gereken sorularda geometri şekli, grafik, sayı doğrusu ya da şema çizer; şekil sorunun görseli olarak eklenir.'),
      tr('Şekiller kitapçıkta, PDF\'te ve Word\'de soruyla birlikte basılır. Beğenmediğiniz şekli soru düzenleyicide değiştirebilir ya da silebilirsiniz.'),
    ]),
    GuideTopic(tr('Soru bankasına soru ekleyin'), [
      tr('Alttaki "Kütüphane" sekmesini açın ve "Soru ekle"ye dokunun.'),
      tr('"Soru yaz" ile metni, şıkları, görseli ve çözümü tek tek girin; doğru şıkkın harfine dokunun.'),
      tr('"PDF ya da fotoğraftan kes" ile kitap veya deneme sayfasını açın, sorunun çevresine dikdörtgen çizin, doğru cevabı seçip "Soru olarak ekle"ye basın.'),
      tr('Çok sayıda soru için "Excel şablonunu indir"i doldurup "Excel\'den aktar" ile tek seferde ekleyin.'),
      tr('Her soruya ders, sınıf, konu ve kolay / orta / zor etiketi verin; süzgeçler ve otomatik seçim bunlarla çalışır.'),
    ], tip: tr('Banka tamamen bu cihazda saklanır. Başka cihaza ya da meslektaşınıza "Banka paketini paylaş" ile aktarabilirsiniz.')),
    GuideTopic(tr('Klasörlerle düzenleyin'), [
      tr('Kütüphane › Notlar ya da Sorular sekmesinde ekle düğmesinden "Yeni klasör"ü seçin ve klasöre ad verin (ör. 1. Hafta · Kuvvet ve Hareket).'),
      tr('Üstteki klasör şeridinden bir klasöre dokununca yalnız onun içindekiler görünür; o sırada eklediğiniz not ya da soru da o klasöre girer.'),
      tr('Notları ya da soruları seçip başka klasöre taşıyabilirsiniz. Klasörün adını değiştirmek ya da silmek için üç nokta menüsünü kullanın.'),
      tr('Birden çok PDF ya da Word belgesini aynı anda ekleyebilirsiniz; "her belgeye ayrı klasör" ile her belge kendi klasörüne yerleşir.'),
    ], tip: tr('Ders notlarının ve soru bankasının klasörleri ayrıdır. Klasörü silerken içindekileri kütüphanede bırakabilirsiniz.')),
    GuideTopic(tr('Konu özeti ve hap bilgi ekleyin'), [
      tr('Kütüphane › Notlar sekmesinde "Not ekle"ye dokunun.'),
      tr('Hap bilgi kısa bir kural ya da formüldür; konu özeti daha uzun ders notudur.'),
      tr('Notu elle yazabilir, PDF / Word belgesinden aktarabilir ya da fotoğrafını çekebilirsiniz (telefonda fotoğraftaki yazı da okunur).'),
      tr('Notun konusunu sınavdaki konu adıyla aynı yazın; böylece analizde o konuda zayıf kalan öğrencilere önerilir.'),
    ]),
    GuideTopic(tr('Nottan soru üretin (yapay zekâ)'), [
      tr('Kütüphane › Notlar\'da bir notu açın ve "Bu nottan soru üret"e dokunun.'),
      tr('Soru sayısını, şık sayısını, zorluğu ve soru türlerini seçin. İlkokul notlarında "Çocuklar için (ilkokul)" kendiliğinden açılır.'),
      tr('Zorlukta "Yüzdeyle"yi seçerseniz kolay, orta ve zor oranlarını yazarsınız; sorular bu oranla üretilir ve zorluklarıyla etiketlenir.'),
      tr('Yapay zekâ sorular, doğru cevaplar ve kısa çözümler önerir. Her soruyu kontrol edin, gerekirse düzenleyin ve beğendiklerinizi bankaya ekleyin.'),
      tr('Bu özellik internet kullanır; notun metni yalnız soru üretmek için gönderilir ve saklanmaz.'),
    ], tip: tr('Ücretsiz denemede toplam 20 soru, Netice Pro\'da ayda 50, Pro + Yapay Zekâ\'da ayda 300 soru hakkınız vardır. Hak bitince ek soru paketi alabilirsiniz.')),
    GuideTopic(tr('Çocuklar için kitapçık (ilkokul)'), [
      tr('Kitapçık sihirbazının "Görünüm" adımında şablon olarak "Çocuk / İlkokul"u seçin.'),
      tr('İri yazı, renkli soru numaraları, A–B–C şıkları ve çocuklara uygun yönerge gelir.'),
      tr('30 soruya kadar cevaplar ilk sayfanın köşesindeki küçük kutuya işaretlenir ve telefonla okunur; ayrı optik form gerekmez.'),
      tr('İsimli cevap kartlarını sınav ekranındaki "Form yazdır" ile basabilirsiniz. Çocuk sınavlarının karnesi de yıldızlı, sade bir tasarımla çıkar.'),
    ]),
    GuideTopic(tr('Soru kitapçığı oluşturun'), [
      tr('Kütüphane › Kitapçıklar sekmesinde "Yeni kitapçık"a dokunun.'),
      tr('Soruları "Bankadan seç" ile tek tek ya da "Otomatik seç" ile sayı ve kolay / orta / zor oranı vererek seçin; sürükleyerek sıralayın.'),
      tr('"Ders notlarından" ile kütüphanedeki notlarınızı seçin: konularındaki soruları ekleyin, nottan yeni soru üretin ya da notu kitapçığın sonuna koyun.'),
      tr('"Görünüm" adımında resmi başlık, süre, yönerge, tek / iki sütun, yazı boyutu ve kâğıt boyutunu ayarlayın.'),
      tr('"Kitapçık" adımında A–H arası kitapçık sayısını, soruların ve şıkların karışmasını, puanlamayı ve cevap anahtarı, çözümlü kitapçık, hap bilgi eki gibi ekleri seçin.'),
      tr('"Önizleme"de PDF\'i yazdırın ya da paylaşın, sonra "Sınav oluştur" ile sınavı sınıflarınız için tek dokunuşla açın.'),
    ], tip: tr('"Sınav oluştur" cevap anahtarını, kitapçık sıralarını, karışan şıkları ve konuları kendisi girer. Optik formu sınav ekranındaki "Form yazdır" ile basın.')),
    GuideTopic(tr('Zorluk yüzdesi ve birden fazla ders'), [
      tr('"Otomatik seç" penceresinde kolay, orta ve zor için yüzde yazın; toplam %100 olmalı. Soru sayısı bu oranla paylaştırılır.'),
      tr('Hazır oranlarla tek dokunuşta doldurun: Dengeli 30/50/20, Kolay ağırlıklı 50/40/10, Seçici 20/40/40 ya da Eşit.'),
      tr('"Birden fazla ders" seçerseniz her dersten kaç soru olacağını ayrı ayrı yazarsınız.'),
      tr('"Her derse ayrı zorluk oranı"nı açarak her derse kendi kolay/orta/zor yüzdesini verin. Kapalıysa aynı oran bütün derslere uygulanır.'),
    ]),
    GuideTopic(tr('Kapak, logo ve yazı tipi'), [
      tr('Kitapçık sihirbazının "Görünüm" adımında "Kapak sayfası"nı açın.'),
      tr('Kapak tasarımını seçin: Sade, Resmî, Modern, Sınav merkezi, Akademi / Kurum, Üniversite ya da Çocuk dostu.'),
      tr('"Kurum logosu"ndan kütüphanedeki logolarınızdan birini seçin; logo kapağa ve ilk sayfa başlığına basılır.'),
      tr('Aynı adımda yazı tipini ve soru, başlık puntosunu seçin. Yeni kitapçık son seçtiğiniz kapağı ve logoyu hatırlar.'),
    ]),
    GuideTopic(tr('Kurum logosu yükleyin'), [
      tr('Kütüphane › Logolar sekmesinde "Logo yükle"ye dokunun ve okulunuzun, kursunuzun ya da akademinizin logosunu (PNG, JPG) seçin.'),
      tr('Yıldızlı "Varsayılan logo" yeni kitapçıklarda ve optik formlarda kendiliğinden kullanılır.'),
      tr('Üç nokta menüsünden logonun adını değiştirin, varsayılan yapın ya da silin. Daha önce basılmış kitapçıklar etkilenmez.'),
    ]),
    GuideTopic(tr('Analiz ve hap bilgi önerileri'), [
      tr('Kütüphane › Analiz sekmesinde zorluk dağılımını ve hangi konuda kaç soru ve not olduğunu görürsünüz.'),
      tr('Bankadan yapılan sınavlar okutuldukça her sorunun gerçek zorluğu hesaplanır; etiketi yanlış olanları tek dokunuşla güncelleyebilirsiniz.'),
      tr('Sınav analizinde "Zayıf konular ve hap bilgiler" kartından sınıfa çalışma föyü (PDF) alabilirsiniz.'),
      tr('Öğrenci karnesinde "Çalışması gereken konular" bölümü, öğrencinin zayıf kaldığı konuların hap bilgileriyle otomatik dolar.'),
    ]),
  ]),
  GuideSection(tr('Netice Pro'), 'pro', [
    GuideTopic(tr('Planlar'), [
      tr('Profil > "Netice Pro"ya dokunun. Planlar ve güncel fiyatlar orada görünür.'),
      tr('Pro · yıllık: bütün raporlar, karneler, Drive yedeği, A–H kitapçıklar ve ayda 50 yapay zekâ sorusu.'),
      tr('Pro + Yapay Zekâ · yıllık: Pro\'nun hepsi ve ayda 300 yapay zekâ sorusu. Nottan sık soru üretenler için.'),
      tr('Sınav dönemi paketi: 3 ay Pro, tek seferlik ödeme, kendiliğinden yenilenmez.'),
    ], tip: tr('Okumak, sonuçlar ve Excel her zaman ücretsizdir. Bütün Pro özellikleri ilk sınavınızı eklediğiniz günden başlayarak 30 gün ücretsiz denenir.')),
    GuideTopic(tr('Yapay zekâ soru hakkı ve ek paket'), [
      tr('Aylık soru hakkınız her ay yenilenir; kalan hakkınızı soru üretme ekranında görürsünüz.'),
      tr('Hakkınız bitince Netice Pro ekranındaki "Ek soru paketi" ile 200 soru alabilirsiniz. Ek paket tek seferliktir ve süresi dolmaz.'),
      tr('Önce aylık hak, o bitince ek paket kullanılır.'),
    ]),
    GuideTopic(tr('Kampanyalar ve fiyat güvencesi'), [
      tr('Okula dönüş (Eylül), Öğretmenler Günü (20–30 Kasım) ve karne dönemlerinde yıllık planlar ilk yıl indirimlidir. Kampanya varsa Netice Pro ekranının üstünde görünür.'),
      tr('Arkadaşınızın davet koduyla yıllık Pro ilk yıl %15 indirimli olur; siz davet ettiğinizde her arkadaşınız için 1 ay ek Pro kazanırsınız.'),
      tr('Fiyat güvencesi: abone olduğunuz fiyat, aboneliğiniz sürdükçe değişmez.'),
    ]),
    GuideTopic(tr('Okul / zümre paketi'), [
      tr('Aynı okuldan 5 ve daha fazla öğretmen birlikte alırsa her öğretmene Pro indirimli olur (5–9 öğretmen %25, 10–24 %35, 25–49 %45; 50 ve üzeri özel teklif).'),
      tr('Netice Pro ekranındaki "Okul / zümre paketi"ne dokunun, okul bilgilerinizi ve öğretmen sayısını girin, "Okulunuza teklif isteyin"e basın.'),
      tr('Teklif onaylanınca okulunuza bir kurum kodu verilir. Her öğretmen bu kodu Profil > "Kurum lisansı" ekranına girer.'),
    ]),
  ]),
  GuideSection(tr('Silme ve düzeltme'), 'fix', [
    GuideTopic(tr('Sınavları seçip silin'), [
      tr('Ana sayfayı aşağı kaydırın ve "Son sınavlar" bölümündeki "Seç ve sil"e dokunun. Bir sınav kartına uzun basarak da seçmeye başlayabilirsiniz.'),
      tr('Her kartın köşesinde bir seçim dairesi çıkar. Silmek istediğiniz sınavlara dokunun ya da "Tümünü seç"i kullanın.'),
      tr('Çöp kutusuna dokunup onaylayın. Öğrencileriniz ve sınıflarınız silinmez.'),
    ], tip: tr('Yanlışlıkla silerseniz altta beliren "Geri al" düğmesine 6 saniye içinde dokunun.')),
    GuideTopic(tr('Başka listelerde toplu seçip silin'), [
      tr('Aynı seçme düzeni öğrenci listelerinde, okunan kâğıtlarda, şablonlarda, kitapçıklarda, kazanım listelerinde ve kütüphane notlarında da vardır: "Seç ve sil"e dokunun ya da bir öğeye uzun basın.'),
      tr('Silmeden önce Netice birlikte silinecekleri (ör. öğrencinin kâğıtları) ve yerinde kalacakları gösterir.'),
      tr('Bilgisayarda Ctrl+A hepsini seçer, Delete seçilenleri siler, Esc seçimden çıkar.'),
    ], tip: tr('Yanlışlıkla silerseniz altta beliren "Geri al" düğmesine 6 saniye içinde dokunun.')),
    GuideTopic(tr('Bir kâğıdı silin veya yeniden okutun'), [
      tr('Sonuçlar listesinde öğrenciye dokunun.'),
      tr('"Bu okumayı sil" yalnızca bu kâğıdı siler. Öğrenci kaydı kalır, kâğıdı yeniden okutabilirsiniz.'),
    ]),
    GuideTopic(tr('Kontrol ve düzeltme'), [
      tr('Okunan bir kâğıda dokunun; işaretlenen şıklar görünür.'),
      tr('Belirsiz (iki şık işaretli veya çok silik) sorular sarı uyarıyla gösterilir; dokunarak düzeltebilirsiniz.'),
      tr('Eşleşmeyen kâğıtta öğrenciyi listeden seçin.'),
    ]),
  ]),
  GuideSection(tr('Ayarlar ve verileriniz'), 'data', [
    GuideTopic(tr('Yazı tipi ve punto'), [
      tr('Ayarlar > Görünüm\'de "Yazı tipi"nden uygulamanın yazısını seçin. 68 hazır yazı tipi vardır; "Tümünü göster" ile hepsini görürsünüz.'),
      tr('Kütüphane düğmesiyle toplam 1.800\'den fazla yazı tipini dile ve gruba göre arayın; indirdiğiniz yazı internetsiz de çalışır.'),
      tr('"Yazı boyutu" bütün ekranlardaki yazıları büyütür ya da küçültür. "Belgelerin yazı tipi" kitapçık, rapor, karne ve Word belgelerine geçer.'),
      tr('Resmî başlığın ve imzanın yazı stilini Kurum bilgileri\'nden, soru puntosunu kitapçık oluştururken seçersiniz.'),
    ]),
    GuideTopic(tr('Belgelerdeki mağaza rozetleri'), [
      tr('Raporların, karnelerin, kitapçıkların ve optik formların altında resmî mağaza rozetleri ve indirme karekodu bulunur. Belgeyi gören meslektaşlarınız Netice\'yi buradan indirebilir.'),
      tr('Ayarlar > Belgeler > "Belgelerdeki mağaza rozetleri"nden nerede görüneceğini (raporlar, optik formlar, Word), mağazaları, karekodu, şerit görünümünü ve rozet boyunu seçin.'),
      tr('Ücretsiz sürümde rozetler açık kalır; Netice Pro ile kapatabilirsiniz.'),
    ]),
    GuideTopic(tr('Çalışırken müzik dinleyin'), [
      tr('Profil\'deki ya da Ayarlar > Ses\'teki "Müzik"e dokunun. Müzik varsayılan olarak kapalıdır.'),
      tr('Batı klasik müziği ve klasik Türk müziğinden bir parçaya dokunun ya da "Karışık çal"ı kullanın.'),
      tr('Müzik çalarken uygulamada gezinebilirsiniz; ekranın altındaki küçük çalardan duraklatın ya da kapatın.'),
      tr('"Yeni çalma listesi" ile kendi listelerinizi oluşturun. Parçaların yanındaki ⋮ düğmesinden listeye ekleyin, sıralayın ve "Bu listeyi çal"a dokunun.'),
      tr('"Telifsiz müzik bul" Wikimedia Commons\'taki telifsiz kayıtlarda konuya göre arar. "Otomatik bul ve ekle" bir konudan 8 parça bulup aynı adlı listeye koyar.'),
      tr('Bir parça ilk çalışında cihaza iner, sonra internetsiz de çalar. Tüm kayıtlar telifsizdir.'),
    ]),
    GuideTopic(tr('Yedekleme'), [
      tr('Netice çevrimdışı çalışır; verilerinizi yalnızca bu telefonda (veya bilgisayarda) saklar, internete göndermez.'),
      tr('Uygulama her gün kendiliğinden bir yedek alır (son 14 gün).'),
      tr('Telefon değiştirirken veya bilgisayara geçerken Ayarlar > "Yedeği dosyaya kaydet" ile yedek alın, yeni cihazda "Yedekten geri yükle" ile açın.'),
    ], tip: tr('Uygulamayı silmeden önce mutlaka yedeği dosyaya kaydedin; aksi hâlde veriler silinir.')),
    GuideTopic(tr('Verileri silme'), [
      tr('Tek bir öğrenciyi, sınavı veya kâğıdı kendi ekranından silebilirsiniz.'),
      tr('Okunan kâğıtların görüntüsü (İşaretli kâğıdı gör) yalnızca bu cihazda durur ve yedeğe eklenmez; sınavı sildiğinizde görüntüler de silinir.'),
      tr('Ayarlar > "Tüm verileri sil" bu cihazdaki bütün bilgileri siler; onay için "SİL" yazmanız istenir.'),
      tr('Google Drive yedeğini Ayarlar > Hesap > "Drive\'daki yedeği sil" ile kaldırabilirsiniz.'),
    ]),
  ]),
];

List<Faq> get faqs => <Faq>[
  Faq(tr('Okutma'), tr('Kâğıt okunmuyor, ne yapmalıyım?'),
      tr('Dört köşedeki siyah karelerin görüntüde tam göründüğünden emin olun. Kâğıdı düz bir zemine koyun, gölge ve parlamayı önleyin, telefonu kâğıda paralel tutun. Kâğıt buruşuksa düzeltin.')),
  Faq(tr('Okutma'), tr('Kurşun kalem mi, tükenmez kalem mi kullanılmalı?'),
      tr('Koyu yumuşak kurşun kalem (2B) en iyi sonucu verir. Tükenmez ve keçeli kalem de okunur. Daireyi taşırmadan tamamen doldurmak yeterlidir.')),
  Faq(tr('Okutma'), tr('Öğrenci yanlış şıkkı silip başkasını işaretlemiş. Ne olur?'),
      tr('İyi silinen işaretler boş sayılır. Silgi izi koyu kalırsa uygulama o soruyu "belirsiz" diye sarıyla gösterir; kâğıda dokunup düzeltebilirsiniz.')),
  Faq(tr('Okutma'), tr('Kâğıt yanlış öğrenciyle eşleşti.'),
      tr('Kâğıda dokunun ve doğru öğrenciyi listeden seçin. Eşleşme okul numarasına göre yapılır; öğrencinin numarayı doğru kodladığından ve listedeki numaranın doğru olduğundan emin olun.')),
  Faq(tr('Okutma'), tr('Formlar barkodlu mu?'),
      tr('Evet. Formun sol kenarındaki kare dizisi makine kodudur. Hangi sınava ve hangi öğrenciye ait olduğunu taşır; başka sınavın kâğıdı okutulursa uygulama bunu fark edip doğru sınava kaydeder.')),
  Faq(tr('Okutma'), tr('Bir kâğıdı iki kez okuttum.'),
      tr('Aynı öğrenciye ait ikinci okuma eskisinin yerine geçer; çift kayıt oluşmaz.')),
  Faq(tr('Formlar'), tr('Formu fotokopiyle çoğaltabilir miyim?'),
      tr('Evet. Fotokopinin küçültülmemiş (%100) ve köşe karelerinin net olması yeterlidir. İsimli formlar yerine boş öğrenci formunu çoğaltıp öğrencilerin numaralarını kodlamasını isteyebilirsiniz.')),
  Faq(tr('Formlar'), tr('Kaç soruya kadar form hazırlanabilir?'),
      tr('Bir sınavda 5 ile 160 arasında soru olabilir; sorular 2 ile 5 arasında şıklı olabilir. 100\'e kadar soru klasik formla, daha fazlası (TYT, KPSS, tüm AYT gibi) daha küçük daireli 5 sütunlu formla tek kâğıda basılır.')),
  Faq(tr('Puanlama'), tr('Sınavda A ve B dışında C, D gibi kitapçıklar da var. Olur mu?'),
      tr('Evet. Sınav ayarları > Kitapçık türü bölümünden kitapçık sayısını 8\'e kadar (A–H) artırabilirsiniz. Her kitapçığın soru sırasını girdiğinizde formda o kadar kitapçık dairesi çıkar; her kâğıt kendi kitapçığının anahtarıyla puanlanır.')),
  Faq(tr('Puanlama'), tr('Yanlışlar doğruyu götürüyor mu?'),
      tr('Varsayılan olarak hayır. Sınav ayarlarında "3 yanlış 1 doğruyu götürür" gibi bir kural seçebilirsiniz.')),
  Faq(tr('Puanlama'), tr('Hatalı bir soruyu iptal edersem ne olur?'),
      tr('İptal edilen soru kimsenin puanına katılmaz; puanlar kalan sorulara göre yeniden hesaplanır. Okutulmuş kâğıtları yeniden okutmanız gerekmez.')),
  Faq(tr('Puanlama'), tr('Cevap anahtarında hata yaptım, kâğıtları yeniden mi okutmalıyım?'),
      tr('Hayır. Anahtarı düzeltin; tüm sonuçlar anında yeniden hesaplanır.')),
  Faq(tr('Puanlama'), tr('Klasik soru puanları nasıl eklenir?'),
      tr('Sınav ayarlarında klasik soruları tanımlayın, kâğıtları okutun, ardından "Klasik puan gir" ekranından her öğrencinin puanını yazın. Eksik puan kalırsa sonuç ekranında uyarı görünür.')),
  Faq(tr('Raporlar'), tr('Raporlarda kurumumun adı görünmüyor.'),
      tr('Profil > Kurum bilgileri ekranından kurum adını ve diğer bilgileri girin. "Resmi yazı başlığı" açıksa tüm PDF\'lerde resmi başlık çıkar.')),
  Faq(tr('Raporlar'), tr('Polis Akademisi, askerî okul ya da üniversitede kullanılabilir mi?'),
      tr('Evet. Profil > Kurum bilgileri ekranında kurum türünü seçin (üniversite, Polis Akademisi, askerî okul, kurs…). Başlık, amir ve öğretmen unvanları ile grup adı (sınıf, bölük, takım, grup) buna göre gelir; hepsini değiştirebilirsiniz. Başka ülkelerde "Türkiye resmi yazı biçimi"ni kapatın.')),
  Faq(tr('Raporlar'), tr('Öğrencilerimiz akıllı telefon kullanmıyor (askerî okul, polis, jandarma). Netice yine işe yarar mı?'),
      applePlatform ? tr('Evet. Netice\'nin bütün işleri Mac bilgisayardan yapılır. Formları kurumun tarayıcısında PDF olarak tarayıp bilgisayarda toplu okutun, sonuçları "Toplu belge çıktısı" ile yazdırıp elden dağıtın, analizi akıllı tahtada isim göstermeden sınıfla inceleyin. İnternet ve hesap gerekmez.') : tr('Evet. Netice\'nin bütün işleri Windows ya da Mac bilgisayardan yapılır. Formları kurumun tarayıcısında PDF olarak tarayıp bilgisayarda toplu okutun, sonuçları "Toplu belge çıktısı" ile yazdırıp elden dağıtın, analizi akıllı tahtada isim göstermeden sınıfla inceleyin. İnternet ve hesap gerekmez.')),
  Faq(tr('Raporlar'), tr('Ülkemin not sistemi farklı. Değiştirebilir miyim?'),
      tr('Evet. Ayarlar > "Not sistemi"nden hazır sistemlerden birini seçin ya da düzeylerin adını ve alt sınırlarını kendiniz girin. Karneler ve raporlar bu sisteme göre hazırlanır.')),
  Faq(tr('Raporlar'), tr('Karneyi veliye nasıl gönderirim?'),
      tr('Sonuç listesinde öğrenciye dokunun ve "Karneyi veliye gönder"i seçin. Açılan paylaşım menüsünden WhatsApp, e-posta veya istediğiniz uygulamayı seçin; hazır bir mesaj da eklenir.')),
  Faq(tr('Raporlar'), tr('Dönem sonu notu nasıl hesaplanıyor?'),
      tr('Seçtiğiniz sınavların puanları 100 üzerinden alınır ve verdiğiniz ağırlıklarla ortalaması hesaplanır. Öğrencinin girmediği sınav ortalamaya katılmaz. Dönem notu, ortalamanın tam sayıya yuvarlanmış hâlidir.')),
  Faq(tr('Raporlar'), tr('Notları e-Okul\'a otomatik aktarabilir miyim?'),
      tr('e-Okul dışarıdan otomatik veri girişine izin vermez. "e-Okul listesi" numara sırasına göre hazırlandığı için notları elle girmek birkaç dakika sürer.')),
  Faq(tr('Okuma'), tr('Kısa quiz formu nedir?'),
      tr('Form yazdır > "Kısa quiz formu" bir A4 kâğıda dört çeyrek A4 form basar (en fazla 20 soru). Kesik çizgiden kesip dağıtın; okuturken her kâğıdı tek tek çekin. Netice formun kısa mı tam mı olduğunu kendisi anlar. Köşedeki QR kod, telefon kamerasıyla okunduğunda kâğıdın hangi quize ve öğrenciye ait olduğunu gösterir.')),
  Faq(tr('Raporlar'), tr('Kişiye özel tekrar testi nasıl hazırlanır?'),
      tr('Sınav ekranında menüden "Kişiye özel tekrar testi"ni seçin. Her öğrenciye, yanlış yaptığı ya da boş bıraktığı soruların konusundan soru bankanızdaki benzer sorular seçilir; konunun hap bilgisi de eklenir. Sorularda konu ya da kazanım yazılı olmalı ve bankada o konudan sorular bulunmalıdır.')),
  Faq(tr('Raporlar'), tr('Bütün sınıfın karnesini velilere nasıl gönderirim?'),
      tr('Sınav ekranında menüden "Velilere toplu gönder"i seçin. Üstten gönderim yolunu seçin: WhatsApp, e-posta (PDF karne ekli ya da yalnız mesaj), SMS, Telegram, Viber, LINE ya da cihazın paylaşım menüsü. "Sıradaki" düğmesi her öğrenci için hazır mesajı açar; gönderip Netice\'ye döndüğünüzde sıradaki kendiliğinden açılır. Veli telefonu ya da e-postası kayıtlıysa doğrudan o veliye gider. Bunları öğrenciyi düzenleyerek ya da Excel listesine "Veli Telefonu", "2. Veli Telefonu", "Veli E-posta" sütunları ekleyerek girebilirsiniz. Mesajı "Mesajı düzenle" ile kendi şablonunuza çevirebilir, tüm karneleri tek ZIP olarak indirebilirsiniz.')),
  Faq(tr('Raporlar'), tr('Veliye gönder bilgisayarda nasıl çalışır?'),
      applePlatform ? tr('Mac\'te bilgisayarın paylaşım penceresi karneyi ve mesajı birlikte açar. "WhatsApp (PDF karneyle)" ve "E-posta (PDF karne ekli)" seçilince karne İndirilenler › Netice klasörüne kaydedilir, klasör açılır ve WhatsApp ya da e-posta programı mesaj yazılmış olarak açılır; PDF\'i sohbete ya da e-postaya sürüklemeniz yeterlidir.') : tr('Windows 10/11 ve Mac\'te bilgisayarın paylaşım penceresi karneyi ve mesajı birlikte açar. "WhatsApp (PDF karneyle)" ve "E-posta (PDF karne ekli)" seçilince karne İndirilenler › Netice klasörüne kaydedilir, klasör açılır ve WhatsApp ya da e-posta programı mesaj yazılmış olarak açılır; PDF\'i sohbete ya da e-postaya sürüklemeniz yeterlidir.')),
  Faq(tr('Raporlar'), tr('Kazanım takip çizelgesi neyi gösterir?'),
      tr('Dönem raporunda "Kazanım takip çizelgesi", seçtiğiniz sınavlarda her kazanımın sınıf başarısını sınav sınav renkli olarak, dönem ortalamasını ve ilk sınavdan son sınava değişimi gösterir. İkinci bölümde her öğrencinin kazanımlardaki dönem başarısı yer alır.')),
  Faq(tr('Ortak sınav'), tr('Sonuçları dosya göndermeden toplayabilir miyim?'),
      tr('Evet, aynı Wi-Fi ağındaysanız. Sınavı hazırlayan öğretmen Ortak sınav > "Aynı Wi-Fi\'daki öğretmenlerle eşitle" > "Toplamaya başla"ya dokunur ve ekrandaki 4 haneli kodu söyler. Diğer öğretmenler aynı ekranda "Ara"ya dokunup kodu yazar: sonuçları gönderir ya da sınavı alır. İnternet gerekmez; veriler yalnızca okulun ağı içinde dolaşır.')),
  Faq(tr('Soru bankası'), tr('Kitapçığı Word\'de düzenleyebilir miyim?'),
      tr('Evet. Kitapçık oluşturucunun önizleme adımındaki "Word" düğmesi kitapçığı .docx belgesi olarak kaydeder; soruları, görselleri ve cevap anahtarını Word\'de değiştirebilirsiniz.')),
  Faq(tr('Soru bankası'), tr('Soru bankası internet gerektirir mi?'),
      tr('Hayır. Sorular, notlar, görseller ve kitapçıklar yalnızca bu cihazda saklanır; internet olmadan çalışır. Yalnızca isteğe bağlı "Nottan soru üret" özelliği internet kullanır.')),
  Faq(tr('Soru bankası'), tr('Ders notumdan otomatik soru üretebilir miyim?'),
      tr('Evet. Notu PDF, Word, fotoğraf ya da elle ekleyin; notu açıp "Bu nottan soru üret"e dokunun. Yapay zekâ çoktan seçmeli sorular, doğru cevaplar ve kısa çözümler önerir; kontrol edip beğendiklerinizi bankaya eklersiniz. İnternet gerekir. Ücretsiz denemede toplam {0} soru, Netice Pro\'da ayda {1}, Pro + Yapay Zekâ\'da ayda {2} soru hakkınız vardır.', [20, 50, 300])),
  Faq(tr('Soru bankası'), tr('İlkokul öğrencileri optik form doldurabilir mi?'),
      tr('Gerek yok. Kitapçık sihirbazında "Çocuk / İlkokul" şablonunu seçin; çocuklar cevaplarını ilk sayfanın köşesindeki küçük kutuya işaretler ve kutu telefonla okunur (30 soruya kadar).')),
  Faq(tr('Soru bankası'), tr('Kitaptaki soruları yazmadan ekleyebilir miyim?'),
      tr('Evet. "PDF ya da fotoğraftan kes" ile sayfayı açıp soruları dikdörtgenle seçin; her biri görsel olarak bankaya girer. Doğru cevabı seçmeniz yeterli.')),
  Faq(tr('Soru bankası'), tr('Kitapçıklar arasında şıklar da karışıyor mu?'),
      tr('İsterseniz. "Şıkları karıştır" açıksa B ve sonraki kitapçıklarda şıkların yeri değişir; "Hepsi / hiçbiri" gibi son şıklar yerinde kalır. Okuma ve puanlama bunu kendiliğinden hesaba katar.')),
  Faq(tr('Soru bankası'), tr('Bankamı meslektaşımla paylaşabilir miyim?'),
      tr('Kütüphane menüsündeki "Banka paketini paylaş" ile .netbank dosyası oluşturun; meslektaşınız "Banka paketi aç" ile kendi bankasına ekler. Paylaştığınız içeriğin telif hakkı size ait olmalıdır.')),
  Faq(tr('Soru bankası'), tr('Kütüphanenin depolama alanı ne kadar?'),
      tr('Sabit bir sınır yoktur; her şey cihazınızda saklanır ve sınırı cihazınızdaki boş alan belirler. Yalnız metin olan bir soru yaklaşık 1 KB, görselli bir soru 100–300 KB tutar; 1.000 görselli soru yaklaşık 150–300 MB eder. Kütüphanenin şu an ne kadar yer kapladığını Kütüphane > Analiz sekmesinin en altında görürsünüz.')),
  Faq(tr('Veriler'), tr('Verilerim nerede saklanıyor?'),
      tr('Yalnızca bu cihazda, uygulamanın kendi klasöründe. Hiçbir veri internete gönderilmez; bu nedenle KVKK açısından da güvenlidir. Yalnızca isteğe bağlı Google Drive yedeğini açarsanız yedek, kendi Google hesabınıza kaydedilir.')),
  Faq(tr('Veriler'), tr('Telefonu değiştirirsem verilerim ne olur?'),
      tr('Eski telefonda Ayarlar > "Yedeği dosyaya kaydet" ile yedek alın, dosyayı yeni cihaza aktarın ve "Yedekten geri yükle"yi seçin.')),
  Faq(tr('Veriler'), tr('Telefon ve bilgisayar birbirini görüyor mu?'),
      tr('Hayır, her cihazın verisi ayrıdır. Bir cihazdaki yedeği diğerine geri yükleyerek verileri taşıyabilirsiniz.')),
  Faq(tr('Veriler'), tr('Verilerimi nasıl silerim?'),
      tr('Ayarlar > "Tüm verileri sil" bu cihazdaki öğrenci, sınav, kâğıt ve okul bilgilerini siler. İsterseniz otomatik yedekleri de birlikte silebilirsiniz. Google Drive yedeği kullanıyorsanız Ayarlar > Hesap > "Drive\'daki yedeği sil" ile onu da kaldırabilirsiniz.')),
  Faq(tr('Veriler'), tr('Yanlışlıkla bir şeyi sildim.'),
      tr('Ayarlar > Yedekleme bölümündeki otomatik yedekler listesinden, silmeden önceki günün yedeğini "Geri yükle" ile açabilirsiniz.')),
  Faq(tr('Netice Pro'), tr('Netice ücretsiz mi?'),
      tr('Evet. Kâğıt okutma, sonuçlar, temel istatistikler, sonuç listesi ve Excel her zaman ücretsizdir. Dönem raporu, öğrenci ve kazanım karneleri, karneyi veliye gönderme, Google Drive yedeği, gelişmiş grafikler ve resmi yazı başlığı Netice Pro ile açılır.')),
  Faq(tr('Netice Pro'), tr('Ücretsiz deneme var mı?'),
      tr('Evet. Kart bilgisi istenmeden 30 gün boyunca tüm Pro özellikleri ücretsizdir ve süre bitince ücret çekilmez. Süre ilk sınavınızı eklediğiniz gün başlar; hiç sınav eklemezseniz kurulumdan 30 gün sonra kendiliğinden başlar. Bitmesine 3 gün kala ana ekranda kısa bir özet görürsünüz. Deneme bitince okutma, sonuçlar ve Excel ücretsiz kalır, verileriniz silinmez. Kalan gün sayısı Profil > Netice Pro bölümündedir.')),
  Faq(tr('Netice Pro'), tr('Aboneliğimi nasıl iptal ederim?'),
      applePlatform ? tr('iPhone ya da iPad\'de Ayarlar > Apple hesabınız > Abonelikler bölümünden, Mac\'te App Store > hesabınız > Abonelikler bölümünden Netice Pro\'yu seçip iptal edin. Abonelik dönem sonuna kadar geçerli kalır.') : tr('Google Play > Profil > Ödemeler ve abonelikler > Abonelikler bölümünden Netice Pro\'yu seçip iptal edin. Abonelik dönem sonuna kadar geçerli kalır. Profil > Netice Pro > "Aboneliği yönet" de sizi aynı sayfaya götürür. iPhone\'da Ayarlar > Apple hesabınız > Abonelikler bölümünü kullanın.')),
  Faq(tr('Netice Pro'), tr('Telefonu değiştirdim, Pro\'m ne olacak?'),
      applePlatform ? tr('Aynı Apple hesabıyla girdiğiniz yeni cihazda Profil > Netice Pro > "Satın alımları geri yükle"ye dokunun.') : tr('Aynı Google (ya da Apple) hesabıyla girdiğiniz yeni telefonda Profil > Netice Pro > "Satın alımları geri yükle"ye dokunun.')),
  Faq(tr('Netice Pro'), tr('Pro ile Pro + Yapay Zekâ arasındaki fark nedir?'),
      tr('İkisinde de bütün Pro özellikleri vardır. Fark yalnız yapay zekâ soru hakkındadır: Pro\'da ayda 50, Pro + Yapay Zekâ\'da ayda 300 soru. Nottan az soru üretiyorsanız Pro yeterlidir.')),
  Faq(tr('Netice Pro'), tr('Yapay zekâ soru hakkım bitti. Ne yapabilirim?'),
      tr('Hakkınız her ay yenilenir. Beklemek istemezseniz Netice Pro ekranından 200 soruluk ek paketi alabilirsiniz; ek paketin süresi dolmaz. Sık soru üretiyorsanız Pro + Yapay Zekâ\'ya geçmek daha ucuza gelir.')),
  Faq(tr('Netice Pro'), tr('Okulumuzdaki öğretmenler birlikte alırsa indirim var mı?'),
      tr('Evet. 5 ve daha fazla öğretmene okul / zümre paketiyle %45\'e varan indirim uygulanır. Netice Pro ekranındaki "Okul / zümre paketi"nden teklif isteyin; ödeme okul adına tek faturayla yapılır, öğretmenler kurum kodunu girer.')),
  Faq(tr('Netice Pro'), tr('Fiyat her yıl artacak mı?'),
      tr('Yeni abonelerin fiyatı yılda bir güncellenir. Abone olduğunuz fiyat ise aboneliğiniz sürdükçe değişmez.')),
  Faq(tr('Netice Pro'), tr('Kampanya ya da indirim oluyor mu?'),
      tr('Evet. Okula dönüş (Eylül), Öğretmenler Günü (20–30 Kasım) ve karne dönemlerinde yıllık planlar ilk yıl indirimlidir. Kampanya dönemindeyseniz Netice Pro ekranının üstünde görürsünüz.')),
  Faq(tr('Genel'), tr('İnternet gerekiyor mu?'),
      tr('Hayır. Netice tamamen çevrimdışı çalışır ve tüm veriler telefonunuzda kalır. İnternet yalnızca isteğe bağlı Google Drive yedeği ve paylaşım için kullanılır.')),
];
