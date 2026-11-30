import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';
import 'package:zxing2/qrcode.dart';

import 'results_link.dart';

/// Öğrencinin ya da velinin bu cihaza eklediği bir sonuç. Bağlantı ve
/// anahtar yalnız bu cihazda, uygulamanın klasöründe saklanır.
class SavedResult {
  final String link;
  final String secret;
  final Map<String, Object?> data;
  final DateTime added;
  const SavedResult({required this.link, required this.secret, required this.data, required this.added});

  ResultLinkInfo? get info => ResultLink.inspect(link);
  bool expiredAt(DateTime now) => info?.expiredAt(now) ?? false;

  String get name => (data['n'] as String?) ?? '';
  String get exam => (data['s'] as String?) ?? '';
  DateTime? get date => DateTime.tryParse((data['d'] as String?) ?? '');

  Map<String, Object?> toJson() => {'l': link, 'a': secret, 'd': data, 't': added.toIso8601String()};

  static SavedResult? fromJson(Object? j) {
    if (j is! Map) return null;
    final l = j['l'], a = j['a'], d = j['d'];
    if (l is! String || a is! String || d is! Map) return null;
    return SavedResult(
        link: l, secret: a, data: d.cast<String, Object?>(), added: DateTime.tryParse('${j['t']}') ?? DateTime.now());
  }
}

/// Sonuçlarım: bu cihazdaki sonuç listesi (sunucu yok).
class ResultsInbox {
  ResultsInbox._();
  static final instance = ResultsInbox._();

  /// Testlerde başka klasör kullanmak için.
  static Directory? dirOverride;

  final List<SavedResult> items = [];
  bool _loaded = false;

  Future<File> _file() async {
    final dir = dirOverride ?? await getApplicationSupportDirectory();
    return File('${dir.path}${Platform.pathSeparator}sonuclarim.json');
  }

  Future<List<SavedResult>> load() async {
    if (_loaded) return items;
    _loaded = true;
    try {
      final f = await _file();
      if (await f.exists()) {
        final j = jsonDecode(await f.readAsString());
        if (j is List) items.addAll(j.map(SavedResult.fromJson).whereType<SavedResult>());
      }
    } catch (_) {
      // Bozuk dosya: boş liste.
    }
    return items;
  }

  Future<void> _save() async {
    final f = await _file();
    await f.parent.create(recursive: true);
    await f.writeAsString(jsonEncode([for (final s in items) s.toJson()]));
  }

  /// Ekler (aynı bağlantı varsa yeniler) ve en üste koyar.
  Future<void> add(SavedResult r) async {
    await load();
    items.removeWhere((x) => _same(x.link, r.link));
    items.insert(0, r);
    await _save();
  }

  Future<void> remove(SavedResult r) async {
    await load();
    items.removeWhere((x) => _same(x.link, r.link));
    await _save();
  }

  static bool _same(String a, String b) => a.split('#').last == b.split('#').last;
}

/// Bir görüntüdeki karekodun metnini okur (cihazda). Bulamazsa null.
Future<String?> readQrFromImage(Uint8List bytes) => Isolate.run(() => _readQr(bytes));

String? _readQr(Uint8List bytes) {
  var image = img.decodeImage(bytes);
  if (image == null) return null;
  image = img.bakeOrientation(image);
  // Büyük fotoğraflar küçültülür; karekod yine okunacak kadar büyük kalır.
  for (final width in [1400, 2200, 900]) {
    final im = image.width > width ? img.copyResize(image, width: width) : image;
    final rgba = im.convert(numChannels: 4);
    final pixels = Int32List(rgba.width * rgba.height);
    var i = 0;
    for (final p in rgba) {
      pixels[i++] = (0xFF << 24) | (p.r.toInt() << 16) | (p.g.toInt() << 8) | p.b.toInt();
    }
    final source = RGBLuminanceSource(rgba.width, rgba.height, pixels);
    for (final bin in [HybridBinarizer(source), GlobalHistogramBinarizer(source)]) {
      try {
        return QRCodeReader().decode(BinaryBitmap(bin), hints: DecodeHints()..put(DecodeHintType.tryHarder)).text;
      } catch (_) {
        // Bir sonraki yöntemi dene.
      }
    }
    if (im == image) break;
  }
  return null;
}
