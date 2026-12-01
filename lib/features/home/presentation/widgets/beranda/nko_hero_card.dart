import 'package:fluttea/core/constants/ui/icon_sizes.dart';
import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:fluttea/core/extensions/num_x.dart';
import 'package:fluttea/core/widgets/buttons/app_button.dart';
import 'package:fluttea/core/widgets/chips/app_chip.dart';
import 'package:fluttea/core/widgets/layout/app_card.dart';
import 'package:fluttea/core/widgets/progress/app_hatched_progress.dart';
import 'package:fluttea/features/home/domain/models/monthly_nko.dart';
import 'package:fluttea/features/home/domain/models/nko_summary.dart';
import 'package:fluttea/features/home/presentation/widgets/beranda/nko_month_bars.dart';
import 'package:material_ui/material_ui.dart';

/// Kartu hero Nilai Kinerja Organisasi: angka utama, progress trajektori, tren bulanan.
class NkoHeroCard extends StatefulWidget {
  const new({super.key, required this.nko, this.onOpenDetail});

  final NkoSummary nko;
  final VoidCallback? onOpenDetail;

  @override
  State<NkoHeroCard> createState() => _NkoHeroCardState();
}

class _NkoHeroCardState extends State<NkoHeroCard> {
  late int _selectedIndex = _defaultIndex(widget.nko.months);

  static int _defaultIndex(List<MonthlyNko> months) {
    final current = months.indexWhere((m) => m.emphasis == NkoBarEmphasis.current);
    return current >= 0 ? current : 0;
  }

  @override
  void didUpdateWidget(covariant NkoHeroCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_selectedIndex >= widget.nko.months.length) {
      _selectedIndex = _defaultIndex(widget.nko.months);
    }
  }

  @override
  Widget build(BuildContext context) {
    final nko = widget.nko;
    final l10n = context.l10n;
    final selected = nko.months[_selectedIndex];
    final delta = '+${nko.deltaVsPreviousYear.toDecimalId()}';

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: Spacing.sm,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: Spacing.xs / 2,
                  children: [
                    Text(
                      l10n.berandaNkoEyebrow('${nko.fiscalYear}').toUpperCase(),
                      style: context.text.labelSmall?.copyWith(color: context.colors.primary),
                    ),
                    Text(l10n.berandaNkoTitle, style: context.text.titleSmall),
                  ],
                ),
              ),
              AppButton(
                label: l10n.berandaDetail,
                variant: AppButtonVariant.tonal,
                size: AppButtonSize.small,
                onPressed: widget.onOpenDetail,
              ),
            ],
          ),
          const SizedBox(height: Spacing.sm + Spacing.xs),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: Spacing.sm + 2,
            runSpacing: Spacing.xs,
            children: [
              Text(nko.value.toDecimalId(), style: context.text.displaySmall),
              AppChip(
                text: l10n.berandaDeltaVsYear(delta, '${nko.previousYear}'),
                tone: AppChipTone.green,
                size: AppChipSize.small,
                leadingIcon: const Icon(Icons.arrow_upward_rounded, size: IconSizes.xs),
              ),
            ],
          ),
          const SizedBox(height: Spacing.sm),
          Text.rich(
            TextSpan(
              text: '${nko.currentPeriodLabel}: ',
              children: [
                TextSpan(
                  text: nko.currentPeriodValue.toDecimalId(),
                  style: TextStyle(color: context.colors.onSurface, fontWeight: FontWeight.w700),
                ),
                TextSpan(text: ' · ${nko.currentPeriodNote}'),
              ],
            ),
            style: context.text.bodySmall,
          ),
          const SizedBox(height: Spacing.md - 2),
          _TrajectoryRow(nko: nko),
          const SizedBox(height: Spacing.xs + 2),
          AppHatchedProgress(value: nko.progress, semanticLabel: l10n.berandaNkoTitle),
          const SizedBox(height: Spacing.md),
          const Divider(height: 1),
          const SizedBox(height: Spacing.md - 2),
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.berandaMonthlyTrend,
                  style: context.text.labelMedium?.copyWith(color: context.colors.onSurface),
                ),
              ),
              Text.rich(
                TextSpan(
                  text: '${selected.label}: ',
                  children: [
                    TextSpan(
                      text: selected.value?.toDecimalId() ?? '-',
                      style: TextStyle(
                        color: context.colors.onSurface,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                style: context.text.bodySmall,
              ),
            ],
          ),
          const SizedBox(height: Spacing.sm + 2),
          NkoMonthBars(
            months: nko.months,
            selectedIndex: _selectedIndex,
            onSelected: (index) => setState(() => _selectedIndex = index),
          ),
          const SizedBox(height: Spacing.sm + 2),
          Text(
            selected.note,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.text.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _TrajectoryRow extends StatelessWidget {
  const new({required this.nko});

  final NkoSummary nko;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Row(
      spacing: Spacing.sm,
      children: [
        Expanded(
          child: Text(
            l10n.berandaTrajectoryLimit(nko.trajectoryLimit.toDecimalId(decimalDigits: 1)),
            style: context.text.bodySmall,
          ),
        ),
        Text(
          l10n.berandaRealization(nko.realizationPercent.toDecimalId(decimalDigits: 1)),
          style: context.text.labelSmall?.copyWith(color: context.colors.primary),
        ),
      ],
    );
  }
}
