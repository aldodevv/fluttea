import 'dart:async';

import 'package:fluttea/core/extensions/context_x.dart';
import 'package:fluttea/core/theme/theme_mode_provider.dart';
import 'package:fluttea/core/widgets/buttons/app_icon_pill_action.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Tombol Light/Dark untuk `AppIconPillGroup`: ikon matahari saat gelap, bulan saat terang.
AppIconPillAction themeToggleAction(BuildContext context, WidgetRef ref) {
  final isDark = context.isDarkMode;
  return AppIconPillAction(
    icon: isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
    tooltip: isDark ? context.l10n.themeSwitchToLight : context.l10n.themeSwitchToDark,
    onPressed: () => unawaited(
      ref
          .read(themeModeProvider.notifier)
          .toggleDarkLight(platformBrightness: MediaQuery.platformBrightnessOf(context)),
    ),
  );
}
