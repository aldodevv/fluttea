import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:fluttea/core/constants/ui/radii.dart';
import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:material_ui/material_ui.dart';

@immutable
final class AppBarChartItem {
  const new({
    required this.label,
    this.value,
    this.isHighlighted = false,
    this.color,
    this.tooltipLabel,
  });

  final String label;
  final double? value;
  final bool isHighlighted;
  final Color? color;
  final String? tooltipLabel;
}

@immutable
final class AppBarChartStyle {
  const new({
    this.barColor,
    this.highlightColor,
    this.emptyFillColor,
    this.emptyStrokeColor,
    this.barWidth,
    this.height,
    this.borderRadius,
    this.labelStyle,
    this.tooltipBackgroundColor,
    this.tooltipTextStyle,
  });

  final Color? barColor;
  final Color? highlightColor;
  final Color? emptyFillColor;
  final Color? emptyStrokeColor;
  final double? barWidth;
  final double? height;
  final double? borderRadius;
  final TextStyle? labelStyle;
  final Color? tooltipBackgroundColor;
  final TextStyle? tooltipTextStyle;
}

class AppBarChart extends StatelessWidget {
  const new({super.key, required this.items, this.maxY, this.style, this.showTooltips = true});

  final List<AppBarChartItem> items;
  final double? maxY;
  final AppBarChartStyle? style;
  final bool showTooltips;

  static const double _bottomTitleHeight = 24;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();

    final chartColors = context.chartColors;
    final defaultColor = style?.barColor ?? chartColors.barDefault;
    final highlightColor = style?.highlightColor ?? chartColors.barHighlight;
    final emptyFill = style?.emptyFillColor ?? chartColors.barEmptyFill;
    final emptyStroke = style?.emptyStrokeColor ?? chartColors.barEmptyStroke;
    final height = style?.height ?? 148.0;
    final radius = style?.borderRadius ?? Radii.full;
    final labelStyle =
        style?.labelStyle ??
        context.text.labelSmall?.copyWith(color: context.colors.onSurfaceVariant);

    final computedMaxY = maxY ?? _computeMaxY();

    return LayoutBuilder(
      builder: (context, constraints) {
        final slotWidth = constraints.maxWidth / items.length;
        final barWidth = style?.barWidth ?? (slotWidth * 0.56).clamp(10.0, 22.0);

        return SizedBox(
          height: height,
          child: Stack(
            children: [
              BarChart(
                BarChartData(
                  maxY: computedMaxY,
                  minY: 0,
                  alignment: BarChartAlignment.spaceAround,
                  gridData: const FlGridData(show: false),
                  borderData: FlBorderData(show: false),
                  titlesData: FlTitlesData(
                    topTitles: const AxisTitles(),
                    leftTitles: const AxisTitles(),
                    rightTitles: const AxisTitles(),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: _bottomTitleHeight,
                        getTitlesWidget: (value, meta) {
                          final index = value.toInt();
                          if (index < 0 || index >= items.length) {
                            return const SizedBox.shrink();
                          }
                          return Padding(
                            padding: const EdgeInsets.only(top: Spacing.xs),
                            child: Text(
                              items[index].label,
                              style: labelStyle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  barTouchData: BarTouchData(
                    enabled: showTooltips,
                    touchTooltipData: BarTouchTooltipData(
                      getTooltipColor: (_) =>
                          style?.tooltipBackgroundColor ?? context.colors.inverseSurface,
                      tooltipBorderRadius: BorderRadius.circular(Radii.sm),
                      getTooltipItem: (group, groupIndex, rod, rodIndex) {
                        final item = items[group.x];
                        if (item.value == null) return null;
                        final text =
                            item.tooltipLabel ?? '${item.label}: ${item.value!.toStringAsFixed(2)}';
                        return BarTooltipItem(
                          text,
                          style?.tooltipTextStyle ??
                              context.text.labelSmall!.copyWith(
                                color: context.colors.onInverseSurface,
                                fontWeight: FontWeight.w600,
                              ),
                        );
                      },
                    ),
                  ),
                  barGroups: List.generate(items.length, (index) {
                    final item = items[index];
                    final rodColor =
                        item.color ?? (item.isHighlighted ? highlightColor : defaultColor);
                    return BarChartGroupData(
                      x: index,
                      barRods: [
                        BarChartRodData(
                          toY: item.value ?? 0,
                          width: barWidth,
                          color: item.value == null ? rodColor.withValues(alpha: 0) : rodColor,
                          borderRadius: BorderRadius.circular(radius),
                        ),
                      ],
                    );
                  }),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: _bottomTitleHeight + Spacing.xs,
                child: IgnorePointer(
                  child: Row(
                    children: List.generate(items.length, (index) {
                      final item = items[index];
                      if (item.value != null) {
                        return const Expanded(child: SizedBox.shrink());
                      }
                      final diameter = barWidth.clamp(14.0, 22.0);
                      return Expanded(
                        child: Center(
                          child: SizedBox(
                            width: diameter,
                            height: diameter,
                            child: CustomPaint(
                              painter: _HatchedCirclePainter(
                                fillColor: emptyFill,
                                strokeColor: emptyStroke,
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  double _computeMaxY() {
    var maxVal = 0.0;
    for (final item in items) {
      if (item.value != null && item.value! > maxVal) {
        maxVal = item.value!;
      }
    }
    return maxVal <= 0 ? 100 : maxVal * 1.15;
  }
}

final class _HatchedCirclePainter extends CustomPainter {
  const new({required this.fillColor, required this.strokeColor});

  final Color fillColor;
  final Color strokeColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2;

    canvas
      ..drawCircle(center, radius, Paint()..color = fillColor)
      ..save()
      ..clipPath(Path()..addOval(Rect.fromCircle(center: center, radius: radius)));

    final hatchPaint = Paint()
      ..color = strokeColor.withValues(alpha: 0.65)
      ..strokeWidth = 1.2;

    const step = 4.5;
    for (var offset = -size.height; offset <= size.width + size.height; offset += step) {
      canvas.drawLine(Offset(offset, size.height), Offset(offset + size.height, 0), hatchPaint);
    }

    canvas
      ..restore()
      ..drawCircle(
        center,
        radius - 0.6,
        Paint()
          ..color = strokeColor.withValues(alpha: 0.55)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.1,
      );
  }

  @override
  bool shouldRepaint(covariant _HatchedCirclePainter oldDelegate) {
    return fillColor != oldDelegate.fillColor || strokeColor != oldDelegate.strokeColor;
  }
}
