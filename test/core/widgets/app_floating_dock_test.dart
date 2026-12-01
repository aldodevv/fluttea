import 'package:fluttea/core/theme/app_theme.dart';
import 'package:fluttea/core/widgets/navigation/app_bottom_nav_style.dart';
import 'package:fluttea/core/widgets/navigation/app_floating_dock.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const items = [
    AppBottomNavItem(label: 'Beranda', icon: Icons.grid_view_outlined),
    AppBottomNavItem(label: 'IKU', icon: Icons.bar_chart_outlined),
    AppBottomNavItem(label: 'Profil', icon: Icons.person_outline_rounded),
  ];

  Widget host({required ThemeData theme}) {
    var index = 0;
    return MaterialApp(
      theme: theme,
      home: StatefulBuilder(
        builder: (context, setState) => Scaffold(
          body: Text('Tab $index'),
          bottomNavigationBar: AppFloatingDock(
            items: items,
            currentIndex: index,
            onTap: (i) => setState(() => index = i),
          ),
        ),
      ),
    );
  }

  group('AppFloatingDock', () {
    testWidgets('shows label only for the active tab and switches on tap', (tester) async {
      await tester.pumpWidget(host(theme: AppTheme.light()));

      expect(find.text('Beranda'), findsOneWidget);
      expect(find.text('IKU'), findsNothing);
      expect(find.text('Tab 0'), findsOneWidget);

      await tester.tap(find.byTooltip('IKU'));
      await tester.pumpAndSettle();

      expect(find.text('Tab 1'), findsOneWidget);
      expect(find.text('IKU'), findsOneWidget);
      expect(find.text('Beranda'), findsNothing);
    });

    testWidgets('exposes selected state to accessibility', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(host(theme: AppTheme.dark()));

      expect(
        tester.getSemantics(find.bySemanticsLabel('Beranda')),
        matchesSemantics(
          label: 'Beranda',
          isButton: true,
          isSelected: true,
          hasSelectedState: true,
        ),
      );
      expect(
        tester.getSemantics(find.bySemanticsLabel('Profil')),
        matchesSemantics(label: 'Profil', isButton: true, hasSelectedState: true),
      );
      handle.dispose();
    });

    testWidgets('tabs meet the 48dp touch target guideline', (tester) async {
      await tester.pumpWidget(host(theme: AppTheme.light()));
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    });
  });
}
