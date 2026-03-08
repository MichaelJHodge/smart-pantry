import 'package:flutter/material.dart';

import '../../../../core/theme/design_tokens.dart';
import '../../../../shared/widgets/brand_lockup.dart';
import 'insights_screen.dart';
import 'inventory_screen.dart';
import 'scan_screen.dart';

class PantryRootScreen extends StatefulWidget {
  const PantryRootScreen({
    super.key,
    this.onOpenRecipes,
    this.onOpenGrocery,
  });

  final VoidCallback? onOpenRecipes;
  final VoidCallback? onOpenGrocery;

  @override
  State<PantryRootScreen> createState() => _PantryRootScreenState();
}

class _PantryRootScreenState extends State<PantryRootScreen> {
  int _index = 0;

  static const _tabs = [
    InventoryScreen(),
    ScanScreen(),
    InsightsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: true,
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.sm,
                AppSpacing.md,
                AppSpacing.xs,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: BrandLockup(
                  compact: true,
                  showTagline: false,
                  // showTagline: _index == 0,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                0,
                AppSpacing.md,
                AppSpacing.xs,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF3F2),
                  borderRadius: BorderRadius.circular(AppRadii.pill),
                ),
                padding: const EdgeInsets.all(4),
                child: Row(
                  children: [
                    _SegmentTab(
                      label: 'Inventory',
                      selected: _index == 0,
                      onTap: () => setState(() => _index = 0),
                    ),
                    _SegmentTab(
                      label: 'Scan',
                      selected: _index == 1,
                      onTap: () => setState(() => _index = 1),
                    ),
                    _SegmentTab(
                      label: 'Insights',
                      selected: _index == 2,
                      onTap: () => setState(() => _index = 2),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: IndexedStack(
                index: _index,
                children: [
                  InventoryScreen(
                    onOpenScanHub: () => setState(() => _index = 1),
                    onOpenRecipes: widget.onOpenRecipes,
                    onOpenGrocery: widget.onOpenGrocery,
                  ),
                  _tabs[1],
                  _tabs[2],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SegmentTab extends StatelessWidget {
  const _SegmentTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: selected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(AppRadii.pill),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: selected ? AppColors.primary : AppColors.textSecondary,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
          ),
        ),
      ),
    );
  }
}
