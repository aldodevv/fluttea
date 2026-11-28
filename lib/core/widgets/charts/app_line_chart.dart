import 'package:fl_chart/fl_chart.dart';
import 'package:fluttea/core/constants/ui/radii.dart';
import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:material_ui/material_ui.dart';

@immutable
final class AppLineChartSeries {
  const new({
    required this.label,
    required this.values,
    this.color,
    this.isDashed = false,
    this.showDots = true,
    this.isCurved = false,
    this.strokeWidth,
  });

  final String label;
  final List<double> values;
  final Color? color;
  final bool isDashed;
  final bool showDots;
  final bool isCurved;
  final double? strokeWidth;
}

@immutable
final class AppLineChartStyle {
  const new({
    this.gridLineColor,
    this.height,
    this.dotRadius,
    this.strokeWidth,
    this.dashArray,
    this.legendStyle,
    this.tooltipBackgroundColor,
    this.tooltipTextStyle,
  });

  final Color? gridLineColor;
  final double? height;
  final double? dotRadius;
  final double? strokeWidth;
  final List<int>? dashArray;
  final TextStyle? legendStyle;
  final Color? tooltipBackgroundColor;
  final TextStyle? tooltipTextStyle;
}

class AppLineChart extends StatelessWidget {
  const new({
    super.key,
    required this.series,
    this.xLabels,
    this.minY,
    this.maxY,
    this.showLegend = true,
    this.showTooltips = true,
    this.style,
  });

  final List<AppLineChartSeries> series;
  final List<String>? xLabels;
  final double? minY;
  final double? maxY;
  final bool showLegend;
  final bool showTooltips;
  final AppLineChartStyle? style;

  @override
  Widget build(BuildContext context) {
    if (series.isEmpty) return const SizedBox.shrink();

    final chartColors = context.chartColors;
    final gridColor = style?.gridLineColor ?? chartColors.gridLine;
    final height = style?.height ?? 164.0;
    final dotRadius = style?.dotRadius ?? 3.2;
    final defaultStrokeWidth = style?.strokeWidth ?? 2.4;
    final dashArray = style?.dashArray ?? const [6, 5];

    final (computedMinY, computedMaxY) = _computeBounds();
    final interval = ((computedMaxY - computedMinY) / 2).clamp(1.0, double.infinity);

    final resolvedSeries = List.generate(series.length, (index) {
      final item = series[index];
      final fallbackColor = index == 0
          ? chartColors.seriesPrimary
          : index == 1
          ? chartColors.seriesSecondary
          : context.colors.primary;
      return (item, item.color ?? fallbackColor);
    });

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: height,
          child: LineChart(
            LineChartData(
              minY: computedMinY,
              maxY: computedMaxY,
              gridData: FlGridData(
                drawVerticalLine: false,
                horizontalInterval: interval,
                getDrawingHorizontalLine: (_) => FlLine(color: gridColor, strokeWidth: 1),
              ),
              borderData: FlBorderData(show: false),
              titlesData: const FlTitlesData(
                topTitles: AxisTitles(),
                bottomTitles: AxisTitles(),
                leftTitles: AxisTitles(),
                rightTitles: AxisTitles(),
              ),
              lineTouchData: LineTouchData(
                enabled: showTooltips,
                touchTooltipData: LineTouchTooltipData(
                  getTooltipColor: (_) =>
                      style?.tooltipBackgroundColor ?? context.colors.inverseSurface,
                  tooltipBorderRadius: BorderRadius.circular(Radii.sm),
                  getTooltipItems: (spots) => spots.map((spot) {
                    final s = series[spot.barIndex];
                    final xIdx = spot.x.toInt();
                    final xLabel = xLabels != null && xIdx >= 0 && xIdx < xLabels!.length
                        ? '${xLabels![xIdx]} • '
                        : '';
                    return LineTooltipItem(
                      '$xLabel${s.label}: ${spot.y.toStringAsFixed(1)}',
                      style?.tooltipTextStyle ??
                          context.text.labelSmall!.copyWith(
                            color: context.colors.onInverseSurface,
                            fontWeight: FontWeight.w600,
                          ),
                    );
                  }).toList(),
                ),
              ),
              lineBarsData: resolvedSeries.map((entry) {
                final (item, color) = entry;
                return LineChartBarData(
                  spots: List.generate(
                    item.values.length,
                    (i) => FlSpot(i.toDouble(), item.values[i]),
                  ),
                  color: color,
                  barWidth: item.strokeWidth ?? defaultStrokeWidth,
                  isCurved: item.isCurved,
                  isStrokeCapRound: true,
                  isStrokeJoinRound: true,
                  dashArray: item.isDashed ? dashArray : null,
                  dotData: FlDotData(
                    show: item.showDots,
                    getDotPainter: (_, _, _, _) =>
                        FlDotCirclePainter(radius: dotRadius, color: color, strokeWidth: 0),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        if (showLegend) ...[
          const SizedBox(height: Spacing.md),
          Wrap(
            spacing: Spacing.md,
            runSpacing: Spacing.xs,
            children: resolvedSeries.map((entry) {
              final (item, color) = entry;
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(Radii.xs),
                    ),
                  ),
                  const SizedBox(width: Spacing.xs + 2),
                  Text(
                    item.label,
                    style:
                        style?.legendStyle ??
                        context.text.bodySmall?.copyWith(color: context.colors.onSurfaceVariant),
                  ),
                ],
              );
            }).toList(),
          ),
        ],
      ],
    );
  }

  (double, double) _computeBounds() {
    var lowest = double.infinity;
    var highest = double.negativeInfinity;

    for (final s in series) {
      for (final value in s.values) {
        if (value < lowest) lowest = value;
        if (value > highest) highest = value;
      }
    }

    if (!lowest.isFinite || !highest.isFinite) {
      return (minY ?? 0, maxY ?? 100);
    }

    final span = (highest - lowest).abs();
    final padding = span == 0 ? 10.0 : span * 0.18;
    return (minY ?? (lowest - padding), maxY ?? (highest + padding));
  }
}
