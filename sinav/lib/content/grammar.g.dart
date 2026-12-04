// Üretildi: tool/icerik/uret.py — elle değiştirme, content/kaynak/grammar.json dosyasını düzenle.
// ignore_for_file: constant_identifier_names
import '../core/models.dart';

const subject_grammar = Subject(id: 'grammar', name: 'Grammar', color: 0xFF2563EB, topics: [
  Topic(id: 'tenses_perfect', title: 'Present Perfect vs Past Simple', minutes: 4, summary: [
    SummaryPart('Past Simple', 'Geçmişte belli bir zamanda bitmiş eylem: "I visited Rome in 2019." Zaman ifadeleri: yesterday, last year, in 2019, ago.'),
    SummaryPart('Present Perfect', 'Zamanı belirtilmeyen ya da etkisi bugüne uzanan eylem: "I have visited Rome twice." Zaman ifadeleri: since, for, already, yet, so far, recently, up to now.'),
    SummaryPart('YDS ipucu', 'Cümlede "since 2010", "so far", "over the last decade" varsa Present Perfect; "in 2010", "two years ago" varsa Past Simple seçilir.'),
  ], mustKnow: [
    'since / for / so far / over the past … → Present Perfect.',
    'ago / last … / in + yıl → Past Simple.',
  ], haps: [
    Hap('h_gr_1', '"Over the last two decades" ifadesi hangi zamanla kullanılır?', 'Present Perfect (ya da Present Perfect Continuous).', hot: true),
    Hap('h_gr_2', '"… ago" hangi zamanla kullanılır?', 'Past Simple.'),
  ], questions: [
    Question('q_gr_1', 'Scientists ---- significant progress in battery technology over the last decade.', ['made', 'have made', 'had made', 'make', 'were making'], 1, '"Over the last decade" bugüne uzanan süreyi anlatır: Present Perfect "have made".', level: 1),
    Question('q_gr_2', 'The ancient library ---- by fire nearly two thousand years ago.', ['has been destroyed', 'is destroyed', 'was destroyed', 'had destroyed', 'has destroyed'], 2, '"Ago" geçmişte belirli zamanı gösterir; edilgen Past Simple "was destroyed".'),
    Question('q_gr_3', 'Since the new policy ----, the number of applications ---- steadily.', ['was introduced / has risen', 'has introduced / rose', 'is introduced / had risen', 'had been introduced / rises', 'introduced / has been risen'], 0, '"Since" yan cümlesi geçmişte başlangıç noktası verir (Past Simple), ana cümle bugüne uzanır (Present Perfect).', level: 3),
  ]),
]);
