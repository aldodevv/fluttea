import 'package:fluttea/core/constants/ui/icon_sizes.dart';
import 'package:fluttea/core/constants/ui/radii.dart';
import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:material_ui/material_ui.dart';

/// Pesan gagal login / verifikasi di atas form.
class AuthErrorBanner extends StatelessWidget {
  const new({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.all(Spacing.sm),
        decoration: BoxDecoration(
          color: context.colors.errorContainer,
          borderRadius: BorderRadius.circular(Radii.sm),
        ),
        child: Row(
          spacing: Spacing.xs,
          children: [
            Icon(
              Icons.error_outline_rounded,
              color: context.colors.onErrorContainer,
              size: IconSizes.sm + 4,
            ),
            Expanded(
              child: Text(
                message,
                style: context.text.bodySmall?.copyWith(color: context.colors.onErrorContainer),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
