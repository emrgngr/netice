// Resmî tutanak formları, sesle doldur ve Word/PDF çıktısı önizlemesi
// → build/kolluk_tutanak/ (ekranlar + örnek .docx ve .pdf)
// flutter test tool/kolluk/tutanak_cikti_onizleme_test.dart --dart-define=NETICE_APP=kolluk
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/kolluk_tutanak.dart';
import 'package:netice_sinav/ui/kolluk_araclar.dart';

import '../../test/demo.dart';
import '../ekranlar_test.dart' show app, loadFonts, shot;

/// Örnek (uydurma) bilgiler.
const _ornek = {
  'Soyadı': 'YILMAZ',
  'Adı': 'Deniz',
  'Ana adı': 'Ayşe',
  'Baba adı': 'Mehmet',
  'T.C. kimlik numarası': '12345678901',
  'Doğum tarihi': '01.01.1990',
  'Doğum yeri': 'Ankara',
  'Cinsiyeti': 'Erkek',
  'Nüfusa kayıtlı olduğu yer (il/ilçe/köy)': 'Ankara / Çankaya',
  'Yer (cadde, sokak vs.)': 'Atatürk Bulvarı No 1, Kızılay / Çankaya',
  'Yakalamanın hangi koşullarda yapıldığı': 'Devriye sırasında ihbar üzerine olay yerine gidildi; şüpheli suçüstü hâlinde yakalandı.',
  'Olay': '19.12.2026 tarihli işyeri hırsızlığı',
  'Yakalamaya neden olan suç': 'Hırsızlık (TCK m. 141)',
  'Yakalamayı yapan görevli/kişiler': 'Polis Memuru A. Demir, Polis Memuru B. Kaya',
  'Yakalamanın haber verildiği Cumhuriyet savcısı': 'Ankara C. Başsavcılığı nöbetçi C. Savcısı',
};

void main() {
  testWidgets('resmî tutanak formları ve çıktı', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    Directory('build/kolluk_tutanak').createSync(recursive: true);
    final p = demoProgress()..setKollukKimlik({'ad': 'Ali Kaya', 'rutbe': 'Komiser Yardımcısı', 'sicil': '123456', 'kurum': 'Ankara İl Emniyet Müdürlüğü', 'birim': 'Kızılay Polis Merkezi Amirliği'});
    Future<void> ekA() async {
      await tester.enterText(find.byKey(const ValueKey('tutanak-ara')), 'EK-A');
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byKey(const ValueKey('tutanak-resmi_ek_a')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('tutanak-resmi_ek_a')));
      await tester.pumpAndSettle();
      for (final e in _ornek.entries) {
        await tester.enterText(find.byKey(ValueKey('alan-${e.key}')), e.value);
      }
      await tester.pumpAndSettle();
    }

    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      await shot(tester, app(p, night, const KollukTutanakScreen()), const Size(390, 1800), '../kolluk_tutanak/tel_resmi_liste_$m');
      await shot(tester, app(p, night, const KollukTutanakScreen()), const Size(390, 3000), '../kolluk_tutanak/tel_ek_a_$m', then: ekA);
      await shot(tester, app(p, night, const KollukTutanakScreen()), const Size(390, 900), '../kolluk_tutanak/tel_cikti_$m', then: () async {
        await ekA();
        await tester.tap(find.byKey(const ValueKey('tutanak-cikti')));
        await tester.pumpAndSettle();
      });
      await shot(tester, app(p, night, const KollukTutanakScreen()), const Size(1400, 1700), '../kolluk_tutanak/pc_ek_a_$m', then: ekA);
    }
    debugDisableShadows = true;

    // Örnek Word ve PDF.
    final k = p.kollukKimlik;
    final hepsi = kollukTutanaklari();
    final gorevli = kollukGorevliSatiri(k);
    for (final (id, v) in [
      ('resmi_ek_a', {..._ornek, 'Tarih/saat': '19.12.2026 14:30', 'Gözaltına alınmanın tarih ve saati': '19.12.2026 15:00', 'Görevli (ad soyad, sicil, birim)': gorevli}),
      ('resmi_ek_d', {'Adı ve soyadı': 'Deniz YILMAZ', 'T.C. kimlik numarası': '12345678901', 'İfadenin alındığı yer': 'Kızılay Polis Merkezi Amirliği', 'Tarih': '19.12.2026', 'Soruldu / cevaben (ifade)': 'Soruldu: Olay hakkında ne diyeceksiniz?\nCevaben: Susma hakkımı kullanıyorum.'}),
      ('ust', {'Tarih ve saat': '19.12.2026 14:30', 'Yer (adres)': 'Atatürk Bulvarı No 1, Kızılay', 'Görevliler (ad soyad, sicil)': gorevli, 'Kişi (ad soyad, T.C. kimlik no)': 'Deniz YILMAZ, 12345678901'}),
      ('resmi_trafik_men', {'Plakası': '06 ABC 123', 'Markası': 'Örnek', 'Men nedeni': 'Sürücü belgesi geri alındı (alkollü araç kullanma)'}),
    ]) {
      final t = hepsi.firstWhere((t) => t.id == id);
      final b = t.belge(v, kimlik: k);
      File('build/kolluk_tutanak/${b.dosyaAdi}.docx').writeAsBytesSync(b.docx());
      final pdf = await tester.runAsync(b.pdf);
      File('build/kolluk_tutanak/${b.dosyaAdi}.pdf').writeAsBytesSync(pdf!);
    }
  });
}
