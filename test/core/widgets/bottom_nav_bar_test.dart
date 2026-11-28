import 'package:fluttea/core/theme/app_theme.dart';
import 'package:fluttea/core/widgets/navigation/app_bottom_nav_bar.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('AppBottomNavBar', () {
    testWidgets('renders 5 items with center floating button and triggers onTap', (tester) async {
      var selectedIndex = 0;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: StatefulBuilder(
            builder: (context, setState) {
              return Scaffold(
                body: Center(child: Text('Tab $selectedIndex')),
                bottomNavigationBar: AppBottomNavBar(
                  currentIndex: selectedIndex,
                  centerIndex: 2,
                  onTap: (index) => setState(() => selectedIndex = index),
                  items: const [
                    AppBottomNavItem(label: 'Beranda', icon: Icons.home_outlined),
                    AppBottomNavItem(label: 'IKU', icon: Icons.bar_chart_outlined),
                    AppBottomNavItem(label: 'Unit', icon: Icons.apartment_outlined),
                    AppBottomNavItem(label: 'Agenda', icon: Icons.event_note_outlined),
                    AppBottomNavItem(label: 'Akun', icon: Icons.person_outline_rounded),
                  ],
                ),
              );
            },
          ),
        ),
      );

      expect(find.text('Beranda'), findsOneWidget);
      expect(find.text('IKU'), findsOneWidget);
      expect(find.text('Unit'), findsOneWidget);
      expect(find.text('Agenda'), findsOneWidget);
      expect(find.text('Akun'), findsOneWidget);

      await tester.tap(find.text('IKU'));
      await tester.pumpAndSettle();
      expect(find.text('Tab 1'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.apartment_outlined));
      await tester.pumpAndSettle();
      expect(find.text('Tab 2'), findsOneWidget);

      await tester.tap(find.text('Akun'));
      await tester.pumpAndSettle();
      expect(find.text('Tab 4'), findsOneWidget);
    });

    testWidgets('keeps center floating button horizontally aligned under asymmetric safe area', (
      tester,
    ) async {
      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(
            size: Size(430, 800),
            padding: EdgeInsets.only(right: 64, bottom: 20),
          ),
          child: MaterialApp(
            theme: AppTheme.light(),
            home: Scaffold(
              body: const SizedBox.shrink(),
              bottomNavigationBar: AppBottomNavBar(
                currentIndex: 0,
                centerIndex: 2,
                onTap: (_) {},
                items: const [
                  AppBottomNavItem(label: 'Beranda', icon: Icons.home_outlined),
                  AppBottomNavItem(label: 'IKU', icon: Icons.bar_chart_outlined),
                  AppBottomNavItem(label: 'Unit', icon: Icons.apartment_outlined),
                  AppBottomNavItem(label: 'Agenda', icon: Icons.event_note_outlined),
                  AppBottomNavItem(label: 'Akun', icon: Icons.person_outline_rounded),
                ],
              ),
            ),
          ),
        ),
      );

      final fabCenter = tester.getCenter(find.byIcon(Icons.apartment_outlined));
      final labelCenter = tester.getCenter(find.text('Unit'));
      expect(fabCenter.dx, closeTo(labelCenter.dx, 0.5));
    });
  });
}
