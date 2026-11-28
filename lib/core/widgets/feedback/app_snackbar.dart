import 'package:fluttea/core/constants/ui/durations.dart';
import 'package:fluttea/core/constants/ui/icon_sizes.dart';
import 'package:fluttea/core/constants/ui/radii.dart';
import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:fluttea/core/widgets/feedback/app_snackbar_style.dart';
import 'package:material_ui/material_ui.dart';

export 'package:fluttea/core/widgets/feedback/app_snackbar_style.dart';

abstract final class AppSnackbar {
  static void show(
    BuildContext context,
    String message, {
    String? title,
    AppSnackbarVariant variant = AppSnackbarVariant.info,
    AppSnackbarStyle? style,
    Duration duration = AppDurations.snackbar,
    SnackBarAction? action,
    bool showCloseIcon = false,
  }) {
    final (defaultBg, defaultFg, defaultIcon) = switch (variant) {
      AppSnackbarVariant.success => (
        context.statusColors.success,
        context.statusColors.onSuccess,
        Icons.check_circle_outline,
      ),
      AppSnackbarVariant.error => (
        context.colors.error,
        context.colors.onError,
        Icons.error_outline,
      ),
      AppSnackbarVariant.warning => (
        context.statusColors.warning,
        context.statusColors.onWarning,
        Icons.warning_amber_outlined,
      ),
      AppSnackbarVariant.info => (
        context.colors.inverseSurface,
        context.colors.onInverseSurface,
        Icons.info_outline,
      ),
      AppSnackbarVariant.neutral => (
        context.colors.surfaceContainerHigh,
        context.colors.onSurface,
        Icons.notifications_none_rounded,
      ),
    };

    final bgColor = style?.backgroundColor ?? defaultBg;
    final fgColor = style?.foregroundColor ?? defaultFg;
    final iconColor = style?.iconColor ?? fgColor;
    final icon = style?.icon ?? defaultIcon;
    final radius = style?.borderRadius ?? Radii.md;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Semantics(
            liveRegion: true,
            child: Row(
              crossAxisAlignment: title != null
                  ? CrossAxisAlignment.start
                  : CrossAxisAlignment.center,
              children: [
                Icon(icon, color: iconColor, size: style?.iconSize ?? IconSizes.sm + 4),
                const SizedBox(width: Spacing.sm + Spacing.xs),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (title != null) ...[
                        Text(
                          title,
                          style: (style?.titleStyle ?? context.text.labelLarge)?.copyWith(
                            color: style?.titleStyle?.color ?? fgColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: Spacing.xs / 2),
                      ],
                      Text(
                        message,
                        style: (style?.messageStyle ?? context.text.bodyMedium)?.copyWith(
                          color: style?.messageStyle?.color ?? fgColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          backgroundColor: bgColor,
          duration: duration,
          elevation: style?.elevation,
          padding: style?.padding,
          margin: style?.margin,
          behavior: style?.behavior ?? SnackBarBehavior.floating,
          showCloseIcon: showCloseIcon,
          closeIconColor: fgColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius),
            side: style?.borderSide ?? BorderSide.none,
          ),
          action: action,
        ),
      );
  }
}
