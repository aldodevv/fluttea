import 'package:fluttea/core/constants/app/app_info.dart';
import 'package:fluttea/core/constants/app/demo_credentials.dart';
import 'package:fluttea/core/constants/roles/user_roles.dart';
import 'package:fluttea/core/errors/failure.dart';
import 'package:fluttea/core/errors/result.dart';
import 'package:fluttea/features/auth/data/auth_api.dart';
import 'package:fluttea/features/auth/data/dto/login_challenge_dto.dart';
import 'package:fluttea/features/auth/data/dto/login_request_dto.dart';
import 'package:fluttea/features/auth/data/dto/login_response_dto.dart';
import 'package:fluttea/features/auth/data/dto/organization_dto.dart';
import 'package:fluttea/features/auth/data/dto/verify_otp_request_dto.dart';

/// Implementasi lokal sementara [AuthApi] tanpa panggilan jaringan.
/// OTP selalu "dikirim" ke email pengguna; kode yang diterima = [DemoCredentials.otpCode].
final class LocalAuthApi implements AuthApi {
  new();

  static const String kanwilJakartaId = 'kanwil-djbc-jakarta';

  // Challenge yang belum diverifikasi: challengeId → email.
  final Map<String, String> _pending = {};
  int _sequence = 0;

  @override
  Future<Result<List<OrganizationDto>>> organizations() async {
    return const Result.ok([
      OrganizationDto(
        id: kanwilJakartaId,
        name: AppInfo.organizationName,
        initials: AppInfo.organizationInitials,
      ),
    ]);
  }

  @override
  Future<Result<LoginChallengeDto>> login(LoginRequestDto request) async {
    final email = request.email.trim();
    if (email.isEmpty || !email.contains('@') || request.password.length < 6) {
      return const Result.err(AuthFailure(message: 'Email atau password tidak valid'));
    }
    if (request.organizationId != kanwilJakartaId) {
      return const Result.err(AuthFailure(message: 'Instansi tidak dikenal'));
    }

    final challengeId = 'local_challenge_${++_sequence}';
    _pending[challengeId] = email;
    return Result.ok(_challenge(challengeId, email));
  }

  @override
  Future<Result<LoginResponseDto>> verifyOtp(VerifyOtpRequestDto request) async {
    final email = _pending[request.challengeId];
    if (email == null) {
      return const Result.err(
        AuthFailure(message: 'Sesi verifikasi berakhir. Silakan login ulang.'),
      );
    }
    if (request.code != DemoCredentials.otpCode) {
      return const Result.err(AuthFailure(message: 'Kode verifikasi salah'));
    }
    _pending.remove(request.challengeId);

    final isDemo = email.toLowerCase() == DemoCredentials.email;
    final idSuffix = isDemo ? 'demo' : email.hashCode.abs().toString();
    return Result.ok(
      LoginResponseDto(
        token: 'local_token_$idSuffix',
        userId: 'local_user_$idSuffix',
        name: isDemo ? 'Demo User' : _displayNameFromEmail(email),
        email: email,
        role: isDemo ? UserRoles.admin : UserRoles.member,
      ),
    );
  }

  @override
  Future<Result<LoginChallengeDto>> resendOtp(String challengeId) async {
    final email = _pending[challengeId];
    if (email == null) {
      return const Result.err(
        AuthFailure(message: 'Sesi verifikasi berakhir. Silakan login ulang.'),
      );
    }
    return Result.ok(_challenge(challengeId, email));
  }

  @override
  Future<Result<void>> logout(String token) async => const Result.ok(null);

  static LoginChallengeDto _challenge(String challengeId, String email) => LoginChallengeDto(
    challengeId: challengeId,
    channel: 'email',
    maskedDestination: _maskEmail(email),
  );

  static String _maskEmail(String email) {
    final at = email.indexOf('@');
    final visible = at > 2 ? 2 : 1;
    return '${email.substring(0, visible)}***${email.substring(at)}';
  }

  String _displayNameFromEmail(String email) {
    final prefix = email.split('@').first.trim();
    if (prefix.isEmpty) return 'Local User';
    return prefix[0].toUpperCase() + prefix.substring(1);
  }
}
