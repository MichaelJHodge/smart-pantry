import 'package:isar/isar.dart';

part 'grocery_item_local.g.dart';

@collection
class GroceryItemLocal {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String id;

  late String name;
  late double quantity;
  bool isPurchased = false;
}
