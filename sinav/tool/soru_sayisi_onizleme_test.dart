// Soru sayısı seçici önizlemesi → build/soru_sayisi/*.png
// flutter test tool/soru_sayisi_onizleme_test.dart [--dart-define=NETICE_APP=kolluk]
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/ui/soru_sayisi.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts, shot;

class _Ac extends StatefulWidget {
  const _Ac();
  @override
  State<_Ac> createState() => _AcState();
}

class _AcState extends State<_Ac> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => soruSayisiSor(context, title: 'Kolluk sınav provası', enFazla: 8254, varsayilan: 50, dakikaSoruBasi: 1.2));
  }

  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox.expand());
}

void main() {
  testWidgets('soru sayısı seçici', (tester) async {
    await tester.runAsync(loadFonts);
    for (final night in [false, true]) {
      await shot(tester, app(demoProgress(), night, const _Ac()), const Size(390, 844), '../soru_sayisi/tel_${night ? 'gece' : 'gunduz'}', then: () async {
        await tester.pumpAndSettle();
      });
    }
  });
}
