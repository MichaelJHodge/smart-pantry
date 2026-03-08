import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/design_tokens.dart';
import '../../../../shared/widgets/skeleton_cards_list.dart';
import '../../../../shared/widgets/tap_scale.dart';
import '../../../intelligence/presentation/providers/intelligence_providers.dart';
import '../../domain/entities/grocery_item.dart';
import '../providers/grocery_list_notifier.dart';
import '../providers/grocery_list_state.dart';

class GroceryListScreen extends ConsumerStatefulWidget {
  const GroceryListScreen({super.key});

  @override
  ConsumerState<GroceryListScreen> createState() => _GroceryListScreenState();
}

class _GroceryListScreenState extends ConsumerState<GroceryListScreen>
    with TickerProviderStateMixin {
  final _nameController = TextEditingController();
  final _quantityController = TextEditingController(text: '1');
  var _showPurchased = false;

  @override
  void dispose() {
    _nameController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(groceryListNotifierProvider);
    final outOfStockStaples = ref.watch(outOfStockStaplesProvider);
    final toBuy =
        state.items.where((item) => !item.isPurchased).toList(growable: false);
    final purchased =
        state.items.where((item) => item.isPurchased).toList(growable: false);

    return Scaffold(
      body: SafeArea(
        top: true,
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Grocery List',
                  style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: AppSpacing.md),
              SizedBox(
                width: double.infinity,
                child: FilledButton.tonalIcon(
                  onPressed: state.isLoading
                      ? null
                      : () => _showQuickAddSheet(context, ref),
                  icon: const Icon(Icons.add_rounded),
                  label: const Text('Quick Add Grocery Item'),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              SizedBox(
                width: double.infinity,
                child: FilledButton.tonalIcon(
                  onPressed: state.isLoading
                      ? null
                      : () {
                          HapticFeedback.lightImpact();
                          ref
                              .read(groceryListNotifierProvider.notifier)
                              .generateFromSelectedRecipes();
                        },
                  icon: const Icon(Icons.auto_fix_high),
                  label: const Text('Auto-generate from selected recipes'),
                ),
              ),
              if (outOfStockStaples.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.sm),
                Card(
                  color: const Color(0xFFFFF7E8),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Out-of-stock staples',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: outOfStockStaples
                              .map((name) => Chip(label: Text(name)))
                              .toList(growable: false),
                        ),
                        const SizedBox(height: 6),
                        TextButton(
                          onPressed: () async {
                            for (final name in outOfStockStaples) {
                              await ref
                                  .read(groceryListNotifierProvider.notifier)
                                  .addManualItem(name, 1);
                            }
                          },
                          child: const Text('Add staples to grocery list'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              if (state.showOptimizedBanner) ...[
                const SizedBox(height: AppSpacing.sm),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE9F3EF),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Optimized to minimize new purchases',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.success,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.sm),
              Expanded(
                child: AnimatedSwitcher(
                  duration: AppMotion.medium,
                  child: _buildContent(
                    context: context,
                    state: state,
                    toBuy: toBuy,
                    purchased: purchased,
                  ),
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
    required GroceryListState state,
    required List<GroceryItem> toBuy,
    required List<GroceryItem> purchased,
  }) {
    if (state.isLoading && state.items.isEmpty) {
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
                  ref.read(groceryListNotifierProvider.notifier).load(),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (state.items.isEmpty) {
      return Center(
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.shopping_cart_outlined, size: 32),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'No grocery items yet',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                const Text(
                  'Add items manually or generate from selected recipes.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      );
    }

    return ListView(
      key: const ValueKey('grocery_sections'),
      children: [
        _SectionHeader(title: 'To Buy', count: toBuy.length),
        const SizedBox(height: AppSpacing.xs),
        ...toBuy.map((item) => _GroceryTile(item: item, ref: ref)),
        const SizedBox(height: AppSpacing.md),
        TapScale(
          enableHaptics: true,
          onTap: () => setState(() => _showPurchased = !_showPurchased),
          child: _SectionHeader(
            title: 'Purchased',
            count: purchased.length,
            trailing: Icon(
              _showPurchased
                  ? Icons.keyboard_arrow_up_rounded
                  : Icons.keyboard_arrow_down_rounded,
            ),
          ),
        ),
        AnimatedSize(
          duration: AppMotion.medium,
          curve: Curves.easeOutCubic,
          child: _showPurchased
              ? Column(
                  children: [
                    const SizedBox(height: AppSpacing.xs),
                    ...purchased
                        .map((item) => _GroceryTile(item: item, ref: ref)),
                  ],
                )
              : const SizedBox.shrink(),
        ),
        const SizedBox(height: 96),
      ],
    );
  }

  Future<void> _addManualItem(
    WidgetRef ref, {
    String? nameOverride,
    String? quantityOverride,
  }) async {
    final name = (nameOverride ?? _nameController.text).trim();
    if (name.isEmpty) return;
    final quantity = double.tryParse(
            (quantityOverride ?? _quantityController.text).trim()) ??
        1;
    HapticFeedback.selectionClick();
    await ref
        .read(groceryListNotifierProvider.notifier)
        .addManualItem(name, quantity);
    _nameController.clear();
    _quantityController.text = '1';
  }

  Future<void> _showQuickAddSheet(BuildContext context, WidgetRef ref) async {
    final navigator = Navigator.of(context);
    _nameController.clear();
    _quantityController.text = '1';

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.md,
            AppSpacing.md,
            AppSpacing.md,
            MediaQuery.of(sheetContext).viewInsets.bottom + AppSpacing.md,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Quick Add Grocery Item',
                  style: Theme.of(sheetContext).textTheme.titleLarge,
                ),
                const SizedBox(height: AppSpacing.md),
                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Item Name',
                    hintText: 'e.g. Milk, Eggs, Rice',
                  ),
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: AppSpacing.sm),
                TextField(
                  controller: _quantityController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(labelText: 'Quantity'),
                ),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _QtyPresetChip(
                      label: '1',
                      onTap: () => _quantityController.text = '1',
                    ),
                    _QtyPresetChip(
                      label: '2',
                      onTap: () => _quantityController.text = '2',
                    ),
                    _QtyPresetChip(
                      label: '0.5',
                      onTap: () => _quantityController.text = '0.5',
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () async {
                      await _addManualItem(
                        ref,
                        nameOverride: _nameController.text,
                        quantityOverride: _quantityController.text,
                      );
                      if (mounted) navigator.pop();
                    },
                    child: const Text('Add Item'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _GroceryTile extends StatelessWidget {
  const _GroceryTile({required this.item, required this.ref});

  final GroceryItem item;
  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(item.id),
      background: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.xs),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          color: const Color(0xFFDDF0EA),
          borderRadius: BorderRadius.circular(AppRadii.card),
        ),
        child: const Icon(Icons.check_rounded),
      ),
      onDismissed: (_) =>
          ref.read(groceryListNotifierProvider.notifier).togglePurchased(item),
      child: TapScale(
        child: Card(
          margin: const EdgeInsets.only(bottom: AppSpacing.xs),
          child: CheckboxListTile(
            value: item.isPurchased,
            onChanged: (_) => ref
                .read(groceryListNotifierProvider.notifier)
                .togglePurchased(item),
            title: Text(item.name),
            subtitle: Text('Qty: ${item.quantity}'),
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.count,
    this.trailing,
  });

  final String title;
  final int count;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFFE3ECE9),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text('$count'),
        ),
        const Spacer(),
        if (trailing != null) trailing!,
      ],
    );
  }
}

class _QtyPresetChip extends StatelessWidget {
  const _QtyPresetChip({
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TapScale(
      onTap: onTap,
      child: Chip(label: Text(label)),
    );
  }
}
