// Kitapçık kapak tasarımları önizlemesi:
//   flutter test tool/kapak_onizleme_test.dart [--dart-define=LANG_SHOT=en]
// Çıktılar: build/kapak/<tasarım>.pdf (kapak + ilk soru sayfası)
// Seçim kartı görselleri: python3 tool/kapak_kucuk_resim.py → assets/kapak/<tasarım>.jpg

import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:netice/bank/bank_models.dart';
import 'package:netice/bank/booklet_builder.dart';
import 'package:netice/core/models.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/reports/booklet_pdf.dart';

/// Örnek kurum logosu: kalkan içinde açık kitap ve yıldız.
Uint8List sampleLogo(int main, int accent) {
  final im = img.Image(width: 400, height: 400, numChannels: 4)..clear(img.ColorRgba8(0, 0, 0, 0));
  final m = img.ColorRgb8((main >> 16) & 255, (main >> 8) & 255, main & 255);
  final a = img.ColorRgb8((accent >> 16) & 255, (accent >> 8) & 255, accent & 255);
  final white = img.ColorRgb8(255, 255, 255);
  img.fillCircle(im, x: 200, y: 200, radius: 196, color: a);
  img.fillCircle(im, x: 200, y: 200, radius: 180, color: m);
  img.drawCircle(im, x: 200, y: 200, radius: 160, color: white);
  // Kitap
  img.fillPolygon(im, vertices: [img.Point(95, 190), img.Point(195, 215), img.Point(195, 300), img.Point(95, 275)], color: white);
  img.fillPolygon(im, vertices: [img.Point(205, 215), img.Point(305, 190), img.Point(305, 275), img.Point(205, 300)], color: white);
  // Yıldız
  img.fillPolygon(im, vertices: [
    img.Point(200, 80), img.Point(214, 125), img.Point(260, 125), img.Point(223, 152), img.Point(237, 196),
    img.Point(200, 169), img.Point(163, 196), img.Point(177, 152), img.Point(140, 125), img.Point(186, 125),
  ], color: a);
  return Uint8List.fromList(img.encodePng(im));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('kapak tasarımları', (t) async {
    await t.runAsync(() async {
      final lang = const String.fromEnvironment('LANG_SHOT', defaultValue: 'tr');
      L10n.use(lang);
      final now = DateTime(2026, 12, 12);
      var n = 0;
      BankQuestion q(String subject, String text, List<String> ch, int ok) => BankQuestion(
            id: 'q${n++}',
            subject: subject,
            grade: '',
            topic: '',
            difficulty: Difficulty.medium,
            text: text,
            choices: ch,
            choiceCount: ch.length,
            correct: {ok},
            created: now,
            updated: now,
          );
      List<BankQuestion> mixed() => [
            for (var i = 0; i < 10; i++) q('Türkçe', 'Aşağıdaki cümlelerin hangisinde yazım yanlışı vardır? (${i + 1})', ['Birinci seçenek', 'İkinci seçenek', 'Üçüncü seçenek', 'Dördüncü seçenek'], i % 4),
            for (var i = 0; i < 10; i++) q('Matematik', '${i + 3} + ${i * 2} işleminin sonucu kaçtır?', ['${i + 1}', '${i * 3 + 3}', '${i + 9}', '${i * 2 + 1}'], 1),
            for (var i = 0; i < 10; i++) q('Fen Bilimleri', 'Aşağıdakilerden hangisi bir enerji türüdür? (${i + 1})', ['Isı', 'Kütle', 'Hacim', 'Uzunluk'], 0),
          ];
      final logoNavy = sampleLogo(0x13254F, 0xB8893B);
      final logoGreen = sampleLogo(0x047857, 0xF6B632);

      final samples = <(String, CoverDesign, SchoolInfo, BookletOptions, List<BankQuestion>, Uint8List?)>[
        (
          '0_sade',
          CoverDesign.simple,
          const SchoolInfo(province: 'Ankara', district: 'Çankaya', name: 'Atatürk Anadolu Lisesi'),
          BookletOptions(title: '1. Dönem 2. Ortak Sınav', subtitle: '10. Sınıflar', bookletCount: 2, durationMinutes: 80),
          mixed(),
          null,
        ),
        (
          '1_resmi',
          CoverDesign.official,
          const SchoolInfo(province: 'Ankara', district: 'Çankaya', name: 'Atatürk Anadolu Lisesi'),
          BookletOptions(title: '1. Dönem 2. Ortak Sınav', subtitle: '10. Sınıflar · Türkçe, Matematik, Fen Bilimleri', bookletCount: 2, durationMinutes: 80),
          mixed(),
          logoNavy,
        ),
        (
          '2_modern',
          CoverDesign.modern,
          const SchoolInfo(province: 'İzmir', district: 'Bornova', name: 'Bilim Koleji', officialHeader: false),
          BookletOptions(title: 'LGS Deneme Sınavı 3', subtitle: '8. Sınıf · Sayısal Bölüm', bookletCount: 2, durationMinutes: 80, officialHeader: false),
          mixed(),
          logoGreen,
        ),
        (
          '3_sinav_merkezi',
          CoverDesign.center,
          const SchoolInfo(province: 'İstanbul', district: 'Kadıköy', name: 'Doğa Eğitim Kurumları', type: InstitutionType.course),
          BookletOptions(title: 'Türkiye Geneli Deneme Sınavı', subtitle: 'TYT · 12. Sınıf ve Mezun', bookletCount: 4, durationMinutes: 165),
          mixed(),
          logoNavy,
        ),
        (
          '4_akademi_kurum',
          CoverDesign.academy,
          const SchoolInfo(
              name: 'Polis Meslek Yüksekokulu', type: InstitutionType.police, parent: 'Polis Akademisi Başkanlığı', groupLabel: 'Sınıfı / Şubesi'),
          BookletOptions(title: 'Meslek Dersleri Ara Sınavı', subtitle: 'Ceza Muhakemesi Hukuku', bookletCount: 2, durationMinutes: 60),
          mixed(),
          null,
        ),
        (
          '5_universite',
          CoverDesign.university,
          const SchoolInfo(
            name: 'Mühendislik Fakültesi',
            type: InstitutionType.university,
            parent: 'Ege Üniversitesi',
            units: ['Bilgisayar Mühendisliği Bölümü'],
            teacher: 'Dr. Öğr. Üyesi Ayşe Demir',
          ),
          BookletOptions(title: 'Veri Yapıları', subtitle: 'Ara Sınav (Vize) · BİL 203', bookletCount: 2, durationMinutes: 90),
          [
            ...mixed().take(20),
            for (var i = 0; i < 4; i++)
              BankQuestion(
                id: 'o$i',
                subject: 'Veri Yapıları',
                grade: '',
                topic: '',
                difficulty: Difficulty.hard,
                type: QuestionType.open,
                text: 'İkili arama ağacına ekleme işlemini adım adım açıklayınız. (${i + 1})',
                choices: const [],
                choiceCount: 0,
                correct: const {},
                points: 10,
                created: now,
                updated: now,
              ),
          ],
          logoNavy,
        ),
        (
          '6_cocuk_dostu',
          CoverDesign.kids,
          const SchoolInfo(province: 'Bursa', district: 'Nilüfer', name: 'Gökkuşağı İlkokulu'),
          BookletOptions(title: 'Canlılar Dünyası', subtitle: 'Fen Bilimleri · 3. Sınıf', durationMinutes: 40, officialHeader: false),
          mixed().skip(20).toList(),
          logoGreen,
        ),
        (
          '7_kapaksiz_logolu',
          CoverDesign.simple,
          const SchoolInfo(province: 'Ankara', district: 'Çankaya', name: 'Atatürk Anadolu Lisesi'),
          BookletOptions(title: '1. Dönem 1. Yazılı', subtitle: '9. Sınıflar · Matematik', durationMinutes: 40),
          mixed().skip(10).take(10).toList(),
          logoNavy,
        ),
      ];

      Directory('build/kapak').createSync(recursive: true);
      for (final (name, design, school, opts, qs, logo) in samples) {
        final o = opts.copyWith(coverPage: name != '7_kapaksiz_logolu', coverDesign: design, logoId: logo == null ? null : 'logo', date: now, equalPoints: false);
        final plan = BookletPlan.build(qs, o);
        final pdf = await buildBookletPdf(
          plan,
          school: school,
          image: (id) => id == 'logo' ? logo : null,
          parts: const BookletPdfParts(variants: {0}, answerKey: false),
        );
        File('build/kapak/$name${lang == 'tr' ? '' : '_$lang'}.pdf').writeAsBytesSync(pdf);
      }
    });
  });
}
