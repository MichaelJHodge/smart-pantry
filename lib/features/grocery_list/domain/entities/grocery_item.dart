import 'package:freezed_annotation/freezed_annotation.dart';

part 'grocery_item.freezed.dart';
part 'grocery_item.g.dart';

@freezed
class GroceryItem with _$GroceryItem {
  const factory GroceryItem({
    required String id,
    required String name,
    required double quantity,
    @Default(false) bool isPurchased,
  }) = _GroceryItem;

  factory GroceryItem.fromJson(Map<String, dynamic> json) => _$GroceryItemFromJson(json);
}
