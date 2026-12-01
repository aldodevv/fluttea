import 'package:fluttea/core/constants/ui/durations.dart';
import 'package:fluttea/core/constants/ui/icon_sizes.dart';
import 'package:fluttea/core/constants/ui/radii.dart';
import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:fluttea/core/widgets/navigation/app_bottom_nav_style.dart';
import 'package:material_ui/material_ui.dart';

/// Bottom navigation berbentuk pil mengambang (DESIGN.md §3.B).
/// Tab aktif = pil oranye solid berisi ikon + label; tab lain hanya ikon.
class AppFloatingDock extends StatelessWidget {
  const new({super.key, required this.items, required this.currentIndex, required this.onTap})
    : assert(items.length >= 2, 'AppFloatingDock requires at least 2 items');

  final List<AppBottomNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;

  static const double _tabHeight = 48;
  static const int _flexInactive = 100;
  static const int _flexActive = 160;

  @override
  Widget build(BuildContext context) {
    final surface = context.surfaceColors;

    return SafeArea(
      top: false,
      minimum: const EdgeInsets.only(bottom: Spacing.sm + Spacing.xs),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: Spacing.md - 2),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: surface.dock,
            borderRadius: BorderRadius.circular(Radii.full),
            border: Border.all(color: context.colors.outlineVariant),
            boxShadow: [
              BoxShadow(color: surface.dockShadow, blurRadius: 30, offset: const Offset(0, 10)),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(Spacing.xs + 2),
            child: Row(
              spacing: Spacing.xs,
              children: List.generate(items.length, (index) {
                final isActive = index == currentIndex;
                return Expanded(
                  flex: isActive ? _flexActive : _flexInactive,
                  child: _DockTab(
                    item: items[index],
                    isActive: isActive,
                    onTap: () => onTap(index),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

class _DockTab extends StatelessWidget {
  const new({required this.item, required this.isActive, required this.onTap});

  final AppBottomNavItem item;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fg = isActive ? context.colors.onPrimary : context.colors.onSurfaceVariant;
    final icon = isActive ? (item.activeIcon ?? item.icon) : item.icon;

    return Semantics(
      button: true,
      selected: isActive,
      label: item.label,
      excludeSemantics: true,
      child: Tooltip(
        message: item.tooltip ?? item.label,
        child: AnimatedContainer(
          duration: AppDurations.fast,
          curve: Curves.easeOut,
          height: AppFloatingDock._tabHeight,
          decoration: BoxDecoration(
            color: isActive ? context.colors.primary : context.colors.primary.withValues(alpha: 0),
            borderRadius: BorderRadius.circular(Radii.full),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: context.surfaceColors.accentGlow,
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : null,
          ),
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(Radii.full),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: Spacing.sm),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: Spacing.xs + 2,
                  children: [
                    Icon(icon, size: IconSizes.sm + 2, color: fg),
                    if (isActive)
                      Flexible(
                        child: Text(
                          item.label,
                          maxLines: 1,
                          overflow: TextOverflow.fade,
                          softWrap: false,
                          style: context.text.labelSmall?.copyWith(color: fg),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
