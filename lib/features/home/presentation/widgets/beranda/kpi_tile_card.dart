import 'package:fluttea/core/constants/ui/icon_sizes.dart';
import 'package:fluttea/core/constants/ui/radii.dart';
import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:fluttea/core/extensions/num_x.dart';
import 'package:fluttea/core/widgets/layout/app_card.dart';
import 'package:fluttea/features/home/domain/models/kpi_highlight.dart';
import 'package:material_ui/material_ui.dart';

/// Tile KPI datar (tanpa pill bersarang): label + ikon, angka besar, caption.
class KpiTileCard extends StatelessWidget {
  const new({super.key, required this.kpi});

  final KpiHighlight kpi;

  static const double _iconBox = 26;

  @override
  Widget build(BuildContext context) {
    final isAccent = kpi.tone != KpiTone.neutral;
    final valueText = kpi.isPercent
        ? '${kpi.value.toDecimalId(decimalDigits: 1)}%'
        : kpi.value.toDecimalId(decimalDigits: 0);
    final captionStyle = kpi.tone == KpiTone.success
        ? context.text.labelMedium?.copyWith(color: context.statusColors.onSuccessContainer)
        : context.text.bodySmall;

    return AppCard(
      padding: const EdgeInsets.all(Spacing.sm + Spacing.xs + 2),
      semanticLabel: kpi.label,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            spacing: Spacing.xs,
            children: [
              Expanded(
                child: Text(
                  kpi.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.labelMedium,
                ),
              ),
              Container(
                width: _iconBox,
                height: _iconBox,
                decoration: BoxDecoration(
                  color: isAccent
                      ? context.surfaceColors.accentSoft
                      : context.colors.surfaceContainer,
                  borderRadius: BorderRadius.circular(Radii.sm),
                ),
                child: Icon(
                  _iconFor(kpi.kind),
                  size: IconSizes.sm,
                  color: isAccent ? context.colors.primary : context.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: Spacing.sm),
          Text.rich(
            TextSpan(
              text: valueText,
              children: [
                if (kpi.total != null)
                  TextSpan(
                    text: '/${kpi.total!.toDecimalId(decimalDigits: 0)}',
                    style: context.text.bodyLarge?.copyWith(color: context.colors.outline),
                  ),
              ],
            ),
            style: context.text.headlineSmall?.copyWith(
              color: kpi.tone == KpiTone.accent ? context.colors.primary : null,
            ),
          ),
          const SizedBox(height: Spacing.xs),
          Text(kpi.caption, maxLines: 1, overflow: TextOverflow.ellipsis, style: captionStyle),
        ],
      ),
    );
  }

  static IconData _iconFor(KpiKind kind) => switch (kind) {
    KpiKind.ikuAchieved => Icons.check_rounded,
    KpiKind.verifiedEntries => Icons.description_outlined,
    KpiKind.directives => Icons.event_note_outlined,
    KpiKind.budgetAbsorption => Icons.bar_chart_rounded,
  };
}
