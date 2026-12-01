abstract final class ApiPaths {
  static const String login = '/v1/auth/login';
  static const String verifyOtp = '/v1/auth/otp/verify';
  static const String resendOtp = '/v1/auth/otp/resend';
  static const String organizations = '/v1/auth/organizations';
  static const String logout = '/v1/auth/logout';
  static const String refreshToken = '/v1/auth/refresh';
  static const String profile = '/v1/users/me';
  static const String config = '/v1/app/config';
  static const String health = '/health';
}
