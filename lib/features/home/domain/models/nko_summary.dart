import 'package:fluttea/features/home/domain/models/monthly_nko.dart';
import 'package:flutter/foundation.dart';

@immutable
final class NkoSummary {
  const new({
    required this.fiscalYear,
    required this.value,
    required this.deltaVsPreviousYear,
    required this.previousYear,
    required this.currentPeriodLabel,
    required this.currentPeriodValue,
    required this.currentPeriodNote,
    required this.trajectoryLimit,
    required this.scaleMax,
    required this.months,
  });

  final int fiscalYear;

  /// NKO kumulatif terverifikasi, mis. 119,22.
  final double value;
  final double deltaVsPreviousYear;
  final int previousYear;

  /// Bulan konsolidasi yang sedang berjalan, mis. `Sep 2026` = 116,11.
  final String currentPeriodLabel;
  final double currentPeriodValue;
  final String currentPeriodNote;

  /// Ambang trajektori (100,0); realisasi = value / trajectoryLimit.
  final double trajectoryLimit;

  /// Batas atas indeks capaian (IKU dibatasi 120); dipakai sebagai skala progress bar.
  final double scaleMax;
  final List<MonthlyNko> months;

  double get realizationPercent => value / trajectoryLimit * 100;

  double get progress => (value / scaleMax).clamp(0, 1);
}
