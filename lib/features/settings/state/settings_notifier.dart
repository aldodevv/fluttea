import 'dart:async';

import 'package:fluttea/app/providers.dart';
import 'package:fluttea/core/theme/theme_mode_provider.dart';
import 'package:fluttea/features/settings/data/settings_repository.dart';
import 'package:fluttea/features/settings/domain/models/app_settings.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  final storage = ref.watch(preferencesStorageProvider);
  return SettingsRepositoryImpl(storage);
});

class SettingsNotifier extends Notifier<AppSettings> {
  bool _hydrated = false;

  @override
  AppSettings build() {
    _hydrated = false;
    final currentThemeMode = ref.read(themeModeProvider);
    ref.listen<ThemeMode>(themeModeProvider, (_, next) {
      if (state.themeMode != next) {
        state = state.copyWith(themeMode: next);
      }
    });
    unawaited(_hydrate());
    return AppSettings(themeMode: currentThemeMode);
  }

  Future<void> _hydrate() async {
    final repo = ref.read(settingsRepositoryProvider);
    final settings = await repo.loadSettings();
    if (!ref.mounted) return;
    if (!_hydrated) {
      _hydrated = true;
      state = settings;
      if (ref.read(themeModeProvider) != settings.themeMode) {
        unawaited(ref.read(themeModeProvider.notifier).setThemeMode(settings.themeMode));
      }
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _hydrated = true;
    state = state.copyWith(themeMode: mode);
    await ref.read(themeModeProvider.notifier).setThemeMode(mode);
    final repo = ref.read(settingsRepositoryProvider);
    await repo.saveThemeMode(mode);
  }

  Future<void> setLocale(Locale locale) async {
    _hydrated = true;
    state = state.copyWith(locale: locale);
    final repo = ref.read(settingsRepositoryProvider);
    await repo.saveLocale(locale);
  }

  Future<void> setBiometrics(bool enabled) async {
    _hydrated = true;
    state = state.copyWith(biometricsEnabled: enabled);
    final repo = ref.read(settingsRepositoryProvider);
    await repo.saveBiometricsEnabled(enabled);
  }

  Future<void> setNotifications(bool enabled) async {
    _hydrated = true;
    state = state.copyWith(notificationsEnabled: enabled);
    final repo = ref.read(settingsRepositoryProvider);
    await repo.saveNotificationsEnabled(enabled);
  }
}

final settingsProvider = NotifierProvider<SettingsNotifier, AppSettings>(SettingsNotifier.new);
