import 'package:freezed_annotation/freezed_annotation.dart';

part 'waste_event.freezed.dart';
part 'waste_event.g.dart';

@freezed
class WasteEvent with _$WasteEvent {
  const factory WasteEvent({
    required String id,
    required String pantryItemId,
    required String itemName,
    required String category,
    required double quantity,
    required String unit,
    required double estimatedCost,
    required DateTime expiredAt,
    required DateTime removedAt,
  }) = _WasteEvent;

  factory WasteEvent.fromJson(Map<String, dynamic> json) =>
      _$WasteEventFromJson(json);
}
