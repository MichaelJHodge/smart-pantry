import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pantry/core/theme/app_theme.dart';
import 'package:smart_pantry/core/utils/providers.dart';
import 'package:smart_pantry/features/pantry/domain/entities/pantry_item.dart';
import 'package:smart_pantry/features/pantry/domain/repositories/pantry_repository.dart';
import 'package:smart_pantry/features/pantry/presentation/screens/pantry_root_screen.dart';

class _FakePantryRepository implements PantryRepository {
  _FakePantryRepository(this._items);

  final List<PantryItem> _items;

  @override
  Future<void> clear() async => _items.clear();

  @override
  Future<void> deleteItem(String id) async {
    _items.removeWhere((item) => item.id == id);
  }

  @override
  Future<List<PantryItem>> getItems() async => List<PantryItem>.from(_items);

  @override
  Future<void> upsertItem(PantryItem item) async {
    _items.removeWhere((existing) => existing.id == item.id);
    _items.add(item);
  }
}

Widget _buildApp(List<PantryItem> items) {
  return ProviderScope(
    overrides: [
      pantryRepositoryProvider.overrideWithValue(_FakePantryRepository(items)),
    ],
    child: MaterialApp(
      theme: AppTheme.light(),
      home: const PantryRootScreen(),
    ),
  );
}

void main() {
  List<PantryItem> makeItems(int count) {
    final now = DateTime(2026, 1, 3);
    return List.generate(
      count,
      (index) => PantryItem(
        id: '$index',
        name: 'Item $index',
        quantity: 1 + (index % 3),
        unit: 'pcs',
        expirationDate: now.add(Duration(days: 2 + index)),
        category: index.isEven ? 'Produce' : 'Dairy',
        createdAt: now,
      ),
    );
  }

  testWidgets('bottom navigation renders Inventory, Scan, Insights',
      (tester) async {
    await tester.pumpWidget(_buildApp(makeItems(8)));
    await tester.pumpAndSettle();

    expect(find.byType(BottomNavigationBar), findsNothing);
    expect(find.text('Inventory'), findsWidgets);
    expect(find.text('Scan'), findsOneWidget);
    expect(find.text('Insights'), findsOneWidget);
  });

  testWidgets('inventory list scrolls through dense rows', (tester) async {
    await tester.pumpWidget(_buildApp(makeItems(30)));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Item 0'),
      220,
      scrollable: find.descendant(
        of: find.byKey(const ValueKey('inventory_list')),
        matching: find.byType(Scrollable),
      ),
    );
    expect(find.text('Item 0'), findsWidgets);
  });

  testWidgets('scan screen shows both scan features', (tester) async {
    await tester.pumpWidget(_buildApp(makeItems(4)));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Scan'));
    await tester.pumpAndSettle();

    expect(find.text('Scan Receipt'), findsOneWidget);
    expect(find.text('Smart Fridge Scan'), findsOneWidget);
    expect(find.text('Paste OCR Text'), findsOneWidget);
    expect(find.text('Run Fridge Scan'), findsOneWidget);
  });

  testWidgets('insights screen shows analytics cards', (tester) async {
    await tester.pumpWidget(_buildApp(makeItems(4)));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Insights'));
    await tester.pumpAndSettle();

    expect(find.text('Pantry Health'), findsOneWidget);
    expect(find.text('Weekly Waste'), findsOneWidget);
    expect(find.text('Low Inventory Summary'), findsOneWidget);
  });

  testWidgets('switching tabs preserves inventory search state',
      (tester) async {
    await tester.pumpWidget(_buildApp(makeItems(20)));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, 'Item 1');
    await tester.pump();

    await tester.tap(find.text('Scan'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Inventory'));
    await tester.pumpAndSettle();

    expect(find.text('Item 1'), findsWidgets);
  });

  testWidgets('swipe left removes an inventory item', (tester) async {
    await tester.pumpWidget(_buildApp(makeItems(3)));
    await tester.pumpAndSettle();

    final dismissiblesBefore =
        tester.widgetList<Dismissible>(find.byType(Dismissible)).length;
    expect(dismissiblesBefore, 3);

    await tester.drag(find.byType(Dismissible).first, const Offset(-500, 0));
    await tester.pumpAndSettle();

    final dismissiblesAfter =
        tester.widgetList<Dismissible>(find.byType(Dismissible)).length;
    expect(dismissiblesAfter, 2);
  });
}
