import 'package:fluttea/core/constants/ui/palette.dart';
import 'package:material_ui/material_ui.dart';

/// Token permukaan EIS yang tidak punya slot di ColorScheme.
@immutable
final class AppSurfaceColors extends ThemeExtension<AppSurfaceColors> {
  const new({
    required this.accentSoft,
    required this.accentPressed,
    required this.accentGlow,
    required this.divider,
    required this.hatchStripe,
    required this.hatchGap,
    required this.dock,
    required this.dockShadow,
    required this.cardShadow,
    required this.heroBorder,
  });

  /// Tint lembut ikon/badge oranye.
  final Color accentSoft;

  /// Warna tombol utama saat ditekan.
  final Color accentPressed;

  /// Bayangan lembut di bawah tombol oranye & tab dock aktif.
  final Color accentGlow;

  /// Garis pemisah 1px di dalam kartu.
  final Color divider;

  /// Dua warna arsir diagonal pada track progress.
  final Color hatchStripe;
  final Color hatchGap;

  /// Latar & bayangan floating pill dock.
  final Color dock;
  final Color dockShadow;

  /// Bayangan kartu (transparan di tema gelap).
  final Color cardShadow;

  /// Garis tepi kartu hero (Rapat DKRO).
  final Color heroBorder;

  static const light = AppSurfaceColors(
    accentSoft: Palette.accentSoftLight,
    accentPressed: Palette.accentPressedLight,
    accentGlow: Palette.accentGlowLight,
    divider: Palette.lightDivider,
    hatchStripe: Palette.hatchStripeLight,
    hatchGap: Palette.hatchGapLight,
    dock: Palette.dockLight,
    dockShadow: Palette.dockShadowLight,
    cardShadow: Palette.cardShadowLight,
    heroBorder: Palette.lightBorder,
  );

  static const dark = AppSurfaceColors(
    accentSoft: Palette.accentSoftDark,
    accentPressed: Palette.accentPressedDark,
    accentGlow: Palette.accentGlowDark,
    divider: Palette.darkDivider,
    hatchStripe: Palette.hatchStripeDark,
    hatchGap: Palette.hatchGapDark,
    dock: Palette.dockDark,
    dockShadow: Palette.dockShadowDark,
    cardShadow: Palette.transparent,
    heroBorder: Palette.darkHeroBorder,
  );

  @override
  AppSurfaceColors copyWith({
    Color? accentSoft,
    Color? accentPressed,
    Color? accentGlow,
    Color? divider,
    Color? hatchStripe,
    Color? hatchGap,
    Color? dock,
    Color? dockShadow,
    Color? cardShadow,
    Color? heroBorder,
  }) {
    return AppSurfaceColors(
      accentSoft: accentSoft ?? this.accentSoft,
      accentPressed: accentPressed ?? this.accentPressed,
      accentGlow: accentGlow ?? this.accentGlow,
      divider: divider ?? this.divider,
      hatchStripe: hatchStripe ?? this.hatchStripe,
      hatchGap: hatchGap ?? this.hatchGap,
      dock: dock ?? this.dock,
      dockShadow: dockShadow ?? this.dockShadow,
      cardShadow: cardShadow ?? this.cardShadow,
      heroBorder: heroBorder ?? this.heroBorder,
    );
  }

  @override
  AppSurfaceColors lerp(ThemeExtension<AppSurfaceColors>? other, double t) {
    if (other is! AppSurfaceColors) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t) ?? a;
    return AppSurfaceColors(
      accentSoft: mix(accentSoft, other.accentSoft),
      accentPressed: mix(accentPressed, other.accentPressed),
      accentGlow: mix(accentGlow, other.accentGlow),
      divider: mix(divider, other.divider),
      hatchStripe: mix(hatchStripe, other.hatchStripe),
      hatchGap: mix(hatchGap, other.hatchGap),
      dock: mix(dock, other.dock),
      dockShadow: mix(dockShadow, other.dockShadow),
      cardShadow: mix(cardShadow, other.cardShadow),
      heroBorder: mix(heroBorder, other.heroBorder),
    );
  }
}
