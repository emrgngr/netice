// Ekrandan sınavda öğrenciye gösterilecek soru içerikleri: sınavın soruları
// soru bankasından geldiyse metin, görsel ve şıklar; gelmediyse (yayınevi
// kitapçığı, yalnız cevap anahtarı) yalnız cevap düğmeleri ya da kitapçığın
// PDF sayfaları.

import '../core/models.dart';
import '../core/online_exam.dart';
import 'bank_models.dart';
import 'bank_store.dart';
import 'note_source.dart';

/// Soru, öğrencinin göremediği bir metne gönderme yapıyor mu ("yazma
/// örneğindeki kişi…", "metne göre…", "according to the text…")?
final _refersToText = RegExp(
  r'(metinde|metne göre|metindeki|metnin|metni |paragrafta|paragrafa göre|paragraftaki|parçada|parçaya göre|parçadaki|okuma parçası'
  r'|örnekte|örnekteki|örneğinde|örneğindeki|örneğe göre|diyalogda|diyaloğa göre|diyalogdaki|mektupta|mektuba göre|mektuptaki'
  r'|hikâyede|hikayede|öyküde|şiirde|yukarıdaki|notta|nota göre'
  r'|the text|the passage|the example|the writing|the dialogue|the conversation|the letter|the e-?mail|the story|the poem|the reading|above)',
  caseSensitive: false,
);

/// Okuma metni olmadan üretilmiş eski sorular için: soru nottaki bir metne
/// dayanıyorsa notun o paragrafı okuma parçası olarak gösterilir.
String fallbackPassage(BankQuestion src, BankStore bank) {
  if (src.passageId != null) return '';
  final asks = [src.text, ...src.items].join('\n');
  if (!_refersToText.hasMatch(asks)) return '';
  final note = bank.noteById(src.noteId);
  if (note == null) return '';
  final quote = src.sourceQuote.trim();
  if (quote.isNotEmpty) {
    final ex = noteExcerpt(note, quote, max: 2500);
    if (ex.isNotEmpty) return ex;
  }
  final body = note.body.trim();
  return body.length <= 2500 ? body : '';
}

/// Sınavın A sırasındaki her sorusu için ekrandaki karşılığı.
List<OnlineItem> buildOnlineItems(Exam exam, BankStore bank) {
  // Aynı bankadan gelen gruplu soruların (eşleştirme, D/Y tablosu…) kaçıncı
  // maddesi olduğu.
  final seen = <String, int>{};
  final expandedCache = <String, List<BankQuestion>>{};
  final out = <OnlineItem>[];
  for (var i = 0; i < exam.questions.length; i++) {
    final q = exam.questions[i];
    final section = exam.sectionOf(i)?.name ?? '';
    final src = bank.questionById(q.bankId);
    if (src == null) {
      out.add(OnlineItem(
        master: i,
        choiceCount: exam.choiceCount,
        multi: q.multiSelect,
        section: section,
        trueFalse: false,
      ));
      continue;
    }
    final k = seen[src.id] = (seen[src.id] ?? -1) + 1;
    final parts = expandedCache[src.id] ??= src.expanded(kids: exam.kidStyle);
    final part = parts[k < parts.length ? k : parts.length - 1];
    final passage = bank.passageById(src.passageId);
    final grouped = src.type.grouped;
    final tf = part.type == QuestionType.trueFalse;
    out.add(OnlineItem(
      master: i,
      passage: [
        if (passage != null && passage.title.trim().isNotEmpty) passage.title.trim(),
        if (passage != null) passage.text.trim(),
        if (passage == null) fallbackPassage(src, bank),
        // Gruplu sorularda ana soru metni ortak metindir; madde soru kökü olur.
        if (grouped) src.text.trim(),
      ].where((t) => t.isNotEmpty).join('\n\n'),
      passageImage: passage?.imageId ?? (grouped ? src.imageId : null),
      text: part.text,
      items: grouped ? const [] : part.items,
      image: grouped ? null : part.imageId,
      choices: tf ? const [] : part.choices,
      choiceImages: tf ? const [] : part.choiceImages,
      choiceCount: tf ? 2 : (part.choices.isNotEmpty ? part.choices.length : exam.choiceCount),
      trueFalse: tf,
      multi: q.multiSelect,
      section: section,
    ));
  }
  return out;
}

/// Arkadaşlarınla yarış: seçilen bankadaki sorulardan bir yarışma sınavı
/// ve her sorunun ekrandaki karşılığı (doğru cevap, çözüm, nottaki kaynak).
/// Gruplu sorular (eşleştirme, D/Y tablosu…) maddelere ayrılır; boşluk
/// doldurma yazılarak cevaplanır ve puanlanır, klasik sorular yazılır ama
/// puana katılmaz (örnek cevap gösterilir).
(Exam, List<OnlineItem>) buildStudyRace(List<BankQuestion> questions, BankStore bank, {required String name, DateTime? date}) {
  final qs = <Question>[];
  final out = <OnlineItem>[];
  var choiceCount = 2;
  final excerpts = <String, String>{};
  for (final src in questions) {
    final note = bank.noteById(src.noteId);
    final quote = src.sourceQuote.trim();
    final excerpt = note == null || quote.isEmpty ? '' : excerpts.putIfAbsent('${note.id}|$quote', () => noteExcerpt(note, quote));
    final source = src.sourceLabel(KeySource.section);
    final passage = bank.passageById(src.passageId);
    final open = src.type == QuestionType.fill || src.type == QuestionType.open;
    final parts = open ? [src] : src.expanded();
    for (final part in parts) {
      final grouped = src.type.grouped;
      final tf = part.type == QuestionType.trueFalse;
      final count = open ? 0 : (tf ? 2 : (part.choices.isNotEmpty ? part.choices.length : part.choiceCount));
      if (count > choiceCount) choiceCount = count;
      qs.add(Question(
        no: qs.length + 1,
        correct: open ? const {} : part.correct,
        multiSelect: part.multiSelect && part.correct.length > 1,
        bankId: src.id,
        outcomeCode: src.topicLabel.isEmpty ? null : src.topicLabel,
      ));
      out.add(OnlineItem(
        master: out.length,
        passage: [
          if (passage != null && passage.title.trim().isNotEmpty) passage.title.trim(),
          if (passage != null) passage.text.trim(),
          if (passage == null) fallbackPassage(src, bank),
          if (grouped) src.text.trim(),
        ].where((t) => t.isNotEmpty).join('\n\n'),
        passageImage: passage?.imageId ?? (grouped ? src.imageId : null),
        text: part.text,
        items: grouped ? const [] : part.items,
        image: grouped ? null : part.imageId,
        choices: tf || open ? const [] : part.choices,
        choiceImages: tf || open ? const [] : part.choiceImages,
        choiceCount: count,
        trueFalse: tf,
        multi: part.multiSelect && part.correct.length > 1,
        section: src.subject.trim(),
        open: open,
        autoCheck: src.type == QuestionType.fill && src.answerText.trim().isNotEmpty,
        answerText: open ? src.answerText.trim() : '',
        solution: src.solution,
        solutionImage: src.solutionImageId,
        source: source,
        quote: quote,
        excerpt: excerpt,
        difficulty: src.difficulty.name,
      ));
    }
  }
  final exam = Exam(
    id: 'race_${(date ?? DateTime.now()).millisecondsSinceEpoch}',
    name: name,
    className: '',
    date: date ?? DateTime.now(),
    choiceCount: choiceCount.clamp(2, 8),
    questions: qs,
  );
  return (exam, out);
}
