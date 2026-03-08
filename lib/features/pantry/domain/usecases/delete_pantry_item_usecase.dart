import '../repositories/pantry_repository.dart';

class DeletePantryItemUseCase {
  const DeletePantryItemUseCase(this.repository);

  final PantryRepository repository;

  Future<void> call(String id) => repository.deleteItem(id);
}
