import 'package:isar/isar.dart';

import '../models/user_preferences_local.dart';

class PreferencesLocalDataSource {
  const PreferencesLocalDataSource(this.isar);

  final Isar isar;

  Future<UserPreferencesLocal?> get() {
    return isar.userPreferencesLocals.where().findFirst();
  }

  Future<void> save(UserPreferencesLocal model) {
    return isar.writeTxn(() async {
      await isar.userPreferencesLocals.clear();
      await isar.userPreferencesLocals.put(model);
    });
  }

  Future<void> clear() {
    return isar.writeTxn(() => isar.userPreferencesLocals.clear());
  }
}
