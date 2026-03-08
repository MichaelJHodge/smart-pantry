import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/design_tokens.dart';
import '../providers/intelligence_providers.dart';

class UseItSoonScreen extends ConsumerWidget {
  const UseItSoonScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recipes = ref.watch(useItSoonRecipesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Use It Soon')),
      body: SafeArea(
        child: recipes.isEmpty
            ? const Center(
                child: Text('Generate recipes first to rank expiring usage.'))
            : ListView.builder(
                padding: const EdgeInsets.all(AppSpacing.md),
                itemCount: recipes.length,
                itemBuilder: (context, index) {
                  final recipe = recipes[index];
                  final score = (recipe.usesExpiringItemsScore * 100).round();
                  return Card(
                    child: ListTile(
                      title: Text(recipe.title),
                      subtitle: Text(recipe.ingredients.take(3).join(', ')),
                      trailing: Text('$score%'),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
