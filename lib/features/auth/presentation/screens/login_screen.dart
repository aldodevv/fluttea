import 'package:fluttea/app/providers.dart';
import 'package:fluttea/app/router/routes.dart';
import 'package:fluttea/core/constants/app/app_info.dart';
import 'package:fluttea/core/constants/ui/breakpoints.dart';
import 'package:fluttea/core/constants/ui/icon_sizes.dart';
import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:fluttea/core/theme/theme_toggle_action.dart';
import 'package:fluttea/core/widgets/buttons/app_icon_pill_group.dart';
import 'package:fluttea/core/widgets/layout/app_card.dart';
import 'package:fluttea/core/widgets/layout/app_scaffold.dart';
import 'package:fluttea/core/widgets/media/app_brand_avatar.dart';
import 'package:fluttea/features/auth/presentation/widgets/login_form.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final env = ref.watch(appEnvProvider);

    return AppScaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(Spacing.md, Spacing.sm, Spacing.md, 0),
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: AppIconPillGroup(actions: [themeToggleAction(context, ref)]),
            ),
          ),
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: Spacing.md, vertical: Spacing.lg),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: Breakpoints.compactContent),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const _BrandHeader(),
                      const SizedBox(height: Spacing.lg),
                      Text(
                        context.l10n.authWelcomeTitle,
                        textAlign: TextAlign.center,
                        style: context.text.headlineMedium,
                      ),
                      const SizedBox(height: Spacing.xs),
                      Text(
                        context.l10n.authWelcomeSubtitle(context.l10n.appProductName),
                        textAlign: TextAlign.center,
                        style: context.text.bodyMedium?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: Spacing.lg),
                      AppCard(child: LoginForm(onSuccess: () => context.go(AppRoutes.home))),
                      if (env.devToolsEnabled) ...[
                        const SizedBox(height: Spacing.md),
                        Center(
                          child: TextButton.icon(
                            icon: Icon(
                              Icons.bug_report_outlined,
                              size: IconSizes.sm,
                              color: context.colors.outline,
                            ),
                            label: Text(
                              context.l10n.authOpenDevTools,
                              style: context.text.labelMedium?.copyWith(
                                color: context.colors.outline,
                              ),
                            ),
                            onPressed: () => context.push(AppRoutes.devTools),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BrandHeader extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const AppBrandAvatar(radius: Spacing.lg + Spacing.xs),
        const SizedBox(height: Spacing.sm + Spacing.xs),
        Text(
          AppInfo.organizationName.toUpperCase(),
          textAlign: TextAlign.center,
          style: context.text.labelSmall?.copyWith(color: context.colors.primary),
        ),
      ],
    );
  }
}
