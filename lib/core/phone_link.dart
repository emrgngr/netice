// Telefondan bilgisayara okutma: bilgisayar (masaüstü) okutma ekranında
// "Telefondan al"a basınca yerel ağda küçük bir kapı açar ve 4 haneli bir
// kod gösterir. Telefonda Netice "Bilgisayara okut" ile bilgisayarı bulur,
// kodu yazar, sınavın form bilgisini (soru/şık/kitapçık/şablon) alır ve
// kamerayla okur. Okunan her kâğıt (işaretler + düzleştirilmiş görüntü)
// anında bilgisayara gider; öğrenci eşleştirme ve kayıt bilgisayarda,
// bilgisayardaki sınıf listesiyle yapılır. Hiçbir veri internete çıkmaz.

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import '../omr/form_code.dart';
import '../omr/form_layout.dart';
import '../omr/omr_reader.dart';
import '../omr/sheet_reader.dart';
import '../omr/template.dart';
import 'lan_sync.dart';
import 'models.dart';

/// Bilgisayarın dinlediği TCP kapısı (Wi-Fi eşitlemeden ayrı).
const phoneLinkPort = 47822;
const _kind = 'phone-link';

// ———————————————————————————— Okuma bilgisinin taşınması

Map<String, dynamic> readSpecToJson(ReadSpec s) => {
      'questions': s.questions,
      'choices': s.choices,
      'booklets': s.booklets,
      'digits': s.digits,
      if (s.template != null) 'template': s.template!.toJson(),
      'kids': s.kids,
      'ids': s.ids.toJson(),
    };

ReadSpec readSpecFromJson(Map<String, dynamic> j) => ReadSpec(
      questions: (j['questions'] as num).toInt(),
      choices: (j['choices'] as num).toInt(),
      booklets: (j['booklets'] as num?)?.toInt() ?? 1,
      digits: (j['digits'] as num?)?.toInt() ?? 6,
      template: j['template'] is Map ? FormTemplate.fromJson((j['template'] as Map).cast<String, dynamic>()) : null,
      kids: j['kids'] == true,
      ids: IdFields.fromJson(j['ids']),
    );

Map<String, dynamic> omrResultToJson(OmrResult r) => {
      'q': [
        for (final q in r.questions) {'a': q.answer.toJson(), 'f': q.fills}
      ],
      if (r.studentNumber != null) 'number': r.studentNumber,
      if (r.numberPattern != null) 'pattern': r.numberPattern,
      'markers': [for (final m in r.markers) [m.x, m.y]],
      if (r.code != null) 'code': {'exam': r.code!.examCode, 'student': r.code!.studentNumber, 'booklet': r.code!.booklet},
      if (r.booklet != null) 'booklet': r.booklet,
      if (r.bookletIssue != null) 'bookletIssue': r.bookletIssue,
      if (r.mini) 'mini': true,
      if (r.name != null) 'name': r.name,
      if (r.otherNumbers.isNotEmpty) 'other': r.otherNumbers,
      if (r.fields.isNotEmpty) 'fields': r.fields,
      if (r.nationalId != null) 'nationalId': r.nationalId,
      if (r.group != null) 'group': r.group,
      if (r.idForm) 'idForm': true,
    };

OmrResult omrResultFromJson(Map<String, dynamic> j) {
  final code = j['code'] as Map?;
  return OmrResult(
    questions: [
      for (final q in (j['q'] as List))
        OmrQuestion(
          Answer.fromJson(((q as Map)['a'] as Map).cast<String, dynamic>()),
          [for (final f in (q['f'] as List? ?? const [])) (f as num).toDouble()],
        ),
    ],
    studentNumber: j['number'] as String?,
    numberPattern: j['pattern'] as String?,
    markers: [
      for (final m in (j['markers'] as List? ?? const [])) Pt(((m as List)[0] as num).toDouble(), (m[1] as num).toDouble()),
    ],
    code: code == null
        ? null
        : FormCode(
            examCode: (code['exam'] as num).toInt(),
            studentNumber: (code['student'] as num?)?.toInt(),
            booklet: (code['booklet'] as num?)?.toInt() ?? 0),
    booklet: (j['booklet'] as num?)?.toInt(),
    bookletIssue: j['bookletIssue'] as String?,
    mini: j['mini'] == true,
    name: j['name'] as String?,
    otherNumbers: [for (final o in (j['other'] as List? ?? const [])) '$o'],
    fields: {for (final e in ((j['fields'] as Map?) ?? const {}).entries) '${e.key}': '${e.value}'},
    nationalId: j['nationalId'] as String?,
    group: j['group'] as String?,
    idForm: j['idForm'] == true,
  );
}

// ———————————————————————————— Bilgisayar tarafı

/// Bilgisayarın telefona bildirdiği sınav bilgisi.
class PhoneLinkExam {
  final String name;
  final String className;
  final ReadSpec spec;
  const PhoneLinkExam(this.name, this.className, this.spec);

  Map<String, dynamic> toJson() => {'name': name, 'className': className, 'spec': readSpecToJson(spec)};
  factory PhoneLinkExam.fromJson(Map<String, dynamic> j) =>
      PhoneLinkExam('${j['name'] ?? ''}', '${j['className'] ?? ''}', readSpecFromJson((j['spec'] as Map).cast<String, dynamic>()));
}

/// Bilgisayarın bir kâğıdı kaydettikten sonra telefona verdiği yanıt.
class PhoneLinkReply {
  /// added, replaced, duplicate, conflict, unknown (öğrenci bulunamadı).
  final String status;
  final String? student;
  final String? number;

  /// Bu sınavda okunan / sınıftaki öğrenci sayısı.
  final int read, total;

  /// Kâğıt başka bir sınava kaydedildiyse onun adı.
  final String? otherExam;
  const PhoneLinkReply(this.status, {this.student, this.number, this.read = 0, this.total = 0, this.otherExam});

  Map<String, dynamic> toJson() => {
        'status': status,
        if (student != null) 'student': student,
        if (number != null) 'number': number,
        'read': read,
        'total': total,
        if (otherExam != null) 'otherExam': otherExam,
      };
  factory PhoneLinkReply.fromJson(Map<String, dynamic> j) => PhoneLinkReply('${j['status']}',
      student: j['student'] as String?,
      number: j['number'] as String?,
      read: (j['read'] as num?)?.toInt() ?? 0,
      total: (j['total'] as num?)?.toInt() ?? 0,
      otherExam: j['otherExam'] as String?);
}

class PhoneLinkHost {
  /// Bilgisayarda görünen ad (öğretmen adı ya da "Netice").
  final String name;
  final PhoneLinkExam Function() exam;

  /// Telefondan gelen kâğıt: kaydedip yanıtı döndürür.
  final PhoneLinkReply Function(OmrResult result, Uint8List? jpeg, String phone) onSheet;

  /// Bir telefon bağlandığında (kodu doğru yazdığında).
  final void Function(String phone)? onConnect;

  final String pin;
  ServerSocket? _server;
  RawDatagramSocket? _beacon;
  Timer? _timer;

  PhoneLinkHost({required this.name, required this.exam, required this.onSheet, this.onConnect, String? pin})
      : pin = pin ?? (1000 + math.Random.secure().nextInt(9000)).toString();

  int get port => _server?.port ?? 0;
  bool get running => _server != null;

  Future<void> start({int port = phoneLinkPort}) async {
    try {
      _server = await ServerSocket.bind(InternetAddress.anyIPv4, port);
    } on SocketException {
      _server = await ServerSocket.bind(InternetAddress.anyIPv4, 0);
    }
    _server!.listen(_handle, onError: (_) {});
    try {
      _beacon = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);
      _beacon!.broadcastEnabled = true;
      void ping() {
        final msg = utf8.encode(jsonEncode({'app': 'netice', 'kind': _kind, 'port': this.port, 'teacher': name, 'exam': exam().name}));
        try {
          _beacon?.send(msg, InternetAddress('255.255.255.255'), lanBeaconPort);
        } catch (_) {}
      }

      ping();
      _timer = Timer.periodic(const Duration(seconds: 2), (_) => ping());
    } catch (_) {
      // Yayın yoksa telefon ağ taramasıyla ya da adresle bulur.
    }
  }

  Future<void> stop() async {
    _timer?.cancel();
    _beacon?.close();
    _beacon = null;
    await _server?.close();
    _server = null;
  }

  Future<void> _handle(Socket s) async {
    try {
      final req = await lanReadMessage(s, timeout: const Duration(seconds: 30));
      if (req['app'] != 'netice') throw const LanException('bad app');
      final op = req['op'];
      final phone = '${req['from'] ?? ''}';
      if (op == 'hello') {
        lanSend(s, {'ok': true, 'kind': _kind, 'teacher': name, 'exam': exam().name});
      } else if (req['pin'] != pin) {
        lanSend(s, {'ok': false, 'error': 'pin'});
      } else if (op == 'exam') {
        onConnect?.call(phone);
        lanSend(s, {'ok': true, ...exam().toJson()});
      } else if (op == 'sheet') {
        final r = omrResultFromJson((req['result'] as Map).cast<String, dynamic>());
        final img = req['jpeg'] is String ? base64Decode(req['jpeg'] as String) : null;
        final reply = onSheet(r, img, phone);
        lanSend(s, {'ok': true, ...reply.toJson()});
      } else {
        lanSend(s, {'ok': false, 'error': 'op'});
      }
      await s.flush();
    } catch (_) {
      // Bozuk ya da yarım istek: bağlantıyı kapat.
    } finally {
      await s.close().catchError((_) => s);
      s.destroy();
    }
  }
}

// ———————————————————————————— Telefon tarafı

class PhoneLinkClient {
  final LanPeer pc;
  final String pin;
  final String from;
  PhoneLinkClient(this.pc, this.pin, {this.from = ''});

  static Future<List<LanPeer>> discover({void Function(LanPeer)? onFound}) =>
      LanClient.discover(onFound: onFound, port: phoneLinkPort, kind: _kind);

  static Future<LanPeer?> hello(String address, {int port = phoneLinkPort}) =>
      LanClient.hello(address, port, timeout: const Duration(seconds: 3));

  static void _check(Map<String, dynamic> r) {
    if (r['ok'] != true) throw LanException('${r['error']}');
  }

  /// Kodu doğrular ve bilgisayardaki sınavın form bilgisini alır.
  Future<PhoneLinkExam> fetchExam() async {
    final r = await LanClient.request(pc.address, pc.port, {'op': 'exam', 'pin': pin, 'from': from});
    _check(r);
    return PhoneLinkExam.fromJson(r);
  }

  /// Okunan kâğıdı gönderir; bilgisayarın kayıt sonucunu döndürür.
  Future<PhoneLinkReply> sendSheet(OmrResult r, Uint8List? jpeg) async {
    final res = await LanClient.request(
        pc.address,
        pc.port,
        {
          'op': 'sheet',
          'pin': pin,
          'from': from,
          'result': omrResultToJson(r),
          if (jpeg != null) 'jpeg': base64Encode(jpeg),
        },
        timeout: const Duration(seconds: 30));
    _check(res);
    return PhoneLinkReply.fromJson(res);
  }
}

/// Telefondaki açık bağlantı: bilgisayar, kod ve sınavın form bilgisi.
class PhoneLinkSession {
  final PhoneLinkClient client;
  final PhoneLinkExam exam;
  const PhoneLinkSession(this.client, this.exam);
}
