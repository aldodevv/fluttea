import 'package:fluttea/core/constants/app/date_patterns.dart';
import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// Ringkasan status 1 baris pengganti strip chip yang terpotong (DESIGN.md §3.C.1).
class BerandaStatusLine extends StatelessWidget {
  const new({
    super.key,
    required this.consolidatedAt,
    required this.systemLabel,
    required this.isOnline,
  });

  final DateTime consolidatedAt;
  final String systemLabel;
  final bool isOnline;

  static const double _dotSize = 6;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final stamp = DateFormat(DatePatterns.consolidationStamp, locale).format(consolidatedAt);
    final statusColor = isOnline
        ? context.statusColors.onSuccessContainer
        : context.statusColors.onDangerContainer;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Spacing.xs),
      child: Row(
        spacing: Spacing.sm,
        children: [
          Expanded(
            child: Text(
              context.l10n.berandaConsolidatedAt(stamp),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.text.bodySmall,
            ),
          ),
          Row(
            spacing: Spacing.xs + 2,
            children: [
              Container(
                width: _dotSize,
                height: _dotSize,
                decoration: BoxDecoration(color: statusColor, shape: BoxShape.circle),
              ),
              Text(systemLabel, style: context.text.labelMedium?.copyWith(color: statusColor)),
            ],
          ),
        ],
      ),
    );
  }
}
