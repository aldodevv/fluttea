import 'dart:async';

import 'package:fluttea/app/providers.dart';
import 'package:fluttea/core/constants/ui/icon_sizes.dart';
import 'package:fluttea/core/devtools/tabs/env_tab.dart';
import 'package:fluttea/core/devtools/tabs/log_tab.dart';
import 'package:fluttea/core/devtools/tabs/network_tab.dart';
import 'package:fluttea/core/devtools/tabs/security_tab.dart';
import 'package:fluttea/core/devtools/tabs/state_tab.dart';
import 'package:fluttea/core/devtools/tabs/storage_tab.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:fluttea/core/theme/theme_mode_provider.dart';
import 'package:fluttea/core/widgets/layout/app_scaffold.dart';
import 'package:fluttea/core/widgets/states/empty_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class DevToolsScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final env = ref.watch(appEnvProvider);
    final themeMode = ref.watch(themeModeProvider);
    final l10n = context.l10n;

    if (!env.devToolsEnabled) {
      return AppScaffold(
        body: EmptyView(title: l10n.devToolsDisabledTitle, message: l10n.devToolsDisabledMessage),
      );
    }

    final isDark =
        themeMode == ThemeMode.dark || (themeMode == ThemeMode.system && context.isDarkMode);

    final tabs = [
      Tab(
        text: l10n.devToolsTabEnv,
        icon: const Icon(Icons.tune, size: IconSizes.sm + 4),
      ),
      Tab(
        text: l10n.devToolsTabNetwork,
        icon: const Icon(Icons.http, size: IconSizes.sm + 4),
      ),
      Tab(
        text: l10n.devToolsTabStorage,
        icon: const Icon(Icons.storage, size: IconSizes.sm + 4),
      ),
      Tab(
        text: l10n.devToolsTabLog,
        icon: const Icon(Icons.article_outlined, size: IconSizes.sm + 4),
      ),
      Tab(
        text: l10n.devToolsTabSecurity,
        icon: const Icon(Icons.shield_outlined, size: IconSizes.sm + 4),
      ),
      Tab(
        text: l10n.devToolsTabState,
        icon: const Icon(Icons.alt_route, size: IconSizes.sm + 4),
      ),
    ];

    return DefaultTabController(
      length: tabs.length,
      child: AppScaffold(
        appBar: AppBar(
          title: Text(l10n.devToolsTitle),
          actions: [
            IconButton(
              key: const Key('devtools_theme_toggle_button'),
              tooltip: isDark ? 'Switch to Light Theme' : 'Switch to Dark Theme',
              icon: Icon(isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded),
              onPressed: () {
                final platformBrightness = MediaQuery.platformBrightnessOf(context);
                unawaited(
                  ref
                      .read(themeModeProvider.notifier)
                      .toggleDarkLight(platformBrightness: platformBrightness),
                );
              },
            ),
          ],
          bottom: TabBar(isScrollable: true, tabAlignment: TabAlignment.start, tabs: tabs),
        ),
        body: const TabBarView(
          children: [EnvTab(), NetworkTab(), StorageTab(), LogTab(), SecurityTab(), StateTab()],
        ),
      ),
    );
  }
}
