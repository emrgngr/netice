import 'dart:math' as math;
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:printing/printing.dart';

import '../core/content.dart';
import '../core/lesson.dart';
import '../core/mevzuat.dart';
import '../core/models.dart';
import '../core/pdf_export.dart';
import '../core/pdf_kota.dart';
import '../l10n/l10n.dart';
import 'pro_deger_ui.dart';
import 'pro_screen.dart';
import 'theme.dart';
import 'zoom_view.dart';

/// Neyin PDF'i alınıyor: sheet buna göre seçenek gösterir.
enum PdfMode { topic, topics, exam, haps, questions, result, doc }

/// "PDF olarak al / paylaş" penceresi: içerik seçimi, sonra Paylaş, Önizle,
/// Yazdır ya da İndir (Netice'deki gibi).
///
/// Her yerden tek satırla açılır:
///   PdfExport.topic(context, topic)
///   PdfExport.topics(context, title, topics)   (bir bölüm, ders ya da görev yolu)
///   PdfExport.document(context, title, blocks) (tutanak, kontrol listesi, resmî metin…)
///   PdfExport.exam(context, examId)
///   PdfExport.haps(context, title, haps)
///   PdfExport.questions(context, title, questions)
///   PdfExport.result(context, title, questions, answers)
class PdfExport {
  static Future<void> topic(BuildContext context, Topic t) => _open(
        context,
        PdfMode.topic,
        title: t.title,
        subtitle: Content.subjectOfTopic(t.id)?.name ?? '',
        topics: [t],
      );

  /// Birden çok konu (ders, bölüm, görev yolu, arama sonucu): her konunun
  /// anlatımı, hap bilgileri ve soruları; başta içindekiler.
  static Future<void> topics(BuildContext context, String title, List<Topic> topics, {String subtitle = ''}) => _open(
        context,
        topics.length == 1 ? PdfMode.topic : PdfMode.topics,
        title: title,
        subtitle: subtitle,
        topics: topics,
      );

  /// Serbest belge: başlık, paragraf, madde, tablo ve kutulardan oluşan metin.
  static Future<void> document(BuildContext context, String title, List<LessonBlock> blocks, {String subtitle = ''}) =>
      _open(context, PdfMode.doc, title: title, subtitle: subtitle, blocks: blocks);

  static Future<void> exam(BuildContext context, String examId) {
    final e = Content.exam(examId);
    return _open(context, PdfMode.exam, title: e.name, subtitle: e.detail, examId: examId);
  }

  static Future<void> haps(BuildContext context, String title, List<Hap> haps) =>
      _open(context, PdfMode.haps, title: title, haps: haps);

  static Future<void> questions(BuildContext context, String title, List<Question> questions, {String subtitle = ''}) =>
      _open(context, PdfMode.questions, title: title, subtitle: subtitle, questions: validQuestions(questions));

  static Future<void> result(BuildContext context, String title, List<Question> questions, List<int?> answers) =>
      _open(context, PdfMode.result, title: title, questions: questions, answers: answers);

  static Future<void> _open(
    BuildContext context,
    PdfMode mode, {
    required String title,
    String subtitle = '',
    List<Topic> topics = const [],
    List<Hap> haps = const [],
    List<Question> questions = const [],
    List<int?>? answers,
    String? examId,
    List<LessonBlock> blocks = const [],
  }) =>
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        backgroundColor: context.c.bg2,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
        builder: (_) => _PdfSheet(
          mode: mode,
          title: title,
          subtitle: subtitle,
          topics: topics,
          haps: haps,
          questions: questions,
          answers: answers,
          examId: examId,
          blocks: blocks,
        ),
      );
}

class _PdfSheet extends StatefulWidget {
  final PdfMode mode;
  final String title, subtitle;
  final List<Topic> topics;
  final List<Hap> haps;
  final List<Question> questions;
  final List<int?>? answers;
  final String? examId;
  final List<LessonBlock> blocks;
  const _PdfSheet({
    required this.mode,
    required this.title,
    required this.subtitle,
    required this.topics,
    required this.haps,
    required this.questions,
    required this.answers,
    required this.examId,
    required this.blocks,
  });

  @override
  State<_PdfSheet> createState() => _PdfSheetState();
}

class _PdfSheetState extends State<_PdfSheet> {
  late final PdfOptions opt;
  late final Set<String> subjects; // sınav çıktısında seçili dersler
  int limit = 0; // soru listesinde en çok kaç soru (0 tümü)
  bool busy = false;
  Uint8List? _bytes;
  String _bytesKey = '';

  PdfMode get mode => widget.mode;
  bool get isExam => mode == PdfMode.exam;
  bool get isTopic => mode == PdfMode.topic || mode == PdfMode.topics;
  bool get isDoc => mode == PdfMode.doc;
  bool get isList => mode == PdfMode.questions || mode == PdfMode.result;

  List<Subject> get _examSubjects => widget.examId == null ? const [] : Content.subjectsOf(widget.examId!);

  @override
  void initState() {
    super.initState();
    opt = switch (mode) {
      // Sınavın tamamı: anlatım çok uzun olur; varsayılan özet + hap + konu başına 10 soru.
      PdfMode.exam => PdfOptions(lesson: false, summary: true, questionLimit: 10),
      PdfMode.topic => PdfOptions(questionLimit: 20),
      // Birden çok konu: anlatım uzun olabilir ama istenen budur; konu başına 10 soru.
      PdfMode.topics => PdfOptions(questionLimit: widget.topics.length > 30 ? 5 : 10),
      PdfMode.doc => PdfOptions(questions: false, haps: false, answerKey: false, explanations: false),
      PdfMode.haps => PdfOptions(questions: false),
      PdfMode.questions => PdfOptions(),
      PdfMode.result => PdfOptions(answerKey: false),
    };
    subjects = {for (final s in _examSubjects) s.id};
    if (mode == PdfMode.questions && widget.questions.length > 200) limit = 100;
  }

  List<Question> get _listQuestions =>
      limit == 0 || widget.questions.length <= limit ? widget.questions : widget.questions.sublist(0, limit);

  List<(Topic, String)> get _topics {
    if (isTopic) return [for (final t in widget.topics) (t, Content.subjectOfTopic(t.id)?.name ?? '')];
    if (!isExam) return const [];
    return [
      for (final s in _examSubjects)
        if (subjects.contains(s.id))
          for (final t in s.topics) (t, s.name),
    ];
  }

  /// Seçimler değişince önceki PDF geçersiz olur.
  String get _key => [
        opt.lesson, opt.summary, opt.mustKnow, opt.haps, opt.questions, opt.questionLimit, opt.answerKey,
        opt.explanations, opt.hapsHideBack, limit, ...subjects.toList()..sort(),
      ].join('|');

  String get _fileName => pdfFileName(widget.title);

  Future<Uint8List?> _build() async {
    if (_bytes != null && _bytesKey == _key) return _bytes;
    // Ücretsiz sürümde yeni belge hakkı (aynı belgeyi paylaş/yazdır/kaydet tek sayılır).
    final kota = PdfKota.instance;
    await kota.load();
    if (!kota.izinVar) {
      if (mounted) await _sinirDoldu();
      return null;
    }
    setState(() => busy = true);
    try {
      final topics = _topics;
      final req = PdfRequest(
        title: widget.title,
        subtitle: widget.subtitle,
        fileName: _fileName,
        topics: [
          for (final pt in await pdfTopics(
            [for (final (t, s) in topics) (t, s)],
            withLesson: opt.lesson,
          ))
            PdfTopic(pt.topic.withValidQuestions, pt.subject, pt.lesson),
        ],
        haps: mode == PdfMode.haps ? widget.haps : const [],
        questions: isList ? _listQuestions : const [],
        answers: mode == PdfMode.result ? widget.answers : null,
        blocks: isDoc ? widget.blocks : const [],
      );
      final bytes = await buildStudyPdf(req, opt);
      await kota.kullan();
      _bytes = bytes;
      _bytesKey = _key;
      return bytes;
    } catch (e) {
      debugPrint('PDF oluşturulamadı: $e');
      if (mounted) _toast(tr('PDF oluşturulamadı. Daha az içerik seçip yeniden dene.'));
      return null;
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> _sinirDoldu() => showDialog<void>(
        context: context,
        builder: (d) {
          final c = d.c;
          return AlertDialog(
            key: const ValueKey('pdf-sinir-doldu'),
            icon: const ProRozet(size: 13),
            title: Text(PdfKota.donem == PdfDonem.gun ? tr('Bugünkü PDF hakkın doldu') : tr('Bu ayki PDF hakkın doldu')),
            content: Text(
              tr('Ücretsiz sürümde {0} PDF alabilirsin. Pro\'da konu anlatımı, hap bilgi ve test PDF\'leri sınırsız; Netice Kolluk Akademi dahil.',
                  [PdfKota.donem == PdfDonem.gun ? tr('günde {0}', [PdfKota.sinir]) : tr('ayda {0}', [PdfKota.sinir])]),
              style: TextStyle(color: c.ink, height: 1.4),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(d), child: Text(tr('Kapat'))),
              FilledButton(
                style: FilledButton.styleFrom(backgroundColor: c.btn, foregroundColor: Colors.white),
                onPressed: () {
                  Navigator.pop(d);
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProScreen()));
                },
                child: Text(tr('Pro\'yu gör')),
              ),
            ],
          );
        },
      );

  void _toast(String s) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s)));

  Future<void> _share(BuildContext btn) async {
    final b = await _build();
    if (b == null || !btn.mounted) return;
    final box = btn.findRenderObject() as RenderBox?;
    final origin = box == null ? null : box.localToGlobal(Offset.zero) & box.size;
    await Printing.sharePdf(bytes: b, filename: '$_fileName.pdf', subject: widget.title, bounds: origin);
  }

  Future<void> _print() async {
    final b = await _build();
    if (b == null) return;
    await Printing.layoutPdf(onLayout: (_) async => b, name: '$_fileName.pdf');
  }

  Future<void> _save() async {
    final b = await _build();
    if (b == null || !mounted) return;
    await pdfIndir(context, b, '$_fileName.pdf');
  }

  /// Uygulama içinde sayfa sayfa, yakınlaştırılabilir önizleme; oradan da
  /// Paylaş, Yazdır ve İndir.
  Future<void> _preview() async {
    final b = await _build();
    if (b == null || !mounted) return;
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => PdfOnizlemeScreen(title: widget.title, fileName: '$_fileName.pdf', bytes: b)));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    Widget sw(String label, bool v, ValueChanged<bool> on, {String? sub}) => SwitchListTile(
          dense: true,
          contentPadding: EdgeInsets.zero,
          value: v,
          activeThumbColor: Colors.white,
          activeTrackColor: c.btn,
          title: Text(label, style: TextStyle(color: c.ink, fontWeight: FontWeight.w700)),
          subtitle: sub == null ? null : Text(sub, style: TextStyle(color: c.sub, fontSize: 12.5)),
          onChanged: busy ? null : (x) => setState(() => on(x)),
        );
    Widget chip(String label, bool sel, VoidCallback on) => ChoiceChip(
          label: Text(label),
          selected: sel,
          showCheckmark: false,
          selectedColor: c.acc,
          labelStyle: TextStyle(fontWeight: FontWeight.w700, color: sel ? (c.dark ? c.bg : Colors.white) : c.ink),
          side: BorderSide(color: sel ? c.acc : c.line),
          backgroundColor: c.card,
          onSelected: busy ? null : (_) => setState(on),
        );
    Widget label(String t) => Padding(
          padding: const EdgeInsets.only(top: 14, bottom: 6),
          child: Text(t, style: TextStyle(fontWeight: FontWeight.w800, color: c.sub, fontSize: 12.5, letterSpacing: .4)),
        );

    final topics = _topics;
    final qCount = isList
        ? _listQuestions.length
        : topics.fold<int>(0, (a, e) {
            final n = validQuestions(e.$1.questions).length;
            return a + (!opt.questions ? 0 : (opt.questionLimit == 0 ? n : math.min(n, opt.questionLimit)));
          });
    final hapCount = mode == PdfMode.haps ? widget.haps.length : (opt.haps ? topics.fold<int>(0, (a, e) => a + e.$1.haps.length) : 0);
    final summary = [
      if (topics.isNotEmpty) tr('{0} konu', [topics.length]),
      if (hapCount > 0) tr('{0} hap bilgi', [hapCount]),
      if (qCount > 0) tr('{0} soru', [qCount]),
    ].join(' · ');
    // Çok büyük belge cihazı yorar: en çok 5.000 soru / 400 konu.
    final tooBig = qCount > 5000 || topics.length > 400;
    final none = topics.isEmpty && !isList && mode != PdfMode.haps && !(isDoc && widget.blocks.isNotEmpty);

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * .9, maxWidth: 640),
        child: ListView(shrinkWrap: true, padding: const EdgeInsets.fromLTRB(20, 12, 20, 20), children: [
          Center(
            child: Container(width: 40, height: 4, decoration: BoxDecoration(color: c.line, borderRadius: BorderRadius.circular(9))),
          ),
          const SizedBox(height: 14),
          Row(children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(color: c.btn, borderRadius: BorderRadius.circular(14)),
              child: const Icon(Icons.picture_as_pdf_rounded, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(tr('PDF olarak al / paylaş'), style: TextStyle(color: c.sub, fontWeight: FontWeight.w700, fontSize: 12.5)),
                Text(widget.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 18)),
              ]),
            ),
          ]),
          if (isExam) ...[
            label(tr('DERSLER')),
            Wrap(spacing: 8, runSpacing: 8, children: [
              chip(tr('Tümü'), subjects.length == _examSubjects.length, () {
                if (subjects.length == _examSubjects.length) {
                  subjects.clear();
                } else {
                  subjects.addAll(_examSubjects.map((s) => s.id));
                }
              }),
              for (final s in _examSubjects)
                chip(s.name, subjects.contains(s.id), () => subjects.contains(s.id) ? subjects.remove(s.id) : subjects.add(s.id)),
            ]),
          ],
          if (isExam || isTopic) ...[
            label(tr('İÇERİK')),
            sw(tr('Konu anlatımı'), opt.lesson, (x) => opt.lesson = x, sub: isExam ? tr('Ayrıntılı anlatım; sınavın tamamında yüzlerce sayfa olabilir') : null),
            sw(tr('Kısa özet'), opt.summary, (x) => opt.summary = x),
            sw(tr('Sınavda çıkar'), opt.mustKnow, (x) => opt.mustKnow = x),
            sw(tr('Hap bilgiler'), opt.haps, (x) => opt.haps = x),
            sw(tr('Sorular'), opt.questions, (x) => opt.questions = x),
            if (opt.questions) ...[
              label(isExam || mode == PdfMode.topics ? tr('KONU BAŞINA SORU') : tr('SORU SAYISI')),
              Wrap(spacing: 8, runSpacing: 8, children: [
                for (final n in const [5, 10, 20, 50, 100, 0])
                  chip(n == 0 ? tr('Tümü') : '$n', opt.questionLimit == n, () => opt.questionLimit = n),
              ]),
            ],
          ],
          if (mode == PdfMode.haps || ((isExam || isTopic) && opt.haps)) ...[
            if (mode == PdfMode.haps) label(tr('İÇERİK')),
            sw(tr('Cevapları boş bırak'), opt.hapsHideBack, (x) => opt.hapsHideBack = x, sub: tr('Hap kartlarının arka yüzü boş kalır: kâğıt üstünde kendini sına')),
          ],
          if (mode == PdfMode.questions && widget.questions.length > 20) ...[
            label(tr('SORU SAYISI')),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final n in const [20, 40, 100, 200, 500, 0])
                if (n == 0 || n < widget.questions.length) chip(n == 0 ? tr('Tümü ({0})', [widget.questions.length]) : '$n', limit == n, () => limit = n),
            ]),
          ],
          if (isDoc) ...[
            const SizedBox(height: 10),
            Text(tr('Metnin tamamı, başlıkları ve dayanaklarıyla A4 sayfalara dizilir.'), style: TextStyle(color: c.sub, height: 1.35)),
          ],
          if (qCount > 0 && mode != PdfMode.haps) ...[
            label(tr('CEVAPLAR')),
            sw(tr('Cevap anahtarı'), opt.answerKey, (x) => opt.answerKey = x,
                sub: mode == PdfMode.result ? tr('Doğru cevaplar ve senin yanlışların tek tabloda') : tr('Sorular cevapsız basılır, anahtar en sonda')),
            sw(tr('Çözümler ve dayanak'), opt.explanations, (x) => opt.explanations = x, sub: tr('Her sorunun açıklaması en sonda')),
          ],
          const SizedBox(height: 10),
          if (summary.isNotEmpty)
            Text(summary, textAlign: TextAlign.center, style: TextStyle(color: c.sub, fontWeight: FontWeight.w600)),
          if (tooBig)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(tr('Bu kadar büyük bir belge hazırlanamaz. Daha az ders ya da konu başına daha az soru seç.'),
                  textAlign: TextAlign.center, style: TextStyle(color: c.bad, fontWeight: FontWeight.w600)),
            ),
          ListenableBuilder(
            listenable: PdfKota.instance..load(),
            builder: (context, _) {
              final k = PdfKota.instance;
              if (k.sinirsiz) {
                return Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    const ProRozet(size: 9),
                    const SizedBox(width: 6),
                    Text(tr('Sınırsız PDF'), style: TextStyle(color: c.sub, fontWeight: FontWeight.w700)),
                  ]),
                );
              }
              return Padding(
                key: const ValueKey('pdf-kalan'),
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  PdfKota.donem == PdfDonem.gun
                      ? tr('Bugün kalan PDF hakkın: {0}/{1} · Pro\'da sınırsız', [k.kalan, PdfKota.sinir])
                      : tr('Bu ay kalan PDF hakkın: {0}/{1} · Pro\'da sınırsız', [k.kalan, PdfKota.sinir]),
                  textAlign: TextAlign.center,
                  style: TextStyle(color: k.kalan == 0 ? c.bad : c.sub, fontWeight: FontWeight.w600),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          if (busy)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Column(children: [
                CircularProgressIndicator(color: c.em),
                const SizedBox(height: 10),
                Text(tr('PDF hazırlanıyor…'), style: TextStyle(color: c.sub)),
              ]),
            )
          else ...[
            Builder(
              builder: (btn) => FilledButton.icon(
                onPressed: none || tooBig ? null : () => _share(btn),
                style: FilledButton.styleFrom(
                  backgroundColor: c.btn,
                  foregroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                icon: const Icon(Icons.ios_share_rounded),
                label: Text(tr('Paylaş'), style: const TextStyle(fontWeight: FontWeight.w800)),
              ),
            ),
            const SizedBox(height: 10),
            Row(children: [
              Expanded(
                child: OutlinedButton.icon(
                  key: const ValueKey('pdf-onizle'),
                  onPressed: none || tooBig ? null : _preview,
                  style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48), foregroundColor: c.ink),
                  icon: const Icon(Icons.visibility_outlined),
                  label: Text(tr('Önizle')),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: none || tooBig ? null : _print,
                  style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48), foregroundColor: c.ink),
                  icon: const Icon(Icons.print_rounded),
                  label: Text(tr('Yazdır')),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  key: const ValueKey('pdf-indir'),
                  onPressed: none || tooBig ? null : _save,
                  style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48), foregroundColor: c.ink),
                  icon: const Icon(Icons.download_rounded),
                  label: Text(tr('İndir')),
                ),
              ),
            ]),
          ],
        ]),
      ),
    );
  }
}

extension on Topic {
  /// Güncel mevzuata göre geçersizleşen sorular PDF'e girmez.
  Topic get withValidQuestions => Topic(
        id: id,
        title: title,
        minutes: minutes,
        summary: summary,
        mustKnow: mustKnow,
        haps: haps,
        questions: validQuestions(questions),
        source: source,
      );
}

/// PDF'i cihaza indirir (Android/iOS'ta konum seçilir, bilgisayarda
/// "Farklı kaydet" penceresi açılır).
Future<void> pdfIndir(BuildContext context, Uint8List bytes, String fileName) async {
  final m = ScaffoldMessenger.of(context);
  try {
    final path = await FilePicker.saveFile(fileName: fileName, bytes: bytes, mimeType: 'application/pdf');
    if (path != null) m.showSnackBar(SnackBar(content: Text(tr('PDF indirildi.'))));
  } catch (_) {
    m.showSnackBar(SnackBar(content: Text(tr('PDF indirilemedi.'))));
  }
}

/// Hazır PDF'in uygulama içi önizlemesi: sayfalar ekrana geldikçe çizilir
/// (yüzlerce sayfalık belgede de bellek dolmaz); iki parmakla, Ctrl + tekerlek
/// ya da köşedeki düğmelerle yakınlaştırılır. Altta Yazdır, Paylaş, İndir.
class PdfOnizlemeScreen extends StatelessWidget {
  final String title;
  final String fileName;
  final Uint8List bytes;
  const PdfOnizlemeScreen({super.key, required this.title, required this.fileName, required this.bytes});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Scaffold(
      appBar: AppBar(
        title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
        actions: [
          Builder(
            builder: (btn) => IconButton(
              tooltip: tr('Paylaş'),
              icon: const Icon(Icons.ios_share_rounded),
              onPressed: () {
                final box = btn.findRenderObject() as RenderBox?;
                Printing.sharePdf(bytes: bytes, filename: fileName, subject: title, bounds: box == null ? null : box.localToGlobal(Offset.zero) & box.size);
              },
            ),
          ),
          IconButton(tooltip: tr('İndir'), icon: const Icon(Icons.download_rounded), onPressed: () => pdfIndir(context, bytes, fileName)),
          const SizedBox(width: 4),
        ],
      ),
      body: ZoomPdfPreview(
        makePdf: (_) async => bytes,
        pdfFileName: fileName,
        maxPageWidth: 820,
        onDownload: () => pdfIndir(context, bytes, fileName),
        scrollViewDecoration: BoxDecoration(color: c.bg),
        pageDecoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(6),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: .18), blurRadius: 18, offset: const Offset(0, 6))],
        ),
        actionBarTheme: PdfActionBarTheme(backgroundColor: c.dark ? c.card : const Color(0xFF0F1B3D), iconColor: Colors.white),
      ),
    );
  }
}

/// Üst çubukta "PDF olarak al / paylaş" düğmesi (her ekranda aynı simge).
class PdfButton extends StatelessWidget {
  final VoidCallback onPressed;
  const PdfButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) => IconButton(
        key: key ?? const ValueKey('pdf-al'),
        tooltip: tr('PDF olarak al / paylaş'),
        onPressed: onPressed,
        icon: const Icon(Icons.picture_as_pdf_outlined),
      );
}
