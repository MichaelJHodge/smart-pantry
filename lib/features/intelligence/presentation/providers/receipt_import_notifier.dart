import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/providers.dart';
import '../../../pantry/presentation/providers/pantry_notifier.dart';
import '../../domain/services/receipt_ingestion_service.dart';
import 'intelligence_providers.dart';
import 'receipt_import_state.dart';

final receiptImportNotifierProvider =
    StateNotifierProvider<ReceiptImportNotifier, ReceiptImportState>((ref) {
  return ReceiptImportNotifier(ref, ref.watch(receiptIngestionServiceProvider));
});

class ReceiptImportNotifier extends StateNotifier<ReceiptImportState> {
  ReceiptImportNotifier(this.ref, this.service)
      : super(const ReceiptImportState());

  final Ref ref;
  final ReceiptIngestionService service;

  Future<void> parseRawText(String text) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final result = service.ingestFromRawText(text);
      state = state.copyWith(isLoading: false, result: result);
    } catch (error) {
      state = state.copyWith(isLoading: false, error: error.toString());
    }
  }

  Future<void> parseImage(String imagePath) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final result = await service.ingestFromImage(imagePath);
      state = state.copyWith(isLoading: false, result: result);
    } catch (error) {
      state = state.copyWith(isLoading: false, error: error.toString());
    }
  }

  Future<void> confirmAndImport() async {
    final result = state.result;
    if (result == null) return;

    state = state.copyWith(isLoading: true, error: null);
    try {
      final savePantryItem = ref.read(savePantryItemUseCaseProvider);
      for (final item in result.pantryItemsToUpsert) {
        await savePantryItem.call(item);
      }
      await ref.read(pantryNotifierProvider.notifier).load();
      state = const ReceiptImportState();
    } catch (error) {
      state = state.copyWith(isLoading: false, error: error.toString());
    }
  }
}
