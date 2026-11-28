import 'package:fluttea/core/constants/ui/durations.dart';
import 'package:fluttea/core/constants/ui/elevations.dart';
import 'package:fluttea/core/constants/ui/icon_sizes.dart';
import 'package:fluttea/core/constants/ui/radii.dart';
import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:fluttea/core/widgets/navigation/app_bottom_nav_style.dart';
import 'package:material_ui/material_ui.dart';

export 'package:fluttea/core/widgets/navigation/app_bottom_nav_style.dart';

class AppBottomNavBar extends StatelessWidget {
  const new({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
    this.centerIndex,
    this.style,
  }) : assert(items.length >= 3, 'AppBottomNavBar requires at least 3 items');

  final List<AppBottomNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final int? centerIndex;
  final AppBottomNavBarStyle? style;

  @override
  Widget build(BuildContext context) {
    final resolvedCenterIndex = centerIndex ?? (items.length ~/ 2);
    final barHeight = style?.barHeight ?? 68.0;
    final fabSize = style?.centerButtonSize ?? 56.0;
    final protrusion = fabSize * 0.42;

    final bgColor = style?.backgroundColor ?? context.colors.surfaceContainerLow;
    final borderColor = style?.borderColor ?? context.colors.outlineVariant.withValues(alpha: 0.65);
    final activeColor = style?.activeColor ?? context.colors.primary;
    final inactiveColor = style?.inactiveColor ?? context.colors.onSurfaceVariant;
    final fabBg = style?.centerButtonBackgroundColor ?? context.colors.primary;
    final fabFg = style?.centerButtonForegroundColor ?? context.colors.onPrimary;
    final fabRing = style?.centerButtonActiveRingColor ?? context.colors.primaryContainer;

    final safePadding = context.screenPadding;
    final centerAlignmentX = ((resolvedCenterIndex + 0.5) / items.length) * 2 - 1;

    return SizedBox(
      height: barHeight + protrusion + safePadding.bottom,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Material(
              color: bgColor,
              elevation: style?.elevation ?? Elevations.level2,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border(top: BorderSide(color: borderColor)),
                ),
                child: Padding(
                  padding: EdgeInsets.only(
                    left: safePadding.left,
                    right: safePadding.right,
                    bottom: safePadding.bottom,
                  ),
                  child: SizedBox(
                    height: barHeight,
                    child: Row(
                      children: List.generate(items.length, (index) {
                        if (index == resolvedCenterIndex) {
                          final centerItem = items[index];
                          final isSelected = currentIndex == index;
                          return Expanded(
                            child: InkWell(
                              onTap: () => onTap(index),
                              borderRadius: BorderRadius.circular(Radii.md),
                              child: Align(
                                alignment: Alignment.bottomCenter,
                                child: Padding(
                                  padding: const EdgeInsets.only(bottom: Spacing.sm),
                                  child: Text(
                                    centerItem.label,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: (style?.labelStyle ?? context.text.labelSmall)?.copyWith(
                                      color: isSelected ? activeColor : inactiveColor,
                                      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        }
                        return Expanded(
                          child: _NavBarButton(
                            item: items[index],
                            isSelected: currentIndex == index,
                            activeColor: activeColor,
                            inactiveColor: inactiveColor,
                            labelStyle: style?.labelStyle,
                            onTap: () => onTap(index),
                          ),
                        );
                      }),
                    ),
                  ),
                ),
              ),
            ),
          ),
          // Gunakan inset horizontal yang sama persis dengan Row agar tombol selalu tepat di tengah kolom centerIndex.
          Positioned(
            left: safePadding.left,
            right: safePadding.right,
            top: 0,
            child: Align(
              alignment: Alignment(centerAlignmentX, -1),
              child: _CenterFloatingButton(
                item: items[resolvedCenterIndex],
                isSelected: currentIndex == resolvedCenterIndex,
                size: fabSize,
                backgroundColor: fabBg,
                foregroundColor: fabFg,
                ringColor: fabRing,
                surfaceColor: bgColor,
                onTap: () => onTap(resolvedCenterIndex),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavBarButton extends StatelessWidget {
  const new({
    required this.item,
    required this.isSelected,
    required this.activeColor,
    required this.inactiveColor,
    required this.onTap,
    this.labelStyle,
  });

  final AppBottomNavItem item;
  final bool isSelected;
  final Color activeColor;
  final Color inactiveColor;
  final TextStyle? labelStyle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? activeColor : inactiveColor;
    final iconData = isSelected ? (item.activeIcon ?? item.icon) : item.icon;

    return Semantics(
      button: true,
      selected: isSelected,
      label: item.tooltip ?? item.label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(Radii.md),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: Spacing.sm),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              AnimatedContainer(
                duration: AppDurations.fast,
                padding: const EdgeInsets.symmetric(
                  horizontal: Spacing.sm,
                  vertical: Spacing.xs / 2,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? activeColor.withValues(alpha: 0.14) : null,
                  borderRadius: BorderRadius.circular(Radii.full),
                ),
                child: Badge(
                  isLabelVisible: (item.badgeCount ?? 0) > 0,
                  label: Text('${item.badgeCount ?? 0}'),
                  child: Icon(iconData, size: IconSizes.md, color: color),
                ),
              ),
              const SizedBox(height: Spacing.xs / 2),
              Text(
                item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: (labelStyle ?? context.text.labelSmall)?.copyWith(
                  color: color,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CenterFloatingButton extends StatelessWidget {
  const new({
    required this.item,
    required this.isSelected,
    required this.size,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.ringColor,
    required this.surfaceColor,
    required this.onTap,
  });

  final AppBottomNavItem item;
  final bool isSelected;
  final double size;
  final Color backgroundColor;
  final Color foregroundColor;
  final Color ringColor;
  final Color surfaceColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final iconData = isSelected ? (item.activeIcon ?? item.icon) : item.icon;

    return Semantics(
      button: true,
      selected: isSelected,
      label: item.tooltip ?? item.label,
      child: AnimatedContainer(
        duration: AppDurations.fast,
        padding: const EdgeInsets.all(Spacing.xs),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSelected ? ringColor : surfaceColor,
        ),
        child: Material(
          color: backgroundColor,
          elevation: Elevations.level3,
          shape: const CircleBorder(),
          child: InkWell(
            onTap: onTap,
            customBorder: const CircleBorder(),
            child: SizedBox(
              width: size,
              height: size,
              child: Icon(iconData, color: foregroundColor, size: IconSizes.md + 2),
            ),
          ),
        ),
      ),
    );
  }
}
