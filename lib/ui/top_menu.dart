/// Telefonda üstteki premium menü şeridi: koyu gradyan zemin, solda tüm menü,
/// ortada logo, sağda arama; altında beş ana sekme (kayan zümrüt hap).
///
/// Eskiden alttaki "dock" idi; kullanıcı isteğiyle (2026-12-20) üste alındı.
/// Zemin her iki temada da koyu olduğundan yazı ve simgeler her zaman açıktır;
/// seçili sekmenin zümrüt hapında yazı beyazdır (yeşil zeminde lacivert yok).
library;

import 'dart:ui' show ImageFilter;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import 'app_menu.dart';
import 'brand_mark.dart';
import 'search_ui.dart';
import 'theme.dart';
import 'widgets.dart';

class TopMenuBar extends StatelessWidget {
  final List<(IconData, IconData, String)> tabs;
  final int index;
  final ValueChanged<int> onSelect;
  const TopMenuBar({super.key, required this.tabs, required this.index, required this.onSelect});

  static const _dur = Duration(milliseconds: 320);
  static const _curve = Curves.easeOutBack;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final top = MediaQuery.paddingOf(context).top;
    final scale = MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.15);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
          boxShadow: [
            BoxShadow(color: NColors.ink.withValues(alpha: dark ? 0.6 : 0.28), blurRadius: 28, offset: const Offset(0, 10)),
            BoxShadow(color: NColors.emerald.withValues(alpha: dark ? 0.14 : 0.10), blurRadius: 40, spreadRadius: -6),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
          child: Stack(children: [
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: dark
                        ? const [Color(0xFF0A1330), Color(0xFF0D1E3D), Color(0xFF0A2A2A)]
                        : const [Color(0xFF14224A), Color(0xFF15305A), Color(0xFF0F4A44)],
                  ),
                ),
              ),
            ),
            // Sağ üstte yumuşak zümrüt ışıltı.
            PositionedDirectional(
              top: -60,
              end: -40,
              child: IgnorePointer(
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(colors: [NColors.emerald.withValues(alpha: 0.32), NColors.emerald.withValues(alpha: 0)]),
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(12, top + 8, 12, 12),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Row(children: [
                  _GlassButton(
                    icon: Icons.menu_rounded,
                    tooltip: tr('Tüm menü'),
                    onTap: () => AppMenuDrawer.open(context, onTab: onSelect),
                  ),
                  const SizedBox(width: 12),
                  const AppLogo(size: 34),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                      BrandText(
                        tr('Netice'),
                        style: const TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w800, letterSpacing: -0.3, height: 1.1),
                      ),
                      Text(
                        tr('Optik okuma ve analiz'),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: Colors.white.withValues(alpha: 0.66), fontSize: 11.5, height: 1.2),
                      ),
                    ]),
                  ),
                  _GlassButton(
                    icon: Icons.search_rounded,
                    tooltip: tr('Ara'),
                    onTap: () => openSearch(context, onTab: onSelect),
                  ),
                ]),
                const SizedBox(height: 12),
                // Beş ana sekme: cam zeminli şerit, seçili sekmede kayan zümrüt hap.
                ClipRRect(
                  borderRadius: BorderRadius.circular(22),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                    child: Container(
                      height: 62,
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
                      ),
                      child: LayoutBuilder(builder: (context, c) {
                        final w = c.maxWidth / tabs.length;
                        return Stack(children: [
                          AnimatedPositionedDirectional(
                            duration: _dur,
                            curve: _curve,
                            start: w * index,
                            top: 0,
                            bottom: 0,
                            width: w,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [Color(0xFF34D399), Color(0xFF059669)],
                                ),
                                borderRadius: BorderRadius.circular(17),
                                boxShadow: [
                                  BoxShadow(color: NColors.emerald.withValues(alpha: 0.45), blurRadius: 14, offset: const Offset(0, 4)),
                                ],
                              ),
                            ),
                          ),
                          Row(children: [
                            for (final (i, (icon, sel, label)) in tabs.indexed)
                              Expanded(
                                child: Semantics(
                                  button: true,
                                  selected: i == index,
                                  label: label,
                                  excludeSemantics: true,
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(17),
                                    splashColor: Colors.white.withValues(alpha: 0.10),
                                    highlightColor: Colors.transparent,
                                    onTap: () {
                                      HapticFeedback.selectionClick();
                                      onSelect(i);
                                    },
                                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                                      AnimatedScale(
                                        duration: _dur,
                                        curve: _curve,
                                        scale: i == index ? 1.08 : 1,
                                        child: Icon(i == index ? sel : icon,
                                            size: 22, color: i == index ? Colors.white : Colors.white.withValues(alpha: 0.72)),
                                      ),
                                      const SizedBox(height: 3),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 2),
                                        child: FittedBox(
                                          fit: BoxFit.scaleDown,
                                          child: Text(
                                            label,
                                            maxLines: 1,
                                            softWrap: false,
                                            textScaler: scale,
                                            style: TextStyle(
                                              fontSize: 11,
                                              height: 1.1,
                                              fontWeight: i == index ? FontWeight.w800 : FontWeight.w600,
                                              color: i == index ? Colors.white : Colors.white.withValues(alpha: 0.72),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ]),
                                  ),
                                ),
                              ),
                          ]),
                        ]);
                      }),
                    ),
                  ),
                ),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}

/// Koyu şeritte cam görünümlü yuvarlak düğme.
class _GlassButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  const _GlassButton({required this.icon, required this.tooltip, required this.onTap});

  @override
  Widget build(BuildContext context) => Tooltip(
    message: tooltip,
    child: Material(
      color: Colors.white.withValues(alpha: 0.10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.white.withValues(alpha: 0.16)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: SizedBox.square(dimension: 46, child: Icon(icon, color: Colors.white, size: 24)),
      ),
    ),
  );
}
