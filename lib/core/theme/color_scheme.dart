import 'package:fluttea/core/constants/ui/palette.dart';
import 'package:material_ui/material_ui.dart';

/// Pemetaan token EIS ke ColorScheme. Dibuat manual (bukan fromSeed) agar warna persis prototipe.
///
/// surface            = kanvas layar
/// surfaceContainerLowest = permukaan kartu
/// surfaceContainer   = input, track, tombol sekunder
/// outlineVariant     = garis tepi 1px kartu
/// onSurfaceVariant   = teks sekunder, outline = teks muted
abstract final class AppColorScheme {
  static ColorScheme light() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: Palette.accent,
      onPrimary: Palette.white,
      primaryContainer: Palette.accentSoftLight,
      onPrimaryContainer: Palette.accent,
      secondary: Palette.lightText,
      onSecondary: Palette.white,
      secondaryContainer: Palette.lightSurfaceSubtle,
      onSecondaryContainer: Palette.lightText,
      error: Palette.error,
      onError: Palette.white,
      errorContainer: Palette.errorSoftLight,
      onErrorContainer: Palette.errorTextLight,
      surface: Palette.lightCanvas,
      onSurface: Palette.lightText,
      onSurfaceVariant: Palette.lightTextSecondary,
      surfaceContainerLowest: Palette.lightSurface,
      surfaceContainerLow: Palette.lightSurface,
      surfaceContainer: Palette.lightSurfaceSubtle,
      surfaceContainerHigh: Palette.lightSurfaceSubtle,
      surfaceContainerHighest: Palette.lightBorder,
      outline: Palette.lightTextMuted,
      outlineVariant: Palette.lightBorder,
      inverseSurface: Palette.lightInverse,
      onInverseSurface: Palette.white,
      inversePrimary: Palette.accentPressedDark,
      shadow: Palette.cardShadowLight,
      scrim: Palette.dockShadowDark,
      surfaceTint: Palette.transparent,
    );
  }

  static ColorScheme dark() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: Palette.accent,
      onPrimary: Palette.white,
      primaryContainer: Palette.accentSoftDark,
      onPrimaryContainer: Palette.accent,
      secondary: Palette.darkText,
      onSecondary: Palette.darkCanvas,
      secondaryContainer: Palette.darkSurfaceSubtle,
      onSecondaryContainer: Palette.darkText,
      error: Palette.errorDark,
      onError: Palette.white,
      errorContainer: Palette.errorSoftDark,
      onErrorContainer: Palette.errorTextDark,
      surface: Palette.darkCanvas,
      onSurface: Palette.darkText,
      onSurfaceVariant: Palette.darkTextSecondary,
      surfaceContainerLowest: Palette.darkSurface,
      surfaceContainerLow: Palette.darkSurface,
      surfaceContainer: Palette.darkSurfaceSubtle,
      surfaceContainerHigh: Palette.darkSurfaceElevated,
      surfaceContainerHighest: Palette.darkBorder,
      outline: Palette.darkTextMuted,
      outlineVariant: Palette.darkBorder,
      inverseSurface: Palette.lightInverse,
      onInverseSurface: Palette.white,
      inversePrimary: Palette.accentPressedLight,
      shadow: Palette.dockShadowDark,
      scrim: Palette.dockShadowDark,
      surfaceTint: Palette.transparent,
    );
  }
}
