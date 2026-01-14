import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'bottom_sheet_height_provider.g.dart';

/// Provider for tracking bottom sheet height to adjust map padding
@riverpod
class BottomSheetHeight extends _$BottomSheetHeight {
  @override
  double build() {
    return 0.0; // Initial height
  }

  /// Update the bottom sheet height
  void setHeight(double height) {
    if (state != height) {
      state = height;
    }
  }
}
