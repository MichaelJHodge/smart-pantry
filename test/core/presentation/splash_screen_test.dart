import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pantry/core/presentation/splash_screen.dart';
import 'package:smart_pantry/shared/widgets/brand_lockup.dart';

void main() {
  testWidgets('splash screen transitions to child after duration',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: SplashScreen(
          minDuration: Duration(milliseconds: 120),
          child: Scaffold(body: Center(child: Text('Main Content'))),
        ),
      ),
    );

    expect(find.byType(BrandLockup), findsOneWidget);
    expect(find.text('Main Content'), findsNothing);

    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();

    expect(find.text('Main Content'), findsOneWidget);
  });
}
