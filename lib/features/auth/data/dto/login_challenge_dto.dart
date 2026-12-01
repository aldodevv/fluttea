import 'package:fluttea/features/auth/domain/models/login_challenge.dart';
import 'package:flutter/foundation.dart';

@immutable
final class LoginChallengeDto {
  const new({
    required this.challengeId,
    required this.channel,
    required this.maskedDestination,
    this.codeLength = defaultCodeLength,
    this.resendAfterSeconds = defaultResendSeconds,
  });

  factory fromJson(Map<String, dynamic> json) => LoginChallengeDto(
    challengeId: (json['challengeId'] ?? '') as String,
    channel: (json['channel'] ?? 'email') as String,
    maskedDestination: (json['destination'] ?? '') as String,
    codeLength: (json['codeLength'] as int?) ?? defaultCodeLength,
    resendAfterSeconds: (json['resendAfter'] as int?) ?? defaultResendSeconds,
  );

  static const int defaultCodeLength = 6;
  static const int defaultResendSeconds = 60;

  final String challengeId;

  /// `email` | `sms`; nilai lain diperlakukan sebagai email.
  final String channel;
  final String maskedDestination;
  final int codeLength;
  final int resendAfterSeconds;

  LoginChallenge toDomain() => LoginChallenge(
    challengeId: challengeId,
    channel: channel == 'sms' ? OtpChannel.sms : OtpChannel.email,
    maskedDestination: maskedDestination,
    codeLength: codeLength,
    resendAfter: Duration(seconds: resendAfterSeconds),
  );
}
