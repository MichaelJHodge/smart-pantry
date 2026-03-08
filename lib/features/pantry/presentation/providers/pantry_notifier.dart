import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/utils/expiration_utils.dart';
import '../../../../core/utils/providers.dart';
import '../../domain/entities/pantry_item.dart';
import 'pantry_state.dart';

final pantryNotifierProvider =
    StateNotifierProvider<PantryNotifier, PantryState>((ref) {
  return PantryNotifier(ref)..load();
});

class PantryNotifier extends StateNotifier<PantryState> {
  PantryNotifier(this.ref) : super(const PantryState());

  final Ref ref;
  final _uuid = const Uuid();

  Future<void> load() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final items = await ref.read(getPantryItemsUseCaseProvider).call();
      state = state.copyWith(items: _sortByUrgency(items), isLoading: false);
    } catch (error) {
      state = state.copyWith(isLoading: false, error: error.toString());
    }
  }

  Future<void> upsert({
    String? id,
    required String name,
    required double quantity,
    required String unit,
    required DateTime expirationDate,
    required String category,
    bool isStaple = false,
  }) async {
    final now = DateTime.now();
    final item = PantryItem(
      id: id ?? _uuid.v4(),
      name: name,
      quantity: quantity,
      unit: unit,
      expirationDate: expirationDate,
      category: category,
      createdAt: now,
      isStaple: isStaple,
    );

    await ref.read(savePantryItemUseCaseProvider).call(item);
    await load();
  }

  Future<void> delete(String id) async {
    await ref.read(deletePantryItemUseCaseProvider).call(id);
    await load();
  }

  List<PantryItem> _sortByUrgency(List<PantryItem> items) {
    final sorted = List<PantryItem>.from(items);
    sorted.sort((a, b) {
      final scoreB = ExpirationUtils.urgencyScore(b.expirationDate);
      final scoreA = ExpirationUtils.urgencyScore(a.expirationDate);
      return scoreB.compareTo(scoreA);
    });
    return sorted;
  }
}
