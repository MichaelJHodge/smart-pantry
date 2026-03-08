import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/utils/providers.dart';
import '../../../pantry/domain/entities/pantry_item.dart';
import '../../../pantry/presentation/providers/pantry_notifier.dart';
import '../../domain/services/fridge_vision_service.dart';
import 'fridge_scan_state.dart';
import 'intelligence_providers.dart';

final fridgeScanNotifierProvider =
    StateNotifierProvider<FridgeScanNotifier, FridgeScanState>((ref) {
  return FridgeScanNotifier(ref, ref.watch(fridgeVisionServiceProvider));
});

class FridgeScanNotifier extends StateNotifier<FridgeScanState> {
  FridgeScanNotifier(this.ref, this.service) : super(const FridgeScanState());

  final Ref ref;
  final FridgeVisionService service;
  final _uuid = const Uuid();

  Future<void> scan(String imagePath) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final result = await service.scanFridge(imagePath);
      state = state.copyWith(
        isLoading: false,
        result: result,
        selectedNames: result.detections.map((e) => e.name).toSet(),
      );
    } catch (error) {
      state = state.copyWith(isLoading: false, error: error.toString());
    }
  }

  void toggleSelection(String name) {
    final selected = Set<String>.from(state.selectedNames);
    if (selected.contains(name)) {
      selected.remove(name);
    } else {
      selected.add(name);
    }
    state = state.copyWith(selectedNames: selected);
  }

  Future<void> confirmAndApply() async {
    final result = state.result;
    if (result == null) return;

    state = state.copyWith(isLoading: true, error: null);
    try {
      final savePantryItem = ref.read(savePantryItemUseCaseProvider);
      for (final detection in result.detections) {
        if (!state.selectedNames.contains(detection.name)) continue;

        await savePantryItem.call(
          PantryItem(
            id: _uuid.v4(),
            name: detection.name,
            quantity: detection.estimatedCount,
            unit: 'unit',
            expirationDate: DateTime.now().add(const Duration(days: 7)),
            category: 'Produce',
            createdAt: DateTime.now(),
          ),
        );
      }
      await ref.read(pantryNotifierProvider.notifier).load();
      state = const FridgeScanState();
    } catch (error) {
      state = state.copyWith(isLoading: false, error: error.toString());
    }
  }
}
