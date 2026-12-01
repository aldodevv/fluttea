import 'package:flutter/foundation.dart';

/// Instansi tempat pengguna login (Kanwil, KPPBC, dst.).
@immutable
final class Organization {
  const new({required this.id, required this.name, required this.initials});

  final String id;
  final String name;

  /// Singkatan pada avatar, mis. `KW`.
  final String initials;

  @override
  bool operator ==(Object other) => other is Organization && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
