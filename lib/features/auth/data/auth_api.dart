import 'package:fluttea/core/constants/api/api_paths.dart';
import 'package:fluttea/core/errors/result.dart';
import 'package:fluttea/core/network/api_client.dart';
import 'package:fluttea/features/auth/data/dto/login_challenge_dto.dart';
import 'package:fluttea/features/auth/data/dto/login_request_dto.dart';
import 'package:fluttea/features/auth/data/dto/login_response_dto.dart';
import 'package:fluttea/features/auth/data/dto/organization_dto.dart';
import 'package:fluttea/features/auth/data/dto/verify_otp_request_dto.dart';

/// Login dua tahap: [login] memvalidasi password dan mengirim OTP,
/// [verifyOtp] menukar kode dengan token sesi.
abstract interface class AuthApi {
  Future<Result<List<OrganizationDto>>> organizations();
  Future<Result<LoginChallengeDto>> login(LoginRequestDto request);
  Future<Result<LoginResponseDto>> verifyOtp(VerifyOtpRequestDto request);
  Future<Result<LoginChallengeDto>> resendOtp(String challengeId);
  Future<Result<void>> logout(String token);
}

final class AuthApiImpl implements AuthApi {
  const new(this._client);

  final ApiClient _client;

  @override
  Future<Result<List<OrganizationDto>>> organizations() async {
    return await _client.request<List<OrganizationDto>>(
      HttpMethod.get,
      ApiPaths.organizations,
      fromJson: (json) => (json as List<Object?>)
          .map((e) => OrganizationDto.fromJson(e! as Map<String, dynamic>))
          .toList(),
    );
  }

  @override
  Future<Result<LoginChallengeDto>> login(LoginRequestDto request) async {
    return await _client.request<LoginChallengeDto>(
      HttpMethod.post,
      '/auth/login',
      data: request.toJson(),
      fromJson: (json) => LoginChallengeDto.fromJson(json as Map<String, dynamic>),
    );
  }

  @override
  Future<Result<LoginResponseDto>> verifyOtp(VerifyOtpRequestDto request) async {
    return await _client.request<LoginResponseDto>(
      HttpMethod.post,
      ApiPaths.verifyOtp,
      data: request.toJson(),
      fromJson: (json) => LoginResponseDto.fromJson(json as Map<String, dynamic>),
    );
  }

  @override
  Future<Result<LoginChallengeDto>> resendOtp(String challengeId) async {
    return await _client.request<LoginChallengeDto>(
      HttpMethod.post,
      ApiPaths.resendOtp,
      data: <String, dynamic>{'challengeId': challengeId},
      fromJson: (json) => LoginChallengeDto.fromJson(json as Map<String, dynamic>),
    );
  }

  @override
  Future<Result<void>> logout(String token) async {
    return await _client.request<void>(
      HttpMethod.post,
      '/auth/logout',
      headers: <String, dynamic>{'Authorization': 'Bearer $token'},
    );
  }
}
