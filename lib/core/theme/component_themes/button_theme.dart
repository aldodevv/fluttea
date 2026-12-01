import 'package:fluttea/core/constants/ui/elevations.dart';
import 'package:fluttea/core/constants/ui/radii.dart';
import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Tombol EIS: filled = Orange Base (CTA utama), tonal/outlined = tombol sekunder netral.
abstract final class AppButtonTheme {
  static const _minTouchTarget = Size(64, 48);
  static const _padding = EdgeInsets.symmetric(horizontal: Spacing.md, vertical: Spacing.sm);
  static const _shape = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(Radii.button)),
  );

  static ElevatedButtonThemeData elevated(ColorScheme colors) {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        minimumSize: _minTouchTarget,
        padding: _padding,
        backgroundColor: colors.surfaceContainerLowest,
        foregroundColor: colors.onSurface,
        elevation: Elevations.level1,
        shape: _shape,
      ),
    );
  }

  static FilledButtonThemeData filled(ColorScheme colors) {
    return FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: _minTouchTarget,
        padding: _padding,
        backgroundColor: colors.primary,
        foregroundColor: colors.onPrimary,
        elevation: Elevations.level0,
        shape: _shape,
      ),
    );
  }

  static OutlinedButtonThemeData outlined(ColorScheme colors) {
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: _minTouchTarget,
        padding: _padding,
        backgroundColor: colors.surfaceContainer,
        foregroundColor: colors.onSurface,
        side: BorderSide(color: colors.outlineVariant),
        shape: _shape,
      ),
    );
  }

  static TextButtonThemeData text(ColorScheme colors) {
    return TextButtonThemeData(
      style: TextButton.styleFrom(
        minimumSize: _minTouchTarget,
        padding: _padding,
        foregroundColor: colors.primary,
        shape: _shape,
      ),
    );
  }
}
