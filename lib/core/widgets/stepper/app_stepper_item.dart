import 'package:material_ui/material_ui.dart';

enum AppStepStatus { pending, active, success, failed, warning, skipped }

@immutable
final class AppStepStyle {
  const new({
    this.indicatorColor,
    this.indicatorBackgroundColor,
    this.indicatorBorderColor,
    this.iconColor,
    this.connectorColor,
    this.titleStyle,
    this.subtitleStyle,
    this.indicatorSize,
    this.connectorThickness,
  });

  final Color? indicatorColor;
  final Color? indicatorBackgroundColor;
  final Color? indicatorBorderColor;
  final Color? iconColor;
  final Color? connectorColor;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;
  final double? indicatorSize;
  final double? connectorThickness;
}

@immutable
final class AppStepItem {
  const new({
    required this.title,
    this.subtitle,
    this.status,
    this.icon,
    this.customIndicator,
    this.trailing,
    this.content,
    this.style,
    this.onTap,
  });

  final String title;
  final String? subtitle;
  final AppStepStatus? status;
  final IconData? icon;
  final Widget? customIndicator;
  final Widget? trailing;
  final Widget? content;
  final AppStepStyle? style;
  final VoidCallback? onTap;
}
