// Tüm tutanakların boş (matbu) Word formları → build/kolluk_bos_formlar/
// flutter test tool/kolluk/bos_form_test.dart --dart-define=NETICE_APP=kolluk
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:netice_sinav/core/kolluk_tutanak.dart';

void main() {
  test('boş matbu formlar', () {
    final d = Directory('build/kolluk_bos_formlar')..createSync(recursive: true);
    for (final f in d.listSync()) {
      f.deleteSync(recursive: true);
    }
    const bos = '…………………………………………………';
    final hepsi = kollukTutanaklari();
    var i = 0;
    final liste = StringBuffer();
    for (final t in hepsi) {
      i++;
      final b = t.belge(const {}, kimlik: const {'kurum': bos, 'birim': bos});
      final no = i.toString().padLeft(2, '0');
      File('${d.path}/${no}_${b.dosyaAdi}.docx').writeAsBytesSync(b.docx());
      liste.writeln('$no\t${t.kategori}\t${t.ad}');
    }
    File('${d.path}/liste.tsv').writeAsStringSync(liste.toString());
    expect(i, hepsi.length);
  });
}
