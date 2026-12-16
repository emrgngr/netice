/// Suç ve vaka rehberi: sahada en sık karşılaşılan suçlardan başlayarak,
/// soruşturmanın ilk (bulgu toplama) aşamasında kolluğun dikkat etmesi
/// gereken hususlar, sistemli başlıklar altında.
///
/// Her suçta: suçun maddesi, şikâyet ve uzlaştırma durumu, ilk müdahale,
/// olay yeri ve deliller, kişiler (mağdur, tanık, şüpheli), koruma
/// tedbirleri (arama, el koyma vb.), savcılık ve evrak, sık yapılan hatalar,
/// ilgili tutanak taslakları.
///
/// Hükümler Kolluk kütüphanesindeki resmî metinden (2026-12-16 sürümü)
/// özetlenmiştir; dayanak satırı o maddeyi açar. Madde dayanağı olmayan
/// satırlar uygulama önerisidir (iyi uygulama), hukuki hüküm değildir.
/// Her olayda Cumhuriyet savcısının talimatı esastır.
library;

/// Kolluk kütüphanesi kimliği (km_*) ve madde ("m. 141", "m. 86/2", "m. 123/A").
class VakaMadde {
  final String kanun;
  final String madde;
  const VakaMadde(this.kanun, this.madde);

  /// "m. 86/2" → "86"; "m. 123/A" → "123/A" (fıkra değil, harfli madde).
  String get maddeNo {
    final m = RegExp(r'm\. (\d+(?:/[A-ZÇĞİÖŞÜ])?)').firstMatch(madde);
    return m?.group(1) ?? '';
  }
}

/// Bir kontrol satırı; [dayanak] yoksa uygulama önerisidir.
class VakaAdim {
  final String metin;
  final VakaMadde? dayanak;
  const VakaAdim(this.metin, [this.dayanak]);
}

class VakaBolum {
  final String baslik;
  final List<VakaAdim> adimlar;
  const VakaBolum(this.baslik, this.adimlar);
}

/// Suçun adı ve maddesi (ör. "Nitelikli hırsızlık", TCK m. 142).
class VakaSuc {
  final String ad;
  final VakaMadde madde;
  const VakaSuc(this.ad, this.madde);
}

class KollukVaka {
  final String id;
  final String ad;
  final String kategori;

  /// Bir cümlelik tanım.
  final String ozet;
  final List<VakaSuc> suclar;

  /// Soruşturma koşulu: re'sen mi, şikâyete mi bağlı (kısa).
  final String sikayet;

  /// Uzlaştırma kapsamı (CMK m. 253).
  final String uzlasma;
  final List<VakaBolum> bolumler;

  /// İlgili tutanak taslakları (kolluk_tutanak.dart kimlikleri).
  final List<String> tutanaklar;

  /// Aramada eşleşsin diye halk dilindeki adlar.
  final String anahtar;
  const KollukVaka({
    required this.id,
    required this.ad,
    required this.kategori,
    required this.ozet,
    required this.suclar,
    required this.sikayet,
    required this.uzlasma,
    required this.bolumler,
    this.tutanaklar = const [],
    this.anahtar = '',
  });
}

// Bölüm başlıkları (her suçta aynı sırada).
const vakaIlk = 'İlk müdahale';
const vakaDelil = 'Olay yeri ve deliller';
const vakaKisi = 'Mağdur, tanık, şüpheli';
const vakaTedbir = 'Arama, el koyma ve diğer tedbirler';
const vakaSavci = 'Savcılık, süreler ve evrak';
const vakaHata = 'Sık yapılan hatalar';

const _tck = 'km_tck';
const _cmk = 'km_cmk';
const _arama = 'km_arama';
const _gozalti = 'km_gozalti';
const _adli = 'km_adli_kolluk';

VakaMadde _t(String m) => VakaMadde(_tck, 'm. $m');
VakaMadde _c(String m) => VakaMadde(_cmk, 'm. $m');

/// Kategoriler (sıra).
const vakaKategorileri = ['Her olayda', 'Kişilere karşı', 'Malvarlığına karşı', 'Aile ve çocuk', 'Cinsel suçlar', 'Uyuşturucu ve silah', 'Trafik', 'Bilişim ve belge', 'Kamu düzeni ve özel kanunlar'];

/// Her olayda geçerli ortak adımlar (her suçun başında gösterilir).
final vakaOrtakAdimlar = <VakaBolum>[
  VakaBolum(vakaIlk, [
    VakaAdim('Önce can güvenliği: yaralıya ilk yardım ve 112, tehlikeyi (silah, yangın, trafik) ortadan kaldır, kendi ve ekip güvenliğini sağla.'),
    VakaAdim('Suç işlerken rastlanan ya da suçüstü izlenen kişi yakalanabilir; kolluk, gecikmesinde sakınca bulunan hâllerde yakalama emri gerektiren kişiyi de yakalar.', VakaMadde(_cmk, 'm. 90')),
    VakaAdim('Yakalanan kişiye kanuni hakları derhâl bildirilir (susma, müdafi, yakınına haber).', VakaMadde(_cmk, 'm. 90/4')),
    VakaAdim('Olay ve yakalanan kişi hakkında Cumhuriyet savcısına hemen bilgi verilir; talimata göre işlem yapılır.', VakaMadde(_cmk, 'm. 90/5')),
    VakaAdim('Olay yerinde işlemlere engel olan ya da alınan tedbirlere aykırı davranan kişiler işlem bitinceye kadar, gerekirse zor kullanılarak men edilir.', VakaMadde(_cmk, 'm. 168')),
  ]),
  VakaBolum(vakaDelil, [
    VakaAdim('Olay yerini şeritle kapat; giriş-çıkışı tek yoldan yap, girenleri saat saat kaydet. İlk ekip hiçbir şeye dokunmaz, yerini değiştirmez.'),
    VakaAdim(
      'Kamuya açık alanlarda olay yeri incelemesi için emir veya karar gerekmez; konut, işyeri ve kapalı alanlarda hâkim kararı ya da gecikmesinde sakınca varsa savcının yazılı emri gerekir.',
      VakaMadde(_arama, 'm. 9'),
    ),
    VakaAdim('Kamera kayıtlarını ilk saatlerde tespit et (işyeri, belediye, MOBESE, araç kamerası); kayıtlar kısa sürede üzerine yazılabilir. Kayıt saatini gerçek saatle karşılaştırıp tutanağa yaz.'),
    VakaAdim('Şüphelinin lehine ve aleyhine olan bütün deliller toplanır; hukuka aykırı elde edilen delil varsa fezlekede belirtilir.', VakaMadde(_adli, 'm. 6')),
    VakaAdim('Her delil ayrı paketlenir, etiketlenir; kim, ne zaman, nereden aldı, kime teslim etti yazılır (delil zinciri).'),
  ]),
  VakaBolum(vakaKisi, [
    VakaAdim('İfade alırken kimlik saptanır, yüklenen suç anlatılır, müdafi hakkı ve susma hakkı hatırlatılır, ifade tutanağa bağlanır.', VakaMadde(_cmk, 'm. 147')),
    VakaAdim('Kötü davranma, yorma, aldatma, tehdit, kanuna aykırı vaat yasaktır; bu yollarla alınan ifade rıza olsa da delil olamaz.', VakaMadde(_cmk, 'm. 148')),
    VakaAdim('Müdafi olmadan kollukta alınan ifade, hâkim önünde doğrulanmadıkça hükme esas alınamaz: mümkünse müdafi hazırken al.', VakaMadde(_cmk, 'm. 148/4')),
    VakaAdim('Mağdur ve şikâyetçiye haklarını anlat ve bunu tutanağa yaz.', VakaMadde(_cmk, 'm. 234/3')),
    VakaAdim('12 yaşını doldurmamış çocuk suç nedeniyle yakalanamaz, ifadesi alınamaz; 12–18 yaş çocuk derhâl savcılığa sevk edilir, müdafi hazır bulundurulur.', VakaMadde(_gozalti, 'm. 19')),
  ]),
  VakaBolum(vakaTedbir, [
    VakaAdim(
      'Arama: hâkim kararı; gecikmesinde sakınca varsa savcının, ona ulaşılamazsa kolluk amirinin yazılı emri. Konut, işyeri ve kapalı alanda kolluk amiri emri yetmez.',
      VakaMadde(_cmk, 'm. 119'),
    ),
    VakaAdim('Konut, işyeri ve kapalı yerde gece arama yapılmaz (suçüstü, gecikmesinde sakınca, kaçağın yakalanması hariç).', VakaMadde(_cmk, 'm. 118')),
    VakaAdim('Savcı yoksa konut ve işyeri aramasında ihtiyar heyetinden ya da komşulardan iki kişi bulundurulur.', VakaMadde(_cmk, 'm. 119/4')),
    VakaAdim('El koyma da aynı yetki sırasıyla yapılır; hâkim kararı olmadan yapılan el koyma 24 saat içinde hâkim onayına sunulur, 48 saatte karar yoksa kalkar.', VakaMadde(_cmk, 'm. 127')),
    VakaAdim('El konulan eşyanın tam listesi yapılır, mühürlenir; istenirse ilgiliye liste verilir.', VakaMadde(_cmk, 'm. 121')),
  ]),
  VakaBolum(vakaSavci, [
    VakaAdim('Adli kolluk ihbar, şikâyet, el konulan olay, yakalanan kişi ve uygulanan tedbirleri derhâl savcılığa ve en üst kolluk amirine bildirir.', VakaMadde(_adli, 'm. 6')),
    VakaAdim(
      'Gözaltı süresi yakalamadan itibaren 24 saat (en yakın hâkime gönderme süresi hariç; bu süre 12 saati geçemez). Toplu suçlarda savcı günlük olarak 3 güne kadar uzatabilir.',
      VakaMadde(_cmk, 'm. 91'),
    ),
    VakaAdim('Soruşturma işlemleri gizlidir: fotoğraf, kimlik, ifade bilgisi paylaşılmaz.', VakaMadde(_cmk, 'm. 157')),
    VakaAdim('Şikâyete bağlı suçta şikâyet süresi, fiili ve faili öğrenmeden itibaren 6 aydır: şikâyet tarihini ve beyanı açıkça tutanağa geçir.', VakaMadde(_tck, 'm. 73')),
  ]),
];

/// Uygulamada en sık karşılaşılan suçlar önde olacak şekilde sıralı.
final kollukVakalari = <KollukVaka>[
  // ------------------------------------------------------------------ 1
  KollukVaka(
    id: 'kasten_yaralama',
    ad: 'Kasten yaralama (kavga, darp)',
    kategori: 'Kişilere karşı',
    ozet: 'Kasten başkasının vücuduna acı veren veya sağlığını ya da algılama yeteneğini bozan fiil.',
    suclar: [VakaSuc('Kasten yaralama', _t('86')), VakaSuc('Neticesi sebebiyle ağırlaşmış yaralama', _t('87'))],
    sikayet: 'Basit tıbbi müdahaleyle giderilebilecek hafif yaralama (86/2) şikâyete bağlı; diğerleri re\'sen.',
    uzlasma: 'Uzlaştırma kapsamında (86/3 hariç). Eşe, çocuğa, silahla vb. nitelikli hâller (86/3) uzlaşmaya girmez.',
    anahtar: 'darp kavga dövme bıçaklama yumruk yaralama arbede',
    tutanaklar: ['olay', 'saglik', 'teshis', 'ifade', 'sikayet', 'el_koyma', 'kamera'],
    bolumler: [
      VakaBolum(vakaIlk, [
        VakaAdim('Tarafları ayır, kavgayı sonlandır; yaralıya ilk yardım, gerekirse 112.'),
        VakaAdim('Kavganın sürdüğü anda failler suçüstü yakalanabilir.', _c('90')),
        VakaAdim('Kullanılan alet (bıçak, sopa, şişe) varsa yerini koru; çıplak elle tutma, eldivenle al ya da olay yeri ekibine bırak.'),
        VakaAdim('Taraflardan kimin saldıran, kimin savunan olduğunu sahada karara bağlama; herkesi ayrı ayrı dinle.'),
      ]),
      VakaBolum(vakaDelil, [
        VakaAdim('Mağdur ve şüpheli için adli muayene (darp) raporu al: yaranın yeri, sayısı, basit tıbbi müdahaleyle giderilip giderilemeyeceği, hayati tehlike ve kemik kırığı mutlaka sorulmalı.'),
        VakaAdim('Raporda hayati tehlike, kırık, yüzde sabit iz gibi ağır sonuçlar varsa suç 87. maddeye göre ağırlaşır: kesin rapor için Adli Tıp sevki gerekebilir.', _t('87')),
        VakaAdim('Silahla yaralama (bıçak, sopa dâhil) nitelikli hâldir; aletin ele geçirilmesi ve tutanakla tarif edilmesi önemlidir.', _t('86/3')),
        VakaAdim('Yaraların fotoğrafını cetvelle çek (mağdurun rızasıyla); giysilerdeki kan ve yırtığı paketle.'),
        VakaAdim('Kamera kayıtları ve kavgayı telefonla çeken görgü tanıklarının kayıtlarını tespit et.'),
      ]),
      VakaBolum(vakaKisi, [
        VakaAdim('Görgü tanıklarını olay yerinde, birbirlerinden ayrı dinle; kavgayı kimin başlattığını, kim neyle vurduğunu sor.'),
        VakaAdim('Mağdurun şikâyetçi olup olmadığını açıkça sor ve yaz (hafif yaralamada şikâyet şarttır).', _t('86/2')),
        VakaAdim('Kadına karşı kasten yaralamada mağdur, vekili yoksa barodan avukat isteyebilir; bunu bildir.', _c('234')),
        VakaAdim('Karşılıklı yaralamada her iki taraf hem şüpheli hem mağdurdur: iki ayrı sıfatla ifade al.'),
      ]),
      VakaBolum(vakaTedbir, [
        VakaAdim('Suçta kullanılan alete el koy; rızayla teslim edilmezse yetkili merciin kararı/emriyle.', _c('123')),
        VakaAdim('Yaralama sonucu ağır ise ya da ölüm riski varsa olay yeri inceleme ekibi çağrılır.'),
      ]),
      VakaBolum(vakaSavci, [
        VakaAdim('Savcıya bildirirken raporun sonucunu (basit tıbbi müdahale / hayati tehlike) ve kullanılan aleti mutlaka söyle; suçun niteliği buna göre değişir.'),
        VakaAdim('Hafif yaralamada şikâyet yoksa işlem şikâyet beyanıyla birlikte savcıya bildirilir; şikâyet süresi 6 aydır.', _t('73')),
      ]),
      VakaBolum(vakaHata, [
        VakaAdim('Kesin olmayan (geçici) raporla dosyayı kapatmak: ağır sonuçlar sonradan ortaya çıkabilir.'),
        VakaAdim('Mağdurun "şikâyetçi değilim" beyanını re\'sen kovuşturulan nitelikli yaralamada sonuç doğuruyor sanmak.'),
        VakaAdim('Kavgadaki tüm tarafları aynı araçta, aynı odada bekletmek (yeni kavga ve ifade etkilenmesi).'),
      ]),
    ],
  ),
  // ------------------------------------------------------------------ 2
  KollukVaka(
    id: 'hirsizlik',
    ad: 'Hırsızlık (ev, işyeri, araç, kapkaç)',
    kategori: 'Malvarlığına karşı',
    ozet: 'Zilyedinin rızası olmadan başkasına ait taşınır malı, yarar sağlamak maksadıyla bulunduğu yerden almak.',
    suclar: [VakaSuc('Hırsızlık', _t('141')), VakaSuc('Nitelikli hırsızlık', _t('142')), VakaSuc('Gece vakti', _t('143')), VakaSuc('Suç eşyasını satın alma, kabul', _t('165'))],
    sikayet: 'Re\'sen. Paydaş malı ya da alacak tahsili amaçlı hırsızlık (144) ve kullanma hırsızlığında indirim (146) şikâyete bağlıdır.',
    uzlasma: 'Basit hırsızlık (141) uzlaştırma kapsamında; nitelikli hırsızlık (142) kapsam dışı.',
    anahtar: 'çalma ev soyma kapkaç oto hırsızlığı yankesici işyeri',
    tutanaklar: ['olay_yeri', 'kamera', 'el_koyma', 'sahibine_iade', 'teshis', 'yer_gosterme', 'ifade'],
    bolumler: [
      VakaBolum(vakaIlk, [
        VakaAdim('Hırsızlık hâlâ sürüyor olabilir: binayı dışarıdan kontrol et, kaçış yollarını tut, içeride kimse var mı dinle.'),
        VakaAdim('Mağdurdan girişten önce bilgi al: neler değişmiş, eve en son kim girmiş, nereye dokunmuş.'),
        VakaAdim('Olay yeri inceleme (parmak izi, ayakkabı izi) gelene kadar kapı, pencere, çekmece ve dağınık eşyaya dokunulmasın; mağdur ortalığı toplamasın.'),
      ]),
      VakaBolum(vakaDelil, [
        VakaAdim('Giriş yolunu tespit et: zorlanan kilit, kırılan cam, taklit anahtar. Kilit açma ya da bina içinde korunan eşya nitelikli hâldir.', _t('142/2')),
        VakaAdim('Gece işlendiyse saat aralığını belirle (ceza yarı oranında artar).', _t('143')),
        VakaAdim('Çalınan eşyanın listesini, seri numarasını, IMEI\'sini, fatura ya da fotoğrafını mağdurdan al.'),
        VakaAdim('Çevredeki kameralar, kapı zilleri, araç kameraları: kaçış yönünü belirle.'),
        VakaAdim('Kapkaç ("elde veya üstte taşınan eşyayı çekip alma") nitelikli hâldir; mağdurun eşyayı elinde mi tuttuğunu yaz.', _t('142/2')),
      ]),
      VakaBolum(vakaKisi, [
        VakaAdim('Komşulardan olay saatinde gördüklerini, duydukları sesi sor; tanık bilgilerini al.'),
        VakaAdim('Şüpheli yakalanınca teşhis için fotoğraf ya da sıra teşhisi usulüne uygun yapılsın; tek kişilik gösterme teşhisi zayıf delildir.'),
        VakaAdim('Malı satın alan kişi suça iştirak etmemişse "suç eşyasını satın alma" yönünden ayrıca değerlendirilir.', _t('165')),
      ]),
      VakaBolum(vakaTedbir, [
        VakaAdim('Şüphelinin konutunda çalıntı eşya araması için hâkim kararı ya da gecikmesinde sakınca varsa savcının yazılı emri gerekir.', _c('119')),
        VakaAdim('Bulunan eşyaya el koy, değerini tespit ettir, mağdura bildir.', _c('123')),
        VakaAdim('Eşya teşhis edilince savcının talimatıyla sahibine iade tutanağı düzenlenir.'),
        VakaAdim('Hırsızlık amacıyla girilen konut ya da kırılan kapı için şikâyet aranmaz.', _t('142/4')),
      ]),
      VakaBolum(vakaSavci, [
        VakaAdim('Zarar giderildiyse (eşya iade, tazmin) bunu tutanağa yaz: etkin pişmanlık indirimi kovuşturma başlamadan önce yapılırsa üçte ikiye kadar.', _t('168')),
        VakaAdim('Seri hırsızlıklarda benzer olayları (aynı yöntem, aynı bölge) karşılaştırıp savcıya rapor et.'),
      ]),
      VakaBolum(vakaHata, [
        VakaAdim('Mağdurun eşyalarını toplamasına izin verip izleri yok etmek.'),
        VakaAdim('Eşya listesini eksik almak: sonradan ortaya çıkan eşya şüpheli lehine yorumlanır.'),
        VakaAdim('Kamera kaydını "sonra alırız" deyip kaybetmek.'),
      ]),
    ],
  ),
  // ------------------------------------------------------------------ 3
  KollukVaka(
    id: 'tehdit',
    ad: 'Tehdit',
    kategori: 'Kişilere karşı',
    ozet: 'Bir kimseyi kendisinin veya yakınının hayatına, vücut veya cinsel dokunulmazlığına saldıracağından bahisle korkutmak.',
    suclar: [VakaSuc('Tehdit', _t('106'))],
    sikayet: 'Hayata, vücut veya cinsel dokunulmazlığa yönelik tehdit re\'sen; malvarlığına zarar ya da "sair kötülük" tehdidi şikâyete bağlı.',
    uzlasma: 'Birinci fıkradaki tehdit uzlaştırma kapsamında; silahla, birden fazla kişiyle vb. nitelikli tehdit (106/2) kapsam dışı.',
    anahtar: 'öldürürüm seni gözdağı mesajla tehdit telefonla tehdit',
    tutanaklar: ['sikayet', 'ifade', 'dijital', 'el_koyma'],
    bolumler: [
      VakaBolum(vakaIlk, [
        VakaAdim('Tehdit hâlâ sürüyorsa (kapıda bekleyen, silah gösteren) önce mağduru güvene al.'),
        VakaAdim('Aile içi ya da eski eş kaynaklıysa 6284 tedbirlerini de değerlendir (bkz. Aile içi şiddet).'),
      ]),
      VakaBolum(vakaDelil, [
        VakaAdim('Mesaj, sesli mesaj, sosyal medya iletisi: mağdurun telefonunda ekran görüntüsünü tarih, saat ve gönderen numarası/hesap görünecek şekilde al; tutanakla tespit et.'),
        VakaAdim('Tehdidin sözlerini aynen (tırnak içinde) yaz; "öldürürüm" ile "seni görürüm" aynı değerlendirilmez.'),
        VakaAdim('Silahla, kimliğini gizleyerek, imzasız mektupla, birden fazla kişiyle ya da suç örgütü adıyla tehdit nitelikli hâldir; bunları ayrıca tespit et.', _t('106/2')),
      ]),
      VakaBolum(vakaKisi, [
        VakaAdim('Tehdidi duyan tanıkları dinle; telefonla yapıldıysa konuşma sırasında yanında olan var mı sor.'),
        VakaAdim('Kadına karşı tehditte cezanın alt sınırı yükselir; bunu tutanakta belirt.', _t('106')),
      ]),
      VakaBolum(vakaTedbir, [VakaAdim('Kullanılan silaha el koy; şüphelinin hattına ilişkin iletişim tespiti ancak hâkim (gecikmesinde sakınca varsa savcı) kararıyla.', _c('135'))]),
      VakaBolum(vakaSavci, [VakaAdim('Şikâyete bağlı türde (malvarlığı, sair kötülük) şikâyet beyanını ve tarihini al.', _t('73'))]),
      VakaBolum(vakaHata, [VakaAdim('Mesajları mağdurdan "silmeden sakla" dememek.'), VakaAdim('Tehdidin içeriğini genel ifadeyle ("tehdit etti") yazmak.')]),
    ],
  ),
  // ------------------------------------------------------------------ 4
  KollukVaka(
    id: 'hakaret',
    ad: 'Hakaret',
    kategori: 'Kişilere karşı',
    ozet: 'Bir kimseye onur, şeref ve saygınlığını rencide edecek somut fiil isnat etmek veya sövmek.',
    suclar: [VakaSuc('Hakaret', _t('125')), VakaSuc('Haksız fiile tepki, karşılıklı hakaret', _t('129')), VakaSuc('Soruşturma koşulu', _t('131'))],
    sikayet: 'Şikâyete bağlı; kamu görevlisine görevinden dolayı hakaret re\'sen. Şikâyet süresi 6 ay ve fiilden itibaren en çok 2 yıl.',
    uzlasma: 'Uzlaştırma yapılamaz (CMK 253/3).',
    anahtar: 'küfür sövme aşağılama sosyal medyada hakaret polise hakaret',
    tutanaklar: ['sikayet', 'ifade', 'dijital'],
    bolumler: [
      VakaBolum(vakaIlk, [VakaAdim('Kolluk görevlisine görevi nedeniyle hakaret edildiyse soğukkanlı kal; olayı ve sözleri hemen not et, tanık ve kamera tespit et.')]),
      VakaBolum(vakaDelil, [
        VakaAdim('Sözleri aynen yaz. Mağdurun yokluğunda hakaret için en az üç kişiyle ihtilat (üç kişinin duyması) gerekir: kimlerin duyduğunu tespit et.', _t('125')),
        VakaAdim('Sesli, yazılı veya görüntülü iletiyle hakarette ileti tarih-saat ve gönderenle birlikte tespit edilir.', _t('125/2')),
        VakaAdim('Alenen (herkesin görebileceği paylaşım) işlenmesi ceza artırır: paylaşımın herkese açık olup olmadığını yaz.', _t('125/4')),
      ]),
      VakaBolum(vakaKisi, [VakaAdim('Karşılıklı hakaret ya da haksız fiile tepki varsa her iki tarafın beyanını al.', _t('129'))]),
      VakaBolum(vakaSavci, [VakaAdim('Şikâyet tarihini ve olay tarihini açıkça yaz: hakarette şikâyet en geç fiilden itibaren 2 yıl içinde yapılabilir.', _t('73/2'))]),
      VakaBolum(vakaHata, [VakaAdim('Taraflara "barışın" diyerek uzlaşma yapılabilir sanmak (hakarette uzlaştırma yok).'), VakaAdim('Görevliye hakarette şikâyet aranmadığını unutmak.')]),
    ],
  ),
  // ------------------------------------------------------------------ 5
  KollukVaka(
    id: 'aile_ici_siddet',
    ad: 'Aile içi şiddet ve kadına şiddet',
    kategori: 'Aile ve çocuk',
    ozet: 'Aile bireyleri, eşler, boşanmış eşler ya da tek taraflı ısrarlı takip mağdurlarına yönelik fiziksel, cinsel, psikolojik veya ekonomik şiddet.',
    suclar: [
      VakaSuc('Kasten yaralama (eşe, üstsoya, altsoya)', _t('86/3')),
      VakaSuc('Tehdit', _t('106')),
      VakaSuc('Israrlı takip', _t('123/A')),
      VakaSuc('Tedbir kararına aykırılık', VakaMadde('km_6284', 'm. 13')),
    ],
    sikayet: 'Eşe karşı kasten yaralama şikâyete bağlı değildir (86/3). Israrlı takip şikâyete bağlıdır. Tedbir için şiddetin ispatı aranmaz.',
    uzlasma: 'Eşe karşı nitelikli kasten yaralama ve ısrarlı takip uzlaştırma kapsamı dışında.',
    anahtar: 'eşini dövdü kadına şiddet 6284 uzaklaştırma kararı koruma kararı KADES',
    tutanaklar: ['aile', 'tedbir_teblig', 'saglik', 'ifade', 'cocuk'],
    bolumler: [
      VakaBolum(vakaIlk, [
        VakaAdim('Şiddet veya şiddet tehlikesi ihbarını alan kamu görevlisi görevini gecikmeksizin yerine getirir.', VakaMadde('km_6284', 'm. 7')),
        VakaAdim('Tarafları ayır, mağdurla şiddet uygulayanı ayrı ortamda dinle; çocuklar varsa onları güvene al.'),
        VakaAdim(
          'Gecikmesinde sakınca varsa kolluk amiri; şiddet tehdidi ve hakarette bulunmama, ortak konuttan uzaklaştırma, korunan kişiye ve yakınlarına yaklaşmama önleyici tedbirlerini alabilir; evrak ilk iş günü hâkim onayına sunulur, 24 saatte onaylanmazsa kalkar.',
          VakaMadde('km_6284', 'm. 5/2'),
        ),
        VakaAdim(
          'Gecikmesinde sakınca varsa kolluk amiri barınma yeri sağlanması ve (hayati tehlike varsa) geçici koruma tedbirlerini de alabilir; mülki amir 48 saatte onaylamazsa kalkar.',
          VakaMadde('km_6284', 'm. 3/2'),
        ),
      ]),
      VakaBolum(vakaDelil, [
        VakaAdim('Koruyucu tedbir için şiddetin uygulandığına dair delil veya belge aranmaz; mağdurun beyanı yeter.', VakaMadde('km_6284', 'm. 8/3')),
        VakaAdim('Suç soruşturması için ayrıca darp raporu, yaraların fotoğrafı, evdeki dağınıklık, kırık eşya, mesajlar ve komşu tanıklığı tespit edilir.'),
        VakaAdim('Evde ruhsatlı ya da zimmetli silah varsa hâkimin önleyici tedbiriyle teslim alınabilir; tedbir talebinde bunu belirt.', VakaMadde('km_6284', 'm. 5')),
      ]),
      VakaBolum(vakaKisi, [
        VakaAdim('Mağdura haklarını, şiddet önleme merkezlerini ve tedbir başvuru yollarını anlat; vekili yoksa barodan avukat isteyebileceğini bildir.', _c('234')),
        VakaAdim('Mağdur ve çocukların adres bilgileri gerekirse resmî kayıtlarda gizli tutulur; adresi şiddet uygulayana söyleme.', VakaMadde('km_6284', 'm. 8/6')),
      ]),
      VakaBolum(vakaTedbir, [
        VakaAdim('Kolluğun aldığı tedbir kararı şiddet uygulayana tutanakla derhâl tebliğ edilir ve aykırılıkta zorlama hapsi uygulanacağı ihtar edilir.', VakaMadde('km_6284', 'm. 8/4')),
        VakaAdim('Tedbir kararına aykırılık, fiil ayrıca suç olsa bile 3–10 gün zorlama hapsini gerektirir; her tekrarda 15–30 gün.', VakaMadde('km_6284', 'm. 13')),
      ]),
      VakaBolum(vakaSavci, [VakaAdim('Hem 6284 tedbir işlemlerini hem suç soruşturmasını ayrı ayrı yürüt; birini diğerinin yerine sayma.')]),
      VakaBolum(vakaHata, [
        VakaAdim('Mağdur "şikâyetçi değilim" dediği için eşe karşı yaralamada işlem yapmamak (re\'sen soruşturulur).'),
        VakaAdim('Tarafları karakolda yan yana oturtup "barıştırmaya" çalışmak.'),
        VakaAdim('Tedbir kararını sözlü bildirmek; tutanakla tebliğ edilmeyen karar aykırılıkta sorun çıkarır.'),
      ]),
    ],
  ),
  // ------------------------------------------------------------------ 6
  KollukVaka(
    id: 'uyusturucu_kullanma',
    ad: 'Uyuşturucu kullanma ve bulundurma',
    kategori: 'Uyuşturucu ve silah',
    ozet: 'Kullanmak için uyuşturucu veya uyarıcı madde satın almak, kabul etmek, bulundurmak ya da kullanmak.',
    suclar: [VakaSuc('Kullanmak için bulundurma, kullanma', _t('191'))],
    sikayet: 'Re\'sen. Şartlar aranmaksızın 5 yıl kamu davasının açılmasının ertelenmesi ve en az 1 yıl denetimli serbestlik uygulanır.',
    uzlasma: 'Uzlaştırma kapsamında değil.',
    anahtar: 'esrar bonzai sentetik hap içici madde kullanımı',
    tutanaklar: ['uyusturucu', 'ust', 'el_koyma', 'ifade', 'saglik'],
    bolumler: [
      VakaBolum(vakaIlk, [
        VakaAdim('Durdurma için somut emarelere dayanan makul şüphe gerekir; durdurma sebebini kişiye bildir.', VakaMadde(_arama, 'm. 27')),
        VakaAdim('Yoklama biçiminde kontrol, kişinin cinsiyetindeki görevlice yapılır.', VakaMadde(_arama, 'm. 27')),
      ]),
      VakaBolum(vakaDelil, [
        VakaAdim('Ele geçen maddeyi kişinin gözü önünde tart, paketle, mühürle; miktarı, paket sayısını ve paketleme şeklini yaz.'),
        VakaAdim('Kullanım mı ticaret mi: miktar, ayrı ayrı küçük paketler, hassas terazi, nakit ve çok sayıda mesaj ticareti düşündürür; bunları ayrıca tespit et (bkz. Uyuşturucu ticareti).'),
        VakaAdim('Kan, idrar gibi örnek almak için hâkim kararı (gecikmesinde sakınca varsa savcı kararı, 24 saatte hâkim onayı) gerekir.', _c('75')),
      ]),
      VakaBolum(vakaKisi, [VakaAdim('Maddeyi kimden aldığını sor; temin eden hakkındaki bilgi ticaret soruşturmasına esastır.')]),
      VakaBolum(vakaTedbir, [
        VakaAdim('Üst ve eşya araması: hâkim kararı ya da gecikmesinde sakınca varsa savcının, ona ulaşılamazsa kolluk amirinin yazılı emri.', _c('119')),
        VakaAdim('Kontrol sonucunda suça ilişkin iz ve delil elde edilirse kişi yakalanır.', VakaMadde(_arama, 'm. 27')),
      ]),
      VakaBolum(vakaSavci, [VakaAdim('Erteleme kararı kolluğa da bildirilir; erteleme süresinde yeniden kullanma ayrı soruşturma değil ihlal sebebidir.', _t('191'))]),
      VakaBolum(vakaHata, [VakaAdim('Maddeyi tartmadan, mühürlemeden götürmek (miktar itirazı).'), VakaAdim('Arama yetki belgesi olmadan cep ve çanta aramak.')]),
    ],
  ),
  // ------------------------------------------------------------------ 7
  KollukVaka(
    id: 'dolandiricilik',
    ad: 'Dolandırıcılık (telefon, internet, sahte polis/savcı)',
    kategori: 'Malvarlığına karşı',
    ozet: 'Hileli davranışlarla bir kimseyi aldatıp onun veya başkasının zararına yarar sağlamak.',
    suclar: [VakaSuc('Dolandırıcılık', _t('157')), VakaSuc('Nitelikli dolandırıcılık', _t('158')), VakaSuc('Alacak tahsili amaçlı', _t('159'))],
    sikayet: 'Re\'sen; alacak tahsili amaçlı dolandırıcılık (159) şikâyete bağlı.',
    uzlasma: 'Basit dolandırıcılık (157) uzlaştırma kapsamında; nitelikli dolandırıcılık (158) kapsam dışı.',
    anahtar: 'telefon dolandırıcılığı kendini polis savcı tanıtma IBAN hesap kiralama sahte ilan kripto',
    tutanaklar: ['sikayet', 'dijital', 'ifade', 'el_koyma'],
    bolumler: [
      VakaBolum(vakaIlk, [
        VakaAdim('Para transferi yeniyse mağdurun bankasını hemen arattır: işlemin durdurulması ya da bloke talebi için zaman çok kısıtlıdır.'),
        VakaAdim('Kendini kamu görevlisi ya da banka çalışanı olarak tanıtma, bilişim sistemi veya banka aracı kullanma nitelikli hâldir.', _t('158')),
      ]),
      VakaBolum(vakaDelil, [
        VakaAdim('Para gönderilen IBAN, hesap sahibi, tarih-saat, tutar, dekont; aranan numara ve görüşme kayıtlarının ekran görüntüsü.'),
        VakaAdim('İnternet ilanı ise ilan bağlantısı, ilan numarası, satıcı profili ve yazışmalar; silinmeden tespit et.'),
        VakaAdim('Banka hesabı, kart ya da kripto hesabını kullandıran kişi de iştirak yönünden değerlendirilir.', _t('158/4')),
      ]),
      VakaBolum(vakaKisi, [
        VakaAdim('Mağdura dolandırıcının söylediklerini sırasıyla anlattır; kullanılan kurum adı, unvan, "dosya numarası" gibi ayrıntıları yaz.'),
        VakaAdim('Yaşlı ya da algılama yeteneği zayıf mağdurlarda bu durumu da tespit et (nitelikli hâl).', _t('158')),
      ]),
      VakaBolum(vakaTedbir, [
        VakaAdim('Şüpheliye ait hesaplara el koyma için somut delillere dayalı kuvvetli şüphe ve hâkim kararı gerekir.', _c('128')),
        VakaAdim('Şüphelinin bilgisayar ve telefonunda arama, kopyalama hâkim (gecikmesinde sakınca varsa savcı) kararıyla.', _c('134')),
      ]),
      VakaBolum(vakaSavci, [
        VakaAdim('Zarar giderildiyse tutanağa yaz (etkin pişmanlık).', _t('168')),
        VakaAdim('Aynı IBAN\'a gönderim yapan başka mağdurlar olabilir: savcıya bağlantılı dosyaları bildir.'),
      ]),
      VakaBolum(vakaHata, [VakaAdim('Mağdura "bankana git" deyip zaman kaybettirmek.'), VakaAdim('Yazışmaları yalnız ekran görüntüsüyle bırakmak; hesap adı, numara ve bağlantı da yazılmalı.')]),
    ],
  ),
  // ------------------------------------------------------------------ 8
  KollukVaka(
    id: 'mala_zarar',
    ad: 'Mala zarar verme',
    kategori: 'Malvarlığına karşı',
    ozet: 'Başkasının taşınır veya taşınmaz malını yıkmak, tahrip etmek, yok etmek, bozmak, kullanılamaz hâle getirmek veya kirletmek.',
    suclar: [VakaSuc('Mala zarar verme', _t('151')), VakaSuc('Nitelikli mala zarar verme', _t('152'))],
    sikayet: 'Basit hâli şikâyete bağlı; kamu malına, ağaca, yakarak vb. nitelikli hâller (152) re\'sen.',
    uzlasma: 'Şikâyete bağlı olduğundan basit hâli uzlaştırma kapsamında.',
    anahtar: 'araç çizme cam kırma duvar yazısı kamu malına zarar yakma',
    tutanaklar: ['maddi_hasar', 'olay', 'kamera', 'sikayet'],
    bolumler: [
      VakaBolum(vakaDelil, [
        VakaAdim('Zararı fotoğrafla ve ölçüyle tespit et; zararın yaklaşık bedelini (fatura, usta keşfi) dosyaya koy.'),
        VakaAdim('Kamu malı, yangına karşı korunma eşyası, ağaç ya da yakarak işlenmesi nitelikli hâldir; malın niteliğini açıkça yaz.', _t('152')),
        VakaAdim('Hırsızlık amacıyla verilen zararda şikâyet aranmaz.', _t('142/4')),
      ]),
      VakaBolum(vakaKisi, [VakaAdim('Malın sahibinden şikâyet beyanı al; şirket ya da kamu malıysa yetkili temsilciyi dinle.')]),
      VakaBolum(vakaSavci, [VakaAdim('Zarar giderildiyse tutanağa yaz (etkin pişmanlık).', _t('168'))]),
      VakaBolum(vakaHata, [VakaAdim('Kamu malına zararı şikâyete bağlı sanmak.')]),
    ],
  ),
  // ------------------------------------------------------------------ 9
  KollukVaka(
    id: 'konut_dokunulmazligi',
    ad: 'Konut dokunulmazlığının ihlali',
    kategori: 'Kişilere karşı',
    ozet: 'Bir kimsenin konutuna veya eklentilerine rızasına aykırı girmek ya da rızayla girip çıkmamak.',
    suclar: [VakaSuc('Konut dokunulmazlığının ihlali', _t('116'))],
    sikayet: 'Şikâyete bağlı; cebir, tehdit kullanılarak veya gece işlenmesi (116/4) hâlinde şikâyet aranmaz.',
    uzlasma: 'Uzlaştırma kapsamında (116).',
    anahtar: 'eve zorla girme bahçeye girme işyerine girme',
    tutanaklar: ['olay', 'sikayet', 'ifade'],
    bolumler: [
      VakaBolum(vakaDelil, [
        VakaAdim('Girişin saatini (gece mi), yolunu ve cebir veya tehdit olup olmadığını tespit et.', _t('116/4')),
        VakaAdim('Ortak kullanılan konutta diğer kişinin rızası varsa suç oluşmayabilir; kimin rıza verdiğini sor.', _t('116/3')),
      ]),
      VakaBolum(vakaKisi, [VakaAdim('Amaç başka bir suçsa (hırsızlık, tehdit) o suçu da ayrıca değerlendir.')]),
      VakaBolum(vakaHata, [VakaAdim('Gece ya da cebirle girişte de şikâyet beklemek.')]),
    ],
  ),
  // ------------------------------------------------------------------ 10
  KollukVaka(
    id: 'trafik_kaza',
    ad: 'Yaralamalı ya da ölümlü trafik kazası',
    kategori: 'Trafik',
    ozet: 'Taksirle yaralama veya öldürme; alkollü ya da tehlikeli araç kullanma.',
    suclar: [VakaSuc('Taksirle öldürme', _t('85')), VakaSuc('Taksirle yaralama', _t('89')), VakaSuc('Trafik güvenliğini tehlikeye sokma', _t('179'))],
    sikayet: 'Taksirle yaralama şikâyete bağlı; bilinçli taksirde (basit yaralama hariç) şikâyet aranmaz. Taksirle öldürme ve 179 re\'sen.',
    uzlasma: 'Taksirle yaralama (89) uzlaştırma kapsamında.',
    anahtar: 'kaza çarpma yaya alkollü sürücü ehliyetsiz ölümlü kaza',
    tutanaklar: ['kaza', 'alkol', 'alkol_ret', 'men', 'belge_alma', 'saglik'],
    bolumler: [
      VakaBolum(vakaIlk, [
        VakaAdim('Kaza yerini işaretle ve trafiği yönlendir (ikincil kaza riski); yaralılara 112.'),
        VakaAdim('Araçların, yaya ve cismin son konumunu yer değiştirilmeden işaretle ve fotoğrafla.'),
      ]),
      VakaBolum(vakaDelil, [
        VakaAdim(
          'Yaralanmalı veya ölümlü kazaya karışan sürücünün alkol/uyuşturucu ölçümü zorunludur; itiraz eden ya da ölçüme izin vermeyenden sağlık kuruluşunda kan, idrar örneği alınır.',
          VakaMadde('km_ktk', 'm. 48'),
        ),
        VakaAdim('Fren izi, cam kırıkları, çarpma noktası, yol ve hava durumu, işaret ve ışıklar: kaza tespit tutanağına krokiyle geçir.'),
        VakaAdim('Kamera kayıtları ve araç kameraları; sürücülerin telefon kullanıp kullanmadığına ilişkin tanık beyanı.'),
      ]),
      VakaBolum(vakaKisi, [
        VakaAdim('Sürücülerin ehliyet, ruhsat, sigorta belgelerini kontrol et; yaralıların şikâyet beyanını al (taksirle yaralamada).'),
        VakaAdim('Alkol veya uyuşturucu etkisinde araç kullanma ayrıca suçtur.', _t('179/3')),
      ]),
      VakaBolum(vakaSavci, [
        VakaAdim('Ölüm varsa savcıya derhâl bildir; ölünün adli muayenesi savcı huzurunda hekimle yapılır.', _c('86')),
        VakaAdim('Kusur durumu için bilirkişi incelemesine esas olacak tüm ölçüleri (yol genişliği, görüş mesafesi) eksiksiz al.'),
      ]),
      VakaBolum(vakaHata, [VakaAdim('Araçları fotoğraf ve işaretleme yapılmadan çektirmek.'), VakaAdim('Alkol ölçümünü sürücü hastaneye gittiği için unutmak; hastanede örnek alınması istenmeli.')]),
    ],
  ),
  // ------------------------------------------------------------------ 11
  KollukVaka(
    id: 'silah',
    ad: 'Ruhsatsız silah taşıma ve bulundurma',
    kategori: 'Uyuşturucu ve silah',
    ozet: 'Ateşli silah, mermi veya ana parçalarını ruhsatsız satın almak, taşımak ya da bulundurmak.',
    suclar: [VakaSuc('6136 s. K. aykırılık', VakaMadde('km_silah', 'm. 13'))],
    sikayet: 'Re\'sen.',
    uzlasma: 'Uzlaştırma kapsamında değil.',
    anahtar: 'ruhsatsız tabanca kuru sıkı dönüştürülmüş silah mermi havaya ateş',
    tutanaklar: ['silah', 'ust', 'arac_arama', 'el_koyma'],
    bolumler: [
      VakaBolum(vakaIlk, [
        VakaAdim('Önce silahı emniyete al; namludaki ve şarjördeki mermi sayısını tutanağa yaz.'),
        VakaAdim('Silahlı olduğu ve tehlike yarattığı konusunda makul sebep varsa durdurulan kişi üzerinde silah araması yapılabilir.', VakaMadde(_arama, 'm. 27')),
      ]),
      VakaBolum(vakaDelil, [
        VakaAdim('Silahın marka, model, seri numarası, kalibre, mermi sayısı; ses/gaz fişeği atan silahtan dönüştürülmüş olup olmadığı.', VakaMadde('km_silah', 'm. 13')),
        VakaAdim('Evde ya da işyerinde tek silah ve mutat sayıda mermi bulundurmak daha az cezalıdır: silahın nerede bulunduğunu açıkça yaz.', VakaMadde('km_silah', 'm. 13')),
        VakaAdim('Silahı balistik incelemeye gönder (başka olaylarda kullanılmış mı).'),
      ]),
      VakaBolum(vakaTedbir, [VakaAdim('Silah ve mermiye el koy, mühürle, emanete teslim et.', _c('127'))]),
      VakaBolum(vakaHata, [VakaAdim('Silahı boşaltmadan paketlemek; seri numarasını yazmamak.')]),
    ],
  ),
  // ------------------------------------------------------------------ 12
  KollukVaka(
    id: 'uyusturucu_ticaret',
    ad: 'Uyuşturucu ticareti',
    kategori: 'Uyuşturucu ve silah',
    ozet: 'Uyuşturucu veya uyarıcı maddeyi satmak, satışa arz etmek, başkasına vermek, nakletmek, depolamak, bulundurmak.',
    suclar: [VakaSuc('İmal ve ticaret', _t('188'))],
    sikayet: 'Re\'sen.',
    uzlasma: 'Uzlaştırma kapsamında değil.',
    anahtar: 'torbacı satıcı uyuşturucu satışı okul çevresi',
    tutanaklar: ['uyusturucu', 'konut', 'arac_arama', 'el_koyma', 'dijital'],
    bolumler: [
      VakaBolum(vakaDelil, [
        VakaAdim('Maddeyi tür, adet, brüt ve net ağırlık olarak tespit et; paketleme biçimi, hassas terazi, nakit, paketleme malzemesi ticaret göstergesidir.'),
        VakaAdim('Satış çocuğa yapıldıysa ya da okul, yurt, hastane, kışla, ibadethane çevresinde 200 metreden yakın yerde işlendiyse ceza artar: mesafeyi ölç ve yaz.', _t('188/4')),
        VakaAdim('Üç veya daha fazla kişiyle ya da örgüt faaliyeti çerçevesinde işlenmesi ceza artırır: kişiler arası bağlantıyı belgele.', _t('188/5')),
      ]),
      VakaBolum(vakaTedbir, [
        VakaAdim('Teknik araçlarla izleme bu suçta mümkündür; hâkim, gecikmesinde sakınca varsa savcı kararıyla.', _c('140')),
        VakaAdim('İletişim tespiti ve dinleme ancak hâkim (gecikmesinde sakınca varsa savcı) kararıyla.', _c('135')),
        VakaAdim('Konut araması hâkim kararı ya da gecikmesinde sakınca varsa savcının yazılı emriyle; gece araması kısıtlıdır.', _c('118')),
      ]),
      VakaBolum(vakaSavci, [VakaAdim('Müdafiin dosya inceleme yetkisi bu suçta hâkim kararıyla kısıtlanabilir.', _c('153'))]),
      VakaBolum(vakaHata, [VakaAdim('Kullanıcı ile satıcıyı aynı tutanakta ayrımsız yazmak.')]),
    ],
  ),
  // ------------------------------------------------------------------ 13
  KollukVaka(
    id: 'yagma',
    ad: 'Yağma (gasp)',
    kategori: 'Malvarlığına karşı',
    ozet: 'Cebir veya tehditle bir malı teslime ya da alınmasına karşı koymamaya mecbur kılmak.',
    suclar: [VakaSuc('Yağma', _t('148')), VakaSuc('Nitelikli yağma', _t('149'))],
    sikayet: 'Re\'sen.',
    uzlasma: 'Uzlaştırma kapsamında değil.',
    anahtar: 'gasp bıçakla soygun market soygunu zorla telefon alma',
    tutanaklar: ['olay_yeri', 'kamera', 'teshis', 'el_koyma', 'saglik'],
    bolumler: [
      VakaBolum(vakaIlk, [VakaAdim('Şüphelilerin eşkâlini, kaçış yönünü ve aracını hemen telsizle anons et.'), VakaAdim('Mağdurun yaralanma durumunu kontrol et.')]),
      VakaBolum(vakaDelil, [
        VakaAdim('Silahla, yüzü gizlenerek, birden fazla kişiyle, konutta veya işyerinde ya da gece işlenmesi nitelikli hâldir; bunları ayrı ayrı tespit et.', _t('149')),
        VakaAdim('Mağdurun ilaçla ya da başka yolla kendini bilmeyecek hâle getirilmesi de cebir sayılır: sağlık raporunda bu da sorulsun.', _t('148/3')),
        VakaAdim('Alacağını tahsil amacıyla cebir ise yağma değil tehdit veya yaralama olarak değerlendirilir: borç ilişkisini sorgula.', _t('150')),
      ]),
      VakaBolum(vakaTedbir, [VakaAdim('Teknik araçlarla izleme bu suçta mümkündür.', _c('140'))]),
      VakaBolum(vakaHata, [VakaAdim('Mağdurdan eşkâli olayın hemen ardından almamak.')]),
    ],
  ),
  // ------------------------------------------------------------------ 14
  KollukVaka(
    id: 'cinsel_saldiri',
    ad: 'Cinsel saldırı ve cinsel taciz',
    kategori: 'Cinsel suçlar',
    ozet: 'Cinsel davranışlarla bir kimsenin vücut dokunulmazlığını ihlal etmek; cinsel amaçlı taciz.',
    suclar: [VakaSuc('Cinsel saldırı', _t('102')), VakaSuc('Cinsel taciz', _t('105'))],
    sikayet: 'Basit cinsel saldırı (102/1) ve taciz şikâyete bağlı; organ veya cisim sokma (102/2) re\'sen (eşe karşı ise şikâyete bağlı).',
    uzlasma: 'Cinsel dokunulmazlığa karşı suçlarda uzlaştırma yapılamaz.',
    anahtar: 'tecavüz taciz sarkıntılık teşhircilik',
    tutanaklar: ['ifade', 'saglik', 'el_koyma', 'olay_yeri'],
    bolumler: [
      VakaBolum(vakaIlk, [
        VakaAdim('Mağduru güvenli ve sakin bir yere al; mümkünse aynı cinsiyetteki görevli ilgilensin.'),
        VakaAdim('Biyolojik delil kaybolmasın: muayeneden önce yıkanmaması, giysilerini değiştirmemesi ya da değiştirdiyse giysileri ayrı kâğıt torbaya koyması rica edilir.'),
      ]),
      VakaBolum(vakaDelil, [
        VakaAdim('Mağdurun beden muayenesi ve örnek alınması rızasıyla yapılabilir; rıza yoksa hâkim (gecikmesinde sakınca varsa savcı) kararı gerekir.', _c('76')),
        VakaAdim('Cinsel organ veya anüs bölgesindeki muayene iç beden muayenesidir ve ancak hekim ya da sağlık mesleği mensubunca yapılır.', _c('75/4')),
        VakaAdim('Olay yerindeki çarşaf, giysi, prezervatif, mendil gibi eşyaları kâğıt torbalarla ayrı ayrı topla.'),
      ]),
      VakaBolum(vakaKisi, [
        VakaAdim('Organ veya cisim sokma suretiyle cinsel saldırıda mağdurun beyanı, rızasıyla kayda alınarak uzmanlar aracılığıyla alınır; tekrar tekrar ifade alma.', _c('236/6')),
        VakaAdim('Mağdur vekili yoksa barodan avukat isteyebilir; bu hakkı bildir.', _c('234')),
      ]),
      VakaBolum(vakaSavci, [VakaAdim('Olayı derhâl savcıya bildir; mağdurun ifadesi savcının talimatıyla alınsın.')]),
      VakaBolum(vakaHata, [VakaAdim('Mağduru şüpheliyle aynı ortamda bekletmek ya da yüzleştirmek.'), VakaAdim('Mağdura suçlayıcı veya yargılayıcı sorular sormak.')]),
    ],
  ),
  // ------------------------------------------------------------------ 15
  KollukVaka(
    id: 'cocuk_istismari',
    ad: 'Çocuğun cinsel istismarı',
    kategori: 'Aile ve çocuk',
    ozet: 'On beş yaşını tamamlamamış çocuğa karşı her türlü cinsel davranış; diğer çocuklara cebir, tehdit, hileyle cinsel davranış.',
    suclar: [VakaSuc('Çocukların cinsel istismarı', _t('103')), VakaSuc('Reşit olmayanla cinsel ilişki', _t('104'))],
    sikayet: 'Re\'sen (faili çocuk olan sarkıntılık şikâyete bağlı). Reşit olmayanla ilişki (104/1) şikâyete bağlı.',
    uzlasma: 'Uzlaştırma yapılamaz.',
    anahtar: 'çocuk istismarı cinsel istismar küçük',
    tutanaklar: ['cocuk', 'saglik', 'el_koyma', 'dijital'],
    bolumler: [
      VakaBolum(vakaIlk, [VakaAdim('Çocuğu güvene al; şüpheli aile içinden olabilir, çocuğu onunla bırakma.'), VakaAdim('Çocuğa ayrıntılı soru sorma; yalnız güvenliği için gereken bilgiyi al.')]),
      VakaBolum(vakaKisi, [
        VakaAdim('Organ veya cisim sokma suretiyle istismar mağduru çocuğun beyanı, savcı nezaretinde, bu iş için hizmet veren merkezlerde uzmanlarca ve kayda alınarak alınır.', _c('236/5')),
        VakaAdim('Psikolojisi bozulmuş çocuk bir defa dinlenir; dinlenirken uzman bulundurulur.', _c('236/2')),
        VakaAdim('Mağdur çocuğa istemi aranmaksızın vekil görevlendirilir.', _c('234/2')),
      ]),
      VakaBolum(vakaDelil, [VakaAdim('Telefon, bilgisayar, mesajlaşma kayıtları: hâkim (gecikmesinde sakınca varsa savcı) kararıyla incelenir.', _c('134'))]),
      VakaBolum(vakaSavci, [VakaAdim('Olayı derhâl savcıya bildir; soruşturmanın her adımı savcının talimatıyla.')]),
      VakaBolum(vakaHata, [VakaAdim('Çocuğun ifadesini karakolda, defalarca ve uzmansız almak.')]),
    ],
  ),
  // ------------------------------------------------------------------ 16
  KollukVaka(
    id: 'israrli_takip',
    ad: 'Israrlı takip',
    kategori: 'Kişilere karşı',
    ozet: 'Israrla fiziken takip etmek ya da iletişim araçlarıyla temas kurmaya çalışarak ciddi huzursuzluk veya güvenlik endişesi yaratmak.',
    suclar: [VakaSuc('Israrlı takip', _t('123/A'))],
    sikayet: 'Şikâyete bağlı.',
    uzlasma: 'Uzlaştırma yapılamaz.',
    anahtar: 'peşinden gelme sürekli mesaj atma takip eski sevgili',
    tutanaklar: ['sikayet', 'dijital', 'tedbir_teblig'],
    bolumler: [
      VakaBolum(vakaDelil, [
        VakaAdim('Takibin "ısrarlı" olduğunu gösteren tarihli liste: kaç kez, hangi gün, nerede, hangi hesaptan.'),
        VakaAdim('Mağdurun okulunu, işini, evini değiştirmesine yol açması ya da hakkında uzaklaştırma kararı olan kişi tarafından işlenmesi cezayı artırır.', _t('123/A')),
      ]),
      VakaBolum(vakaKisi, [VakaAdim('Mağdur vekili yoksa barodan avukat isteyebilir.', _c('234'))]),
      VakaBolum(vakaTedbir, [VakaAdim('Eski eş veya aile bireyi ise 6284 tedbirlerini birlikte değerlendir.', VakaMadde('km_6284', 'm. 5'))]),
      VakaBolum(vakaHata, [VakaAdim('Tek seferlik mesajla ısrarlı takip var saymak; ya da tersine çok sayıda temas olduğu hâlde "sadece mesaj" deyip geçmek.')]),
    ],
  ),
  // ------------------------------------------------------------------ 17
  KollukVaka(
    id: 'bilisim',
    ad: 'Bilişim suçları ve banka kartı',
    kategori: 'Bilişim ve belge',
    ozet: 'Bilişim sistemine hukuka aykırı girme, sistemi bozma, veri değiştirme; başkasının banka veya kredi kartını kullanma.',
    suclar: [VakaSuc('Bilişim sistemine girme', _t('243')), VakaSuc('Sistemi engelleme, bozma', _t('244')), VakaSuc('Banka veya kredi kartını kötüye kullanma', _t('245'))],
    sikayet: 'Re\'sen.',
    uzlasma: 'Uzlaştırma kapsamında değil.',
    anahtar: 'hesap çalma hack sosyal medya hesabı ele geçirme kart kopyalama',
    tutanaklar: ['dijital', 'sikayet', 'el_koyma'],
    bolumler: [
      VakaBolum(vakaDelil, [
        VakaAdim('Mağdurun hesabındaki giriş kayıtları, IP ve cihaz bildirimleri, şifre değişikliği e-postaları: ekran görüntüsüyle ve tutanakla tespit et.'),
        VakaAdim('Kartla işlem: tarih, saat, işyeri, tutar; işyeri ve ATM kamera kayıtlarını hemen talep et.'),
      ]),
      VakaBolum(vakaTedbir, [
        VakaAdim('Şüphelinin bilgisayar ve telefonunda arama, kopyalama: hâkim, gecikmesinde sakınca varsa savcı kararı (24 saatte hâkim onayı).', _c('134')),
        VakaAdim('El koyarken sistemdeki tüm verinin yedeği alınır, bir kopyası şüpheliye verilir.', _c('134/3')),
      ]),
      VakaBolum(vakaSavci, [VakaAdim('Eş, üstsoy, altsoy ya da aynı evde yaşayan kardeşin kartını kullanmada cezaya hükmolunmaz: akrabalık ilişkisini tespit et.', _t('245/4'))]),
      VakaBolum(vakaHata, [VakaAdim('Cihazı kapatıp açmak ya da üzerinde gezinmek (veri değişir); uzman birime teslim et.')]),
    ],
  ),
  // ------------------------------------------------------------------ 18
  KollukVaka(
    id: 'direnme',
    ad: 'Görevi yaptırmamak için direnme',
    kategori: 'Kamu düzeni ve özel kanunlar',
    ozet: 'Kamu görevlisine görevini yapmasını engellemek amacıyla cebir veya tehdit kullanmak.',
    suclar: [VakaSuc('Görevi yaptırmamak için direnme', _t('265'))],
    sikayet: 'Re\'sen.',
    uzlasma: 'Uzlaştırma kapsamında değil.',
    anahtar: 'polise direnme kelepçe takarken saldırı görevliye mukavemet',
    tutanaklar: ['olay', 'saglik', 'kamera', 'gorev_kazasi'],
    bolumler: [
      VakaBolum(vakaDelil, [
        VakaAdim('Hangi görev yapılırken (yakalama, kimlik sorma, trafik kontrolü) ve hangi cebir veya tehditle engellendiğini ayrıntılı yaz.'),
        VakaAdim('Birden fazla kişiyle, yüz gizlenerek ya da silahla işlenmesi cezayı artırır.', _t('265/3')),
        VakaAdim('Yaka kamerası, ekip aracı ve çevre kameralarını hemen dosyaya al.'),
      ]),
      VakaBolum(vakaKisi, [VakaAdim('Görevli yaralandıysa kendi darp raporunu al; şüphelinin de muayene raporunu al.')]),
      VakaBolum(vakaHata, [VakaAdim('Görevlinin kullandığı zorun orantılı olduğunu gösteren tespiti yapmamak.')]),
    ],
  ),
  // ------------------------------------------------------------------ 19
  KollukVaka(
    id: 'hurriyetten_yoksun',
    ad: 'Kişiyi hürriyetinden yoksun kılma',
    kategori: 'Kişilere karşı',
    ozet: 'Bir kimseyi hukuka aykırı olarak bir yere gitmek veya bir yerde kalmak hürriyetinden yoksun bırakmak.',
    suclar: [VakaSuc('Kişiyi hürriyetinden yoksun kılma', _t('109'))],
    sikayet: 'Re\'sen.',
    uzlasma: 'Uzlaştırma kapsamında değil.',
    anahtar: 'alıkoyma kaçırma zorla araca bindirme rehin',
    tutanaklar: ['olay', 'saglik', 'kamera', 'kayip_sahis'],
    bolumler: [
      VakaBolum(vakaIlk, [VakaAdim('Mağdur hâlâ alıkonuluyorsa yer tespiti önceliklidir; mobil telefonun yeri hâkim (gecikmesinde sakınca varsa savcı) kararıyla tespit edilebilir.', _c('135/5'))]),
      VakaBolum(vakaDelil, [VakaAdim('Silahla, birden fazla kişiyle, eşe veya çocuğa karşı ya da cinsel amaçla işlenmesi cezayı artırır: amacı ve araçları tespit et.', _t('109/3'))]),
      VakaBolum(vakaHata, [VakaAdim('Aile içi alıkoymayı "aile meselesi" diye işlemsiz bırakmak.')]),
    ],
  ),
  // ------------------------------------------------------------------ 20
  KollukVaka(
    id: 'supheli_olum',
    ad: 'Kasten öldürme ve şüpheli ölüm',
    kategori: 'Kişilere karşı',
    ozet: 'Bir insanın kasten öldürülmesi; doğal olmadığından şüphe edilen ya da kimliği belirlenemeyen ölüm.',
    suclar: [VakaSuc('Kasten öldürme', _t('81')), VakaSuc('Nitelikli hâller', _t('82'))],
    sikayet: 'Re\'sen.',
    uzlasma: 'Uzlaştırma kapsamında değil.',
    anahtar: 'cinayet ceset ölü bulundu intihar şüpheli ölüm',
    tutanaklar: ['olu', 'olay_yeri', 'kamera', 'delil_gonder', 'teshis'],
    bolumler: [
      VakaBolum(vakaIlk, [
        VakaAdim('Ölümün doğal nedenlerden olmadığı kuşkusu ya da ölünün kimliğinin belirlenememesi hâlinde durum derhâl savcılığa bildirilir.', VakaMadde(_adli, 'm. 6')),
        VakaAdim('Yaşam belirtisi varsa önce sağlık ekibi; sağlık ekibinin girdiği yolu ve dokunduğu yerleri not et.'),
        VakaAdim('Olay yerini geniş tut (iç ve dış çember); savcı ve olay yeri inceleme ekibi gelene kadar kimse girmesin.'),
      ]),
      VakaBolum(vakaDelil, [
        VakaAdim('Ölünün adli muayenesi savcı huzurunda hekimle yapılır; ölü muayenesinden önce kimliği belirlenir.', _c('86')),
        VakaAdim('Otopsi savcı huzurunda yapılır ve görüntüleri kayda alınır.', _c('87')),
        VakaAdim('Cesedin pozisyonu, giysileri, yanındaki eşya, kapı-pencere durumu, ışıklar, ısıtıcı, telefon: hiçbirine dokunmadan fotoğrafla.'),
      ]),
      VakaBolum(vakaTedbir, [VakaAdim('Teknik araçlarla izleme bu suçta mümkündür.', _c('140')), VakaAdim('Müdafiin dosya inceleme yetkisi bu suçta hâkim kararıyla kısıtlanabilir.', _c('153'))]),
      VakaBolum(vakaHata, [VakaAdim('İntihar görünümündeki olayı baştan intihar kabul edip olay yerini korumamak.'), VakaAdim('Ölünün telefonunu açıp kullanmak.')]),
    ],
  ),
  // ------------------------------------------------------------------ 21
  KollukVaka(
    id: 'gocmen_kacakciligi',
    ad: 'Göçmen kaçakçılığı',
    kategori: 'Kamu düzeni ve özel kanunlar',
    ozet: 'Maddi menfaat için yasal olmayan yollardan yabancıyı ülkeye sokmak, ülkede kalmasına ya da yurt dışına çıkmasına imkân sağlamak.',
    suclar: [VakaSuc('Göçmen kaçakçılığı', _t('79'))],
    sikayet: 'Re\'sen. Teşebbüste kalsa bile tamamlanmış gibi cezalandırılır.',
    uzlasma: 'Uzlaştırma kapsamında değil.',
    anahtar: 'kaçak göçmen düzensiz göç organizatör',
    tutanaklar: ['duzensiz_gocmen', 'arac_arama', 'el_koyma', 'tercuman'],
    bolumler: [
      VakaBolum(vakaIlk, [VakaAdim('Göçmenlerin sağlık durumunu kontrol et; sıkışık araç, kasa ya da teknede hayati tehlike sık görülür.')]),
      VakaBolum(vakaDelil, [
        VakaAdim('Göçmenlere kime ne kadar ödediklerini, nereden nereye götürüleceklerini tercüman aracılığıyla sor.'),
        VakaAdim('Hayati tehlike oluşturma ya da onur kırıcı muamele cezayı artırır: koşulları fotoğrafla.', _t('79/2')),
      ]),
      VakaBolum(vakaTedbir, [VakaAdim('Kullanılan araca el koy; teknik izleme ve hesaplara el koyma bu suçta mümkündür.', _c('128'))]),
      VakaBolum(vakaHata, [VakaAdim('Göçmeni şüpheli, organizatörü tanık gibi kaydetmek.')]),
    ],
  ),
  // ------------------------------------------------------------------ 22
  KollukVaka(
    id: 'sahtecilik',
    ad: 'Belgede sahtecilik',
    kategori: 'Bilişim ve belge',
    ozet: 'Resmî ya da özel belgeyi sahte düzenlemek, gerçek belgeyi aldatacak şekilde değiştirmek veya sahte belgeyi kullanmak.',
    suclar: [VakaSuc('Resmî belgede sahtecilik', _t('204')), VakaSuc('Özel belgede sahtecilik', _t('207')), VakaSuc('Resmî belgenin düzenlenmesinde yalan beyan', _t('206'))],
    sikayet: 'Re\'sen.',
    uzlasma: 'Uzlaştırma kapsamında değil.',
    anahtar: 'sahte ehliyet sahte kimlik sahte diploma sahte rapor',
    tutanaklar: ['belge_alma', 'el_koyma', 'kimlik'],
    bolumler: [
      VakaBolum(vakaIlk, [
        VakaAdim('Belgeyi ibraz edenin kimliğini başka bir kaynaktan (kimlik sorgusu, parmak izi, fotoğraf karşılaştırması) doğrula.'),
        VakaAdim('Belgenin nereden, kimden ve ne karşılığında alındığını ilk anlatımda not et; aracı kişi suç ortağı olabilir.'),
      ]),
      VakaBolum(vakaDelil, [
        VakaAdim('Belgenin aslına el koy; üzerinde yazı, katlama ya da zımba yapma, şeffaf poşete koy.'),
        VakaAdim('Belgeyi düzenleyen kurumdan "böyle bir kayıt var mı" yazısı iste; kriminal inceleme için gönder.'),
        VakaAdim('Üzerinde ya da araçta başka sahte belge, boş form, mühür, baskı malzemesi varsa savcı talimatıyla arama ve el koyma yap.', _c('119')),
      ]),
      VakaBolum(vakaKisi, [
        VakaAdim('Belgeyi kullanan ile düzenleyen ayrı kişiler olabilir; ikisinin rolünü ifadede ayrı ayrı sor.'),
        VakaAdim('Belgeyi kullanarak elde edilen menfaat (kredi, iş, ehliyet) varsa dolandırıcılık yönünden de değerlendir.', _t('212')),
      ]),
      VakaBolum(vakaSavci, [VakaAdim('Belgenin türünü (resmî mi özel mi) ve aldatma yeteneği olup olmadığını savcıya aktar; aldatıcı olmayan bariz sahtelik suç oluşturmayabilir.')]),
      VakaBolum(vakaHata, [VakaAdim('Belgenin fotokopisini alıp aslını iade etmek.')]),
    ],
  ),
  // ------------------------------------------------------------------ 23
  KollukVaka(
    id: 'yasa_disi_bahis',
    ad: 'Yasa dışı bahis',
    kategori: 'Kamu düzeni ve özel kanunlar',
    ozet: 'Yetkisiz spor bahsi ve şans oyunu oynatmak, yer veya imkân sağlamak, yurt dışı bahsine aracılık etmek.',
    suclar: [VakaSuc('7258 s. K. aykırılık', VakaMadde('km_bahis_kumar', 'm. 5'))],
    sikayet: 'Re\'sen.',
    uzlasma: 'Uzlaştırma kapsamında değil.',
    anahtar: 'kaçak bahis illegal bahis site bahis bürosu',
    tutanaklar: ['isyeri', 'dijital', 'el_koyma'],
    bolumler: [
      VakaBolum(vakaDelil, [
        VakaAdim('Ekranda açık siteler, kuponlar, kasa defterleri, para trafiği: el koymadan önce görüntü al.'),
        VakaAdim('Siteye para aktaran hesaplar ve aracılar: banka hareketleri için savcılık talimatı iste.'),
      ]),
      VakaBolum(vakaTedbir, [VakaAdim('Bilgisayar ve telefonlarda arama, kopyalama hâkim (gecikmesinde sakınca varsa savcı) kararıyla.', _c('134'))]),
      VakaBolum(vakaHata, [VakaAdim('İşyerini mühürlemeden cihazları bırakmak.')]),
    ],
  ),
];

KollukVaka? kollukVaka(String id) {
  for (final v in kollukVakalari) {
    if (v.id == id) return v;
  }
  return null;
}
