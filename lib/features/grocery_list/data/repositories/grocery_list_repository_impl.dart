import '../../domain/entities/grocery_item.dart';
import '../../domain/repositories/grocery_list_repository.dart';
import '../datasources/grocery_list_local_datasource.dart';
import '../models/grocery_item_local.dart';

class GroceryListRepositoryImpl implements GroceryListRepository {
  const GroceryListRepositoryImpl(this.local);

  final GroceryListLocalDataSource local;

  @override
  Future<void> clear() => local.clear();

  @override
  Future<void> deleteItem(String id) => local.deleteById(id);

  @override
  Future<List<GroceryItem>> getItems() async {
    final items = await local.getItems();
    return items
        .map(
          (item) => GroceryItem(
            id: item.id,
            name: item.name,
            quantity: item.quantity,
            isPurchased: item.isPurchased,
          ),
        )
        .toList();
  }

  @override
  Future<void> replaceAll(List<GroceryItem> items) {
    final localItems = items
        .map(
          (item) => GroceryItemLocal()
            ..id = item.id
            ..name = item.name
            ..quantity = item.quantity
            ..isPurchased = item.isPurchased,
        )
        .toList();

    return local.replaceAll(localItems);
  }

  @override
  Future<void> upsertItem(GroceryItem item) {
    final localItem = GroceryItemLocal()
      ..id = item.id
      ..name = item.name
      ..quantity = item.quantity
      ..isPurchased = item.isPurchased;

    return local.upsert(localItem);
  }
}
