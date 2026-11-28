import 'package:material_ui/material_ui.dart';

enum AppButtonVariant { filled, tonal, outlined, text, elevated, danger }

enum AppButtonSize { small, medium, large }

@immutable
final class AppButtonStyle {
  const new({
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    this.borderWidth,
    this.borderRadius,
    this.padding,
    this.minimumSize,
    this.elevation,
    this.textStyle,
    this.iconSize,
    this.iconSpacing,
  });

  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? borderColor;
  final double? borderWidth;
  final double? borderRadius;
  final EdgeInsetsGeometry? padding;
  final Size? minimumSize;
  final double? elevation;
  final TextStyle? textStyle;
  final double? iconSize;
  final double? iconSpacing;
}
