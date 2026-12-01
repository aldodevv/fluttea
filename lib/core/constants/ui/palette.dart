import 'dart:ui';

/// Token warna EIS Kanwil DJBC Jakarta (sumber: skill/eis_redesign_prototype.html, `--p-*`).
/// Aksen oranye dipakai sama di kedua tema (DESIGN.md §1).
abstract final class Palette {
  static const Color white = Color(0xFFFFFFFF);
  static const Color transparent = Color(0x00000000);

  // Aksen (CTA utama, tab dock aktif, eyebrow)
  static const Color accent = Color(0xFFF25C19);
  static const Color accentPressedLight = Color(0xFFDC4D0E);
  static const Color accentPressedDark = Color(0xFFFF6F2E);
  static const Color accentSoftLight = Color(0x1AF25C19);
  static const Color accentSoftDark = Color(0x29F25C19);
  static const Color accentGlowLight = Color(0x3DF25C19);
  static const Color accentGlowDark = Color(0x57F25C19);

  // Netral — Light
  static const Color lightCanvas = Color(0xFFF6F6F8);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceSubtle = Color(0xFFF0F1F5);
  static const Color lightBorder = Color(0xFFE8E9EE);
  static const Color lightDivider = Color(0xFFECEEF2);
  static const Color lightText = Color(0xFF121316);
  static const Color lightTextSecondary = Color(0xFF636773);
  static const Color lightTextMuted = Color(0xFF969AA6);
  static const Color lightInverse = Color(0xFF18181B);

  // Netral — Dark
  static const Color darkCanvas = Color(0xFF0B0B0D);
  static const Color darkSurface = Color(0xFF16161A);
  static const Color darkSurfaceSubtle = Color(0xFF1F1F25);
  static const Color darkSurfaceElevated = Color(0xFF1C1C22);
  static const Color darkBorder = Color(0xFF26262E);
  static const Color darkDivider = Color(0xFF24242C);
  static const Color darkText = Color(0xFFF7F7F9);
  static const Color darkTextSecondary = Color(0xFF9A9DA8);
  static const Color darkTextMuted = Color(0xFF666974);
  static const Color darkHeroBorder = Color(0xFF2C2623);

  // Status — Light (solid, tint latar badge, teks di atas tint)
  static const Color success = Color(0xFF16A34A);
  static const Color successSoftLight = Color(0x1A16A34A);
  static const Color successTextLight = Color(0xFF15803D);
  static const Color warning = Color(0xFFD97706);
  static const Color warningSoftLight = Color(0x1FD97706);
  static const Color warningTextLight = Color(0xFFB45309);
  static const Color info = Color(0xFF2563EB);
  static const Color infoSoftLight = Color(0x1A2563EB);
  static const Color infoTextLight = Color(0xFF1D4ED8);
  static const Color error = Color(0xFFDC2626);
  static const Color errorSoftLight = Color(0x1ADC2626);
  static const Color errorTextLight = Color(0xFFB91C1C);

  // Status — Dark
  static const Color successDark = Color(0xFF22C55E);
  static const Color onSuccessDark = Color(0xFF052E16);
  static const Color successSoftDark = Color(0x2622C55E);
  static const Color successTextDark = Color(0xFF4ADE80);
  static const Color warningDark = Color(0xFFF59E0B);
  static const Color onWarningDark = Color(0xFF451A03);
  static const Color warningSoftDark = Color(0x29F59E0B);
  static const Color warningTextDark = Color(0xFFFBBF24);
  static const Color infoDark = Color(0xFF60A5FA);
  static const Color onInfoDark = Color(0xFF082F49);
  static const Color infoSoftDark = Color(0x2960A5FA);
  static const Color infoTextDark = Color(0xFF60A5FA);
  static const Color errorDark = Color(0xFFEF4444);
  static const Color errorSoftDark = Color(0x29EF4444);
  static const Color errorTextDark = Color(0xFFF87171);

  // Progress bar berarsir
  static const Color hatchStripeLight = Color(0xFFE6E8EE);
  static const Color hatchGapLight = Color(0xFFF2F3F7);
  static const Color hatchStripeDark = Color(0xFF222229);
  static const Color hatchGapDark = Color(0xFF1A1A20);

  // Grafik batang NKO bulanan
  static const Color barIdleLight = Color(0xFFD7DBE6);
  static const Color barReferenceLight = Color(0xFF1A1C22);
  static const Color barFutureLight = Color(0xFFECEEF3);
  static const Color barIdleDark = Color(0xFF2A2A34);
  static const Color barReferenceDark = Color(0xFFE4E6ED);
  static const Color barFutureDark = Color(0xFF1A1A21);

  // Floating dock & bayangan
  static const Color dockLight = Color(0xF5FFFFFF);
  static const Color dockDark = Color(0xF516161A);
  static const Color dockShadowLight = Color(0x1A0F172A);
  static const Color dockShadowDark = Color(0xA6000000);
  static const Color cardShadowLight = Color(0x0A101828);
}
