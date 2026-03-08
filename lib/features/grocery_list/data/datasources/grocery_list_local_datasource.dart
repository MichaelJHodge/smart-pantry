import 'package:isar/isar.dart';

import '../models/grocery_item_local.dart';

class GroceryListLocalDataSource {
  const GroceryListLocalDataSource(this.isar);

  final Isar isar;

  Future<List<GroceryItemLocal>> getItems() => isar.groceryItemLocals.where().findAll();

  Future<void> upsert(GroceryItemLocal item) =>
      isar.writeTxn(() => isar.groceryItemLocals.put(item));

  Future<void> replaceAll(List<GroceryItemLocal> items) {
    return isar.writeTxn(() async {
      await isar.groceryItemLocals.clear();
      await isar.groceryItemLocals.putAll(items);
    });
  }

  Future<void> deleteById(String id) {
    return isar.writeTxn(() async {
      final item = await isar.groceryItemLocals.filter().idEqualTo(id).findFirst();
      if (item != null) {
        await isar.groceryItemLocals.delete(item.isarId);
      }
    });
  }

  Future<void> clear() => isar.writeTxn(() => isar.groceryItemLocals.clear());
}
