import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/receipt_ingestion_result.dart';

part 'receipt_import_state.freezed.dart';

@freezed
class ReceiptImportState with _$ReceiptImportState {
  const factory ReceiptImportState({
    @Default(false) bool isLoading,
    String? error,
    ReceiptIngestionResult? result,
  }) = _ReceiptImportState;
}
