import 'package:material_ui/material_ui.dart';

import '../core/legal.dart';
import '../core/store.dart';
import '../core/updates.dart';
import '../l10n/l10n.dart';
import '../main.dart';
import 'theme.dart';

/// Yeni sürüm ilk açıldığında yenilikleri bir kez gösterir. İlk kurulumda
/// (daha önce görülen sürüm yoksa) yalnızca sürümü kaydeder. Gösterildiyse true.
Future<bool> maybeShowWhatsNew(BuildContext context, AppStore store, {List<ReleaseNote>? notes, String? current}) async {
  final now = current ?? appVersion;
  final seen = store.lastSeenVersion;
  if (seen == null) {
    store.markVersionSeen(now);
    return false;
  }
  if (compareVersions(now, seen) <= 0) return false;
  final items = notesBetween(seen, now, notes);
  store.markVersionSeen(now);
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
    final t = Theme.of(context);
    return AlertDialog(
      icon: const Icon(Icons.auto_awesome_rounded, color: NColors.emerald, size: 32),
      title: Text(tr('Bu sürümde yenilikler'), textAlign: TextAlign.center),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Center(
              child: Text(tr('Sürüm {0}', [version]),
                  style: t.textTheme.labelLarge?.copyWith(color: t.colorScheme.onSurface.withValues(alpha: 0.6))),
            ),
            const SizedBox(height: 14),
            for (final i in items)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 2),
                    child: Icon(Icons.check_circle_rounded, color: NColors.emerald, size: 20),
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Text(i.text, style: const TextStyle(height: 1.4))),
                ]),
              ),
          ]),
        ),
      ),
      actions: [
        FilledButton(onPressed: () => Navigator.of(context).pop(), child: Text(tr('Harika'))),
      ],
    );
  }
}

/// Yeni sürüm kartının içeriği: başlık, kısa yenilikler ve "Güncelle".
/// Yeşil zeminde yazı ve simgeler daima beyazdır (gece ve gündüz).
class _UpdateCardBody extends StatelessWidget {
  final VoidCallback? onClose;
  final VoidCallback? onLater;
  final int maxNotes;
  const _UpdateCardBody({this.onClose, this.onLater, this.maxNotes = 3});

  @override
  Widget build(BuildContext context) {
    final u = UpdateService.instance;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final bg = NColors.buttonBg(dark);
    // Bilgisayarda mağaza yoksa kurulum dosyası sitemizden indirilir.
    final desktop = (currentPlatform == 'windows' && msStoreUrl.isEmpty) || (currentPlatform == 'macos' && !macAppStore);
    final notes = u.pendingNotes;
    final shown = notes.take(maxNotes).toList();
    const white = NColors.onGreen;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [bg, Color.lerp(bg, Colors.black, 0.18)!],
        ),
      ),
      padding: const EdgeInsets.fromLTRB(18, 16, 8, 16),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(color: white.withValues(alpha: 0.18), shape: BoxShape.circle),
          child: const Icon(Icons.system_update_rounded, color: white, size: 24),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(
              u.latestLabel != null ? tr('Yeni sürüm hazır: {0}', [u.latestLabel!]) : tr('Yeni sürüm hazır'),
              style: const TextStyle(color: white, fontWeight: FontWeight.w800, fontSize: 16),
            ),
            const SizedBox(height: 4),
            Text(
              desktop
                  ? tr('Sitemizden yeni kurulum dosyasını indirin. Verileriniz olduğu gibi kalır.')
                  : tr('Mağazadan güncelleyin. Verileriniz olduğu gibi kalır.'),
              style: TextStyle(color: white.withValues(alpha: 0.92), fontSize: 13, height: 1.35),
            ),
            if (shown.isNotEmpty) ...[
              const SizedBox(height: 10),
              for (final i in shown)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 1),
                      child: Icon(Icons.check_circle_rounded, color: white, size: 16),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(i.text, style: const TextStyle(color: white, fontSize: 13, height: 1.35)),
                    ),
                  ]),
                ),
              if (notes.length > shown.length)
                Text(tr('ve {0} yenilik daha', [notes.length - shown.length]),
                    style: TextStyle(color: white.withValues(alpha: 0.85), fontSize: 12.5)),
            ],
            const SizedBox(height: 12),
            Wrap(spacing: 8, runSpacing: 8, crossAxisAlignment: WrapCrossAlignment.center, children: [
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: white,
                  foregroundColor: bg,
                  shape: const StadiumBorder(),
                ),
                onPressed: () {
                  onLater?.call();
                  u.startUpdate();
                },
                icon: const Icon(Icons.download_rounded, size: 18),
                label: Text(tr('Güncelle'), style: const TextStyle(fontWeight: FontWeight.w800)),
              ),
              if (onLater != null)
                TextButton(
                  style: TextButton.styleFrom(foregroundColor: white),
                  onPressed: onLater,
                  child: Text(tr('Sonra')),
                ),
            ]),
          ]),
        ),
        if (onClose != null)
          IconButton(
            tooltip: tr('Kapat'),
            color: white,
            onPressed: onClose,
            icon: const Icon(Icons.close_rounded, size: 20),
          ),
      ]),
    );
  }
}

/// Ana sayfada "Yeni sürüm hazır" kartı. Mağazada daha yeni sürüm yoksa ya da
/// kullanıcı bu sürüm için kapattıysa hiç yer kaplamaz.
class UpdateBanner extends StatelessWidget {
  final EdgeInsets padding;
  const UpdateBanner({super.key, this.padding = EdgeInsets.zero});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: UpdateService.instance,
        builder: (context, _) {
          final u = UpdateService.instance;
          final store = StoreScope.of(context);
          final key = u.dismissKey;
          if (!u.updateAvailable || key == null || store.dismissedUpdate == key) return const SizedBox.shrink();
          return Padding(
            padding: padding,
            child: _UpdateCardBody(onClose: () => store.dismissUpdate(key)),
          );
        },
      );
}

/// Yeni sürüm mağazaya çıkınca bir kez (o sürüm için) açılan bilgi kartı.
/// Kullanıcı "Sonra" derse ana sayfadaki kart yerinde kalır.
/// Açıldıysa true.
bool maybeShowUpdatePrompt(BuildContext context, AppStore store) {
  final u = UpdateService.instance;
  final key = u.dismissKey;
  if (!u.updateAvailable || key == null) return false;
  if (store.promptedUpdate == key || store.dismissedUpdate == key) return false;
  store.markUpdatePrompted(key);
  showDialog<void>(
    context: context,
    builder: (ctx) => Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.all(20),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: Material(
          color: Colors.transparent,
          child: _UpdateCardBody(maxNotes: 5, onLater: () => Navigator.of(ctx).pop()),
        ),
      ),
    ),
  );
  return true;
}
