import 'package:fluttea/core/constants/ui/palette.dart';
import 'package:material_ui/material_ui.dart';

/// Warna status. `x`/`onX` = solid (snackbar, banner offline);
/// `xContainer`/`onXContainer` = tint badge & banner EIS beserta warna teksnya.
/// Danger solid memakai `ColorScheme.error`.
@immutable
final class AppStatusColors extends ThemeExtension<AppStatusColors> {
  const new({
    required this.success,
    required this.onSuccess,
    required this.successContainer,
    required this.onSuccessContainer,
    required this.warning,
    required this.onWarning,
    required this.warningContainer,
    required this.onWarningContainer,
    required this.info,
    required this.onInfo,
    required this.infoContainer,
    required this.onInfoContainer,
    required this.dangerContainer,
    required this.onDangerContainer,
  });

  final Color success;
  final Color onSuccess;
  final Color successContainer;
  final Color onSuccessContainer;
  final Color warning;
  final Color onWarning;
  final Color warningContainer;
  final Color onWarningContainer;
  final Color info;
  final Color onInfo;
  final Color infoContainer;
  final Color onInfoContainer;
  final Color dangerContainer;
  final Color onDangerContainer;

  static const light = AppStatusColors(
    success: Palette.success,
    onSuccess: Palette.white,
    successContainer: Palette.successSoftLight,
    onSuccessContainer: Palette.successTextLight,
    warning: Palette.warning,
    onWarning: Palette.white,
    warningContainer: Palette.warningSoftLight,
    onWarningContainer: Palette.warningTextLight,
    info: Palette.info,
    onInfo: Palette.white,
    infoContainer: Palette.infoSoftLight,
    onInfoContainer: Palette.infoTextLight,
    dangerContainer: Palette.errorSoftLight,
    onDangerContainer: Palette.errorTextLight,
  );

  static const dark = AppStatusColors(
    success: Palette.successDark,
    onSuccess: Palette.onSuccessDark,
    successContainer: Palette.successSoftDark,
    onSuccessContainer: Palette.successTextDark,
    warning: Palette.warningDark,
    onWarning: Palette.onWarningDark,
    warningContainer: Palette.warningSoftDark,
    onWarningContainer: Palette.warningTextDark,
    info: Palette.infoDark,
    onInfo: Palette.onInfoDark,
    infoContainer: Palette.infoSoftDark,
    onInfoContainer: Palette.infoTextDark,
    dangerContainer: Palette.errorSoftDark,
    onDangerContainer: Palette.errorTextDark,
  );

  @override
  AppStatusColors copyWith({
    Color? success,
    Color? onSuccess,
    Color? successContainer,
    Color? onSuccessContainer,
    Color? warning,
    Color? onWarning,
    Color? warningContainer,
    Color? onWarningContainer,
    Color? info,
    Color? onInfo,
    Color? infoContainer,
    Color? onInfoContainer,
    Color? dangerContainer,
    Color? onDangerContainer,
  }) {
    return AppStatusColors(
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      successContainer: successContainer ?? this.successContainer,
      onSuccessContainer: onSuccessContainer ?? this.onSuccessContainer,
      warning: warning ?? this.warning,
      onWarning: onWarning ?? this.onWarning,
      warningContainer: warningContainer ?? this.warningContainer,
      onWarningContainer: onWarningContainer ?? this.onWarningContainer,
      info: info ?? this.info,
      onInfo: onInfo ?? this.onInfo,
      infoContainer: infoContainer ?? this.infoContainer,
      onInfoContainer: onInfoContainer ?? this.onInfoContainer,
      dangerContainer: dangerContainer ?? this.dangerContainer,
      onDangerContainer: onDangerContainer ?? this.onDangerContainer,
    );
  }

  @override
  AppStatusColors lerp(ThemeExtension<AppStatusColors>? other, double t) {
    if (other is! AppStatusColors) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t) ?? a;
    return AppStatusColors(
      success: mix(success, other.success),
      onSuccess: mix(onSuccess, other.onSuccess),
      successContainer: mix(successContainer, other.successContainer),
      onSuccessContainer: mix(onSuccessContainer, other.onSuccessContainer),
      warning: mix(warning, other.warning),
      onWarning: mix(onWarning, other.onWarning),
      warningContainer: mix(warningContainer, other.warningContainer),
      onWarningContainer: mix(onWarningContainer, other.onWarningContainer),
      info: mix(info, other.info),
      onInfo: mix(onInfo, other.onInfo),
      infoContainer: mix(infoContainer, other.infoContainer),
      onInfoContainer: mix(onInfoContainer, other.onInfoContainer),
      dangerContainer: mix(dangerContainer, other.dangerContainer),
      onDangerContainer: mix(onDangerContainer, other.onDangerContainer),
    );
  }
}
