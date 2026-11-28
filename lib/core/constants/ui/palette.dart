import 'dart:ui';

abstract final class Palette {
  static const Color seed = Color(0xFF0B6E4F);

  // Semantic status tokens
  static const Color success = Color(0xFF2E7D32);
  static const Color warning = Color(0xFFED6C02);
  static const Color info = Color(0xFF0288D1);
  static const Color error = Color(0xFFD32F2F);

  static const Color successDark = Color(0xFF66BB6A);
  static const Color warningDark = Color(0xFFFFA726);
  static const Color infoDark = Color(0xFF29B6F6);
  static const Color errorDark = Color(0xFFEF5350);

  // Neutral surfaces (Light & Dark)
  static const Color lightBackground = Color(0xFFF6F8FB);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceContainer = Color(0xFFEEF2F7);

  static const Color darkBackground = Color(0xFF091224);
  static const Color darkSurface = Color(0xFF0E1B33);
  static const Color darkSurfaceContainer = Color(0xFF152544);
  static const Color darkSurfaceContainerHigh = Color(0xFF1C3056);
  static const Color darkOutlineVariant = Color(0xFF253B63);

  // Chip tokens — Light
  static const Color chipGrayBgLight = Color(0xFFE9EEF5);
  static const Color chipGrayFgLight = Color(0xFF475569);
  static const Color chipGrayBorderLight = Color(0xFFCBD5E1);
  static const Color chipGraySolidLight = Color(0xFF475569);

  static const Color chipYellowBgLight = Color(0xFFFEF3C7);
  static const Color chipYellowFgLight = Color(0xFF92400E);
  static const Color chipYellowBorderLight = Color(0xFFFCD34D);
  static const Color chipYellowSolidLight = Color(0xFFD97706);

  static const Color chipGreenBgLight = Color(0xFFD1FAE5);
  static const Color chipGreenFgLight = Color(0xFF065F46);
  static const Color chipGreenBorderLight = Color(0xFF6EE7B7);
  static const Color chipGreenSolidLight = Color(0xFF059669);

  static const Color chipBlueBgLight = Color(0xFFDBEAFE);
  static const Color chipBlueFgLight = Color(0xFF1E40AF);
  static const Color chipBlueBorderLight = Color(0xFF93C5FD);
  static const Color chipBlueSolidLight = Color(0xFF2563EB);

  static const Color chipRedBgLight = Color(0xFFFEE2E2);
  static const Color chipRedFgLight = Color(0xFF991B1B);
  static const Color chipRedBorderLight = Color(0xFFFCA5A5);
  static const Color chipRedSolidLight = Color(0xFFDC2626);

  // Chip tokens — Dark
  static const Color chipGrayBgDark = Color(0xFF1E2D45);
  static const Color chipGrayFgDark = Color(0xFFCBD5E1);
  static const Color chipGrayBorderDark = Color(0xFF334155);
  static const Color chipGraySolidDark = Color(0xFF64748B);

  static const Color chipYellowBgDark = Color(0xFF3A2E12);
  static const Color chipYellowFgDark = Color(0xFFFDE047);
  static const Color chipYellowBorderDark = Color(0xFF713F12);
  static const Color chipYellowSolidDark = Color(0xFFEAB308);

  static const Color chipGreenBgDark = Color(0xFF0F3B34);
  static const Color chipGreenFgDark = Color(0xFF5EEAD4);
  static const Color chipGreenBorderDark = Color(0xFF115E59);
  static const Color chipGreenSolidDark = Color(0xFF10B981);

  static const Color chipBlueBgDark = Color(0xFF132D54);
  static const Color chipBlueFgDark = Color(0xFF93C5FD);
  static const Color chipBlueBorderDark = Color(0xFF1D4ED8);
  static const Color chipBlueSolidDark = Color(0xFF3B82F6);

  static const Color chipRedBgDark = Color(0xFF3F1820);
  static const Color chipRedFgDark = Color(0xFFFCA5A5);
  static const Color chipRedBorderDark = Color(0xFF991B1B);
  static const Color chipRedSolidDark = Color(0xFFEF4444);

  // Chart tokens — Light
  static const Color chartCardSurfaceLight = Color(0xFFFFFFFF);
  static const Color chartCardBorderLight = Color(0xFFE2E8F0);
  static const Color chartBarDefaultLight = Color(0xFF3B66A8);
  static const Color chartBarHighlightLight = Color(0xFFF59E0B);
  static const Color chartEmptyFillLight = Color(0xFFF1F5F9);
  static const Color chartEmptyStrokeLight = Color(0xFF94A3B8);
  static const Color chartSeriesPrimaryLight = Color(0xFFEA8A00);
  static const Color chartSeriesSecondaryLight = Color(0xFF64748B);
  static const Color chartGridLineLight = Color(0xFFE2E8F0);
  static const Color chartKpiAccentLight = Color(0xFFD97706);

  // Chart tokens — Dark
  static const Color chartCardSurfaceDark = Color(0xFF0D1D36);
  static const Color chartCardBorderDark = Color(0xFF1D3354);
  static const Color chartBarDefaultDark = Color(0xFF2B4C80);
  static const Color chartBarHighlightDark = Color(0xFFF59E0B);
  static const Color chartEmptyFillDark = Color(0xFF132440);
  static const Color chartEmptyStrokeDark = Color(0xFF475C7A);
  static const Color chartSeriesPrimaryDark = Color(0xFFF59E0B);
  static const Color chartSeriesSecondaryDark = Color(0xFF7B8FA8);
  static const Color chartGridLineDark = Color(0xFF1E3252);
  static const Color chartKpiAccentDark = Color(0xFFFACC15);

  static const Color white = Color(0xFFFFFFFF);
  static const Color darkInk = Color(0xFF091224);
}
