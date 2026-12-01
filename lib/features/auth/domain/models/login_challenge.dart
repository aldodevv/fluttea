import 'package:flutter/foundation.dart';

enum OtpChannel { email, sms }

/// Tahap 2FA setelah password benar. Belum ada token; sesi baru aktif setelah OTP terverifikasi.
@immutable
final class LoginChallenge {
  const new({
    required this.challengeId,
    required this.channel,
    required this.maskedDestination,
    required this.codeLength,
    required this.resendAfter,
  });

  final String challengeId;
  final OtpChannel channel;

  /// Tujuan tersamar, mis. `de***@fluttea.dev` atau `+62 812-****-7890`.
  final String maskedDestination;
  final int codeLength;

  /// Jeda minimum sebelum kode boleh dikirim ulang.
  final Duration resendAfter;
}
