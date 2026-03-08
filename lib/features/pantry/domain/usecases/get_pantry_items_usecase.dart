import '../entities/pantry_item.dart';
import '../repositories/pantry_repository.dart';

class GetPantryItemsUseCase {
  const GetPantryItemsUseCase(this.repository);

  final PantryRepository repository;

  Future<List<PantryItem>> call() => repository.getItems();
}
