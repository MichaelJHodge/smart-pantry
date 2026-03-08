import 'package:isar/isar.dart';

part 'pantry_item_local.g.dart';

@collection
class PantryItemLocal {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String id;

  late String name;
  late double quantity;
  late String unit;
  late DateTime expirationDate;
  late String category;
  late DateTime createdAt;
  bool isStaple = false;
}
