import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../core/results_inbox.dart';
import '../core/results_link.dart';
import '../l10n/l10n.dart';
import 'widgets.dart';
import 'ad_slot.dart';
import '../core/ads.dart';
import 'sheet.dart';

/// Öğrenci ya da veli için "Sonuçlarım": eğitmenin verdiği karekodlu
/// kartlardaki sonuçlar. Karekod okutulur ya da bağlantı yapıştırılır,
/// anahtar yazılır; sonuç cihazda çözülür ve yalnız bu cihazda saklanır.
class ResultsInboxScreen extends StatefulWidget {
  /// Açılışta eklenecek bağlantı (varsa).
  final String? initialLink;
  const ResultsInboxScreen({super.key, this.initialLink});

  static Future<void> open(BuildContext context, {String? link}) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => ResultsInboxScreen(initialLink: link)));

  @override
  State<ResultsInboxScreen> createState() => _ResultsInboxScreenState();
}

String resultKeyQuestion(ResultKeyType t) => switch (t) {
      ResultKeyType.pin => tr('Kartınızdaki 6 haneli şifreyi yazın'),
      ResultKeyType.number => tr('Okul numaranızı yazın'),
      ResultKeyType.phone => tr('Velinizin telefon numarasının son 4 hanesini yazın'),
      ResultKeyType.nationalId => tr('Kimlik numaranızın son 4 hanesini yazın'),
      ResultKeyType.shared => tr('Eğitmeninizin söylediği şifreyi yazın'),
    };

class _ResultsInboxScreenState extends State<ResultsInboxScreen> {
  List<SavedResult>? _items;

  @override
  void initState() {
    super.initState();
    ResultsInbox.instance.load().then((v) {
      if (!mounted) return;
      setState(() => _items = v);
      if (widget.initialLink != null) _addLink(widget.initialLink!);
    });
  }

  bool get _mobile => Platform.isAndroid || Platform.isIOS;

  Future<void> _addFromCamera() async {
    final f = await ImagePicker().pickImage(source: ImageSource.camera, requestFullMetadata: false);
    if (f != null) await _addFromBytes(await f.readAsBytes());
  }

  Future<void> _addFromImage() async {
    Uint8List? bytes;
    if (_mobile) {
      final f = await ImagePicker().pickImage(source: ImageSource.gallery, requestFullMetadata: false);
      bytes = await f?.readAsBytes();
    } else {
      final files = await FilePicker.pickFiles(dialogTitle: tr('Fotoğraftan ekle'), type: FileType.image);
      if (files.isNotEmpty) bytes = await files.first.readAsBytes();
    }
    if (bytes != null) await _addFromBytes(bytes);
  }

  Future<void> _addFromBytes(Uint8List bytes) async {
    final text = await readQrFromImage(bytes);
    if (!mounted) return;
    if (text == null) return toast(context, tr('Karekod bulunamadı. Kartı düz tutup yakından, net bir fotoğraf çekin.'));
    await _addLink(text);
  }

  Future<void> _paste() async {
    final clip = (await Clipboard.getData('text/plain'))?.text ?? '';
    if (!mounted) return;
    final c = TextEditingController(text: ResultLink.inspect(clip) != null ? clip.trim() : '');
    final link = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(tr('Bağlantıyı yapıştırın')),
        content: TextField(
          controller: c,
          autofocus: true,
          maxLines: 3,
          decoration: const InputDecoration(hintText: 'https://neticeoptik.com/sonuc#…', hintMaxLines: 8),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(tr('Vazgeç'))),
          FilledButton(onPressed: () => Navigator.pop(ctx, c.text), child: Text(tr('Devam'))),
        ],
      ),
    );
    // Pencere kapanış animasyonu bitmeden alan silinmesin.
    Future<void>.delayed(const Duration(seconds: 1), c.dispose);
    if (link != null && link.trim().isNotEmpty) await _addLink(link);
  }

  Future<void> _addLink(String link) async {
    final info = ResultLink.inspect(link);
    if (info == null) {
      return toast(context, tr('Bu bağlantı okunamadı. Karekodu yeniden okutun ya da bağlantıyı eksiksiz yapıştırın.'));
    }
    if (info.expiredAt(DateTime.now())) {
      return toast(context, tr('Bu kartın süresi {0} tarihinde doldu. Yeni kart için eğitmeninize başvurun.', [L10n.date(info.expires!)]));
    }
    final c = TextEditingController();
    var error = '';
    var busy = false;
    var tries = 0;
    final saved = await showDialog<SavedResult>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, set) {
          Future<void> submit() async {
            if (busy || c.text.trim().isEmpty) return;
            set(() {
              busy = true;
              error = '';
            });
            final data = await ResultLink.decodeInBackground(link, c.text);
            if (!ctx.mounted) return;
            if (data == null) {
              tries++;
              if (tries >= 5) await Future<void>.delayed(Duration(seconds: 3 * tries));
              set(() {
                busy = false;
                error = tr('Şifre yanlış. Lütfen tekrar deneyin.');
              });
              return;
            }
            Navigator.pop(ctx, SavedResult(link: link.trim(), secret: c.text, data: data, added: DateTime.now()));
          }

          final numeric = info.keyType == ResultKeyType.pin ||
              info.keyType == ResultKeyType.phone ||
              info.keyType == ResultKeyType.nationalId;
          return AlertDialog(
            title: Text(tr('Sonuçlarım')),
            content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text(resultKeyQuestion(info.keyType)),
              const SizedBox(height: 10),
              TextField(
                controller: c,
                autofocus: true,
                enabled: !busy,
                keyboardType: numeric ? TextInputType.number : TextInputType.text,
                textCapitalization: TextCapitalization.characters,
                style: const TextStyle(fontSize: 22, letterSpacing: 2),
                onSubmitted: (_) => submit(),
              ),
              const SizedBox(height: 8),
              Text(
                info.expires == null ? tr('Bu kartın süre sınırı yok.') : tr('Son gün: {0}', [L10n.date(info.expires!)]),
                style: Theme.of(ctx).textTheme.bodySmall,
              ),
              if (busy) const Padding(padding: EdgeInsets.only(top: 10), child: LinearProgressIndicator()),
              if (error.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(error, style: TextStyle(color: Theme.of(ctx).colorScheme.error, fontWeight: FontWeight.w600)),
                ),
            ]),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: Text(tr('Vazgeç'))),
              FilledButton(onPressed: busy ? null : submit, child: Text(tr('Sonucu aç'))),
            ],
          );
        },
      ),
    );
    // Pencere kapanış animasyonu bitmeden alan silinmesin.
    Future<void>.delayed(const Duration(seconds: 1), c.dispose);
    if (saved == null || !mounted) return;
    await ResultsInbox.instance.add(saved);
    if (!mounted) return;
    setState(() {});
    await _openDetail(saved);
  }

  Future<void> _openDetail(SavedResult r) => Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => Scaffold(
            appBar: AppBar(title: FitText(r.exam.isEmpty ? tr('Sonuçlarım') : r.exam, maxLines: 2)),
            body: SingleChildScrollView(padding: const EdgeInsets.all(16), child: ResultView(data: r.data)),
          )));

  Future<void> _delete(SavedResult r) async {
    await ResultsInbox.instance.remove(r);
    if (mounted) setState(() {});
  }

  void _addMenu() {
    showSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          if (_mobile)
            ListTile(
              leading: const Icon(Icons.qr_code_scanner_rounded),
              title: Text(tr('Karekodu okut')),
              subtitle: Text(tr('Kartın fotoğrafını çekin')),
              onTap: () {
                Navigator.pop(ctx);
                _addFromCamera();
              },
            ),
          ListTile(
            leading: const Icon(Icons.image_outlined),
            title: Text(tr('Fotoğraftan ekle')),
            subtitle: Text(tr('Kartın daha önce çekilmiş fotoğrafı')),
            onTap: () {
              Navigator.pop(ctx);
              _addFromImage();
            },
          ),
          ListTile(
            leading: const Icon(Icons.link_rounded),
            title: Text(tr('Bağlantıyı yapıştır')),
            subtitle: Text(tr('E-postayla gelen bağlantı')),
            onTap: () {
              Navigator.pop(ctx);
              _paste();
            },
          ),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final items = _items;
    final now = DateTime.now();
    return Scaffold(
      bottomNavigationBar: const AdBannerBar(AdPage.inbox),
      appBar: AppBar(title: FitText(tr('Sonuçlarım'), maxLines: 2)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addMenu,
        icon: const Icon(Icons.qr_code_scanner_rounded),
        label: Text(tr('Sonuç ekle')),
      ),
      body: items == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(padding: const EdgeInsets.fromLTRB(16, 12, 16, 96), children: [
              Card(
                color: t.colorScheme.secondaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    tr('Eğitmeninizin verdiği karttaki karekodu okutun ve anahtarı yazın. Sonuç bu cihazda çözülür ve yalnız bu cihazda saklanır; hiçbir sunucuya gönderilmez. Velinin telefonunda birden çok çocuğun sonuçları birlikte durabilir.'),
                    style: TextStyle(color: t.colorScheme.onSecondaryContainer),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              if (items.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 40),
                  child: Column(children: [
                    Icon(Icons.qr_code_2_rounded, size: 72, color: t.colorScheme.outline),
                    const SizedBox(height: 10),
                    Text(tr('Henüz sonuç eklenmedi.'), style: t.textTheme.titleMedium),
                  ]),
                ),
              for (final r in items)
                Card(
                  child: ListTile(
                    leading: _scoreBadge(context, r.data),
                    title: Text([if (r.name.isNotEmpty) r.name, r.exam].join(' · ')),
                    subtitle: Text([
                      if (r.date != null) L10n.date(r.date!),
                      if (r.expiredAt(now)) tr('Süresi doldu') else if (r.info?.expires != null) tr('Son gün: {0}', [L10n.date(r.info!.expires!)]),
                    ].join(' · ')),
                    onTap: () => _openDetail(r),
                    trailing: IconButton(
                      tooltip: tr('Sil'),
                      icon: const Icon(Icons.delete_outline_rounded),
                      onPressed: () => _delete(r),
                    ),
                  ),
                ),
            ]),
    );
  }
}

Widget _scoreBadge(BuildContext context, Map<String, Object?> d) {
  final p = d['p'], m = d['m'];
  if (p is num && m is num && m > 0) return ScoreRing(value: p / m * 100, size: 46);
  return const Icon(Icons.assignment_turned_in_outlined);
}

/// Sonuç sayısını dile göre yazar (ondalık virgül/nokta, gereksiz sıfırsız).
String resultNumber(Object? v) {
  if (v is! num) return '$v';
  final s = v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(2).replaceFirst(RegExp(r'0$'), '');
  return L10n.code == 'en' || L10n.code == 'zh' || L10n.code == 'ja' || L10n.code == 'ko' || L10n.code == 'hi'
      ? s
      : s.replaceAll('.', ',');
}

/// Karekoddaki sonucu gösterir (site sayfasıyla aynı bölümler).
class ResultView extends StatelessWidget {
  final Map<String, Object?> data;
  const ResultView({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final d = data;
    final date = DateTime.tryParse((d['d'] as String?) ?? '');
    final tiles = <(String, String)>[
      if (d['lv'] is String) ('${d['lv']}', tr('Düzey')),
      if (d['dyb'] case [final c, final w, final b]) ...[('$c', tr('Doğru')), ('$w', tr('Yanlış')), ('$b', tr('Boş'))],
      if (d['nt'] is num) (resultNumber(d['nt']), tr('Net')),
      if (d['wp'] is num) (resultNumber(d['wp']), tr('Ağırlıklı puan')),
      if (d['r'] is num) ('${d['r']}${d['rn'] is num ? ' / ${d['rn']}' : ''}', tr('Sıra')),
      if (d['av'] is num) (resultNumber(d['av']), tr('Sınıf ortalaması')),
    ];
    final sections = (d['ds'] as List?)?.whereType<List>().toList() ?? const [];
    final outcomes = (d['k'] as List?)?.whereType<List>().toList() ?? const [];
    final answers = (d['q'] as String?) ?? '';
    const green = Color(0xFF059669);

    Widget title(String s) => Padding(
          padding: const EdgeInsets.only(top: 20, bottom: 8),
          child: Text(s, style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
        );

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (d['i'] != null || d['c'] != null)
              Text([d['i'], d['c']].whereType<String>().join(' · '), style: t.textTheme.bodySmall),
            if (d['n'] is String) Text('${d['n']}', style: t.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
            Text([if (d['s'] is String) '${d['s']}', if (date != null) L10n.date(date)].join(' · '),
                style: t.textTheme.bodyMedium?.copyWith(color: t.colorScheme.onSurfaceVariant)),
          ]),
        ),
        if (d['p'] is num)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(color: green, borderRadius: BorderRadius.circular(16)),
            // Yeşil zeminde yazı daima beyaz.
            child: Column(children: [
              Text(resultNumber(d['p']), style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w800)),
              Text('${tr('Puan')}${d['m'] is num ? ' / ${resultNumber(d['m'])}' : ''}', style: const TextStyle(color: Colors.white)),
            ]),
          ),
      ]),
      if (tiles.isNotEmpty) ...[
        const SizedBox(height: 16),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final (v, l) in tiles)
            Container(
              constraints: const BoxConstraints(minWidth: 104),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(color: t.colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(12)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(v, style: t.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
                Text(l, style: t.textTheme.bodySmall),
              ]),
            ),
        ]),
      ],
      if (sections.isNotEmpty) ...[
        title(tr('Ders ders sonuçlar')),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            columnSpacing: 18,
            columns: [
              DataColumn(label: Text(tr('Ders'))),
              DataColumn(label: Text(tr('Doğru')), numeric: true),
              DataColumn(label: Text(tr('Yanlış')), numeric: true),
              DataColumn(label: Text(tr('Boş')), numeric: true),
              DataColumn(label: Text(tr('Net')), numeric: true),
            ],
            rows: [
              for (final r in sections)
                DataRow(cells: [for (var i = 0; i < 5; i++) DataCell(Text(i < r.length ? (i == 0 ? '${r[i]}' : resultNumber(r[i])) : ''))]),
            ],
          ),
        ),
      ],
      if (outcomes.isNotEmpty) ...[
        title(tr('Kazanım / konu başarısı')),
        for (final o in outcomes)
          if (o.length >= 2 && o[1] is num)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(children: [
                Expanded(flex: 3, child: Text('${o[0]}')),
                const SizedBox(width: 8),
                Expanded(
                  flex: 2,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(5),
                    child: LinearProgressIndicator(
                      value: ((o[1] as num) / 100).clamp(0, 1).toDouble(),
                      minHeight: 8,
                      color: const Color(0xFF10B981),
                    ),
                  ),
                ),
                SizedBox(width: 48, child: Text(tr('%{0}', [o[1]]), textAlign: TextAlign.end)),
              ]),
            ),
      ],
      if (answers.isNotEmpty) ...[
        title(tr('Soru soru')),
        Wrap(spacing: 4, runSpacing: 4, children: [
          for (var i = 0; i < answers.length; i++)
            () {
              final (bg, fg, mark) = switch (answers[i]) {
                '+' => (green, Colors.white, Icons.check_rounded),
                '-' => (const Color(0xFFDC2626), Colors.white, Icons.close_rounded),
                'x' => (t.colorScheme.outlineVariant, t.colorScheme.onSurfaceVariant, Icons.block_rounded),
                _ => (t.colorScheme.surfaceContainerHighest, t.colorScheme.onSurface, Icons.remove_rounded),
              };
              return Container(
                width: 32,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(7)),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Text('${i + 1}', style: TextStyle(color: fg, fontSize: 9)),
                  Icon(mark, color: fg, size: 14),
                ]),
              );
            }(),
        ]),
      ],
      if (d['msg'] is String) ...[
        title(tr('Eğitmeninizin notu')),
        Text('${d['msg']}'),
      ],
    ]);
  }
}
