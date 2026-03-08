import '../../domain/entities/pantry_item.dart';
import '../../domain/repositories/pantry_repository.dart';
import '../datasources/pantry_local_datasource.dart';
import '../models/pantry_item_local.dart';

class PantryRepositoryImpl implements PantryRepository {
  const PantryRepositoryImpl(this.local);

  final PantryLocalDataSource local;

  @override
  Future<void> clear() => local.clear();

  @override
  Future<void> deleteItem(String id) => local.deleteById(id);

  @override
  Future<List<PantryItem>> getItems() async {
    final items = await local.getItems();
    return items
        .map(
          (item) => PantryItem(
            id: item.id,
            name: item.name,
            quantity: item.quantity,
            unit: item.unit,
            expirationDate: item.expirationDate,
            category: item.category,
            createdAt: item.createdAt,
            isStaple: item.isStaple,
          ),
        )
        .toList();
  }

  @override
  Future<void> upsertItem(PantryItem item) {
    final localItem = PantryItemLocal()
      ..id = item.id
      ..name = item.name
      ..quantity = item.quantity
      ..unit = item.unit
      ..expirationDate = item.expirationDate
      ..category = item.category
      ..createdAt = item.createdAt
      ..isStaple = item.isStaple;

    return local.upsert(localItem);
  }
}
