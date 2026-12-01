import 'package:fluttea/core/constants/ui/palette.dart';
import 'package:material_ui/material_ui.dart';

@immutable
final class AppChipPalette {
  const new({
    required this.background,
    required this.foreground,
    required this.border,
    required this.solidBackground,
    required this.solidForeground,
  });

  factory lerp(AppChipPalette a, AppChipPalette b, double t) {
    return AppChipPalette(
      background: Color.lerp(a.background, b.background, t) ?? a.background,
      foreground: Color.lerp(a.foreground, b.foreground, t) ?? a.foreground,
      border: Color.lerp(a.border, b.border, t) ?? a.border,
      solidBackground: Color.lerp(a.solidBackground, b.solidBackground, t) ?? a.solidBackground,
      solidForeground: Color.lerp(a.solidForeground, b.solidForeground, t) ?? a.solidForeground,
    );
  }

  final Color background;
  final Color foreground;
  final Color border;
  final Color solidBackground;
  final Color solidForeground;

  AppChipPalette copyWith({
    Color? background,
    Color? foreground,
    Color? border,
    Color? solidBackground,
    Color? solidForeground,
  }) {
    return AppChipPalette(
      background: background ?? this.background,
      foreground: foreground ?? this.foreground,
      border: border ?? this.border,
      solidBackground: solidBackground ?? this.solidBackground,
      solidForeground: solidForeground ?? this.solidForeground,
    );
  }
}

@immutable
final class AppChipColors extends ThemeExtension<AppChipColors> {
  const new({
    required this.gray,
    required this.yellow,
    required this.green,
    required this.blue,
    required this.red,
  });

  final AppChipPalette gray;
  final AppChipPalette yellow;
  final AppChipPalette green;
  final AppChipPalette blue;
  final AppChipPalette red;

  // Badge EIS tanpa garis tepi: border transparan, tint latar + teks status (DESIGN.md §1).
  static const light = AppChipColors(
    gray: AppChipPalette(
      background: Palette.lightSurfaceSubtle,
      foreground: Palette.lightTextSecondary,
      border: Palette.transparent,
      solidBackground: Palette.lightTextSecondary,
      solidForeground: Palette.white,
    ),
    yellow: AppChipPalette(
      background: Palette.warningSoftLight,
      foreground: Palette.warningTextLight,
      border: Palette.transparent,
      solidBackground: Palette.warning,
      solidForeground: Palette.white,
    ),
    green: AppChipPalette(
      background: Palette.successSoftLight,
      foreground: Palette.successTextLight,
      border: Palette.transparent,
      solidBackground: Palette.success,
      solidForeground: Palette.white,
    ),
    blue: AppChipPalette(
      background: Palette.infoSoftLight,
      foreground: Palette.infoTextLight,
      border: Palette.transparent,
      solidBackground: Palette.info,
      solidForeground: Palette.white,
    ),
    red: AppChipPalette(
      background: Palette.errorSoftLight,
      foreground: Palette.errorTextLight,
      border: Palette.transparent,
      solidBackground: Palette.error,
      solidForeground: Palette.white,
    ),
  );

  static const dark = AppChipColors(
    gray: AppChipPalette(
      background: Palette.darkSurfaceSubtle,
      foreground: Palette.darkTextSecondary,
      border: Palette.transparent,
      solidBackground: Palette.darkTextSecondary,
      solidForeground: Palette.darkCanvas,
    ),
    yellow: AppChipPalette(
      background: Palette.warningSoftDark,
      foreground: Palette.warningTextDark,
      border: Palette.transparent,
      solidBackground: Palette.warningDark,
      solidForeground: Palette.onWarningDark,
    ),
    green: AppChipPalette(
      background: Palette.successSoftDark,
      foreground: Palette.successTextDark,
      border: Palette.transparent,
      solidBackground: Palette.successDark,
      solidForeground: Palette.onSuccessDark,
    ),
    blue: AppChipPalette(
      background: Palette.infoSoftDark,
      foreground: Palette.infoTextDark,
      border: Palette.transparent,
      solidBackground: Palette.infoDark,
      solidForeground: Palette.onInfoDark,
    ),
    red: AppChipPalette(
      background: Palette.errorSoftDark,
      foreground: Palette.errorTextDark,
      border: Palette.transparent,
      solidBackground: Palette.errorDark,
      solidForeground: Palette.white,
    ),
  );

  @override
  AppChipColors copyWith({
    AppChipPalette? gray,
    AppChipPalette? yellow,
    AppChipPalette? green,
    AppChipPalette? blue,
    AppChipPalette? red,
  }) {
    return AppChipColors(
      gray: gray ?? this.gray,
      yellow: yellow ?? this.yellow,
      green: green ?? this.green,
      blue: blue ?? this.blue,
      red: red ?? this.red,
    );
  }

  @override
  AppChipColors lerp(ThemeExtension<AppChipColors>? other, double t) {
    if (other is! AppChipColors) return this;
    return AppChipColors(
      gray: AppChipPalette.lerp(gray, other.gray, t),
      yellow: AppChipPalette.lerp(yellow, other.yellow, t),
      green: AppChipPalette.lerp(green, other.green, t),
      blue: AppChipPalette.lerp(blue, other.blue, t),
      red: AppChipPalette.lerp(red, other.red, t),
    );
  }
}
