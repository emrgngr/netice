import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../core/models.dart';
import '../core/scoring.dart';
import '../core/store.dart' show AppStore;
import '../main.dart';
import 'bulk_scan_ui.dart';
import 'sheet_image_screen.dart' show openSheetImage;
import 'theme.dart';
import 'unread_scans.dart' show SheetQuestionPreview;
import 'widgets.dart';
import '../l10n/l10n.dart';

/// Kontrol kuyruğu: belirsiz işaretler ve eşleşmeyen öğrenciler.
/// Sistem emin olmadığı hiçbir şeyi sessizce karara bağlamaz.
/// Masaüstünde A–E tuşlarıyla karar, boşluk ile "boş".
class ReviewList extends StatelessWidget {
  final Exam exam;

  /// Önce açılacak kâğıt (kontrol bekliyorsa); yoksa ilk bekleyen.
  final Sheet? first;
  const ReviewList({super.key, required this.exam, this.first});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final pending = store.sheetsOf(exam.id).where((s) => s.needsReview).toList();
    if (pending.isEmpty) {
      return Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.check_circle_outline, size: 56, color: NColors.emerald),
          SizedBox(height: 8),
          Text(tr('Kontrol bekleyen işaret yok.')),
        ]),
      );
    }
    final f = first;
    final sheet = f == null
        ? pending.first
        : pending.firstWhere((s) => identical(s, f) || (f.imageId != null && s.imageId == f.imageId), orElse: () => pending.first);
    return _ReviewCard(key: ValueKey(store.sheets.indexOf(sheet)), exam: exam, sheet: sheet, remaining: pending.length);
  }
}

class _ReviewCard extends StatefulWidget {
  final Exam exam;
  final Sheet sheet;
  final int remaining;
  const _ReviewCard({super.key, required this.exam, required this.sheet, required this.remaining});

  @override
  State<_ReviewCard> createState() => _ReviewCardState();
}

class _ReviewCardState extends State<_ReviewCard> {
  final _focus = FocusNode();

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  void _decide(int qIndex, Set<int> marked) {
    final answers = [...widget.sheet.answers];
    answers[qIndex] = Answer(
      marked.isEmpty ? MarkState.blank : (marked.length > 1 ? MarkState.multiple : MarkState.filled),
      marked,
      confirmed: true,
    );
    StoreScope.of(context).replaceSheet(widget.sheet, widget.sheet.copyWith(answers: answers));
    HapticFeedback.selectionClick();
  }

  void _assignStudent(String studentId) {
    StoreScope.of(context).assignSheet(widget.sheet, studentId);
  }

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final t = Theme.of(context);
    final exam = widget.exam;
    final sheet = widget.sheet;
    final student = store.studentById[sheet.studentId];

    if (student == null) {
      final taken = store.sheetsOf(exam.id).map((s) => s.studentId).toSet();
      final suggested = store.suggestStudents(sheet);
      final candidates = store
          .studentsOf(exam.className)
          .where((s) => !taken.contains(s.id) && !suggested.contains(s))
          .toList();
      final read = sheet.readNumber;
      final owner = store.conflictOwner(sheet);
      Widget tile(Student s, {bool best = false}) => Card(
            margin: const EdgeInsets.only(bottom: 8),
            color: best ? NColors.emerald.withValues(alpha: 0.10) : null,
            shape: best
                ? RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(color: NColors.emerald.withValues(alpha: 0.5)),
                  )
                : null,
            child: ListTile(
              leading: best ? const Icon(Icons.auto_fix_high_rounded, color: NColors.emerald) : null,
              title: Text(s.fullName, style: TextStyle(fontWeight: best ? FontWeight.w700 : null)),
              subtitle: read == null ? Text(s.number) : _NumberDiff(read: read, number: s.number),
              trailing: best ? Text(tr('Bu öğrenci'), style: TextStyle(color: NColors.emerald, fontWeight: FontWeight.w700)) : null,
              onTap: () => _assignStudent(s.id),
            ),
          );
      final readName = sheet.readName;
      return ListView(padding: const EdgeInsets.all(20), children: [
        if (exam.bookletCount > 1)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: _Info(Icons.menu_book_rounded, tr('{0} kitapçığı', [Exam.bookletLetter(sheet.booklet)]), strong: true),
            ),
          ),
        Text(
            read == null
                ? tr('Bu kâğıttaki öğrenci numarası okunamadı.')
                : tr('Kâğıtta okunan numara: {0}', [read.replaceAll('?', '•')]),
            style: t.textTheme.titleMedium),
        if (readName != null)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(tr('Kâğıtta okunan ad: {0}', [readName.replaceAll('?', '•')]), style: t.textTheme.titleMedium),
          ),
        for (final e in sheet.fields.entries)
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text('${e.key}: ${e.value.replaceAll('?', '•')}', style: t.textTheme.bodyMedium),
          ),
        const SizedBox(height: 4),
        Text(
            read != null && read.contains('?')
                ? tr('• ile gösterilen rakamlar okunamadı. Kâğıt kimin? ({0} kâğıt kontrol bekliyor)', [widget.remaining])
                : tr('Bu numara listede yok. Kâğıt kimin? ({0} kâğıt kontrol bekliyor)', [widget.remaining]),
            style: t.textTheme.bodySmall),
        const SizedBox(height: 12),
        // Toplu okumada sınıfı bulunamayan ya da başka sınıfın öğrencisi
        // olabilecek kâğıt: bütün sınıflardan öğrenci seçilebilir.
        if (store.classGroupOf(exam).length > 1) ...[
          Card(
            color: (sheet.unplaced ? NColors.coral : const Color(0xFF6C7FD8)).withValues(alpha: 0.12),
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(0, 4, 0, 12),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                ListTile(
                  leading: Icon(sheet.unplaced ? Icons.help_outline_rounded : Icons.groups_2_outlined,
                      color: sheet.unplaced ? NColors.coral : NColors.readable(const Color(0xFF6C7FD8), dark: t.brightness == Brightness.dark)),
                  title: Text(sheet.unplaced ? tr('Bu kâğıdın sınıfı bulunamadı') : tr('Kâğıt başka bir sınıftan olabilir'),
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text(sheet.unplaced
                      ? unplacedReason(store, sheet, store.classGroupOf(exam))
                      : tr('Aynı sınav {0} sınıfa verildi. Öğrenci başka sınıftaysa kâğıt o sınıfa taşınır.', [store.classGroupOf(exam).length])),
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 16),
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: NColors.buttonBg(t.brightness == Brightness.dark),
                      foregroundColor: NColors.buttonFg(t.brightness == Brightness.dark),
                    ),
                    onPressed: () => showPlaceSheet(context, sheet, store.classGroupOf(exam)),
                    icon: const Icon(Icons.how_to_reg_rounded),
                    label: Text(tr('Bütün sınıflardan öğrenci seç')),
                  ),
                ),
              ]),
            ),
          ),
        ],
        if (owner != null) ...[
          Card(
            color: NColors.amber.withValues(alpha: 0.12),
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const Icon(Icons.swap_horiz_rounded, color: NColors.amber),
              title: Text(tr('{0} ({1}) için zaten bir kâğıt okunmuştu', [owner.fullName, owner.number]),
                  style: const TextStyle(fontWeight: FontWeight.w700)),
              subtitle: Text(tr('Cevaplar çok farklı. Bu kâğıt gerçekten onunsa öncekinin yerine geçirin; numarayı yanlış işaretleyen başka bir öğrenciyse aşağıdan seçin.')),
              isThreeLine: true,
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: OutlinedButton.icon(
              onPressed: () => _assignStudent(owner.id),
              icon: const Icon(Icons.swap_horiz_rounded),
              label: Text(tr('{0} · öncekinin yerine geçsin', [owner.fullName])),
            ),
          ),
          const SizedBox(height: 16),
        ],
        if (suggested.isNotEmpty) ...[
          Text(tr('Önerilen'), style: t.textTheme.labelLarge?.copyWith(color: NColors.emerald, fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          for (final (i, s) in suggested.indexed) tile(s, best: i == 0),
          if (candidates.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(tr('Diğer öğrenciler'), style: t.textTheme.labelLarge),
            const SizedBox(height: 6),
          ],
        ],
        for (final s in candidates) tile(s),
        if (candidates.isEmpty && suggested.isEmpty)
          Text(tr('Listede kâğıdı okunmamış öğrenci kalmadı. Öğrenci listesini kontrol edin.')),
      ]);
    }

    if (sheet.bookletIssue != null) return _BookletStep(exam: exam, sheet: sheet, student: student, remaining: widget.remaining);

    final qIndex = sheet.answers.indexWhere((a) => a.needsReview);
    final a = sheet.answers[qIndex];
    final reason = a.state == MarkState.multiple
        ? tr('İki ya da daha fazla şık dolu görünüyor.')
        : tr('İşaret silik ya da yarım silinmiş görünüyor.');

    return Focus(
      focusNode: _focus,
      autofocus: true,
      onKeyEvent: (node, e) {
        if (e is! KeyDownEvent) return KeyEventResult.ignored;
        if (e.logicalKey == LogicalKeyboardKey.space) {
          _decide(qIndex, {});
          return KeyEventResult.handled;
        }
        final l = e.logicalKey.keyLabel.toUpperCase();
        if (l.length == 1) {
          final i = l.codeUnitAt(0) - 65;
          if (i >= 0 && i < exam.choiceCount) {
            _decide(qIndex, {i});
            return KeyEventResult.handled;
          }
        }
        return KeyEventResult.ignored;
      },
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: ListView(padding: const EdgeInsets.all(20), children: [
            Text('${student.fullName} · ${tr('{0}. soru', [exam.printedIndex(sheet.booklet, qIndex) + 1])}',
                style: t.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            Wrap(spacing: 6, runSpacing: 6, children: [
              _Info(Icons.menu_book_rounded, tr('{0} kitapçığı', [Exam.bookletLetter(sheet.booklet)]), strong: exam.bookletCount > 1),
              if (student.number.isNotEmpty) _Info(Icons.badge_outlined, tr('No {0}', [student.number])),
              if (student.className.isNotEmpty) _Info(Icons.groups_outlined, student.className),
              if (exam.bookletCount > 1 && exam.printedIndex(sheet.booklet, qIndex) != qIndex)
                _Info(Icons.swap_vert_rounded, tr('A kitapçığında {0}. soru', [qIndex + 1])),
            ]),
            const SizedBox(height: 8),
            Text(reason, style: TextStyle(color: NColors.readable(NColors.amber, dark: t.brightness == Brightness.dark))),
            Text(tr('{0} kâğıt kontrol bekliyor', [widget.remaining]), style: t.textTheme.bodySmall),
            const SizedBox(height: 12),
            SheetQuestionPreview(exam: exam, sheet: sheet, question: qIndex),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  for (var c = 0; c < exam.choiceCount; c++)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Column(children: [
                        Container(
                          width: 44,
                          height: 44,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: t.colorScheme.outline),
                            color: a.marked.contains(c) ? NColors.amber.withValues(alpha: 0.35) : null,
                          ),
                          child: Text(letter(c), style: const TextStyle(fontWeight: FontWeight.w800)),
                        ),
                      ]),
                    ),
                ]),
              ),
            ),
            const SizedBox(height: 8),
            Text(tr('Okunan: {0}. Doğru karar hangisi?', [answerText(a)]), textAlign: TextAlign.center),
            const SizedBox(height: 16),
            Row(children: [
              for (var c = 0; c < exam.choiceCount; c++)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: SizedBox(
                      height: 60,
                      child: FilledButton(
                        style: a.marked.contains(c) ? null : FilledButton.styleFrom(backgroundColor: t.colorScheme.surfaceContainerHighest, foregroundColor: t.colorScheme.onSurface),
                        onPressed: () => _decide(qIndex, {c}),
                        child: Text(letter(c), style: const TextStyle(fontSize: 22)),
                      ),
                    ),
                  ),
                ),
            ]),
            const SizedBox(height: 10),
            Row(children: [
              Expanded(child: OutlinedButton(onPressed: () => _decide(qIndex, {}), child: Text(tr('Boş say')))),
              const SizedBox(width: 10),
              if (a.marked.length > 1)
                Expanded(child: OutlinedButton(onPressed: () => _decide(qIndex, a.marked), child: Text(tr('Geçersiz (çift)')))),
            ]),
            const SizedBox(height: 12),
            Text(tr('Kısayol: A–{0} tuşları, boş için boşluk.', [letter(exam.choiceCount - 1)]),
                textAlign: TextAlign.center, style: t.textTheme.bodySmall),
          ]),
        ),
      ),
    );
  }
}

/// Kontrol kartındaki küçük bilgi etiketi.
class _Info extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool strong;
  const _Info(this.icon, this.text, {this.strong = false});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final c = strong ? NColors.buttonBg(dark) : t.colorScheme.surfaceContainerHighest;
    final fg = strong ? NColors.buttonFg(dark) : t.colorScheme.onSurface;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: c, borderRadius: BorderRadius.circular(99)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 16, color: fg),
        const SizedBox(width: 6),
        Text(text, style: TextStyle(color: fg, fontWeight: FontWeight.w700, fontSize: 13)),
      ]),
    );
  }
}

/// Eşleşmeyen kâğıt için kısa etiket (okunan numarayla).
String unmatchedLabel(Sheet s) {
  final r = s.readNumber;
  final base = r == null ? tr('Öğrenci eşleşmedi') : tr('Öğrenci eşleşmedi · no {0}', [r.replaceAll('?', '•')]);
  return s.readName == null ? base : '$base · ${s.readName!.replaceAll('?', '•')}';
}

/// Okunamayan hanelerin sırası (soldan, 1'den), ör. "2, 5".
String _digitPlaces(String read) =>
    [for (var i = 0; i < read.length; i++) if (read[i] == '?') '${i + 1}'].join(', ');

/// Kitapçık türü okunamayan kâğıt için kısa açıklama (yoksa null).
String? bookletIssueText(Sheet s) => switch (s.bookletIssue) {
      null => null,
      'multiple' => tr('Kitapçık türü alanında birden çok harf işaretli. Cevaplara en çok uyan {0} kitapçığı sayıldı, lütfen kontrol edin.',
          [Exam.bookletLetter(s.booklet)]),
      'unclear' => tr('Kitapçık türü işareti silik ya da yarım silinmiş. Cevaplara en çok uyan {0} kitapçığı sayıldı, lütfen kontrol edin.',
          [Exam.bookletLetter(s.booklet)]),
      final String i when i.startsWith('unknown:') => tr('Kâğıtta {0} kitapçığı işaretli ama bu sınavda {0} kitapçığı tanımlı değil. Sınav ayarlarında kitapçık sayısını ve {0} kitapçığının cevap anahtarını girin. Şimdilik cevaplara en çok uyan {1} kitapçığı sayıldı.',
          [Exam.bookletLetter(int.tryParse(i.substring(8)) ?? 1), Exam.bookletLetter(s.booklet)]),
      final String i when i.startsWith('fit:') => tr('Kâğıtta {0} kitapçığı işaretli ama cevaplar {1} kitapçığının anahtarına çok daha iyi uyuyor. {1} kitapçığıyla puanlandı; öğrencinin hangi soru kitapçığını kullandığını kontrol edin.',
          [Exam.bookletLetter(int.tryParse(i.substring(4)) ?? 0), Exam.bookletLetter(s.booklet)]),
      'none' => tr('Kitapçık türü okunamadı. Cevaplara en çok uyan {0} kitapçığı sayıldı, lütfen kontrol edin.', [Exam.bookletLetter(s.booklet)]),
      _ => tr('Kitapçık türü işaretlenmemiş. Cevaplara en çok uyan {0} kitapçığı sayıldı, lütfen kontrol edin.', [Exam.bookletLetter(s.booklet)]),
    };

/// Kontrolde kitapçık türü seçimi: her kitapçığa göre kaç doğru ettiği
/// gösterilir, en çok uyan önerilir.
class _BookletStep extends StatelessWidget {
  final Exam exam;
  final Sheet sheet;
  final Student student;
  final int remaining;
  const _BookletStep({required this.exam, required this.sheet, required this.student, required this.remaining});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final printed = exam.toPrintedOrder(sheet.booklet, sheet.answers);
    final fit = AppStore.bookletFit(exam, printed);
    final best = AppStore.bestBooklet(exam, printed);
    return ListView(padding: const EdgeInsets.all(20), children: [
      Text('${student.fullName} · ${student.number}', style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
      const SizedBox(height: 10),
      Card(
        color: NColors.amber.withValues(alpha: 0.12),
        margin: EdgeInsets.zero,
        child: ListTile(
          leading: const Icon(Icons.menu_book_rounded, color: NColors.amber),
          title: Text(tr('Kitapçık türü kontrol bekliyor'), style: const TextStyle(fontWeight: FontWeight.w700)),
          subtitle: Text(bookletIssueText(sheet) ?? ''),
          isThreeLine: true,
        ),
      ),
      const SizedBox(height: 12),
      Text(tr('Öğrenci hangi kitapçığı kullandı? ({0} kâğıt kontrol bekliyor)', [remaining]), style: t.textTheme.bodySmall),
      const SizedBox(height: 8),
      for (var b = 0; b < exam.bookletCount; b++)
        Card(
          margin: const EdgeInsets.only(bottom: 8),
          color: b == best ? NColors.emerald.withValues(alpha: 0.10) : null,
          shape: b == best
              ? RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: NColors.emerald.withValues(alpha: 0.5)),
                )
              : null,
          child: ListTile(
            key: Key('kitapcik_$b'),
            leading: CircleAvatar(
              backgroundColor: b == best ? NColors.emerald : t.colorScheme.surfaceContainerHighest,
              foregroundColor: b == best ? Colors.white : t.colorScheme.onSurface,
              child: Text(Exam.bookletLetter(b), style: const TextStyle(fontWeight: FontWeight.w800)),
            ),
            title: Text(tr('{0} kitapçığı', [Exam.bookletLetter(b)]), style: TextStyle(fontWeight: b == best ? FontWeight.w700 : null)),
            subtitle: Text(tr('Bu kitapçığa göre {0} / {1} doğru', [fit[b], exam.questionCount])),
            trailing: b == best
                ? Text(tr('En uygun'), style: TextStyle(color: NColors.readable(NColors.emerald, dark: dark), fontWeight: FontWeight.w700))
                : null,
            onTap: () {
              store.setSheetBooklet(sheet, b);
              HapticFeedback.selectionClick();
            },
          ),
        ),
      if (store.sheetImageFile(sheet) != null) ...[
        const SizedBox(height: 8),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: OutlinedButton.icon(
            onPressed: () => openSheetImage(context, exam, Scorer.score(exam, sheet)),
            icon: const Icon(Icons.image_search_rounded),
            label: Text(tr('Kâğıdın görüntüsünü aç')),
          ),
        ),
      ],
    ]);
  }
}

/// Öğrencisi bulunamayan kâğıtta formun hangi bölgesinin okunamadığı.
String unmatchedReason(AppStore store, Sheet s) {
  final owner = store.conflictOwner(s);
  final other = store.betterFittingExam(s);
  final otherNote = other == null
      ? null
      : tr('Cevaplar bu sınavın anahtarına uymuyor ({0}/{1} doğru), "{2}" sınavının anahtarına uyuyor ({3} doğru): öğrenci bu formu başka bir derste doldurmuş ya da kâğıt başka dersin destesine karışmış olabilir.',
          [other.$3, store.examById(s.examId)?.questionCount ?? 0, other.$1.name, other.$2]);
  if (owner != null) {
    final near = store.nearMissing(s);
    final base = [
      tr('Öğrenci numarası alanı: bu numara {0} adlı öğrencinin kâğıdında da var', [owner.fullName]),
      if (near.isNotEmpty)
        tr('Kâğıdı gelmeyen ve numarası buna çok yakın öğrenci: {0}. Numarasını yanlış kodlamış olabilir; formdaki adı kontrol edin.',
            [near.map((o) => '${o.fullName} (${o.number})').join(', ')]),
    ].join(' · ');
    return otherNote == null ? base : '$base · $otherNote';
  }
  if (otherNote != null) return otherNote;
  final elsewhereOwners = store.ownersElsewhere(s);
  // Numara bu sınıfta da kayıtlıysa (aynı öğrenci iki sınıfa eklenmiş)
  // toplu okuma kâğıdın hangi sınıfa ait olduğuna karar veremez.
  final n = int.tryParse(s.readNumber ?? '');
  final here = n == null || elsewhereOwners.isEmpty
      ? const <Student>[]
      : [
          for (final st in store.studentsOf(store.examById(s.examId)?.className ?? ''))
            if (int.tryParse(st.number) == n) st
        ];
  final owners = [...here, ...elsewhereOwners];
  if (owners.length > 1) {
    return tr('{0} numarası öğrenci listesinde {1} sınıfta kayıtlı: {2}. Aynı öğrenci iki kez eklenmiş olabilir; öğrencinin asıl sınıfını seçin ve listedeki fazla kaydı silin.',
        [s.readNumber, owners.length, owners.map((o) => '${o.className} (${o.fullName})').join(', ')]);
  }
  final elsewhere = owners.length == 1 ? owners.first : null;
  if (elsewhere != null) {
    final exam = store.examById(s.examId);
    return tr('Bu kâğıt {0} sınıfındaki {1} adlı öğrencinin; {2} sınıfının sınavına okutulmuş',
        [elsewhere.className, elsewhere.fullName, exam?.className ?? '–']);
  }
  final read = s.readNumber;
  final parts = <String>[
    if (read == null)
      tr('Öğrenci numarası alanı boş ya da okunamadı')
    else if (read.contains('?'))
      tr('Öğrenci numarası alanı: okunamayan hane {0} (boş ya da çift işaret)', [_digitPlaces(read)])
    else
      tr('Öğrenci numarası alanı: {0} numarası sınıf listesinde yok', [read]),
    if (s.readName != null && s.readName!.contains('?')) tr('Ad soyad alanında okunamayan harfler var'),
  ];
  return parts.join(' · ');
}

/// Sınıf listesinden bulunan kâğıt için kısa açıklama.
String? autoMatchNote(Sheet s) {
  final read = s.readNumber;
  final why = read == null
      ? tr('numara kodlanmamıştı')
      : read.contains('?')
          ? tr('numaranın eksik hanesi: {0}', [_digitPlaces(read)])
          : tr('numara hatalı kodlanmıştı');
  return switch (s.autoMatch) {
    'number' => tr('Sınıf listesinden bulundu · {0}', [why]),
    'near' => tr('Numarası tek hane farkla uyan öğrenci · numara hatalı kodlanmıştı, lütfen kontrol edin'),
    'left' => tr('Numara sola yaslanarak kodlanmış (baştaki sıfırlar yazılmamış); kâğıdı gelmeyen öğrencinin numarası bu rakamlarla başlıyor · lütfen kontrol edin'),
    'name' => tr('Okunan addan bulundu · {0}', [why]),
    'id' => tr('Kimlik numarasından bulundu · {0}', [why]),
    'list' => tr('Sınıf listesinden bulundu · kâğıdı gelmeyen tek öğrenci · {0}', [why]),
    'manual' => tr('Cevaplar elle girildi'),
    _ => null,
  };
}

/// Öğrenci numarasını, okunan numarayla farklı rakamları vurgulayarak gösterir.
class _NumberDiff extends StatelessWidget {
  final String read;
  final String number;
  const _NumberDiff({required this.read, required this.number});

  @override
  Widget build(BuildContext context) {
    final digits = number.replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty || digits.length > read.length) return Text(number);
    final tail = read.substring(read.length - digits.length);
    final base = DefaultTextStyle.of(context).style.copyWith(fontFeatures: tabular);
    return Text.rich(TextSpan(children: [
      for (var i = 0; i < digits.length; i++)
        TextSpan(
          text: digits[i],
          style: tail[i] == '?' || tail[i] == digits[i]
              ? base
              : base.copyWith(color: NColors.coral, fontWeight: FontWeight.w800, decoration: TextDecoration.underline),
        ),
    ]));
  }
}
