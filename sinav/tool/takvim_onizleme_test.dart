// Resmî takvim önizlemesi: flutter test tool/takvim_onizleme_test.dart [--dart-define=DIL=de]
// ignore_for_file: invalid_use_of_visible_for_testing_member
// → build/ekranlar/takvim_*.png (telefon + bilgisayar, gündüz + gece).
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/official_calendar.dart';
import 'package:netice_sinav/l10n/l10n.dart';
import 'package:netice_sinav/ui/calendar_screen.dart';
import 'package:netice_sinav/ui/shell.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts, shot;

const _dil = String.fromEnvironment('DIL', defaultValue: 'tr');

void main() {
  if (_dil != 'tr') {
    Map<String, String> load(String c) => (jsonDecode(File('assets/l10n/$c.json').readAsStringSync()) as Map).cast<String, String>();
    L10n.debugSet(_dil, {...load('en'), ...load(_dil)});
  }
  testWidgets('resmî takvim önizleme', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    final cal = OfficialCalendar.instance;
    cal.debugSet({'kpss_lisans': OfficialDate(name: 'KPSS', date: DateTime(2027, 9, 12), applyStart: DateTime(2027, 7, 8), applyEnd: DateTime(2027, 7, 19))}, version: 1);
    cal.dismiss();
    cal.debugApplyOther(jsonDecode(File('../tool/takvim/_onizleme_resmi.json').readAsStringSync()) as Map);
    final p = demoProgress();
    for (final id in ['lgs', 'ielts_academic', 'ru_ege']) {
      p.addExam(id);
    }
    const tel = Size(390, 2400);
    const pc = Size(1366, 1500);
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      await shot(tester, app(p, night, const CalendarScreen()), tel, 'takvim_tel_$m');
      await shot(tester, app(p, night, const CalendarScreen()), pc, 'takvim_pc_$m');
      await shot(tester, app(p, night, const Shell()), const Size(390, 900), 'takvim_kart_$m');
    }
    debugDisableShadows = true;
  });
}
