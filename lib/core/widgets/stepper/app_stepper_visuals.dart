import 'package:fluttea/core/extensions/context_x.dart';
import 'package:fluttea/core/widgets/stepper/app_stepper_item.dart';
import 'package:material_ui/material_ui.dart';

final class StepVisuals {
  const new({
    required this.backgroundColor,
    required this.borderColor,
    required this.iconColor,
    required this.connectorColor,
    required this.titleColor,
  });

  factory resolve(
    BuildContext context,
    AppStepStatus status, {
    AppStepStyle? globalStyle,
    AppStepStyle? itemStyle,
  }) {
    final (bg, border, fg, connector, titleColor) = switch (status) {
      AppStepStatus.success => (
        context.statusColors.success,
        context.statusColors.success,
        context.statusColors.onSuccess,
        context.statusColors.success,
        context.colors.onSurface,
      ),
      AppStepStatus.failed => (
        context.colors.error,
        context.colors.error,
        context.colors.onError,
        context.colors.error,
        context.colors.error,
      ),
      AppStepStatus.warning => (
        context.statusColors.warning,
        context.statusColors.warning,
        context.statusColors.onWarning,
        context.statusColors.warning,
        context.colors.onSurface,
      ),
      AppStepStatus.active => (
        context.colors.primary,
        context.colors.primary,
        context.colors.onPrimary,
        context.colors.outlineVariant,
        context.colors.primary,
      ),
      AppStepStatus.skipped => (
        context.colors.surfaceContainerHigh,
        context.colors.outline,
        context.colors.onSurfaceVariant,
        context.colors.outlineVariant,
        context.colors.onSurfaceVariant,
      ),
      AppStepStatus.pending => (
        context.colors.surfaceContainer,
        context.colors.outlineVariant,
        context.colors.onSurfaceVariant,
        context.colors.outlineVariant,
        context.colors.onSurfaceVariant,
      ),
    };

    return StepVisuals(
      backgroundColor:
          itemStyle?.indicatorBackgroundColor ??
          itemStyle?.indicatorColor ??
          globalStyle?.indicatorBackgroundColor ??
          globalStyle?.indicatorColor ??
          bg,
      borderColor:
          itemStyle?.indicatorBorderColor ??
          itemStyle?.indicatorColor ??
          globalStyle?.indicatorBorderColor ??
          globalStyle?.indicatorColor ??
          border,
      iconColor: itemStyle?.iconColor ?? globalStyle?.iconColor ?? fg,
      connectorColor: itemStyle?.connectorColor ?? globalStyle?.connectorColor ?? connector,
      titleColor: titleColor,
    );
  }

  final Color backgroundColor;
  final Color borderColor;
  final Color iconColor;
  final Color connectorColor;
  final Color titleColor;

  static IconData? defaultIcon(AppStepStatus status) {
    return switch (status) {
      AppStepStatus.success => Icons.check_rounded,
      AppStepStatus.failed => Icons.close_rounded,
      AppStepStatus.warning => Icons.priority_high_rounded,
      AppStepStatus.skipped => Icons.remove_rounded,
      AppStepStatus.active || AppStepStatus.pending => null,
    };
  }
}

class StepIndicator extends StatelessWidget {
  const new({
    super.key,
    required this.index,
    required this.item,
    required this.status,
    required this.visuals,
    required this.size,
  });

  final int index;
  final AppStepItem item;
  final AppStepStatus status;
  final StepVisuals visuals;
  final double size;

  @override
  Widget build(BuildContext context) {
    if (item.customIndicator != null) {
      return Semantics(
        label: '${item.title} (${status.name})',
        child: SizedBox(
          width: size,
          height: size,
          child: Center(child: item.customIndicator),
        ),
      );
    }

    final iconData = item.icon ?? StepVisuals.defaultIcon(status);
    final child = iconData != null
        ? Icon(iconData, size: size * 0.52, color: visuals.iconColor)
        : Text(
            '${index + 1}',
            style: context.text.labelMedium?.copyWith(
              color: visuals.iconColor,
              fontWeight: FontWeight.w700,
            ),
          );

    return Semantics(
      label: '${item.title} (${status.name})',
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: visuals.backgroundColor,
          shape: BoxShape.circle,
          border: Border.all(color: visuals.borderColor, width: 1.5),
        ),
        alignment: Alignment.center,
        child: child,
      ),
    );
  }
}
