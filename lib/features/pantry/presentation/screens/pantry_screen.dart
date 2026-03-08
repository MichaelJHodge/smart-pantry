import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/design_tokens.dart';
import '../../../../core/utils/expiration_utils.dart';
import '../../../../shared/widgets/filter_chip_row.dart';
import '../../../../shared/widgets/premium_search_bar.dart';
import '../../../../shared/widgets/skeleton_cards_list.dart';
import '../../../../shared/widgets/tap_scale.dart';
import '../../../intelligence/presentation/providers/intelligence_providers.dart';
import '../../../intelligence/presentation/screens/fridge_scan_screen.dart';
import '../../../intelligence/presentation/screens/receipt_import_screen.dart';
import '../../../intelligence/presentation/screens/use_it_soon_screen.dart';
import '../../domain/entities/pantry_item.dart';
import '../providers/pantry_notifier.dart';
import '../providers/pantry_state.dart';

class PantryScreen extends ConsumerStatefulWidget {
  const PantryScreen({super.key});

  @override
  ConsumerState<PantryScreen> createState() => _PantryScreenState();
}

class _PantryScreenState extends ConsumerState<PantryScreen> {
  final _searchController = TextEditingController();
  var _selectedFilter = 'All';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(pantryNotifierProvider);
    final health = ref.watch(pantryHealthScoreProvider);
    final weeklyInsights = ref.watch(weeklyInsightReportProvider);
    final lowPredictions = ref
        .watch(depletionPredictionsProvider)
        .where((prediction) => prediction.likelyLow)
        .toList(growable: false);
    final items = _applyFilters(state.items);
    final categories = <String>{
      'All',
      'Expiring Soon',
      ...state.items.map((item) => item.category),
    }.toList(growable: false);

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          HapticFeedback.lightImpact();
          _showPantryForm(context);
        },
        icon: const Icon(Icons.add),
        label: const Text('Add Item'),
      ),
      body: SafeArea(
        top: true,
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
              AppSpacing.md, AppSpacing.md, AppSpacing.md, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('SmartPantry',
                  style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: AppSpacing.md),
              PremiumSearchBar(
                controller: _searchController,
                hintText: 'Search ingredients',
                onChanged: (_) => setState(() {}),
                trailing: IconButton.filledTonal(
                  onPressed: () =>
                      ref.read(pantryNotifierProvider.notifier).load(),
                  icon: const Icon(Icons.tune_rounded),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              FilterChipRow(
                filters: categories,
                selectedFilter: _selectedFilter,
                onSelected: (value) => setState(() => _selectedFilter = value),
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Expanded(
                    child: FilledButton.tonalIcon(
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const ReceiptImportScreen(),
                        ),
                      ),
                      icon: const Icon(Icons.receipt_long_rounded),
                      label: const Text('Import Receipt'),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Expanded(
                    child: FilledButton.tonalIcon(
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const FridgeScanScreen(),
                        ),
                      ),
                      icon: const Icon(Icons.camera_alt_outlined),
                      label: const Text('Fridge Scan'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Expanded(
                    child: _InsightCard(
                      title: 'Pantry Health',
                      value: '${health.score}/100',
                      subtitle: health.summary,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Expanded(
                    child: _InsightCard(
                      title: 'Weekly Waste',
                      value:
                          '\$${weeklyInsights.estimatedMoneyLost.toStringAsFixed(2)}',
                      subtitle: weeklyInsights.topWastedItems.isEmpty
                          ? 'No waste events logged.'
                          : 'Top: ${weeklyInsights.topWastedItems.first}',
                    ),
                  ),
                ],
              ),
              if (lowPredictions.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.xs),
                Card(
                  color: const Color(0xFFFFF7E8),
                  child: ListTile(
                    title: const Text('Likely low inventory'),
                    subtitle: Text(lowPredictions.first.message),
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.xs),
              SizedBox(
                width: double.infinity,
                child: FilledButton.tonal(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const UseItSoonScreen(),
                    ),
                  ),
                  child: const Text('Use It Soon'),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Expanded(
                child: AnimatedSwitcher(
                  duration: AppMotion.medium,
                  child: _buildContent(
                    context: context,
                    state: state,
                    items: items,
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
    required PantryState state,
    required List<PantryItem> items,
  }) {
    if (state.isLoading) {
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
              onPressed: () => ref.read(pantryNotifierProvider.notifier).load(),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (items.isEmpty) {
      return Center(
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.kitchen_outlined, size: 30),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Add your first ingredient',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                const Text(
                  'Track expiration and get smarter recipe suggestions from what you already have.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      );
    }

    return ListView.separated(
      key: const ValueKey('pantry_list'),
      padding: const EdgeInsets.only(bottom: 100),
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.sm),
      itemBuilder: (context, index) {
        final item = items[index];
        return Dismissible(
          key: ValueKey(item.id),
          background: _SwipeAction(
            color: const Color(0xFFDDF0EA),
            icon: Icons.edit_outlined,
            alignment: Alignment.centerLeft,
          ),
          secondaryBackground: _SwipeAction(
            color: const Color(0xFFFFE5E5),
            icon: Icons.delete_outline_rounded,
            alignment: Alignment.centerRight,
          ),
          confirmDismiss: (direction) async {
            if (direction == DismissDirection.startToEnd) {
              _showPantryForm(context, initial: item);
              return false;
            }
            await ref.read(pantryNotifierProvider.notifier).delete(item.id);
            return true;
          },
          child: _PantryCard(item: item),
        );
      },
    );
  }

  List<PantryItem> _applyFilters(List<PantryItem> items) {
    final query = _searchController.text.trim().toLowerCase();
    return items.where((item) {
      final isSearchMatch = query.isEmpty ||
          item.name.toLowerCase().contains(query) ||
          item.category.toLowerCase().contains(query);

      if (!isSearchMatch) return false;

      if (_selectedFilter == 'All') return true;
      if (_selectedFilter == 'Expiring Soon') {
        final status = ExpirationUtils.statusFor(item.expirationDate);
        return status != ExpirationStatus.safe;
      }
      return item.category == _selectedFilter;
    }).toList(growable: false);
  }

  Future<void> _showPantryForm(BuildContext context,
      {PantryItem? initial}) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => _PantryItemSheet(initial: initial),
    );
  }
}

class _PantryItemSheet extends ConsumerStatefulWidget {
  const _PantryItemSheet({this.initial});

  final PantryItem? initial;

  @override
  ConsumerState<_PantryItemSheet> createState() => _PantryItemSheetState();
}

class _PantryItemSheetState extends ConsumerState<_PantryItemSheet> {
  late final TextEditingController _nameController =
      TextEditingController(text: widget.initial?.name ?? '');
  late final TextEditingController _quantityController =
      TextEditingController(text: widget.initial?.quantity.toString() ?? '1');
  late final TextEditingController _unitController =
      TextEditingController(text: widget.initial?.unit ?? 'pcs');
  late final TextEditingController _categoryController =
      TextEditingController(text: widget.initial?.category ?? 'General');

  late DateTime _selectedDate = widget.initial?.expirationDate ??
      DateTime.now().add(const Duration(days: 7));
  late bool _isStaple = widget.initial?.isStaple ?? false;

  @override
  void dispose() {
    _nameController.dispose();
    _quantityController.dispose();
    _unitController.dispose();
    _categoryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.md,
        MediaQuery.of(context).viewInsets.bottom + AppSpacing.md,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.initial == null ? 'Add Pantry Item' : 'Edit Pantry Item',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _quantityController,
                    decoration: const InputDecoration(labelText: 'Quantity'),
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: TextField(
                    controller: _unitController,
                    decoration: const InputDecoration(labelText: 'Unit'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            TextField(
              controller: _categoryController,
              decoration: const InputDecoration(labelText: 'Category'),
            ),
            const SizedBox(height: AppSpacing.sm),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: _isStaple,
              onChanged: (value) => setState(() => _isStaple = value),
              title: const Text('Staple item'),
              subtitle: const Text(
                'Allow quantity 0 and treat as out-of-stock staple.',
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Expiration'),
              subtitle: Text(
                'Expires in ${ExpirationUtils.daysUntilExpiration(_selectedDate)} days',
              ),
              trailing: IconButton.filledTonal(
                onPressed: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: _selectedDate,
                    firstDate:
                        DateTime.now().subtract(const Duration(days: 365)),
                    lastDate: DateTime.now().add(const Duration(days: 3650)),
                  );
                  if (picked != null) {
                    setState(() => _selectedDate = picked);
                  }
                },
                icon: const Icon(Icons.calendar_month_rounded),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () async {
                  final navigator = Navigator.of(context);
                  HapticFeedback.mediumImpact();
                  await ref.read(pantryNotifierProvider.notifier).upsert(
                        id: widget.initial?.id,
                        name: _nameController.text.trim(),
                        quantity:
                            double.tryParse(_quantityController.text.trim()) ??
                                1,
                        unit: _unitController.text.trim(),
                        expirationDate: _selectedDate,
                        category: _categoryController.text.trim(),
                        isStaple: _isStaple,
                      );
                  if (mounted) navigator.pop();
                },
                child: const Text('Save Item'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PantryCard extends StatelessWidget {
  const _PantryCard({required this.item});

  final PantryItem item;

  @override
  Widget build(BuildContext context) {
    final isOutOfStock = item.isStaple && item.quantity <= 0;
    final days = ExpirationUtils.daysUntilExpiration(item.expirationDate);
    final status = ExpirationUtils.statusFor(item.expirationDate);
    final statusText = isOutOfStock
        ? 'Out of stock'
        : switch (status) {
            ExpirationStatus.urgent => 'Urgent',
            ExpirationStatus.soon => 'Soon',
            ExpirationStatus.safe => 'Safe',
          };
    final statusColor = isOutOfStock
        ? AppColors.danger
        : switch (status) {
            ExpirationStatus.urgent => AppColors.danger,
            ExpirationStatus.soon => AppColors.warning,
            ExpirationStatus.safe => AppColors.success,
          };

    return TapScale(
      child: Card(
        child: Row(
          children: [
            Container(
              width: 6,
              height: 88,
              decoration: BoxDecoration(
                color: statusColor,
                borderRadius:
                    const BorderRadius.horizontal(left: Radius.circular(16)),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE7EFED),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.inventory_2_outlined),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.name,
                              style: Theme.of(context).textTheme.titleMedium),
                          const SizedBox(height: 4),
                          Text(
                            '${item.quantity} ${item.unit} • ${item.category}',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            isOutOfStock
                                ? 'Staple: auto-suggest for grocery re-add'
                                : 'Expires in $days days',
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: statusColor,
                                      fontWeight: FontWeight.w600,
                                    ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      statusText,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: statusColor,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InsightCard extends StatelessWidget {
  const _InsightCard({
    required this.title,
    required this.value,
    required this.subtitle,
  });

  final String title;
  final String value;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.sm),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 4),
            Text(value, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SwipeAction extends StatelessWidget {
  const _SwipeAction({
    required this.color,
    required this.icon,
    required this.alignment,
  });

  final Color color;
  final IconData icon;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: alignment,
      margin: const EdgeInsets.symmetric(vertical: 2),
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppRadii.card),
      ),
      child: Icon(icon),
    );
  }
}
