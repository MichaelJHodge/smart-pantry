import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/design_tokens.dart';
import '../../../../core/utils/expiration_utils.dart';
import '../../../../shared/widgets/filter_chip_row.dart';
import '../../../../shared/widgets/premium_search_bar.dart';
import '../../domain/entities/pantry_item.dart';
import '../providers/pantry_notifier.dart';
import '../providers/pantry_state.dart';

class InventoryScreen extends ConsumerStatefulWidget {
  const InventoryScreen({
    super.key,
    this.onOpenScanHub,
    this.onOpenRecipes,
    this.onOpenGrocery,
  });

  final VoidCallback? onOpenScanHub;
  final VoidCallback? onOpenRecipes;
  final VoidCallback? onOpenGrocery;

  @override
  ConsumerState<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends ConsumerState<InventoryScreen>
    with AutomaticKeepAliveClientMixin {
  final _searchController = TextEditingController();
  final _scrollController = ScrollController();
  var _selectedFilter = 'All';

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final state = ref.watch(pantryNotifierProvider);
    final items = _applyFilters(state.items);
    final categories = <String>{
      'All',
      'Low',
      'Expiring',
      ...state.items.map((item) => item.category),
    }.toList(growable: false);
    final groupedEntries = _buildEntries(items);

    return SafeArea(
      top: false,
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
            AppSpacing.md, AppSpacing.md, AppSpacing.md, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Inventory',
                style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 2),
            Text(
              'Track what you have. Reduce what you waste.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
            ),
            const SizedBox(height: AppSpacing.sm),
            PremiumSearchBar(
              controller: _searchController,
              hintText: 'Search pantry',
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: AppSpacing.sm),
            FilterChipRow(
              filters: categories,
              selectedFilter: _selectedFilter,
              onSelected: (value) => setState(() => _selectedFilter = value),
            ),
            if (state.items.isEmpty) ...[
              const SizedBox(height: AppSpacing.sm),
              _QuickStartCard(
                onAddItem: () => _showPantryForm(context),
                onScanReceipt: widget.onOpenScanHub,
                onOpenRecipes: widget.onOpenRecipes,
                onOpenGrocery: widget.onOpenGrocery,
              ),
            ],
            const SizedBox(height: AppSpacing.sm),
            Expanded(
              child: Stack(
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 320),
                    child: _buildContent(
                      state: state,
                      groupedEntries: groupedEntries,
                    ),
                  ),
                  Positioned(
                    right: 0,
                    bottom: 12,
                    child: AnimatedSlide(
                      duration: const Duration(milliseconds: 300),
                      offset:
                          state.isLoading ? const Offset(0.35, 0) : Offset.zero,
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 300),
                        opacity: state.isLoading ? 0 : 1,
                        child: FloatingActionButton.extended(
                          onPressed: () {
                            HapticFeedback.lightImpact();
                            _showPantryForm(context);
                          },
                          icon: const Icon(Icons.add),
                          label: const Text('Add Item'),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent({
    required PantryState state,
    required List<_InventoryEntry> groupedEntries,
  }) {
    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state.error != null) {
      return Center(
        child: FilledButton(
          onPressed: () => ref.read(pantryNotifierProvider.notifier).load(),
          child: const Text('Retry'),
        ),
      );
    }
    if (groupedEntries.isEmpty) {
      return const Center(
        child: Text('Add your first ingredient'),
      );
    }

    return TweenAnimationBuilder<double>(
      key: const ValueKey('inventory_loaded'),
      duration: const Duration(milliseconds: 360),
      tween: Tween<double>(begin: 0, end: 1),
      builder: (context, value, child) {
        return Opacity(opacity: value, child: child);
      },
      child: ListView.builder(
        key: const ValueKey('inventory_list'),
        controller: _scrollController,
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        padding: const EdgeInsets.only(bottom: 220),
        itemCount: groupedEntries.length,
        itemBuilder: (context, index) {
          final entry = groupedEntries[index];
          return switch (entry) {
            _CategoryHeaderEntry() => Padding(
                padding: const EdgeInsets.only(
                    top: AppSpacing.sm, bottom: AppSpacing.xs),
                child: Text(
                  entry.category,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
            _PantryItemEntry() => Column(
                children: [
                  Dismissible(
                    key: ValueKey(entry.item.id),
                    background: const _SwipeAction(
                      color: Color(0xFFDDF0EA),
                      icon: Icons.edit_outlined,
                      alignment: Alignment.centerLeft,
                    ),
                    secondaryBackground: const _SwipeAction(
                      color: Color(0xFFFFE5E5),
                      icon: Icons.delete_outline_rounded,
                      alignment: Alignment.centerRight,
                    ),
                    confirmDismiss: (direction) async {
                      HapticFeedback.selectionClick();
                      if (direction == DismissDirection.startToEnd) {
                        _showPantryForm(context, initial: entry.item);
                        return false;
                      }
                      await ref
                          .read(pantryNotifierProvider.notifier)
                          .delete(entry.item.id);
                      return true;
                    },
                    child: _InventoryRow(item: entry.item),
                  ),
                  const Divider(height: 1),
                ],
              ),
          };
        },
      ),
    );
  }

  List<PantryItem> _applyFilters(List<PantryItem> items) {
    final query = _searchController.text.trim().toLowerCase();
    final filtered = items.where((item) {
      final searchMatch = query.isEmpty ||
          item.name.toLowerCase().contains(query) ||
          item.category.toLowerCase().contains(query);
      if (!searchMatch) return false;

      if (_selectedFilter == 'All') return true;
      if (_selectedFilter == 'Low') return _isLow(item);
      if (_selectedFilter == 'Expiring') {
        return ExpirationUtils.statusFor(item.expirationDate) !=
            ExpirationStatus.safe;
      }
      return item.category == _selectedFilter;
    }).toList(growable: false);

    filtered.sort((a, b) {
      final urgencyB = ExpirationUtils.urgencyScore(b.expirationDate);
      final urgencyA = ExpirationUtils.urgencyScore(a.expirationDate);
      return urgencyB.compareTo(urgencyA);
    });

    return filtered;
  }

  List<_InventoryEntry> _buildEntries(List<PantryItem> items) {
    final byCategory = <String, List<PantryItem>>{};
    for (final item in items) {
      byCategory.putIfAbsent(item.category, () => <PantryItem>[]).add(item);
    }

    final categories = byCategory.keys.toList()..sort();
    final entries = <_InventoryEntry>[];
    for (final category in categories) {
      entries.add(_CategoryHeaderEntry(category));
      final categoryItems = byCategory[category]!;
      for (final item in categoryItems) {
        entries.add(_PantryItemEntry(item));
      }
    }
    return entries;
  }

  bool _isLow(PantryItem item) {
    if (item.isStaple && item.quantity <= 0) return true;
    return item.quantity <= 1;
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

sealed class _InventoryEntry {
  const _InventoryEntry();
}

class _CategoryHeaderEntry extends _InventoryEntry {
  const _CategoryHeaderEntry(this.category);
  final String category;
}

class _PantryItemEntry extends _InventoryEntry {
  const _PantryItemEntry(this.item);
  final PantryItem item;
}

class _InventoryRow extends StatelessWidget {
  const _InventoryRow({required this.item});

  final PantryItem item;

  @override
  Widget build(BuildContext context) {
    final isOutOfStock = item.isStaple && item.quantity <= 0;
    final isLow = isOutOfStock || item.quantity <= 1;
    final status = ExpirationUtils.statusFor(item.expirationDate);
    final statusColor = isOutOfStock
        ? AppColors.danger
        : switch (status) {
            ExpirationStatus.urgent => AppColors.danger,
            ExpirationStatus.soon => AppColors.warning,
            ExpirationStatus.safe =>
              isLow ? AppColors.warning : AppColors.success,
          };
    final rowTint = isLow ? const Color(0xFFFAF9EE) : Colors.transparent;
    final categoryEmoji = _categoryEmoji(item.category);

    final meta = <String>[
      if (isLow) 'Low',
      if (!isOutOfStock &&
          status != ExpirationStatus.safe &&
          ExpirationUtils.daysUntilExpiration(item.expirationDate) >= 0)
        'Expiring',
      'Last bought ${DateFormat('MMM d').format(item.createdAt)}',
    ].join(' • ');

    return AnimatedContainer(
      duration: const Duration(milliseconds: 360),
      curve: Curves.easeOutCubic,
      height: 62,
      color: rowTint,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
      child: Row(
        children: [
          Text(
            categoryEmoji,
            style: const TextStyle(fontSize: 18),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: 2),
                Text(
                  meta,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Text(
            _formatQuantity(item.quantity, item.unit),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
          ),
          const SizedBox(width: AppSpacing.xs),
          AnimatedContainer(
            duration: const Duration(milliseconds: 360),
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: statusColor,
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }

  String _categoryEmoji(String category) {
    final c = category.toLowerCase();
    if (c.contains('dairy')) return '🥛';
    if (c.contains('produce') || c.contains('vegetable')) return '🥬';
    if (c.contains('spice')) return '🌶';
    if (c.contains('meat')) return '🍗';
    if (c.contains('fruit')) return '🍎';
    if (c.contains('bakery')) return '🥖';
    return '🥫';
  }

  String _formatQuantity(double quantity, String unit) {
    final quantityText = quantity == quantity.roundToDouble()
        ? quantity.toInt().toString()
        : quantity.toStringAsFixed(1);
    final trimmedUnit = unit.trim();
    if (trimmedUnit.isEmpty ||
        trimmedUnit == '1' ||
        trimmedUnit == quantityText) {
      return quantityText;
    }
    return '$quantityText $trimmedUnit';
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

class _QuickStartCard extends StatelessWidget {
  const _QuickStartCard({
    required this.onAddItem,
    this.onScanReceipt,
    this.onOpenRecipes,
    this.onOpenGrocery,
  });

  final VoidCallback onAddItem;
  final VoidCallback? onScanReceipt;
  final VoidCallback? onOpenRecipes;
  final VoidCallback? onOpenGrocery;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFF4F7F6),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.sm),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Get first value in under a minute',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 4),
            Text(
              '1) Add or scan pantry items  2) Generate AI recipes  3) Build grocery list',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.tonalIcon(
                  onPressed: onAddItem,
                  icon: const Icon(Icons.add_rounded, size: 18),
                  label: const Text('Add Item'),
                ),
                FilledButton.tonalIcon(
                  onPressed: onScanReceipt,
                  icon: const Icon(Icons.receipt_long_rounded, size: 18),
                  label: const Text('Scan Receipt'),
                ),
                FilledButton.tonalIcon(
                  onPressed: onOpenRecipes,
                  icon: const Icon(Icons.auto_awesome_rounded, size: 18),
                  label: const Text('AI Recipes'),
                ),
                FilledButton.tonalIcon(
                  onPressed: onOpenGrocery,
                  icon: const Icon(Icons.shopping_cart_rounded, size: 18),
                  label: const Text('Grocery'),
                ),
              ],
            ),
          ],
        ),
      ),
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
  static const _unitOptions = <String>[
    'pcs',
    'g',
    'kg',
    'ml',
    'l',
    'oz',
    'lb',
    'cup',
    'tbsp',
    'tsp',
    'pack',
    'Custom',
  ];

  static const _categoryOptions = <String>[
    'Produce',
    'Dairy',
    'Meat',
    'Pantry',
    'Frozen',
    'Bakery',
    'Beverages',
    'Snacks',
    'Spices',
    'Custom',
  ];

  late final TextEditingController _nameController =
      TextEditingController(text: widget.initial?.name ?? '');
  late final TextEditingController _quantityController =
      TextEditingController(text: widget.initial?.quantity.toString() ?? '1');
  late final TextEditingController _customUnitController =
      TextEditingController(
    text: _unitOptions.contains(widget.initial?.unit)
        ? ''
        : (widget.initial?.unit ?? ''),
  );
  late final TextEditingController _customCategoryController =
      TextEditingController(
    text: _categoryOptions.contains(widget.initial?.category)
        ? ''
        : (widget.initial?.category ?? ''),
  );

  late String _selectedUnit = _unitOptions.contains(widget.initial?.unit)
      ? (widget.initial?.unit ?? 'pcs')
      : 'Custom';
  late String _selectedCategory =
      _categoryOptions.contains(widget.initial?.category)
          ? (widget.initial?.category ?? 'Produce')
          : 'Custom';

  late DateTime _selectedDate = widget.initial?.expirationDate ??
      DateTime.now().add(const Duration(days: 7));
  late bool _isStaple = widget.initial?.isStaple ?? false;

  @override
  void dispose() {
    _nameController.dispose();
    _quantityController.dispose();
    _customUnitController.dispose();
    _customCategoryController.dispose();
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
                  child: DropdownButtonFormField<String>(
                    initialValue: _selectedUnit,
                    decoration: const InputDecoration(labelText: 'Unit'),
                    items: _unitOptions
                        .map(
                          (unit) => DropdownMenuItem<String>(
                            value: unit,
                            child: Text(unit),
                          ),
                        )
                        .toList(growable: false),
                    onChanged: (value) {
                      if (value == null) return;
                      setState(() => _selectedUnit = value);
                    },
                  ),
                ),
              ],
            ),
            if (_selectedUnit == 'Custom') ...[
              const SizedBox(height: AppSpacing.sm),
              TextField(
                controller: _customUnitController,
                decoration: const InputDecoration(labelText: 'Custom Unit'),
              ),
            ],
            const SizedBox(height: AppSpacing.sm),
            DropdownButtonFormField<String>(
              initialValue: _selectedCategory,
              decoration: const InputDecoration(labelText: 'Category'),
              items: _categoryOptions
                  .map(
                    (category) => DropdownMenuItem<String>(
                      value: category,
                      child: Text(category),
                    ),
                  )
                  .toList(growable: false),
              onChanged: (value) {
                if (value == null) return;
                setState(() => _selectedCategory = value);
              },
            ),
            if (_selectedCategory == 'Custom') ...[
              const SizedBox(height: AppSpacing.sm),
              TextField(
                controller: _customCategoryController,
                decoration: const InputDecoration(labelText: 'Custom Category'),
              ),
            ],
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
                  final resolvedUnit = _selectedUnit == 'Custom'
                      ? _customUnitController.text.trim()
                      : _selectedUnit;
                  final resolvedCategory = _selectedCategory == 'Custom'
                      ? _customCategoryController.text.trim()
                      : _selectedCategory;
                  await ref.read(pantryNotifierProvider.notifier).upsert(
                        id: widget.initial?.id,
                        name: _nameController.text.trim(),
                        quantity:
                            double.tryParse(_quantityController.text.trim()) ??
                                1,
                        unit: resolvedUnit.isEmpty ? 'pcs' : resolvedUnit,
                        expirationDate: _selectedDate,
                        category: resolvedCategory.isEmpty
                            ? 'Produce'
                            : resolvedCategory,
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
