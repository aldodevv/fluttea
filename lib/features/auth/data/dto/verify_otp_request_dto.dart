import 'package:flutter/foundation.dart';

@immutable
final class VerifyOtpRequestDto {
  const new({required this.challengeId, required this.code});

  final String challengeId;
  final String code;

  Map<String, dynamic> toJson() => <String, dynamic>{'challengeId': challengeId, 'code': code};
}
