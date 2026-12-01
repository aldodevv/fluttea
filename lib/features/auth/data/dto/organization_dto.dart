import 'package:fluttea/features/auth/domain/models/organization.dart';
import 'package:flutter/foundation.dart';

@immutable
final class OrganizationDto {
  const new({required this.id, required this.name, required this.initials});

  factory fromJson(Map<String, dynamic> json) => OrganizationDto(
    id: (json['id'] ?? '') as String,
    name: (json['name'] ?? '') as String,
    initials: (json['initials'] ?? json['code'] ?? '') as String,
  );

  final String id;
  final String name;
  final String initials;

  Organization toDomain() => Organization(id: id, name: name, initials: initials);
}
