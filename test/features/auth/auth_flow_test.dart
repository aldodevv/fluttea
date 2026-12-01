import 'package:fluttea/app/flavor.dart';
import 'package:fluttea/app/providers.dart';
import 'package:fluttea/core/constants/app/demo_credentials.dart';
import 'package:fluttea/core/errors/failure.dart';
import 'package:fluttea/core/errors/result.dart';
import 'package:fluttea/core/state/session_state_provider.dart';
import 'package:fluttea/features/auth/data/auth_repository.dart';
import 'package:fluttea/features/auth/data/local_auth_api.dart';
import 'package:fluttea/features/auth/domain/models/login_challenge.dart';
import 'package:fluttea/features/auth/domain/models/organization.dart';
import 'package:fluttea/features/auth/domain/models/user.dart';
import 'package:fluttea/features/auth/presentation/screens/login_screen.dart';
import 'package:fluttea/features/auth/presentation/widgets/login_form.dart';
import 'package:fluttea/features/auth/state/auth_notifier.dart';
import 'package:fluttea/features/auth/state/login_challenge_notifier.dart';
import 'package:fluttea/features/auth/state/organization_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../fixtures/fake_auth_api.dart';

void main() {
  group('AuthRepository', () {
    late FakeAuthApi fakeApi;
    late InMemorySecureStorage fakeStorage;
    late AuthRepository repository;

    setUp(() {
      fakeApi = FakeAuthApi();
      fakeStorage = InMemorySecureStorage();
      repository = AuthRepositoryImpl(fakeApi, fakeStorage);
    });

    test('login returns OTP challenge, sends organization, and stores nothing', () async {
      final result = await repository.login(
        email: 'dev@fluttea.com',
        password: 'password123',
        organizationId: FakeAuthApi.organizationId,
      );

      expect(result, isA<Ok<LoginChallenge>>());
      final challenge = (result as Ok<LoginChallenge>).value;
      expect(challenge.challengeId, FakeAuthApi.challengeId);
      expect(challenge.channel, OtpChannel.email);
      expect(challenge.maskedDestination, 'de***@fluttea.dev');
      expect(challenge.resendAfter, const Duration(seconds: 30));
      expect(fakeApi.lastLoginRequest?.organizationId, FakeAuthApi.organizationId);

      expect(await fakeStorage.read('auth_token'), isNull);
    });

    test('login error returns Failure', () async {
      fakeApi.shouldSucceed = false;
      final result = await repository.login(
        email: 'dev@fluttea.com',
        password: 'wrong',
        organizationId: FakeAuthApi.organizationId,
      );

      expect(result, isA<Err<LoginChallenge>>());
      expect((result as Err<LoginChallenge>).failure, isA<AuthFailure>());
    });

    test('verifyOtp with valid code stores credentials and returns User', () async {
      final result = await repository.verifyOtp(
        challengeId: FakeAuthApi.challengeId,
        code: FakeAuthApi.validCode,
      );

      expect(result, isA<Ok<User>>());
      final user = (result as Ok<User>).value;
      expect(user.id, 'usr_456');
      expect(user.role, 'admin');
      expect(await fakeStorage.read('auth_token'), 'token_mock_123');
      expect(await fakeStorage.read('auth_user_id'), 'usr_456');
    });

    test('verifyOtp with wrong code does not persist credentials', () async {
      final result = await repository.verifyOtp(
        challengeId: FakeAuthApi.challengeId,
        code: '000000',
      );

      expect(result, isA<Err<User>>());
      expect(await fakeStorage.read('auth_token'), isNull);
    });

    test('organizations maps DTOs to domain', () async {
      final result = await repository.organizations();
      final organizations = (result as Ok<List<Organization>>).value;
      expect(organizations.single.name, 'Kanwil DJBC Jakarta');
    });

    test('logout clears secure storage and notifies API', () async {
      await fakeStorage.write('auth_token', 'token_active');
      await fakeStorage.write('auth_user_id', 'usr_active');

      final result = await repository.logout();
      expect(result, isA<Ok<void>>());
      expect(await fakeStorage.read('auth_token'), isNull);
      expect(await fakeStorage.read('auth_user_id'), isNull);
      expect(fakeApi.lastTokenLoggedOut, 'token_active');
    });

    test('restoreSession restores User when token & userId exist', () async {
      await fakeStorage.write('auth_token', 'tok_restored');
      await fakeStorage.write('auth_user_id', 'usr_restored');
      await fakeStorage.write('auth_user_name', 'Restored User');
      await fakeStorage.write('auth_user_email', 'restored@fluttea.dev');

      final result = await repository.restoreSession();
      final user = (result as Ok<User?>).value;
      expect(user!.id, 'usr_restored');
      expect(user.name, 'Restored User');
    });

    test('restoreSession returns null when storage is empty', () async {
      final result = await repository.restoreSession();
      expect((result as Ok<User?>).value, isNull);
    });
  });

  group('AuthNotifier two-step login', () {
    late FakeAuthApi fakeApi;
    late InMemorySecureStorage fakeStorage;
    late ProviderContainer container;

    setUp(() {
      fakeApi = FakeAuthApi();
      fakeStorage = InMemorySecureStorage();
      container = ProviderContainer(
        overrides: [
          authApiProvider.overrideWithValue(fakeApi),
          secureStorageProvider.overrideWithValue(fakeStorage),
        ],
      );
      addTearDown(container.dispose);
    });

    Future<bool> loginStep() => container
        .read(authNotifierProvider.notifier)
        .login(
          email: 'dev@fluttea.dev',
          password: 'password123',
          organizationId: FakeAuthApi.organizationId,
        );

    test('password step keeps session unauthenticated until OTP is verified', () async {
      expect(await loginStep(), isTrue);
      expect(container.read(loginChallengeProvider), isNotNull);
      expect(container.read(sessionProvider).isAuthenticated, isFalse);

      final notifier = container.read(authNotifierProvider.notifier);
      expect(await notifier.verifyOtp(FakeAuthApi.validCode), isTrue);

      expect(container.read(loginChallengeProvider), isNull);
      final session = container.read(sessionProvider) as AuthenticatedSession;
      expect(session.userId, 'usr_456');

      await notifier.logout();
      expect(container.read(sessionProvider).isAuthenticated, isFalse);
    });

    test('wrong OTP keeps challenge and exposes failure', () async {
      await loginStep();
      final ok = await container.read(authNotifierProvider.notifier).verifyOtp('111111');

      expect(ok, isFalse);
      expect(container.read(sessionProvider).isAuthenticated, isFalse);
      expect(container.read(loginChallengeProvider), isNotNull);
      expect(container.read(authNotifierProvider).error, isA<AuthFailure>());
    });

    test('verifyOtp without a challenge is rejected', () async {
      final ok = await container.read(authNotifierProvider.notifier).verifyOtp('654321');
      expect(ok, isFalse);
    });

    test('resendOtp refreshes the challenge', () async {
      await loginStep();
      final ok = await container.read(authNotifierProvider.notifier).resendOtp();

      expect(ok, isTrue);
      expect(fakeApi.resendCount, 1);
      expect(container.read(loginChallengeProvider)?.resendAfter, const Duration(seconds: 60));
    });

    test('cancelChallenge discards the pending OTP step', () async {
      await loginStep();
      container.read(authNotifierProvider.notifier).cancelChallenge();
      expect(container.read(loginChallengeProvider), isNull);
    });

    test('selected organization defaults to the first one', () async {
      await container.read(organizationsProvider.future);
      expect(container.read(selectedOrganizationProvider)?.id, FakeAuthApi.organizationId);
    });
  });

  test('default LocalAuthApi completes login with the demo OTP', () async {
    final container = ProviderContainer(
      overrides: [secureStorageProvider.overrideWithValue(InMemorySecureStorage())],
    );
    addTearDown(container.dispose);
    expect(container.read(authApiProvider), isA<LocalAuthApi>());

    final organization = (await container.read(organizationsProvider.future)).single;
    final notifier = container.read(authNotifierProvider.notifier);
    expect(
      await notifier.login(
        email: DemoCredentials.email,
        password: DemoCredentials.password,
        organizationId: organization.id,
      ),
      isTrue,
    );
    expect(container.read(loginChallengeProvider)?.maskedDestination, 'de***@fluttea.dev');
    expect(await notifier.verifyOtp('000000'), isFalse);
    expect(await notifier.verifyOtp(DemoCredentials.otpCode), isTrue);
    expect(container.read(sessionProvider).isAuthenticated, isTrue);
  });

  group('LoginForm & LoginScreen UI', () {
    Widget host(Widget child) => ProviderScope(
      overrides: [authApiProvider.overrideWithValue(FakeAuthApi())],
      child: MaterialApp(home: child),
    );

    testWidgets('validation prevents submit on empty fields', (tester) async {
      await tester.pumpWidget(host(const Scaffold(body: LoginForm())));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Masuk'));
      await tester.pumpAndSettle();

      expect(find.text('Email tidak boleh kosong'), findsOneWidget);
      expect(find.text('Password tidak boleh kosong'), findsOneWidget);
    });

    testWidgets('tap Isi Kredensial Demo fills valid credentials', (tester) async {
      await tester.pumpWidget(host(const Scaffold(body: LoginForm())));

      await tester.tap(find.text('Isi Kredensial Demo'));
      await tester.pumpAndSettle();

      expect(find.text('demo@fluttea.dev'), findsOneWidget);
    });

    testWidgets('LoginScreen shows organization dropdown and DevTools shortcut in dev', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            appEnvProvider.overrideWithValue(AppEnv.of(AppFlavor.dev)),
            authApiProvider.overrideWithValue(FakeAuthApi()),
          ],
          child: const MaterialApp(home: LoginScreen()),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Selamat Datang'), findsOneWidget);
      expect(find.text('Buka DevTools Langsung'), findsOneWidget);
      expect(find.text('KANWIL DJBC JAKARTA'), findsOneWidget);

      await tester.tap(find.text('KANWIL DJBC JAKARTA'));
      await tester.pumpAndSettle();

      expect(find.text('Pilih Instansi'), findsOneWidget);
      await tester.tap(find.text('Kanwil DJBC Jakarta'));
      await tester.pumpAndSettle();
      expect(find.text('Pilih Instansi'), findsNothing);
    });
  });
}
