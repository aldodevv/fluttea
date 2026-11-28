import 'package:material_ui/material_ui.dart';

enum AppInputType { text, search, password, email, number, phone, multiline, url }

@immutable
final class AppInputStyle {
  const new({
    this.fillColor,
    this.filled,
    this.borderRadius,
    this.borderColor,
    this.focusedBorderColor,
    this.errorBorderColor,
    this.borderWidth,
    this.contentPadding,
    this.textStyle,
    this.labelStyle,
    this.hintStyle,
    this.errorStyle,
    this.helperStyle,
    this.prefixIconColor,
    this.suffixIconColor,
  });

  final Color? fillColor;
  final bool? filled;
  final double? borderRadius;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final Color? errorBorderColor;
  final double? borderWidth;
  final EdgeInsetsGeometry? contentPadding;
  final TextStyle? textStyle;
  final TextStyle? labelStyle;
  final TextStyle? hintStyle;
  final TextStyle? errorStyle;
  final TextStyle? helperStyle;
  final Color? prefixIconColor;
  final Color? suffixIconColor;
}
