import 'package:fluttea/core/constants/ui/durations.dart';
import 'package:fluttea/core/constants/ui/radii.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:material_ui/material_ui.dart';

/// Progress bar dengan track berarsir diagonal (DESIGN.md §3.C, kartu NKO).
class AppHatchedProgress extends StatelessWidget {
  const new({super.key, required this.value, this.height = 10, this.fillColor, this.semanticLabel});

  /// Rentang 0–1; nilai di luar rentang dipotong.
  final double value;
  final double height;
  final Color? fillColor;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final clamped = value.clamp(0.0, 1.0);
    final surface = context.surfaceColors;

    return Semantics(
      label: semanticLabel,
      value: '${(clamped * 100).round()}%',
      child: ClipRRect(
        borderRadius: BorderRadius.circular(Radii.full),
        child: SizedBox(
          height: height,
          child: CustomPaint(
            painter: _HatchPainter(stripe: surface.hatchStripe, gap: surface.hatchGap),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: clamped),
                duration: AppDurations.slow,
                curve: Curves.easeOutCubic,
                builder: (context, factor, _) => FractionallySizedBox(
                  widthFactor: factor,
                  heightFactor: 1,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: fillColor ?? context.colors.primary,
                      borderRadius: BorderRadius.circular(Radii.full),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

final class _HatchPainter extends CustomPainter {
  const new({required this.stripe, required this.gap});

  final Color stripe;
  final Color gap;

  // Lebar satu garis arsir = lebar celah (pola 4px/4px pada prototipe).
  static const double _band = 4;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = gap);

    final paint = Paint()
      ..color = stripe
      ..strokeWidth = _band;

    for (var x = -size.height; x < size.width + size.height; x += _band * 2) {
      canvas.drawLine(Offset(x, size.height), Offset(x + size.height, 0), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _HatchPainter oldDelegate) =>
      stripe != oldDelegate.stripe || gap != oldDelegate.gap;
}
