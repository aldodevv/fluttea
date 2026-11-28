import 'package:fluttea/core/constants/ui/palette.dart';
import 'package:material_ui/material_ui.dart';

abstract final class AppColorScheme {
  static ColorScheme light() {
    return ColorScheme.fromSeed(
      seedColor: Palette.seed,
      error: Palette.error,
      surface: Palette.lightBackground,
    ).copyWith(
      surfaceContainerLowest: Palette.lightSurface,
      surfaceContainerLow: Palette.lightSurface,
      surfaceContainer: Palette.lightSurfaceContainer,
    );
  }

  static ColorScheme dark() {
    return ColorScheme.fromSeed(
      seedColor: Palette.seed,
      brightness: Brightness.dark,
      error: Palette.errorDark,
      surface: Palette.darkBackground,
    ).copyWith(
      surfaceContainerLowest: Palette.darkBackground,
      surfaceContainerLow: Palette.darkSurface,
      surfaceContainer: Palette.darkSurfaceContainer,
      surfaceContainerHigh: Palette.darkSurfaceContainerHigh,
      outlineVariant: Palette.darkOutlineVariant,
    );
  }
}
