import 'package:fluttea/core/errors/result.dart';
import 'package:fluttea/features/auth/domain/models/organization.dart';
import 'package:fluttea/features/auth/state/auth_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Daftar instansi untuk dropdown login.
class OrganizationsNotifier extends AsyncNotifier<List<Organization>> {
  @override
  Future<List<Organization>> build() async {
    final result = await ref.read(authRepositoryProvider).organizations();
    return switch (result) {
      Ok(:final value) => value,
      Err(:final failure) => throw failure,
    };
  }
}

final organizationsProvider = AsyncNotifierProvider<OrganizationsNotifier, List<Organization>>(
  OrganizationsNotifier.new,
);

/// Pilihan pengguna; `null` = belum memilih (dipakai instansi pertama).
class SelectedOrganizationIdNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  String? get selectedId => state;

  set selectedId(String? id) => state = id;
}

final selectedOrganizationIdProvider = NotifierProvider<SelectedOrganizationIdNotifier, String?>(
  SelectedOrganizationIdNotifier.new,
);

final selectedOrganizationProvider = Provider<Organization?>((ref) {
  final organizations = ref.watch(organizationsProvider).value;
  if (organizations == null || organizations.isEmpty) return null;
  final selectedId = ref.watch(selectedOrganizationIdProvider);
  return organizations.firstWhere((o) => o.id == selectedId, orElse: () => organizations.first);
});
