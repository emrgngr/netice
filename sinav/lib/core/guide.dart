/// Kullanım kılavuzu, rehber videoları ve kılavuz PDF'i.
///
/// Metinler guide_content.g.dart'ta (kaynak: tool/sinav_kilavuz/kilavuz_tr.json).
/// Videolar ve PDF'ler GitHub'daki "sinav-rehber" sürümündedir (.github/workflows/sinav-rehber.yml
/// üretir); uygulamanın boyutunu büyütmez. Her uygulama dili için ayrı seslendirme vardır.
/// Telefonda dikey (9:16), bilgisayarda yatay (16:9) video açılır.
library;

import 'dart:async';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

import '../l10n/l10n.dart';
import 'flavor.dart';

class GuideTopic {
  final String title;
  final List<String> steps;
  final String? tip;

  /// Kılavuz PDF'indeki ekran görüntüsü (tool/ekranlar_test.dart adı).
  final String? shot;

  /// Yalnız bu konuyu anlatan video (yoksa bölümün videosu yeter).
  final String? video;
  const GuideTopic(this.title, this.steps, {this.tip, this.shot, this.video});
}

/// Yardım › Videolar'daki bir bölüm videosu (Netice Kolluk rehberi).
class GuideClip {
  final String id;
  final String icon;
  final String title;
  final String about;
  const GuideClip(this.id, this.icon, this.title, this.about);
}

class GuideSection {
  final String id;
  final String icon;
  final String title;
  final String intro;

  /// Bölüm videosunun kimliği (yoksa video düğmesi görünmez).
  final String? video;
  final List<GuideTopic> topics;
  const GuideSection(this.id, this.icon, this.title, this.intro, {this.video, required this.topics});
}

class GuideFaq {
  final String category;
  final String q;
  final String a;
  const GuideFaq(this.category, this.q, this.a);
}

/// Netice Kolluk derlemesi mi (`--dart-define=NETICE_APP=kolluk`)? Kolluk uygulaması kendi
/// kılavuzunu (kollukGuideSections), kendi PDF'ini ve kendi tanıtım videolarını gösterir.
const bool guideKolluk = AppFlavor.kolluk;

/// Rehber videoları.
class GuideVideo {
  static const base = 'https://github.com/emrgngr/netice/releases/download/sinav-rehber';

  /// Seslendirmesi olan diller (uygulamanın 15 dili).
  /// Netice Kolluk'un kılavuzu ve videoları yalnız Türkçedir (kullanıcı kararı 2026-12-16).
  static const languages = guideKolluk ? ['tr'] : ['tr', 'en', 'de', 'fr', 'ru', 'az', 'es', 'it', 'ar', 'zh', 'ja', 'pt', 'hi', 'id', 'ko'];

  /// Tüm uygulamayı baştan sona anlatan uzun video.
  static const full = 'rehber';

  /// 30 saniyelik tanıtım videosu (sosyal medya için).
  static const promo = '30sn';

  /// Netice Kolluk'un ~2,5 dakikalık tanıtımı (yalnız Kolluk uygulamasında).
  static const intro = 'tanitim';

  static bool get desktop => Platform.isWindows || Platform.isMacOS || Platform.isLinux;

  /// Uygulama içinde oynatılabilir mi (Linux'ta tarayıcıda açılır).
  static bool get inApp => !Platform.isLinux;

  /// Bilgisayarda önce indirilip dosyadan oynatılır (Windows oynatıcısı yönlendirmeli adresleri her zaman açamıyor).
  static bool get playFromFile => Platform.isWindows || Platform.isMacOS;

  static String defaultLang() => languages.contains(L10n.code) ? L10n.code : languages.length == 1 ? languages.first : 'en';

  /// [wide] verilmezse bilgisayarda yatay, telefonda dikey.
  /// Netice Kolluk'un bütün videoları kendisinindir (`kolluk_tr_...`); Netice Sınav'ın aynı adlı
  /// bölüm videoları (baslarken, ayarlar…) burada açılmaz.
  static String fileName(String lang, String id, [bool? wide]) =>
      '${guideKolluk ? 'kolluk' : 'sinav'}_${turkishOnly.contains(id) ? 'tr' : lang}_${id}_${(wide ?? desktop) ? 'yatay' : 'dikey'}.mp4';

  /// Netice Sınav'daki Netice Kolluk tanıtımı: yalnız Türkçe üretilir (sinav-rehber.yml).
  static const kollukTanitim = 'kolluk_tanitim';

  /// Yalnız Türkçe sürümü olan videolar; her dilde Türkçesi açılır.
  static const turkishOnly = {kollukTanitim};

  static String urlFor(String lang, String id, [bool? wide]) => '$base/${fileName(lang, id, wide)}';

  static Future<File> cacheFile(String lang, String id) async {
    final dir = Directory('${(await getApplicationSupportDirectory()).path}/rehber_videolari');
    await dir.create(recursive: true);
    return File('${dir.path}/${fileName(lang, id)}');
  }

  /// İndirilmiş, tam dosya varsa onu döndürür.
  static Future<File?> cached(String lang, String id) async {
    final f = await cacheFile(lang, id);
    return await f.exists() && await f.length() > 1024 ? f : null;
  }

  static final _inflight = <String, Future<File>>{};
  static final _listeners = <String, Set<void Function(double)>>{};

  /// Videoyu bu cihaza indirir ([onProgress] 0–1); indirilmişse yeniden indirmez.
  static Future<File> fetch(String lang, String id, {void Function(double)? onProgress}) {
    final key = urlFor(lang, id);
    if (onProgress != null) (_listeners[key] ??= {}).add(onProgress);
    return _inflight[key] ??= _fetch(urlFor(lang, id), () => cacheFile(lang, id), (p) {
      for (final l in [...?_listeners[key]]) {
        l(p);
      }
    }).whenComplete(() {
      _inflight.remove(key);
      _listeners.remove(key);
    });
  }

  /// Videoyu İndirilenler klasörüne (yoksa belgeler klasörüne) kopyalar; yolunu döndürür.
  static Future<String> saveToDownloads(String lang, String id) async {
    final src = await fetch(lang, id);
    final dir = await getDownloadsDirectory() ?? await getApplicationDocumentsDirectory();
    final out = await src.copy('${dir.path}${Platform.pathSeparator}Netice_${fileName(lang, id)}');
    return out.path;
  }

  /// GitHub adresi asıl dosyaya yönlendirir; bazı oynatıcılar (Windows) bunu
  /// izleyemediği için son adres önceden bulunur.
  static Future<Uri> directUrl(String lang, String id) => _direct(Uri.parse(urlFor(lang, id)));
}

/// Kılavuzun PDF'i (her uygulama dili için ayrı).
class GuidePdf {
  static String fileName(String lang) => guideKolluk ? 'Netice_Kolluk_Kilavuzu_$lang.pdf' : 'Netice_Sinav_Kilavuzu_$lang.pdf';
  static String urlFor(String lang) => '${GuideVideo.base}/${fileName(lang)}';

  /// PDF'i indirip cihazda saklar (yazdırmak ya da paylaşmak için).
  static Future<File> fetch(String lang, {void Function(double)? onProgress}) => _fetch(urlFor(lang), () async {
        final dir = Directory('${(await getApplicationSupportDirectory()).path}/kilavuz');
        await dir.create(recursive: true);
        return File('${dir.path}/${fileName(lang)}');
      }, onProgress ?? (_) {}, refresh: true);
}

Future<Uri> _direct(Uri url) async {
  final client = HttpClient();
  try {
    final req = await client.headUrl(url).timeout(const Duration(seconds: 15));
    req.followRedirects = false;
    final res = await req.close().timeout(const Duration(seconds: 15));
    await res.drain<void>();
    final loc = res.headers.value(HttpHeaders.locationHeader);
    return loc == null ? url : url.resolve(loc);
  } catch (_) {
    return url;
  } finally {
    client.close(force: true);
  }
}

/// [refresh]: varsa yine indirilir (PDF yenilenmiş olabilir); indirilemezse eldeki kullanılır.
Future<File> _fetch(String url, Future<File> Function() target, void Function(double) onProgress, {bool refresh = false}) async {
  final f = await target();
  final have = await f.exists() && await f.length() > 1024;
  if (have && !refresh) return f;
  final client = http.Client();
  final tmp = File('${f.path}.part');
  try {
    final res = await client.send(http.Request('GET', Uri.parse(url))).timeout(const Duration(seconds: 25));
    if (res.statusCode != 200) throw HttpException('${res.statusCode}');
    final total = res.contentLength ?? 0;
    final sink = tmp.openWrite();
    var got = 0;
    try {
      await for (final chunk in res.stream.timeout(const Duration(seconds: 30))) {
        sink.add(chunk);
        got += chunk.length;
        if (total > 0) onProgress(got / total);
      }
    } finally {
      await sink.close();
    }
    // Yarım kalan indirme kaydedilmez; yoksa dosya hiç açılmaz.
    if (total > 0 && got != total) throw const HttpException('eksik indirme');
    if (await f.exists()) await f.delete();
    return await tmp.rename(f.path);
  } catch (_) {
    try {
      if (await tmp.exists()) await tmp.delete();
    } catch (_) {}
    if (have) return f;
    rethrow;
  } finally {
    client.close();
  }
}
