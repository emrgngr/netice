import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:netice/omr/form_layout.dart';
import 'package:netice/omr/form_raster.dart';
import 'package:netice/omr/omr_reader.dart';
import 'package:netice/omr/scan_diagnosis.dart';

void main() {
  final layout = FormLayout(questionCount: 30, choiceCount: 5);
  img.Image form() => FormRaster(layout).render(answers: {0: [1]}, studentNumber: '001042');
  const corners = 'Kâğıdın dört köşesindeki siyah kareler bulunamadı. Kâğıdın tamamı görünecek şekilde biraz uzaklaştırın.';

  ScanCause dx(img.Image im) {
    final g = GrayImage.fromImage(im);
    return ScanDiagnosis.diagnose(g, corners);
  }

  test('düzgün tarama: okuyucunun nedeni kalır', () => expect(dx(form()), ScanCause.cornersMissing));
  test('köşesi kesik tarama', () {
    final im = form();
    expect(dx(img.copyCrop(im, x: 120, y: 0, width: im.width - 120, height: im.height)), ScanCause.cornersMissing);
  });
  test('boş sayfa', () {
    final im = img.Image(width: 1240, height: 1754, numChannels: 3);
    img.fill(im, color: img.ColorRgb8(250, 250, 248));
    expect(dx(im), ScanCause.blank);
  });
  test('düşük çözünürlük', () => expect(dx(img.copyResize(form(), width: 500)), ScanCause.lowRes));
  test('karanlık', () => expect(dx(img.adjustColor(form(), brightness: 0.2)), ScanCause.tooDark));
  test('soluk', () {
    final im = form();
    // Siyahlar açık griye: düşük karşıtlıklı fotokopi.
    for (final p in im) {
      final v = 170 + (p.r.toInt() * 85 ~/ 255);
      p
        ..r = v
        ..g = v
        ..b = v;
    }
    expect(dx(im), ScanCause.faint);
  });
  test('bulanık', () => expect(dx(img.gaussianBlur(form(), radius: 30)), ScanCause.blurry));
  test('dosya hatası', () => expect(ScanCause.fromReason('Görüntü açılamadı.'), ScanCause.fileError));
  test('eski kayıt: addan', () {
    expect(ScanCause.from(null, corners), ScanCause.cornersMissing);
    expect(ScanCause.from('glare', corners), ScanCause.glare);
  });
  test('rapor: kesik köşeler ve ölçülen değer', () {
    final im = form();
    final cut = img.copyCrop(im, x: 160, y: 0, width: im.width - 160, height: im.height);
    final r = ScanDiagnosis.report(GrayImage.fromImage(cut), primary: ScanCause.cornersMissing);
    expect(r.corners, [false, true, true, false]);
    expect(r.evidenceOf(ScanCause.cornersMissing)!.$2, [2]);
    final full = ScanDiagnosis.report(GrayImage.fromImage(im), primary: ScanCause.cornersUnclear);
    expect(full.corners, [true, true, true, true]);
  });
  test('rapor: düşük çözünürlükte boyut kanıtı, doğrulanmayan ölçüm gösterilmez', () {
    final r = ScanDiagnosis.report(GrayImage.fromImage(img.copyResize(form(), width: 500)), primary: ScanCause.lowRes);
    expect(r.evidenceOf(ScanCause.lowRes)!.$2.first, 500);
    expect(r.evidenceOf(ScanCause.blurry), isNull);
  });
  test('rapor: boş sayfada köşe ve ek kusur yok', () {
    final im = img.Image(width: 1240, height: 1754, numChannels: 3);
    img.fill(im, color: img.ColorRgb8(250, 250, 248));
    final r = ScanDiagnosis.report(GrayImage.fromImage(im));
    expect(r.cause, ScanCause.blank);
    expect(r.also, isEmpty);
    expect(r.corners, isNull);
  });
}
