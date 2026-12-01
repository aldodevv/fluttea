import 'package:fluttea/core/constants/app/app_info.dart';
import 'package:fluttea/core/constants/app/day_periods.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:fluttea/core/theme/theme_toggle_action.dart';
import 'package:fluttea/core/widgets/feedback/app_snackbar.dart';
import 'package:fluttea/core/widgets/layout/app_scaffold.dart';
import 'package:fluttea/core/widgets/media/app_brand_avatar.dart';
import 'package:fluttea/core/widgets/navigation/app_bottom_nav_style.dart';
import 'package:fluttea/core/widgets/navigation/app_floating_dock.dart';
import 'package:fluttea/core/widgets/navigation/app_top_bar.dart';
import 'package:fluttea/features/home/presentation/widgets/agenda_tab.dart';
import 'package:fluttea/features/home/presentation/widgets/akun_tab.dart';
import 'package:fluttea/features/home/presentation/widgets/beranda_tab.dart';
import 'package:fluttea/features/home/presentation/widgets/iku_tab.dart';
import 'package:fluttea/features/home/presentation/widgets/unit_tab.dart';
import 'package:fluttea/features/home/state/dashboard_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  static const _ikuIndex = 1;

  int _currentIndex = 0;

  void _select(int index) => setState(() => _currentIndex = index);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hasAlerts =
        ref.watch(dashboardNotifierProvider).value?.attentionItems.isNotEmpty ?? false;

    final navItems = [
      AppBottomNavItem(
        label: l10n.navBeranda,
        icon: Icons.grid_view_outlined,
        activeIcon: Icons.grid_view_rounded,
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
        icon: Icons.calendar_today_outlined,
        activeIcon: Icons.calendar_today_rounded,
      ),
      AppBottomNavItem(
        label: l10n.navAkun,
        icon: Icons.person_outline_rounded,
        activeIcon: Icons.person_rounded,
      ),
    ];

    final titles = [
      _greeting(context, DateTime.now()),
      l10n.homeTitleIku,
      l10n.homeTitleUnit,
      l10n.homeTitleAgenda,
      l10n.homeTitleAkun,
    ];

    return AppScaffold(
      appBar: AppTopBar(
        leading: const AppBrandAvatar(),
        eyebrow: AppInfo.organizationName,
        title: titles[_currentIndex],
        actions: [
          themeToggleAction(context, ref),
          AppIconPillAction(
            icon: Icons.notifications_none_rounded,
            tooltip: l10n.notificationsTooltip,
            showDot: hasAlerts,
            onPressed: () => AppSnackbar.show(context, l10n.notificationsEmpty),
          ),
        ],
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: [
          BerandaTab(onOpenIku: () => _select(_ikuIndex)),
          const IkuTab(),
          const UnitTab(),
          const AgendaTab(),
          const AkunTab(),
        ],
      ),
      bottomNavigationBar: AppFloatingDock(
        items: navItems,
        currentIndex: _currentIndex,
        onTap: _select,
      ),
    );
  }

  static String _greeting(BuildContext context, DateTime now) {
    final l10n = context.l10n;
    final hour = now.hour;
    if (hour >= DayPeriods.night || hour < DayPeriods.morning) return l10n.greetingNight;
    if (hour >= DayPeriods.evening) return l10n.greetingEvening;
    if (hour >= DayPeriods.afternoon) return l10n.greetingAfternoon;
    return l10n.greetingMorning;
  }
}
