import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/mevzuat_degisiklik.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/mevzuat_ui.dart';

void main() {
  final kaynak = jsonDecode(File('sinav/assets/mevzuat_degisiklik/degisiklikler.json').readAsStringSync()) as Map<String, dynamic>;

  test('yalnız Netice kayıtları, yeniden eskiye; bozuk kayıt atlanır', () {
    final l = mevzuatDegisiklikleriCoz(kaynak);
    expect(l, isNotEmpty);
    expect(l.length, lessThan((kaynak['degisiklikler'] as List).length));
    expect(l.every((d) => d.maddeler.isNotEmpty && d.kaynak.startsWith('https://www.mevzuat.gov.tr')), isTrue);
    expect(mevzuatDegisiklikleriCoz({'degisiklikler': [{'id': 'x', 'uygulamalar': ['netice']}, 5]}), isEmpty);
    expect(mevzuatDegisiklikleriCoz(null), isEmpty);
    // Kendiliğinden bulunan: yürürlük günü bilinmiyorsa görüldüğü gün.
    final o = mevzuatDegisiklikleriCoz({'degisiklikler': [{'id': 'oto', 'baslik': 'B', 'tespit': '2026-12-29', 'uygulamalar': ['netice']}]}).single;
    expect((o.yururluk, o.tarih), (null, DateTime(2026, 12, 29)));
  });

  testWidgets('kart çıkar, başlık değişikliğin sayfasını açar, okunan bir daha çıkmaz', (t) async {
    t.view.physicalSize = const Size(400, 1000);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    final yakin = jsonDecode(jsonEncode(kaynak)) as Map<String, dynamic>;
    final dun = DateTime.now().subtract(const Duration(days: 1)).toIso8601String().substring(0, 10);
    for (final d in yakin['degisiklikler'] as List) {
      (d as Map)['yururluk'] = dun;
    }
    MevzuatService.instance.debugSet(yakin);
    addTearDown(() => MevzuatService.instance.debugSet(null));
    final store = AppStore();
    await t.pumpWidget(StoreScope(store: store, child: const MaterialApp(home: Scaffold(body: SingleChildScrollView(child: MevzuatKarti())))));
    expect(L10n.code, 'tr');
    expect(find.text('Mevzuat değişti'), findsOneWidget);
    final ilk = MevzuatService.instance.liste.first;
    await t.tap(find.byKey(ValueKey('mevzuat-${ilk.id}')));
    await t.pumpAndSettle();
    expect(find.text('Mevzuat değişikliği'), findsOneWidget);
    expect(find.text('Şimdi'), findsWidgets);
    expect(t.takeException(), isNull);
    expect(store.mevzuatGorulen, {ilk.id});
    await t.pumpWidget(const SizedBox());
  });
}
