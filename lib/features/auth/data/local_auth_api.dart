import 'package:fluttea/core/constants/app/demo_credentials.dart';
import 'package:fluttea/core/constants/roles/user_roles.dart';
import 'package:fluttea/core/errors/failure.dart';
import 'package:fluttea/core/errors/result.dart';
import 'package:fluttea/features/auth/data/auth_api.dart';
import 'package:fluttea/features/auth/data/dto/login_request_dto.dart';
import 'package:fluttea/features/auth/data/dto/login_response_dto.dart';

/// Implementasi lokal sementara [AuthApi] tanpa panggilan jaringan.
final class LocalAuthApi implements AuthApi {
  const new();

  @override
  Future<Result<LoginResponseDto>> login(LoginRequestDto request) async {
    final email = request.email.trim();
    if (email.isEmpty || !email.contains('@') || request.password.length < 6) {
      return const Result.err(AuthFailure(message: 'Email atau password tidak valid'));
    }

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
  Future<Result<void>> logout(String token) async => const Result.ok(null);

  String _displayNameFromEmail(String email) {
    final prefix = email.split('@').first.trim();
    if (prefix.isEmpty) return 'Local User';
    return prefix[0].toUpperCase() + prefix.substring(1);
  }
}
