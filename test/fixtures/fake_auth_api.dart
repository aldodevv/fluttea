import 'package:fluttea/core/errors/failure.dart';
import 'package:fluttea/core/errors/result.dart';
import 'package:fluttea/core/storage/secure/secure_storage.dart';
import 'package:fluttea/features/auth/data/auth_api.dart';
import 'package:fluttea/features/auth/data/dto/login_challenge_dto.dart';
import 'package:fluttea/features/auth/data/dto/login_request_dto.dart';
import 'package:fluttea/features/auth/data/dto/login_response_dto.dart';
import 'package:fluttea/features/auth/data/dto/organization_dto.dart';
import 'package:fluttea/features/auth/data/dto/verify_otp_request_dto.dart';

/// AuthApi palsu untuk test: password `wrong` ditolak, OTP benar = [validCode].
final class FakeAuthApi implements AuthApi {
  static const String validCode = '654321';
  static const String organizationId = 'org_kanwil';
  static const String challengeId = 'challenge_1';

  bool shouldSucceed = true;
  String? lastTokenLoggedOut;
  LoginRequestDto? lastLoginRequest;
  int resendCount = 0;

  @override
  Future<Result<List<OrganizationDto>>> organizations() async {
    return const Result.ok([
      OrganizationDto(id: organizationId, name: 'Kanwil DJBC Jakarta', initials: 'KW'),
    ]);
  }

  @override
  Future<Result<LoginChallengeDto>> login(LoginRequestDto request) async {
    lastLoginRequest = request;
    if (!shouldSucceed || request.password == 'wrong') {
      return const Result.err(AuthFailure(message: 'Email atau password salah'));
    }
    return const Result.ok(
      LoginChallengeDto(
        challengeId: challengeId,
        channel: 'email',
        maskedDestination: 'de***@fluttea.dev',
        resendAfterSeconds: 30,
      ),
    );
  }

  @override
  Future<Result<LoginResponseDto>> verifyOtp(VerifyOtpRequestDto request) async {
    if (request.code != validCode) {
      return const Result.err(AuthFailure(message: 'Kode verifikasi salah'));
    }
    return Result.ok(
      LoginResponseDto(
        token: 'token_mock_123',
        userId: 'usr_456',
        name: 'Aldo Developer',
        email: lastLoginRequest?.email ?? 'dev@fluttea.com',
        role: 'admin',
      ),
    );
  }

  @override
  Future<Result<LoginChallengeDto>> resendOtp(String challengeId) async {
    resendCount++;
    return Result.ok(
      LoginChallengeDto(
        challengeId: challengeId,
        channel: 'email',
        maskedDestination: 'de***@fluttea.dev',
      ),
    );
  }

  @override
  Future<Result<void>> logout(String token) async {
    lastTokenLoggedOut = token;
    return const Result.ok(null);
  }
}

final class InMemorySecureStorage extends SecureStorage {
  final Map<String, String> _map = {};

  @override
  Future<String?> read(String key) async => _map[key];

  @override
  Future<void> write(String key, String value) async {
    _map[key] = value;
  }

  @override
  Future<void> delete(String key) async {
    _map.remove(key);
  }

  @override
  Future<void> deleteAll() async {
    _map.clear();
  }

  @override
  Future<bool> containsKey(String key) async => _map.containsKey(key);

  @override
  Future<Map<String, String>> readAll() async => Map.unmodifiable(_map);
}
