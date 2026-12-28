/// Netice Kolluk tutanak taslakları: kolluk personelinin sahada ve masada en
/// sık yazdığı tutanaklar, kategori kategori.
///
/// Her şablon alanlardan (kullanıcı doldurur), sabit metin paragraflarından ve
/// imza satırlarından oluşur. Taslaklar örnek niteliğindedir; birimdeki güncel
/// resmî şablon ve mevzuat esastır. Bilgiler yalnız cihazda kalır.
library;

import '../l10n/l10n.dart';
import 'kolluk_resmi_formlar.dart';
import 'lesson.dart';
import 'tutanak_belge.dart';

class KollukTutanakSablon {
  final String id;
  final String kategori;
  final String ad;
  final String dayanak;
  final List<String> alanlar;

  /// Çok satırlı alanlar.
  final Set<String> uzun;
  final List<String> govde;

  /// İmza satırları. Bir alanın adıyla aynıysa o alandaki değer yazılır.
  final List<String> imza;
  final String? kapanis;

  /// Resmî form ise mevzuattaki ek numarası (EK-A, Ek-7…); matbu düzen buna göre çizilir.
  final String? ek;

  /// "T.C."nin altındaki sabit üst başlık (ör. İÇİŞLERİ BAKANLIĞI). Boşsa
  /// görevlinin kurum ve birim bilgisi yazılır.
  final List<String> ust;

  /// Başlığın altındaki ikinci satır (ör. ŞÜPHELİ VE SANIK HAKLARI FORMU).
  final String? altBaslik;

  /// Alanların bölümleri (resmî formdaki gibi). Boşsa tek tablo.
  final List<(String, List<String>)> bolumler;

  /// Formun altındaki açıklamalar (resmî formdaki yıldızlı notlar).
  final List<String> dipnot;

  /// Resmî formun kaynağı: yönetmelik, ek no, Resmî Gazete.
  final String? kaynak;

  /// Seri numaralı matbu evrak (çıktı, resmî seri numaralı evrakın yerine geçmez).
  final bool seriNolu;

  const KollukTutanakSablon({
    required this.id,
    required this.kategori,
    required this.ad,
    required this.dayanak,
    required this.alanlar,
    this.uzun = const {},
    this.govde = const [],
    this.imza = const [],
    this.kapanis,
    this.ek,
    this.ust = const [],
    this.altBaslik,
    this.bolumler = const [],
    this.dipnot = const [],
    this.kaynak,
    this.seriNolu = false,
  });

  bool get resmi => ek != null;

  /// Metindeki «Alan adı» yer tutucularını değerle (boşsa noktalı yerle) değiştirir.
  static String yerlestir(String p, Map<String, String> v, {String bos = '……………'}) =>
      p.replaceAllMapped(RegExp(r'«([^»]+)»'), (m) => (v[m[1]] ?? '').trim().isEmpty ? bos : v[m[1]]!.trim());

  /// Alanlar bölüm bölüm (bölüm yoksa adsız tek bölüm).
  List<(String, List<String>)> get gruplar {
    if (bolumler.isEmpty) return [('', alanlar)];
    final kalan = [for (final a in alanlar) if (!bolumler.any((b) => b.$2.contains(a))) a];
    return [...bolumler, if (kalan.isNotEmpty) ('', kalan)];
  }

  /// Alanın değerini alacağı imza satırı adı (bkz. [_imzaAlani]).
  String? imzaAlani(String rol) => _imzaAlani(rol);

  /// Varsayılan kapanış cümlesi.
  String get kapanisMetni => kapanisYaz('');

  /// Kapanış: varsa forma özgü cümle, ardından bütün tutanaklarda ortak kalıp
  /// (nerede düzenlendi, kime okundu, birlikte imza).
  String kapanisYaz(String birim) {
    final yer = birim.trim().isEmpty ? tr('…………… Şube Müdürlüğünde / Polis Merkezi Amirliğinde / Jandarma Komutanlığında') : birimde(birim.trim());
    final kime = _taraflar.contains(id)
        ? tr('tarafların yüzüne karşı')
        : _supheli.contains(id)
            ? tr('şüpheli şahsın / şahısların yüzüne karşı')
            : _yalnizGorevli.contains(id)
                ? tr('hazır bulunanların yüzüne karşı')
                : tr('ilgili şahsın / şahısların yüzüne karşı');
    final kalip = _birimde.contains(id)
        ? tr('Bu tutanak, gerekli notlar alındıktan sonra {0} tarafımızdan tanzim edilerek {1} yüksek sesle okunmuş ve okutturulmuş, doğruluğu anlaşıldıktan sonra altı birlikte imzalanmıştır.', [yer, kime])
        : tr('Bu tutanak, olay mahallinde gerekli notlar alındıktan sonra {0} tarafımızdan tanzim edilerek {1} yüksek sesle okunmuş ve okutturulmuş, doğruluğu anlaşıldıktan sonra altı birlikte imzalanmıştır.', [yer, kime]);
    return kapanis == null ? kalip : '$kapanis $kalip';
  }

  /// Şüpheliye okunan tutanaklar.
  static const _supheli = {
    'resmi_ek_a', 'resmi_ek_c', 'resmi_ek_d', 'yakalama', 'hak_bildirimi', 'yakinina_haber', 'mudafi', 'saglik', 'emanet', 'saliverme', 'teslim_olma', 'parmak_izi', //
    'ust', 'konut', 'arac_arama', 'el_koyma', 'uyusturucu', 'silah', 'kacak', 'dijital', 'yer_gosterme', 'ifade',
  };

  /// Yalnız görevlilerin imzaladığı tespitler.
  static const _yalnizGorevli = {'olay', 'olay_yeri', 'olu', 'yangin', 'toplanti', 'gorev_kazasi'};

  /// İki tarafın birbirine devrettiği belgeler.
  static const _taraflar = {'delil_gonder', 'teslim', 'nobet', 'zimmet', 'maddi_hasar', 'kaza'};

  /// Olay yerinde değil, birimde yapılan işlemler: kalıpta "olay mahallinde" geçmez.
  static const _birimde = {
    'resmi_ek_c', 'resmi_ek_d', 'yakinina_haber', 'mudafi', 'saglik', 'emanet', 'saliverme', 'teslim_olma', 'parmak_izi', 'delil_gonder', 'ifade', 'tanik', 'teshis', //
    'sikayet', 'sikayetten_vazgecme', 'tedbir_teblig', 'cocuk_teslim', 'kayip_sahis', 'teslim', 'buluntu', 'kayip_esya', 'sahibine_iade', 'tercuman', 'nobet', 'zimmet',
  };

  /// "Asayiş Büro Amirliği" → "Asayiş Büro Amirliğinde" (yalnız Türkçede).
  static String birimde(String b) {
    if (L10n.code != 'tr') return b;
    final son = RegExp(r'[aeıioöuü](?=[^aeıioöuü]*$)').firstMatch(b.toLowerCase().replaceAll('i̇', 'i'))?[0] ?? 'e';
    final kalin = 'aıou'.contains(son);
    // İyelik ekiyle biten kurum adı (Müdürlüğü, Amirliği, Komutanlığı, Merkezi…).
    if (RegExp(r'[ıiuü]$').hasMatch(b)) return '$b${kalin ? 'nda' : 'nde'}';
    final sert = RegExp(r'[fstkçşhp]$').hasMatch(b);
    return '$b${sert ? 't' : 'd'}${kalin ? 'a' : 'e'}';
  }

  /// Word ve PDF çıktısının ortak, matbu düzenli belge modeli.
  /// [kimlik]: görevli bilgileri (kurum, birim).
  TutanakBelge belge(Map<String, String> v, {Map<String, String> kimlik = const {}, List<String> ekDipnot = const []}) {
    final kurum = (kimlik['kurum'] ?? '').trim(), birim = (kimlik['birim'] ?? '').trim();
    return TutanakBelge(
      ust: ['T.C.', if (ust.isNotEmpty) ...ust else ...[if (kurum.isNotEmpty) buyuk(kurum), if (birim.isNotEmpty) buyuk(birim)]],
      ek: ek,
      baslik: buyuk(ad.replaceAll(RegExp(r'\s*\((?:EK|Ek)[^)]*\)\s*$'), '').split(' – ').first),
      altBaslik: altBaslik,
      dayanak: dayanak,
      bolumler: [
        for (final (b, al) in gruplar)
          TBolum(b, [for (final a in al) TSatir(a, (v[a] ?? '').trim(), uzun: uzun.contains(a))]),
      ],
      govde: [for (final p in govde) yerlestir(p, v)],
      kapanis: yerlestir(kapanisYaz(birim), v),
      imza: [for (final r in imza) ..._imzacilar(r, _imzaAlani(r) == null ? '' : (v[_imzaAlani(r)!] ?? '').trim())],
      dipnot: [...dipnot, ...ekDipnot],
      kaynak: kaynak,
      not: ust.isNotEmpty && birim.isNotEmpty ? '${tr('Düzenleyen birim')}: $birim' : null,
    );
  }

  /// İmza kutuları: "Ali KAYA (Sicil 1), Can ER (Sicil 2)" her görevliye ayrı
  /// kutu açar; kişinin imzasında yalnız adı yazılır, kimlik bilgisi tablodadır.
  static List<(String, String)> _imzacilar(String rol, String deger) {
    final kisiler = deger.split(RegExp(r'(?<=\)),\s+'));
    if (kisiler.length > 1 && kisiler.every((k) => k.contains('('))) return [for (final k in kisiler) (rol == tr('Görevliler') ? tr('Görevli') : rol, k)];
    return [(rol, deger.split(RegExp(r',\s*T\.C\.')).first)];
  }

  /// Türkçe büyük harf (i → İ, ı → I).
  static String buyuk(String s) => s.replaceAll('i', 'İ').replaceAll('ı', 'I').toUpperCase();

  /// İmza satırının değerini alacağı alan: aynı adlı alan, adı bu rolle
  /// başlayan alan (Görevliler → "Görevliler (ad soyad, sicil)") ya da kişi rolleri
  /// için "Kişi" alanı.
  String? _imzaAlani(String rol) {
    if (alanlar.contains(rol)) return rol;
    for (final f in alanlar) {
      if (f.startsWith('$rol ')) return f;
    }
    final kisiRolleri = {tr('Şüpheli'), tr('Yakalanan'), tr('Aranan'), tr('Kaydı alınan'), tr('Teslim olan'), tr('Salıverilen'), tr('Eşya sahibi'), tr('Eşya sahibi / zilyet'), tr('İlgili kişi'), tr('Cihaz sahibi')};
    if (kisiRolleri.contains(rol)) {
      for (final f in alanlar) {
        if (f.startsWith(tr('Kişi'))) return f;
      }
    }
    return null;
  }

  /// [birim]: düzenleyen birim (görevli bilgilerinden), başlığın altına yazılır.
  String metin(Map<String, String> v, {String birim = ''}) {
    String a(String k) => (v[k] ?? '').trim().isEmpty ? '……………' : v[k]!.trim();
    return [
      buyuk(ad),
      if (birim.trim().isNotEmpty) '${tr('Düzenleyen birim')}: ${birim.trim()}',
      '',
      if (altBaslik != null) buyuk(altBaslik!),
      for (final (b, al) in gruplar) ...[
        if (b.isNotEmpty) ...['', buyuk(b)],
        for (final k in al) '$k: ${a(k)}',
      ],
      if (govde.isNotEmpty) '',
      for (final p in govde) ...[yerlestir(p, v), ''],
      if (govde.isEmpty) '',
      yerlestir(kapanisYaz(birim), v),
      '',
      for (final r in imza) '$r: ${_imzaAlani(r) == null ? '……………' : a(_imzaAlani(r)!)}    ${tr('İmza')}: ……………',
      if (dipnot.isNotEmpty) '──────────',
      ...dipnot,
    ].join('\n');
  }

  /// PDF çıktısı: alanlar kalın etiketli, metin paragraf paragraf, sonda
  /// imza tablosu (Görevi · Ad soyad · İmza). Boş alanlar doldurulacak çizgi.
  List<LessonBlock> pdfBloklari(Map<String, String> v, {String birim = ''}) {
    String a(String k) => (v[k] ?? '').trim().isEmpty ? '……………………………' : v[k]!.trim();
    return [
      if (birim.trim().isNotEmpty) LPara('**${tr('Düzenleyen birim')}:** ${birim.trim()}'),
      LBox(BoxKind.dayanak, '', [LPara(dayanak)], const []),
      for (final k in alanlar) LPara('**$k:** ${a(k)}'),
      for (final p in govde) LPara(yerlestir(p, v)),
      LPara(yerlestir(kapanisYaz(birim), v)),
      if (imza.isNotEmpty)
        LTable([tr('Görevi'), tr('Ad soyad'), tr('İmza')], [
          for (final r in imza) [r, _imzaAlani(r) == null ? '' : (v[_imzaAlani(r)!] ?? '').trim(), '\n\n'],
        ]),
    ];
  }
}

/// Kategoriler (ekrandaki sıra).
/// Görevli bilgilerinden tek satır: "Komiser Yardımcısı Ali Kaya (sicil 12345)".
String kollukGorevliSatiri(Map<String, String> k) {
  final ad = [k['rutbe'] ?? '', k['ad'] ?? ''].where((x) => x.trim().isNotEmpty).join(' ');
  final sicil = (k['sicil'] ?? '').trim();
  if (ad.isEmpty) return '';
  return sicil.isEmpty ? ad : '$ad (${tr('sicil')} $sicil)';
}

/// Tutanak için bugünün tarihi ve saati: 16.12.2026 15:40.
String kollukTarihSaat(DateTime d) {
  String iki(int x) => x.toString().padLeft(2, '0');
  return '${iki(d.day)}.${iki(d.month)}.${d.year} ${iki(d.hour)}:${iki(d.minute)}';
}

List<String> kollukTutanakKategorileri() => [
      kollukResmiFormKategorisi(),
      tr('Yakalama ve gözaltı'),
      tr('Arama ve el koyma'),
      tr('Olay yeri ve delil'),
      tr('İfade, tanık ve teşhis'),
      tr('Trafik'),
      tr('Kamu düzeni ve önleme'),
      tr('Aile, çocuk ve koruma'),
      tr('Kayıp, buluntu ve teslim'),
      tr('Yabancılar'),
      tr('Birim içi işlemler'),
    ];

List<KollukTutanakSablon> kollukTutanaklari() {
  // Ortak alanlar.
  final t = tr('Tarih ve saat'), y = tr('Yer (adres)'), g = tr('Görevliler (ad soyad, sicil)');
  final k = tr('Kişi (ad soyad, T.C. kimlik no)'), o = tr('Olayın özeti'), e = tr('Eşya / delil (cins, adet, özellik)');
  final s = tr('Sonuç ve yapılan işlem'), sv = tr('Bilgi verilen Cumhuriyet savcısı'), hb = tr('Hazır bulunanlar / tanıklar');
  final arac = tr('Araç (plaka, marka, model, renk)'), sur = tr('Sürücü (ad soyad, T.C. kimlik no, belge no)');
  final gorevli = tr('Görevliler'), sahis = tr('İlgili kişi');
  final kat = kollukTutanakKategorileri().sublist(1);
  final gozalti = kat[0], arama = kat[1], olayYeri = kat[2], ifade = kat[3], trafik = kat[4], kamu = kat[5], aile = kat[6], kayip = kat[7], yabanci = kat[8], birim = kat[9];
  final hakBildirimi = tr('Kişiye yakalama nedeni ve kanuni hakları (susma hakkı, müdafi seçme ve yardımından yararlanma, yakınına haber verilmesini isteme, yakalamaya itiraz) derhâl bildirilmiş; şüpheli ve sanık hakları formu verilmiştir.');
  final savciyaBilgi = tr('Olay hakkında Cumhuriyet savcısına bilgi verilmiş, alınan talimat doğrultusunda işlem yapılmıştır.');
  return [
    ...kollukResmiFormlar(),
    // ----------------------------------------------------------------- Yakalama ve gözaltı
    KollukTutanakSablon(
      id: 'yakalama',
      kategori: gozalti,
      ad: tr('Yakalama ve gözaltına alma tutanağı'),
      dayanak: tr('CMK m. 90–91; Yakalama, Gözaltına Alma ve İfade Alma Yönetmeliği'),
      alanlar: [t, y, g, k, o, sv, s],
      uzun: {o, s},
      govde: [tr('Yukarıda kimliği yazılı kişi, belirtilen olay nedeniyle yakalanmıştır.'), hakBildirimi, savciyaBilgi],
      imza: [gorevli, tr('Yakalanan')],
    ),
    KollukTutanakSablon(
      id: 'hak_bildirimi',
      kategori: gozalti,
      ad: tr('Şüpheli hakları bildirim tutanağı'),
      dayanak: tr('CMK m. 90/4, 147; Yakalama, Gözaltına Alma ve İfade Alma Yönetmeliği'),
      alanlar: [t, y, g, k, tr('Yakalama nedeni'), o],
      uzun: {o},
      govde: [hakBildirimi, tr('Kişi haklarını anladığını beyan etmiş, formun bir örneği kendisine verilmiştir.')],
      imza: [gorevli, tr('Şüpheli')],
    ),
    KollukTutanakSablon(
      id: 'yakinina_haber',
      kategori: gozalti,
      ad: tr('Yakınına haber verme tutanağı'),
      dayanak: tr('CMK m. 95'),
      alanlar: [t, k, tr('Haber verilen yakın (ad soyad, yakınlık, telefon)'), tr('Haber veriliş şekli'), g],
      govde: [tr('Yakalanan / gözaltına alınan kişinin isteği üzerine durum gecikmeksizin yukarıda yazılı yakınına bildirilmiştir.')],
      imza: [gorevli, tr('Şüpheli')],
    ),
    KollukTutanakSablon(
      id: 'mudafi',
      kategori: gozalti,
      ad: tr('Müdafi talebi ve baroya bildirim tutanağı'),
      dayanak: tr('CMK m. 149–150, 154'),
      alanlar: [t, k, tr('Müdafi talebi (var / yok)'), tr('Baroya bildirim saati ve şekli'), tr('Gelen müdafi (ad soyad, baro sicil)'), g],
      govde: [tr('Şüpheliye müdafi seçme hakkı hatırlatılmış; talebi doğrultusunda baroya bildirimde bulunulmuştur. Müdafi ile görüşmesi engellenmemiştir.')],
      imza: [gorevli, tr('Şüpheli'), tr('Müdafi')],
    ),
    KollukTutanakSablon(
      id: 'saglik',
      kategori: gozalti,
      ad: tr('Sağlık kontrolüne sevk tutanağı'),
      dayanak: tr('Yakalama, Gözaltına Alma ve İfade Alma Yönetmeliği (sağlık kontrolü)'),
      alanlar: [t, k, tr('Sevk edilen sağlık kuruluşu'), tr('Sevk nedeni (gözaltına alınırken / bırakılırken / nakil)'), tr('Rapor tarihi ve sayısı'), g, o],
      uzun: {o},
      govde: [tr('Kişi, sağlık durumunun tespiti amacıyla yukarıda yazılı sağlık kuruluşuna götürülmüş, alınan rapor dosyasına eklenmiştir.')],
      imza: [gorevli],
    ),
    KollukTutanakSablon(
      id: 'emanet',
      kategori: gozalti,
      ad: tr('Gözaltındaki kişinin eşyalarını emanete alma tutanağı'),
      dayanak: tr('Yakalama, Gözaltına Alma ve İfade Alma Yönetmeliği'),
      alanlar: [t, k, e, g, s],
      uzun: {e, s},
      govde: [tr('Gözaltına alınan kişinin üzerinden çıkan ve aşağıda yazılı eşyalar emanete alınmış, salıverilmesinde kendisine teslim edilecektir.')],
      imza: [gorevli, tr('Eşya sahibi')],
    ),
    KollukTutanakSablon(
      id: 'saliverme',
      kategori: gozalti,
      ad: tr('Gözaltından salıverme ve eşya iade tutanağı'),
      dayanak: tr('CMK m. 91; Yakalama, Gözaltına Alma ve İfade Alma Yönetmeliği'),
      alanlar: [t, k, tr('Salıverme talimatı (savcı, saat)'), tr('İade edilen eşya'), g, o],
      uzun: {tr('İade edilen eşya'), o},
      govde: [tr('Cumhuriyet savcısının talimatıyla kişi serbest bırakılmış, emanetteki eşyaları eksiksiz olarak kendisine iade edilmiştir.')],
      imza: [gorevli, tr('Salıverilen')],
    ),
    KollukTutanakSablon(
      id: 'teslim_olma',
      kategori: gozalti,
      ad: tr('Kendiliğinden teslim olma tutanağı'),
      dayanak: tr('CMK m. 90; etkin pişmanlık hükümleri saklıdır'),
      alanlar: [t, y, k, tr('Teslim olma nedeni / beyanı'), g, sv],
      uzun: {tr('Teslim olma nedeni / beyanı')},
      govde: [tr('Yukarıda kimliği yazılı kişi birimimize gelerek kendiliğinden teslim olmuştur. Kanuni hakları bildirilmiştir.'), savciyaBilgi],
      imza: [gorevli, tr('Teslim olan')],
    ),
    KollukTutanakSablon(
      id: 'parmak_izi',
      kategori: gozalti,
      ad: tr('Parmak izi ve fotoğraf alma tutanağı'),
      dayanak: tr('PVSK m. 5; CMK m. 81'),
      alanlar: [t, y, k, tr('Alınan kayıt (parmak izi, avuç izi, fotoğraf)'), g, o],
      uzun: {o},
      govde: [tr('Kişinin kimlik tespiti ve kayıt işlemleri için yukarıda yazılı kayıtları alınmıştır.')],
      imza: [gorevli, tr('Kaydı alınan')],
    ),
    // ----------------------------------------------------------------- Arama ve el koyma
    KollukTutanakSablon(
      id: 'ust',
      kategori: arama,
      ad: tr('Üst ve eşya araması tutanağı'),
      dayanak: tr('CMK m. 116–119; Adlî ve Önleme Aramaları Yönetmeliği'),
      alanlar: [t, y, g, k, tr('Arama dayanağı (karar / yazılı emir / gecikmesinde sakınca)'), e, s],
      uzun: {e, s},
      govde: [tr('Yukarıda kimliği yazılı kişinin üstü ve eşyası, belirtilen dayanakla aranmıştır. Kadınların üst araması kadın görevlice yapılmıştır.'), tr('İstenmesi hâlinde tutanağın bir örneği ilgiliye verilmiştir.')],
      imza: [gorevli, tr('Aranan')],
    ),
    KollukTutanakSablon(
      id: 'konut',
      kategori: arama,
      ad: tr('Konut / işyeri arama tutanağı'),
      dayanak: tr('CMK m. 116–121; Adlî ve Önleme Aramaları Yönetmeliği'),
      alanlar: [t, y, g, tr('Arama kararı (mahkeme / savcı, tarih, sayı)'), tr('Hazır bulunan (konut sahibi / ihtiyar heyeti / komşu)'), e, s],
      uzun: {e, s},
      govde: [
        tr('Yukarıda yazılı karar gereğince adreste arama yapılmıştır. Cumhuriyet savcısı bulunmadığından arama, ihtiyar heyetinden veya komşulardan iki kişinin hazır bulunmasıyla yapılmıştır.'),
        tr('Aramada bulunan ve el konulan eşya aşağıda yazılıdır; bir listesi ilgiliye verilmiştir.'),
      ],
      imza: [gorevli, tr('Konut / işyeri sahibi'), tr('Hazır bulunan')],
    ),
    KollukTutanakSablon(
      id: 'arac_arama',
      kategori: arama,
      ad: tr('Araç arama tutanağı'),
      dayanak: tr('CMK m. 116–119; PVSK m. 9; Adlî ve Önleme Aramaları Yönetmeliği'),
      alanlar: [t, y, g, arac, sur, tr('Arama dayanağı'), e, s],
      uzun: {e, s},
      govde: [tr('Yukarıda bilgileri yazılı araç, belirtilen dayanakla sürücünün huzurunda aranmıştır.')],
      imza: [gorevli, tr('Sürücü')],
    ),
    KollukTutanakSablon(
      id: 'el_koyma',
      kategori: arama,
      ad: tr('El koyma tutanağı'),
      dayanak: tr('CMK m. 123, 127'),
      alanlar: [t, y, g, k, tr('El koyma dayanağı (karar / gecikmesinde sakınca)'), e, sv],
      uzun: {e},
      govde: [
        tr('Delil olarak yararlı görülen ve aşağıda yazılı eşyaya el konulmuş, muhafaza altına alınmıştır.'),
        tr('Gecikmesinde sakınca bulunan hâlde yapılan el koyma, 24 saat içinde görevli hâkimin onayına sunulmak üzere Cumhuriyet savcısına bildirilmiştir.'),
      ],
      imza: [gorevli, tr('Eşya sahibi / zilyet')],
    ),
    KollukTutanakSablon(
      id: 'onleme',
      kategori: arama,
      ad: tr('Önleme araması tutanağı'),
      dayanak: tr('PVSK m. 9; Adlî ve Önleme Aramaları Yönetmeliği'),
      alanlar: [t, y, g, tr('Önleme araması kararı / yazılı emri (tarih, sayı, süre)'), k, e, s],
      uzun: {e, s},
      govde: [tr('Belirtilen karar / emir kapsamında, suç işlenmesinin önlenmesi amacıyla arama yapılmıştır.')],
      imza: [gorevli, tr('Aranan')],
    ),
    KollukTutanakSablon(
      id: 'uyusturucu',
      kategori: arama,
      ad: tr('Uyuşturucu madde ele geçirme ve tartım tutanağı'),
      dayanak: tr('TCK m. 188, 191; CMK m. 123'),
      alanlar: [t, y, g, k, tr('Maddenin cinsi (görünüşe göre)'), tr('Brüt / net ağırlık (gram)'), tr('Paketleme ve mühür bilgisi'), sv],
      govde: [
        tr('Ele geçirilen madde, kişinin huzurunda hassas terazi ile tartılmış, ambalajlanarak mühürlenmiştir.'),
        tr('Maddenin kesin niteliği laboratuvar incelemesi sonucunda belirlenecektir.'),
      ],
      imza: [gorevli, tr('Şüpheli')],
    ),
    KollukTutanakSablon(
      id: 'silah',
      kategori: arama,
      ad: tr('Silah ve mermi ele geçirme tutanağı'),
      dayanak: tr('6136 sayılı Ateşli Silahlar ve Bıçaklar Kanunu; CMK m. 123'),
      alanlar: [t, y, g, k, tr('Silahın cinsi, marka, seri no'), tr('Şarjör ve mermi (adet, çap)'), tr('Ruhsat durumu'), sv],
      govde: [tr('Ele geçirilen silah emniyete alınmış, şarjör ve mermileri ayrılmış, ambalajlanarak mühürlenmiştir.')],
      imza: [gorevli, tr('Şüpheli')],
    ),
    KollukTutanakSablon(
      id: 'kacak',
      kategori: arama,
      ad: tr('Kaçak eşya ele geçirme tutanağı'),
      dayanak: tr('5607 sayılı Kaçakçılıkla Mücadele Kanunu; CMK m. 123'),
      alanlar: [t, y, g, k, e, tr('Tahminî değer'), sv],
      uzun: {e},
      govde: [tr('Gümrük vergileri ödenmeden yurda sokulduğu değerlendirilen ve aşağıda yazılı eşyaya el konulmuştur.')],
      imza: [gorevli, tr('Eşya sahibi')],
    ),
    KollukTutanakSablon(
      id: 'dijital',
      kategori: arama,
      ad: tr('Dijital materyal (telefon, bilgisayar) el koyma tutanağı'),
      dayanak: tr('CMK m. 134'),
      alanlar: [t, y, g, k, tr('Cihaz (marka, model, seri / IMEI)'), tr('Açık / kapalı, şifre durumu'), tr('Karar (mahkeme / savcı, tarih, sayı)'), sv],
      govde: [tr('Cihaz, içeriği değiştirilmeden kapatılmış veya uçak moduna alınmış, ambalajlanarak mühürlenmiştir. İmaj alma işlemi karar doğrultusunda yapılacaktır.')],
      imza: [gorevli, tr('Cihaz sahibi')],
    ),
    // ----------------------------------------------------------------- Olay yeri ve delil
    KollukTutanakSablon(
      id: 'olay',
      kategori: olayYeri,
      ad: tr('Olay tutanağı'),
      dayanak: tr('CMK m. 161; PVSK'),
      alanlar: [t, y, g, k, o, hb, s],
      uzun: {o, s},
      govde: [tr('Yukarıda yazılı tarih ve yerde meydana gelen olay hakkında görevlilerce tespit yapılmıştır.'), savciyaBilgi],
      imza: [gorevli],
    ),
    KollukTutanakSablon(
      id: 'olay_yeri',
      kategori: olayYeri,
      ad: tr('Olay yeri tespit tutanağı'),
      dayanak: tr('CMK m. 160–161'),
      alanlar: [t, y, g, o, tr('Olay yerinde görülenler'), tr('Alınan güvenlik ve koruma tedbirleri'), sv, s],
      uzun: {o, tr('Olay yerinde görülenler'), tr('Alınan güvenlik ve koruma tedbirleri'), s},
      govde: [tr('Olay yeri koruma altına alınmış, delillerin bozulmaması için gerekli tedbirler alınmış, olay yeri inceleme ekibine bilgi verilmiştir.'), savciyaBilgi],
      imza: [gorevli],
    ),
    KollukTutanakSablon(
      id: 'olu',
      kategori: olayYeri,
      ad: tr('Ölü bulunma tespit tutanağı'),
      dayanak: tr('CMK m. 86–87, 159'),
      alanlar: [t, y, g, tr('Ölen kişi (biliniyorsa kimlik)'), tr('Bulunuş şekli ve konumu'), tr('Haber veren'), sv],
      uzun: {tr('Bulunuş şekli ve konumu')},
      govde: [tr('Cesede dokunulmamış, olay yeri koruma altına alınmış, durum derhâl Cumhuriyet savcısına bildirilmiştir. Ölü muayenesi ve otopsi savcılıkça yaptırılacaktır.')],
      imza: [gorevli],
    ),
    KollukTutanakSablon(
      id: 'yangin',
      kategori: olayYeri,
      ad: tr('Yangın olay yeri tutanağı'),
      dayanak: tr('CMK m. 160–161; TCK m. 170–171 (genel güvenliğin tehlikeye sokulması)'),
      alanlar: [t, y, g, tr('Yangının başladığı yer ve yayılışı'), tr('Hasar ve yaralı / ölü durumu'), tr('İtfaiye ekibi ve rapor bilgisi'), sv],
      uzun: {tr('Yangının başladığı yer ve yayılışı'), tr('Hasar ve yaralı / ölü durumu')},
      govde: [tr('Yangın söndürüldükten sonra olay yeri koruma altına alınmış, çıkış nedeninin belirlenmesi için inceleme yaptırılmıştır.'), savciyaBilgi],
      imza: [gorevli, tr('İtfaiye yetkilisi')],
    ),
    KollukTutanakSablon(
      id: 'yer_gosterme',
      kategori: olayYeri,
      ad: tr('Yer gösterme tutanağı'),
      dayanak: tr('CMK m. 85'),
      alanlar: [t, y, g, k, tr('Gösterilen yer ve anlatılanlar'), tr('Müdafi (varsa)')],
      uzun: {tr('Gösterilen yer ve anlatılanlar')},
      govde: [tr('Cumhuriyet savcısının talimatı üzerine şüpheli, kendi isteğiyle olayın gerçekleştiği yeri göstermiş ve olayı yerinde anlatmıştır. İşlem sırasında herhangi bir baskı yapılmamıştır.')],
      imza: [gorevli, tr('Şüpheli'), tr('Müdafi')],
    ),
    KollukTutanakSablon(
      id: 'kamera',
      kategori: olayYeri,
      ad: tr('Kamera kaydı inceleme ve alma tutanağı'),
      dayanak: tr('CMK m. 123, 134'),
      alanlar: [t, y, g, tr('Kayıt yeri ve sahibi'), tr('İncelenen zaman aralığı'), tr('Tespitler'), tr('Alınan kopya (ortam, dosya adı)')],
      uzun: {tr('Tespitler')},
      govde: [tr('Kayıt, sahibinin rızası / karar doğrultusunda incelenmiş, ilgili bölümlerin kopyası alınmıştır.')],
      imza: [gorevli, tr('Kayıt sahibi / yetkilisi')],
    ),
    KollukTutanakSablon(
      id: 'delil_gonder',
      kategori: olayYeri,
      ad: tr('Delil gönderme (kriminal inceleme) tutanağı'),
      dayanak: tr('CMK m. 63–67 (bilirkişi incelemesi)'),
      alanlar: [t, g, e, tr('Gönderilen birim / laboratuvar'), tr('İstenen inceleme'), tr('Mühür ve ambalaj bilgisi')],
      uzun: {e, tr('İstenen inceleme')},
      govde: [tr('Aşağıda yazılı deliller, delil zinciri korunarak mühürlü ambalajlar hâlinde incelemeye gönderilmiştir.')],
      imza: [tr('Teslim eden'), tr('Teslim alan')],
    ),
    // ----------------------------------------------------------------- İfade, tanık ve teşhis
    KollukTutanakSablon(
      id: 'ifade',
      kategori: ifade,
      ad: tr('Şüpheli ifade tutanağı'),
      dayanak: tr('CMK m. 147–148'),
      alanlar: [t, y, g, k, tr('Müdafi (ad soyad, baro sicil)'), tr('İsnat edilen suç'), tr('Beyanı')],
      uzun: {tr('Beyanı')},
      govde: [
        tr('Şüpheliye isnat edilen suç anlatılmış, kanuni hakları hatırlatılmıştır. Hakkındaki şüphe nedenlerini ortadan kaldırma ve lehine olan hususları ileri sürme imkânı tanınmıştır.'),
        tr('İfade, yasak usuller (kötü davranma, yorma, aldatma, bedensel cebir, ilaç verme gibi) kullanılmadan, şüphelinin özgür iradesiyle alınmıştır.'),
      ],
      imza: [gorevli, tr('Şüpheli'), tr('Müdafi')],
      kapanis: tr('İfade, kendisine okunmuş / okuması için verilmiş, söylediklerinin aynen yazıldığını beyan etmesi üzerine imza altına alınmıştır.'),
    ),
    KollukTutanakSablon(
      id: 'tanik',
      kategori: ifade,
      ad: tr('Tanık / müşteki beyan tutanağı'),
      dayanak: tr('CMK m. 43 vd., 160–161'),
      alanlar: [t, y, g, tr('Beyan veren (ad soyad, T.C. kimlik no, sıfatı)'), tr('Beyanı')],
      uzun: {tr('Beyanı')},
      govde: [tr('Beyan verene olay anlatılmış, bildiklerini doğru söylemesi istenmiştir.')],
      imza: [gorevli, tr('Beyan veren')],
    ),
    KollukTutanakSablon(
      id: 'teshis',
      kategori: ifade,
      ad: tr('Teşhis tutanağı'),
      dayanak: tr('Yakalama, Gözaltına Alma ve İfade Alma Yönetmeliği (teşhis)'),
      alanlar: [t, y, g, tr('Teşhis eden'), tr('Teşhis şekli (sıra, fotoğraf)'), tr('Sıradaki kişiler'), tr('Sonuç')],
      uzun: {tr('Sıradaki kişiler')},
      govde: [tr('Teşhis, birbirine benzer kişilerden oluşan bir sıra / fotoğraf grubu üzerinden, teşhis edenin şüpheliyi göremeyeceği şekilde yaptırılmıştır.')],
      imza: [gorevli, tr('Teşhis eden'), tr('Müdafi')],
    ),
    KollukTutanakSablon(
      id: 'sikayet',
      kategori: ifade,
      ad: tr('Şikâyet (müracaat) tutanağı'),
      dayanak: tr('CMK m. 158'),
      alanlar: [t, y, g, tr('Müracaat eden (ad soyad, T.C. kimlik no, iletişim)'), tr('Şikâyet edilen (biliniyorsa)'), tr('Şikâyet konusu')],
      uzun: {tr('Şikâyet konusu')},
      govde: [tr('Müracaatçının şikâyeti alınmış, Cumhuriyet savcısına bildirilmiştir. Şikâyete bağlı suçlarda şikâyet süresinin (fiil ve faili öğrenmeden itibaren 6 ay) önemi kendisine hatırlatılmıştır.')],
      imza: [gorevli, tr('Müracaat eden')],
    ),
    KollukTutanakSablon(
      id: 'sikayetten_vazgecme',
      kategori: ifade,
      ad: tr('Şikâyetten vazgeçme beyan tutanağı'),
      dayanak: tr('TCK m. 73'),
      alanlar: [t, g, tr('Beyan veren'), tr('Vazgeçilen şikâyet (olay, tarih)'), tr('Beyanı')],
      uzun: {tr('Beyanı')},
      govde: [tr('Beyan verene, şikâyetten vazgeçmenin sonuçları ve vazgeçilen şikâyetin yeniden yapılamayacağı anlatılmıştır.')],
      imza: [gorevli, tr('Beyan veren')],
    ),
    // ----------------------------------------------------------------- Trafik
    KollukTutanakSablon(
      id: 'kaza',
      kategori: trafik,
      ad: tr('Trafik kazası tespit tutanağı'),
      dayanak: tr('2918 sayılı KTK m. 81–82'),
      alanlar: [t, y, g, tr('1. araç ve sürücü'), tr('2. araç ve sürücü'), tr('Yaralı / ölü durumu'), tr('Yol, hava ve görüş durumu'), tr('Kazanın oluş şekli'), tr('Kusur değerlendirmesi')],
      uzun: {tr('Kazanın oluş şekli'), tr('Kusur değerlendirmesi')},
      govde: [tr('Kaza yeri işaretlenmiş, krokisi çizilmiş, fotoğrafları çekilmiştir. Sürücülere alkol testi yapılmıştır.')],
      imza: [gorevli, tr('1. sürücü'), tr('2. sürücü')],
    ),
    KollukTutanakSablon(
      id: 'alkol',
      kategori: trafik,
      ad: tr('Alkol ölçüm tutanağı'),
      dayanak: tr('2918 sayılı KTK m. 48'),
      alanlar: [t, y, g, sur, arac, tr('Cihaz (marka, seri no)'), tr('Ölçüm sonucu (promil)'), s],
      uzun: {s},
      govde: [tr('Sürücüye alkolmetre ile ölçüm yapılmış, sonuç cihaz çıktısıyla birlikte tutanağa eklenmiştir. Sürücü sonuca itiraz ederse kan tahlili için sağlık kuruluşuna götürülür.')],
      imza: [gorevli, tr('Sürücü')],
    ),
    KollukTutanakSablon(
      id: 'alkol_ret',
      kategori: trafik,
      ad: tr('Alkol / uyuşturucu testini reddetme tutanağı'),
      dayanak: tr('2918 sayılı KTK m. 48'),
      alanlar: [t, y, g, sur, arac, tr('Reddin şekli ve beyanı')],
      uzun: {tr('Reddin şekli ve beyanı')},
      govde: [tr('Sürücüye testi reddetmenin yasal sonuçları (idari para cezası, sürücü belgesinin geri alınması) anlatılmış; sürücü testi yaptırmayı reddetmiştir.')],
      imza: [gorevli, tr('Sürücü')],
    ),
    KollukTutanakSablon(
      id: 'men',
      kategori: trafik,
      ad: tr('Aracı trafikten men ve otoparka çekme tutanağı'),
      dayanak: tr('2918 sayılı KTK; Karayolları Trafik Yönetmeliği'),
      alanlar: [t, y, g, arac, sur, tr('Men nedeni'), tr('Çekildiği otopark'), tr('Araçtaki eşyalar')],
      uzun: {tr('Araçtaki eşyalar')},
      govde: [tr('Araç, belirtilen neden giderilinceye kadar trafikten men edilmiş ve otoparka çekilmiştir. Araçtaki görünür eşyalar kayda geçirilmiştir.')],
      imza: [gorevli, tr('Sürücü'), tr('Çekici sürücüsü')],
    ),
    KollukTutanakSablon(
      id: 'belge_alma',
      kategori: trafik,
      ad: tr('Sürücü belgesini geçici olarak geri alma tutanağı'),
      dayanak: tr('2918 sayılı KTK m. 48, 51 ve 118'),
      alanlar: [t, y, g, sur, tr('Geri alma nedeni ve süresi'), o],
      uzun: {o},
      govde: [tr('Sürücünün belgesi, belirtilen neden ve süre için geri alınmış; iade şartları kendisine anlatılmıştır.')],
      imza: [gorevli, tr('Sürücü')],
    ),
    KollukTutanakSablon(
      id: 'maddi_hasar',
      kategori: trafik,
      ad: tr('Maddi hasarlı kaza bilgi tutanağı'),
      dayanak: tr('2918 sayılı KTK m. 81; Karayolları Trafik Yönetmeliği'),
      alanlar: [t, y, g, tr('1. araç ve sürücü'), tr('2. araç ve sürücü'), tr('Hasar durumu'), tr('Tarafların beyanı')],
      uzun: {tr('Hasar durumu'), tr('Tarafların beyanı')},
      govde: [tr('Yalnız maddi hasarlı kazada tarafların anlaşamaması / kolluk çağrılması üzerine olay yerinde tespit yapılmıştır.')],
      imza: [gorevli, tr('1. sürücü'), tr('2. sürücü')],
    ),
    // ----------------------------------------------------------------- Kamu düzeni ve önleme
    KollukTutanakSablon(
      id: 'kimlik',
      kategori: kamu,
      ad: tr('Durdurma ve kimlik tespiti tutanağı'),
      dayanak: tr('PVSK m. 4/A'),
      alanlar: [t, y, g, k, tr('Durdurma nedeni (makul sebep)'), s],
      govde: [tr('Kişi, makul sebebe dayanarak durdurulmuş, durdurma nedeni kendisine bildirilmiş, kimliği tespit edilmiştir.')],
      imza: [gorevli, sahis],
    ),
    KollukTutanakSablon(
      id: 'muhafaza',
      kategori: kamu,
      ad: tr('Koruma altına alma tutanağı'),
      dayanak: tr('PVSK m. 13'),
      alanlar: [t, y, g, k, tr('Koruma nedeni (sarhoşluk, akıl hastalığı, kaybolma vb.)'), tr('Teslim edildiği yer / kişi')],
      govde: [tr('Kişi kendisi veya başkaları için tehlike oluşturduğundan koruma altına alınmış, belirtilen yer / kişiye teslim edilmiştir.')],
      imza: [gorevli, tr('Teslim alan')],
    ),
    KollukTutanakSablon(
      id: 'toplanti',
      kategori: kamu,
      ad: tr('Toplantı ve gösteri yürüyüşü olay tutanağı'),
      dayanak: tr('2911 sayılı Toplantı ve Gösteri Yürüyüşleri Kanunu'),
      alanlar: [t, y, g, tr('Düzenleyen / katılımcı sayısı'), tr('Yapılan ihtarlar ve saatleri'), o, s],
      uzun: {tr('Yapılan ihtarlar ve saatleri'), o, s},
      govde: [tr('Toplantının seyri izlenmiş, kanuna aykırı hâle gelmesi üzerine dağılmaları için ihtar yapılmıştır.')],
      imza: [gorevli],
    ),
    KollukTutanakSablon(
      id: 'gurultu',
      kategori: kamu,
      ad: tr('Gürültü ve rahatsız etme kabahat tutanağı'),
      dayanak: tr('5326 sayılı Kabahatler Kanunu m. 36–37'),
      alanlar: [t, y, g, k, tr('Şikâyet eden'), o],
      uzun: {o},
      govde: [tr('Yapılan şikâyet üzerine yerinde tespit yapılmış, kişi uyarılmış; uyarıya uymaması üzerine idari yaptırım işlemi uygulanmıştır.')],
      imza: [gorevli, sahis],
    ),
    KollukTutanakSablon(
      id: 'isyeri',
      kategori: kamu,
      ad: tr('İşyeri denetim tutanağı'),
      dayanak: tr('Umuma açık istirahat ve eğlence yerleri mevzuatı; 2559 sayılı PVSK'),
      alanlar: [t, y, g, tr('İşyeri (unvan, ruhsat no)'), tr('İşyeri sorumlusu'), tr('Tespit edilen eksiklik / aykırılıklar'), s],
      uzun: {tr('Tespit edilen eksiklik / aykırılıklar'), s},
      govde: [tr('İşyerinde ruhsat ve çalışma şartları yönünden denetim yapılmıştır.')],
      imza: [gorevli, tr('İşyeri sorumlusu')],
    ),
    KollukTutanakSablon(
      id: 'idari_yaptirim',
      kategori: kamu,
      ad: tr('Kabahat tespit tutanağı'),
      dayanak: tr('5326 sayılı Kabahatler Kanunu'),
      alanlar: [t, y, g, k, tr('Kabahat ve dayanak madde'), o],
      uzun: {o},
      govde: [tr('Yukarıdaki fiil tespit edilmiş; idari yaptırım karar tutanağı düzenlenmek üzere kayda alınmıştır. İndirimli ödeme ve başvuru yolları kişiye bildirilmiştir.')],
      imza: [gorevli, sahis],
    ),
    // ----------------------------------------------------------------- Aile, çocuk ve koruma
    KollukTutanakSablon(
      id: 'aile',
      kategori: aile,
      ad: tr('Aile içi şiddet müdahale tutanağı'),
      dayanak: tr('6284 sayılı Ailenin Korunması ve Kadına Karşı Şiddetin Önlenmesine Dair Kanun'),
      alanlar: [t, y, g, tr('Korunan kişi'), tr('Şiddet uygulayan'), o, tr('Alınan acil tedbirler'), sv],
      uzun: {o, tr('Alınan acil tedbirler')},
      govde: [
        tr('İhbar üzerine adrese gidilmiş, korunan kişinin güvenliği sağlanmıştır. Gecikmesinde sakınca bulunan hâlde kolluk amirince tedbir kararı alınmış, onaya sunulmuştur.'),
        tr('Korunan kişiye hakları, destek hizmetleri ve ŞÖNİM hakkında bilgi verilmiştir.'),
      ],
      imza: [gorevli, tr('Korunan kişi')],
    ),
    KollukTutanakSablon(
      id: 'tedbir_teblig',
      kategori: aile,
      ad: tr('Koruyucu / önleyici tedbir kararı tebliğ tutanağı'),
      dayanak: tr('6284 sayılı Kanun'),
      alanlar: [t, y, g, tr('Tebliğ edilen kişi'), tr('Karar (merci, tarih, sayı, süre)'), tr('Kararda yer alan tedbirler')],
      uzun: {tr('Kararda yer alan tedbirler')},
      govde: [tr('Tedbir kararı ilgiliye tebliğ edilmiş; karara aykırılık hâlinde zorlama hapsi uygulanacağı ihtar edilmiştir.')],
      imza: [gorevli, tr('Tebliğ edilen')],
    ),
    KollukTutanakSablon(
      id: 'cocuk',
      kategori: aile,
      ad: tr('Suça sürüklenen çocuk / korunma ihtiyacı olan çocuk tutanağı'),
      dayanak: tr('5395 sayılı Çocuk Koruma Kanunu; Çocuk Polisi Hizmetleri Yönetmeliği'),
      alanlar: [t, y, g, tr('Çocuk (ad soyad, doğum tarihi)'), tr('Veli / vasi (iletişim)'), o, tr('Yapılan işlem (savcı, sosyal hizmet)')],
      uzun: {o, tr('Yapılan işlem (savcı, sosyal hizmet)')},
      govde: [tr('Çocuk birimine teslim edilmiş, velisine ve Cumhuriyet savcısına bilgi verilmiştir. Çocuğa kelepçe takılmamış, nezarethaneye konulmamıştır.')],
      imza: [gorevli, tr('Veli / vasi')],
    ),
    KollukTutanakSablon(
      id: 'cocuk_teslim',
      kategori: aile,
      ad: tr('Çocuğu veliye teslim tutanağı'),
      dayanak: tr('5395 sayılı Çocuk Koruma Kanunu'),
      alanlar: [t, y, g, tr('Çocuk (ad soyad, doğum tarihi)'), tr('Teslim alan veli (ad soyad, yakınlık, T.C. kimlik no)'), o],
      uzun: {o},
      govde: [tr('Çocuk, sağlıklı ve eksiksiz olarak velisine teslim edilmiştir.')],
      imza: [gorevli, tr('Teslim alan veli')],
    ),
    KollukTutanakSablon(
      id: 'kayip_sahis',
      kategori: aile,
      ad: tr('Kayıp şahıs müracaat tutanağı'),
      dayanak: tr('PVSK; kayıp şahıs işlemlerine ilişkin mevzuat'),
      alanlar: [t, g, tr('Müracaat eden (yakınlık, iletişim)'), tr('Kayıp kişi (ad soyad, yaş, eşkal, kıyafet)'), tr('Son görüldüğü yer ve saat'), tr('Ek bilgiler (hastalık, telefon, araç)')],
      uzun: {tr('Kayıp kişi (ad soyad, yaş, eşkal, kıyafet)'), tr('Ek bilgiler (hastalık, telefon, araç)')},
      govde: [tr('Müracaat gecikmeksizin kayda alınmış, kayıp kişinin eşkali ilgili birimlere duyurulmuştur. Bekleme süresi aranmamıştır.')],
      imza: [gorevli, tr('Müracaat eden')],
    ),
    // ----------------------------------------------------------------- Kayıp, buluntu ve teslim
    KollukTutanakSablon(
      id: 'teslim',
      kategori: kayip,
      ad: tr('Teslim ve tesellüm tutanağı'),
      dayanak: tr('Genel'),
      alanlar: [t, y, tr('Teslim eden'), tr('Teslim alan'), e, s],
      uzun: {e, s},
      govde: [tr('Aşağıda yazılı eşya / belge eksiksiz olarak teslim edilmiş ve teslim alınmıştır.')],
      imza: [tr('Teslim eden'), tr('Teslim alan')],
    ),
    KollukTutanakSablon(
      id: 'buluntu',
      kategori: kayip,
      ad: tr('Buluntu eşya tutanağı'),
      dayanak: tr('4721 sayılı Türk Medeni Kanunu m. 769 vd.'),
      alanlar: [t, y, g, tr('Bulan kişi (ad soyad, iletişim)'), e, tr('Bulunduğu yer'), s],
      uzun: {e, s},
      govde: [tr('Bulunan eşya teslim alınmış, sahibine ulaştırılmak üzere kayda geçirilmiştir.')],
      imza: [gorevli, tr('Bulan kişi')],
    ),
    KollukTutanakSablon(
      id: 'kayip_esya',
      kategori: kayip,
      ad: tr('Kayıp eşya / belge müracaat tutanağı'),
      dayanak: tr('Genel'),
      alanlar: [t, g, tr('Müracaat eden'), tr('Kaybolan eşya / belge (seri no)'), tr('Kaybolduğu yer ve zaman'), o],
      uzun: {o},
      govde: [tr('Müracaatçının beyanı alınmış, kayıp eşya / belge kayda geçirilmiştir.')],
      imza: [gorevli, tr('Müracaat eden')],
    ),
    KollukTutanakSablon(
      id: 'sahibine_iade',
      kategori: kayip,
      ad: tr('Eşyayı sahibine iade tutanağı'),
      dayanak: tr('CMK m. 131 (el konulan eşyanın iadesi); TMK m. 769 vd.'),
      alanlar: [t, g, tr('İade alan (ad soyad, T.C. kimlik no)'), e, tr('İade dayanağı (savcı talimatı / mülkiyet belgesi)'), o],
      uzun: {e, o},
      govde: [tr('Eşya, sahibi olduğu belgelenen kişiye eksiksiz olarak iade edilmiştir.')],
      imza: [gorevli, tr('İade alan')],
    ),
    // ----------------------------------------------------------------- Yabancılar
    KollukTutanakSablon(
      id: 'duzensiz_gocmen',
      kategori: yabanci,
      ad: tr('Düzensiz göçmen yakalama tutanağı'),
      dayanak: tr('6458 sayılı Yabancılar ve Uluslararası Koruma Kanunu'),
      alanlar: [t, y, g, tr('Yabancı (ad soyad, uyruk, doğum tarihi)'), tr('Belge durumu'), tr('Tercüman (ad soyad, dil)'), s],
      govde: [tr('Yabancıya anladığı dilde işlem anlatılmış, il göç idaresine teslim edilmek üzere işlem yapılmıştır.')],
      imza: [gorevli, tr('Yabancı'), tr('Tercüman')],
    ),
    KollukTutanakSablon(
      id: 'tercuman',
      kategori: yabanci,
      ad: tr('Tercüman huzurunda işlem tutanağı'),
      dayanak: tr('CMK m. 202'),
      alanlar: [t, y, g, k, tr('Tercüman (ad soyad, dil, yemin)'), tr('Yapılan işlem')],
      uzun: {tr('Yapılan işlem')},
      govde: [tr('Türkçe bilmeyen kişiye işlem, tercüman aracılığıyla anladığı dilde anlatılmıştır.')],
      imza: [gorevli, tr('Tercüman'), sahis],
    ),
    // ----------------------------------------------------------------- Birim içi
    KollukTutanakSablon(
      id: 'nobet',
      kategori: birim,
      ad: tr('Nöbet devir teslim tutanağı'),
      dayanak: tr('Birim iç düzenlemesi'),
      alanlar: [t, tr('Devreden'), tr('Devralan'), tr('Teslim edilen silah, cihaz ve malzeme'), tr('Nezarethanedeki kişiler'), tr('Devam eden işler ve notlar')],
      uzun: {tr('Teslim edilen silah, cihaz ve malzeme'), tr('Devam eden işler ve notlar')},
      imza: [tr('Devreden'), tr('Devralan')],
    ),
    KollukTutanakSablon(
      id: 'zimmet',
      kategori: birim,
      ad: tr('Malzeme zimmet tutanağı'),
      dayanak: tr('Birim iç düzenlemesi'),
      alanlar: [t, tr('Zimmet veren'), tr('Zimmet alan (ad soyad, sicil)'), tr('Malzeme (cins, seri no, adet)')],
      uzun: {tr('Malzeme (cins, seri no, adet)')},
      govde: [tr('Aşağıda yazılı malzeme sağlam ve eksiksiz olarak zimmetlenmiştir.')],
      imza: [tr('Zimmet veren'), tr('Zimmet alan (ad soyad, sicil)')],
    ),
    KollukTutanakSablon(
      id: 'gorev_kazasi',
      kategori: birim,
      ad: tr('Görev sırasında yaralanma / hasar tutanağı'),
      dayanak: tr('Birim iç düzenlemesi; 5434 / 5510 sayılı kanunların vazife malullüğü hükümleri'),
      alanlar: [t, y, tr('Yaralanan / hasar gören (personel, araç, malzeme)'), o, hb, tr('Sağlık raporu bilgisi')],
      uzun: {o},
      govde: [tr('Olay görev sırasında ve görevden dolayı meydana gelmiştir.')],
      imza: [gorevli, tr('Tanık')],
    ),
  ];
}

/// Kimliği verilen tutanak taslağının adı (yoksa null).
String? kollukTutanakAdi(String id) {
  for (final t in kollukTutanaklari()) {
    if (t.id == id) return t.ad;
  }
  return null;
}
