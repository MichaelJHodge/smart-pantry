import '../entities/grocery_item.dart';
import '../repositories/grocery_list_repository.dart';

class ReplaceGroceryItemsUseCase {
  const ReplaceGroceryItemsUseCase(this.repository);

  final GroceryListRepository repository;

  Future<void> call(List<GroceryItem> items) => repository.replaceAll(items);
}
