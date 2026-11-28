import 'package:fluttea/core/constants/ui/icon_sizes.dart';
import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:fluttea/core/widgets/stepper/app_stepper_item.dart';
import 'package:fluttea/core/widgets/stepper/app_stepper_visuals.dart';
import 'package:material_ui/material_ui.dart';

export 'package:fluttea/core/widgets/stepper/app_stepper_item.dart';

class AppStepper extends StatelessWidget {
  const new({
    super.key,
    required this.steps,
    this.currentStep = 0,
    this.direction = Axis.vertical,
    this.style,
    this.onStepTapped,
  });

  final List<AppStepItem> steps;
  final int currentStep;
  final Axis direction;
  final AppStepStyle? style;
  final ValueChanged<int>? onStepTapped;

  @override
  Widget build(BuildContext context) {
    if (steps.isEmpty) return const SizedBox.shrink();
    return direction == Axis.horizontal ? _buildHorizontal(context) : _buildVertical(context);
  }

  AppStepStatus _resolveStatus(int index, AppStepItem item) {
    if (item.status != null) return item.status!;
    if (index < currentStep) return AppStepStatus.success;
    if (index == currentStep) return AppStepStatus.active;
    return AppStepStatus.pending;
  }

  Widget _buildVertical(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(steps.length, (index) {
        final item = steps[index];
        final status = _resolveStatus(index, item);
        final isLast = index == steps.length - 1;
        final visuals = StepVisuals.resolve(
          context,
          status,
          globalStyle: style,
          itemStyle: item.style,
        );
        final indicatorSize = item.style?.indicatorSize ?? style?.indicatorSize ?? IconSizes.lg;
        final connectorThickness =
            item.style?.connectorThickness ?? style?.connectorThickness ?? 2.0;

        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: indicatorSize,
                child: Column(
                  children: [
                    StepIndicator(
                      index: index,
                      item: item,
                      status: status,
                      visuals: visuals,
                      size: indicatorSize,
                    ),
                    if (!isLast)
                      Expanded(
                        child: Container(
                          width: connectorThickness,
                          margin: const EdgeInsets.symmetric(vertical: Spacing.xs),
                          color: visuals.connectorColor,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: Spacing.md),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(bottom: isLast ? 0 : Spacing.md),
                  child: InkWell(
                    onTap: item.onTap ?? (onStepTapped != null ? () => onStepTapped!(index) : null),
                    borderRadius: BorderRadius.circular(Spacing.sm),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: Spacing.xs / 2),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  item.title,
                                  style:
                                      (item.style?.titleStyle ??
                                              style?.titleStyle ??
                                              context.text.titleSmall)
                                          ?.copyWith(
                                            color:
                                                item.style?.titleStyle?.color ??
                                                style?.titleStyle?.color ??
                                                visuals.titleColor,
                                            fontWeight: status == AppStepStatus.active
                                                ? FontWeight.w700
                                                : FontWeight.w600,
                                          ),
                                ),
                              ),
                              ?item.trailing,
                            ],
                          ),
                          if (item.subtitle != null) ...[
                            const SizedBox(height: Spacing.xs / 2),
                            Text(
                              item.subtitle!,
                              style:
                                  item.style?.subtitleStyle ??
                                  style?.subtitleStyle ??
                                  context.text.bodySmall?.copyWith(
                                    color: context.colors.onSurfaceVariant,
                                  ),
                            ),
                          ],
                          if (item.content != null) ...[
                            const SizedBox(height: Spacing.sm),
                            item.content!,
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildHorizontal(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(steps.length, (index) {
        final item = steps[index];
        final status = _resolveStatus(index, item);
        final isFirst = index == 0;
        final isLast = index == steps.length - 1;
        final visuals = StepVisuals.resolve(
          context,
          status,
          globalStyle: style,
          itemStyle: item.style,
        );
        final indicatorSize = item.style?.indicatorSize ?? style?.indicatorSize ?? IconSizes.lg;
        final connectorThickness =
            item.style?.connectorThickness ?? style?.connectorThickness ?? 2.0;

        final prevConnectorColor = isFirst
            ? context.colors.surface.withValues(alpha: 0)
            : StepVisuals.resolve(
                context,
                _resolveStatus(index - 1, steps[index - 1]),
                globalStyle: style,
                itemStyle: steps[index - 1].style,
              ).connectorColor;

        return Expanded(
          child: InkWell(
            onTap: item.onTap ?? (onStepTapped != null ? () => onStepTapped!(index) : null),
            borderRadius: BorderRadius.circular(Spacing.sm),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Container(height: connectorThickness, color: prevConnectorColor),
                    ),
                    StepIndicator(
                      index: index,
                      item: item,
                      status: status,
                      visuals: visuals,
                      size: indicatorSize,
                    ),
                    Expanded(
                      child: Container(
                        height: connectorThickness,
                        color: isLast
                            ? context.colors.surface.withValues(alpha: 0)
                            : visuals.connectorColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: Spacing.xs),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: Spacing.xs),
                  child: Text(
                    item.title,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: (item.style?.titleStyle ?? style?.titleStyle ?? context.text.labelMedium)
                        ?.copyWith(
                          color:
                              item.style?.titleStyle?.color ??
                              style?.titleStyle?.color ??
                              visuals.titleColor,
                          fontWeight: status == AppStepStatus.active
                              ? FontWeight.w700
                              : FontWeight.w500,
                        ),
                  ),
                ),
                if (item.subtitle != null)
                  Padding(
                    padding: const EdgeInsets.only(top: Spacing.xs / 2),
                    child: Text(
                      item.subtitle!,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style:
                          item.style?.subtitleStyle ??
                          style?.subtitleStyle ??
                          context.text.labelSmall?.copyWith(color: context.colors.onSurfaceVariant),
                    ),
                  ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
