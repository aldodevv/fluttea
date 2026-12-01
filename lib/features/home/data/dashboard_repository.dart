import 'package:fluttea/core/errors/result.dart';
import 'package:fluttea/features/home/domain/models/dashboard_summary.dart';

abstract interface class DashboardRepository {
  Future<Result<DashboardSummary>> getSummary();
}
