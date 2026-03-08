import '../entities/pantry_item.dart';

abstract class PantryRepository {
  Future<List<PantryItem>> getItems();
  Future<void> upsertItem(PantryItem item);
  Future<void> deleteItem(String id);
  Future<void> clear();
}
