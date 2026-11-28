import 'package:fluttea/core/theme/app_theme.dart';
import 'package:fluttea/core/widgets/stepper/app_stepper.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('AppStepper', () {
    Widget createSubject({required Widget child, ThemeData? theme}) {
      return MaterialApp(
        theme: theme ?? AppTheme.light(),
        home: Scaffold(body: SingleChildScrollView(child: child)),
      );
    }

    testWidgets('renders vertical steps with custom icons, statuses, and taps', (tester) async {
      int? tappedStep;

      await tester.pumpWidget(
        createSubject(
          child: AppStepper(
            onStepTapped: (index) => tappedStep = index,
            steps: const [
              AppStepItem(title: 'Langkah 1', subtitle: 'Berhasil', status: AppStepStatus.success),
              AppStepItem(
                title: 'Langkah 2',
                subtitle: 'Gagal validasi',
                status: AppStepStatus.failed,
                icon: Icons.warning_rounded,
              ),
              AppStepItem(title: 'Langkah 3', status: AppStepStatus.active),
            ],
          ),
        ),
      );

      expect(find.text('Langkah 1'), findsOneWidget);
      expect(find.text('Langkah 2'), findsOneWidget);
      expect(find.text('Langkah 3'), findsOneWidget);
      expect(find.byIcon(Icons.check_rounded), findsOneWidget);
      expect(find.byIcon(Icons.warning_rounded), findsOneWidget);

      await tester.tap(find.text('Langkah 2'));
      expect(tappedStep, equals(1));
    });

    testWidgets('renders horizontal layout with currentStep fallback in dark mode', (tester) async {
      await tester.pumpWidget(
        createSubject(
          theme: AppTheme.dark(),
          child: const AppStepper(
            direction: Axis.horizontal,
            currentStep: 1,
            steps: [
              AppStepItem(title: 'Draft'),
              AppStepItem(title: 'Review'),
              AppStepItem(title: 'Final'),
            ],
          ),
        ),
      );

      expect(find.text('Draft'), findsOneWidget);
      expect(find.text('Review'), findsOneWidget);
      expect(find.text('Final'), findsOneWidget);
      expect(find.byIcon(Icons.check_rounded), findsOneWidget);
    });
  });
}
