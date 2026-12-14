// "Sınavlarımı düzenle" önizlemesi: flutter test tool/sinav_duzenle_onizleme_test.dart [--dart-define=DIL=de]
// → build/ekranlar/duzenle_*.png (telefon + bilgisayar, gündüz + gece).
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/l10n/l10n.dart';
import 'package:netice_sinav/ui/exam_editor.dart';
import 'package:netice_sinav/ui/shell.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts, shot;

const _dil = String.fromEnvironment('DIL', defaultValue: 'tr');

void main() {
  if (_dil != 'tr') {
    Map<String, String> load(String c) => (jsonDecode(File('assets/l10n/$c.json').readAsStringSync()) as Map).cast<String, String>();
    L10n.debugSet(_dil, {...load('en'), ...load(_dil)});
  }
  testWidgets('sınavlarımı düzenle önizleme', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    const tel = Size(390, 844);
    const telUzun = Size(390, 2700);
    const pc = Size(1366, 900);
    Future<void> settle() async {
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    Future<void> openEditor({bool search = false}) async {
      final ctx = tester.element(find.byType(Shell));
      ExamEditor.open(ctx, search: search);
      await settle();
    }

    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      await shot(tester, app(demoProgress(), night, const Shell()), telUzun, 'duzenle_ana_tel_$m');
      await shot(tester, app(demoProgress(), night, const Shell()), tel, 'duzenle_tel_$m', then: () => openEditor());
      await shot(tester, app(demoProgress(), night, const Shell()), tel, 'duzenle_tel_ara_$m', then: () async {
        await openEditor(search: true);
        await tester.enterText(find.byType(TextField).last, 'ielts');
        await settle();
      });
      await shot(tester, app(demoProgress(), night, const Shell()), tel, 'duzenle_tel_geri_al_$m', then: () async {
        await openEditor();
        await tester.tap(find.byIcon(Icons.remove_circle_outline_rounded).at(1));
        await settle();
      });
      await shot(tester, app(demoProgress(), night, const Shell()), pc, 'duzenle_pc_$m', then: () => openEditor());
    }
    debugDisableShadows = true;
  });
}
