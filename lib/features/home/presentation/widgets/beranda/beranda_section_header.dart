import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:fluttea/core/widgets/chips/app_chip.dart';
import 'package:material_ui/material_ui.dart';

/// Judul seksi Beranda: teks + badge jumlah opsional, kanan = keterangan atau aksi.
class BerandaSectionHeader extends StatelessWidget {
  const new({super.key, required this.title, this.count, this.trailing});

  final String title;
  final int? count;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Spacing.xs),
      child: Row(
        spacing: Spacing.sm,
        children: [
          Expanded(
            child: Row(
              spacing: Spacing.sm,
              children: [
                Flexible(
                  child: Semantics(header: true, child: Text(title, style: context.text.bodyLarge)),
                ),
                if (count != null)
                  AppChip(text: '$count', tone: AppChipTone.orange, size: AppChipSize.small),
              ],
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}
