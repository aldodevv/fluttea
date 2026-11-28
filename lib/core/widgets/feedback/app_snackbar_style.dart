import 'package:material_ui/material_ui.dart';

enum AppSnackbarVariant { success, error, warning, info, neutral }

@immutable
final class AppSnackbarStyle {
  const new({
    this.backgroundColor,
    this.foregroundColor,
    this.iconColor,
    this.icon,
    this.iconSize,
    this.titleStyle,
    this.messageStyle,
    this.borderRadius,
    this.borderSide,
    this.elevation,
    this.padding,
    this.margin,
    this.behavior,
  });

  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? iconColor;
  final IconData? icon;
  final double? iconSize;
  final TextStyle? titleStyle;
  final TextStyle? messageStyle;
  final double? borderRadius;
  final BorderSide? borderSide;
  final double? elevation;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final SnackBarBehavior? behavior;
}
