import 'package:fluttea/core/constants/ui/typography.dart';
import 'package:fluttea/core/theme/color_scheme.dart';
import 'package:fluttea/core/theme/component_themes/appbar_theme.dart';
import 'package:fluttea/core/theme/component_themes/bottom_sheet_theme.dart';
import 'package:fluttea/core/theme/component_themes/button_theme.dart';
import 'package:fluttea/core/theme/component_themes/card_theme.dart';
import 'package:fluttea/core/theme/component_themes/dialog_theme.dart';
import 'package:fluttea/core/theme/component_themes/input_theme.dart';
import 'package:fluttea/core/theme/component_themes/navigation_bar_theme.dart';
import 'package:fluttea/core/theme/extensions/app_chart_colors.dart';
import 'package:fluttea/core/theme/extensions/app_chip_colors.dart';
import 'package:fluttea/core/theme/extensions/app_spacing_theme.dart';
import 'package:fluttea/core/theme/extensions/app_status_colors.dart';
import 'package:fluttea/core/theme/extensions/app_surface_colors.dart';
import 'package:fluttea/core/theme/text_theme.dart';
import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  static ThemeData light() => _build(
    colors: AppColorScheme.light(),
    statusColors: AppStatusColors.light,
    chipColors: AppChipColors.light,
    chartColors: AppChartColors.light,
    surfaceColors: AppSurfaceColors.light,
  );

  static ThemeData dark() => _build(
    colors: AppColorScheme.dark(),
    statusColors: AppStatusColors.dark,
    chipColors: AppChipColors.dark,
    chartColors: AppChartColors.dark,
    surfaceColors: AppSurfaceColors.dark,
  );

  static ThemeData _build({
    required ColorScheme colors,
    required AppStatusColors statusColors,
    required AppChipColors chipColors,
    required AppChartColors chartColors,
    required AppSurfaceColors surfaceColors,
  }) {
    return ThemeData(
      useMaterial3: true,
      fontFamily: FontFamilies.plusJakartaSans,
      colorScheme: colors,
      scaffoldBackgroundColor: colors.surface,
      textTheme: AppTextTheme.build(colors),
      appBarTheme: AppAppBarTheme.build(colors),
      elevatedButtonTheme: AppButtonTheme.elevated(colors),
      filledButtonTheme: AppButtonTheme.filled(colors),
      outlinedButtonTheme: AppButtonTheme.outlined(colors),
      textButtonTheme: AppButtonTheme.text(colors),
      inputDecorationTheme: AppInputTheme.build(colors),
      cardTheme: AppCardTheme.build(colors),
      dialogTheme: AppDialogTheme.build(colors),
      bottomSheetTheme: AppBottomSheetTheme.build(colors),
      bottomAppBarTheme: AppNavigationTheme.bottomAppBar(colors),
      floatingActionButtonTheme: AppNavigationTheme.fab(colors),
      snackBarTheme: AppNavigationTheme.snackBar(colors),
      dividerTheme: AppNavigationTheme.divider(colors),
      extensions: [statusColors, chipColors, chartColors, surfaceColors, AppSpacingTheme.regular],
    );
  }
}
