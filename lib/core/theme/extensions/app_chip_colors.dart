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

  static const light = AppChipColors(
    gray: AppChipPalette(
      background: Palette.chipGrayBgLight,
      foreground: Palette.chipGrayFgLight,
      border: Palette.chipGrayBorderLight,
      solidBackground: Palette.chipGraySolidLight,
      solidForeground: Palette.white,
    ),
    yellow: AppChipPalette(
      background: Palette.chipYellowBgLight,
      foreground: Palette.chipYellowFgLight,
      border: Palette.chipYellowBorderLight,
      solidBackground: Palette.chipYellowSolidLight,
      solidForeground: Palette.white,
    ),
    green: AppChipPalette(
      background: Palette.chipGreenBgLight,
      foreground: Palette.chipGreenFgLight,
      border: Palette.chipGreenBorderLight,
      solidBackground: Palette.chipGreenSolidLight,
      solidForeground: Palette.white,
    ),
    blue: AppChipPalette(
      background: Palette.chipBlueBgLight,
      foreground: Palette.chipBlueFgLight,
      border: Palette.chipBlueBorderLight,
      solidBackground: Palette.chipBlueSolidLight,
      solidForeground: Palette.white,
    ),
    red: AppChipPalette(
      background: Palette.chipRedBgLight,
      foreground: Palette.chipRedFgLight,
      border: Palette.chipRedBorderLight,
      solidBackground: Palette.chipRedSolidLight,
      solidForeground: Palette.white,
    ),
  );

  static const dark = AppChipColors(
    gray: AppChipPalette(
      background: Palette.chipGrayBgDark,
      foreground: Palette.chipGrayFgDark,
      border: Palette.chipGrayBorderDark,
      solidBackground: Palette.chipGraySolidDark,
      solidForeground: Palette.white,
    ),
    yellow: AppChipPalette(
      background: Palette.chipYellowBgDark,
      foreground: Palette.chipYellowFgDark,
      border: Palette.chipYellowBorderDark,
      solidBackground: Palette.chipYellowSolidDark,
      solidForeground: Palette.darkInk,
    ),
    green: AppChipPalette(
      background: Palette.chipGreenBgDark,
      foreground: Palette.chipGreenFgDark,
      border: Palette.chipGreenBorderDark,
      solidBackground: Palette.chipGreenSolidDark,
      solidForeground: Palette.darkInk,
    ),
    blue: AppChipPalette(
      background: Palette.chipBlueBgDark,
      foreground: Palette.chipBlueFgDark,
      border: Palette.chipBlueBorderDark,
      solidBackground: Palette.chipBlueSolidDark,
      solidForeground: Palette.white,
    ),
    red: AppChipPalette(
      background: Palette.chipRedBgDark,
      foreground: Palette.chipRedFgDark,
      border: Palette.chipRedBorderDark,
      solidBackground: Palette.chipRedSolidDark,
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
