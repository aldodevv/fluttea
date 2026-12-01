import 'dart:async';

import 'package:fluttea/core/constants/ui/durations.dart';
import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/errors/failure.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:fluttea/core/widgets/buttons/app_button.dart';
import 'package:fluttea/core/widgets/feedback/app_snackbar.dart';
import 'package:fluttea/core/widgets/inputs/otp_field.dart';
import 'package:fluttea/features/auth/domain/models/login_challenge.dart';
import 'package:fluttea/features/auth/presentation/widgets/auth_error_banner.dart';
import 'package:fluttea/features/auth/state/auth_notifier.dart';
import 'package:fluttea/features/auth/state/login_challenge_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Kotak kode, tombol verifikasi, dan hitung mundur kirim ulang.
class OtpForm extends ConsumerStatefulWidget {
  const new({super.key, required this.challenge, this.onVerified});

  final LoginChallenge challenge;
  final VoidCallback? onVerified;

  @override
  ConsumerState<OtpForm> createState() => _OtpFormState();
}

class _OtpFormState extends ConsumerState<OtpForm> {
  String _code = '';
  String? _errorMessage;

  // Ganti key OtpField untuk mengosongkan semua kotak setelah kode salah.
  int _attempt = 0;

  Timer? _ticker;
  late DateTime _resendAvailableAt;
  Duration _remaining = Duration.zero;

  @override
  void initState() {
    super.initState();
    _startCountdown(widget.challenge.resendAfter);
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  void _startCountdown(Duration wait) {
    _ticker?.cancel();
    _resendAvailableAt = DateTime.now().add(wait);
    _remaining = wait;
    _ticker = Timer.periodic(AppDurations.countdownTick, (_) => _tick());
  }

  void _tick() {
    final left = _resendAvailableAt.difference(DateTime.now());
    setState(() => _remaining = left.isNegative ? Duration.zero : left);
    if (_remaining == Duration.zero) _ticker?.cancel();
  }

  bool get _isComplete => _code.length == widget.challenge.codeLength;

  Future<void> _verify() async {
    if (!_isComplete) return;
    setState(() => _errorMessage = null);

    final ok = await ref.read(authNotifierProvider.notifier).verifyOtp(_code);
    if (!mounted) return;

    if (ok) {
      AppSnackbar.show(context, context.l10n.authLoginSuccess, variant: AppSnackbarVariant.success);
      widget.onVerified?.call();
      return;
    }
    setState(() {
      _errorMessage = _messageOf(ref.read(authNotifierProvider).error);
      _code = '';
      _attempt++;
    });
  }

  Future<void> _resend() async {
    setState(() => _errorMessage = null);
    final ok = await ref.read(authNotifierProvider.notifier).resendOtp();
    if (!mounted) return;

    if (ok) {
      final next = ref.read(loginChallengeProvider);
      _startCountdown(next?.resendAfter ?? widget.challenge.resendAfter);
      AppSnackbar.show(context, context.l10n.authOtpResent);
      setState(() {
        _code = '';
        _attempt++;
      });
    } else {
      setState(() => _errorMessage = _messageOf(ref.read(authNotifierProvider).error));
    }
  }

  String _messageOf(Object? error) => switch (error) {
    Failure(:final message) => message,
    _ => context.l10n.authLoginFailed,
  };

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(authNotifierProvider).isLoading;
    final l10n = context.l10n;
    final canResend = _remaining == Duration.zero && !isLoading;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (_errorMessage != null) ...[
          AuthErrorBanner(message: _errorMessage!),
          const SizedBox(height: Spacing.md),
        ],
        OtpField(
          key: ValueKey(_attempt),
          length: widget.challenge.codeLength,
          autofocus: true,
          enabled: !isLoading,
          hasError: _errorMessage != null && _code.isEmpty,
          onChanged: (code) => setState(() => _code = code),
          onCompleted: (code) {
            _code = code;
            unawaited(_verify());
          },
        ),
        const SizedBox(height: Spacing.lg),
        AppButton(
          label: l10n.authOtpVerify,
          isFullWidth: true,
          isLoading: isLoading,
          onPressed: _isComplete ? _verify : null,
        ),
        const SizedBox(height: Spacing.md),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: Spacing.xs,
          children: [
            Text(l10n.authOtpNotReceived, style: context.text.bodySmall),
            if (canResend)
              AppButton(
                label: l10n.authOtpResend,
                variant: AppButtonVariant.text,
                size: AppButtonSize.small,
                onPressed: _resend,
              )
            else
              Text(
                l10n.authOtpResendIn(_formatRemaining(_remaining)),
                style: context.text.labelMedium?.copyWith(color: context.colors.onSurface),
              ),
          ],
        ),
      ],
    );
  }

  static String _formatRemaining(Duration d) {
    final minutes = d.inMinutes.remainder(Duration.minutesPerHour).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(Duration.secondsPerMinute).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}
