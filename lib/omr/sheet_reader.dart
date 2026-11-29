import 'dart:math' as math;
import 'dart:typed_data';

import 'package:image/image.dart' as img;

import '../core/models.dart';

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
  final f = _fit(g, r, s);
  if (f != null) return f >= _goodFit;
  return !_empty(r);
}

bool _better(GrayImage ga, OmrResult a, GrayImage gb, OmrResult b, ReadSpec s) {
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
