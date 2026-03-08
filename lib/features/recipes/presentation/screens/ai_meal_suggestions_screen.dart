import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/design_tokens.dart';
import '../../../../shared/widgets/premium_search_bar.dart';
import '../../../../shared/widgets/skeleton_cards_list.dart';
import '../../../../shared/widgets/tap_scale.dart';
import '../../domain/entities/recipe.dart';
import '../providers/recipes_notifier.dart';
import '../providers/recipes_state.dart';
import '../providers/saved_recipes_notifier.dart';
import 'recipe_detail_screen.dart';

class AIMealSuggestionsScreen extends ConsumerStatefulWidget {
  const AIMealSuggestionsScreen({super.key});

  @override
  ConsumerState<AIMealSuggestionsScreen> createState() =>
      _AIMealSuggestionsScreenState();
}

class _AIMealSuggestionsScreenState
    extends ConsumerState<AIMealSuggestionsScreen> {
  final _searchController = TextEditingController();
  int _viewIndex = 0;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(recipesNotifierProvider);
    final savedState = ref.watch(savedRecipesNotifierProvider);
    final filteredRecipes = state.recipes.where((recipe) {
      final query = _searchController.text.trim().toLowerCase();
      if (query.isEmpty) return true;
      return recipe.title.toLowerCase().contains(query) ||
          recipe.ingredients
              .any((ingredient) => ingredient.toLowerCase().contains(query));
    }).toList(growable: false);

    return Scaffold(
      body: SafeArea(
        top: true,
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Recipes',
                  style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: AppSpacing.md),
              PremiumSearchBar(
                controller: _searchController,
                hintText: 'Search by recipe or ingredient',
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: AppSpacing.md),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: state.isLoading
                      ? null
                      : () {
                          HapticFeedback.lightImpact();
                          ref
                              .read(recipesNotifierProvider.notifier)
                              .generateRecipes();
                        },
                  icon: state.isLoading
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.auto_awesome_rounded),
                  label: Text(
                    state.isLoading
                        ? 'Generating suggestions...'
                        : 'AI Suggest',
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              SegmentedButton<int>(
                segments: const [
                  ButtonSegment(value: 0, label: Text('Suggested')),
                  ButtonSegment(value: 1, label: Text('Saved')),
                ],
                selected: {_viewIndex},
                onSelectionChanged: (selection) {
                  setState(() => _viewIndex = selection.first);
                },
              ),
              const SizedBox(height: AppSpacing.sm),
              if (state.lastGeneratedAt != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Text(
                    'Generated ${_formatGeneratedTime(state.lastGeneratedAt!)}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                  ),
                ),
              Expanded(
                child: Stack(
                  children: [
                    AnimatedSwitcher(
                      duration: AppMotion.medium,
                      child: _buildContent(
                        context: context,
                        state: state,
                        recipes: filteredRecipes,
                        savedState: savedState,
                      ),
                    ),
                    if (state.isLoading && state.recipes.isNotEmpty)
                      const IgnorePointer(
                        child: Padding(
                          padding: EdgeInsets.only(top: AppSpacing.sm),
                          child: SkeletonCardsList(count: 3),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent({
    required BuildContext context,
    required RecipesState state,
    required List<Recipe> recipes,
    required SavedRecipesState savedState,
  }) {
    if (_viewIndex == 1) {
      if (savedState.isLoading) {
        return const SkeletonCardsList();
      }
      if (savedState.error != null) {
        return Center(child: Text(savedState.error!));
      }
      if (savedState.recipes.isEmpty) {
        return const Center(child: Text('No saved recipes yet.'));
      }
      return GridView.builder(
        key: const ValueKey('saved_recipes_grid'),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: AppSpacing.xs,
          crossAxisSpacing: AppSpacing.xs,
          childAspectRatio: 0.72,
        ),
        itemCount: savedState.recipes.length,
        itemBuilder: (context, index) {
          final recipe = savedState.recipes[index];
          return TapScale(
            child: InkWell(
              borderRadius: BorderRadius.circular(AppRadii.card),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => RecipeDetailScreen(recipe: recipe),
                  ),
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(AppRadii.card),
                        gradient: const LinearGradient(
                          colors: [Color(0xFFE6F2EE), Color(0xFFD6EAE2)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: const Center(
                        child: Icon(Icons.restaurant_menu_rounded, size: 28),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    recipe.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    }

    if (state.isLoading && state.recipes.isEmpty) {
      return const SkeletonCardsList();
    }

    if (state.error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(state.error!, textAlign: TextAlign.center),
            const SizedBox(height: AppSpacing.sm),
            FilledButton(
              onPressed: () =>
                  ref.read(recipesNotifierProvider.notifier).generateRecipes(),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (recipes.isEmpty) {
      return Center(
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.auto_awesome_outlined, size: 32),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Let AI suggest meals',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                const Text(
                  'Generate structured recipes that prioritize expiring pantry ingredients.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      );
    }

    return ListView.separated(
      key: const ValueKey('recipes_list'),
      padding: const EdgeInsets.only(bottom: 20),
      itemCount: recipes.length,
      separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.sm),
      itemBuilder: (context, index) {
        final recipe = recipes[index];
        return TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: Duration(milliseconds: 180 + (index * 35)),
          curve: Curves.easeOutCubic,
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: Transform.translate(
                offset: Offset(0, (1 - value) * 8),
                child: child,
              ),
            );
          },
          child: _RecipeCard(
            recipe: recipe,
            selected: state.selectedRecipeIds.contains(recipe.id),
            isSaved: ref.watch(savedRecipesNotifierProvider.select(
                (saved) => saved.recipes.any((r) => r.id == recipe.id))),
            onToggleSelect: () => ref
                .read(recipesNotifierProvider.notifier)
                .toggleSelection(recipe),
            onToggleSaved: () async {
              await ref
                  .read(savedRecipesNotifierProvider.notifier)
                  .toggleSaved(recipe);
            },
            onOpen: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => RecipeDetailScreen(recipe: recipe),
                ),
              );
            },
          ),
        );
      },
    );
  }

  String _formatGeneratedTime(DateTime value) {
    final diff = DateTime.now().difference(value);
    if (diff.inSeconds < 20) return 'just now';
    if (diff.inMinutes < 1) return '${diff.inSeconds}s ago';
    if (diff.inHours < 1) return '${diff.inMinutes}m ago';
    return '${diff.inHours}h ago';
  }
}

class _RecipeCard extends StatelessWidget {
  const _RecipeCard({
    required this.recipe,
    required this.selected,
    required this.isSaved,
    required this.onToggleSelect,
    required this.onToggleSaved,
    required this.onOpen,
  });

  final Recipe recipe;
  final bool selected;
  final bool isSaved;
  final VoidCallback onToggleSelect;
  final Future<void> Function() onToggleSaved;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final ingredientPreview =
        recipe.ingredients.take(3).toList(growable: false);
    final remainingIngredients =
        recipe.ingredients.length - ingredientPreview.length;
    final estimatedExpiringUsed =
        (recipe.ingredients.length * recipe.usesExpiringItemsScore).round();

    return TapScale(
      child: Card(
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadii.card),
          onTap: onOpen,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        recipe.title,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    _ExpiringScoreBadge(score: recipe.usesExpiringItemsScore),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  [
                    ingredientPreview.join(' • '),
                    if (remainingIngredients > 0) '+$remainingIngredients more',
                  ].join('  '),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF2F7F5),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        'Uses $estimatedExpiringUsed expiring items',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.success,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    FilterChip(
                      label: Text(selected ? 'Selected' : 'Select'),
                      selected: selected,
                      onSelected: (_) => onToggleSelect(),
                    ),
                    IconButton(
                      onPressed: () {
                        onToggleSaved();
                      },
                      icon: Icon(
                        isSaved ? Icons.bookmark : Icons.bookmark_outline,
                      ),
                      tooltip: isSaved ? 'Saved' : 'Save recipe',
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: onOpen,
                      child: const Text('View'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ExpiringScoreBadge extends StatelessWidget {
  const _ExpiringScoreBadge({required this.score});

  final double score;

  @override
  Widget build(BuildContext context) {
    final percentage = (score * 100).clamp(0, 100).toInt();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFE9F3EF),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        '$percentage% expiring match',
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}
