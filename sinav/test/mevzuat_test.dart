import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/duel.dart';
import 'package:netice_sinav/core/mevzuat.dart';
import 'package:netice_sinav/core/updates.dart';
import 'package:netice_sinav/main.dart';

import 'demo.dart';

void main() {
  tearDown(() => MevzuatService.instance.debugSet(null));

  group('mevzuat.json', () {
    test('ayrıştırma: bozuk girişler atlanır, en yeni önce', () {
      final list = parseMevzuat({
        'guncellemeler': [
          {'id': 'a', 'tarih': '2026-10-01', 'baslik': 'Eski', 'metin': 'x', 'konular': ['k1', 3, ''], 'gecersizSorular': ['q1']},
          {'id': 'b', 'tarih': '2026-12-05', 'baslik': 'Yeni', 'metin': 'y', 'kaynak': 'https://example.org'},
          {'id': 'a', 'tarih': '2026-12-06', 'baslik': 'Aynı kimlik'},
          {'baslik': 'Kimliksiz'},
          {'id': 'c'},
          'bozuk',
        ],
      });
      expect(list.map((u) => u.id), ['b', 'a']);
      expect(list.last.topics, ['k1']);
      expect(list.last.invalidQuestions, ['q1']);
      expect(list.first.source, 'https://example.org');
      expect(parseMevzuat(null), isEmpty);
      expect(parseMevzuat({'guncellemeler': 'x'}), isEmpty);
      expect(parseMevzuat([1, 2]), isEmpty);
    });

    test('kaldırılan sorular her yerden çıkar', () {
      final topic = Content.subjects.first.topics.first;
      final bad = topic.questions.first;
      MevzuatService.instance.debugSet({
        'guncellemeler': [
          {'id': 'x', 'tarih': '2026-12-05', 'baslik': 'Değişiklik', 'metin': '', 'konular': [topic.id], 'gecersizSorular': [bad.id]},
        ],
      });
      expect(MevzuatService.instance.isValid(bad), isFalse);
      expect(MevzuatService.instance.removedIn(topic), 1);
      final filtered = validQuestions(topic.questions);
      expect(filtered.length, topic.questions.length - 1);
      expect(filtered.any((q) => q.id == bad.id), isFalse);

      // Soru çekilen yerler: sınav soruları, düello.
      final exam = Content.exams.firstWhere((e) => Content.topicsOf(e.id).contains(topic));
      expect(validQuestions(Content.questionsOf(exam.id)).any((q) => q.id == bad.id), isFalse);
      for (var seed = 0; seed < 30; seed++) {
        expect(Duel(examId: exam.id, seed: seed).questions().any((q) => q.id == bad.id), isFalse);
      }

      MevzuatService.instance.debugSet(null);
      expect(validQuestions(topic.questions).length, topic.questions.length);
    });

    test('ilgili sınav: konusu sınavda olan ya da bilinmeyen konulu güncelleme gösterilir', () {
      final exam = Content.exams.firstWhere((e) => e.hasContent);
      final other = Content.exams.firstWhere((e) => e.hasContent && Content.subjectsOf(e.id).every((s) => !exam.subjectIds.contains(s.id)));
      final topic = Content.topicsOf(exam.id).first;
      final mine = MevzuatUpdate(id: '1', date: '', title: 't', text: '', topics: [topic.id]);
      expect(mine.relevantFor([exam.id]), isTrue);
      expect(mine.relevantFor([other.id]), isFalse);
      expect(mine.topicTitles, [topic.title]);
      const general = MevzuatUpdate(id: '2', date: '', title: 't', text: '');
      expect(general.relevantFor([other.id]), isTrue);
      const unknown = MevzuatUpdate(id: '3', date: '', title: 't', text: '', topics: ['yok_boyle_konu']);
      expect(unknown.relevantFor([other.id]), isTrue);
      expect(unknown.topicTitles, isEmpty);
    });
  });

  group('sürüm', () {
    test('karşılaştırma ve yenilik notları', () {
      expect(compareVersions('1.0.10', '1.0.9'), 1);
      expect(compareVersions('1.0.0+3', '1.0.0'), 0);
      expect(releaseNotes().first.version, appVersion);
      expect(File('pubspec.yaml').readAsStringSync(), contains('version: $appVersion+'));
      expect(File('tool/kolluk/surum.txt').readAsStringSync().trim(), kollukSurumu);
      final notes = [
        const ReleaseNote('1.0.2', [ReleaseItem('c')]),
        const ReleaseNote('1.0.1', [ReleaseItem('b'), ReleaseItem('yalnız ios', {'zzz'})]),
        const ReleaseNote('1.0.0', [ReleaseItem('a')]),
      ];
      expect(notesBetween('1.0.0', '1.0.2', notes).map((i) => i.text), ['c', 'b']);
      final remote = parseRemoteNotes({
        '1.0.1': [
          {'tr': 'Türkçe', 'en': 'English'},
          {'p': ['ios'], 'tr': 'iOS'},
        ],
      }, 'de');
      expect(remote['1.0.1']!.first.text, 'English');
      expect(remote['1.0.1']!.last.platforms, {'ios'});
    });
  });

  testWidgets('ana sayfada sürüm ve mevzuat kartları; Anladım kartı kapatır', (tester) async {
    final p = demoProgress();
    UpdateService.instance.debugSetLatest('9.9.9');
    MevzuatService.instance.debugSet({
      'guncellemeler': [
        {'id': 'm1', 'tarih': '2026-12-05', 'baslik': 'Deneme değişikliği', 'metin': 'Açıklama'},
      ],
    });
    await tester.pumpWidget(SinavApp(progress: p));
    await tester.pumpAndSettle();
    expect(find.text('Yeni sürüm hazır: 9.9.9'), findsOneWidget);
    expect(find.text('Deneme değişikliği'), findsOneWidget);
    await tester.tap(find.text('Anladım'));
    await tester.pumpAndSettle();
    expect(find.text('Deneme değişikliği'), findsNothing);
    expect(p.mevzuatSeen, contains('m1'));
    UpdateService.instance.debugSetLatest(null);
  });
}
