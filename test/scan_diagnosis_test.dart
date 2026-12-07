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
}
