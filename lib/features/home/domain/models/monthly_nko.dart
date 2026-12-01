import 'package:flutter/foundation.dart';

/// Penanda visual batang bulanan: `reference` = bulan terverifikasi terakhir,
/// `current` = bulan berjalan (konsolidasi), `regular` = bulan lain.
enum NkoBarEmphasis { regular, reference, current }

@immutable
final class MonthlyNko {
  const new({
    required this.label,
    required this.note,
    this.value,
    this.emphasis = NkoBarEmphasis.regular,
  });

  /// Singkatan bulan, mis. `Sep`.
  final String label;

  /// `null` = periode belum berjalan.
  final double? value;
  final String note;
  final NkoBarEmphasis emphasis;
}
