import 'package:fluttea/core/constants/ui/durations.dart';
import 'package:fluttea/core/errors/result.dart';
import 'package:fluttea/features/home/data/dashboard_repository.dart';
import 'package:fluttea/features/home/domain/models/attention_item.dart';
import 'package:fluttea/features/home/domain/models/dashboard_summary.dart';
import 'package:fluttea/features/home/domain/models/kpi_highlight.dart';
import 'package:fluttea/features/home/domain/models/monthly_nko.dart';
import 'package:fluttea/features/home/domain/models/nko_summary.dart';

/// Data dummy Beranda (sumber: skill/eis_redesign_prototype.html) sampai endpoint EIS tersedia.
/// Ganti dengan implementasi remote di `dashboardRepositoryProvider`.
final class LocalDashboardRepository implements DashboardRepository {
  const new({this.latency = AppDurations.normal});

  /// Jeda buatan agar state loading ikut teruji.
  final Duration latency;

  @override
  Future<Result<DashboardSummary>> getSummary() async {
    await Future<void>.delayed(latency);
    return Result.ok(_summary);
  }

  static final _summary = DashboardSummary(
    consolidatedAt: DateTime(2026, 9, 24, 14, 15),
    systemLabel: 'CEISA 4.0 Live',
    isSystemOnline: true,
    activeUnits: 8,
    kpiPeriod: 'Triwulan III',
    nko: const NkoSummary(
      fiscalYear: 2026,
      value: 119.22,
      deltaVsPreviousYear: 3.11,
      previousYear: 2025,
      currentPeriodLabel: 'Sep 2026',
      currentPeriodValue: 116.11,
      currentPeriodNote: 'Konsolidasi berjalan KI',
      trajectoryLimit: 100,
      scaleMax: 120,
      months: [
        MonthlyNko(label: 'Jan', value: 112.4, note: 'Pembukaan TA 2026 — 8 Satker sinkron'),
        MonthlyNko(label: 'Feb', value: 114.1, note: 'Realisasi kuartal I sesuai trajektori'),
        MonthlyNko(label: 'Mar', value: 115, note: 'Evaluasi Triwulan I selesai tepat waktu'),
        MonthlyNko(label: 'Apr', value: 113.8, note: 'Penyesuaian kurs pajak & bea masuk'),
        MonthlyNko(label: 'Mei', value: 115.6, note: 'Optimalisasi penagihan piutang aktif'),
        MonthlyNko(label: 'Jun', value: 117.2, note: 'Penutupan Semester I — 100% IKU hijau'),
        MonthlyNko(label: 'Jul', value: 116.8, note: 'Monitoring fasilitas kawasan berikat'),
        MonthlyNko(
          label: 'Agt',
          value: 119.22,
          note: 'Baseline terverifikasi KI: 119,22',
          emphasis: NkoBarEmphasis.reference,
        ),
        MonthlyNko(
          label: 'Sep',
          value: 116.11,
          note: 'Konsolidasi berjalan KI (14/21 terverifikasi)',
          emphasis: NkoBarEmphasis.current,
        ),
        MonthlyNko(label: 'Okt', note: 'Periode belum berjalan'),
        MonthlyNko(label: 'Nov', note: 'Periode belum berjalan'),
        MonthlyNko(label: 'Des', note: 'Periode belum berjalan'),
      ],
    ),
    kpis: const [
      KpiHighlight(
        kind: KpiKind.ikuAchieved,
        label: 'IKU Tercapai',
        value: 21,
        total: 21,
        caption: 'Indeks ≥ 100',
        tone: KpiTone.success,
      ),
      KpiHighlight(
        kind: KpiKind.verifiedEntries,
        label: 'Isian Verif',
        value: 14,
        total: 21,
        caption: 'Bulan September',
      ),
      KpiHighlight(
        kind: KpiKind.directives,
        label: 'Arahan Kakanwil',
        value: 23,
        total: 25,
        caption: '2 dalam progres',
      ),
      KpiHighlight(
        kind: KpiKind.budgetAbsorption,
        label: 'Serapan Pagu',
        value: 71.4,
        isPercent: true,
        caption: 'Rp 4,8M / 6,8M',
        tone: KpiTone.accent,
      ),
    ],
    attentionItems: const [
      AttentionItem(
        ikuCode: '1a-N',
        unitName: 'Bidang Kepabeanan & Cukai',
        status: AttentionStatus.inProgress,
        statusLabel: 'Proses',
        title: 'Sedang diperbaiki validator Kepatuhan Internal',
        description:
            'Parameter fasilitas sedang dimutakhirkan; angka terverifikasi bulan lalu tetap '
            'dipakai pada rekap.',
        footnote: 'Batas 26 Sep 2026',
        action: AttentionAction.viewDetail,
      ),
      AttentionItem(
        ikuCode: '2a-N',
        unitName: 'Bidang Fasilitas',
        status: AttentionStatus.onHold,
        statusLabel: 'Tertahan',
        title: 'Ditarik oleh KI — menunggu verifikasi ulang',
        description:
            'Koreksi anomali selisih kurs faktur bulan berjalan. Baseline Agustus tetap '
            'ditampilkan sementara.',
        footnote: 'Anomali Selisih Kurs',
        action: AttentionAction.review,
      ),
    ],
  );
}
