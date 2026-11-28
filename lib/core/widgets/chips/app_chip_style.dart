import 'package:material_ui/material_ui.dart';

enum AppChipTone { gray, yellow, green, blue, red }

enum AppChipVariant { soft, solid, outlined }

enum AppChipSize { small, medium, large }

@immutable
final class AppChipStyle {
  const new({
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    this.borderWidth,
    this.borderRadius,
    this.padding,
    this.textStyle,
    this.iconSize,
    this.spacing,
  });

  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? borderColor;
  final double? borderWidth;
  final double? borderRadius;
  final EdgeInsetsGeometry? padding;
  final TextStyle? textStyle;
  final double? iconSize;
  final double? spacing;
}
