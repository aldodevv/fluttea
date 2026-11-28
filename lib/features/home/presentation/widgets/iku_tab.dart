import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/widgets/charts/app_bar_chart.dart';
import 'package:fluttea/core/widgets/charts/app_chart_card.dart';
import 'package:fluttea/core/widgets/charts/app_line_chart.dart';
import 'package:fluttea/core/widgets/chips/app_chip.dart';
import 'package:fluttea/core/widgets/layout/section.dart';
import 'package:fluttea/core/widgets/stepper/app_stepper.dart';
import 'package:material_ui/material_ui.dart';

class IkuTab extends StatelessWidget {
  const new({super.key});

  static const _monthlyNko = [
    AppBarChartItem(label: 'Jan', value: 42.5),
    AppBarChartItem(label: 'Feb', value: 98.4),
    AppBarChartItem(label: 'Mar', value: 112),
    AppBarChartItem(label: 'Apr', value: 96.2),
    AppBarChartItem(label: 'Mei', value: 108.5),
    AppBarChartItem(label: 'Jun', value: 113.1),
    AppBarChartItem(label: 'Jul', value: 109.4),
    AppBarChartItem(label: 'Agu', value: 111.8),
    AppBarChartItem(label: 'Sep', value: 119.22, isHighlighted: true),
    AppBarChartItem(label: 'Okt'),
    AppBarChartItem(label: 'Nov'),
    AppBarChartItem(label: 'Des'),
  ];

  static const _monthsJanSep = ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun', 'Jul', 'Agu', 'Sep'];

  static const _targetVsRealisasi = [
    AppLineChartSeries(label: 'Realisasi', values: [95, 95, 95, 95, 95, 108, 108, 108, 119.2]),
    AppLineChartSeries(
      label: 'Target (garis putus)',
      values: [68, 68, 68, 79, 79, 79, 90, 90, 90],
      isDashed: true,
      showDots: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(Spacing.md),
      children: const [
        AppChartCard(
          title: 'NKO sementara Kanwil · s.d. September 2026',
          kpiValue: '119,22',
          kpiBadge: AppChip(text: '+3,11 dari 2025', tone: AppChipTone.green),
          subtitle: 'Sep 2025: 116,11. Bulan tanpa batang belum ada datanya.',
          child: AppBarChart(items: _monthlyNko, maxY: 130),
        ),
        SizedBox(height: Spacing.md),
        AppChartCard(
          title: 'Target dan realisasi 2026',
          trailingText: 'Jan–Sep',
          child: AppLineChart(
            series: _targetVsRealisasi,
            xLabels: _monthsJanSep,
            minY: 55,
            maxY: 130,
          ),
        ),
        SizedBox(height: Spacing.lg),
        Section(
          title: 'Progres Pelaporan IKU Q3',
          subtitle: 'Pemantauan tahapan validasi capaian kinerja',
          child: Card(
            child: Padding(
              padding: EdgeInsets.all(Spacing.md),
              child: AppStepper(
                steps: [
                  AppStepItem(
                    title: 'Input Realisasi Unit',
                    subtitle: '12/12 unit telah melaporkan capaian',
                    status: AppStepStatus.success,
                  ),
                  AppStepItem(
                    title: 'Verifikasi Kanwil',
                    subtitle: 'Tervalidasi dengan catatan minor',
                    status: AppStepStatus.warning,
                    icon: Icons.fact_check_outlined,
                  ),
                  AppStepItem(
                    title: 'Penetapan NKO Sementara',
                    subtitle: 'Sedang diproses tim evaluasi',
                    status: AppStepStatus.active,
                  ),
                  AppStepItem(
                    title: 'Publikasi Laporan Resmi',
                    subtitle: 'Menunggu persetujuan pimpinan',
                    status: AppStepStatus.pending,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
