import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/presentation/splash_screen.dart';
import 'core/theme/app_theme.dart';
import 'features/grocery_list/presentation/screens/grocery_list_screen.dart';
import 'features/pantry/presentation/screens/pantry_root_screen.dart';
import 'features/preferences/presentation/providers/preferences_notifier.dart';
import 'features/preferences/presentation/screens/onboarding_screen.dart';
import 'features/preferences/presentation/screens/settings_screen.dart';
import 'features/recipes/presentation/screens/ai_meal_suggestions_screen.dart';
import 'shared/widgets/custom_bottom_nav_bar.dart';

class SmartPantryApp extends StatelessWidget {
  const SmartPantryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Pantry',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const _AppEntry(),
    );
  }
}

class _AppEntry extends ConsumerWidget {
  const _AppEntry();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(preferencesNotifierProvider);

    if (state.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (!state.preferences.onboardingCompleted) {
      return const OnboardingScreen(isFirstLaunchFlow: true);
    }

    return const SplashScreen(child: AppShell());
  }
}

class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    this.screens,
  });

  final List<Widget>? screens;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final screens = widget.screens ??
        [
          PantryRootScreen(
            onOpenRecipes: () => setState(() => _index = 1),
            onOpenGrocery: () => setState(() => _index = 2),
          ),
          const AIMealSuggestionsScreen(),
          const GroceryListScreen(),
          const SettingsScreen(),
        ];

    return Scaffold(
      body: IndexedStack(index: _index, children: screens),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _index,
        onTap: (value) => setState(() => _index = value),
        items: const [
          BottomNavItem(
            label: 'Pantry',
            icon: Icons.kitchen_outlined,
            activeIcon: Icons.kitchen_rounded,
          ),
          BottomNavItem(
            label: 'Recipes',
            icon: Icons.restaurant_menu_outlined,
            activeIcon: Icons.restaurant_menu_rounded,
          ),
          BottomNavItem(
            label: 'Grocery',
            icon: Icons.shopping_cart_outlined,
            activeIcon: Icons.shopping_cart_rounded,
          ),
          BottomNavItem(
            label: 'Settings',
            icon: Icons.settings_outlined,
            activeIcon: Icons.settings_rounded,
          ),
        ],
      ),
    );
  }
}
