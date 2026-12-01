import 'package:fluttea/app/providers.dart';
import 'package:fluttea/app/router/routes.dart';
import 'package:fluttea/core/constants/app/demo_credentials.dart';
import 'package:fluttea/core/constants/ui/breakpoints.dart';
import 'package:fluttea/core/constants/ui/icon_sizes.dart';
import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:fluttea/core/theme/theme_toggle_action.dart';
import 'package:fluttea/core/widgets/buttons/app_icon_pill_group.dart';
import 'package:fluttea/core/widgets/layout/app_card.dart';
import 'package:fluttea/core/widgets/layout/app_scaffold.dart';
import 'package:fluttea/features/auth/domain/models/login_challenge.dart';
import 'package:fluttea/features/auth/presentation/widgets/otp_form.dart';
import 'package:fluttea/features/auth/state/auth_notifier.dart';
import 'package:fluttea/features/auth/state/login_challenge_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Tahap 2FA. Tanpa challenge aktif (mis. deep link / app dibuka ulang) kembali ke login.
class OtpScreen extends ConsumerWidget {
  const new({super.key});

  static const double _iconCircle = 64;

  void _backToLogin(BuildContext context, WidgetRef ref) {
    ref.read(authNotifierProvider.notifier).cancelChallenge();
    context.go(AppRoutes.login);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final challenge = ref.watch(loginChallengeProvider);
    final env = ref.watch(appEnvProvider);
    final l10n = context.l10n;

    if (challenge == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) context.go(AppRoutes.login);
      });
      return const AppScaffold(body: SizedBox.shrink());
    }

    final subtitle = switch (challenge.channel) {
      OtpChannel.email => l10n.authOtpSubtitleEmail(
        challenge.codeLength,
        challenge.maskedDestination,
      ),
      OtpChannel.sms => l10n.authOtpSubtitleSms(challenge.codeLength, challenge.maskedDestination),
    };

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _backToLogin(context, ref);
      },
      child: AppScaffold(
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(Spacing.md, Spacing.sm, Spacing.md, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppIconPillGroup(
                    actions: [
                      AppIconPillAction(
                        icon: Icons.arrow_back_rounded,
                        tooltip: l10n.authOtpBack,
                        onPressed: () => _backToLogin(context, ref),
                      ),
                    ],
                  ),
                  AppIconPillGroup(actions: [themeToggleAction(context, ref)]),
                ],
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
                        Center(
                          child: Container(
                            width: _iconCircle,
                            height: _iconCircle,
                            decoration: BoxDecoration(
                              color: context.surfaceColors.accentSoft,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              challenge.channel == OtpChannel.email
                                  ? Icons.mark_email_read_outlined
                                  : Icons.sms_outlined,
                              size: IconSizes.lg - 4,
                              color: context.colors.primary,
                            ),
                          ),
                        ),
                        const SizedBox(height: Spacing.lg),
                        Text(
                          l10n.authOtpTitle,
                          textAlign: TextAlign.center,
                          style: context.text.headlineMedium,
                        ),
                        const SizedBox(height: Spacing.xs),
                        Text(
                          subtitle,
                          textAlign: TextAlign.center,
                          style: context.text.bodyMedium?.copyWith(
                            color: context.colors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: Spacing.lg),
                        AppCard(
                          child: OtpForm(
                            challenge: challenge,
                            onVerified: () => context.go(AppRoutes.home),
                          ),
                        ),
                        if (env.devToolsEnabled) ...[
                          const SizedBox(height: Spacing.md),
                          Text(
                            l10n.authOtpDemoHint(DemoCredentials.otpCode),
                            textAlign: TextAlign.center,
                            style: context.text.labelMedium?.copyWith(
                              color: context.colors.outline,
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
      ),
    );
  }
}
