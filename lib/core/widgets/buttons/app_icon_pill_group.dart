import 'package:fluttea/core/constants/ui/icon_sizes.dart';
import 'package:fluttea/core/constants/ui/radii.dart';
import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:fluttea/core/widgets/buttons/app_icon_pill_action.dart';
import 'package:material_ui/material_ui.dart';

export 'package:fluttea/core/widgets/buttons/app_icon_pill_action.dart';

/// Kapsul berisi tombol ikon bulat (toggle tema, notifikasi) di kanan top bar.
class AppIconPillGroup extends StatelessWidget {
  const new({super.key, required this.actions});

  final List<AppIconPillAction> actions;

  // Target sentuh minimum 40 + padding kapsul 4 → area efektif ≥ 48.
  static const double _buttonSize = 40;
  static const double _dotSize = 7;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(Radii.full),
        border: Border.all(color: context.colors.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(Spacing.xs),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: Spacing.xs / 2,
          children: [for (final action in actions) _buildButton(context, action)],
        ),
      ),
    );
  }

  Widget _buildButton(BuildContext context, AppIconPillAction action) {
    return SizedBox.square(
      dimension: _buttonSize,
      child: Stack(
        alignment: Alignment.center,
        children: [
          IconButton(
            onPressed: action.onPressed,
            tooltip: action.tooltip,
            iconSize: IconSizes.sm + 2,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints.tightFor(width: _buttonSize, height: _buttonSize),
            color: context.colors.onSurface,
            icon: Icon(action.icon),
          ),
          if (action.showDot)
            PositionedDirectional(
              top: Spacing.sm + 1,
              end: Spacing.sm + 2,
              child: IgnorePointer(
                child: Container(
                  width: _dotSize,
                  height: _dotSize,
                  decoration: BoxDecoration(
                    color: context.colors.primary,
                    shape: BoxShape.circle,
                    border: Border.all(color: context.colors.surfaceContainerLowest, width: 1.5),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
