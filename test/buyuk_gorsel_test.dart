import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:netice/bank/ai_questions.dart';
import 'package:netice/core/image_shrink.dart';
import 'package:netice/ui/bank/image_tools.dart';

/// Büyük fotoğraflar (logo, görsel kesme, YZ'ye gönderme) telefonun
/// çözücüsüyle küçültülerek açılır; tam boyut açılınca "Out of Memory".
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Uint8List photo;
  setUpAll(() {
    photo = Uint8List.fromList(img.encodeJpg(img.Image(width: 4000, height: 3000)..clear(img.ColorRgb8(30, 120, 200)), quality: 70));
  });

  testWidgets('büyük fotoğraf istenen boyutta açılır', (tester) async {
    await tester.runAsync(() async {
      final im = await decodeScaled(photo, 800);
      expect(im, isNotNull);
      expect(im!.width, 800);
      expect(im.height, 600);
      im.dispose();

      final png = await shrinkToPng(photo, 800);
      final d = img.decodePng(png!)!;
      expect((d.width, d.height), (800, 600));

      final small = await decodeScaledImage(Uint8List.fromList(img.encodePng(img.Image(width: 120, height: 90))), 800);
      expect((small!.width, small.height), (120, 90));

      expect(await decodeScaled(Uint8List.fromList([1, 2, 3, 4]), 800), isNull);
    });
  });

  testWidgets('görsel kesme ve YZ küçültmesi büyük fotoğrafta çalışır', (tester) async {
    await tester.runAsync(() async {
      final cut = img.decodeJpg(await cropBytes(photo, null))!;
      expect(cut.width, 1600);
      expect(cut.height, 1200);
      final ai = await shrinkAllForAi([photo]);
      expect(ai.single, isNotEmpty);
    });
  });
}
