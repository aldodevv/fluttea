import 'package:flutter/foundation.dart';

/// Jenis tile menentukan ikon di UI.
enum KpiKind { ikuAchieved, verifiedEntries, directives, budgetAbsorption }

/// `accent` = nilai ditonjolkan oranye; `success` = caption hijau (target tercapai).
enum KpiTone { neutral, success, accent }

@immutable
final class KpiHighlight {
  const new({
    required this.kind,
    required this.label,
    required this.value,
    required this.caption,
    this.total,
    this.isPercent = false,
    this.tone = KpiTone.neutral,
  });

  final KpiKind kind;
  final String label;
  final num value;

  /// Penyebut, mis. `21` pada `14/21`. `null` bila nilai berdiri sendiri.
  final num? total;
  final bool isPercent;
  final String caption;
  final KpiTone tone;
}
