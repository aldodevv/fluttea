import 'package:fluttea/app/providers.dart';
import 'package:fluttea/app/router/routes.dart';
import 'package:fluttea/core/constants/ui/icon_sizes.dart';
import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:fluttea/core/state/session_state_provider.dart';
import 'package:fluttea/core/widgets/buttons/app_button.dart';
import 'package:fluttea/core/widgets/chips/app_chip.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class BerandaTab extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final env = ref.watch(appEnvProvider);
    final session = ref.watch(sessionProvider);

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(Spacing.md),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (session is AuthenticatedSession) ...[
                Text(
                  context.l10n.homeGreeting(session.email ?? session.userId),
                  textAlign: TextAlign.center,
                  style: context.text.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: context.colors.primary,
                  ),
                ),
                const SizedBox(height: Spacing.xs),
              ],
              Text(
                env.baseUrl,
                textAlign: TextAlign.center,
                style: context.text.bodyMedium?.copyWith(color: context.colors.outline),
              ),
              const SizedBox(height: Spacing.sm),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: Spacing.xs,
                runSpacing: Spacing.xs,
                children: [
                  AppChip(
                    text: 'Flavor: ${env.flavor.name}',
                    tone: env.devToolsEnabled ? AppChipTone.blue : AppChipTone.green,
                    size: AppChipSize.small,
                  ),
                  AppChip(
                    text: context.isDarkMode ? 'Dark Theme' : 'Light Theme',
                    size: AppChipSize.small,
                  ),
                ],
              ),
              const SizedBox(height: Spacing.lg),
              AppButton(
                label: context.l10n.homeAppSettings,
                variant: AppButtonVariant.tonal,
                icon: const Icon(Icons.settings_outlined, size: IconSizes.sm + 2),
                onPressed: () => context.push(AppRoutes.settings),
              ),
              if (env.devToolsEnabled) ...[
                const SizedBox(height: Spacing.sm),
                AppButton(
                  label: context.l10n.homeOpenDevToolsHub,
                  icon: const Icon(Icons.developer_mode_rounded, size: IconSizes.sm + 2),
                  onPressed: () => context.push(AppRoutes.devTools),
                ),
                const SizedBox(height: Spacing.sm),
                AppButton(
                  label: context.l10n.homeOpenUiGallery,
                  variant: AppButtonVariant.outlined,
                  icon: const Icon(Icons.palette_outlined, size: IconSizes.sm + 2),
                  onPressed: () => context.push(AppRoutes.gallery),
                ),
                const SizedBox(height: Spacing.sm),
                AppButton(
                  label: context.l10n.homeOpenStateExamples,
                  variant: AppButtonVariant.outlined,
                  icon: const Icon(Icons.science_outlined, size: IconSizes.sm + 2),
                  onPressed: () => context.push(AppRoutes.stateExamples),
                ),
                const SizedBox(height: Spacing.sm),
                AppButton(
                  label: context.l10n.homeOpenNetworkExamples,
                  variant: AppButtonVariant.outlined,
                  icon: const Icon(Icons.cloud_sync_outlined, size: IconSizes.sm + 2),
                  onPressed: () => context.push(AppRoutes.networkExamples),
                ),
                const SizedBox(height: Spacing.sm),
                AppButton(
                  label: context.l10n.homeOpenSecurityShowcase,
                  variant: AppButtonVariant.outlined,
                  icon: const Icon(Icons.security_rounded, size: IconSizes.sm + 2),
                  onPressed: () => context.push(AppRoutes.securityExamples),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
