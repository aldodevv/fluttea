import 'package:fluttea/core/constants/ui/elevations.dart';
import 'package:fluttea/core/constants/ui/radii.dart';
import 'package:material_ui/material_ui.dart';

/// Kartu EIS datar: permukaan + garis tepi 1px, tanpa elevasi (DESIGN.md "Zero Gradient Card-Slop").
abstract final class AppCardTheme {
  static CardThemeData build(ColorScheme colors) {
    return CardThemeData(
      elevation: Elevations.level0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Radii.card),
        side: BorderSide(color: colors.outlineVariant),
      ),
      color: colors.surfaceContainerLowest,
      surfaceTintColor: colors.surfaceTint,
      clipBehavior: Clip.antiAlias,
    );
  }
}
