import 'package:fluttea/core/constants/ui/palette.dart';
import 'package:material_ui/material_ui.dart';

/// Warna grafik EIS.
/// Batang NKO: `barDefault` = bulan biasa, `barReference` = bulan terverifikasi terakhir (Agu),
/// `barHighlight` = bulan berjalan (Sep), `barEmptyFill` = bulan yang belum berjalan.
/// Garis IKU: `seriesPrimary` = realisasi, `seriesSecondary` = target (garis putus).
@immutable
final class AppChartColors extends ThemeExtension<AppChartColors> {
  const new({
    required this.cardSurface,
    required this.cardBorder,
    required this.barDefault,
    required this.barReference,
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
  final Color barReference;
  final Color barHighlight;
  final Color barEmptyFill;
  final Color barEmptyStroke;
  final Color seriesPrimary;
  final Color seriesSecondary;
  final Color gridLine;
  final Color kpiAccent;

  static const light = AppChartColors(
    cardSurface: Palette.lightSurface,
    cardBorder: Palette.lightBorder,
    barDefault: Palette.barIdleLight,
    barReference: Palette.barReferenceLight,
    barHighlight: Palette.accent,
    barEmptyFill: Palette.barFutureLight,
    barEmptyStroke: Palette.lightBorder,
    seriesPrimary: Palette.accent,
    seriesSecondary: Palette.lightTextMuted,
    gridLine: Palette.lightDivider,
    kpiAccent: Palette.accent,
  );

  static const dark = AppChartColors(
    cardSurface: Palette.darkSurface,
    cardBorder: Palette.darkBorder,
    barDefault: Palette.barIdleDark,
    barReference: Palette.barReferenceDark,
    barHighlight: Palette.accent,
    barEmptyFill: Palette.barFutureDark,
    barEmptyStroke: Palette.darkBorder,
    seriesPrimary: Palette.accent,
    seriesSecondary: Palette.darkTextMuted,
    gridLine: Palette.darkDivider,
    kpiAccent: Palette.accent,
  );

  @override
  AppChartColors copyWith({
    Color? cardSurface,
    Color? cardBorder,
    Color? barDefault,
    Color? barReference,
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
      barReference: barReference ?? this.barReference,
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
    Color mix(Color a, Color b) => Color.lerp(a, b, t) ?? a;
    return AppChartColors(
      cardSurface: mix(cardSurface, other.cardSurface),
      cardBorder: mix(cardBorder, other.cardBorder),
      barDefault: mix(barDefault, other.barDefault),
      barReference: mix(barReference, other.barReference),
      barHighlight: mix(barHighlight, other.barHighlight),
      barEmptyFill: mix(barEmptyFill, other.barEmptyFill),
      barEmptyStroke: mix(barEmptyStroke, other.barEmptyStroke),
      seriesPrimary: mix(seriesPrimary, other.seriesPrimary),
      seriesSecondary: mix(seriesSecondary, other.seriesSecondary),
      gridLine: mix(gridLine, other.gridLine),
      kpiAccent: mix(kpiAccent, other.kpiAccent),
    );
  }
}
