import 'dart:math' as math;
import 'dart:typed_data';

import 'frame_quality.dart';
import 'omr_reader.dart';

/// Okunamayan sayfanın asıl nedeni. Okuyucunun hata metni yalnız formun
/// hangi bölgesinin bulunamadığını söyler ("köşe kareleri bulunamadı");
/// bu tür görüntünün kendisine bakarak nedenini ve çözümünü verir.
enum ScanCause {
  /// Sayfa boş (ya da neredeyse boş): arka yüz, ayraç sayfası.
  blank,

  /// Çözünürlük çok düşük: işaretler ayırt edilemiyor.
  lowRes,

  /// Görüntü çok karanlık.
  tooDark,

  /// Görüntü çok soluk: siyah kareler gri görünüyor (açık fotokopi, düşük toner).
  faint,

  /// Işık yansıması / parlama.
  glare,

  /// Bulanık (odak yok, el titremesi, sallanan kâğıt).
  blurry,

  /// Köşe karelerinden en az biri görünmüyor: kenar kesik, katlanmış,
  /// üstü kapalı ya da sayfa optik form değil.
  cornersMissing,

  /// Köşe kareleri seçilemedi: kâğıt çerçeveye tam girmemiş ya da çok eğri.
  cornersUnclear,

  /// Fotoğrafta kâğıt zeminden ayrılamadı.
  noPaper,

  /// Çocuk formunun köşedeki cevap kutusu bulunamadı.
  answerBox,

  /// Dosya açılamadı ya da bozuk.
  fileError,

  /// Diğer (beklenmeyen hata).
  other;

  /// Kayıtlı ad ya da okuyucunun hata metninden (eski kayıtlar için).
  static ScanCause from(String? name, String reason) {
    for (final c in values) {
      if (c.name == name) return c;
    }
    return fromReason(reason);
  }

  /// Okuyucunun (Türkçe kaynak) hata metninden kaba neden.
  static ScanCause fromReason(String raw) {
    if (raw.startsWith('Cevap kutusu')) return answerBox;
    if (raw.startsWith('Kâğıt bulunamadı')) return noPaper;
    if (raw.startsWith('Kâğıdın dört köşesindeki')) return cornersMissing;
    if (raw.contains('köşe')) return cornersUnclear;
    if (raw.contains('açılamadı') || raw.contains('decode') || raw.contains('Format')) return fileError;
    return other;
  }

  /// Kısa başlık (Türkçe kaynak; ekranda çevrilir).
  String get title => switch (this) {
        blank => 'Sayfa boş görünüyor',
        lowRes => 'Görüntü çözünürlüğü çok düşük',
        tooDark => 'Görüntü çok karanlık',
        faint => 'Görüntü çok soluk',
        glare => 'Kâğıtta ışık yansıması var',
        blurry => 'Görüntü bulanık',
        cornersMissing => 'Köşe kareleri görünmüyor',
        cornersUnclear => 'Kâğıt çerçeveye tam girmemiş',
        noPaper => 'Kâğıt zeminden ayırt edilemedi',
        answerBox => 'Köşedeki cevap kutusu bulunamadı',
        fileError => 'Dosya açılamadı',
        other => 'Okunamadı',
      };

  /// Neden böyle olduğu (Türkçe kaynak).
  String get why => switch (this) {
        blank => 'Sayfada neredeyse hiç işaret yok. Kâğıdın arka yüzü, boş bir ayraç sayfası ya da kapağı kapalı bırakılmış bir tarayıcı olabilir.',
        lowRes => 'Görüntü çok küçük; cevap baloncukları birkaç pikselden oluşuyor ve birbirinden ayrılamıyor.',
        tooDark => 'Görüntünün genel ışığı çok az; siyah kareler ve işaretler kâğıttan ayrılamıyor.',
        faint => 'En koyu yerler bile açık gri; köşedeki siyah kareler ve kurşun kalem işaretleri seçilemiyor. Açık ayarlı fotokopi ya da tonerin azalması buna yol açar.',
        glare => 'Kâğıdın bir bölümü ışığı yansıtıp bembeyaz görünüyor; o bölgedeki kareler ve işaretler kayboluyor.',
        blurry => 'Kenarlar keskin değil; odaklanmadan çekilmiş, telefon ya da kâğıt kımıldamış olabilir.',
        cornersMissing => 'Formun dört köşesindeki siyah karelerden en az biri görüntüde yok. Kâğıdın kenarı kesik taranmış, köşesi katlanmış, üstü bir şeyle kapanmış ya da bu sayfa optik form değil (soru kitapçığı, kapak sayfası).',
        cornersUnclear => 'Köşe kareleri bulundu ama birbirinden ayrılamadı; kâğıdın tamamı görüntüye girmemiş ya da kâğıt çok eğri duruyor.',
        noPaper => 'Fotoğrafta kâğıdın kenarları bulunamadı; zemin kâğıtla aynı renkte ya da kâğıt fotoğrafın küçük bir bölümünde.',
        answerBox => 'Sayfanın köşesindeki küçük cevap kutusunun dört siyah karesi bulunamadı.',
        fileError => 'Dosya bozuk ya da desteklenmeyen bir biçimde.',
        other => 'Okuma sırasında beklenmeyen bir sorun oldu.',
      };

  /// Ne yapılmalı (Türkçe kaynak).
  List<String> get fixes => switch (this) {
        blank => [
            'Bu sayfa optik form değilse silebilirsiniz.',
            'Tarayıcıda çift taraflı tarama açıksa tek tarafa alın.',
            'Kâğıdın doğru yüzünün tarandığından emin olun.',
          ],
        lowRes => [
            'Tarayıcıda en az 200 dpi (tercihen 300 dpi) seçin.',
            'Fotoğraf çekiyorsanız kâğıda yaklaşın, kâğıt ekranın çoğunu kaplasın.',
            'Mesajlaşma uygulamasıyla gönderilen fotoğraflar küçültülür; özgün dosyayı kullanın.',
          ],
        tooDark => [
            'Daha aydınlık bir yerde çekin ya da telefonun fenerini açın.',
            'Tarayıcıda parlaklığı artırın ya da "Otomatik" ayarı seçin.',
          ],
        faint => [
            'Tarayıcıda karşıtlığı (kontrast) artırın, renk ayarını "Gri tonlamalı" seçin.',
            'Fotokopi makinesini daha koyu ayara alın ya da yeni tonerle yeniden çoğaltın.',
            'Öğrencilerden işaretleri koyu kurşun kalemle (2B) doldurmalarını isteyin.',
          ],
        glare => [
            'Telefonu biraz eğin ya da ışığın tam üstten gelmediği bir yerde çekin.',
            'Parlak kâğıt yerine mat kâğıt kullanın.',
          ],
        blurry => [
            'Telefonu sabit tutun, ekrana dokunarak kâğıda odaklanın.',
            'Kâğıdı düz bir zemine koyun.',
            'Tarayıcıda kâğıdın camla tam temas ettiğinden emin olun.',
          ],
        cornersMissing => [
            'Kâğıdı tarayıcıya dört köşesi de içeride kalacak şekilde düz yerleştirin.',
            'Katlanmış köşeyi düzeltip yeniden tarayın.',
            'Sayfa optik form değilse (soru kitapçığı, kapak) silebilirsiniz.',
          ],
        cornersUnclear => [
            'Kâğıdın tamamı görünecek şekilde biraz uzaklaşın.',
            'Kâğıdı tarayıcıya düz ve kenara yaslı yerleştirin.',
          ],
        noPaper => [
            'Kâğıdı koyu renkli düz bir zemine koyun.',
            'Kâğıt fotoğrafın çoğunu kaplasın.',
          ],
        answerBox => [
            'Köşedeki cevap kutusunu dört siyah karesi görünecek şekilde yakından çekin.',
          ],
        fileError => [
            'Dosyayı yeniden kaydedip ya da yeniden tarayıp okutun.',
            'PDF, JPG ya da PNG biçimini kullanın.',
          ],
        other => [
            'Kâğıdı yeniden tarayıp okutun.',
          ],
      };
}

/// Okunamayan görüntünün ölçümleri (test için dışa açık).
class ScanStats {
  final int width, height;
  final double mean;

  /// En koyu %0,2'lik kesimin parlaklığı (0–255).
  final int darkest;

  /// Kâğıttan belirgin koyu piksellerin oranı.
  final double inkRatio;
  final double glare;
  final double sharpness;
  const ScanStats({
    required this.width,
    required this.height,
    required this.mean,
    required this.darkest,
    required this.inkRatio,
    required this.glare,
    required this.sharpness,
  });

  @override
  String toString() => '${width}x$height mean=${mean.toStringAsFixed(0)} darkest=$darkest '
      'ink=${(inkRatio * 100).toStringAsFixed(2)}% glare=${(glare * 100).toStringAsFixed(1)}% '
      'sharp=${sharpness.toStringAsFixed(3)}';
}

class ScanDiagnosis {
  /// Kısa kenarı bundan küçük görüntü yetersiz (A4 için ≈ 85 dpi).
  static const minSide = 700;
  static const darkMean = 60.0;
  static const faintDarkest = 150;
  static const blankInk = 0.002;
  static const minSharpness = 0.25;

  static ScanStats measure(GrayImage g) {
    final q = FrameQuality.measure(g);
    // ~800 piksele küçült: büyük taramalarda da hızlı.
    final f = math.max(1, (math.max(g.width, g.height) / 800).ceil());
    final w = g.width ~/ f, h = g.height ~/ f;
    final small = Uint8List(w * h);
    for (var y = 0; y < h; y++) {
      for (var x = 0; x < w; x++) {
        var s = 0;
        for (var dy = 0; dy < f; dy++) {
          final row = (y * f + dy) * g.width + x * f;
          for (var dx = 0; dx < f; dx++) {
            s += g.data[row + dx];
          }
        }
        small[y * w + x] = s ~/ (f * f);
      }
    }
    final hist = List<int>.filled(256, 0);
    for (final v in small) {
      hist[v]++;
    }
    final n = small.length;
    int pct(double p) {
      var acc = 0;
      for (var v = 0; v < 256; v++) {
        acc += hist[v];
        if (acc >= n * p) return v;
      }
      return 255;
    }

    final darkest = pct(0.002);
    final paper = pct(0.5);
    var ink = 0;
    for (var v = 0; v < 256; v++) {
      if (v < paper - 60) ink += hist[v];
    }
    // Netlik: en güçlü kenarlardaki eğimin mürekkep–kâğıt farkına oranı.
    // Sayfanın çoğu boş olduğundan yalnız en güçlü %0,1'lik kenarlara bakılır.
    final grads = List<int>.filled(256, 0);
    var gn = 0;
    for (var y = 1; y < h - 1; y++) {
      for (var x = 1; x < w - 1; x++) {
        final i = y * w + x;
        final gx = (small[i + 1] - small[i - 1]).abs();
        final gy = (small[i + w] - small[i - w]).abs();
        grads[math.max(gx, gy)]++;
        gn++;
      }
    }
    var acc = 0, top = 0;
    for (var v = 255; v >= 0; v--) {
      acc += grads[v];
      if (acc >= gn * 0.001) {
        top = v;
        break;
      }
    }
    return ScanStats(
      width: g.width,
      height: g.height,
      mean: q.mean,
      darkest: darkest,
      inkRatio: n == 0 ? 0 : ink / n,
      glare: q.glare,
      sharpness: top / math.max(30, paper - darkest),
    );
  }

  /// Okunamayan görüntünün asıl nedeni. [reason] okuyucunun hata metnidir;
  /// görüntüde belirgin bir kusur yoksa ondan çıkarılır.
  static ScanCause diagnose(GrayImage g, String reason) {
    final base = ScanCause.fromReason(reason);
    if (base == ScanCause.fileError) return base;
    final s = measure(g);
    return decide(s, base);
  }

  /// Görüntüde bulunan bütün kusurlar, [decide] ile aynı sırada.
  static List<ScanCause> issues(ScanStats s) => [
        if (s.inkRatio < blankInk && s.mean - s.darkest < 40) ScanCause.blank,
        if (math.min(s.width, s.height) < minSide) ScanCause.lowRes,
        if (s.mean < darkMean) ScanCause.tooDark,
        if (s.darkest > faintDarkest) ScanCause.faint,
        if (s.glare > FrameQuality.glareFraction) ScanCause.glare,
        if (s.sharpness < minSharpness) ScanCause.blurry,
      ];

  /// Ayrıntılı rapor: [primary] kayıtlı asıl nedendir (yoksa görüntüden bulunur).
  static ScanReport report(GrayImage g, {ScanCause? primary, String reason = ''}) {
    final s = measure(g);
    final found = issues(s);
    final cause = primary ?? decide(s, ScanCause.fromReason(reason));
    // Boş sayfada öteki ölçümler anlamsızdır.
    final also = cause == ScanCause.blank ? const <ScanCause>[] : [for (final c in found) if (c != cause && c != ScanCause.blank) c];
    List<bool>? corners;
    if (cause != ScanCause.blank && cause != ScanCause.fileError && cause != ScanCause.answerBox) {
      try {
        corners = cornersSeen(g);
      } catch (_) {}
    }
    return ScanReport(cause: cause, also: also, stats: s, corners: corners);
  }

  /// Formun dört köşe karesinden hangileri görüntüde var: sol üst, sağ üst,
  /// sağ alt, sol alt. Her görüntü köşesinin yakınında (kenarların %35'i
  /// içinde) büyük, kare biçimli koyu bir leke aranır.
  static List<bool> cornersSeen(GrayImage g) {
    final cands = [
      ...OmrReader.markerCandidates(g, adaptive: false),
      ...OmrReader.markerCandidates(g, adaptive: true),
    ];
    if (cands.isEmpty) return const [false, false, false, false];
    // Köşe kareleri formdaki en büyük karelerdir; küçük lekeler sayılmaz.
    final big = cands.map((c) => c.area).reduce(math.max);
    final w = g.width.toDouble(), h = g.height.toDouble();
    bool near(double cx, double cy) => cands.any((c) =>
        c.area >= big * 0.35 && (c.center.x - cx).abs() < w * 0.35 && (c.center.y - cy).abs() < h * 0.35);
    return [near(0, 0), near(w, 0), near(w, h), near(0, h)];
  }

  static ScanCause decide(ScanStats s, ScanCause base) {
    if (s.inkRatio < blankInk && s.mean - s.darkest < 40) return ScanCause.blank;
    if (math.min(s.width, s.height) < minSide) return ScanCause.lowRes;
    if (s.mean < darkMean) return ScanCause.tooDark;
    if (s.darkest > faintDarkest) return ScanCause.faint;
    if (s.glare > FrameQuality.glareFraction) return ScanCause.glare;
    if (s.sharpness < minSharpness) return ScanCause.blurry;
    return base;
  }
}

/// Okunamayan sayfanın ayrıntılı raporu: görüntüde bulunan bütün kusurlar
/// (en önemlisi önce), ölçümler ve formun dört köşe karesinden hangilerinin
/// görüldüğü. Okunamayan kâğıt ekranında nedeni kanıtıyla göstermek için.
class ScanReport {
  final ScanCause cause;

  /// Asıl nedene ek olarak görüntüde fark edilen öteki kusurlar.
  final List<ScanCause> also;
  final ScanStats stats;

  /// Köşe kareleri: sol üst, sağ üst, sağ alt, sol alt (null = bakılamadı).
  final List<bool>? corners;
  const ScanReport({required this.cause, required this.also, required this.stats, this.corners});

  /// Görülmeyen köşe sayısı.
  int get missingCorners => corners == null ? 0 : corners!.where((c) => !c).length;

  /// Asıl nedenin ölçümle kanıtı (Türkçe kaynak ve değerleri; ekranda çevrilir).
  /// Ölçümle gösterilemeyen nedenlerde null.
  (String, List<Object>)? evidenceOf(ScanCause c) {
    final s = stats;
    // Saklanan görüntü küçültülmüş olabilir: ölçüm kayıtlı nedeni artık
    // doğrulamıyorsa yanıltıcı bir sayı gösterilmez.
    const measured = {
      ScanCause.blank, ScanCause.lowRes, ScanCause.tooDark, ScanCause.faint, ScanCause.glare, ScanCause.blurry
    };
    if (measured.contains(c) && !ScanDiagnosis.issues(s).contains(c)) return null;
    return switch (c) {
      ScanCause.lowRes => (
          'Görüntü {0} × {1} piksel; okunabilmesi için kısa kenarı en az {2} piksel olmalı.',
          [s.width, s.height, ScanDiagnosis.minSide]
        ),
      ScanCause.tooDark => (
          'Ortalama parlaklık %{0}; en az %{1} olmalı.',
          [(s.mean / 255 * 100).round(), (ScanDiagnosis.darkMean / 255 * 100).round()]
        ),
      ScanCause.faint => (
          'En koyu yerlerin koyuluğu %{0}; siyah kareler için en az %{1} olmalı.',
          [((255 - s.darkest) / 255 * 100).round(), ((255 - ScanDiagnosis.faintDarkest) / 255 * 100).round()]
        ),
      ScanCause.glare => (
          'Sayfanın %{0} kadarı ışık yansımasından bembeyaz.',
          [(s.glare * 100).toStringAsFixed(s.glare < 0.1 ? 1 : 0)]
        ),
      ScanCause.blurry => (
          'Netlik %{0}; okunabilmesi için en az %{1} olmalı.',
          [(s.sharpness * 100).round().clamp(0, 100), (ScanDiagnosis.minSharpness * 100).round()]
        ),
      ScanCause.blank => ('Sayfada işaret oranı %{0}; neredeyse hiç işaret yok.', [(s.inkRatio * 100).toStringAsFixed(2)]),
      ScanCause.cornersMissing || ScanCause.cornersUnclear when corners != null && missingCorners > 0 => (
          '4 köşe karesinden {0} tanesi görüntüde bulunamadı.',
          [missingCorners]
        ),
      _ => null,
    };
  }
}

/// Görülmeyen köşelerin adları (Türkçe kaynak): sol üst, sağ üst, sağ alt, sol alt.
const cornerNames = ['Sol üst köşe', 'Sağ üst köşe', 'Sağ alt köşe', 'Sol alt köşe'];
