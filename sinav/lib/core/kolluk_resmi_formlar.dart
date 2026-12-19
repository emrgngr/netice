/// Netice Kolluk resmî tutanak formları: mevzuatın ekinde yayımlanmış,
/// herkese açık (Resmî Gazete, mevzuat.gov.tr) matbu formların alanları ve
/// sabit metinleri, aslına uygun olarak.
///
/// Kaynaklar (2026-12-19'da indirildi):
/// * Yakalama, Gözaltına Alma ve İfade Alma Yönetmeliği ekleri (RG 01.06.2005,
///   25832; EK-D değişik RG 22.07.2022, 31900): mevzuat.gov.tr 7.5.8197 ek.doc.
/// * Karayolları Trafik Kanunu Hükümleri Gereğince Uygulanan İdari Para
///   Cezalarının Tahsilinde ve Takibinde Uygulanacak Usul ve Esaslar ile
///   Kullanılacak Alındılar, Tutanaklar ve Defterler Hakkında Yönetmelik
///   ekleri (RG 06.04.2011, 27897): resmigazete.gov.tr 20110406-2-1.rar.
///
/// Seri numaralı matbu evrak (trafik tutanakları) yazdırılan çıktıyla
/// yerine getirilmez; çıktı taslak, kontrol ve ek belge içindir.
library;

import '../l10n/l10n.dart';
import 'kolluk_tutanak.dart';

String kollukResmiFormKategorisi() => tr('Resmî formlar (mevzuat ekleri)');

List<KollukTutanakSablon> kollukResmiFormlar() {
  final kat = kollukResmiFormKategorisi();
  final gozaltiYon = tr('Yakalama, Gözaltına Alma ve İfade Alma Yönetmeliği');
  final trafikYon = tr('Trafik idari para cezaları, alındılar, tutanaklar ve defterler hakkında yönetmelik (RG 06.04.2011, 27897)');
  final seriNot = tr('Seri numaralı matbu evraktır: resmî tutanak, birimin seri numaralı formuna ya da elektronik sisteme işlenir. Bu çıktı taslak ve kontrol içindir.');

  // EK-A alanları.
  final soyadi = tr('Soyadı'), adi = tr('Adı'), anaAdi = tr('Ana adı'), babaAdi = tr('Baba adı'), tc = tr('T.C. kimlik numarası');
  final dogumT = tr('Doğum tarihi'), dogumY = tr('Doğum yeri'), cinsiyet = tr('Cinsiyeti'), nufus = tr('Nüfusa kayıtlı olduğu yer (il/ilçe/köy)');
  final yTarih = tr('Tarih/saat'), yYer = tr('Yer (cadde, sokak vs.)'), kosul = tr('Yakalamanın hangi koşullarda yapıldığı'), suc = tr('Yakalamaya neden olan suç');
  final yapan = tr('Yakalamayı yapan görevli/kişiler'), tespit = tr('Yakalamayı tespit eden kolluk görevlileri'), haberSavci = tr('Yakalamanın haber verildiği Cumhuriyet savcısı');
  final emirSavci = tr('Gözaltına alma emrini veren Cumhuriyet savcısı'), gTarih = tr('Gözaltına alınmanın tarih ve saati'), olay = tr('Olay');
  final gorevliA = tr('Görevli (ad soyad, sicil, birim)');

  // EK-C alanları.
  final cSavci = tr('Gözaltına alınmasına karar veren Cumhuriyet savcısının adı ve soyadı');
  final cIl = tr('Gözaltına alan birimin ili'), cIlce = tr('İlçesi / şubesi'), cKarakol = tr('Karakolu / bürosu');
  final cKimlik = tr('Şüphelinin / sanığın kimlik ve adresi'), cAlindi = tr('Gözaltına alındığı tarih ve saat'), cCikti = tr('Gözaltından çıkarıldığı tarih ve saat');
  final cSekil = tr('Gözaltından çıkarılma şekli (serbest bırakıldı / başsavcılığa sevk edildi / diğer)');
  final cUzatma = tr('Süre uzatımı: Cumhuriyet başsavcılığının yazılı emri ya da sulh ceza hâkimliği kararı (tarih, sayı, gün)');
  final cRapor = tr('Gözaltına alınma sırasındaki raporu veren makam, raporun tarih ve numarası');
  final cAyrilis = tr('Nezarethaneden geçici ayrılışlar'), cEsya = tr('Şahsî eşyaların teslim edilip edilmediği'), cDiger = tr('Diğer hususlar');
  final cSorumlu = tr('Gözaltı / nezarethane sorumlusu (isim, sicil)'), cSupheli = tr('Şüpheli / sanık');

  // EK-D alanları.
  final dTc = tr('T.C. kimlik numarası'), dAd = tr('Adı ve soyadı'), dBabaAna = tr('Baba ve ana adı'), dDogum = tr('Doğum yeri ve tarihi');
  final dNufus = tr('Nüfusa kayıtlı olduğu yer'), dIkamet = tr('İkametgâh yahut mesken adresi'), dIsyeri = tr('İşyeri adresi');
  final dTel = tr('Varsa telefonu (ev-iş-cep-irtibat)'), dFaks = tr('Faks numarası'), dEposta = tr('Elektronik posta adresi');
  final dMeslek = tr('Mesleği, ekonomik durumu'), dMedeni = tr('Medenî hâli, çocuk sayısı'), dYer = tr('İfadenin alındığı yer'), dTarih = tr('Tarih');
  final dSoru = tr('Soruldu / cevaben (ifade)'), dMudafi = tr('Müdafiden soruldu');
  final dAlan = tr('Cumhuriyet savcısı veya kolluk amir ve memuru'), dKatip = tr('Zabıt kâtibi veya ifadeyi yazan kolluk görevlisi');
  final dMudafiAd = tr('Müdafi'), dVeren = tr('İfade veren');

  // Trafik ortak alanları.
  final tKurulus = tr('Tanzim eden kuruluş'), tYer = tr('İhlalin yeri (yol, cadde, sokak, km)'), tTarih = tr('İhlalin tarihi ve saati');
  final tMadde = tr('İhlal edilen KTK maddesi'), tPuan = tr('Ceza puanı'), tSeri = tr('Seri no / sıra no');
  final tKimlik = tr('İhlal edenin adı soyadı, T.C. kimlik no'), tNufus = tr('Baba adı, ana adı, doğum yeri ve tarihi');
  final tBelge = tr('Sürücü belgesi (numarası, tarihi, verildiği il/ilçe, sınıfı)'), tArac = tr('Araç (cinsi, plakası, rengi)');
  final tAdres = tr('Adresi'), tDuzenleyen = tr('Düzenleyen görevli/görevliler (adı soyadı, sicil no)'), tIhlalEden = tr('Trafik kuralını ihlal eden');

  return [
    KollukTutanakSablon(
      id: 'resmi_ek_a',
      kategori: kat,
      ad: tr('Yakalama ve gözaltına alma tutanağı (EK-A)'),
      altBaslik: tr('ŞÜPHELİ VE SANIK HAKLARI FORMU'),
      ek: 'EK-A',
      ust: [tr('İÇİŞLERİ BAKANLIĞI')],
      dayanak: tr('CMK m. 90, 97, 147; Yakalama, Gözaltına Alma ve İfade Alma Yönetmeliği m. 6, EK-A'),
      kaynak: tr('{0}, EK-A (RG 01.06.2005, 25832); mevzuat.gov.tr', [gozaltiYon]),
      alanlar: [soyadi, adi, anaAdi, babaAdi, tc, dogumT, dogumY, cinsiyet, nufus, yTarih, yYer, kosul, olay, suc, yapan, tespit, haberSavci, emirSavci, gTarih, gorevliA],
      uzun: {kosul},
      bolumler: [
        (tr('Şahsın kimlik bilgileri'), [soyadi, adi, anaAdi, babaAdi, tc, dogumT, dogumY, cinsiyet, nufus]),
        (tr('Şahsın yakalandığı'), [yTarih, yYer, kosul, olay, suc, yapan, tespit, haberSavci, emirSavci, gTarih]),
        (tr('Görevlinin'), [gorevliA]),
      ],
      govde: [
        tr('«{0}» olayı ile ilgili olarak «{1}» suçu şüphesi/Cumhuriyet savcısının talimatı ile yakalandınız/gözaltına alındınız. Başka suçlara karışmış olma ihtimaliniz de aynı zamanda soruşturma kapsamındadır.', [olay, suc]),
        tr('Yürürlükteki mevzuata göre, aşağıda belirtilen haklarınız bulunmaktadır:'),
        tr('I- Kimliğinizle ilgili sorulara doğru cevap vermek zorundasınız. Kimliğinizle ilgili bilgileri vermemeniz veya yanlış bilgi vermeniz suç teşkil edecektir.'),
        tr('II- İsnat edilen suç hakkında açıklamada bulunmama, yani susma hakkına sahipsiniz.'),
        tr('III- Yakalandığınızı ve/veya gözaltına alındığınızı yakınlarınıza haber verme hakkınız vardır. Haber vermek istediğiniz yakınınıza veya belirlediğiniz bir kişiye veya yazılı olarak karşı çıkmadığınız takdirde Büyükelçiliğinize/Konsolosluğunuza durum derhâl bildirilecektir.'),
        tr('IV- Aleyhinize varolan şüpheleri ortadan kaldırmak için lehinize olan hususları öne sürebilirsiniz.'),
        tr('V- Müdafi tayin hakkınız vardır. Müdafi tayin edebilecek durumunuz yoksa, baro tarafından tayin edilecek bir müdafiîn hukukî yardımından yararlanabilirsiniz. Müdafi ile görüşme ve konuşma hakkınız vardır. Müdafiîniz, ifade alma esnasında hazır bulunabilir.'),
        tr('VI- Yakalama, gözaltına alma işlemine veya gözaltı süresinin uzatılmasına ilişkin Cumhuriyet savcısının yazılı emrine karşı, hemen serbest bırakılmanızı sağlamak için sulh ceza hâkimine başvurabilirsiniz.'),
        tr('İsnat olunan suçla ilgili olarak tarafıma okunan ve form olarak bir nüshası verilen haklarımın neler olduğunu anladım.'),
      ],
      kapanis: tr('Yukarıda adı ve açık kimliği yazılı şüpheli/sanığa isnat olunan suçla ilgili haklarını açıkladım ve kendisi tam anlamıyla anlayarak imzaladı / imzadan imtina etti, formun bir nüshası kendisine verildi.'),
      imza: [tr('Yakalanan veya gözaltına alınan şahıs'), gorevliA],
      dipnot: [
        tr('(*) Yakalama, Gözaltına Alma ve İfade Alma Yönetmeliğinin ekidir.'),
        tr('1- Bu form tüm suçlardan dolayı yakalanan ve/veya gözaltına alınan şüpheli/sanıklara verilecektir.'),
        tr('2- Bu form, gözaltına alınan her şahıs için üç nüsha doldurulacak, bir nüshası şahsın kendisine, bir nüshası Cumhuriyet başsavcılığına verilecek, diğer nüshası ise dosyasına konulacaktır.'),
      ],
    ),
    KollukTutanakSablon(
      id: 'resmi_ek_c',
      kategori: kat,
      ad: tr('Sevk / serbest bırakma tutanağı (EK-C)'),
      ek: 'EK-C',
      ust: [tr('İÇİŞLERİ BAKANLIĞI')],
      dayanak: tr('CMK m. 91; Yakalama, Gözaltına Alma ve İfade Alma Yönetmeliği m. 13, EK-C'),
      kaynak: tr('{0}, EK-C (RG 01.06.2005, 25832); mevzuat.gov.tr', [gozaltiYon]),
      alanlar: [cSavci, cIl, cIlce, cKarakol, cKimlik, cAlindi, cCikti, cSekil, cUzatma, cRapor, cAyrilis, cEsya, cDiger, dTarih, cSorumlu, cSupheli],
      uzun: {cKimlik, cUzatma, cAyrilis, cDiger},
      bolumler: [
        (tr('Gözaltı bilgileri'), [cSavci, cIl, cIlce, cKarakol, cKimlik, cAlindi, cCikti, cSekil]),
        (tr('Gözaltında tutulma süresi 24 saati (CMK m. 250 kapsamındaki suçlarda 48 saati) geçmişse'), [cUzatma]),
        (tr('Diğer bilgiler'), [cRapor, cAyrilis, cEsya, cDiger, dTarih]),
      ],
      kapanis: tr('Bu tutanak şüphelinin/sanığın sevk edilmesi/serbest bırakılması sırasında gözaltı ve nezarethane sorumlusu tarafından tanzim edilerek altı birlikte imza edilmiş, bir nüshası şüpheliye/sanığa verilmiştir. «{0}»', [dTarih]),
      imza: [cSorumlu, cSupheli],
      dipnot: [tr('(*) Yakalama, Gözaltına Alma ve İfade Alma Yönetmeliğinin ekidir.')],
    ),
    KollukTutanakSablon(
      id: 'resmi_ek_d',
      kategori: kat,
      ad: tr('İfade tutanağı – şüpheli için (EK-D)'),
      altBaslik: tr('(Şüpheli için)'),
      ek: tr('(Değişik: RG-22/7/2022-31900) EK-D'),
      dayanak: tr('CMK m. 147; Yakalama, Gözaltına Alma ve İfade Alma Yönetmeliği m. 23, EK-D'),
      kaynak: tr('{0}, EK-D (değişik RG 22.07.2022, 31900); mevzuat.gov.tr', [gozaltiYon]),
      alanlar: [dTc, dAd, dBabaAna, dDogum, dNufus, dIkamet, dIsyeri, dTel, dFaks, dEposta, dMeslek, dMedeni, dYer, dSoru, dMudafi, dTarih, dAlan, dKatip, dMudafiAd, dVeren],
      uzun: {dIkamet, dIsyeri, dSoru, dMudafi},
      bolumler: [
        (tr('İfade verenin (*)'), [dTc, dAd, dBabaAna, dDogum, dNufus, dIkamet, dIsyeri, dTel, dFaks, dEposta, dMeslek, dMedeni, dYer]),
        (tr('İfade'), [dSoru, dMudafi]),
      ],
      govde: [
        tr('İfade verene isnat olunan suç anlatıldı, müdafi seçme hakkının bulunduğu ve onun hukukî yardımından yararlanabileceği, müdafiîn ifade alma sırasında hazır bulunabileceği, müdafi seçecek durumda değilse ve bir müdafi yardımından yararlanmak istediği takdirde kendisine baro tarafından bir müdafi görevlendirilebileceği, yakınlarından istediğine yakalandığının derhâl bildirileceği, isnat edilen suç hakkında açıklamada bulunmamasının kanunî hakkı olduğu, şüpheden kurtulması için somut delillerinin toplanmasını isteyebileceği kendisine hatırlatılıp açıklandı.'),
      ],
      kapanis: tr('Ceza Muhakemesi Kanununun 147 nci maddesinde yazılı hususların yerine getirilmesinden sonra tutanak okunup, ifade veren ile hazır bulunanlar tarafından imza altına alınmıştır. «{0}»', [dTarih]),
      imza: [dAlan, dKatip, dMudafiAd, dVeren],
      dipnot: [
        tr('* İfade veren kimliği hakkındaki soruları doğru cevaplandırmakla yükümlüdür.'),
        tr('Not: İfade verenin tutanağı imzalamaması durumunda bunun sebepleri kendisinden sorulup varsa tutanağa geçirilir. İfadenin aynı zamanda hangi teknik araçlarla kaydedildiği hususu tutanağın altına not olarak yazılır.'),
      ],
    ),
    KollukTutanakSablon(
      id: 'resmi_trafik_savci_sevk',
      kategori: kat,
      ad: tr('Cumhuriyet savcılığına sevk tutanağı (Ek-4)'),
      ek: 'EK-4',
      seriNolu: true,
      dayanak: tr('2918 s. KTK m. 116; trafik idari para cezaları tutanaklar yönetmeliği, Ek-4'),
      kaynak: tr('{0}, Ek-4; resmigazete.gov.tr', [trafikYon]),
      alanlar: [tSeri, tKurulus, tYer, tMadde, tPuan, tTarih, tKimlik, tNufus, tr('Nüfusa kayıtlı olduğu il, ilçe, cilt, aile sıra no, sıra no'), tBelge, tArac, tAdres, tr('Cumhuriyet savcılığı'), tDuzenleyen, tIhlalEden],
      uzun: {tAdres},
      bolumler: [
        (tr('İhlalin'), [tSeri, tKurulus, tYer, tMadde, tPuan, tTarih]),
        (tr('Trafik kuralını ihlal edenin'), [tKimlik, tNufus, tr('Nüfusa kayıtlı olduğu il, ilçe, cilt, aile sıra no, sıra no'), tBelge, tArac, tAdres]),
      ],
      govde: [
        tr('Kimliği belirlenen şahsın Karayolları Trafik Kanununun yukarıda belirlenen maddesine aykırı hareketinden dolayı cezalandırılması için işbu tutanak bir nüshası «{0}» Cumhuriyet Savcılığına verilmek üzere 4 nüsha olarak tanzim edilmiştir.', [tr('Cumhuriyet savcılığı')]),
      ],
      kapanis: tr('İşbu tutanak düzenlenerek imza altına alınmıştır.'),
      imza: [tDuzenleyen, tIhlalEden],
      dipnot: [seriNot],
    ),
    KollukTutanakSablon(
      id: 'resmi_trafik_men',
      kategori: kat,
      ad: tr('Araç trafikten men tutanağı (Ek-7)'),
      ek: 'Ek-7',
      seriNolu: true,
      dayanak: tr('2918 s. KTK; trafik idari para cezaları tutanaklar yönetmeliği, Ek-7'),
      kaynak: tr('{0}, Ek-7; resmigazete.gov.tr', [trafikYon]),
      alanlar: [
        tSeri, tr('Plakası'), tr('Markası'), tr('Modeli'), tr('Cinsi'), tr('Rengi'), tr('Not'),
        tr('Men nedeni'), tr('Men edildiği yer'), tr('Men eden ekip no'), tr('Men eden memurun adı soyadı'),
        tr('Sürücünün adı soyadı'), tr('Belge no / sınıfı'), tr('Belgesini aldığı yer ve tarih'),
        tr('Men ediliş tarihi / saati'), tr('Teslim tarihi / saati'), tr('Parka giriş tarihi / saati'), tr('Parktan çıkış tarihi / saati'), tr('Trafikten men edildiği yer'),
        tr('Teslim alan görevli (adı soyadı)'), tr('Aracı teslim alan sahibi / vekili (adı soyadı)'),
      ],
      uzun: {tr('Not'), tr('Men nedeni')},
      bolumler: [
        (tr('Aracın'), [tSeri, tr('Plakası'), tr('Markası'), tr('Modeli'), tr('Cinsi'), tr('Rengi'), tr('Not'), tr('Men nedeni'), tr('Men edildiği yer')]),
        (tr('Aracı'), [tr('Men eden ekip no'), tr('Men eden memurun adı soyadı')]),
        (tr('Sürücünün'), [tr('Sürücünün adı soyadı'), tr('Belge no / sınıfı'), tr('Belgesini aldığı yer ve tarih')]),
        (tr('Aracın'), [tr('Men ediliş tarihi / saati'), tr('Teslim tarihi / saati'), tr('Parka giriş tarihi / saati'), tr('Parktan çıkış tarihi / saati'), tr('Trafikten men edildiği yer')]),
      ],
      kapanis: tr('İşbu tutanak düzenlenerek imza altına alınmıştır.'),
      imza: [tr('Teslim alan görevli (adı soyadı)'), tr('Aracı teslim alan sahibi / vekili (adı soyadı)')],
      dipnot: [seriNot],
    ),
    KollukTutanakSablon(
      id: 'resmi_trafik_belge_geri',
      kategori: kat,
      ad: tr('Geçici olarak sürücü belgesi geri alma tutanağı (Ek-8)'),
      ek: 'Ek-8',
      seriNolu: true,
      dayanak: tr('2918 s. KTK m. 48, 51, 118; trafik idari para cezaları tutanaklar yönetmeliği, Ek-8'),
      kaynak: tr('{0}, Ek-8; resmigazete.gov.tr (oranlar ve süreler güncel KTK hükümlerine göre kontrol edilmelidir)', [trafikYon]),
      alanlar: [
        tSeri, tr('Belgeyi geri alan kuruluş'), tr('İhlalin yeri'), tTarih,
        tr('Belge sahibinin adı soyadı'), tr('T.C. kimlik no'), tr('Doğum tarihi'), tr('Baba adı'), tr('Adres ve telefon no'),
        tr('Belgenin alındığı il/ilçe'), tr('Belgenin numarası / sınıfı'), tr('Geri alınma tarihi ve saati'),
        tr('Geri alınma nedeni (alkol 48/5 – kaçıncı kez, promil; 51/2-b hız; 100 ceza puanı – kaçıncı kez)'), tr('Geri alınma süresi'),
        tr('İşlem yapan ekibin kodu'), tr('Ceza makbuz seri no'), tr('İşlem yapılan araç plakası'), tr('Aracın cinsi'), tr('Aracın kullanım amacı (hususi / ticari / resmî)'),
        tr('Sürücünün belgesini teslim almak istediği kuruluş'),
        tr('Aracı teslim alan sürücü (adı soyadı, T.C. kimlik no, belge no, tarihi, alındığı yer, adresi)'),
        tr('Tutanağı düzenleyen (adı soyadı, sicil, rütbe)'), tr('Ekip görevlisi (adı soyadı, sicil, rütbe)'), tr('Sürücü belgesi sahibi'), tr('Aracı teslim alan'),
      ],
      uzun: {tr('Geri alınma nedeni (alkol 48/5 – kaçıncı kez, promil; 51/2-b hız; 100 ceza puanı – kaçıncı kez)'), tr('Aracı teslim alan sürücü (adı soyadı, T.C. kimlik no, belge no, tarihi, alındığı yer, adresi)')},
      bolumler: [
        (tr('İhlal'), [tSeri, tr('Belgeyi geri alan kuruluş'), tr('İhlalin yeri'), tTarih]),
        (tr('Belge sahibinin'), [tr('Belge sahibinin adı soyadı'), tr('T.C. kimlik no'), tr('Doğum tarihi'), tr('Baba adı'), tr('Adres ve telefon no')]),
        (tr('Sürücü belgesinin'), [tr('Belgenin alındığı il/ilçe'), tr('Belgenin numarası / sınıfı'), tr('Geri alınma tarihi ve saati'), tr('Geri alınma nedeni (alkol 48/5 – kaçıncı kez, promil; 51/2-b hız; 100 ceza puanı – kaçıncı kez)'), tr('Geri alınma süresi')]),
        (tr('İşlem ve araç'), [tr('İşlem yapan ekibin kodu'), tr('Ceza makbuz seri no'), tr('İşlem yapılan araç plakası'), tr('Aracın cinsi'), tr('Aracın kullanım amacı (hususi / ticari / resmî)'), tr('Sürücünün belgesini teslim almak istediği kuruluş'), tr('Aracı teslim alan sürücü (adı soyadı, T.C. kimlik no, belge no, tarihi, alındığı yer, adresi)')]),
      ],
      kapanis: tr('İşbu tutanak düzenlenerek imza altına alınmıştır.'),
      imza: [tr('Tutanağı düzenleyen (adı soyadı, sicil, rütbe)'), tr('Ekip görevlisi (adı soyadı, sicil, rütbe)'), tr('Sürücü belgesi sahibi'), tr('Aracı teslim alan')],
      dipnot: [seriNot],
    ),
  ];
}
