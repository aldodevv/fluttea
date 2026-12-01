import 'package:flutter/foundation.dart';

@immutable
final class LoginRequestDto {
  const new({required this.email, required this.password, required this.organizationId});

  final String email;
  final String password;
  final String organizationId;

  Map<String, dynamic> toJson() => <String, dynamic>{
    'email': email,
    'password': password,
    'organizationId': organizationId,
  };
}
