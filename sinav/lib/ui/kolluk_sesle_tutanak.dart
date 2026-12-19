/// Sesle tutanak ekranları: alanın yanındaki mikrofon (ücretsiz) ve
/// "Sesle doldur" penceresi (Pro): görevli olayı baştan sona anlatır, yapay
/// zekâ anlatımı tutanağın alanlarına resmî dille yerleştirir.
library;

import 'package:material_ui/material_ui.dart';

import '../core/ai.dart';
import '../core/kolluk_ses.dart';
import '../core/kolluk_tutanak.dart';
import '../core/pro.dart';
import '../l10n/l10n.dart';
import 'pro_deger_ui.dart';
import 'pro_screen.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';

/// Mikrofon açılamadığında görevliye ne yapacağını söyler.
void sesHatasiGoster(BuildContext context) {
  final y = SesliYazim.instance;
  ScaffoldMessenger.maybeOf(context)?.showSnackBar(SnackBar(
    duration: const Duration(seconds: 6),
    content: Text(y.hata == 'izin'
        ? tr('Mikrofon izni verilmedi ya da cihazda konuşma tanıma yok. Cihaz ayarlarından Netice Kolluk\'a mikrofon izni ver.')
        : tr('Konuşma tanıma başlatılamadı. Biraz sonra yeniden dene.')),
  ));
}

/// Alanın sağındaki mikrofon düğmesi: dokun, konuş, yeniden dokun.
class AlanMikrofonu extends StatelessWidget {
  final String alan;
  final VoidCallback onTap;
  const AlanMikrofonu({super.key, required this.alan, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return ListenableBuilder(
      listenable: SesliYazim.instance,
      builder: (context, _) {
        final y = SesliYazim.instance;
        final bu = y.aktif && y.hedef == alan;
        return IconButton(
          tooltip: bu ? tr('Dinlemeyi bitir') : tr('Sesle yaz'),
          onPressed: onTap,
          icon: bu
              ? Icon(Icons.stop_circle_rounded, color: c.bad)
              : Icon(Icons.mic_none_rounded, color: c.accInk),
        );
      },
    );
  }
}

/// "Sesle doldur" kartı (tutanak ekranının üstünde).
class SesleDoldurKarti extends StatelessWidget {
  final VoidCallback onTap;
  const SesleDoldurKarti({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return SCard(
      key: const ValueKey('sesle-doldur'),
      onTap: onTap,
      color: c.accSoft,
      padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
      child: Row(children: [
        CircleAvatar(backgroundColor: c.btn, child: const Icon(Icons.record_voice_over_rounded, color: Colors.white)),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Flexible(child: Text(tr('Sesle doldur'), style: TextStyle(color: c.ink, fontWeight: FontWeight.w900))),
              if (!SinavPro.instance.isPro) ...[const SizedBox(width: 6), const ProRozet(size: 10)],
            ]),
            const SizedBox(height: 2),
            Text(tr('Olayı baştan sona anlat; yapay zekâ alanlara resmî tutanak diliyle yerleştirsin. Tek alan için yanındaki mikrofona dokun.'),
                style: TextStyle(color: c.sub, fontSize: 12.5, height: 1.3)),
          ]),
        ),
        Icon(Icons.mic_rounded, color: c.accInk),
      ]),
    );
  }
}

/// Pro değilse Pro penceresini gösterir; Pro ise true.
Future<bool> sesleProKontrol(BuildContext context) async {
  if (SinavPro.instance.isPro) return true;
  await showDialog<void>(
    context: context,
    builder: (d) {
      final c = d.c;
      return AlertDialog(
        key: const ValueKey('sesle-pro'),
        icon: const ProRozet(size: 13),
        title: Text(tr('Sesle tutanak Pro\'ya özel')),
        content: Text(
          tr('Olayı anlat, yapay zekâ tutanağın tüm alanlarına resmî dille yerleştirsin: saha dönüşü dakikalar kazanırsın. Ücretsiz sürümde her alanın yanındaki mikrofonla sesle yazabilirsin.'),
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
  return false;
}

/// "Sesle doldur" penceresi. Dönen harita: alan → yeni değer.
Future<Map<String, String>?> sesleTutanakDoldur(BuildContext context, KollukTutanakSablon t, Map<String, String> dolu) async {
  if (!await sesleProKontrol(context)) return null;
  if (!context.mounted) return null;
  return showModalBottomSheet<Map<String, String>>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _SesleSheet(t: t, dolu: dolu),
  );
}

class _SesleSheet extends StatefulWidget {
  final KollukTutanakSablon t;
  final Map<String, String> dolu;
  const _SesleSheet({required this.t, required this.dolu});

  @override
  State<_SesleSheet> createState() => _SesleSheetState();
}

class _SesleSheetState extends State<_SesleSheet> {
  final _metin = TextEditingController();
  String _taban = '';
  bool _busy = false;
  String? _uyari;

  static const _hedef = '__tum__';

  @override
  void initState() {
    super.initState();
    SesliYazim.instance.addListener(_dinle);
  }

  void _dinle() {
    final y = SesliYazim.instance;
    if (y.hedef != _hedef || !mounted) return;
    _metin.text = [_taban, y.metin].where((x) => x.trim().isNotEmpty).join(' ');
    setState(() {});
  }

  @override
  void dispose() {
    SesliYazim.instance.removeListener(_dinle);
    if (SesliYazim.instance.hedef == _hedef) SesliYazim.instance.bitir();
    _metin.dispose();
    super.dispose();
  }

  Future<void> _mik() async {
    final y = SesliYazim.instance;
    if (y.aktif && y.hedef == _hedef) {
      await y.bitir();
      setState(() {});
      return;
    }
    _taban = _metin.text.trim();
    if (!await y.basla(_hedef) && mounted) sesHatasiGoster(context);
    if (mounted) setState(() {});
  }

  Future<void> _yerlestir() async {
    final y = SesliYazim.instance;
    final p = ProgressScope.read(context);
    if (y.aktif) await y.bitir();
    if (!mounted) return;
    final metin = _metin.text.trim();
    if (metin.length < 10) {
      setState(() => _uyari = tr('Önce olayı anlat ya da yaz.'));
      return;
    }
    setState(() {
      _busy = true;
      _uyari = null;
    });
    try {
      final r = await tutanakYerlestir(
        p,
        baslik: widget.t.ad,
        metin: metin,
        alanlar: widget.t.alanlar,
        uzun: widget.t.uzun,
        dolu: widget.dolu,
      );
      if (!mounted) return;
      if (r.alanlar.isEmpty) {
        setState(() => _uyari = tr('Anlatımda alanlara yerleştirilecek bilgi bulunamadı.'));
        return;
      }
      if (r.not.isNotEmpty || r.eksik.isNotEmpty) {
        await showDialog<void>(
          context: context,
          builder: (d) => AlertDialog(
            title: Text(tr('{0} alan dolduruldu', [r.alanlar.length])),
            content: SingleChildScrollView(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                if (r.not.isNotEmpty) Text(r.not, style: TextStyle(color: d.c.bad, fontWeight: FontWeight.w700, height: 1.35)),
                if (r.eksik.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(tr('Anlatımda olmayan alanlar:'), style: TextStyle(color: d.c.ink, fontWeight: FontWeight.w800)),
                  for (final e in r.eksik) Text('• $e', style: TextStyle(color: d.c.sub, height: 1.35)),
                ],
              ]),
            ),
            actions: [FilledButton(onPressed: () => Navigator.pop(d), child: Text(tr('Tamam')))],
          ),
        );
      }
      if (mounted) Navigator.pop(context, r.alanlar);
    } on AiError catch (e) {
      if (mounted) setState(() => _uyari = e.message);
    } catch (_) {
      if (mounted) setState(() => _uyari = tr('Asistana ulaşılamadı. Biraz sonra tekrar dene.'));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// İnternetsiz: anlatımı olduğu gibi olayın özetine (ilk uzun alana) ekler.
  void _ozeteEkle() {
    final hedef = widget.t.alanlar.firstWhere((a) => widget.t.uzun.contains(a), orElse: () => widget.t.alanlar.last);
    final eski = (widget.dolu[hedef] ?? '').trim();
    Navigator.pop(context, {hedef: [eski, _metin.text.trim()].where((x) => x.isNotEmpty).join('\n')});
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final y = SesliYazim.instance;
    final dinliyor = y.aktif && y.hedef == _hedef;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(tr('Sesle doldur'), style: TextStyle(color: c.ink, fontWeight: FontWeight.w900, fontSize: 20)),
            Text(widget.t.ad, style: TextStyle(color: c.sub, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            Text(
              tr('Mikrofona dokun ve olayı sırasıyla anlat: tarih ve saat, yer, kişiler, ne oldu, ne yapıldı. "Virgül", "nokta", "yeni satır" diyerek noktalama koyabilirsin. Bitince yeniden dokun.'),
              style: TextStyle(color: c.sub, height: 1.4, fontSize: 13),
            ),
            const SizedBox(height: 16),
            Center(
              child: GestureDetector(
                key: const ValueKey('sesle-mikrofon'),
                onTap: _busy ? null : _mik,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 120),
                  width: 86 + (dinliyor ? (y.seviye.clamp(0, 10) * 2.4) : 0),
                  height: 86 + (dinliyor ? (y.seviye.clamp(0, 10) * 2.4) : 0),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: dinliyor ? c.bad : c.btn,
                    boxShadow: [BoxShadow(color: (dinliyor ? c.bad : c.btn).withValues(alpha: .35), blurRadius: 18, spreadRadius: 2)],
                  ),
                  child: Icon(dinliyor ? Icons.stop_rounded : Icons.mic_rounded, color: Colors.white, size: 40),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Center(
              child: Text(dinliyor ? tr('Dinliyorum… bitince dokun') : tr('Konuşmak için dokun'),
                  style: TextStyle(color: dinliyor ? c.bad : c.sub, fontWeight: FontWeight.w800)),
            ),
            const SizedBox(height: 14),
            TextField(
              key: const ValueKey('sesle-metin'),
              controller: _metin,
              minLines: 5,
              maxLines: 12,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(labelText: tr('Anlatım (düzeltebilirsin)'), alignLabelWithHint: true),
            ),
            if (_uyari != null) Padding(padding: const EdgeInsets.only(top: 8), child: Text(_uyari!, style: TextStyle(color: c.bad, fontWeight: FontWeight.w700))),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                key: const ValueKey('sesle-yerlestir'),
                style: FilledButton.styleFrom(backgroundColor: c.btn, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 14)),
                onPressed: _busy || _metin.text.trim().isEmpty ? null : _yerlestir,
                icon: _busy ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : const Icon(Icons.auto_awesome_rounded),
                label: Text(tr('Alanlara yerleştir (yapay zekâ)'), style: const TextStyle(fontWeight: FontWeight.w800)),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                key: const ValueKey('sesle-ozete'),
                onPressed: _busy || _metin.text.trim().isEmpty ? null : _ozeteEkle,
                icon: const Icon(Icons.wifi_off_rounded),
                label: Text(tr('İnternetsiz: olayın özetine ekle')),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              tr('Ses kaydedilmez; konuşma cihazın konuşma tanıma hizmetiyle yazıya çevrilir. Yapay zekâ için metin Netice sunucusuna gönderilir ve saklanmaz; T.C. kimlik ve telefon numaraları gönderilmeden gizlenir. Yerleştirilen bilgileri imzadan önce mutlaka kontrol et.'),
              style: TextStyle(color: c.mute, fontSize: 11.5, height: 1.4),
            ),
          ]),
        ),
      ),
    );
  }
}
