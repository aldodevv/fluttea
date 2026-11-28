import 'package:fluttea/core/constants/ui/elevations.dart';
import 'package:fluttea/core/constants/ui/radii.dart';
import 'package:material_ui/material_ui.dart';

abstract final class AppNavigationTheme {
  static BottomAppBarThemeData bottomAppBar(ColorScheme colors) {
    return BottomAppBarThemeData(
      color: colors.surfaceContainerLow,
      surfaceTintColor: colors.surfaceTint,
      elevation: Elevations.level2,
    );
  }

  static FloatingActionButtonThemeData fab(ColorScheme colors) {
    return FloatingActionButtonThemeData(
      backgroundColor: colors.primary,
      foregroundColor: colors.onPrimary,
      elevation: Elevations.level3,
      shape: const CircleBorder(),
    );
  }

  static SnackBarThemeData snackBar(ColorScheme colors) {
    return SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: colors.inverseSurface,
      contentTextStyle: TextStyle(color: colors.onInverseSurface),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radii.md)),
    );
  }

  static DividerThemeData divider(ColorScheme colors) {
    return DividerThemeData(color: colors.outlineVariant.withValues(alpha: 0.6), thickness: 1);
  }
}
