/// Netice Kolluk sözlüğü: kolluk sınavlarında ve görevde en çok geçen
/// terimlerin kısa tanımı ve dayanak maddesi. Tanımlar uygulamadaki onaylı
/// mevzuat konularıyla (km_*) aynı resmî metne dayanır; kesin işlem için
/// resmî metne bakılır.
///
/// Sözlük iki kaynaktan oluşur: elle yazılmış temel terimler (aşağıda) ve
/// mevzuatın "Tanımlar" maddelerinden resmî metinle aynı alınan terimler
/// (kolluk_sozluk_resmi.g.dart, tool/mevzuat/madde_hap.py üretir).
///
/// Sözlükten iki çalışma türü üretilir: hap kartları (terim → tanım) ve
/// "Hangi terim?" testi (tanım → terim, şıklar aynı alandan).
library;

import 'dart:math';

import 'mevzuat_kaynak.dart';
import 'models.dart';

part 'kolluk_sozluk_resmi.g.dart';

class KollukTerim {
  final String terim;
  final String tanim;
  final String dayanak;
  final String alan;

  /// Resmî tanımın alındığı konu (km_*); elle yazılanlarda boş.
  final String konu;
  const KollukTerim(this.alan, this.terim, this.tanim, this.dayanak, {this.konu = ''});

  String get _anahtar => terim.toLowerCase().replaceAll(RegExp(r'[^a-zçğıöşü0-9]+'), '_');

  String get id => konu.isEmpty ? 'soz_$_anahtar' : 'soz_${_anahtar}_${konu.replaceFirst('km_', '')}';
}

/// Sözlük alanları (gösterim sırası).
const kollukSozlukAlanlari = [
  'Ceza muhakemesi',
  'Ceza hukuku',
  'Kolluk yetkileri',
  'Aile, çocuk ve tanık',
  'Kamu düzeni',
  'Yabancılar',
  'Trafik',
  'Personel ve disiplin',
  'Askerî',
  'Teşkilat ve eğitim',
  'Bilişim ve kişisel veri',
];

// dart format off
const _elleSozluk = <KollukTerim>[
  // Ceza muhakemesi
  KollukTerim('Ceza muhakemesi', 'Şüpheli', 'Soruşturma evresinde suç şüphesi altında bulunan kişi.', 'CMK m. 2/1-a'),
  KollukTerim('Ceza muhakemesi', 'Sanık', 'Kovuşturmanın başlamasından hükmün kesinleşmesine kadar suç şüphesi altında bulunan kişi.', 'CMK m. 2/1-b'),
  KollukTerim('Ceza muhakemesi', 'Müdafi', 'Şüpheli veya sanığın ceza muhakemesinde savunmasını yapan avukat.', 'CMK m. 2/1-c'),
  KollukTerim('Ceza muhakemesi', 'Vekil', 'Katılanı, davaya katılma hakkı olan suçtan zarar göreni veya malen sorumlu kişileri temsil eden avukat.', 'CMK m. 2/1-d'),
  KollukTerim('Ceza muhakemesi', 'Soruşturma', 'Suç şüphesinin yetkili mercilerce öğrenilmesinden iddianamenin kabulüne kadar geçen evre.', 'CMK m. 2/1-e'),
  KollukTerim('Ceza muhakemesi', 'Kovuşturma', 'İddianamenin kabulüyle başlayıp hükmün kesinleşmesine kadar geçen evre.', 'CMK m. 2/1-f'),
  KollukTerim('Ceza muhakemesi', 'İfade alma', 'Şüphelinin olayla ilgili olarak kolluk veya Cumhuriyet savcısı tarafından dinlenmesi.', 'CMK m. 2/1-g'),
  KollukTerim('Ceza muhakemesi', 'Sorgu', 'Şüpheli veya sanığın hâkim veya mahkeme tarafından dinlenmesi.', 'CMK m. 2/1-h'),
  KollukTerim('Ceza muhakemesi', 'Bilgi alma', 'Müşteki, mağdur ve şüpheli olmayan kişilerin olay hakkında dinlenmesi.', 'Yakalama, Gözaltına Alma ve İfade Alma Yönetmeliği m. 4'),
  KollukTerim('Ceza muhakemesi', 'Suçüstü', 'İşlenmekte olan suç; henüz işlenmiş olup hemen sonra takip edilerek yakalanan kişinin suçu; fiilin pek az önce işlendiğini gösteren eşya veya delille yakalanan kişinin suçu.', 'CMK m. 2/1-j'),
  KollukTerim('Ceza muhakemesi', 'Toplu suç', 'Aralarında iştirak iradesi bulunmasa bile üç veya daha fazla kişi tarafından işlenen suç.', 'CMK m. 2/1-k'),
  KollukTerim('Ceza muhakemesi', 'Yakalama', 'Kanunda belirtilen hâllerde kişinin özgürlüğünün geçici olarak kısıtlanması; suçüstünde herkes, gecikmede sakınca bulunan hâllerde kolluk kendiliğinden yakalayabilir.', 'CMK m. 90'),
  KollukTerim('Ceza muhakemesi', 'Gözaltı', 'Yakalanan kişinin soruşturma için Cumhuriyet savcısının kararıyla tutulması; süre yol süresi hariç 24 saati geçemez, toplu suçlarda savcı her defasında bir günü geçmemek üzere üç gün uzatabilir.', 'CMK m. 91'),
  KollukTerim('Ceza muhakemesi', 'Tutuklama', 'Kuvvetli suç şüphesini gösteren somut deliller ve bir tutuklama nedeni bulunduğunda hâkim veya mahkeme kararıyla kişinin özgürlüğünün kısıtlanması.', 'CMK m. 100'),
  KollukTerim('Ceza muhakemesi', 'Adli kontrol', 'Tutuklama yerine uygulanan yurt dışına çıkış yasağı, imza yükümlülüğü, araç kullanmama, güvence gibi yükümlülükler.', 'CMK m. 109'),
  KollukTerim('Ceza muhakemesi', 'Yakalama emri', 'Kaçak veya çağrıya uymayan kişinin yakalanması için soruşturmada sulh ceza hâkiminin, kovuşturmada mahkemenin verdiği emir.', 'CMK m. 98'),
  KollukTerim('Ceza muhakemesi', 'Zorla getirme', 'Çağrıya uymayan kişinin hâkim, mahkeme ya da Cumhuriyet savcısının kararıyla kolluk eliyle getirilmesi.', 'CMK m. 146'),
  KollukTerim('Ceza muhakemesi', 'Adli arama', 'Suç işlendiğine dair makul şüphe üzerine şüpheliyi ya da delili bulmak için hâkim kararı, gecikmede sakınca varsa savcının, savcıya ulaşılamıyorsa kolluk amirinin yazılı emriyle yapılan arama.', 'CMK m. 116–119'),
  KollukTerim('Ceza muhakemesi', 'El koyma', 'İspat aracı olarak yararlı görülen veya müsadereye konu eşyanın muhafaza altına alınması; hâkim kararı olmadan yapılan el koyma 24 saatte hâkim onayına sunulur, 48 saatte karar verilmezse kendiliğinden kalkar.', 'CMK m. 123, 127'),
  KollukTerim('Ceza muhakemesi', 'İletişimin denetlenmesi', 'Kuvvetli şüphe ve başka surette delil elde edilememesi şartıyla katalog suçlarda hâkim kararıyla, gecikmede savcı kararıyla iletişimin tespiti, dinlenmesi ve kayda alınması; en çok 2 ay, 1 ay uzatılabilir.', 'CMK m. 135'),
  KollukTerim('Ceza muhakemesi', 'Tanıklıktan çekinme', 'Nişanlı, eş, üstsoy ve altsoy, üçüncü derece dahil kan ve ikinci derece dahil kayın hısımları gibi yakınların tanıklıktan çekinebilmesi; bu hak dinlenmeden önce bildirilir.', 'CMK m. 45'),

  // Ceza hukuku
  KollukTerim('Ceza hukuku', 'Kamu görevlisi', 'Kamusal faaliyetin yürütülmesine atama, seçilme ya da herhangi bir surette sürekli, süreli veya geçici olarak katılan kişi.', 'TCK m. 6/1-c'),
  KollukTerim('Ceza hukuku', 'Çocuk', 'Henüz on sekiz yaşını doldurmamış kişi.', 'TCK m. 6/1-b'),
  KollukTerim('Ceza hukuku', 'Gece vakti', 'Güneşin batmasından bir saat sonra başlayıp doğmasından bir saat öncesine kadar süren zaman.', 'TCK m. 6/1-e'),
  KollukTerim('Ceza hukuku', 'Silah', 'Ateşli silahlar, patlayıcılar, saldırı ve savunma için yapılmış kesici, delici, bereleyici aletler ile fiilen saldırıda kullanılabilecek diğer şeyler ve yakıcı, zehirleyici maddeler.', 'TCK m. 6/1-f'),
  KollukTerim('Ceza hukuku', 'Meşru savunma', 'Kendisine ya da başkasına ait bir hakka yönelmiş, gerçekleşen, gerçekleşmesi veya tekrarı muhakkak olan haksız saldırıyı o anki koşullara göre saldırıyla orantılı biçimde defetme zorunluluğu.', 'TCK m. 25/1'),
  KollukTerim('Ceza hukuku', 'Zorunluluk hâli', 'Bilerek neden olunmayan ve başka surette korunma olanağı bulunmayan ağır ve muhakkak bir tehlikeden kurtulmak için, tehlikeyle orantılı olarak işlenen fiil.', 'TCK m. 25/2'),
  KollukTerim('Ceza hukuku', 'Kanunun hükmünü yerine getirme', 'Kanunun hükmünü yerine getiren kişiye ceza verilmez; ancak konusu suç olan emir hiçbir surette yerine getirilemez, getirilirse emri veren de uygulayan da sorumludur.', 'TCK m. 24'),
  KollukTerim('Ceza hukuku', 'Müsadere', 'Suçta kullanılan ya da suçtan meydana gelen eşyanın ve suçtan elde edilen kazancın mülkiyetinin devlete geçirilmesi.', 'TCK m. 54–55'),
  KollukTerim('Ceza hukuku', 'Kabahat', 'Kanunun karşılığında idari yaptırım öngördüğü haksızlık.', 'Kabahatler Kanunu m. 2'),
  KollukTerim('Ceza hukuku', 'İşkence', 'Kamu görevlisinin bir kişiye insan onuruyla bağdaşmayan, bedensel veya ruhsal acı çekmesine yol açan davranışları; 3–12 yıl hapis, zamanaşımı işlemez.', 'TCK m. 94'),
  KollukTerim('Ceza hukuku', 'Zor kullanma yetkisinde sınırın aşılması', 'Zor kullanma yetkisi olan görevlinin görevin gerektirdiği ölçünün dışında kuvvet kullanması; kasten yaralama hükümleri uygulanır.', 'TCK m. 256'),

  // Kolluk yetkileri
  KollukTerim('Kolluk yetkileri', 'Makul sebep', 'Polisin tecrübesine ve içinde bulunulan durumdan edindiği izlenime dayanan, durdurma için aranan sebep.', 'PVSK m. 4/A'),
  KollukTerim('Kolluk yetkileri', 'Durdurma', 'Suçu önlemek, kaçan faili yakalamak, yakalama emri veya zorla getirme kararı olanı tespit etmek ya da tehlikeyi önlemek için makul sebeple kişi ve araçların durdurulması; keyfî ve sürekli durdurma yasaktır.', 'PVSK m. 4/A'),
  KollukTerim('Kolluk yetkileri', 'Önleme araması', 'Tehlikenin veya suç işlenmesinin önlenmesi için sulh ceza hâkiminin kararıyla, gecikmede sakınca varsa mülki amirin yazılı emriyle yapılan arama; konut, yerleşim yeri ve kamuya açık olmayan işyerlerinde yapılamaz.', 'PVSK m. 9'),
  KollukTerim('Kolluk yetkileri', 'Dıştan yoklama', 'Üst araması yetkisi olmadan, yeterli şüphe bulunduğunda kişinin el ile dışarıdan kontrol edilmesi; bekçi üst ve araç araması yapamaz, yalnız dıştan yoklar.', 'Bekçi Kanunu (7245) m. 7'),
  KollukTerim('Kolluk yetkileri', 'Zor kullanma', 'Direnişi kırmak amacıyla kademeli olarak bedenî kuvvet, maddî güç ve kanuni şartları varsa silah kullanılması; maddî güç kelepçe, cop, basınçlı su, göz yaşartıcı gaz, polis köpeği gibi araçları kapsar.', 'PVSK m. 16'),
  KollukTerim('Kolluk yetkileri', 'Adli kolluk', 'Suç işlendikten sonra Cumhuriyet savcısının emir ve talimatları doğrultusunda adli görev yapan kolluk birimi.', 'CMK m. 164; Adli Kolluk Yönetmeliği'),
  KollukTerim('Kolluk yetkileri', 'İdari kolluk', 'Suç ve tehlike ortaya çıkmadan kamu düzenini korumaya ve suçu önlemeye yönelik kolluk faaliyeti; mülki amirin emri ve denetimi altındadır.', 'PVSK m. 1; İl İdaresi Kanunu m. 11/C'),
  KollukTerim('Kolluk yetkileri', 'Genel kolluk', 'Polis, jandarma ve sahil güvenlik gibi genel olarak kamu düzenini ve güvenliğini sağlamakla görevli kolluk kuvvetleri.', 'İl İdaresi Kanunu m. 11/C'),
  KollukTerim('Kolluk yetkileri', 'Mülki amir', 'İlde vali, ilçede kaymakam; il ve ilçede genel kolluğun idari amiri.', 'İl İdaresi Kanunu m. 9, 31'),

  // Aile, çocuk ve tanık
  KollukTerim('Aile, çocuk ve tanık', 'Adli süreçteki çocuk', 'Kanunlarda suç olarak tanımlanan bir fiili işlediği iddiasıyla soruşturma veya kovuşturmaya tabi tutulan ya da işlediği fiilden dolayı güvenlik tedbirine karar verilen çocuk. Eski adı: suça sürüklenen çocuk.', 'Çocuk Koruma Kanunu m. 3'),
  KollukTerim('Aile, çocuk ve tanık', 'Korunma ihtiyacı olan çocuk', 'Bedensel, zihinsel, ahlaki, sosyal veya duygusal gelişimi ile kişisel güvenliği tehlikede olan, ihmal veya istismar edilen ya da suç mağduru çocuk.', 'Çocuk Koruma Kanunu m. 3'),
  KollukTerim('Aile, çocuk ve tanık', 'Koruyucu tedbir', 'Şiddet mağduru için işyeri değişikliği, ayrı yerleşim yeri, aile konutu şerhi, geçici koruma gibi tedbirler; gecikmede kolluk amiri de alabilir.', '6284 sayılı Kanun m. 3'),
  KollukTerim('Aile, çocuk ve tanık', 'Önleyici tedbir', 'Şiddet uygulayan hakkında ortak konuttan uzaklaştırma, yaklaşmama, iletişim yasağı, silah teslimi gibi tedbirler; ilk defasında en çok 6 ay için verilir.', '6284 sayılı Kanun m. 5, 8'),
  KollukTerim('Aile, çocuk ve tanık', 'Geçici fizikî koruma', 'Gecikmede sakınca varsa ve tanık isterse savcı kararı alınıncaya kadar kolluk amirinin yazılı emriyle sağlanan koruma; savcıya derhal bildirilir.', 'Tanık Koruma Kanunu m. 6/2'),

  // Kamu düzeni
  KollukTerim('Kamu düzeni', 'Toplantı ve gösteri yürüyüşü', 'Kanuna uygun, silahsız ve saldırısız olarak önceden bildirilerek yapılan toplantı ve yürüyüşler; kanuna aykırı hâle gelince ihtardan sonra dağıtılır.', '2911 sayılı Kanun m. 3, 10, 24'),
  KollukTerim('Kamu düzeni', 'Terör', 'Cebir ve şiddet kullanarak, baskı, korkutma, yıldırma veya tehditle anayasal düzeni değiştirmek amacıyla örgüt mensuplarınca girişilen suç eylemleri.', 'Terörle Mücadele Kanunu m. 1'),
  KollukTerim('Kamu düzeni', 'Umuma açık yer', 'Kahvehane, lokanta, eğlence yeri gibi herkesin girebildiği ve ruhsatla açılan yerler; kolluk denetler, mülki amir kararıyla geçici kapatılabilir.', 'PVSK m. 6–8'),
  KollukTerim('Kamu düzeni', 'Kimlik bildirme', 'Konaklama tesislerinde kalanların kimliklerinin kolluğa bildirilmesi yükümlülüğü.', 'Kimlik Bildirme Kanunu (1774) m. 2'),
  KollukTerim('Kamu düzeni', 'Erişimin engellenmesi', 'İnternet ortamındaki içeriğe erişimin kanunda sayılan sebeplerle sulh ceza hâkimliği ya da yetkili kurumca engellenmesi.', '5651 sayılı Kanun m. 8'),
  KollukTerim('Kamu düzeni', 'Kişisel veri', 'Kimliği belirli veya belirlenebilir gerçek kişiye ilişkin her türlü bilgi.', 'KVKK m. 3'),
  KollukTerim('Kamu düzeni', 'Olağanüstü hâl', 'Tabii afet, tehlikeli salgın hastalık, ağır ekonomik bunalım ya da şiddet olaylarının yaygınlaşması hâlinde Cumhurbaşkanınca ilan edilen dönem; süresi altı ayı geçemez.', 'Anayasa m. 119; OHAL Kanunu'),

  // Yabancılar
  KollukTerim('Yabancılar', 'Yabancı', 'Türkiye Cumhuriyeti ile vatandaşlık bağı bulunmayan kişi.', 'YUKK m. 3'),
  KollukTerim('Yabancılar', 'Geri gönderme yasağı', 'Kimse işkenceye, insanlık dışı veya onur kırıcı muameleye uğrayacağı ya da hayatı veya hürriyeti tehdit altında olacağı bir yere gönderilemez.', 'YUKK m. 4'),
  KollukTerim('Yabancılar', 'İdari gözetim', 'Sınır dışı edilecek yabancının geri gönderme merkezinde tutulması; en fazla 6 ay, iş birliği yapılmazsa 6 ay daha uzatılabilir.', 'YUKK m. 57'),
  KollukTerim('Yabancılar', 'Sınır dışı etme', 'Valilikçe alınan ve gerekçesiyle tebliğ edilen karar; tebliğden itibaren 7 gün içinde idare mahkemesine başvurulabilir.', 'YUKK m. 53'),
  KollukTerim('Yabancılar', 'Göçmen kaçakçılığı', 'Doğrudan ya da dolaylı maddi menfaat elde etmek amacıyla yabancıyı yasal olmayan yollarla ülkeye sokmak, ülkede kalmasına ya da yurt dışına çıkmasına imkân sağlamak.', 'TCK m. 79'),
  KollukTerim('Yabancılar', 'İnsan ticareti', 'Zorla çalıştırma, fuhuş, organ alma gibi amaçlarla tehdit, baskı, cebir veya nüfuzu kötüye kullanarak kişileri tedarik etmek, kaçırmak, barındırmak ya da nakletmek.', 'TCK m. 80'),

  // Trafik
  KollukTerim('Trafik', 'Trafik kazası', 'Karayolunda hareket hâlindeki bir veya birden çok aracın karıştığı, ölüm, yaralanma veya zararla sonuçlanan olay.', 'Karayolları Trafik Kanunu m. 3'),
  KollukTerim('Trafik', 'Ceza puanı', 'Kurallara uymayan sürücüye yazılan puan; bir yılda 100 puanı dolduranın sürücü belgesi geri alınır ve eğitim şartı uygulanır.', 'Karayolları Trafik Kanunu m. 118'),
  KollukTerim('Trafik', 'Trafikten men', 'Aracın, eksik veya uygunsuz durumu giderilinceye ya da yükümlülük yerine getirilinceye kadar trafiğe çıkarılmaması.', 'Karayolları Trafik Kanunu m. 3'),

  // Personel ve disiplin
  KollukTerim('Personel ve disiplin', 'Disiplin amiri', 'Memurun disiplin cezalarını vermeye yetkili amir; uyarma, kınama ve aylıktan kesmeyi verir.', 'DMK m. 126'),
  KollukTerim('Personel ve disiplin', 'Görevden uzaklaştırma', 'Kamu hizmetinin gerektirdiği hâllerde soruşturmanın selameti için memurun görevinden geçici olarak uzaklaştırılması; bir ihtiyati tedbirdir.', 'DMK m. 137'),
  KollukTerim('Personel ve disiplin', 'Savunma hakkı', 'Savunması alınmadan disiplin cezası verilemez; savunma için en az 7 gün süre verilir.', 'DMK m. 130'),
  KollukTerim('Personel ve disiplin', 'Mal bildirimi', 'Kamu görevlilerinin kendilerine, eşlerine ve velayetleri altındaki çocuklarına ait mal varlığını bildirmesi.', '3628 sayılı Kanun'),
  KollukTerim('Personel ve disiplin', 'Bilgi edinme hakkı', 'Herkesin kamu kurum ve kuruluşlarından bilgi ve belge isteme hakkı; başvuru 15 iş günü içinde cevaplanır.', 'Bilgi Edinme Hakkı Kanunu m. 4, 11'),

  // Askerî
  KollukTerim('Askerî', 'Amir', 'Makam ve memuriyet itibarıyla emretme yetkisi bulunan kişi.', 'İç Hizmet Kanunu m. 9'),
  KollukTerim('Askerî', 'Üst', 'Rütbe veya kıdem bakımından büyük olan kişi.', 'İç Hizmet Kanunu m. 10'),
  KollukTerim('Askerî', 'Firar', 'Kıtasından veya görev yerinden izinsiz olarak altı günden fazla uzaklaşmak ya da izin süresi bittiği hâlde dönmemek.', 'Askerî Ceza Kanunu m. 66'),
  KollukTerim('Askerî', 'Yoklama kaçağı', 'Yoklama döneminde geçerli bir mazereti olmadan yoklamaya gelmeyen yükümlü.', 'Askeralma Kanunu m. 3'),
  KollukTerim('Askerî', 'Bakaya', 'Askerliğine karar verilip sevk edildiği hâlde geçerli bir mazereti olmadan belirtilen zamanda birliğine katılmayan yükümlü.', 'Askeralma Kanunu m. 3'),
];
// dart format on

/// Bütün sözlük: önce elle yazılanlar, sonra aynı alanda bulunmayan resmî tanımlar.
/// Terimler alan içinde alfabetik sıradadır.
final List<KollukTerim> kollukSozluk = () {
  final seen = <String>{};
  final out = <KollukTerim>[];
  for (final t in [..._elleSozluk, ...kollukSozlukResmi]) {
    if (seen.add('${t.alan}|${t.terim.toLowerCase()}')) out.add(t);
  }
  return out;
}();

/// Sözlük terimleri hap kartı olarak (ön yüz terim, arka yüz tanım + dayanak).
List<Hap> kollukSozlukHaplari([String? alan]) => [
      for (final t in kollukSozluk)
        if (alan == null || t.alan == alan) Hap(t.id, t.terim, '${t.tanim}\n\n${t.dayanak}'),
    ];

/// "Hangi terim?" testi: tanım verilir, terim sorulur. Yanlış şıklar önce
/// aynı alandan seçilir; böylece benzer kavramlar ayırt edilir.
List<Question> kollukSozlukTesti(int adet, {int? seed, String? alan}) {
  final r = Random(seed);
  final havuz = [for (final t in kollukSozluk) if (alan == null || t.alan == alan) t]..shuffle(r);
  return [
    for (final t in havuz.take(adet))
      () {
        final ayni = [for (final o in kollukSozluk) if (o.alan == t.alan && o.terim != t.terim) o.terim]..shuffle(r);
        final diger = [for (final o in kollukSozluk) if (o.alan != t.alan) o.terim]..shuffle(r);
        final yanlis = [...ayni, ...diger].take(3).toList();
        final secenek = [t.terim, ...yanlis]..shuffle(r);
        return Question(
          '${t.id}_test',
          'Aşağıdaki tanım hangi kavrama aittir?\n\n“${t.tanim}”',
          secenek,
          secenek.indexOf(t.terim),
          '${t.terim}: ${t.tanim} (${t.dayanak})',
          level: 1,
          source: t.dayanak,
        );
      }(),
  ];
}

/// Kolluk mevzuatındaki kanunlar (yalnız sayısı olan kanunlar).
List<Kanun> kollukNumaraliKanunlar(Iterable<Kanun> kanunlar) {
  final seen = <int>{};
  return [
    for (final k in kanunlar)
      if (k.tur == 1 && k.no > 0 && seen.add(k.no)) k,
  ];
}

/// "Kanun numarası" testi: sayıdan kanunu ya da kanundan sayıyı bulma.
List<Question> kanunNumarasiTesti(List<Kanun> liste, int adet, {int? seed}) {
  final r = Random(seed);
  if (liste.length < 4) return const [];
  final havuz = [...liste]..shuffle(r);
  final out = <Question>[];
  for (var i = 0; i < min(adet, havuz.length); i++) {
    final k = havuz[i];
    final digerleri = [for (final o in liste) if (o.no != k.no) o]..shuffle(r);
    final yanlis = digerleri.take(3).toList();
    final aciklama = '${k.no} sayılı ${k.ad} (${k.kisa}).';
    if (i.isEven) {
      final secenek = [k.ad, ...yanlis.map((o) => o.ad)]..shuffle(r);
      out.add(Question('kno_${k.id}_a', '${k.no} sayılı kanun hangisidir?', secenek, secenek.indexOf(k.ad), aciklama,
          level: 1, source: '${k.no} sayılı ${k.ad}'));
    } else {
      final secenek = ['${k.no}', ...yanlis.map((o) => '${o.no}')]..shuffle(r);
      out.add(Question('kno_${k.id}_b', '${k.ad} kaç sayılıdır?', secenek, secenek.indexOf('${k.no}'), aciklama,
          level: 1, source: '${k.no} sayılı ${k.ad}'));
    }
  }
  return out;
}
