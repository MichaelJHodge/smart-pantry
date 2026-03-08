import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/fridge_scan_result.dart';

part 'fridge_scan_state.freezed.dart';

@freezed
class FridgeScanState with _$FridgeScanState {
  const factory FridgeScanState({
    @Default(false) bool isLoading,
    String? error,
    FridgeScanResult? result,
    @Default(<String>{}) Set<String> selectedNames,
  }) = _FridgeScanState;
}
