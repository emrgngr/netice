// Mağaza görselleri için tablet ekranları: flutter test tool/magaza/tablet_test.dart --dart-define=CIKTI=/tmp/mg
import 'dart:io';

import 'package:berrak/core/history.dart';
import 'package:berrak/ui/phone/phone_home.dart';
import 'package:berrak/ui/widgets.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../onizleme_test.dart' show FakeLibrary, fonts, reach, shoot, show;

void main() {
  setUpAll(fonts);
  testWidgets('tablet', (t) async {
    final store = Store(Directory.systemTemp.createTempSync('berrak_tab').path)..prefs.theme = 'gunduz';
    await show(t, const Size(820, 1090), store.prefs, PhoneHome(store: store, library: FakeLibrary()));
    await t.tap(find.byType(GoldButton));
    await t.pump();
    await t.pump();
    await shoot(t, 'tab_sonuc');
    for (final (n, title) in [('benzer', 'Benzer fotoğraflar'), ('video', 'Büyük videolar'), ('kaydir', 'Kaydırarak ayıkla'), ('ayni', 'Aynı fotoğraflar'), ('bulanik', 'Bulanık fotoğraflar')]) {
      await reach(t, title);
      await t.tap(find.text(title));
      await t.pump();
      await t.pump(const Duration(seconds: 1));
      if (n == 'video') await t.tap(find.text('Hepsi'));
      await shoot(t, 'tab_$n');
      await t.tap(find.byTooltip('Geri'));
      await t.pump();
      await t.pump(const Duration(seconds: 1));
    }
  });
}
