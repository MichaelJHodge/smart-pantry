import '../entities/grocery_item.dart';

abstract class GroceryListRepository {
  Future<List<GroceryItem>> getItems();
  Future<void> upsertItem(GroceryItem item);
  Future<void> replaceAll(List<GroceryItem> items);
  Future<void> deleteItem(String id);
  Future<void> clear();
}
