# Riverpod Theme Management with Persistence (Light / Dark / System)

This document explains the implementation of persistent theme management using Flutter Riverpod and `shared_preferences`, allowing users to select Light, Dark, or System Default theme modes.

## 1. Theme State Definition (`ThemeModeSetting` Enum)

To support three distinct theme states, we define an enum that maps directly to Flutter's built-in `ThemeMode`.

**File: `lib/features/settings/presentation/providers/settings_provider.dart`**

```dart
enum ThemeModeSetting {
  light,
  dark,
  system;

  /// Converts the custom setting to Flutter's ThemeMode.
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

  /// Converts a persisted string back into a ThemeModeSetting.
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
```

## 2. The Theme Notifier (`ThemeNotifier`)

We use an `AsyncNotifier` to handle the asynchronous loading of the theme preference from `shared_preferences`.

**File: `lib/features/settings/presentation/providers/settings_provider.dart`**

```dart
class ThemeNotifier extends AsyncNotifier<ThemeModeSetting> {
  static const String _themeKey = 'themeMode';

  @override
  Future<ThemeModeSetting> build() async {
    // 1. Load SharedPreferences instance
    final prefs = await SharedPreferences.getInstance();
    
    // 2. Retrieve the saved theme string
    final themeString = prefs.getString(_themeKey);
    
    // 3. Convert string to ThemeModeSetting, defaulting to 'system'
    return ThemeModeSetting.fromString(themeString ?? 'system');
  }

  /// Sets a new theme mode and persists it to storage.
  Future<void> setThemeMode(ThemeModeSetting newMode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeKey, newMode.name);
    
    // Update the state to trigger UI rebuilds
    state = AsyncValue.data(newMode);
  }

  /// Toggles between Light and Dark mode (used for quick switching).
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
```

## 3. Consuming the Theme in `MaterialApp`

The main application widget watches the `themeNotifierProvider` and uses the resulting `ThemeModeSetting` to set the `MaterialApp.themeMode`.

**File: `lib/main.dart`**

```dart
class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeAsync = ref.watch(themeNotifierProvider);

    return MaterialApp(
      // Use maybeWhen to handle loading state gracefully
      themeMode: themeAsync.maybeWhen(
        data: (themeModeSetting) => themeModeSetting.toThemeMode(),
        orElse: () => ThemeMode.system, // Default to system while loading
      ),
      theme: ThemeData.light(), // Define your light theme
      darkTheme: ThemeData.dark(), // Define your dark theme
      // ... rest of MaterialApp
    );
  }
}
```

## 4. UI Implementation (Settings Screen)

In the settings screen, the provider is watched to get the current mode, and `setThemeMode` is called when the user selects a new option from the dropdown.

**File: `lib/features/settings/presentation/settings_screen.dart` (Conceptual Snippet)**

```dart
// ... inside SettingsScreen build method
final themeAsync = ref.watch(themeNotifierProvider);

// Handle loading/error states
themeAsync.when(
  loading: () => const Center(child: CircularProgressIndicator()),
  error: (error, stack) => Center(child: Text('Error: $error')),
  data: (themeMode) => ListTile(
    title: const Text("Theme Mode"),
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
            child: Text(mode.name), // Display mode name
          );
        },
      ).toList(),
    ),
  ),
)