import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/font_downloads.dart';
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

  test('yazı tipi kütüphanesi listesi okunur; dil ve grup süzgeci', () async {
    final list = await FontCatalog.load();
    expect(list.length, greaterThan(1500));
    final cairo = AppFont.of('cairo');
    expect(cairo.supports('ar'), isTrue);
    expect(AppFont.of('hind').supports('hi'), isTrue);
    expect(AppFont.bundled.where((f) => f.supports('tr')).length, greaterThan(50));
    expect(list.where((f) => f.supports('ja')).length, greaterThan(20));
    expect(list.where((f) => f.supports('ko')).length, greaterThan(20));
    final g = AppFont.of('g:Noto Sans KR');
    expect(g.online, isTrue);
    expect(g.supports('ko'), isTrue);
    expect(AppFont.isValid('g:Noto Sans KR'), isTrue);
    // Benzersiz anahtarlar.
    expect(AppFont.keys.toSet().length, AppFont.keys.length);
  });

  test('indirilemeyen kütüphane yazı tipiyle rapor yine de üretilir', () async {
    FontDownloads.dir = Directory.systemTemp.createTempSync('indirilen');
    FontDownloads.allowNetwork = false;
    final theme = await pdfTheme('g:Bilinmeyen Yazı');
    expect(theme.defaultTextStyle.font, isNotNull);
  });
}
