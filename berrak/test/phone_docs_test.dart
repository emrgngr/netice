import 'dart:io';

import 'package:berrak/core/history.dart';
import 'package:berrak/core/native.dart';
import 'package:berrak/core/phone_library.dart';
import 'package:berrak/ui/phone/phone_home.dart';
import 'package:berrak/ui/theme.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _Lib implements PhoneLibrary {
  final asked = <List<String>>[];
  var picks = <Doc>[];
  @override
  bool get recoverable => true;
  @override
  Future<DiskInfo?> disk() async => null;
  @override
  Future<List<Doc>> pickDocs() async => picks;
  @override
  Future<List<String>> removeDocs(List<String> ids) async {
    asked.add(ids);
    return ids.where((i) => i != 'inat').toList();
  }

  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('birleştirme: aynı dosya bir kez, büyükten küçüğe', () {
    final l = mergeDocs(const [Doc('a', 'a.pdf', 5), Doc('b', 'b.pdf', 9)], const [Doc('a', 'a.pdf', 5), Doc('c', 'c.pdf', 7)]);
    expect([for (final d in l) d.id], ['b', 'c', 'a']);
  });

  test('telefondan gelen bilgi doğru okunur, silme listesi aynen gider', () async {
    const ch = MethodChannel('netice/cihaz');
    final calls = <MethodCall>[];
    final m = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    m.setMockMethodCallHandler(ch, (c) async {
      calls.add(c);
      return c.method == 'belgeSec'
          ? [{'id': 'content://x/1', 'name': 'Ders.PDF', 'size': 12, 'at': 0, 'canDelete': false}]
          : ['content://x/1'];
    });
    addTearDown(() => m.setMockMethodCallHandler(ch, null));
    final d = (await RealPhoneLibrary().pickDocs()).single;
    expect((d.ext, d.size, d.at, d.canDelete), ('pdf', 12, null, false));
    expect(await RealPhoneLibrary().removeDocs([d.id]), [d.id]);
    expect(calls.last.arguments, [d.id]);
  });

  testWidgets('onaysız silinmez; silinemeyen dosya listede kalır ve sayılmaz', (t) async {
    t.view
      ..physicalSize = const Size(412, 2600)
      ..devicePixelRatio = 1;
    addTearDown(t.view.reset);
    final lib = _Lib()
      ..picks = const [Doc('k', 'küçük.pdf', 1 << 20), Doc('inat', 'inat.pdf', 2 << 20), Doc('kilit', 'kilit.pdf', 3 << 20, canDelete: false)];
    final store = Store(Directory.systemTemp.createTempSync('berrak_belge').path);
    await t.pumpWidget(MaterialApp(theme: theme(C.day), home: PhoneHome(store: store, library: lib)));
    await t.pump();
    await t.tap(find.text('Belgeler'));
    await t.pumpAndSettle();
    expect(find.text('2 öğe'), findsOneWidget);
    await t.tap(find.text('Sil'));
    await t.pumpAndSettle();
    await t.tap(find.text('Vazgeç'));
    await t.pumpAndSettle();
    expect(lib.asked, isEmpty);
    await t.tap(find.text('Sil'));
    await t.pumpAndSettle();
    await t.tap(find.text('Kalıcı sil'));
    await t.pump(const Duration(seconds: 1));
    expect(lib.asked.single, unorderedEquals(['k', 'inat']));
    expect(find.text('küçük.pdf'), findsNothing);
    expect(find.text('inat.pdf'), findsOneWidget);
    await t.tap(find.byTooltip('Geri'));
    await t.pumpAndSettle();
    expect((store.history.single.count, store.history.single.size), (1, 1 << 20));
  });
}
