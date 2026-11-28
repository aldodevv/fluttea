import 'package:material_ui/material_ui.dart';

@immutable
final class AppBottomNavItem {
  const new({
    required this.label,
    required this.icon,
    this.activeIcon,
    this.tooltip,
    this.badgeCount,
  });

  final String label;
  final IconData icon;
  final IconData? activeIcon;
  final String? tooltip;
  final int? badgeCount;
}

@immutable
final class AppBottomNavBarStyle {
  const new({
    this.backgroundColor,
    this.borderColor,
    this.activeColor,
    this.inactiveColor,
    this.centerButtonBackgroundColor,
    this.centerButtonForegroundColor,
    this.centerButtonActiveRingColor,
    this.barHeight,
    this.centerButtonSize,
    this.elevation,
    this.labelStyle,
  });

  final Color? backgroundColor;
  final Color? borderColor;
  final Color? activeColor;
  final Color? inactiveColor;
  final Color? centerButtonBackgroundColor;
  final Color? centerButtonForegroundColor;
  final Color? centerButtonActiveRingColor;
  final double? barHeight;
  final double? centerButtonSize;
  final double? elevation;
  final TextStyle? labelStyle;
}
