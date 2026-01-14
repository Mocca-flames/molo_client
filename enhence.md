Enhance the `main_grid.dart` navigation flow to implement a **preloaded, foreground-initialized map** for instant UX (like Uber/Bolt) by:

1. **Pre-caching the `RideOrderScreen`** in the widget tree (e.g., via `IndexedStack` or `Offstage`) with a **persistent `GoogleMap` controller** initialized at app launch (or during splash) to eliminate cold-start delays.
2. **Replacing the `MaterialPageRoute`** with a zero-latency transition (e.g., `PageRouteBuilder` with `maintainState: true` + a shared-element hero animation for the grid tile) that slides up the *already-rendered* map screen.
3. **Optimizing the map lifecycle**:
   - Initialize the `GoogleMap` controller in a **singleton service** (e.g., `MapService`) during app startup, reusing it across sessions.
   - Use `AutomaticKeepAliveClientMixin` on `RideOrderScreen` to preserve map state when navigated away.
   - Pre-fetch tiles for the user’s last known location via `GoogleMap`’s `onCameraIdle` + a background `Future.delayed` tile cache warmer.
4. **Adding a skeletal loader** (shimmer effect) *only* if the map isn’t ready (fallback for edge cases), with a **100ms max delay** before showing the screen to mask any residual latency.
5. **Benchmarking performance**:
   - Log `DateTime` stamps for `onTap` → `build` completion → `GoogleMap` `onMapCreated` to validate sub-200ms load times.
   - Profile with `flutter devtools` to ensure no jank during navigation (target 60fps).

**Code snippet direction**:
```dart
// In main.dart (or app root)
final mapService = MapService(); // Singleton with pre-initialized controller

// In main_grid.dart
onTap: () {
  Navigator.of(context).push(
    PageRouteBuilder(
      maintainState: true,
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (_, ___, ____) => RideOrderScreen(preloadedController: mapService.controller),
      transitionsBuilder: (_, animation, __, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 1),
            end: Offset.zero,
          ).animate(animation),
          child: child,
        );
      },
    ),
  );
},