import 'package:isar/isar.dart';

import '../models/pantry_item_local.dart';

class PantryLocalDataSource {
  const PantryLocalDataSource(this.isar);

  final Isar isar;

  Future<List<PantryItemLocal>> getItems() => isar.pantryItemLocals.where().findAll();

  Future<void> upsert(PantryItemLocal item) {
    return isar.writeTxn(() => isar.pantryItemLocals.put(item));
  }

  Future<void> deleteById(String id) {
    return isar.writeTxn(() async {
      final item = await isar.pantryItemLocals.filter().idEqualTo(id).findFirst();
      if (item != null) {
        await isar.pantryItemLocals.delete(item.isarId);
      }
    });
  }

  Future<void> clear() => isar.writeTxn(() => isar.pantryItemLocals.clear());
}
