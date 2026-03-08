import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/design_tokens.dart';
import '../../../grocery_list/presentation/providers/grocery_list_notifier.dart';
import '../../../intelligence/presentation/providers/intelligence_providers.dart';
import '../../../pantry/presentation/providers/pantry_notifier.dart';
import '../../domain/entities/recipe.dart';
import '../providers/saved_recipes_notifier.dart';

class RecipeDetailScreen extends ConsumerStatefulWidget {
  const RecipeDetailScreen({super.key, required this.recipe});

  final Recipe recipe;

  @override
  ConsumerState<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends ConsumerState<RecipeDetailScreen> {
  late final Set<String> _checkedIngredients = widget.recipe.ingredients
      .toSet()
      .difference(widget.recipe.missingIngredients.toSet());
  bool _isGeneratingGroceryList = false;

  @override
  Widget build(BuildContext context) {
    final recipe = widget.recipe;
    final isSaved = ref.watch(savedRecipesNotifierProvider
        .select((saved) => saved.recipes.any((item) => item.id == recipe.id)));
    final pantryNames = ref
        .watch(pantryNotifierProvider)
        .items
        .map((item) => item.name)
        .toList(growable: false);
    final substitutions =
        ref.watch(substitutionEngineProvider).suggestSubstitutions(
              missingIngredients: recipe.missingIngredients,
              pantryItemNames: pantryNames,
            );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipe'),
        actions: [
          IconButton(
            onPressed: () async {
              await ref
                  .read(savedRecipesNotifierProvider.notifier)
                  .toggleSaved(recipe);
            },
            icon: Icon(isSaved ? Icons.bookmark : Icons.bookmark_outline),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          Text(recipe.title, style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Ingredients',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.xs),
          ...recipe.ingredients.map((ingredient) {
            final isMissing = recipe.missingIngredients.contains(ingredient);
            final checked = _checkedIngredients.contains(ingredient);
            return Card(
              color: isMissing ? const Color(0xFFFFF2F2) : null,
              child: CheckboxListTile(
                value: checked,
                onChanged: isMissing
                    ? null
                    : (value) {
                        setState(() {
                          if (value == true) {
                            _checkedIngredients.add(ingredient);
                          } else {
                            _checkedIngredients.remove(ingredient);
                          }
                        });
                      },
                title: Text(ingredient),
                subtitle: isMissing
                    ? Text(
                        'Missing ingredient',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.danger,
                            ),
                      )
                    : null,
              ),
            );
          }),
          const SizedBox(height: AppSpacing.md),
          if (substitutions.isNotEmpty) ...[
            Text('Substitutions',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: AppSpacing.xs),
            ...substitutions.map(
              (rule) => Card(
                color: const Color(0xFFF2F7F5),
                child: ListTile(
                  title: Text(
                      'Using ${rule.substitute} instead of ${rule.original}'),
                  subtitle: Text(rule.note),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
          ],
          Text('Instructions', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: AppSpacing.xs),
          ...List.generate(recipe.instructions.length, (index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Text('${index + 1}. ${recipe.instructions[index]}'),
            );
          }),
          const SizedBox(height: 120),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(AppSpacing.md),
        child: SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: _isGeneratingGroceryList
                ? null
                : () async {
                    setState(() => _isGeneratingGroceryList = true);
                    final messenger = ScaffoldMessenger.of(context);
                    HapticFeedback.mediumImpact();
                    try {
                      await ref
                          .read(groceryListNotifierProvider.notifier)
                          .generateFromRecipes([recipe]);
                      if (!mounted) return;
                      messenger.showSnackBar(
                        const SnackBar(
                          content: Text('Grocery list generated from recipe'),
                        ),
                      );
                    } catch (_) {
                      if (!mounted) return;
                      messenger.showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Could not generate grocery list. Please try again.',
                          ),
                        ),
                      );
                    } finally {
                      if (mounted) {
                        setState(() => _isGeneratingGroceryList = false);
                      }
                    }
                  },
            icon: _isGeneratingGroceryList
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2.2),
                  )
                : const Icon(Icons.shopping_basket_outlined),
            label: Text(
              _isGeneratingGroceryList
                  ? 'Generating Grocery List...'
                  : 'Generate Grocery List',
            ),
          ),
        ),
      ),
    );
  }
}
