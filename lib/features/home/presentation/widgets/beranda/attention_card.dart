import 'package:fluttea/core/constants/ui/icon_sizes.dart';
import 'package:fluttea/core/constants/ui/radii.dart';
import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:fluttea/core/widgets/buttons/app_button.dart';
import 'package:fluttea/core/widgets/chips/app_chip.dart';
import 'package:fluttea/core/widgets/layout/app_card.dart';
import 'package:fluttea/features/home/domain/models/attention_item.dart';
import 'package:material_ui/material_ui.dart';

/// Item "Perhatian Khusus Pimpinan": judul & deskripsi masing-masing maks 2 baris (tidak terpotong di tengah).
class AttentionCard extends StatelessWidget {
  const new({super.key, required this.item, required this.onAction});

  final AttentionItem item;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final status = context.statusColors;
    final (tone, footnoteColor) = switch (item.status) {
      AttentionStatus.inProgress => (AppChipTone.yellow, status.onWarningContainer),
      AttentionStatus.onHold => (AppChipTone.red, status.onDangerContainer),
    };

    return AppCard(
      padding: const EdgeInsets.all(Spacing.sm + Spacing.xs + 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            spacing: Spacing.sm,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: context.colors.surfaceContainer,
                  borderRadius: BorderRadius.circular(Radii.sm),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: Spacing.sm, vertical: Spacing.xs),
                  child: Text(
                    item.ikuCode,
                    style: context.text.labelSmall?.copyWith(
                      color: context.colors.onSurface,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  item.unitName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.labelMedium,
                ),
              ),
              AppChip(text: item.statusLabel, tone: tone, size: AppChipSize.small),
            ],
          ),
          const SizedBox(height: Spacing.sm),
          Text(
            item.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: context.text.bodyLarge,
          ),
          const SizedBox(height: Spacing.xs),
          Text(
            item.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: context.text.bodySmall,
          ),
          const SizedBox(height: Spacing.sm + Spacing.xs),
          const Divider(height: 1),
          const SizedBox(height: Spacing.sm),
          Row(
            spacing: Spacing.sm,
            children: [
              Expanded(
                child: Text(
                  item.footnote,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.labelMedium?.copyWith(color: footnoteColor),
                ),
              ),
              switch (item.action) {
                AttentionAction.viewDetail => AppButton(
                  label: l10n.berandaIkuDetail,
                  variant: AppButtonVariant.text,
                  size: AppButtonSize.small,
                  trailingIcon: const Icon(Icons.arrow_forward_rounded, size: IconSizes.sm),
                  onPressed: onAction,
                ),
                AttentionAction.review => AppButton(
                  label: l10n.berandaReviewData,
                  size: AppButtonSize.small,
                  onPressed: onAction,
                ),
              },
            ],
          ),
        ],
      ),
    );
  }
}
