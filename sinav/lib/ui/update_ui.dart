import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/content.dart';
import '../core/mevzuat.dart';
import '../core/mevzuat_degisiklik.dart';
import '../core/official_calendar.dart';
import 'calendar_screen.dart';
import '../core/progress.dart';
import '../core/updates.dart';
import '../l10n/l10n.dart';
import 'mevzuat_degisiklik_screen.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';

/// Yeni sürüm ilk açıldığında yenilikleri bir kez gösterir. İlk kurulumda
/// (daha önce görülen sürüm yoksa) yalnızca sürümü kaydeder. Gösterildiyse true.
Future<bool> maybeShowWhatsNew(BuildContext context, Progress p, {List<ReleaseNote>? notes, String? current}) async {
  final now = current ?? appVersion;
  final seen = p.lastSeenVersion;
  if (seen == null) {
    p.markVersionSeen(now);
    return false;
  }
  if (compareVersions(now, seen) <= 0) return false;
  final items = notesBetween(seen, now, notes);
  p.markVersionSeen(now);
  if (items.isEmpty || !context.mounted) return false;
  await showDialog<void>(context: context, builder: (_) => WhatsNewDialog(version: now, items: items));
  return true;
}

class WhatsNewDialog extends StatelessWidget {
  final String version;
  final List<ReleaseItem> items;
  const WhatsNewDialog({super.key, required this.version, required this.items});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return AlertDialog(
      icon: Icon(Icons.auto_awesome_rounded, color: c.em, size: 32),
      title: Text(tr('Bu sürümde yenilikler'), textAlign: TextAlign.center),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Center(child: Text(tr('Sürüm {0}', [version]), style: TextStyle(color: c.sub, fontWeight: FontWeight.w700))),
            const SizedBox(height: 14),
            for (final i in items)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Padding(padding: const EdgeInsets.only(top: 2), child: Icon(Icons.check_circle_rounded, color: c.em, size: 20)),
                  const SizedBox(width: 10),
                  Expanded(child: Text(i.text, style: TextStyle(height: 1.4, color: c.ink))),
                ]),
              ),
          ]),
        ),
      ),
      actions: [FilledButton(onPressed: () => Navigator.of(context).pop(), child: Text(tr('Harika')))],
    );
  }
}

/// Ana sayfa bilgi kartlarının ortak görünümü: renkli zemin, beyaz yazı
/// (yeşil zeminde yazı her zaman beyaz; gece ve gündüz).
class _InfoCard extends StatelessWidget {
  final List<Color> colors;
  final IconData icon;
  final String title;
  final String text;
  final List<Widget> extra;
  final List<Widget> actions;
  final VoidCallback? onClose;
  const _InfoCard({required this.colors, required this.icon, required this.title, required this.text, this.extra = const [], required this.actions, this.onClose});

  @override
  Widget build(BuildContext context) {
    const white = Colors.white;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: colors),
      ),
      padding: EdgeInsets.fromLTRB(18, 16, onClose == null ? 18 : 8, 16),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(color: white.withValues(alpha: .18), shape: BoxShape.circle),
          child: Icon(icon, color: white, size: 24),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(color: white, fontWeight: FontWeight.w800, fontSize: 16)),
            const SizedBox(height: 4),
            Text(text, style: TextStyle(color: white.withValues(alpha: .92), fontSize: 13, height: 1.35)),
            ...extra,
            const SizedBox(height: 12),
            Wrap(spacing: 8, runSpacing: 8, crossAxisAlignment: WrapCrossAlignment.center, children: actions),
          ]),
        ),
        if (onClose != null)
          IconButton(tooltip: tr('Kapat'), color: white, onPressed: onClose, icon: const Icon(Icons.close_rounded, size: 20)),
      ]),
    );
  }
}

ButtonStyle _whiteFilled(Color fg) => FilledButton.styleFrom(
      backgroundColor: Colors.white,
      foregroundColor: fg,
      minimumSize: const Size(48, 40),
      shape: const StadiumBorder(),
    );

ButtonStyle get _whiteText => TextButton.styleFrom(foregroundColor: Colors.white);

Widget _bullet(String text) => Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Padding(padding: EdgeInsets.only(top: 1), child: Icon(Icons.check_circle_rounded, color: Colors.white, size: 16)),
        const SizedBox(width: 8),
        Expanded(child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 13, height: 1.35))),
      ]),
    );

/// Ana sayfada "Yeni sürüm hazır" kartı. Mağazada daha yeni sürüm yoksa ya da
/// kullanıcı bu sürüm için kapattıysa hiç yer kaplamaz.
class UpdateBanner extends StatelessWidget {
  final EdgeInsets padding;
  const UpdateBanner({super.key, this.padding = const EdgeInsets.only(bottom: 14)});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: UpdateService.instance,
        builder: (context, _) {
          final u = UpdateService.instance;
          final p = ProgressScope.of(context);
          final v = u.dismissKey;
          if (!u.updateAvailable || v == null || p.dismissedUpdate == v) return const SizedBox.shrink();
          final c = context.c;
          final notes = u.pendingNotes;
          final shown = notes.take(3).toList();
          return Padding(
            padding: padding,
            child: _InfoCard(
              colors: [c.btn, Color.lerp(c.btn, Colors.black, .18)!],
              icon: Icons.system_update_rounded,
              title: u.latestLabel != null ? tr('Yeni sürüm hazır: {0}', [u.latestLabel!]) : tr('Yeni sürüm hazır'),
              text: tr('Mağazadan güncelleyin. Verileriniz olduğu gibi kalır.'),
              extra: [
                if (shown.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  for (final i in shown) _bullet(i.text),
                  if (notes.length > shown.length)
                    Text(tr('ve {0} yenilik daha', [notes.length - shown.length]),
                        style: TextStyle(color: Colors.white.withValues(alpha: .85), fontSize: 12.5)),
                ],
              ],
              actions: [
                FilledButton.icon(
                  style: _whiteFilled(c.btn),
                  onPressed: u.startUpdate,
                  icon: const Icon(Icons.download_rounded, size: 18),
                  label: Text(tr('Güncelle'), style: const TextStyle(fontWeight: FontWeight.w800)),
                ),
              ],
              onClose: () => p.dismissUpdate(v),
            ),
          );
        },
      );
}

/// Ana sayfada mevzuat güncelleme kartları: kullanıcının sınavlarını
/// ilgilendiren ve henüz "Anladım" denmemiş her değişiklik için bir kart.
class MevzuatBanner extends StatelessWidget {
  const MevzuatBanner({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: Listenable.merge([MevzuatService.instance, DegisiklikService.instance]),
        builder: (context, _) {
          final p = ProgressScope.of(context);
          final c = context.c;
          final list = [
            for (final u in MevzuatService.instance.updates)
              if (!p.mevzuatSeen.contains(u.id) && u.relevantFor(p.exams)) u,
          ];
          final yeni = DegisiklikService.instance.okunmamis(p);
          if (list.isEmpty && yeni.isEmpty) return const SizedBox.shrink();
          return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            if (yeni.isNotEmpty) Padding(padding: const EdgeInsets.only(bottom: 14), child: _DegisiklikKarti(yeni)),
            for (final u in list)
              Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: _InfoCard(
                  colors: [c.hero1, c.hero2],
                  icon: Icons.gavel_rounded,
                  title: u.title,
                  text: _short(u.text),
                  extra: [
                    if (u.topicTitles.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      Wrap(spacing: 6, runSpacing: 6, children: [
                        for (final t in u.topicTitles)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(color: Colors.white.withValues(alpha: .16), borderRadius: BorderRadius.circular(20)),
                            child: Text(t, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
                          ),
                      ]),
                    ],
                    if (u.invalidQuestions.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(tr('{0} soru kaldırıldı.', [u.invalidQuestions.length]),
                          style: TextStyle(color: Colors.white.withValues(alpha: .85), fontSize: 12.5)),
                    ],
                  ],
                  actions: [
                    FilledButton.icon(
                      style: _whiteFilled(c.hero2),
                      onPressed: () => p.markMevzuatSeen(u.id),
                      icon: const Icon(Icons.check_rounded, size: 18),
                      label: Text(tr('Anladım'), style: const TextStyle(fontWeight: FontWeight.w800)),
                    ),
                    TextButton(style: _whiteText, onPressed: () => showMevzuatDetail(context, u), child: Text(tr('Ayrıntı'))),
                  ],
                ),
              ),
          ]);
        },
      );

  static String _short(String s) {
    final t = s.trim();
    return t;
  }
}

/// Okunmamış mevzuat değişikliklerinin bilgi kartı. Tek değişiklikte düğme o
/// değişikliği, birden çoğunda başlıkları ve listeyi açar.
class _DegisiklikKarti extends StatelessWidget {
  final List<MevzuatDegisikligi> yeni;
  const _DegisiklikKarti(this.yeni);

  static const _enCok = 3;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final tek = yeni.length == 1;
    return _InfoCard(
      colors: [c.hero1, c.hero2],
      icon: Icons.gavel_rounded,
      title: tek ? yeni.first.baslik : tr('{0} mevzuat değişikliği', [yeni.length]),
      text: tek ? yeni.first.kisa : tr('Konularını ilgilendiren kurallar değişti. Başlığa dokunup oku.'),
      extra: [
        if (!tek) ...[
          const SizedBox(height: 6),
          for (final d in yeni.take(_enCok))
            InkWell(
              onTap: () => MevzuatDegisiklikEkrani.open(context, d),
              borderRadius: BorderRadius.circular(10),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 7),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Padding(padding: EdgeInsets.only(top: 1), child: Icon(Icons.arrow_circle_right_rounded, color: Colors.white, size: 18)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(d.baslik,
                        style: const TextStyle(
                            color: Colors.white, fontSize: 14, height: 1.35, fontWeight: FontWeight.w700, decoration: TextDecoration.underline, decorationColor: Colors.white)),
                  ),
                ]),
              ),
            ),
        ],
      ],
      actions: [
        FilledButton.icon(
          key: const ValueKey('degisikligi-oku'),
          style: _whiteFilled(c.hero2),
          onPressed: () => tek ? MevzuatDegisiklikEkrani.open(context, yeni.first) : MevzuatDegisiklikListesi.open(context),
          icon: const Icon(Icons.menu_book_rounded, size: 18),
          label: Text(tek ? tr('Değişikliği oku') : tr('Hepsini gör'), style: const TextStyle(fontWeight: FontWeight.w800)),
        ),
      ],
      onClose: () => ProgressScope.read(context).markMevzuatSeenAll([for (final d in yeni) d.id]),
    );
  }
}

/// Mevzuat değişikliğinin tam metni ve kaynağı.
Future<void> showMevzuatDetail(BuildContext context, MevzuatUpdate u) => showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: context.c.card,
      builder: (ctx) {
        final c = ctx.c;
        final date = DateTime.tryParse(u.date);
        return SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(ctx).height * .85),
            child: ListView(shrinkWrap: true, padding: const EdgeInsets.fromLTRB(20, 0, 20, 24), children: [
              Row(children: [
                Icon(Icons.gavel_rounded, color: c.accInk),
                const SizedBox(width: 8),
                Text(tr('MEVZUAT GÜNCELLEMESİ'), style: TextStyle(color: c.accInk, fontWeight: FontWeight.w800, letterSpacing: 1, fontSize: 12.5)),
              ]),
              const SizedBox(height: 10),
              Text(u.title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: c.ink, height: 1.25)),
              if (date != null) ...[
                const SizedBox(height: 4),
                Text(fmtDate(date), style: TextStyle(color: c.sub, fontSize: 13)),
              ],
              const SizedBox(height: 14),
              Text(u.text, style: TextStyle(fontSize: 15, height: 1.5, color: c.ink)),
              if (u.topicTitles.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(tr('Etkilenen konular'), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                const SizedBox(height: 8),
                Wrap(spacing: 6, runSpacing: 6, children: [for (final t in u.topicTitles) Pill(t)]),
              ],
              if (u.invalidQuestions.isNotEmpty) ...[
                const SizedBox(height: 12),
                Text(tr('Bu değişiklik nedeniyle {0} soru testlerden kaldırıldı.', [u.invalidQuestions.length]),
                    style: TextStyle(color: c.sub, fontSize: 13.5)),
              ],
              if (u.source.startsWith('http')) ...[
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: () => launchUrl(Uri.parse(u.source), mode: LaunchMode.externalApplication),
                  icon: const Icon(Icons.open_in_new_rounded),
                  label: Text(tr('Kaynağı aç')),
                ),
              ],
              const SizedBox(height: 10),
              FilledButton(
                onPressed: () {
                  ProgressScope.read(context).markMevzuatSeen(u.id);
                  Navigator.of(ctx).pop();
                },
                child: Text(tr('Anladım')),
              ),
            ]),
          ),
        );
      },
    );

/// Resmî takvim değişince (ÖSYM, MEB, College Board...; sınav ya da başvuru tarihi) ana sayfada bilgi kartı.
class OfficialCalendarBanner extends StatelessWidget {
  const OfficialCalendarBanner({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: OfficialCalendar.instance,
        builder: (context, _) {
          final p = ProgressScope.of(context);
          final c = context.c;
          final cal = OfficialCalendar.instance;
          final list = cal.changedFor(p.exams);
          if (list.isEmpty) return const SizedBox.shrink();
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: _InfoCard(
              colors: [c.hero1, c.hero2],
              icon: Icons.event_available_rounded,
              title: tr('Sınav takvimi güncellendi'),
              text: tr('Geri sayım ve başvuru hatırlatıcısı resmî tarihlere göre güncellendi.'),
              extra: [
                const SizedBox(height: 8),
                for (final id in list)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      '• ${Content.exam(id).name}: ${fmtDate(cal.of(id)!.date)}'
                      '${cal.of(id)!.applyStart != null ? ' · ${tr('başvuru {0}', [fmtDate(cal.of(id)!.applyStart!)])}' : ''}',
                      style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                  ),
                const SizedBox(height: 6),
                Text(tr('Kaynak: {0}', [{for (final id in list) cal.of(id)!.source}.join(', ')]),
                    style: TextStyle(color: Colors.white.withValues(alpha: .85), fontSize: 12)),
              ],
              actions: [
                FilledButton.icon(
                  style: _whiteFilled(c.hero2),
                  onPressed: cal.dismiss,
                  icon: const Icon(Icons.check_rounded, size: 18),
                  label: Text(tr('Anladım'), style: const TextStyle(fontWeight: FontWeight.w800)),
                ),
                TextButton(
                  style: _whiteText,
                  onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CalendarScreen())),
                  child: Text(tr('Takvimi aç')),
                ),
              ],
            ),
          );
        },
      );
}
