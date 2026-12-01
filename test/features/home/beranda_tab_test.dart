import 'package:fluttea/core/errors/failure.dart';
import 'package:fluttea/core/errors/result.dart';
import 'package:fluttea/core/l10n/app_localizations.dart';
import 'package:fluttea/core/theme/app_theme.dart';
import 'package:fluttea/features/home/data/dashboard_repository.dart';
import 'package:fluttea/features/home/data/local_dashboard_repository.dart';
import 'package:fluttea/features/home/domain/models/dashboard_summary.dart';
import 'package:fluttea/features/home/presentation/widgets/beranda_tab.dart';
import 'package:fluttea/features/home/state/dashboard_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

final class _FlakyRepository implements DashboardRepository {
  int calls = 0;

  @override
  Future<Result<DashboardSummary>> getSummary() async {
    calls++;
    if (calls == 1) return const Result.err(NetworkFailure());
    return await const LocalDashboardRepository(latency: Duration.zero).getSummary();
  }
}

Widget _host(DashboardRepository repository, {VoidCallback? onOpenIku}) {
  return ProviderScope(
    // Auto-retry Riverpod dimatikan agar state error & tombol retry manual bisa diuji.
    retry: (_, _) => null,
    overrides: [dashboardRepositoryProvider.overrideWithValue(repository)],
    child: MaterialApp(
      theme: AppTheme.light(),
      locale: const Locale('id'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizationsDelegates.delegates,
      home: Scaffold(body: BerandaTab(onOpenIku: onOpenIku)),
    ),
  );
}

void main() {
  group('BerandaTab', () {
    testWidgets('renders NKO, KPI tiles and leadership attention from repository', (tester) async {
      await tester.pumpWidget(_host(const LocalDashboardRepository()));
      await tester.pumpAndSettle();

      expect(find.text('119,22'), findsOneWidget);
      expect(find.text('+3,11 vs 2025'), findsOneWidget);
      expect(find.text('Konsolidasi 24 Sep 2026 · 14:15 WIB'), findsOneWidget);
      expect(find.text('Kinerja Kunci Triwulan III'), findsOneWidget);
      expect(find.text('IKU Tercapai'), findsOneWidget);

      await tester.scrollUntilVisible(find.text('Telaah Data'), 200);
      expect(find.text('Perhatian Khusus Pimpinan'), findsOneWidget);
      expect(find.text('Ditarik oleh KI — menunggu verifikasi ulang'), findsOneWidget);
    });

    testWidgets('tapping a month bar shows that month note', (tester) async {
      await tester.pumpWidget(_host(const LocalDashboardRepository(latency: Duration.zero)));
      await tester.pumpAndSettle();

      expect(find.text('Konsolidasi berjalan KI (14/21 terverifikasi)'), findsOneWidget);

      await tester.tap(find.bySemanticsLabel('Jun 117,20'));
      await tester.pumpAndSettle();

      expect(find.text('Penutupan Semester I — 100% IKU hijau'), findsOneWidget);
    });

    testWidgets('NKO Detail button asks the shell to open the IKU tab', (tester) async {
      var opened = 0;
      await tester.pumpWidget(
        _host(const LocalDashboardRepository(latency: Duration.zero), onOpenIku: () => opened++),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Detail'));
      expect(opened, 1);
    });

    testWidgets('shows error with retry, then loads data on retry', (tester) async {
      final repository = _FlakyRepository();
      await tester.pumpWidget(_host(repository));
      await tester.pumpAndSettle();

      expect(find.text(const NetworkFailure().message), findsOneWidget);

      await tester.tap(find.text('Coba Lagi'));
      await tester.pumpAndSettle();

      expect(repository.calls, 2);
      expect(find.text('119,22'), findsOneWidget);
    });
  });
}
