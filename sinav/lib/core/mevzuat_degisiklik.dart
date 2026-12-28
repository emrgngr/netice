import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

import '../l10n/l10n.dart';
import 'content.dart';
import 'flavor.dart';
import 'kolluk_rehber.dart';
import 'progress.dart';

/// Değişen tek madde: önceki hâli, yeni hâli ve uygulama içindeki tam metni.
class DegisenMadde {
  /// "KTK m. 48/5" gibi kısa ad.
  final String ad;
  final String konu;

  /// Önceki hâli. Eski metin doğrulanamadıysa boştur, ekranda yer almaz.
  final String eski;
  final String yeni;

  /// Kütüphanedeki mevzuat kimliği ve madde numarası ("Maddeyi oku").
  final String kanun;
  final String no;

  const DegisenMadde({required this.ad, this.konu = '', this.eski = '', required this.yeni, this.kanun = '', this.no = ''});
}

/// Bir mevzuat değişikliği duyurusu.
class MevzuatDegisikligi {
  final String id;
  final DateTime? yururluk;

  /// Değiştiren kanun ya da yönetmelik ("7593 sayılı Kanun").
  final String kanun;
  final String baslik;

  /// Bildirimde ve kartta görünen kısa cümle.
  final String kisa;
  final String ozet;

  /// Gösterileceği uygulamalar: sinav, kolluk, netice.
  final List<String> uygulamalar;

  /// Etkilenen konu ya da ders kimlikleri.
  final List<String> konular;
  final List<DegisenMadde> maddeler;
  final String kaynak;

  const MevzuatDegisikligi({
    required this.id,
    this.yururluk,
    this.kanun = '',
    required this.baslik,
    this.kisa = '',
    this.ozet = '',
    this.uygulamalar = const [],
    this.konular = const [],
    this.maddeler = const [],
    this.kaynak = '',
  });

  /// Kullanıcının sınavını ya da görevini ilgilendiriyor mu? Konusu
  /// verilmemişse herkese gösterilir.
  bool ilgili(Set<String> benim) => konular.isEmpty || konular.any(benim.contains);
}

/// {"degisiklikler": [...]}. Bozuk kayıt atlanır, en yeni yürürlük önce gelir.
List<MevzuatDegisikligi> degisiklikleriCoz(Object? json, {String uygulama = AppFlavor.feedName}) {
  final list = json is Map ? json['degisiklikler'] : null;
  if (list is! List) return const [];
  String s(Object? v) => v is String ? v.trim() : '';
  List<String> l(Object? v) => [
        if (v is List)
          for (final x in v)
            if (s(x).isNotEmpty) s(x),
      ];
  final out = <MevzuatDegisikligi>[];
  final ids = <String>{};
  for (final e in list) {
    if (e is! Map) continue;
    final id = s(e['id']), baslik = s(e['baslik']);
    if (id.isEmpty || baslik.isEmpty || !l(e['uygulamalar']).contains(uygulama) || !ids.add(id)) continue;
    out.add(MevzuatDegisikligi(
      id: id,
      yururluk: DateTime.tryParse(s(e['yururluk'])),
      kanun: s(e['kanun']),
      baslik: baslik,
      kisa: s(e['kisa']),
      ozet: s(e['ozet']),
      uygulamalar: l(e['uygulamalar']),
      konular: l(e['konular']),
      maddeler: [
        if (e['maddeler'] case final List m)
          for (final x in m)
            if (x is Map && s(x['ad']).isNotEmpty && s(x['yeni']).isNotEmpty)
              DegisenMadde(ad: s(x['ad']), konu: s(x['konu']), eski: s(x['eski']), yeni: s(x['yeni']), kanun: s(x['kanun']), no: s(x['no'])),
      ],
      kaynak: s(e['kaynak']).startsWith('https://') ? s(e['kaynak']) : '',
    ));
  }
  final eski = DateTime(1900);
  out.sort((a, b) => (b.yururluk ?? eski).compareTo(a.yururluk ?? eski));
  return out;
}

/// Mevzuat değişiklikleri. Uygulamayla gelen liste
/// (assets/mevzuat_degisiklik) internetteki güncel listeyle birleşir; yeni
/// kayıt eklendiğinde uygulama güncellemesi gerekmeden kart ve bildirim çıkar.
class DegisiklikService extends ChangeNotifier {
  DegisiklikService._();
  static final instance = DegisiklikService._();

  static const asset = 'assets/mevzuat_degisiklik/degisiklikler.json';
  static const feedUrl = 'https://raw.githubusercontent.com/emrgngr/netice/reklamlar/surum/mevzuat_degisiklik.json';

  List<MevzuatDegisikligi> _paket = const [], _uzak = const [];
  List<MevzuatDegisikligi> liste = const [];

  void _birlestir() {
    final uzakIds = {for (final d in _uzak) d.id};
    final eski = DateTime(1900);
    liste = [..._uzak, for (final d in _paket) if (!uzakIds.contains(d.id)) d]
      ..sort((a, b) => (b.yururluk ?? eski).compareTo(a.yururluk ?? eski));
    notifyListeners();
  }

  @visibleForTesting
  void debugSet(Object? json) {
    _paket = const [];
    _uzak = degisiklikleriCoz(json);
    _birlestir();
  }

  MevzuatDegisikligi? bul(String id) => liste.where((d) => d.id == id).firstOrNull;

  /// Kullanıcının çalıştığı konular: Kolluk'ta görevinin ilerleme yolu (başka
  /// teşkilatın kanunu gösterilmez), Sınav'da seçtiği sınavların müfredatı.
  static Set<String> konularim(Progress p) {
    if (AppFlavor.kolluk) return {for (final t in gorevOf(p.kollukRol, p.activeExam).tumKonular) t.id};
    return {
      for (final e in p.exams)
        for (final s in Content.subjectsOf(e)) ...[s.id, for (final t in s.topics) t.id],
    };
  }

  List<MevzuatDegisikligi> ilgililer(Progress p) {
    if (liste.isEmpty) return const [];
    final benim = konularim(p);
    return [for (final d in liste) if (d.ilgili(benim)) d];
  }

  List<MevzuatDegisikligi> okunmamis(Progress p) => [for (final d in ilgililer(p)) if (!p.mevzuatSeen.contains(d.id)) d];

  Future<File> _dosya() async => File('${(await getApplicationSupportDirectory()).path}${Platform.pathSeparator}netice_mevzuat_degisiklik.json');

  bool _basladi = false;

  /// Açılışta çağrılır, beklenmez.
  Future<void> load() async {
    if (_basladi) return;
    _basladi = true;
    try {
      final b = await rootBundle.load(asset);
      _paket = degisiklikleriCoz(jsonDecode(utf8.decode(b.buffer.asUint8List(b.offsetInBytes, b.lengthInBytes))));
    } catch (_) {}
    try {
      final f = await _dosya();
      if (await f.exists()) _uzak = degisiklikleriCoz(jsonDecode(await f.readAsString()));
    } catch (_) {}
    _birlestir();
    await yenile();
  }

  DateTime? _sonYenileme;

  /// İnternetten yeni kayıtları alır. Uygulamaya her dönüşte çağrılabilir;
  /// yarım saatte birden sık indirmez.
  Future<void> yenile() async {
    final simdi = DateTime.now();
    if (_sonYenileme != null && simdi.difference(_sonYenileme!).inMinutes < 30) return;
    _sonYenileme = simdi;
    try {
      final r = await http.get(Uri.parse('$feedUrl?t=${simdi.millisecondsSinceEpoch ~/ 1800000}')).timeout(const Duration(seconds: 8));
      if (r.statusCode != 200) return;
      final body = utf8.decode(r.bodyBytes);
      final yeni = degisiklikleriCoz(jsonDecode(body));
      if (yeni.isEmpty) return;
      _uzak = yeni;
      _birlestir();
      await (await _dosya()).writeAsString(body, flush: true);
    } catch (_) {
      // İnternet yok: eldeki liste geçerli kalır.
    }
  }
}

/// Telefon bildirimi. Uygulama kapalıyken telefon listeyi günde birkaç kez
/// kendisi denetler; kullanıcının konularında yeni değişiklik varsa kısa bir
/// bildirim çıkarır. Dokununca o değişiklik açılır (hedef: "mevzuat:kimlik").
class MevzuatBildirim {
  MevzuatBildirim._();
  static const _ch = MethodChannel('netice_sinav/hatirlatma');

  @visibleForTesting
  static bool? destekliTest;
  static bool get destekli => destekliTest ?? (!kIsWeb && (Platform.isAndroid || Platform.isIOS));

  /// Bildirim izni açık mı? Desteklenmiyorsa null.
  static Future<bool?> izinli() async {
    if (!destekli) return null;
    try {
      return await _ch.invokeMethod<bool>('izinDurumu');
    } catch (_) {
      return null;
    }
  }

  static Future<bool> izinIste(Progress p) async {
    try {
      if (await _ch.invokeMethod<bool>('izin') != true) return false;
    } catch (_) {
      return false;
    }
    p.setMevzuatBildirim(true);
    await guncelle(p);
    return true;
  }

  static String? _son;

  @visibleForTesting
  static Map<String, Object?> veri(Progress p) => {
        'acik': p.mevzuatBildirim,
        'adres': DegisiklikService.feedUrl,
        'uygulama': AppFlavor.feedName,
        'konular': DegisiklikService.konularim(p).toList()..sort(),
        'bilinen': [for (final d in DegisiklikService.instance.liste) d.id]..sort(),
        'baslik': tr('Mevzuat değişti'),
        'cokMetin': tr('Birden çok değişiklik var. Okumak için dokun.'),
        'kanalAdi': tr('Mevzuat değişiklikleri'),
      };

  /// Açılışta, sınav ya da görev değişince ve liste yenilenince çağrılır.
  static Future<void> guncelle(Progress p) async {
    if (!destekli || DegisiklikService.instance.liste.isEmpty) return;
    final v = veri(p);
    if ('$v' == _son) return;
    _son = '$v';
    try {
      await _ch.invokeMethod('mevzuatKur', v);
    } catch (_) {}
  }
}
