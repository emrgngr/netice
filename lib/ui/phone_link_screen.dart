import 'package:material_ui/material_ui.dart';

import '../core/lan_sync.dart';
import '../core/phone_link.dart';
import '../l10n/l10n.dart';
import '../main.dart';
import 'camera_scan_screen.dart';
import 'service_cards.dart' show PanelBoard;
import 'theme.dart';
import 'widgets.dart';
import 'ad_slot.dart';
import '../core/ads.dart';

/// Telefonda "Bilgisayara okut": aynı Wi-Fi'daki bilgisayarı bulur, kodu
/// sorar ve kamerayı açar. Okunan kâğıtlar bilgisayardaki sınava gider.
class PhoneLinkScreen extends StatefulWidget {
  const PhoneLinkScreen({super.key});

  /// Yalnız önizleme görselleri için: aramadan gösterilecek bilgisayarlar.
  static List<LanPeer>? debugPeers;

  static Future<void> open(BuildContext context) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const PhoneLinkScreen()));

  @override
  State<PhoneLinkScreen> createState() => _PhoneLinkScreenState();
}

class _PhoneLinkScreenState extends State<PhoneLinkScreen> {
  bool _searching = false;
  final _peers = <LanPeer>[...?PhoneLinkScreen.debugPeers];
  String? _status;

  @override
  void initState() {
    super.initState();
    if (PhoneLinkScreen.debugPeers == null) WidgetsBinding.instance.addPostFrameCallback((_) => _search());
  }

  Future<void> _search() async {
    setState(() {
      _searching = true;
      _peers.clear();
      _status = null;
    });
    await PhoneLinkClient.discover(onFound: (p) {
      if (mounted && !_peers.contains(p)) setState(() => _peers.add(p));
    });
    if (mounted) setState(() => _searching = false);
  }

  Future<void> _manual() async {
    final c = TextEditingController();
    final addr = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(tr('Adresi elle yaz')),
        content: TextField(
          controller: c,
          autofocus: true,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(labelText: tr('Bilgisayarın adresi'), hintText: '192.168.1.20', hintMaxLines: 8),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(tr('Vazgeç'))),
          FilledButton(onPressed: () => Navigator.pop(ctx, c.text.trim()), child: Text(tr('Bağlan'))),
        ],
      ),
    );
    if (addr == null || addr.isEmpty || !mounted) return;
    final parts = addr.split(':');
    final p = await PhoneLinkClient.hello(parts.first, port: parts.length > 1 ? int.tryParse(parts[1]) ?? phoneLinkPort : phoneLinkPort);
    if (!mounted) return;
    if (p == null) {
      return toast(context, tr('Bu adreste Netice bulunamadı. Bilgisayarda "Telefondan al" açık mı, iki cihaz aynı Wi-Fi\'da mı?'));
    }
    setState(() {
      if (!_peers.contains(p)) _peers.add(p);
    });
    await _connect(p);
  }

  Future<String?> _askPin(LanPeer p) {
    final c = TextEditingController();
    return showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(tr('Eşleşme kodu')),
        content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(tr('Bilgisayarın ekranındaki 4 haneli kodu yazın.')),
          const SizedBox(height: 12),
          TextField(
            controller: c,
            autofocus: true,
            maxLength: 4,
            keyboardType: TextInputType.number,
            style: const TextStyle(fontSize: 28, letterSpacing: 8, fontWeight: FontWeight.w800),
            textAlign: TextAlign.center,
          ),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(tr('Vazgeç'))),
          FilledButton(onPressed: () => Navigator.pop(ctx, c.text.trim()), child: Text(tr('Tamam'))),
        ],
      ),
    );
  }

  Future<void> _connect(LanPeer p) async {
    final store = StoreScope.of(context);
    final pin = await _askPin(p);
    if (pin == null || pin.isEmpty || !mounted) return;
    setState(() => _status = tr('Bağlanılıyor…'));
    final client = PhoneLinkClient(p, pin, from: store.school.teacher.trim());
    try {
      final exam = await client.fetchExam();
      if (!mounted) return;
      setState(() => _status = null);
      await Navigator.of(context).push(MaterialPageRoute(
          builder: (_) => CameraScanScreen(examId: '', remote: PhoneLinkSession(client, exam))));
    } catch (e) {
      if (!mounted) return;
      setState(() => _status = e is LanException && e.message == 'pin'
          ? tr('Kod yanlış. Bilgisayardaki kodu yeniden yazın.')
          : tr('Bağlantı kurulamadı: {0}', [errorText(e)]));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final muted = t.colorScheme.onSurface.withValues(alpha: 0.65);
    Widget step(int n, String text) => Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              width: 24,
              height: 24,
              alignment: Alignment.center,
              decoration: const BoxDecoration(color: NColors.emerald, shape: BoxShape.circle),
              child: Text('$n', style: const TextStyle(color: Colors.white, fontSize: 12.5, fontWeight: FontWeight.w800)),
            ),
            const SizedBox(width: 10),
            Expanded(child: Text(text, style: TextStyle(color: muted, height: 1.45))),
          ]),
        );

    return Scaffold(
      bottomNavigationBar: const AdBannerBar(AdPage.phoneLink),
      appBar: AppBar(title: FitText(tr('Bilgisayara okut'), maxLines: 2)),
      body: SafeArea(
        child: PanelBoard(padding: const EdgeInsets.fromLTRB(16, 12, 16, 32), children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(tr('Kâğıtları telefonla okutun, sonuçlar bilgisayardaki sınava düşsün. İnternet, hesap ya da dosya gerekmez.'),
                    style: const TextStyle(fontWeight: FontWeight.w700, height: 1.4)),
                const SizedBox(height: 12),
                step(1, tr('Bilgisayarda Netice\'de sınavı seçip "Kâğıt okut" › "Telefondan al"a basın.')),
                step(2, tr('Bu telefonu bilgisayarla aynı Wi-Fi ağına bağlayın.')),
                step(3, tr('Aşağıda bilgisayara dokunun ve ekranındaki 4 haneli kodu yazın.')),
              ]),
            ),
          ),
          SectionTitle(tr('Bilgisayarlar')),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Wrap(spacing: 8, runSpacing: 8, children: [
                  FilledButton.icon(
                    onPressed: _searching ? null : _search,
                    icon: _searching
                        ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                        : const Icon(Icons.wifi_find_rounded),
                    label: Text(_searching ? tr('Aranıyor…') : tr('Yeniden ara')),
                  ),
                  OutlinedButton.icon(
                    onPressed: _manual,
                    icon: const Icon(Icons.keyboard_alt_outlined),
                    label: Text(tr('Adresi elle yaz')),
                  ),
                ]),
                if (_peers.isNotEmpty) const SizedBox(height: 8),
                for (final p in _peers)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const IconBadge(Icons.computer_rounded),
                    title: Text(p.teacher.isEmpty ? tr('Netice bilgisayarı') : p.teacher, style: const TextStyle(fontWeight: FontWeight.w700)),
                    subtitle: Text('${p.exam} · ${p.address}'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _connect(p),
                  ),
                if (!_searching && _peers.isEmpty && _status == null)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text(
                        tr('Bilgisayar bulunamadı. Bilgisayarda "Telefondan al" açık olmalı ve iki cihaz aynı Wi-Fi\'a bağlı olmalı. Bulunmazsa bilgisayarda yazan adresi "Adresi elle yaz" ile girin.'),
                        style: TextStyle(color: muted, fontSize: 12.5, height: 1.4)),
                  ),
                if (_status != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text(_status!, style: const TextStyle(fontWeight: FontWeight.w700)),
                  ),
              ]),
            ),
          ),
        ]),
      ),
    );
  }
}
