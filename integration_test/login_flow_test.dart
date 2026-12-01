import 'package:fluttea/app/app.dart';
import 'package:fluttea/app/flavor.dart';
import 'package:fluttea/app/providers.dart';
import 'package:fluttea/features/auth/state/auth_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';

import '../test/fixtures/fake_auth_api.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('full login and logout flow test', (tester) async {
    final env = AppEnv.of(AppFlavor.dev);
    final mockAuthApi = FakeAuthApi();
    final inMemoryStorage = InMemorySecureStorage();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appEnvProvider.overrideWithValue(env),
          authApiProvider.overrideWithValue(mockAuthApi),
          secureStorageProvider.overrideWithValue(inMemoryStorage),
        ],
        child: const App(),
      ),
    );

    // 1. Initial Splash -> Login Screen transition
    await tester.pumpAndSettle();
    expect(find.text('Selamat Datang'), findsOneWidget);
    expect(find.text('Masuk'), findsOneWidget);

    // 2. Fill demo credentials
    await tester.tap(find.text('Isi Kredensial Demo'));
    await tester.pumpAndSettle();
    expect(find.text('demo@fluttea.dev'), findsOneWidget);

    // 3. Submit Login Form → 2FA
    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle();
    expect(find.text('Verifikasi 2 Langkah'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, FakeAuthApi.validCode);
    await tester.pumpAndSettle();

    // 4. Verify Home Screen (Beranda EIS) loaded
    expect(find.text('Nilai Kinerja Organisasi (NKO)'), findsOneWidget);

    // 5. Navigate to Settings via Profil tab
    await tester.tap(find.byTooltip('Profil'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pengaturan Aplikasi'));
    await tester.pumpAndSettle();

    // 6. Verify Settings Screen
    expect(find.text('Pengaturan'), findsOneWidget);
    expect(find.text('demo@fluttea.dev'), findsOneWidget);

    // 7. Scroll and Logout
    await tester.drag(find.byType(ListView), const Offset(0, -300));
    await tester.pumpAndSettle();

    final logoutButton = find.text('Keluar');
    expect(logoutButton, findsOneWidget);
    await tester.tap(logoutButton);
    await tester.pumpAndSettle();

    // 8. Verify redirected back to Login Screen
    expect(find.text('Selamat Datang'), findsOneWidget);
    expect(find.text('Masuk'), findsOneWidget);
  });
}
