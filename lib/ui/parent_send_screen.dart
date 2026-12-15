import 'dart:async';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../bank/bank_analysis.dart';
import '../bank/bank_store.dart';
import '../core/legal.dart';
import '../core/models.dart';
import '../core/pro.dart';
import '../core/report.dart';
import '../core/scoring.dart';
import '../core/store.dart';
import '../l10n/l10n.dart';
import '../main.dart';
import '../reports/pdf_documents.dart';
import '../reports/student_bundle.dart' show StudentDoc;
import 'exam_screen.dart';
import 'pro_screen.dart';
import 'student_bundle_screen.dart';
import 'illustrations.dart';
import 'theme.dart';
import 'service_cards.dart' show LayoutToggle, TileGrid;
import 'widgets.dart';
import 'ad_slot.dart';
import '../core/ads.dart';
import 'sheet.dart';

/// Velilere toplu gönderim ekranını açar.
Future<void> openBulkParentSend(BuildContext context, Exam exam) async {
  final store = StoreScope.of(context);
  if (store.resultsOf(exam).where((r) => r.sheet.studentId != null).isEmpty) {
    return toast(context, tr('Göndermek için önce kâğıt okutun.'));
  }
  if (!await requirePro(context, ProFeature.bulkParent) || !context.mounted) return;
  await Navigator.of(context).push(MaterialPageRoute(builder: (_) => ParentSendScreen(examId: exam.id)));
}

/// Telefon numarasını WhatsApp bağlantısı için uluslararası biçime çevirir
/// (yalnız rakamlar, ülke koduyla). Türkiye'de 0 ile başlayan ya da 10
/// haneli 5xx numaralara 90 eklenir. Geçersizse null.
String? whatsappNumber(String phone, {String country = 'tr'}) {
  final raw = phone.trim();
  if (raw.isEmpty) return null;
  var d = raw.replaceAll(RegExp(r'\D'), '');
  if (raw.startsWith('+')) return d.length >= 8 ? d : null;
  if (d.startsWith('00')) return d.substring(2).length >= 8 ? d.substring(2) : null;
  if (country == 'tr') {
    if (d.length == 11 && d.startsWith('05')) d = '9$d';
    if (d.length == 10 && d.startsWith('5')) d = '90$d';
  }
  return d.length >= 8 ? d : null;
}

/// Önizleme/test için telefon (true) ya da bilgisayar (false) gibi davran.
bool? parentSendDebugMobile;

bool get _isMobile => parentSendDebugMobile ?? (Platform.isAndroid || Platform.isIOS);

/// Karnenin veliye gidebileceği yollar.
enum ParentChannel {
  /// Telefon varsa WhatsApp, e-posta varsa e-posta, yoksa paylaşım menüsü.
  auto,

  /// Cihazın paylaşım menüsü: PDF karne + hazır mesaj (her uygulama).
  share,

  /// WhatsApp: hazır mesaj (sonuç özetiyle), veli numarasına doğrudan.
  whatsapp,

  /// WhatsApp: PDF karne + mesaj. Telefonda paylaşım menüsü, bilgisayarda
  /// PDF kaydedilir, klasörü ve WhatsApp sohbeti açılır.
  whatsappPdf,

  /// E-posta: PDF karne ekli (telefonda paylaşım menüsü, bilgisayarda PDF
  /// kaydedilir ve e-posta programı açılır).
  emailPdf,

  /// E-posta: yalnız mesaj (sonuç özetiyle).
  email,

  /// SMS / iMessage: kısa sonuç mesajı.
  sms,

  /// Telegram: mesaj.
  telegram,

  /// Viber: mesaj.
  viber,

  /// LINE: mesaj.
  line,

  /// PDF karneyi cihaza kaydet.
  savePdf,

  /// Mesajı panoya kopyala.
  copy;

  static ParentChannel byName(String name) => values.where((c) => c.name == name).firstOrNull ?? auto;

  String get label => switch (this) {
        auto => tr('Otomatik'),
        share => tr('Paylaşım menüsü (PDF + mesaj)'),
        whatsapp => tr('WhatsApp mesajı'),
        whatsappPdf => tr('WhatsApp (PDF karneyle)'),
        emailPdf => tr('E-posta (PDF karne ekli)'),
        email => tr('E-posta mesajı'),
        sms => tr('SMS'),
        telegram => 'Telegram',
        viber => 'Viber',
        line => 'LINE',
        savePdf => tr('PDF olarak kaydet'),
        copy => tr('Mesajı kopyala'),
      };

  String get hint => switch (this) {
        auto => tr('Telefon kayıtlıysa WhatsApp, e-posta kayıtlıysa e-posta, ikisi de yoksa paylaşım menüsü.'),
        share => _mobile
            ? tr('WhatsApp, e-posta, Telegram, Drive… istediğiniz uygulamayı seçin.')
            : tr('Bilgisayarın paylaşım penceresi açılır: e-posta, WhatsApp, Teams, yakındaki cihazlar…'),
        whatsapp => tr('Velinin sohbeti mesaj yazılmış olarak açılır; numara yoksa kişiyi siz seçersiniz.'),
        whatsappPdf => _mobile
            ? tr('Paylaşım menüsünden WhatsApp\'ı seçin; karne ve mesaj birlikte gider.')
            : tr('PDF kaydedilir ve klasörü açılır, WhatsApp sohbeti mesajla açılır; PDF\'i sohbete sürükleyin.'),
        emailPdf => _mobile
            ? tr('Paylaşım menüsünden e-posta uygulamanızı seçin; karne ekli, konu ve mesaj hazır.')
            : tr('PDF kaydedilir ve klasörü açılır, e-posta programı alıcı, konu ve mesajla açılır; PDF\'i e-postaya sürükleyin.'),
        email => tr('E-posta programı alıcı, konu ve sonuç özetiyle açılır.'),
        sms => tr('Mesajlar uygulaması kısa sonuç mesajıyla açılır.'),
        telegram || viber || line => tr('Uygulama mesaj yazılmış olarak açılır; veliyi siz seçersiniz. Mesaj panoya da kopyalanır.'),
        savePdf => tr('Karne PDF\'i cihaza kaydedilir; istediğiniz yoldan gönderebilirsiniz.'),
        copy => tr('Mesajı herhangi bir uygulamaya yapıştırabilirsiniz.'),
      };

  IconData get icon => switch (this) {
        auto => Icons.auto_awesome_rounded,
        share => Icons.ios_share_rounded,
        whatsapp => Icons.chat_rounded,
        whatsappPdf => Icons.chat_outlined,
        emailPdf => Icons.attach_email_outlined,
        email => Icons.email_outlined,
        sms => Icons.sms_outlined,
        telegram => Icons.send_rounded,
        viber => Icons.forum_outlined,
        line => Icons.mark_chat_unread_outlined,
        savePdf => Icons.download_rounded,
        copy => Icons.copy_rounded,
      };

  Color get color => switch (this) {
        whatsapp || whatsappPdf => const Color(0xFF25D366),
        email || emailPdf => const Color(0xFF3B82F6),
        sms => const Color(0xFF8B5CF6),
        telegram => const Color(0xFF229ED9),
        viber => const Color(0xFF7360F2),
        line => const Color(0xFF06C755),
        share => NColors.emerald,
        _ => const Color(0xFF64748B),
      };

  /// Bu yol karneyi PDF olarak gönderir mi?
  bool get withPdf => this == share || this == whatsappPdf || this == emailPdf || this == savePdf;

  /// Bu cihazda kullanılabilir mi? (Windows'ta SMS uygulaması yok.)
  bool get available => switch (this) {
        sms => _isMobile || Platform.isMacOS,
        _ => true,
      };

  /// Gönderim sonrası "gönderildi" işaretlenir mi? (Kaydet/kopyala hayır.)
  bool get marksSent => this != savePdf && this != copy;

  static bool get _mobile => _isMobile;
}

/// Veli mesajı şablonundaki yer tutucular ve ekranda görünen adları.
List<(String, String)> get parentTokens => [
      ('{student}', tr('Öğrenci adı')),
      ('{class}', tr('Sınıf / şube')),
      ('{exam}', tr('Sınav adı')),
      ('{date}', tr('Tarih')),
      ('{score}', tr('Puan')),
      ('{max}', tr('Tam puan')),
      ('{mean}', tr('Sınıf ortalaması')),
      ('{correct}', tr('Doğru')),
      ('{wrong}', tr('Yanlış')),
      ('{blank}', tr('Boş')),
      ('{topics}', tr('Çalışması gereken konular')),
      ('{teacher}', tr('Öğretmen')),
      ('{school}', tr('Okul')),
    ];

/// Hazır veli mesajının yer tutuculu hâli (şablon düzenleyicinin başlangıcı).
String defaultParentTemplate() => tr(
    'Sayın Velimiz,\n\n{0} adlı öğrencimizin "{1}" ({2}) sınav sonucu:\nPuanı: {3} / {4} · Doğru {5}, yanlış {6}, boş {7} · Sınıf ortalaması: {8}{9}\n\nSaygılarımızla,\n{10}{11}',
    ['{student}', '{exam}', '{date}', '{score}', '{max}', '{correct}', '{wrong}', '{blank}', '{mean}',
      tr('\nÇalışması gereken konular: {0}', ['{topics}']), '{teacher}', '\n{school}']);

/// Şablonu doldurur. Değeri boş kalan yer tutucunun bulunduğu satır atlanır
/// (ör. konu yoksa "Çalışması gereken konular" satırı, okul yoksa okul satırı).
String fillParentTemplate(String template, Map<String, String> values) {
  final out = <String>[];
  for (final line in template.split('\n')) {
    var l = line, drop = false;
    for (final e in values.entries) {
      if (!l.contains(e.key)) continue;
      if (e.value.trim().isEmpty) drop = true;
      l = l.replaceAll(e.key, e.value);
    }
    if (!drop) out.add(l);
  }
  return out.join('\n').replaceAll(RegExp(r'\n{3,}'), '\n\n').trim();
}

/// Veliye gidecek mesaj. Öğretmenin şablonu varsa (ve veli uygulamanın
/// dilini konuşuyorsa) şablon, yoksa velinin dilinde hazır mesaj.
/// [attachment]: karne PDF'i ekte gidiyorsa kısa mesaj, gitmiyorsa sonuç özeti.
String parentText(AppStore store, Exam exam, Student st, Result r, double mean, {bool attachment = false}) {
  final ownLang = st.parentLanguage.isEmpty || st.parentLanguage == L10n.code;
  if (store.parentTemplate.trim().isNotEmpty && ownLang) {
    final weak = BankAnalysis.studyTopics(exam, [r], BankStore.instance, only: [st.id])[st.id] ?? const [];
    final teacher = store.school.teacher.trim().isEmpty ? tr('Ders öğretmeni') : store.school.teacher.trim();
    return fillParentTemplate(store.parentTemplate, {
      '{student}': st.fullName,
      '{class}': st.className,
      '{exam}': exam.name,
      '{date}': dmy(exam.date),
      '{score}': fmt1(r.score),
      '{max}': fmt1(exam.rule.maxScore),
      '{mean}': fmt1(mean),
      '{correct}': '${r.correct}',
      '{wrong}': '${r.wrong}',
      '{blank}': '${r.blank}',
      '{topics}': weak.map((w) => w.$1).join(', '),
      '{teacher}': teacher,
      '{school}': store.school.name.trim(),
    });
  }
  return inLanguageSync(st.parentLanguage, () => parentMessage(store, exam, st, r, mean, withSummary: !attachment));
}

String _safeName(String s) => s.replaceAll(RegExp(r'[\\/:*?"<>|\n\r\t]'), '').trim().replaceAll(' ', '_');

/// Karneyi veliye göndermeyi yürütür (tek öğrenci). Tüm platformlarda
/// (Android, iOS, Windows, macOS) çalışan yolları seçer.
class ParentSender {
  final BuildContext context;
  final Exam exam;
  final Student student;
  final Result result;
  final double mean;
  ParentSender(this.context, this.exam, this.student, this.result, this.mean);

  static bool get _mobile => _isMobile;

  AppStore get _store => StoreScope.of(context);

  String get subject =>
      inLanguageSync(student.parentLanguage, () => tr('{0} – {1} sınav karnesi', [student.fullName, exam.name]));

  String message({bool attachment = false}) => parentText(_store, exam, student, result, mean, attachment: attachment);

  String get fileName => '${_safeName(student.fullName)}_${_safeName(exam.name)}_karne.pdf';

  Future<Uint8List> pdf() {
    final store = _store;
    final results = store.resultsOf(exam);
    return inLanguage(
        student.parentLanguage,
        () => buildStudentCardsPdf(
            exam: exam,
            results: results,
            students: store.studentById,
            onlyStudentId: student.id,
            school: store.reportSchool,
            notes: developmentNotes(store, [student.id]),
            history: developmentHistory(store, exam, [student.id]),
            studyTopics: BankAnalysis.studyTopics(exam, results, BankStore.instance, only: [student.id])));
  }

  /// Otomatik yolun bu öğrenci için seçtiği yol.
  ParentChannel resolve(ParentChannel ch) {
    if (ch != ParentChannel.auto) return ch;
    if (student.parentPhones.isNotEmpty) return ParentChannel.whatsapp;
    if (student.parentEmails.isNotEmpty) return _mobile ? ParentChannel.emailPdf : ParentChannel.email;
    return ParentChannel.share;
  }

  Rect? get _origin {
    final box = context.findRenderObject();
    if (box is RenderBox && box.hasSize) return box.localToGlobal(Offset.zero) & box.size;
    final size = MediaQuery.maybeSizeOf(context);
    return size == null ? null : Rect.fromCenter(center: size.center(Offset.zero), width: 2, height: 2);
  }

  /// Gönderir. [phone]/[emails] verilmezse kayıtlı olanlar kullanılır;
  /// [text] verilirse hazır mesaj yerine o gider. Veliye gerçekten bir şey
  /// açıldıysa true döner ("gönderildi" işareti için).
  Future<bool> send(ParentChannel channel, {String? phone, List<String>? emails, String? text}) async {
    final ch = resolve(channel);
    final phones = phone != null ? [phone] : student.parentPhones;
    final mails = emails ?? student.parentEmails;
    final body = text ?? message(attachment: ch.withPdf);
    try {
      switch (ch) {
        case ParentChannel.auto:
        case ParentChannel.share:
          return await _shareFile(await pdf(), body, emails: mails);
        case ParentChannel.whatsapp:
          return await _open(_whatsappUri(phones.firstOrNull, body), tr('WhatsApp açılamadı.'));
        case ParentChannel.whatsappPdf:
          if (_mobile) {
            _toast(tr('Paylaşım menüsünden WhatsApp\'ı seçin.'));
            return await _shareFile(await pdf(), body);
          }
          final f = await _saveToFolder(await pdf());
          await _reveal(f);
          await _copy(body, silent: true);
          _toast(tr('Karne kaydedildi: {0}. WhatsApp sohbetine sürükleyin.', [f.path]));
          return await _open(_whatsappUri(phones.firstOrNull, body), tr('WhatsApp açılamadı.'));
        case ParentChannel.emailPdf:
          if (_mobile) return await _shareFile(await pdf(), body, emails: mails);
          final f = await _saveToFolder(await pdf());
          await _reveal(f);
          _toast(tr('Karne kaydedildi: {0}. E-postaya ek olarak sürükleyin.', [f.path]));
          return await _open(_mailUri(mails, body), tr('E-posta programı açılamadı.'));
        case ParentChannel.email:
          return await _open(_mailUri(mails, body), tr('E-posta programı açılamadı.'));
        case ParentChannel.sms:
          return await _open(_smsUri(phones, body), tr('Mesajlar uygulaması açılamadı.'));
        case ParentChannel.telegram:
          await _copy(body, silent: true);
          final n = phones.isEmpty ? null : whatsappNumber(phones.first, country: L10n.code);
          final ok = await launchUrl(
              Uri.parse('https://t.me/share/url?url=${Uri.encodeComponent(downloadUrl)}&text=${Uri.encodeComponent(body)}'),
              mode: LaunchMode.externalApplication);
          if (!ok && n != null) return await _open(Uri.parse('https://t.me/+$n'), tr('Telegram açılamadı.'));
          if (!ok) _toast(tr('Telegram açılamadı.'));
          return ok;
        case ParentChannel.viber:
          await _copy(body, silent: true);
          return await _open(Uri.parse('viber://forward?text=${Uri.encodeComponent(body)}'), tr('Viber açılamadı. Mesaj panoya kopyalandı.'));
        case ParentChannel.line:
          await _copy(body, silent: true);
          return await _open(Uri.parse('https://line.me/R/share?text=${Uri.encodeComponent(body)}'), tr('LINE açılamadı. Mesaj panoya kopyalandı.'));
        case ParentChannel.savePdf:
          await _save(await pdf());
          return false;
        case ParentChannel.copy:
          await _copy(body);
          return false;
      }
    } catch (e) {
      _toast(tr('Karne paylaşılamadı: {0}', [errorText(e)]));
      return false;
    }
  }

  void _toast(String msg) {
    if (context.mounted) toast(context, msg);
  }

  Future<void> _copy(String text, {bool silent = false}) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!silent) _toast(tr('Mesaj panoya kopyalandı.'));
  }

  Future<bool> _open(Uri uri, String failMsg) async {
    var ok = false;
    try {
      ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {}
    if (!ok) _toast(failMsg);
    return ok;
  }

  Uri _whatsappUri(String? phone, String body) {
    final n = phone == null ? null : whatsappNumber(phone, country: L10n.code);
    return Uri.parse('https://wa.me/${n ?? ''}?text=${Uri.encodeComponent(body)}');
  }

  Uri _mailUri(List<String> to, String body) => Uri.parse(
      'mailto:${to.map(Uri.encodeComponent).join(',')}?subject=${Uri.encodeComponent(subject)}&body=${Uri.encodeComponent(body)}');

  Uri _smsUri(List<String> phones, String body) {
    final nums = [
      for (final p in phones)
        if (whatsappNumber(p, country: L10n.code) case final n?) '+$n' else p.replaceAll(RegExp(r'[^\d+]'), ''),
    ];
    final b = Uri.encodeComponent(body);
    if (Platform.isIOS || Platform.isMacOS) {
      if (nums.length > 1) return Uri.parse('sms:/open?addresses=${nums.join(',')}&body=$b');
      return Uri.parse('sms:${nums.firstOrNull ?? ''}&body=$b');
    }
    return Uri.parse('sms:${nums.join(',')}?body=$b');
  }

  /// Paylaşım menüsü: PDF + mesaj. Telefonda sistem menüsü; Windows 10+ ve
  /// macOS'ta bilgisayarın paylaşım penceresi. Pencere açılamazsa (eski
  /// Windows) PDF kaydedilip klasörü ve e-posta programı açılır.
  Future<bool> _shareFile(Uint8List bytes, String body, {List<String> emails = const []}) async {
    final origin = _origin;
    if (_mobile) {
      return Printing.sharePdf(
          bytes: bytes, filename: fileName, subject: subject, body: body, emails: emails.isEmpty ? null : emails, bounds: origin);
    }
    final dir = await getTemporaryDirectory();
    final f = File('${dir.path}${Platform.pathSeparator}$fileName');
    await f.writeAsBytes(bytes, flush: true);
    try {
      final r = await SharePlus.instance.share(ShareParams(
        files: [XFile(f.path, mimeType: 'application/pdf')],
        text: body,
        subject: subject,
        title: subject,
        sharePositionOrigin: origin,
      ));
      return r.status != ShareResultStatus.dismissed;
    } catch (_) {
      final saved = await _saveToFolder(bytes);
      await _reveal(saved);
      _toast(tr('Karne kaydedildi: {0}. E-postaya ek olarak sürükleyin.', [saved.path]));
      return _open(_mailUri(emails, body), tr('E-posta programı açılamadı.'));
    }
  }

  /// Bilgisayarda İndirilenler › Netice Karneler › sınav klasörüne kaydeder.
  Future<File> _saveToFolder(Uint8List bytes) async {
    final base = await getDownloadsDirectory() ?? await getApplicationDocumentsDirectory();
    final sep = Platform.pathSeparator;
    final dir = Directory('${base.path}${sep}Netice$sep${_safeName(exam.name)}');
    await dir.create(recursive: true);
    final f = File('${dir.path}$sep$fileName');
    await f.writeAsBytes(bytes, flush: true);
    return f;
  }

  Future<void> _reveal(File f) async {
    try {
      if (Platform.isWindows) {
        await Process.start('explorer.exe', ['/select,', f.path]);
      } else if (Platform.isMacOS) {
        await Process.start('open', ['-R', f.path]);
      } else {
        await launchUrl(Uri.directory(f.parent.path));
      }
    } catch (_) {}
  }

  Future<void> _save(Uint8List bytes) async {
    if (!_mobile) {
      final f = await _saveToFolder(bytes);
      await _reveal(f);
      _toast(tr('Karne kaydedildi: {0}', [f.path]));
      return;
    }
    final path = await FilePicker.saveFile(fileName: fileName, bytes: bytes, mimeType: 'application/pdf');
    if (path != null) _toast(tr('Kaydedildi.'));
  }
}

/// Tek öğrencinin karnesini veliye gönderme penceresi: tüm yollar, iki veli
/// telefonu, e-posta, mesajı bu gönderim için düzenleme. Gönderildiyse true.
Future<bool> showParentSendSheet(BuildContext context, Exam exam, Student st) async {
  final store = StoreScope.of(context);
  final results = store.resultsOf(exam);
  final r = results.where((x) => x.sheet.studentId == st.id).firstOrNull;
  if (r == null) return false;
  final mean = ExamReport.build(exam, results).stats.mean;
  final sent = await showSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    builder: (ctx) => _ParentSendSheet(exam: exam, student: st, result: r, mean: mean),
  );
  if (sent == true) store.markParentSent(exam.id, st.id);
  return sent == true;
}

class _ParentSendSheet extends StatefulWidget {
  final Exam exam;
  final Student student;
  final Result result;
  final double mean;
  const _ParentSendSheet({required this.exam, required this.student, required this.result, required this.mean});

  @override
  State<_ParentSendSheet> createState() => _ParentSendSheetState();
}

class _ParentSendSheetState extends State<_ParentSendSheet> {
  String? _custom;
  bool _busy = false;

  ParentSender get _sender => ParentSender(context, widget.exam, widget.student, widget.result, widget.mean);

  Future<void> _go(ParentChannel ch, {String? phone, List<String>? emails}) async {
    setState(() => _busy = true);
    final ok = await _sender.send(ch, phone: phone, emails: emails, text: _custom);
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok && ch.marksSent) Navigator.pop(context, true);
  }

  Future<void> _editOnce() async {
    final text = await editParentText(context, _custom ?? _sender.message(), title: tr('Bu mesajı düzenle'));
    if (text != null) setState(() => _custom = text);
  }

  @override
  Widget build(BuildContext context) {
    final st = widget.student;
    final t = Theme.of(context);
    final phones = st.parentPhones;
    final mails = st.parentEmails;
    final preview = _custom ?? _sender.message();
    String who(int i, String p) => phones.length > 1 ? tr('{0}. veli: {1}', [i + 1, p]) : p;

    Widget tile(ParentChannel ch, {String? to, String? phone, List<String>? emails}) => ListTile(
          enabled: !_busy,
          leading: CircleAvatar(backgroundColor: ch.color.withValues(alpha: 0.15), child: Icon(ch.icon, color: ch.color)),
          title: Text(to == null ? ch.label : '${ch.label} · $to', style: const TextStyle(fontWeight: FontWeight.w600)),
          subtitle: Text(ch.hint),
          onTap: () => _go(ch, phone: phone, emails: emails),
        );

    final groups = <(String, List<Widget>)>[
      (tr('Veliye doğrudan'), [
        for (final (i, p) in phones.indexed) ...[
          tile(ParentChannel.whatsapp, to: who(i, p), phone: p),
          if (ParentChannel.sms.available) tile(ParentChannel.sms, to: who(i, p), phone: p),
        ],
        if (phones.length > 1 && ParentChannel.sms.available) tile(ParentChannel.sms, to: tr('İki veliye birden')),
        if (mails.isNotEmpty) ...[
          tile(ParentChannel.emailPdf, to: mails.join(', ')),
          tile(ParentChannel.email, to: mails.join(', ')),
        ],
        if (phones.isEmpty && mails.isEmpty)
          ListTile(
            leading: const Icon(Icons.info_outline_rounded),
            title: Text(tr('Bu öğrencinin veli telefonu ya da e-postası kayıtlı değil.')),
            subtitle: Text(tr('Sınıflar ekranında öğrenciyi düzenleyerek ya da Excel listesine "Veli Telefonu", "2. Veli Telefonu", "Veli E-posta" sütunları ekleyerek girebilirsiniz. Aşağıdaki yollarla veliyi kendiniz seçebilirsiniz.')),
          ),
      ]),
      (tr('Uygulama seçerek'), [
        tile(ParentChannel.share),
        if (phones.isEmpty) tile(ParentChannel.whatsapp),
        tile(ParentChannel.whatsappPdf, phone: phones.firstOrNull),
        if (mails.isEmpty) tile(ParentChannel.emailPdf),
        if (phones.isEmpty && ParentChannel.sms.available) tile(ParentChannel.sms),
        tile(ParentChannel.telegram),
        tile(ParentChannel.viber),
        tile(ParentChannel.line),
      ]),
      (tr('Diğer'), [
        tile(ParentChannel.savePdf),
        tile(ParentChannel.copy),
      ]),
    ];

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.85,
      maxChildSize: 0.95,
      builder: (ctx, scroll) => ListView(controller: scroll, padding: const EdgeInsets.fromLTRB(8, 0, 8, 24), children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(tr('{0} – veliye gönder', [st.fullName]), style: t.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
        ),
        if (_busy) const Padding(padding: EdgeInsets.all(8), child: LinearProgressIndicator()),
        Card(
          margin: const EdgeInsets.all(12),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 8, 8),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Icon(Icons.notes_rounded, size: 18, color: t.colorScheme.primary),
                const SizedBox(width: 6),
                Expanded(child: Text(tr('Gidecek mesaj'), style: const TextStyle(fontWeight: FontWeight.w700))),
                TextButton.icon(onPressed: _editOnce, icon: const Icon(Icons.edit_outlined, size: 18), label: Text(tr('Düzenle'))),
              ]),
              Text(preview, maxLines: 6, overflow: TextOverflow.ellipsis, style: t.textTheme.bodySmall),
              if (_custom == null && (st.parentLanguage.isNotEmpty && st.parentLanguage != L10n.code))
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                      tr('Mesaj ve karne velinin dilinde: {0}', ['${AppLanguage.byCode(st.parentLanguage).flag} ${AppLanguage.byCode(st.parentLanguage).name}']),
                      style: t.textTheme.labelSmall),
                ),
            ]),
          ),
        ),
        for (final (title, tiles) in groups)
          if (tiles.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: Text(title, style: t.textTheme.labelLarge?.copyWith(color: t.colorScheme.primary, fontWeight: FontWeight.w700)),
            ),
            ...tiles,
          ],
      ]),
    );
  }
}

/// Mesaj metnini düzenleme penceresi. [template] ise yer tutucu çipleri ve
/// "Hazır mesaja dön" düğmesi gösterilir. Vazgeçilirse null; hazır mesaja
/// dönülürse boş metin döner.
Future<String?> editParentText(BuildContext context, String initial, {required String title, bool template = false}) {
  final c = TextEditingController(text: initial);
  return showDialog<String>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: SizedBox(
        width: 560,
        child: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (template) ...[
              Text(tr('Süslü parantezli alanlar her öğrenci için kendiliğinden doldurulur. Eklemek için dokunun. Değeri boş kalan alanın satırı atlanır.'),
                  style: Theme.of(ctx).textTheme.bodySmall),
              const SizedBox(height: 8),
              Wrap(spacing: 6, runSpacing: 6, children: [
                for (final (token, label) in parentTokens)
                  ActionChip(
                    avatar: const Icon(Icons.add_rounded, size: 16),
                    label: Text(label),
                    tooltip: token,
                    onPressed: () {
                      final sel = c.selection;
                      final at = sel.isValid ? sel.start : c.text.length;
                      final end = sel.isValid ? sel.end : c.text.length;
                      c.value = TextEditingValue(
                          text: c.text.replaceRange(at, end, token), selection: TextSelection.collapsed(offset: at + token.length));
                    },
                  ),
              ]),
              const SizedBox(height: 12),
            ],
            TextField(
              controller: c,
              autofocus: !template,
              minLines: 8,
              maxLines: 16,
              keyboardType: TextInputType.multiline,
              decoration: const InputDecoration(border: OutlineInputBorder()),
            ),
            if (template) ...[
              const SizedBox(height: 8),
              Text(tr('Velinin dili uygulamanın dilinden farklıysa hazır mesaj velinin dilinde gider.'),
                  style: Theme.of(ctx).textTheme.bodySmall),
            ],
          ]),
        ),
      ),
      actions: [
        if (template) TextButton(onPressed: () => Navigator.pop(ctx, ''), child: Text(tr('Hazır mesaja dön'))),
        TextButton(onPressed: () => Navigator.pop(ctx), child: Text(tr('Vazgeç'))),
        FilledButton(onPressed: () => Navigator.pop(ctx, c.text.trim()), child: Text(tr('Kaydet'))),
      ],
    ),
  );
}

/// Bir sınavın karnelerini velilere sırayla gönderme ekranı: seçilen yolla
/// (WhatsApp, e-posta, SMS, Telegram, paylaşım menüsü…) her öğrenci için
/// hazır mesaj açılır; gönderilenler işaretlenir, uygulamaya dönünce
/// sıradaki kendiliğinden açılabilir.
class ParentSendScreen extends StatefulWidget {
  final String examId;
  const ParentSendScreen({super.key, required this.examId});

  @override
  State<ParentSendScreen> createState() => _ParentSendScreenState();
}

class _ParentSendScreenState extends State<ParentSendScreen> {
  bool _busy = false;
  bool _waiting = false; // gönderim başladı, uygulamaya dönüş bekleniyor
  bool _leftApp = false;
  Timer? _timer;
  late final AppLifecycleListener _life;

  @override
  void initState() {
    super.initState();
    _life = AppLifecycleListener(
      onInactive: () => _leftApp = true,
      onHide: () => _leftApp = true,
      onPause: () => _leftApp = true,
      onResume: () {
        if (_waiting && _leftApp) _scheduleNext();
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _life.dispose();
    super.dispose();
  }

  List<(Student, Result)> _rows(AppStore store, Exam exam) => [
        for (final r in store.resultsOf(exam))
          if (store.studentById[r.sheet.studentId] case final st?) (st, r),
      ]..sort((a, b) => alphaKey(a.$1.fullName).compareTo(alphaKey(b.$1.fullName)));

  double _mean(AppStore store, Exam exam) => ExamReport.build(exam, store.resultsOf(exam)).stats.mean;

  Future<void> _send(Exam exam, Student st, Result r) async {
    final store = StoreScope.of(context);
    final ch = ParentChannel.byName(store.parentChannel);
    setState(() => _busy = true);
    _leftApp = false;
    final sender = ParentSender(context, exam, st, r, _mean(store, exam));
    final resolved = sender.resolve(ch);
    final ok = await sender.send(ch);
    if (!mounted) return;
    setState(() => _busy = false);
    if (!ok || !resolved.marksSent) return;
    store.markParentSent(exam.id, st.id);
    if (!store.parentAutoNext) return;
    _waiting = true;
    // Uygulamadan çıkılmadıysa (ör. paylaşım penceresi kapandı) kısa süre sonra sıradaki.
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted && _waiting && !_leftApp) _scheduleNext();
    });
  }

  void _scheduleNext() {
    _waiting = false;
    final store = StoreScope.of(context);
    final exam = store.examById(widget.examId);
    if (exam == null || !store.parentAutoNext) return;
    final next = _rows(store, exam).where((x) => !store.parentSentFor(exam.id, x.$1.id)).firstOrNull;
    if (next == null) return toast(context, tr('Hepsi gönderildi'));
    final messenger = ScaffoldMessenger.of(context)..clearSnackBars();
    _timer?.cancel();
    messenger.showSnackBar(SnackBar(
      content: Text(tr('Sıradaki 3 saniye içinde açılıyor: {0}', [next.$1.fullName])),
      duration: const Duration(seconds: 3),
      persist: false,
      action: SnackBarAction(label: tr('Durdur'), onPressed: () => _timer?.cancel()),
    ));
    _timer = Timer(const Duration(seconds: 3), () {
      if (mounted && !store.parentSentFor(exam.id, next.$1.id)) _send(exam, next.$1, next.$2);
    });
  }

  Future<void> _editTemplate() async {
    final store = StoreScope.of(context);
    final text = await editParentText(
        context, store.parentTemplate.trim().isEmpty ? defaultParentTemplate() : store.parentTemplate,
        title: tr('Veli mesajı şablonu'), template: true);
    if (text == null || !mounted) return;
    store.setParentSendPrefs(template: text == defaultParentTemplate() ? '' : text);
    toast(context, text.isEmpty ? tr('Hazır mesaj kullanılacak.') : tr('Kaydedildi.'));
  }

  Future<void> _pickChannel() async {
    final store = StoreScope.of(context);
    final picked = await showSheet<ParentChannel>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => ListView(shrinkWrap: true, padding: const EdgeInsets.only(bottom: 24), children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
          child: Text(tr('Gönderim yolu'), style: Theme.of(ctx).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
        ),
        for (final ch in ParentChannel.values)
          if (ch.available && ch.marksSent)
            ListTile(
              onTap: () => Navigator.pop(ctx, ch),
              selected: ch == ParentChannel.byName(store.parentChannel),
              leading: Icon(ch.icon, color: ch.color),
              trailing: ch == ParentChannel.byName(store.parentChannel) ? const Icon(Icons.check_circle_rounded) : null,
              title: Text(ch.label, style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(ch.hint),
            ),
      ]),
    );
    if (picked != null) store.setParentSendPrefs(channel: picked.name);
  }

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final exam = store.examById(widget.examId);
    if (exam == null) return const Scaffold();
    final rows = _rows(store, exam);
    final sent = rows.where((x) => store.parentSentFor(exam.id, x.$1.id)).length;
    final next = rows.where((x) => !store.parentSentFor(exam.id, x.$1.id)).firstOrNull;
    final phones = rows.where((x) => x.$1.parentPhones.isNotEmpty).length;
    final mails = rows.where((x) => x.$1.parentEmails.isNotEmpty).length;
    final channel = ParentChannel.byName(store.parentChannel);
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;

    return Scaffold(
      bottomNavigationBar: const AdBannerBar(AdPage.parentSend),
      appBar: AppBar(
        title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(tr('Velilere toplu gönder')),
          Text('${exam.name} · ${exam.className}', style: t.textTheme.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
        ]),
        actions: [
          IconButton(tooltip: tr('Veli mesajı şablonu'), icon: const Icon(Icons.edit_note_rounded), onPressed: _editTemplate),
          if (sent > 0)
            IconButton(
              tooltip: tr('İşaretleri sıfırla'),
              icon: const Icon(Icons.restart_alt_rounded),
              onPressed: () {
                for (final x in rows) {
                  store.markParentSent(exam.id, x.$1.id, sent: false);
                }
              },
            ),
        ],
      ),
      body: SafeArea(
        child: ListView(padding: const EdgeInsets.fromLTRB(16, 16, 16, 32), children: [
          HeroPanel(art: IllustrationKind.students, 
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(tr('{0} / {1} veliye gönderildi', [sent, rows.length]),
                  style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: rows.isEmpty ? 0 : sent / rows.length,
                  minHeight: 8,
                  color: NColors.emerald,
                  backgroundColor: Colors.white.withValues(alpha: 0.15),
                ),
              ),
              const SizedBox(height: 14),
              // Gönderim yolu seçici.
              Material(
                color: Colors.white.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(14),
                child: InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: _pickChannel,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 10, 8, 10),
                    child: Row(children: [
                      Icon(channel.icon, color: Colors.white),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(tr('Gönderim yolu: {0}', [channel.label]),
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
                          Text(channel.hint, style: const TextStyle(color: Colors.white70, fontSize: 12)),
                        ]),
                      ),
                      const Icon(Icons.expand_more_rounded, color: Colors.white),
                    ]),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: store.parentAutoNext,
                onChanged: (v) => store.setParentSendPrefs(autoNext: v),
                title: Text(tr('Geri dönünce sıradakini kendiliğinden aç'), style: const TextStyle(color: Colors.white)),
                subtitle: Text(tr('Gönderip Netice\'ye döndüğünüzde 3 saniye sonra sıradaki öğrenci açılır; Durdur ile beklersiniz.'),
                    style: const TextStyle(color: Colors.white70, fontSize: 12)),
              ),
              const SizedBox(height: 8),
              FilledButton.icon(
                style: FilledButton.styleFrom(backgroundColor: NColors.buttonBg(dark), foregroundColor: NColors.buttonFg(dark)),
                onPressed: next == null || _busy ? null : () => _send(exam, next.$1, next.$2),
                icon: _busy
                    ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : const Icon(Icons.send_rounded),
                label: Text(next == null ? tr('Hepsi gönderildi') : tr('Sıradaki: {0}', [next.$1.fullName])),
              ),
            ]),
          ),
          const SizedBox(height: 12),
          Wrap(spacing: 8, runSpacing: 8, children: [
            OutlinedButton.icon(onPressed: _editTemplate, icon: const Icon(Icons.edit_note_rounded), label: Text(tr('Mesajı düzenle'))),
            OutlinedButton.icon(
              onPressed: () => StudentBundleScreen.open(context, exam, docs: {StudentDoc.card}),
              icon: const Icon(Icons.folder_zip_outlined),
              label: Text(tr('Tüm karneleri indir (ZIP / PDF)')),
            ),
          ]),
          if (phones < rows.length || mails < rows.length)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Card(
                child: ListTile(
                  leading: const Icon(Icons.contact_phone_outlined),
                  title: Text(tr('{0} öğrencinin veli telefonu, {1} öğrencinin veli e-postası kayıtlı', [phones, mails])),
                  subtitle: Text(tr('Kayıtlı velilere WhatsApp, SMS veya e-posta doğrudan açılır. Sınıflar ekranında öğrenciyi düzenleyerek ya da Excel listesine "Veli Telefonu", "2. Veli Telefonu", "Veli E-posta" sütunları ekleyerek girebilirsiniz.')),
                ),
              ),
            ),
          SectionTitle(tr('Öğrenciler'), trailing: const LayoutToggle()),
          TileGrid(minItemWidth: 340, tiles: [
            for (final (st, r) in rows)
              ListTile(
                leading: IconButton(
                  tooltip: store.parentSentFor(exam.id, st.id) ? tr('Gönderildi') : tr('Gönderildi olarak işaretle'),
                  icon: Icon(
                    store.parentSentFor(exam.id, st.id) ? Icons.check_circle_rounded : Icons.radio_button_unchecked,
                    color: store.parentSentFor(exam.id, st.id) ? NColors.emerald : null,
                  ),
                  onPressed: () => store.markParentSent(exam.id, st.id, sent: !store.parentSentFor(exam.id, st.id)),
                ),
                title: Text(st.fullName, style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text([
                  [
                    '${tr('Puan')} ${fmt1(r.score)}',
                    if (st.parentLanguage.isNotEmpty && st.parentLanguage != L10n.code)
                      '${AppLanguage.byCode(st.parentLanguage).flag} ${AppLanguage.byCode(st.parentLanguage).name}',
                  ].join(' · '),
                  ...st.parentPhones,
                  ...st.parentEmails,
                ].join('\n')),
                trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                  if (st.parentPhones.isNotEmpty)
                    IconButton(
                      tooltip: tr('WhatsApp\'ta mesaj olarak aç'),
                      icon: const Icon(Icons.chat_outlined),
                      onPressed: _busy
                          ? null
                          : () async {
                              final ok = await ParentSender(context, exam, st, r, _mean(store, exam)).send(ParentChannel.whatsapp);
                              if (ok) store.markParentSent(exam.id, st.id);
                            },
                    ),
                  IconButton(
                    tooltip: tr('Gönderim yolunu seç'),
                    icon: const Icon(Icons.send_rounded),
                    onPressed: _busy ? null : () => showParentSendSheet(context, exam, st),
                  ),
                ]),
              ),
          ]),
          const SizedBox(height: 12),
          Text(tr('Mesajlar sizin cihazınızdan, sizin hesaplarınızdan (WhatsApp, e-posta, SMS…) gider. Netice hiçbir bilgiyi sunucuya göndermez.'),
              style: TextStyle(fontSize: 12, color: t.colorScheme.onSurface.withValues(alpha: 0.6))),
        ]),
      ),
    );
  }
}
