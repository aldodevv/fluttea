import 'package:fluttea/features/auth/domain/models/login_challenge.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Challenge 2FA yang sedang berjalan (hanya di memori, tidak pernah disimpan ke storage).
class LoginChallengeNotifier extends Notifier<LoginChallenge?> {
  @override
  LoginChallenge? build() => null;

  LoginChallenge? get challenge => state;

  set challenge(LoginChallenge? value) => state = value;
}

final loginChallengeProvider = NotifierProvider<LoginChallengeNotifier, LoginChallenge?>(
  LoginChallengeNotifier.new,
);
