import 'package:fluttea/app/providers.dart';
import 'package:fluttea/app/router/routes.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:fluttea/core/widgets/layout/app_scaffold.dart';
import 'package:fluttea/core/widgets/navigation/app_bottom_nav_bar.dart';
import 'package:fluttea/features/home/presentation/widgets/agenda_tab.dart';
import 'package:fluttea/features/home/presentation/widgets/akun_tab.dart';
import 'package:fluttea/features/home/presentation/widgets/beranda_tab.dart';
import 'package:fluttea/features/home/presentation/widgets/iku_tab.dart';
import 'package:fluttea/features/home/presentation/widgets/unit_tab.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _currentIndex = 0;

  static const _tabs = <Widget>[BerandaTab(), IkuTab(), UnitTab(), AgendaTab(), AkunTab()];

  @override
  Widget build(BuildContext context) {
    final env = ref.watch(appEnvProvider);
    final l10n = context.l10n;

    final navItems = [
      AppBottomNavItem(
        label: l10n.navBeranda,
        icon: Icons.home_outlined,
        activeIcon: Icons.home_rounded,
      ),
      AppBottomNavItem(
        label: l10n.navIku,
        icon: Icons.bar_chart_outlined,
        activeIcon: Icons.bar_chart_rounded,
      ),
      AppBottomNavItem(
        label: l10n.navUnit,
        icon: Icons.apartment_outlined,
        activeIcon: Icons.apartment_rounded,
      ),
      AppBottomNavItem(
        label: l10n.navAgenda,
        icon: Icons.event_note_outlined,
        activeIcon: Icons.event_note_rounded,
      ),
      AppBottomNavItem(
        label: l10n.navAkun,
        icon: Icons.person_outline_rounded,
        activeIcon: Icons.person_rounded,
      ),
    ];

    final appBarTitle = _currentIndex == 0 ? env.name : navItems[_currentIndex].label;

    return AppScaffold(
      appBar: AppBar(
        title: Text(appBarTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            tooltip: l10n.homeSettingsTooltip,
            onPressed: () => context.push(AppRoutes.settings),
          ),
        ],
      ),
      body: IndexedStack(index: _currentIndex, children: _tabs),
      bottomNavigationBar: AppBottomNavBar(
        items: navItems,
        currentIndex: _currentIndex,
        centerIndex: 2,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}
