import 'package:fluttea/features/home/domain/models/attention_item.dart';
import 'package:fluttea/features/home/domain/models/kpi_highlight.dart';
import 'package:fluttea/features/home/domain/models/nko_summary.dart';
import 'package:flutter/foundation.dart';

@immutable
final class DashboardSummary {
  const new({
    required this.consolidatedAt,
    required this.systemLabel,
    required this.isSystemOnline,
    required this.activeUnits,
    required this.kpiPeriod,
    required this.nko,
    required this.kpis,
    required this.attentionItems,
  });

  final DateTime consolidatedAt;

  /// Status sumber data, mis. `CEISA 4.0 Live`.
  final String systemLabel;
  final bool isSystemOnline;
  final int activeUnits;

  /// Periode tile KPI, mis. `Triwulan III`.
  final String kpiPeriod;
  final NkoSummary nko;
  final List<KpiHighlight> kpis;
  final List<AttentionItem> attentionItems;
}
