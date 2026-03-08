import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/grocery_list/data/models/grocery_item_local.dart';
import '../../features/pantry/data/models/pantry_item_local.dart';
import '../../features/preferences/data/models/user_preferences_local.dart';

final isarProvider = Provider<Isar>((ref) {
  throw UnimplementedError('isarProvider must be overridden in ProviderScope');
});

Future<Isar> openSmartPantryIsar() async {
  final dir = await getApplicationDocumentsDirectory();
  return Isar.open(
    [
      PantryItemLocalSchema,
      GroceryItemLocalSchema,
      UserPreferencesLocalSchema,
    ],
    directory: dir.path,
    name: 'smart_pantry_db',
  );
}
