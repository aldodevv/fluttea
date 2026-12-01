import 'package:fluttea/core/errors/result.dart';
import 'package:fluttea/features/home/data/dashboard_repository.dart';
import 'package:fluttea/features/home/data/local_dashboard_repository.dart';
import 'package:fluttea/features/home/domain/models/dashboard_summary.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Sementara memakai data dummy; ganti ke implementasi remote saat endpoint EIS siap.
final dashboardRepositoryProvider = Provider<DashboardRepository>(
  (ref) => const LocalDashboardRepository(),
);

class DashboardNotifier extends AsyncNotifier<DashboardSummary> {
  @override
  Future<DashboardSummary> build() => _fetch();

  Future<void> refresh() async {
    state = await AsyncValue.guard(_fetch);
  }

  Future<DashboardSummary> _fetch() async {
    final result = await ref.read(dashboardRepositoryProvider).getSummary();
    return switch (result) {
      Ok(:final value) => value,
      Err(:final failure) => throw failure,
    };
  }
}

final dashboardNotifierProvider = AsyncNotifierProvider<DashboardNotifier, DashboardSummary>(
  DashboardNotifier.new,
);
