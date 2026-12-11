import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import 'theme.dart';
import 'unread_scans.dart' show fileBytes;
import 'zoom_view.dart';

/// Optik formun tamamını tam sayfa gösterir: iki parmakla, fare tekerleğiyle
/// ya da köşedeki + / − düğmeleriyle yakınlaştırılır. Okunamayan ve öğrencisi
/// bulunamayan kâğıtlarda öğretmen formu baştan sona görebilsin diye.
Future<void> openFormImage(
  BuildContext context, {
  required File? file,
  required String title,
  String? subtitle,
  String? actionLabel,
  IconData actionIcon = Icons.person_add_alt_1_rounded,
  VoidCallback? onAction,
}) => Navigator.of(context).push(
  MaterialPageRoute(
    builder: (_) => FormImagePage(file: file, title: title, subtitle: subtitle, actionLabel: actionLabel, actionIcon: actionIcon, onAction: onAction),
  ),
);

class FormImagePage extends StatelessWidget {
  final File? file;
  final String title;
  final String? subtitle;
  final String? actionLabel;
  final IconData actionIcon;
  final VoidCallback? onAction;
  const FormImagePage({
    super.key,
    required this.file,
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.actionIcon = Icons.person_add_alt_1_rounded,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final muted = t.colorScheme.onSurface.withValues(alpha: 0.62);
    final f = file;
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
            if (subtitle != null)
              Text(
                subtitle!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: t.textTheme.bodySmall?.copyWith(color: muted),
              ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: f == null
                ? Center(child: Text(tr('Bu kâğıdın görüntüsü yok.')))
                : ColoredBox(
                    color: dark ? Colors.black : const Color(0xFFE9ECEF),
                    child: ZoomableImageView(
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.18), blurRadius: 18, offset: const Offset(0, 6))],
                            ),
                            child: Image.memory(fileBytes(f), fit: BoxFit.contain, gaplessPlayback: true),
                          ),
                        ),
                      ),
                    ),
                  ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    tr('İki parmakla, fare tekerleğiyle ya da köşedeki + / − düğmeleriyle yakınlaştırabilirsiniz.'),
                    textAlign: TextAlign.center,
                    style: TextStyle(color: muted, fontSize: 12),
                  ),
                  if (onAction != null && actionLabel != null) ...[
                    const SizedBox(height: 8),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 460),
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: NColors.buttonBg(dark),
                          foregroundColor: NColors.buttonFg(dark),
                          minimumSize: const Size.fromHeight(48),
                        ),
                        onPressed: onAction,
                        icon: Icon(actionIcon),
                        label: Text(actionLabel!),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
