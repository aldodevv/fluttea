import 'dart:async';

import 'package:fluttea/app/providers.dart';
import 'package:fluttea/core/errors/result.dart';
import 'package:fluttea/core/state/session_state_provider.dart';
import 'package:fluttea/features/auth/data/auth_api.dart';
import 'package:fluttea/features/auth/data/auth_repository.dart';
import 'package:fluttea/features/auth/data/local_auth_api.dart';
import 'package:fluttea/features/auth/domain/models/user.dart';
import 'package:fluttea/features/auth/state/login_challenge_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Sementara memakai sumber data lokal; ganti ke AuthApiImpl(ref.watch(apiClientProvider)) saat API siap.
final authApiProvider = Provider<AuthApi>((ref) => LocalAuthApi());

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final api = ref.watch(authApiProvider);
  final secureStorage = ref.watch(secureStorageProvider);
  return AuthRepositoryImpl(api, secureStorage);
});

class AuthNotifier extends AsyncNotifier<User?> {
  @override
  FutureOr<User?> build() => null;

  /// Tahap 1: validasi password + instansi. Sukses = challenge OTP tersimpan, sesi belum aktif.
  Future<bool> login({
    required String email,
    required String password,
    required String organizationId,
  }) async {
    state = const AsyncValue.loading();
    final result = await ref
        .read(authRepositoryProvider)
        .login(email: email, password: password, organizationId: organizationId);
    if (!ref.mounted) return false;

    switch (result) {
      case Ok(:final value):
        ref.read(loginChallengeProvider.notifier).challenge = value;
        state = const AsyncValue.data(null);
        return true;
      case Err(:final failure):
        state = AsyncValue.error(failure, failure.stackTrace ?? StackTrace.current);
        return false;
    }
  }

  /// Tahap 2: tukar kode OTP dengan token; sesi aktif hanya bila sukses.
  Future<bool> verifyOtp(String code) async {
    final challenge = ref.read(loginChallengeProvider);
    if (challenge == null) return false;

    state = const AsyncValue.loading();
    final result = await ref
        .read(authRepositoryProvider)
        .verifyOtp(challengeId: challenge.challengeId, code: code);
    if (!ref.mounted) return false;

    switch (result) {
      case Ok(:final value):
        ref.read(loginChallengeProvider.notifier).challenge = null;
        ref
            .read(sessionProvider.notifier)
            .login(userId: value.id, token: 'token_${value.id}', email: value.email);
        state = AsyncValue.data(value);
        return true;
      case Err(:final failure):
        state = AsyncValue.error(failure, failure.stackTrace ?? StackTrace.current);
        return false;
    }
  }

  Future<bool> resendOtp() async {
    final challenge = ref.read(loginChallengeProvider);
    if (challenge == null) return false;

    final result = await ref.read(authRepositoryProvider).resendOtp(challenge.challengeId);
    if (!ref.mounted) return false;

    switch (result) {
      case Ok(:final value):
        ref.read(loginChallengeProvider.notifier).challenge = value;
        state = const AsyncValue.data(null);
        return true;
      case Err(:final failure):
        state = AsyncValue.error(failure, failure.stackTrace ?? StackTrace.current);
        return false;
    }
  }

  void cancelChallenge() {
    ref.read(loginChallengeProvider.notifier).challenge = null;
    state = const AsyncValue.data(null);
  }

  Future<void> logout() async {
    state = const AsyncValue.loading();
    final repository = ref.read(authRepositoryProvider);
    await repository.logout();
    if (!ref.mounted) return;
    ref.read(sessionProvider.notifier).logout();
    state = const AsyncValue.data(null);
  }

  Future<User?> restoreSession() async {
    final repository = ref.read(authRepositoryProvider);
    final result = await repository.restoreSession();
    if (!ref.mounted) return null;
    return switch (result) {
      Ok(:final value) => () {
        if (value != null) {
          ref
              .read(sessionProvider.notifier)
              .login(userId: value.id, token: 'restored_${value.id}', email: value.email);
          state = AsyncValue.data(value);
        }
        return value;
      }(),
      Err() => null,
    };
  }
}

final AsyncNotifierProvider<AuthNotifier, User?> authNotifierProvider =
    AsyncNotifierProvider<AuthNotifier, User?>(AuthNotifier.new);
