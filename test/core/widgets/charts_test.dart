import 'package:fl_chart/fl_chart.dart';
import 'package:fluttea/core/theme/app_theme.dart';
import 'package:fluttea/core/widgets/charts/app_bar_chart.dart';
import 'package:fluttea/core/widgets/charts/app_chart_card.dart';
import 'package:fluttea/core/widgets/charts/app_line_chart.dart';
import 'package:fluttea/core/widgets/chips/app_chip.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('Global Chart Widgets', () {
    Widget createSubject({required Widget child, ThemeData? theme}) {
      return MaterialApp(
        theme: theme ?? AppTheme.dark(),
        home: Scaffold(body: SingleChildScrollView(child: child)),
      );
    }

    testWidgets('renders AppChartCard with AppBarChart including empty slots', (tester) async {
      await tester.pumpWidget(
        createSubject(
          child: const AppChartCard(
            title: 'NKO sementara Kanwil',
            kpiValue: '119,22',
            kpiBadge: AppChip(text: '+3,11 dari 2025', tone: AppChipTone.green),
            subtitle: 'Sep 2025: 116,11',
            child: AppBarChart(
              items: [
                AppBarChartItem(label: 'Jan', value: 40),
                AppBarChartItem(label: 'Sep', value: 119.22, isHighlighted: true),
                AppBarChartItem(label: 'Okt'),
              ],
            ),
          ),
        ),
      );

      expect(find.text('NKO sementara Kanwil'), findsOneWidget);
      expect(find.text('119,22'), findsOneWidget);
      expect(find.text('+3,11 dari 2025'), findsOneWidget);
      expect(find.byType(BarChart), findsOneWidget);
      expect(find.text('Jan'), findsOneWidget);
      expect(find.text('Okt'), findsOneWidget);
    });

    testWidgets('renders AppLineChart with dashed target series and legend in light theme', (
      tester,
    ) async {
      await tester.pumpWidget(
        createSubject(
          theme: AppTheme.light(),
          child: const AppChartCard(
            title: 'Target dan realisasi 2026',
            trailingText: 'Jan–Sep',
            child: AppLineChart(
              series: [
                AppLineChartSeries(label: 'Realisasi', values: [95, 108, 119.2]),
                AppLineChartSeries(
                  label: 'Target (garis putus)',
                  values: [68, 79, 90],
                  isDashed: true,
                  showDots: false,
                ),
              ],
            ),
          ),
        ),
      );

      expect(find.text('Target dan realisasi 2026'), findsOneWidget);
      expect(find.text('Jan–Sep'), findsOneWidget);
      expect(find.byType(LineChart), findsOneWidget);
      expect(find.text('Realisasi'), findsOneWidget);
      expect(find.text('Target (garis putus)'), findsOneWidget);
    });
  });
}
