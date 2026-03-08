import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import '../../domain/entities/recipe.dart';

class SavedRecipesLocalDataSource {
  static const _fileName = 'saved_recipes.json';

  Future<List<Recipe>> getSavedRecipes() async {
    try {
      final file = await _file();
      if (!await file.exists()) return const [];
      final raw = await file.readAsString();
      if (raw.trim().isEmpty) return const [];
      final decoded = jsonDecode(raw);
      if (decoded is! List) return const [];
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(Recipe.fromJson)
          .toList(growable: false);
    } catch (_) {
      return const [];
    }
  }

  Future<void> saveRecipe(Recipe recipe) async {
    final recipes = await getSavedRecipes();
    final existingIndex = recipes.indexWhere((item) => item.id == recipe.id);
    final mutable = [...recipes];
    if (existingIndex >= 0) {
      mutable[existingIndex] = recipe;
    } else {
      mutable.insert(0, recipe);
    }
    await _persist(mutable);
  }

  Future<void> removeRecipe(String recipeId) async {
    final recipes = await getSavedRecipes();
    await _persist(
      recipes.where((recipe) => recipe.id != recipeId).toList(growable: false),
    );
  }

  Future<File> _file() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/$_fileName');
  }

  Future<void> _persist(List<Recipe> recipes) async {
    final file = await _file();
    final encoded =
        jsonEncode(recipes.map((recipe) => recipe.toJson()).toList());
    await file.writeAsString(encoded, flush: true);
  }
}
