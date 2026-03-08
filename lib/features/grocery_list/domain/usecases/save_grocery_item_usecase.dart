import '../entities/grocery_item.dart';
import '../repositories/grocery_list_repository.dart';

class SaveGroceryItemUseCase {
  const SaveGroceryItemUseCase(this.repository);

  final GroceryListRepository repository;

  Future<void> call(GroceryItem item) => repository.upsertItem(item);
}
