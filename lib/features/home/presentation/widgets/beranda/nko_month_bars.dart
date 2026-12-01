import 'dart:math' as math;

import 'package:fluttea/core/constants/ui/durations.dart';
import 'package:fluttea/core/constants/ui/radii.dart';
import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:fluttea/core/extensions/num_x.dart';
import 'package:fluttea/features/home/domain/models/monthly_nko.dart';
import 'package:material_ui/material_ui.dart';

/// Grafik batang NKO Jan–Des. Ketuk batang untuk memilih bulan.
/// Angka hanya tampil di bulan referensi, bulan berjalan, dan bulan terpilih agar tidak ramai.
class NkoMonthBars extends StatelessWidget {
  const new({
    super.key,
    required this.months,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<MonthlyNko> months;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  static const double _barAreaHeight = 64;

  // Batang terpendek tetap terlihat; bulan kosong digambar setinggi ini.
  static const double _minFactor = 0.2;

  @override
  Widget build(BuildContext context) {
    final values = months.map((m) => m.value).nonNulls;
    if (values.isEmpty) return const SizedBox.shrink();

    final maxValue = values.reduce(math.max);
    final minValue = values.reduce(math.min);
    // Skala dimulai sedikit di bawah nilai terkecil supaya selisih antar-bulan terbaca.
    final floor = minValue - (maxValue - minValue).clamp(1, double.infinity);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      spacing: Spacing.xs + 2,
      children: List.generate(months.length, (index) {
        final month = months[index];
        final value = month.value;
        final factor = value == null
            ? _minFactor
            : _minFactor + (1 - _minFactor) * ((value - floor) / (maxValue - floor));

        return Expanded(
          child: _MonthBar(
            month: month,
            heightFactor: factor.clamp(_minFactor, 1),
            isSelected: index == selectedIndex,
            onTap: () => onSelected(index),
          ),
        );
      }),
    );
  }
}

class _MonthBar extends StatelessWidget {
  const new({
    required this.month,
    required this.heightFactor,
    required this.isSelected,
    required this.onTap,
  });

  final MonthlyNko month;
  final double heightFactor;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final chart = context.chartColors;
    final value = month.value;
    final hasValue = value != null;

    final barColor = switch ((hasValue, month.emphasis)) {
      (false, _) => chart.barEmptyFill,
      (true, NkoBarEmphasis.current) => chart.barHighlight,
      (true, NkoBarEmphasis.reference) => chart.barReference,
      (true, NkoBarEmphasis.regular) => chart.barDefault,
    };
    final showValue = hasValue && (isSelected || month.emphasis != NkoBarEmphasis.regular);
    final labelColor = isSelected ? context.colors.primary : context.colors.outline;

    return Semantics(
      button: true,
      selected: isSelected,
      label: '${month.label} ${hasValue ? value.toDecimalId() : '-'}',
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          children: [
            Opacity(
              opacity: showValue ? 1 : 0,
              child: Text(
                hasValue ? '${value.round()}' : '',
                maxLines: 1,
                style: context.text.labelSmall?.copyWith(
                  color: isSelected ? context.colors.primary : context.colors.onSurfaceVariant,
                  height: 1,
                ),
              ),
            ),
            const SizedBox(height: Spacing.xs),
            SizedBox(
              height: NkoMonthBars._barAreaHeight,
              child: Align(
                alignment: Alignment.bottomCenter,
                child: AnimatedFractionallySizedBox(
                  duration: AppDurations.normal,
                  curve: Curves.easeOutCubic,
                  heightFactor: heightFactor,
                  widthFactor: 1,
                  child: AnimatedContainer(
                    duration: AppDurations.fast,
                    decoration: BoxDecoration(
                      color: barColor,
                      borderRadius: BorderRadius.circular(Radii.sm - 2),
                      border: isSelected && hasValue
                          ? Border.all(color: context.colors.primary, width: 2)
                          : null,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: Spacing.xs + 2),
            Text(
              month.label.characters.first,
              style: context.text.labelMedium?.copyWith(color: labelColor),
            ),
          ],
        ),
      ),
    );
  }
}
