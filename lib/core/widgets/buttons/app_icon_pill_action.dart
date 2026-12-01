import 'package:material_ui/material_ui.dart';

@immutable
final class AppIconPillAction {
  const new({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.showDot = false,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;

  /// Titik oranye kecil di pojok ikon (mis. notifikasi belum dibaca).
  final bool showDot;
}
