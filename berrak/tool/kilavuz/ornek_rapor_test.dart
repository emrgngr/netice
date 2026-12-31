// Kılavuzdaki örnek rapor: flutter test tool/kilavuz/ornek_rapor_test.dart → build/ornek_rapor.pdf
import 'dart:io';

import 'package:berrak/core/report.dart';
import 'package:flutter_test/flutter_test.dart';

import '../onizleme_test.dart' show desktop;

void main() {
  testWidgets('rapor', (t) async {
    await t.runAsync(() async {
      final s = desktop();
      final from = DateTime.now().subtract(const Duration(days: 29));
      File('build/ornek_rapor.pdf').writeAsBytesSync(await buildReport(s.prefs, s.store.history, from, s.disks));
    });
  });
}
