import 'package:material_ui/material_ui.dart';

import '../core/models.dart';
import '../l10n/l10n.dart';
import '../main.dart';
import 'select_delete.dart';
import 'widgets.dart';

/// Sınav, öğrenci, okunan kâğıt ve şablonların toplu silinmesi: her biri
/// bağlı verileri açıkça uyarır, silindikten sonra "Geri al" sunar.
/// Silme gerçekleşirse true döner.

Future<bool> deleteExamsFlow(BuildContext context, Iterable<String> examIds) async {
  final store = StoreScope.of(context);
  final ids = examIds.where((id) => store.examById(id) != null).toSet();
  if (ids.isEmpty) return false;
  final exams = [for (final id in ids) store.examById(id)!];
  final sheetCount = store.sheets.where((s) => ids.contains(s.examId)).length;
  final reviewCount = store.sheets.where((s) => ids.contains(s.examId) && s.needsReview).length;
  final ok = await confirmDelete(
    context,
    title: ids.length == 1 ? tr('Sınav silinsin mi?') : tr('{0} sınav silinsin mi?', [ids.length]),
    preview: [for (final e in exams) e.className.isEmpty ? e.name : '${e.name} · ${e.className} · ${dmy(e.date)}'],
    warnings: [
      if (sheetCount > 0) tr('Okunan {0} kâğıt ve bu kâğıtların puanları, karneleri, analizleri', [sheetCount]),
      if (reviewCount > 0) tr('Kontrol bekleyen {0} kâğıt', [reviewCount]),
      tr('Cevap anahtarı ve sınav ayarları'),
    ],
    keeps: [tr('Öğrencileriniz, sınıflarınız ve diğer sınavlarınız olduğu gibi kalır.')],
  );
  if (!ok || !context.mounted) return false;
  final removed = store.removeExams(ids);
  showUndo(context, ids.length == 1 ? tr('Sınav silindi.') : tr('{0} sınav silindi.', [ids.length]),
      undo: () => store.restoreExams(removed), done: store.forgetRemoved);
  return true;
}

Future<bool> deleteStudentsFlow(BuildContext context, Iterable<String> studentIds) async {
  final store = StoreScope.of(context);
  final byId = store.studentById;
  final ids = studentIds.where(byId.containsKey).toSet();
  if (ids.isEmpty) return false;
  final list = [for (final id in ids) byId[id]!];
  final sheets = store.sheets.where((s) => ids.contains(s.studentId)).toList();
  final examCount = sheets.map((s) => s.examId).toSet().length;
  // Öğrencisi tamamen silinen sınıflar (sınavı yoksa listeden kalkar).
  final emptied = [
    for (final c in list.map((s) => s.className).toSet())
      if (store.students.where((s) => s.className == c).every((s) => ids.contains(s.id))) c,
  ];
  final ok = await confirmDelete(
    context,
    title: ids.length == 1 ? tr('Öğrenci silinsin mi?') : tr('{0} öğrenci silinsin mi?', [ids.length]),
    preview: [for (final s in list) '${s.number.isEmpty ? '' : '${s.number} · '}${s.fullName} · ${s.className}'],
    warnings: [
      tr('Öğrenci bilgileri: ad, numara, veli telefonu, e-posta, hedef'),
      if (sheets.isNotEmpty)
        tr('{0} sınavda okunan {1} kâğıt "Eşleşmeyen kâğıt" olarak kalır; karnelerde ve dönem raporunda bu öğrenciler görünmez.', [examCount, sheets.length]),
      if (emptied.isNotEmpty) tr('Öğrencisi kalmayan sınıflar: {0}', [emptied.join(', ')]),
    ],
    keeps: [tr('Sınavlar ve diğer öğrenciler olduğu gibi kalır.')],
  );
  if (!ok || !context.mounted) return false;
  final removed = store.removeStudents(ids);
  showUndo(context, ids.length == 1 ? tr('{0} silindi.', [list.first.fullName]) : tr('{0} öğrenci silindi.', [ids.length]),
      undo: () => store.restoreStudents(removed));
  return true;
}

Future<bool> deleteSheetsFlow(BuildContext context, Exam exam, List<Sheet> sheets) async {
  final store = StoreScope.of(context);
  if (sheets.isEmpty) return false;
  final byId = store.studentById;
  final images = sheets.where((s) => s.imageId != null).length;
  final ok = await confirmDelete(
    context,
    title: sheets.length == 1 ? tr('Bu okuma silinsin mi?') : tr('{0} okuma silinsin mi?', [sheets.length]),
    preview: [for (final s in sheets) byId[s.studentId]?.fullName ?? tr('Eşleşmeyen kâğıt')],
    warnings: [
      tr('Bu kâğıtların okunan cevapları, puanları ve "{0}" sınavındaki sonuçları', [exam.name]),
      if (images > 0) tr('Kâğıtların kaydedilen {0} fotoğrafı', [images]),
    ],
    keeps: [tr('Öğrenci kayıtları ve diğer sınavlar olduğu gibi kalır; kâğıtları yeniden okutabilirsiniz.')],
  );
  if (!ok || !context.mounted) return false;
  final removed = store.removeSheets(sheets);
  showUndo(context, sheets.length == 1 ? tr('Okuma silindi.') : tr('{0} okuma silindi.', [sheets.length]),
      undo: () => store.restoreSheets(removed), done: store.forgetRemoved);
  return true;
}

Future<bool> deleteTemplatesFlow(BuildContext context, Iterable<String> templateIds) async {
  final store = StoreScope.of(context);
  final list = [for (final id in templateIds) ?store.templateById(id)];
  if (list.isEmpty) return false;
  final ids = list.map((t) => t.id).toSet();
  final used = store.exams.where((e) => ids.contains(e.templateId)).toList();
  final ok = await confirmDelete(
    context,
    title: list.length == 1 ? tr('Şablon silinsin mi?') : tr('{0} şablon silinsin mi?', [list.length]),
    preview: [for (final t in list) t.name],
    warnings: [
      tr('Formdaki daire, numara ve kitapçık yerleşimi'),
      if (used.isNotEmpty) tr('Bu şablonu kullanan {0} sınav Netice formuna döner: {1}', [used.length, used.map((e) => e.name).take(3).join(', ')]),
    ],
    keeps: [tr('Okunmuş kâğıtlar ve sonuçlar olduğu gibi kalır.')],
  );
  if (!ok || !context.mounted) return false;
  final removed = store.removeTemplates(ids);
  showUndo(context, list.length == 1 ? tr('Şablon silindi.') : tr('{0} şablon silindi.', [list.length]),
      undo: () => store.restoreTemplates(removed));
  return true;
}
