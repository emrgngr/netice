/// Ücretsiz sürümün sınırı dolduğunda, ihtiyaç anında açılan Pro pencereleri
/// ve sınırları anlatan küçük parçalar (kalan hak, geçiş kartı, tablo).
library;

import 'package:material_ui/material_ui.dart';

import '../core/flavor.dart';
import '../core/pdf_kota.dart';
import '../core/pro.dart';
import '../core/pro_sinir.dart';
import '../l10n/l10n.dart';
import 'pro_deger_ui.dart';
import 'pro_screen.dart';
import 'theme.dart';
import 'widgets.dart';

/// [k] için hak varsa true; yoksa kilit penceresini açar.
Future<bool> proHakVar(BuildContext context, Kota k) async {
  if (ProSinir.instance.izinVar(k)) return true;
  await proKilitAc(context, k);
  return ProSinir.instance.izinVar(k);
}

/// Süreli test [n] soruyla başlayacak: ücretsiz sürümde bugün kalan hak kadar
/// soruyla başlanabilir. Dönen sayı kadar soru sorulur; 0 ise başlanmaz.
Future<int> proSoruIzni(BuildContext context, int n) async {
  final s = ProSinir.instance;
  final kalan = s.kalan(Kota.soru);
  if (kalan >= n) return n;
  if (kalan == 0) return await proHakVar(context, Kota.soru) ? n : 0;
  final sec = await showDialog<bool>(
    context: context,
    builder: (d) => AlertDialog(
      key: const ValueKey('soru-kismi'),
      icon: const ProRozet(size: 13),
      title: Text(tr('Bugün {0} soru hakkın kaldı', [kalan])),
      content: Text(tr('{0} soruluk testi Pro ile çözebilir ya da şimdi {1} soruyla başlayabilirsin.', [fmtInt(n), kalan]),
          style: TextStyle(color: d.c.ink, height: 1.4)),
      actions: [
        TextButton(onPressed: () => Navigator.pop(d, true), child: Text(tr('{0} soruyla başla', [kalan]))),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: d.c.btn, foregroundColor: Colors.white),
          onPressed: () => Navigator.pop(d, false),
          child: Text(tr('Pro\'yu gör')),
        ),
      ],
    ),
  );
  if (sec == true) return kalan;
  if (sec == false && context.mounted) {
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProScreen()));
    if (SinavPro.instance.isPro) return n;
  }
  return 0;
}

Future<void> proKilitAc(BuildContext context, Kota k) => showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      backgroundColor: context.c.bg2,
      constraints: const BoxConstraints(maxWidth: 560),
      builder: (_) => ProKilitSheet(k),
    );

class ProKilitSheet extends StatelessWidget {
  final Kota kota;
  const ProKilitSheet(this.kota, {super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final n = ProSinir.instance.sinir(kota);
    final (IconData simge, String baslik, String metin, String sonra) = switch (kota) {
      Kota.soru => (
          Icons.task_alt_rounded,
          tr('Bugünkü {0} soru tamam', [n]),
          tr('Güzel çalıştın. Ücretsiz sürümde günde {0} yeni soru çözebilirsin; Pro\'da sınır yok.', [n]),
          tr('Yarın {0} yeni soruyla devam', [n]),
        ),
      Kota.deneme => (
          Icons.timer_outlined,
          tr('Bu haftaki denemen tamam'),
          tr('Ücretsiz sürümde haftada {0} karma deneme çözebilirsin; Pro\'da istediğin kadar.', [n]),
          tr('Pazartesi yeni denemeyle devam'),
        ),
      Kota.tutanak => (
          Icons.description_outlined,
          tr('Bu ayki {0} tutanak çıktın doldu', [n]),
          tr('Ücretsiz sürümde ayda {0} tutanağı Word ya da PDF olarak alabilirsin; Pro\'da sınır yok.', [n]),
          tr('Şimdilik düz metinle devam'),
        ),
    };
    final ucretsiz = switch (kota) {
      Kota.soru => [
          (Icons.sticky_note_2_outlined, tr('Yanlış defterini tekrar etmek')),
          (Icons.menu_book_outlined, tr('Konu anlatımları ve hap bilgiler')),
          (Icons.today_outlined, tr('Günlük paket')),
        ],
      Kota.deneme => [
          if (!AppFlavor.kolluk) (Icons.public_rounded, tr('Türkiye geneli haftalık deneme')),
          (Icons.quiz_outlined, tr('Günde {0} soru', [ProSinir.instance.sinir(Kota.soru)])),
          (Icons.sticky_note_2_outlined, tr('Yanlış defterini tekrar etmek')),
        ],
      Kota.tutanak => [
          (Icons.edit_note_rounded, tr('Tüm tutanakları doldurmak ve örnekleri okumak')),
          (Icons.copy_rounded, tr('Metni kopyalamak ve paylaşmak')),
          (Icons.mic_none_rounded, tr('Alanlara sesle yazmak')),
        ],
    };
    final pro = SinavPro.instance;
    return SingleChildScrollView(
      key: ValueKey('pro-kilit-${kota.name}'),
      padding: EdgeInsets.fromLTRB(18, 0, 18, 18 + MediaQuery.paddingOf(context).bottom),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        SCard(
          gradient: heroGradient(c),
          radius: 24,
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Icon(simge, color: Colors.white, size: 34),
              const Spacer(),
              const ProRozet(size: 12),
            ]),
            const SizedBox(height: 12),
            Text(baslik, style: const TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.w900, height: 1.2)),
            const SizedBox(height: 6),
            Text(metin, style: const TextStyle(color: Colors.white, height: 1.45)),
          ]),
        ),
        const SizedBox(height: 16),
        Text(tr('Ücretsiz devam edebileceklerin'), style: TextStyle(color: c.ink, fontWeight: FontWeight.w900)),
        const SizedBox(height: 4),
        for (final (i, t) in ucretsiz)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(children: [
              Icon(i, color: c.accInk, size: 20),
              const SizedBox(width: 10),
              Expanded(child: Text(t, style: TextStyle(color: c.ink, height: 1.35, fontWeight: FontWeight.w600))),
            ]),
          ),
        const SizedBox(height: 14),
        FilledButton(
          key: const ValueKey('kilit-pro'),
          style: FilledButton.styleFrom(backgroundColor: c.btn, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 14)),
          onPressed: () async {
            final nav = Navigator.of(context);
            await nav.push(MaterialPageRoute(builder: (_) => const ProScreen()));
            if (pro.isPro && context.mounted) nav.pop();
          },
          child: Text(tr('Pro ile sınırsız devam et')),
        ),
        const SizedBox(height: 6),
        Text(tr('Yıllık {0} · istediğin zaman iptal', [pro.priceOf(ProPlan.yearly).split('/').first.trim()]),
            textAlign: TextAlign.center, style: TextStyle(color: c.sub, fontSize: 12.5, fontWeight: FontWeight.w600)),
        const SizedBox(height: 2),
        TextButton(key: const ValueKey('kilit-sonra'), onPressed: () => Navigator.of(context).pop(), child: Text(sonra)),
      ]),
    );
  }
}

/// Sınır yaklaşınca kalan hakkı gösteren ince satır; sınır yoksa yer kaplamaz.
class ProKalanSatiri extends StatelessWidget {
  final Kota kota;

  /// Yalnız kalan hak bu sayıya inince göster (null: hep).
  final int? esik;
  final bool onDark;
  const ProKalanSatiri(this.kota, {super.key, this.esik, this.onDark = false});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: ProSinir.instance,
        builder: (context, _) {
          final s = ProSinir.instance;
          final kalan = s.kalan(kota);
          if (!s.etkin || (esik != null && kalan > esik!)) return const SizedBox.shrink();
          final c = context.c;
          final fg = onDark ? Colors.white : c.ink;
          return Padding(
            key: ValueKey('kalan-${kota.name}'),
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: InkWell(
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProScreen())),
              child: Row(children: [
                Icon(Icons.workspace_premium_rounded, size: 18, color: onDark ? const Color(0xFFF6DC8C) : c.accInk),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    switch (kota) {
                      Kota.soru => tr('Bugün kalan soru: {0}/{1} · Pro\'da sınırsız', [kalan, s.sinir(kota)]),
                      Kota.deneme => tr('Bu hafta kalan deneme: {0}/{1} · Pro\'da sınırsız', [kalan, s.sinir(kota)]),
                      Kota.tutanak => tr('Bu ay kalan tutanak çıktısı: {0}/{1} · Pro\'da sınırsız', [kalan, s.sinir(kota)]),
                    },
                    style: TextStyle(color: fg, fontSize: 13, fontWeight: FontWeight.w700),
                  ),
                ),
              ]),
            ),
          );
        },
      );
}

/// Sınırlar gelmeden önce de kullananlara ana sayfada bir kez gösterilen kart.
class ProGecisKarti extends StatelessWidget {
  const ProGecisKarti({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: ProSinir.instance,
        builder: (context, _) {
          final s = ProSinir.instance;
          if (!s.gecisKarti) return const SizedBox.shrink();
          final c = context.c;
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: SCard(
              key: const ValueKey('pro-gecis'),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(tr('{0} tarihine kadar her şey eskisi gibi', [fmtDate(s.gecisSonu!)]),
                    style: TextStyle(color: c.ink, fontWeight: FontWeight.w900, fontSize: 16)),
                const SizedBox(height: 6),
                Text(
                  AppFlavor.kolluk
                      ? tr('Sonrasında ücretsiz sürümde günde {0} yeni soru, haftada {1} sınav provası ve ayda {2} tutanak çıktısı olacak. Mevzuat, konu anlatımı ve vaka rehberi ücretsiz kalır.',
                          [s.sinir(Kota.soru), s.sinir(Kota.deneme), s.sinir(Kota.tutanak)])
                      : tr('Sonrasında ücretsiz sürümde günde {0} yeni soru ve haftada {1} karma deneme olacak. Konu anlatımı, hap bilgi ve yanlış defteri ücretsiz kalır.',
                          [s.sinir(Kota.soru), s.sinir(Kota.deneme)]),
                  style: TextStyle(color: c.sub, height: 1.4),
                ),
                const SizedBox(height: 6),
                Wrap(spacing: 8, children: [
                  FilledButton(
                    style: FilledButton.styleFrom(backgroundColor: c.btn, foregroundColor: Colors.white),
                    onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProScreen())),
                    child: Text(tr('Pro\'yu incele')),
                  ),
                  TextButton(onPressed: s.gecisKartiniKapat, child: Text(tr('Kapat'))),
                ]),
              ]),
            ),
          );
        },
      );
}

/// Pro ekranındaki "Ücretsiz ve Pro" tablosu (sınırlar açıkken).
class ProUcretsizTablosu extends StatelessWidget {
  const ProUcretsizTablosu({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final s = ProSinir.instance;
    final sinirsiz = tr('Sınırsız');
    final satirlar = [
      if (AppFlavor.kolluk) (tr('Mevzuat, arama ve vaka rehberi'), sinirsiz, sinirsiz),
      (tr('Konu anlatımı ve hap bilgi'), sinirsiz, sinirsiz),
      (tr('Yanlış defteri tekrarı'), sinirsiz, sinirsiz),
      (tr('Yeni soru'), tr('Günde {0}', [s.sinir(Kota.soru)]), sinirsiz),
      (AppFlavor.kolluk ? tr('Sınav provası') : tr('Karma deneme'), tr('Haftada {0}', [s.sinir(Kota.deneme)]), sinirsiz),
      if (AppFlavor.kolluk) ...[
        (tr('Tutanak Word ve PDF çıktısı'), tr('Ayda {0}', [s.sinir(Kota.tutanak)]), sinirsiz),
        (tr('Sesle tutanak doldurma'), tr('Yok'), tr('Var')),
      ],
      (tr('Çalışma PDF\'i'), PdfKota.donem == PdfDonem.gun ? tr('Günde {0}', [PdfKota.sinir]) : tr('Ayda {0}', [PdfKota.sinir]), sinirsiz),
      (tr('Yapay zekâ hakkı'), tr('Ayda {0}', [SinavPro.aiLimitFree]), tr('Ayda {0}', [SinavPro.aiLimitPro])),
      (tr('Reklam'), tr('Var'), tr('Yok')),
    ];
    Widget hucre(String t, {bool pro = false, bool bas = false}) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
          child: Text(t,
              textAlign: TextAlign.center,
              style: TextStyle(color: pro ? c.accInk : (bas ? c.ink : c.sub), fontWeight: pro || bas ? FontWeight.w900 : FontWeight.w600, fontSize: 13)),
        );
    return SCard(
      key: const ValueKey('pro-ucretsiz-tablo'),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Table(
        columnWidths: const {0: FlexColumnWidth(2), 1: FlexColumnWidth(1.15), 2: FlexColumnWidth(1.15)},
        defaultVerticalAlignment: TableCellVerticalAlignment.middle,
        border: TableBorder(horizontalInside: BorderSide(color: c.line)),
        children: [
          TableRow(children: [const SizedBox(), hucre(tr('Ücretsiz'), bas: true), hucre(tr('Pro'), pro: true)]),
          for (final (ad, u, p) in satirlar)
            TableRow(children: [
              Padding(padding: const EdgeInsets.symmetric(vertical: 10), child: Text(ad, style: TextStyle(color: c.ink, fontWeight: FontWeight.w700, height: 1.3))),
              hucre(u),
              hucre(p, pro: true),
            ]),
        ],
      ),
    );
  }
}
