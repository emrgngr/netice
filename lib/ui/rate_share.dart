import 'dart:io' show Platform;

import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../core/legal.dart';
import '../core/store_open.dart';
import '../main.dart';
import 'theme.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

/// Uygulamayı meslektaşlara önerme: telefonun paylaşım menüsü açılır.
Future<void> shareApp(BuildContext context) async {
  try {
    await SharePlus.instance.share(ShareParams(text: shareText, subject: tr('Netice: optik okuma ve sınav analizi')));
  } catch (_) {
    if (context.mounted) toast(context, tr('Paylaşım açılamadı.'));
  }
}

/// Uygulamanın mağazadaki yorum sayfası (yoksa null). iPhone/iPad'de App
/// Store; Mac App Store sürümü yayındaysa Mac'te de; Android'de Play.
String? get rateStoreUrl {
  if (Platform.isIOS || (Platform.isMacOS && macAppStore && macAppStoreLive)) return appStoreReviewUrl;
  if (storePublished && Platform.isAndroid) return playStoreUrl;
  return null;
}

/// Uygulama kendiliğinden puan istemeli mi? Mağaza yorum sayfası olan
/// platformlarda hayır (Apple 5.6.3): orada yalnız kullanıcı Ayarlar'daki
/// "Değerlendir"e dokununca mağaza açılır.
bool get autoRatePromptAllowed => rateStoreUrl == null;

/// Değerlendirme. Mağaza yorum sayfası olan platformlarda puan sorulmadan
/// doğrudan o sayfa açılır; herkes aynı yere gider, puana göre ayırma yapılmaz
/// (Apple 5.6.1, Google Play kuralları). Mağaza yoksa (ör. Windows) yıldızlar
/// uygulamada kalır, düşük puanda [onFeedback] geri bildirim ekranını açar.
Future<void> showRateDialog(BuildContext context, {VoidCallback? onFeedback}) async {
  final store = StoreScope.of(context);
  final url = rateStoreUrl;
  if (url != null) {
    store.markRatePrompted();
    final ok = await openStoreLink(url);
    if (!ok && context.mounted) toast(context, tr('Mağaza açılamadı.'));
    return;
  }
  final stars = await showDialog<int>(
    context: context,
    builder: (ctx) => _RateDialog(initial: store.rating),
  );
  if (stars == null) {
    store.markRatePrompted();
    return;
  }
  store.setRating(stars);
  if (!context.mounted) return;
  if (stars >= 4) {
    toast(context, tr('Teşekkürler! Netice mağazaya çıkınca bu düğme sizi doğrudan yorum sayfasına götürecek.'));
  } else {
    toast(context, tr('Teşekkürler. Neyi daha iyi yapabileceğimizi yazar mısınız?'));
    onFeedback?.call();
  }
}

class _RateDialog extends StatefulWidget {
  final int initial;
  const _RateDialog({required this.initial});
  @override
  State<_RateDialog> createState() => _RateDialogState();
}

class _RateDialogState extends State<_RateDialog> {
  late int _s = widget.initial;

  static List<String> get _labels => ['', tr('Hiç beğenmedim'), tr('Geliştirilmeli'), tr('İdare eder'), tr('Beğendim'), tr('Harika!')];

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return AlertDialog(
      contentPadding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(color: NColors.amber.withValues(alpha: 0.18), shape: BoxShape.circle),
          child: const Icon(Icons.star_rounded, color: NColors.amber, size: 40),
        ),
        const SizedBox(height: 14),
        Text(tr('Netice işinizi kolaylaştırdı mı?'),
            textAlign: TextAlign.center, style: t.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
        const SizedBox(height: 6),
        Text(tr('Yıldızınız, başka öğretmenlerin Netice\'yi bulmasına yardım eder.'),
            textAlign: TextAlign.center, style: TextStyle(color: t.colorScheme.onSurface.withValues(alpha: 0.65))),
        const SizedBox(height: 16),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          for (var i = 1; i <= 5; i++)
            IconButton(
              tooltip: tr('{0} yıldız', [i]),
              iconSize: 38,
              padding: const EdgeInsets.symmetric(horizontal: 2),
              constraints: const BoxConstraints(),
              onPressed: () => setState(() => _s = i),
              icon: AnimatedScale(
                scale: i <= _s ? 1.12 : 1,
                duration: const Duration(milliseconds: 150),
                child: Icon(i <= _s ? Icons.star_rounded : Icons.star_outline_rounded,
                    color: i <= _s ? NColors.amber : t.colorScheme.outline),
              ),
            ),
        ]),
        SizedBox(
          height: 26,
          child: Center(
            child: Text(_labels[_s], style: const TextStyle(fontWeight: FontWeight.w700)),
          ),
        ),
      ]),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(tr('Daha sonra'))),
        FilledButton(
          onPressed: _s == 0 ? null : () => Navigator.pop(context, _s),
          child: Text(tr('Gönder')),
        ),
      ],
    );
  }
}
