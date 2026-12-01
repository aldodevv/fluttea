import 'package:flutter/foundation.dart';

/// `inProgress` = sedang diperbaiki (kuning), `onHold` = tertahan/ditarik KI (merah).
enum AttentionStatus { inProgress, onHold }

/// `viewDetail` = tautan teks, `review` = tombol oranye (perlu tindakan pimpinan).
enum AttentionAction { viewDetail, review }

@immutable
final class AttentionItem {
  const new({
    required this.ikuCode,
    required this.unitName,
    required this.status,
    required this.statusLabel,
    required this.title,
    required this.description,
    required this.footnote,
    required this.action,
  });

  final String ikuCode;
  final String unitName;
  final AttentionStatus status;
  final String statusLabel;
  final String title;
  final String description;

  /// Baris bawah kiri, mis. tenggat atau jenis anomali; warnanya mengikuti [status].
  final String footnote;
  final AttentionAction action;
}
