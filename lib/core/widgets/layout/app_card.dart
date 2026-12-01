import 'package:fluttea/core/constants/ui/radii.dart';
import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:material_ui/material_ui.dart';

/// Kartu datar EIS: permukaan + garis tepi 1px, tanpa elevasi. Warna & bentuk default dari `CardTheme`.
class AppCard extends StatelessWidget {
  const new({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(Spacing.md),
    this.onTap,
    this.color,
    this.borderColor,
    this.semanticLabel,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color? color;
  final Color? borderColor;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(Radii.card);
    final shape = borderColor == null
        ? null
        : RoundedRectangleBorder(
            borderRadius: borderRadius,
            side: BorderSide(color: borderColor!),
          );

    final content = Padding(padding: padding, child: child);

    return Semantics(
      container: true,
      button: onTap != null,
      label: semanticLabel,
      child: Card(
        color: color,
        shape: shape,
        child: onTap == null
            ? content
            : InkWell(
                onTap: onTap,
                borderRadius: borderRadius,
                splashColor: context.surfaceColors.accentSoft,
                child: content,
              ),
      ),
    );
  }
}
