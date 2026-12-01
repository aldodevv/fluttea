import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:fluttea/core/widgets/buttons/app_button.dart';
import 'package:fluttea/core/widgets/feedback/app_snackbar.dart';
import 'package:fluttea/core/widgets/states/async_view.dart';
import 'package:fluttea/features/home/domain/models/dashboard_summary.dart';
import 'package:fluttea/features/home/presentation/widgets/beranda/attention_card.dart';
import 'package:fluttea/features/home/presentation/widgets/beranda/beranda_section_header.dart';
import 'package:fluttea/features/home/presentation/widgets/beranda/beranda_status_line.dart';
import 'package:fluttea/features/home/presentation/widgets/beranda/kpi_tile_card.dart';
import 'package:fluttea/features/home/presentation/widgets/beranda/nko_hero_card.dart';
import 'package:fluttea/features/home/state/dashboard_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class BerandaTab extends ConsumerWidget {
  const new({super.key, this.onOpenIku});

  /// Dipanggil dari "Detail" NKO & "Lihat semua"; shell memindahkan tab ke IKU.
  final VoidCallback? onOpenIku;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(dashboardNotifierProvider);

    return AsyncView<DashboardSummary>(
      value: state,
      onRetry: () => ref.invalidate(dashboardNotifierProvider),
      onRefresh: () => ref.read(dashboardNotifierProvider.notifier).refresh(),
      data: (summary) => _BerandaContent(summary: summary, onOpenIku: onOpenIku),
    );
  }
}

class _BerandaContent extends StatelessWidget {
  const new({required this.summary, required this.onOpenIku});

  final DashboardSummary summary;
  final VoidCallback? onOpenIku;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final kpis = summary.kpis;

    // Detail Capaian IKU dibangun pada fase berikutnya.
    void openIkuDetail() => AppSnackbar.show(context, l10n.comingSoon);

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(Spacing.md, Spacing.xs, Spacing.md, Spacing.md),
      children: [
        BerandaStatusLine(
          consolidatedAt: summary.consolidatedAt,
          systemLabel: summary.systemLabel,
          isOnline: summary.isSystemOnline,
        ),
        const SizedBox(height: Spacing.sm + Spacing.xs),
        NkoHeroCard(nko: summary.nko, onOpenDetail: onOpenIku),
        const SizedBox(height: Spacing.md + Spacing.xs),
        BerandaSectionHeader(
          title: l10n.berandaKpiTitle(summary.kpiPeriod),
          trailing: Text(
            l10n.berandaActiveUnits(summary.activeUnits),
            style: context.text.bodySmall?.copyWith(color: context.colors.outline),
          ),
        ),
        const SizedBox(height: Spacing.sm),
        for (var i = 0; i < kpis.length; i += 2) ...[
          if (i > 0) const SizedBox(height: Spacing.sm + 2),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: Spacing.sm + 2,
              children: [
                Expanded(child: KpiTileCard(kpi: kpis[i])),
                Expanded(
                  child: i + 1 < kpis.length
                      ? KpiTileCard(kpi: kpis[i + 1])
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: Spacing.md + Spacing.xs),
        BerandaSectionHeader(
          title: l10n.berandaAttentionTitle,
          count: summary.attentionItems.length,
          trailing: AppButton(
            label: l10n.berandaSeeAll,
            variant: AppButtonVariant.text,
            size: AppButtonSize.small,
            onPressed: onOpenIku,
          ),
        ),
        const SizedBox(height: Spacing.xs),
        for (final item in summary.attentionItems) ...[
          AttentionCard(item: item, onAction: openIkuDetail),
          const SizedBox(height: Spacing.sm + 2),
        ],
      ],
    );
  }
}
