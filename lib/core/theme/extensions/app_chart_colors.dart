import 'package:fluttea/core/constants/ui/palette.dart';
import 'package:material_ui/material_ui.dart';

@immutable
final class AppChartColors extends ThemeExtension<AppChartColors> {
  const new({
    required this.cardSurface,
    required this.cardBorder,
    required this.barDefault,
    required this.barHighlight,
    required this.barEmptyFill,
    required this.barEmptyStroke,
    required this.seriesPrimary,
    required this.seriesSecondary,
    required this.gridLine,
    required this.kpiAccent,
  });

  final Color cardSurface;
  final Color cardBorder;
  final Color barDefault;
  final Color barHighlight;
  final Color barEmptyFill;
  final Color barEmptyStroke;
  final Color seriesPrimary;
  final Color seriesSecondary;
  final Color gridLine;
  final Color kpiAccent;

  static const light = AppChartColors(
    cardSurface: Palette.chartCardSurfaceLight,
    cardBorder: Palette.chartCardBorderLight,
    barDefault: Palette.chartBarDefaultLight,
    barHighlight: Palette.chartBarHighlightLight,
    barEmptyFill: Palette.chartEmptyFillLight,
    barEmptyStroke: Palette.chartEmptyStrokeLight,
    seriesPrimary: Palette.chartSeriesPrimaryLight,
    seriesSecondary: Palette.chartSeriesSecondaryLight,
    gridLine: Palette.chartGridLineLight,
    kpiAccent: Palette.chartKpiAccentLight,
  );

  static const dark = AppChartColors(
    cardSurface: Palette.chartCardSurfaceDark,
    cardBorder: Palette.chartCardBorderDark,
    barDefault: Palette.chartBarDefaultDark,
    barHighlight: Palette.chartBarHighlightDark,
    barEmptyFill: Palette.chartEmptyFillDark,
    barEmptyStroke: Palette.chartEmptyStrokeDark,
    seriesPrimary: Palette.chartSeriesPrimaryDark,
    seriesSecondary: Palette.chartSeriesSecondaryDark,
    gridLine: Palette.chartGridLineDark,
    kpiAccent: Palette.chartKpiAccentDark,
  );

  @override
  AppChartColors copyWith({
    Color? cardSurface,
    Color? cardBorder,
    Color? barDefault,
    Color? barHighlight,
    Color? barEmptyFill,
    Color? barEmptyStroke,
    Color? seriesPrimary,
    Color? seriesSecondary,
    Color? gridLine,
    Color? kpiAccent,
  }) {
    return AppChartColors(
      cardSurface: cardSurface ?? this.cardSurface,
      cardBorder: cardBorder ?? this.cardBorder,
      barDefault: barDefault ?? this.barDefault,
      barHighlight: barHighlight ?? this.barHighlight,
      barEmptyFill: barEmptyFill ?? this.barEmptyFill,
      barEmptyStroke: barEmptyStroke ?? this.barEmptyStroke,
      seriesPrimary: seriesPrimary ?? this.seriesPrimary,
      seriesSecondary: seriesSecondary ?? this.seriesSecondary,
      gridLine: gridLine ?? this.gridLine,
      kpiAccent: kpiAccent ?? this.kpiAccent,
    );
  }

  @override
  AppChartColors lerp(ThemeExtension<AppChartColors>? other, double t) {
    if (other is! AppChartColors) return this;
    return AppChartColors(
      cardSurface: Color.lerp(cardSurface, other.cardSurface, t) ?? cardSurface,
      cardBorder: Color.lerp(cardBorder, other.cardBorder, t) ?? cardBorder,
      barDefault: Color.lerp(barDefault, other.barDefault, t) ?? barDefault,
      barHighlight: Color.lerp(barHighlight, other.barHighlight, t) ?? barHighlight,
      barEmptyFill: Color.lerp(barEmptyFill, other.barEmptyFill, t) ?? barEmptyFill,
      barEmptyStroke: Color.lerp(barEmptyStroke, other.barEmptyStroke, t) ?? barEmptyStroke,
      seriesPrimary: Color.lerp(seriesPrimary, other.seriesPrimary, t) ?? seriesPrimary,
      seriesSecondary: Color.lerp(seriesSecondary, other.seriesSecondary, t) ?? seriesSecondary,
      gridLine: Color.lerp(gridLine, other.gridLine, t) ?? gridLine,
      kpiAccent: Color.lerp(kpiAccent, other.kpiAccent, t) ?? kpiAccent,
    );
  }
}
