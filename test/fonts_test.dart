import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/fonts.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/store.dart';
import 'package:netice/reports/pdf_documents.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('yazı tipi ve yazı boyutu kaydedilir, açılışta geri gelir', () async {
    final dir = Directory.systemTemp.createTempSync('yazi_tipi');
    final store = AppStore();
    await store.load(dir: dir);
    expect(store.uiFont, 'netice');
    expect(store.uiTextScale, 1.0);
    store.setUiFont('lora');
    store.setUiTextScale(1.18); // en yakın seçeneğe yuvarlanır
    store.setUiFont('bilinmeyen'); // geçersiz seçim yok sayılır
    store.setSchool(store.school.copyWith(fontFamily: 'andika', headerSize: 12));
    await store.save();
    final again = AppStore();
    await again.load(dir: dir);
    expect(again.uiFont, 'lora');
    expect(again.uiTextScale, 1.2);
    expect(again.school.fontFamily, 'andika');
    expect(again.school.headerSize, 12);
  });

  test('her yazı tipinin PDF dosyaları yüklenir', () async {
    for (final f in AppFont.all) {
      final theme = await pdfTheme(f.key);
      expect(theme.defaultTextStyle.font, isNotNull, reason: f.key);
    }
    expect(SchoolInfo.fontFamilies, AppFont.keys);
    expect(AppFont.of('yok').key, 'netice');
  });
}
