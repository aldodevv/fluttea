import 'package:fluttea/core/constants/ui/radii.dart';
import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:material_ui/material_ui.dart';

@immutable
final class AppChartCardStyle {
  const new({
    this.backgroundColor,
    this.borderColor,
    this.borderRadius,
    this.padding,
    this.titleStyle,
    this.trailingStyle,
    this.kpiStyle,
    this.subtitleStyle,
  });

  final Color? backgroundColor;
  final Color? borderColor;
  final double? borderRadius;
  final EdgeInsetsGeometry? padding;
  final TextStyle? titleStyle;
  final TextStyle? trailingStyle;
  final TextStyle? kpiStyle;
  final TextStyle? subtitleStyle;
}

class AppChartCard extends StatelessWidget {
  const new({
    super.key,
    required this.title,
    required this.child,
    this.trailingText,
    this.kpiValue,
    this.kpiBadge,
    this.subtitle,
    this.style,
  });

  final String title;
  final String? trailingText;
  final String? kpiValue;
  final Widget? kpiBadge;
  final String? subtitle;
  final Widget child;
  final AppChartCardStyle? style;

  @override
  Widget build(BuildContext context) {
    final chartColors = context.chartColors;
    final radius = style?.borderRadius ?? Radii.lg;

    return Container(
      padding: style?.padding ?? const EdgeInsets.all(Spacing.md),
      decoration: BoxDecoration(
        color: style?.backgroundColor ?? chartColors.cardSurface,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: style?.borderColor ?? chartColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style:
                      style?.titleStyle ??
                      context.text.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              if (trailingText != null) ...[
                const SizedBox(width: Spacing.sm),
                Text(
                  trailingText!,
                  style:
                      style?.trailingStyle ??
                      context.text.bodySmall?.copyWith(color: context.colors.onSurfaceVariant),
                ),
              ],
            ],
          ),
          if (kpiValue != null || kpiBadge != null) ...[
            const SizedBox(height: Spacing.sm),
            Row(
              children: [
                if (kpiValue != null)
                  Expanded(
                    child: Text(
                      kpiValue!,
                      style:
                          style?.kpiStyle ??
                          context.text.displaySmall?.copyWith(
                            color: chartColors.kpiAccent,
                            fontWeight: FontWeight.w800,
                            height: 1.1,
                          ),
                    ),
                  ),
                ?kpiBadge,
              ],
            ),
          ],
          if (subtitle != null) ...[
            const SizedBox(height: Spacing.sm),
            Text(
              subtitle!,
              style:
                  style?.subtitleStyle ??
                  context.text.bodySmall?.copyWith(color: context.colors.onSurfaceVariant),
            ),
          ],
          const SizedBox(height: Spacing.md),
          child,
        ],
      ),
    );
  }
}
