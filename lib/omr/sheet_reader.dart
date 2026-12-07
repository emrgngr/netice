import 'dart:math' as math;
import 'dart:typed_data';

import 'package:image/image.dart' as img;

import '../core/models.dart';

import 'form_code.dart';
import 'form_layout.dart';
import 'kid_layout.dart';
import 'omr_reader.dart';
import 'rectify.dart';
import 'template.dart';

/// Bir sınavın kâğıtlarını okumak için gereken bilgi: Netice formu ya da
/// başka bir firmanın formu için şablon.
class ReadSpec {
  final int questions;
  final int choices;
  /// Kitapçık türü sayısı (1 = tek kitapçık).
  final int booklets;
  /// Öğrenci numarası hane sayısı (6 ya da 10).
  final int digits;
  final FormTemplate? template;

  /// Çocuk kitapçığının köşesindeki cevap kutusu.
  final bool kids;

  /// Formda kodlanan kimlik bilgileri (ad soyad, sınıf/şube, kimlik no).
  final IdFields ids;
  const ReadSpec(
      {required this.questions,
      required this.choices,
      this.booklets = 1,
      this.digits = 6,
      this.template,
      this.kids = false,
      this.ids = IdFields.none});

  KidLayout get kidLayout =>
      KidLayout(questionCount: questions.clamp(1, KidLayout.maxQuestions), choiceCount: choices.clamp(2, 5));

  /// Aynı yerleşimle mi okunur? Farklıysa bir sınavın kâğıdı ötekinin
  /// yapısıyla yanlış okunur (karışık ders PDF'leri).
  bool sameAs(ReadSpec o) =>
      questions == o.questions &&
      choices == o.choices &&
      booklets == o.booklets &&
      digits == o.digits &&
      kids == o.kids &&
      template?.id == o.template?.id &&
      ids == o.ids;

  /// Bu sınav çeyrek A4 kısa quiz formuyla da basılabilir mi?
  bool get allowsMini =>
      !kids && template == null && booklets == 1 && questions <= MiniFormLayout.maxQuestionsFor(digits);
}

/// Kâğıdı okur (Netice formu ya da şablon).
///
/// [fromFile]: görüntü bir dosyadan ya da taranmış PDF sayfasından geliyor.
/// Tarayıcıda yan konmuş kâğıt çoğu zaman dikey sayfaya sığdırılır (ya da
/// tersi): köşe kareleri uzun dikdörtgene döner ve bulunamaz. Bu durumda
/// sayfanın eni ile boyu yer değiştirilerek yeniden denenir; yön (90°, 180°,
/// 270°) okuyucuların kendisinde bulunur. Canlı kamera karelerinde gerekmez.
OmrResult readSheet(GrayImage g, ReadSpec s, {bool fromFile = false}) {
  if (!fromFile) return _readOnce(g, s);
  OmrResult? first;
  Object? error;
  StackTrace? stack;
  try {
    first = _readOnce(g, s);
    if (_trusted(g, first, s)) return first;
  } catch (e, st) {
    error = e;
    stack = st;
  }
  // Eni ile boyu yer değiştirilmiş (sıkıştırılmış yan tarama düzeltilmiş) sayfa.
  final swapped = _resize(g, g.height, g.width);
  try {
    final r = _readOnce(swapped, s);
    if (first == null || _better(swapped, r, g, first, s)) {
      final sx = g.width / swapped.width, sy = g.height / swapped.height;
      return _withMarkers(r, [for (final m in r.markers) Pt(m.x * sx, m.y * sy)]);
    }
  } catch (_) {}
  if (first != null) return first;
  Error.throwWithStackTrace(error!, stack!);
}

OmrResult _readOnce(GrayImage g, ReadSpec s) {
  if (s.kids) return KidReader(s.kidLayout).read(g);
  final t = s.template;
  if (t == null) {
    final layouts = _netice(s);
    if (layouts.length == 1) return OmrReader(layouts.first).read(g);
    return OmrReader.readAny(g, layouts);
  }
  return TemplateReader(t, questionCount: s.questions, choiceCount: s.choices).read(g);
}

FormLayout _a4(ReadSpec s, {bool ids = false}) => FormLayout(
    questionCount: s.questions,
    choiceCount: s.choices,
    booklets: s.booklets,
    digits: s.digits,
    ids: ids ? s.ids : IdFields.none);

/// Kimlik alanları kâğıda sığıyor mu (sığmıyorsa form klasik basılır)?
bool _idsFit(ReadSpec s) =>
    FormLayout.fittingIds(s.ids, questions: s.questions, digits: s.digits, booklets: s.booklets).any;

/// Bu sınavın kâğıdı olabilecek Netice form yerleşimleri. Kimlik bilgili
/// sınavda klasik form da denenir (alanlar sonradan seçildiyse eski basılmış
/// formlar okunmaya devam eder); okuyucu daire çemberlerinden hangisi
/// olduğunu anlar.
List<FormLayout> _netice(ReadSpec s) => [
      if (_idsFit(s)) _a4(s, ids: true),
      _a4(s),
      if (s.allowsMini) _mini(s),
    ];
FormLayout _mini(ReadSpec s) => MiniFormLayout(questionCount: s.questions, choiceCount: s.choices, digits: s.digits);

/// Netice formunda köşelerin forma uyumu; diğer formlarda ölçülmez.
double? _fit(GrayImage g, OmrResult r, ReadSpec s) {
  if (s.kids || s.template != null) return null;
  if (r.mini) return OmrReader(_mini(s)).fit(g, r.markers);
  return [for (final l in _netice(s).where((l) => !l.mini)) OmrReader(l).fit(g, r.markers)].reduce(math.max);
}

/// Hiçbir şey okunmamışsa (numara yok, tüm sorular boş) okuma şüphelidir.
bool _empty(OmrResult r) =>
    r.studentNumber == null && r.questions.every((q) => q.answer.state == MarkState.blank);

/// Bu okumaya güvenilir mi, yoksa yan tarama ihtimali de denensin mi?
bool _trusted(GrayImage g, OmrResult r, ReadSpec s) {
  // Makine kodu sağlamasıyla okunduysa köşeler ve yön doğrudur.
  if (r.code != null && !s.kids && s.template == null) return true;
  final f = _fit(g, r, s);
  if (f != null) return f >= _goodFit;
  return !_empty(r);
}

bool _better(GrayImage ga, OmrResult a, GrayImage gb, OmrResult b, ReadSpec s) {
  if ((a.code != null) != (b.code != null) && !s.kids && s.template == null) return a.code != null;
  final fa = _fit(ga, a, s), fb = _fit(gb, b, s);
  if (fa != null && fb != null) return fa > fb;
  return _empty(b) && !_empty(a);
}

/// Doğru köşelerde daire çemberleri boşluktan en az bu kadar (gri düzey) koyudur.
const _goodFit = 12.0;

GrayImage _resize(GrayImage g, int w, int h) {
  final out = Uint8List(w * h);
  final fx = g.width / w, fy = g.height / h;
  for (var y = 0; y < h; y++) {
    final sy = ((y + 0.5) * fy).floor().clamp(0, g.height - 1);
    final row = sy * g.width;
    for (var x = 0; x < w; x++) {
      final sx = ((x + 0.5) * fx).floor().clamp(0, g.width - 1);
      out[y * w + x] = g.data[row + sx];
    }
  }
  return GrayImage(w, h, out);
}

OmrResult _withMarkers(OmrResult r, List<Pt> markers) => OmrResult(
      questions: r.questions,
      studentNumber: r.studentNumber,
      markers: markers,
      code: r.code,
      booklet: r.booklet,
      bookletIssue: r.bookletIssue,
      numberPattern: r.numberPattern,
      mini: r.mini,
      name: r.name,
      otherNumbers: r.otherNumbers,
      fields: r.fields,
      nationalId: r.nationalId,
      group: r.group,
      idForm: r.idForm,
    );

/// Okunan kâğıdın düzleştirilmiş JPEG görüntüsü.
Uint8List sheetJpeg(GrayImage g, OmrResult r, ReadSpec s) {
  if (s.kids) return kidSheetJpeg(g, s.kidLayout, r.markers);
  final t = s.template;
  if (t == null) return rectifiedJpeg(g, r.markers);
  final im = rectifyPage(g, r.markers, aspect: t.aspect, width: 840);
  return Uint8List.fromList(img.encodeJpg(im.convert(numChannels: 3), quality: 72));
}

/// Karışık okumada başka bir sınavın okuma bilgisi: [code] o sınavın formdaki
/// makine kodu ([FormCode.examCodeOf]).
class AltSpec {
  final int code;
  final String examId;
  final ReadSpec spec;
  const AltSpec(this.code, this.examId, this.spec);
}

/// Karışık okuma: kâğıt önce [primary] yerleşimiyle okunur. Makine kodu
/// yerleşimi farklı başka bir sınavı ([alts]) gösteriyorsa kâğıt o sınavın
/// yerleşimiyle yeniden okunur. Böylece soru sayısı farklı derslerin
/// formları aynı PDF'te karışık okutulabilir (makine kodu şeridinin yeri
/// her formda aynıdır).
class MixedSpec {
  final int primaryCode;
  final ReadSpec primary;
  final List<AltSpec> alts;
  const MixedSpec(this.primaryCode, this.primary, [this.alts = const []]);
}

/// [MixedSpec] ile okur; kullanılan yerleşimi ve kâğıt başka sınavınsa o
/// sınavın kimliğini döndürür.
(OmrResult, ReadSpec, String?) readSheetMixed(GrayImage g, MixedSpec m, {bool fromFile = true}) {
  final r = readSheet(g, m.primary, fromFile: fromFile);
  final code = r.code;
  if (code == null || m.alts.isEmpty || code.examCode == m.primaryCode) return (r, m.primary, null);
  final alt = m.alts.where((a) => a.code == code.examCode).firstOrNull ??
      (code.resolve(m.primaryCode) != null ? null : m.alts.where((a) => code.resolve(a.code) != null).firstOrNull);
  if (alt == null) return (r, m.primary, null);
  return (readSheet(g, alt.spec, fromFile: fromFile), alt.spec, alt.examId);
}

/// Okunamayan sayfanın küçültülmüş JPEG görüntüsü (uzun kenar en çok
/// [maxSide]): öğretmen sonradan bakabilsin, yeniden okutabilsin.
Uint8List previewJpeg(GrayImage g, {int maxSide = 1600}) {
  final k = math.min(1.0, maxSide / math.max(g.width, g.height));
  final w = math.max(1, (g.width * k).round()), h = math.max(1, (g.height * k).round());
  final s = k < 1 ? _resize(g, w, h) : g;
  return grayJpeg(s, quality: 72);
}

/// Gri görüntünün JPEG'i. Tek kanallı görüntü JPEG'e üç kanal olarak yazılır
/// ve yalnız kırmızı kanalı dolar (görüntü kırmızı görünür): önce üç kanala
/// çevrilir.
Uint8List grayJpeg(GrayImage g, {int quality = 80}) {
  final im = img.Image.fromBytes(width: g.width, height: g.height, bytes: g.data.buffer, numChannels: 1);
  return Uint8List.fromList(img.encodeJpg(im.convert(numChannels: 3), quality: quality));
}

/// 1.0.15 ve öncesinde okunamayan kâğıtların görüntüsü yalnız kırmızı
/// kanalla kaydediliyordu: ekranda kırmızı görünüyor, yeniden okumada da
/// çok koyu kalıyordu. Böyle bir görüntüyse gri hâlini döndürür, değilse null.
GrayImage? redOnlyToGray(img.Image im) {
  if (im.numChannels < 3) return null;
  var bright = 0;
  final stepX = math.max(1, im.width ~/ 24), stepY = math.max(1, im.height ~/ 24);
  for (var y = 0; y < im.height; y += stepY) {
    for (var x = 0; x < im.width; x += stepX) {
      final p = im.getPixel(x, y);
      if (p.g > 24 || p.b > 24) return null;
      if (p.r > 120) bright++;
    }
  }
  if (bright < 20) return null;
  final out = Uint8List(im.width * im.height);
  var i = 0;
  for (final p in im) {
    out[i++] = p.r.toInt().clamp(0, 255);
  }
  return GrayImage(im.width, im.height, out);
}

/// Kırmızı kaydedilmiş görüntünün düzeltilmiş JPEG'i; düzeltme gerekmiyorsa null.
Uint8List? fixRedJpeg(Uint8List bytes) {
  final im = img.decodeImage(bytes);
  if (im == null) return null;
  final g = redOnlyToGray(im);
  return g == null ? null : grayJpeg(g, quality: 85);
}
