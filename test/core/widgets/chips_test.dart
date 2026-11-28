import 'package:fluttea/core/theme/app_theme.dart';
import 'package:fluttea/core/widgets/chips/app_chip.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('AppChip', () {
    Widget createSubject({required Widget child, ThemeData? theme}) {
      return MaterialApp(
        theme: theme ?? AppTheme.light(),
        home: Scaffold(body: Center(child: child)),
      );
    }

    testWidgets('renders all 5 tones in light and dark themes', (tester) async {
      for (final theme in [AppTheme.light(), AppTheme.dark()]) {
        await tester.pumpWidget(
          createSubject(
            theme: theme,
            child: Wrap(
              children: AppChipTone.values
                  .map((tone) => AppChip(text: tone.name, tone: tone))
                  .toList(),
            ),
          ),
        );

        for (final tone in AppChipTone.values) {
          expect(find.text(tone.name), findsOneWidget);
        }
      }
    });

    testWidgets('supports tap, delete, variants, and custom style override', (tester) async {
      var tapped = false;
      var deleted = false;

      await tester.pumpWidget(
        createSubject(
          child: AppChip(
            text: 'Custom Chip',
            tone: AppChipTone.blue,
            variant: AppChipVariant.outlined,
            size: AppChipSize.large,
            onTap: () => tapped = true,
            onDeleted: () => deleted = true,
            style: const AppChipStyle(borderRadius: 8),
          ),
        ),
      );

      await tester.tap(find.text('Custom Chip'));
      expect(tapped, isTrue);

      await tester.tap(find.byIcon(Icons.close_rounded));
      expect(deleted, isTrue);
    });
  });
}
