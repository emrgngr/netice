import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Açılış melodisi depoda durur ve uygulamayla paketlenir. 2026-12-26'da
/// derleme sırasında indirildiği adres kapanınca 1.0.35 melodisiz çıkmıştı.
void main() {
  test('açılış melodisi uygulama dosyalarında', () {
    final f = File('assets/sounds/acilis.mp3');
    expect(f.existsSync(), isTrue);
    expect(f.lengthSync(), greaterThan(20000));
  });
}
