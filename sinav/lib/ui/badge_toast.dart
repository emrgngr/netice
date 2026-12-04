import 'package:material_ui/material_ui.dart';

import 'scope.dart';
import 'theme.dart';
import '../l10n/l10n.dart';

/// Yeni kazanılan rozeti kısa bir kartla kutlar.
class BadgeToastHost extends StatefulWidget {
  final Widget child;
  const BadgeToastHost({super.key, required this.child});

  @override
  State<BadgeToastHost> createState() => _BadgeToastHostState();
}

class _BadgeToastHostState extends State<BadgeToastHost> {
  bool _scheduled = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final p = ProgressScope.of(context);
    if (p.newBadges.isEmpty || _scheduled) return;
    _scheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scheduled = false;
      if (!mounted) return;
      final b = p.takeNewBadge();
      if (b == null) return;
      final c = context.c;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        duration: const Duration(seconds: 3),
        content: Row(children: [
          Text(b.emoji, style: const TextStyle(fontSize: 26)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(tr('Yeni rozet: {0}', [b.title]), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
              Text(b.detail, style: TextStyle(color: Colors.white.withValues(alpha: .8), fontSize: 12.5)),
            ]),
          ),
        ]),
        backgroundColor: c.dark ? c.card : c.hero2,
      ));
    });
  }

  @override
  Widget build(BuildContext context) {
    ProgressScope.of(context);
    return widget.child;
  }
}
