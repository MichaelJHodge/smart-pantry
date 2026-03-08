import '../entities/pantry_item.dart';
import '../repositories/pantry_repository.dart';

class SavePantryItemUseCase {
  const SavePantryItemUseCase(this.repository);

  final PantryRepository repository;

  Future<void> call(PantryItem item) => repository.upsertItem(item);
}
