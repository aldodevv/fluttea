import 'package:fluttea/app/router/routes.dart';
import 'package:fluttea/core/constants/ui/icon_sizes.dart';
import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:fluttea/core/state/session_state_provider.dart';
import 'package:fluttea/core/widgets/buttons/app_button.dart';
import 'package:fluttea/core/widgets/chips/app_chip.dart';
import 'package:fluttea/core/widgets/feedback/app_snackbar.dart';
import 'package:fluttea/core/widgets/media/app_avatar.dart';
import 'package:fluttea/features/auth/state/auth_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class AkunTab extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionProvider);

    return ListView(
      padding: const EdgeInsets.all(Spacing.md),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(Spacing.md),
            child: switch (session) {
              AuthenticatedSession(:final userId, :final email) => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      AppAvatar(name: email ?? userId, radius: 28),
                      const SizedBox(width: Spacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              email ?? context.l10n.settingsUserFallback(userId),
                              style: context.text.titleMedium,
                            ),
                            const SizedBox(height: Spacing.xs / 2),
                            Text(
                              context.l10n.settingsUserIdLabel(userId),
                              style: context.text.bodySmall?.copyWith(
                                color: context.colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const AppChip(
                        text: 'Aktif',
                        tone: AppChipTone.green,
                        size: AppChipSize.small,
                      ),
                    ],
                  ),
                  const SizedBox(height: Spacing.md),
                  AppButton(
                    label: context.l10n.homeAppSettings,
                    variant: AppButtonVariant.tonal,
                    icon: const Icon(Icons.settings_outlined, size: IconSizes.sm + 2),
                    onPressed: () => context.push(AppRoutes.settings),
                  ),
                  const SizedBox(height: Spacing.sm),
                  AppButton(
                    label: context.l10n.settingsLogoutButton,
                    variant: AppButtonVariant.danger,
                    icon: const Icon(Icons.logout_rounded, size: IconSizes.sm + 2),
                    onPressed: () async {
                      await ref.read(authNotifierProvider.notifier).logout();
                      if (context.mounted) {
                        AppSnackbar.show(
                          context,
                          context.l10n.settingsLogoutSuccess,
                          variant: AppSnackbarVariant.success,
                        );
                        context.go(AppRoutes.login);
                      }
                    },
                  ),
                ],
              ),
              _ => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(context.l10n.settingsNotLoggedIn, style: context.text.bodyMedium),
                  const SizedBox(height: Spacing.md),
                  AppButton(
                    label: context.l10n.authLoginButton,
                    onPressed: () => context.go(AppRoutes.login),
                  ),
                ],
              ),
            },
          ),
        ),
      ],
    );
  }
}
