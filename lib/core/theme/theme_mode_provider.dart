import 'dart:async';

import 'package:fluttea/app/providers.dart';
import 'package:fluttea/core/constants/storage/storage_keys.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class ThemeModeNotifier extends Notifier<ThemeMode> {
  bool _hasManualUpdate = false;

  @override
  ThemeMode build() {
    _hasManualUpdate = false;
    unawaited(_hydrate());
    return ThemeMode.system;
  }

  Future<void> _hydrate() async {
    final storage = ref.read(preferencesStorageProvider);
    final raw = await storage.getString(StorageKeys.themeMode);
    if (!ref.mounted || _hasManualUpdate || raw == null) return;
    state = _decode(raw);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _hasManualUpdate = true;
    state = mode;
    final storage = ref.read(preferencesStorageProvider);
    await storage.setString(StorageKeys.themeMode, _encode(mode));
  }

  Future<void> toggleDarkLight({required Brightness platformBrightness}) async {
    final isCurrentlyDark = switch (state) {
      ThemeMode.dark => true,
      ThemeMode.light => false,
      ThemeMode.system => platformBrightness == Brightness.dark,
    };
    await setThemeMode(isCurrentlyDark ? ThemeMode.light : ThemeMode.dark);
  }

  static ThemeMode _decode(String value) {
    return switch (value) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  static String _encode(ThemeMode mode) {
    return switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
  }
}

final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(ThemeModeNotifier.new);
