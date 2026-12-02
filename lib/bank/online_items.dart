// Ekrandan sınavda öğrenciye gösterilecek soru içerikleri: sınavın soruları
// soru bankasından geldiyse metin, görsel ve şıklar; gelmediyse (yayınevi
// kitapçığı, yalnız cevap anahtarı) yalnız cevap düğmeleri ya da kitapçığın
// PDF sayfaları.

import '../core/models.dart';
import '../core/online_exam.dart';
import 'bank_models.dart';
import 'bank_store.dart';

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
