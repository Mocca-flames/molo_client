import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'providers/settings_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeAsync = ref.watch(themeNotifierProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: themeAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
        data: (themeMode) => ListTile(
          title: const Text("Theme Mode"),
          subtitle: Text(_getThemeModeText(themeMode)),
          trailing: DropdownButton<ThemeModeSetting>(
            value: themeMode,
            onChanged: (ThemeModeSetting? newMode) async {
              if (newMode != null) {
                await ref.read(themeNotifierProvider.notifier).setThemeMode(newMode);
              }
            },
            items: ThemeModeSetting.values.map<DropdownMenuItem<ThemeModeSetting>>(
              (ThemeModeSetting mode) {
                return DropdownMenuItem<ThemeModeSetting>(
                  value: mode,
                  child: Text(_getThemeModeText(mode)),
                );
              },
            ).toList(),
          ),
        ),
      ),
    );
  }

  String _getThemeModeText(ThemeModeSetting mode) {
    switch (mode) {
      case ThemeModeSetting.light:
        return 'Light';
      case ThemeModeSetting.dark:
        return 'Dark';
      case ThemeModeSetting.system:
        return 'System Default';
    }
  }
}
