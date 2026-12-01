import 'package:fluttea/core/constants/ui/typography.dart';
import 'package:material_ui/material_ui.dart';

/// Tipografi EIS: Plus Jakarta Sans, angka tabular di semua gaya (DESIGN.md §2).
///
/// displaySmall   34/800  angka hero (NKO)
/// headlineMedium 26/800  judul layar login
/// headlineSmall  24/800  angka KPI tile
/// titleLarge     20/800  skor IKU, angka ringkas
/// titleMedium    17/800  judul kartu hero / detail
/// titleSmall     15/700  judul top bar
/// bodyLarge      14/700  judul item & section
/// bodyMedium     13/400  teks isi
/// bodySmall      12/400  metadata (warna sekunder)
/// labelLarge     13/700  tombol
/// labelMedium    12/600  chip, badge, label field
/// labelSmall     12/700  eyebrow (warna aksen diberikan di widget)
abstract final class AppTextTheme {
  static const _tabular = [FontFeature.tabularFigures()];

  static TextTheme build(ColorScheme colors) {
    TextStyle style(double size, FontWeight weight, Color color, {double height = 1.4}) {
      return TextStyle(
        fontFamily: FontFamilies.plusJakartaSans,
        fontSize: size,
        fontWeight: weight,
        height: height,
        letterSpacing: 0,
        color: color,
        fontFeatures: _tabular,
      );
    }

    final ink = colors.onSurface;
    final ink2 = colors.onSurfaceVariant;

    return TextTheme(
      displayLarge: style(FontSizes.display, FontWeight.w800, ink, height: 1),
      displayMedium: style(FontSizes.display, FontWeight.w800, ink, height: 1),
      displaySmall: style(FontSizes.display, FontWeight.w800, ink, height: 1),
      headlineLarge: style(FontSizes.heading, FontWeight.w800, ink, height: 1.2),
      headlineMedium: style(FontSizes.heading, FontWeight.w800, ink, height: 1.2),
      headlineSmall: style(FontSizes.metricLarge, FontWeight.w800, ink, height: 1.15),
      titleLarge: style(FontSizes.metric, FontWeight.w800, ink, height: 1.1),
      titleMedium: style(FontSizes.titleLarge, FontWeight.w800, ink, height: 1.3),
      titleSmall: style(FontSizes.title, FontWeight.w700, ink, height: 1.3),
      bodyLarge: style(FontSizes.bodyLarge, FontWeight.w700, ink, height: 1.35),
      bodyMedium: style(FontSizes.body, FontWeight.w400, ink),
      bodySmall: style(FontSizes.caption, FontWeight.w400, ink2, height: 1.5),
      labelLarge: style(FontSizes.body, FontWeight.w700, ink),
      labelMedium: style(FontSizes.caption, FontWeight.w600, ink2),
      labelSmall: style(FontSizes.caption, FontWeight.w700, ink2),
    );
  }
}
