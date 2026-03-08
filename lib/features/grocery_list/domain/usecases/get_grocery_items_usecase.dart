import '../entities/grocery_item.dart';
import '../repositories/grocery_list_repository.dart';

class GetGroceryItemsUseCase {
  const GetGroceryItemsUseCase(this.repository);

  final GroceryListRepository repository;

  Future<List<GroceryItem>> call() => repository.getItems();
}
