// Belgelerin altındaki mağaza rozetlerinin önizlemesi (tüm örnek belgeler):
//   flutter test tool/rozet_onizleme_test.dart --dart-define=LANGS=tr,en --dart-define=STYLES=line,box,band
// Çıktı: build/rozet-onizleme/<dil>/<görünüm>/<belge>.pdf (+ rapor.docx, kitapcik.docx).
// PNG için: pdftoppm -r 80 -png -f 1 -l 1 <pdf> <ad>
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/doc_badges.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/reports/booklet_docx.dart';
import 'package:netice/reports/brand_footer.dart';
import 'package:netice/reports/report_docx.dart';
import 'package:netice/ui/sample_reports.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const langs = String.fromEnvironment('LANGS', defaultValue: 'tr');
  const styles = String.fromEnvironment('STYLES', defaultValue: 'line');
  const only = String.fromEnvironment('ONLY');
  const extra = String.fromEnvironment('PREFS'); // ör. size=large;pages=last;qr=0;upcoming=hide

  testWidgets('rozet önizleme', (t) async {
    final failed = <String>[];
    await t.runAsync(() async {
      for (final lang in langs.split(',').where((s) => s.isNotEmpty)) {
        L10n.use(lang);
        await BrandAssets.load();
        final d = SampleData.create();
        for (final style in styles.split(',').where((s) => s.isNotEmpty)) {
          var p = DocBadgePrefs(style: style);
          for (final kv in extra.split(';').where((s) => s.contains('='))) {
            final [k, v] = kv.split('=');
            p = switch (k) {
              'size' => p.copyWith(size: v),
              'pages' => p.copyWith(pages: v),
              'qr' => p.copyWith(qr: v == '1'),
              'slogan' => p.copyWith(slogan: v == '1'),
              'upcoming' => p.copyWith(upcoming: v),
              'align' => p.copyWith(align: v),
              'enabled' => p.copyWith(enabled: v == '1'),
              _ => p,
            };
          }
          DocBadgePrefs.current = p;
          final dir = Directory('build/rozet-onizleme/$lang/$style')..createSync(recursive: true);
          for (final r in SampleReport.values) {
            if (!r.available || (only.isNotEmpty && !only.split(',').contains(r.slug))) continue;
            try {
              File('${dir.path}/${r.slug}.pdf').writeAsBytesSync(await r.build(d));
            } catch (e, st) {
              failed.add('$lang/$style/${r.slug}: ${'$e'.split('\n').first} ${'$st'.split('\n').take(3).join(' | ')}');
            }
          }
          if (only.isEmpty) {
            File('${dir.path}/kitapcik.docx').writeAsBytesSync(buildBookletDocx(d.booklet, school: d.school, image: (_) => null));
            File('${dir.path}/rapor.docx')
                .writeAsBytesSync(buildResultsDocx(exam: d.exam, results: d.results, students: d.byId, school: d.school));
          }
        }
      }
      DocBadgePrefs.current = const DocBadgePrefs();
      L10n.use('tr');
    });
    expect(failed, isEmpty, reason: failed.join('\n'));
  }, timeout: const Timeout(Duration(minutes: 20)));
}
