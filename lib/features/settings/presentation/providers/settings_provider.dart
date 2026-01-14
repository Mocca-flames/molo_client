
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum ThemeModeSetting {
  light,
  dark,
  system;

  ThemeMode toThemeMode() {
    switch (this) {
      case ThemeModeSetting.light:
        return ThemeMode.light;
      case ThemeModeSetting.dark:
        return ThemeMode.dark;
      case ThemeModeSetting.system:
        return ThemeMode.system;
    }
  }

  static ThemeModeSetting fromString(String value) {
    switch (value) {
      case 'light':
        return ThemeModeSetting.light;
      case 'dark':
        return ThemeModeSetting.dark;
      case 'system':
      default:
        return ThemeModeSetting.system;
    }
  }
}

class ThemeNotifier extends AsyncNotifier<ThemeModeSetting> {
  static const String _themeKey = 'themeMode';

  @override
  Future<ThemeModeSetting> build() async {
    final prefs = await SharedPreferences.getInstance();
    final themeString = prefs.getString(_themeKey);
    return ThemeModeSetting.fromString(themeString ?? 'system'); // Default to system
  }

  Future<void> setThemeMode(ThemeModeSetting newMode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeKey, newMode.name);
    state = AsyncValue.data(newMode);
  }

  Future<void> toggleTheme() async {
    final currentMode = state.value ?? ThemeModeSetting.system;
    final newMode = currentMode == ThemeModeSetting.light
        ? ThemeModeSetting.dark
        : ThemeModeSetting.light;
    await setThemeMode(newMode);
  }
}

final themeNotifierProvider = AsyncNotifierProvider<ThemeNotifier, ThemeModeSetting>(
  ThemeNotifier.new,
);
