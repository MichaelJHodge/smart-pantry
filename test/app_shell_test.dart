import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pantry/app.dart';
import 'package:smart_pantry/shared/widgets/custom_bottom_nav_bar.dart';

void main() {
  testWidgets('app shell renders a single bottom navigation bar',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: AppShell(
          screens: [
            Scaffold(body: Center(child: Text('Pantry Screen'))),
            Scaffold(body: Center(child: Text('Recipes Screen'))),
            Scaffold(body: Center(child: Text('Grocery Screen'))),
            Scaffold(body: Center(child: Text('Settings Screen'))),
          ],
        ),
      ),
    );

    expect(find.byType(CustomBottomNavBar), findsOneWidget);
    expect(find.byType(BottomNavigationBar), findsNothing);
    expect(find.byType(AppShell), findsOneWidget);
    expect(find.text('Pantry Screen'), findsOneWidget);
  });
}
