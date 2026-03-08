import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/design_tokens.dart';
import '../providers/preferences_notifier.dart';
import 'onboarding_screen.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final _dietaryController = TextEditingController();
  final _allergyController = TextEditingController();
  final _cuisineController = TextEditingController();

  @override
  void dispose() {
    _dietaryController.dispose();
    _allergyController.dispose();
    _cuisineController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(preferencesNotifierProvider);

    if (!state.isLoading) {
      _dietaryController.text =
          state.preferences.dietaryRestrictions.join(', ');
      _allergyController.text = state.preferences.allergies.join(', ');
      _cuisineController.text = state.preferences.cuisinePreferences.join(', ');
    }

    return Scaffold(
      body: SafeArea(
        top: true,
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: ListView(
            children: [
              Text('Settings',
                  style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: AppSpacing.md),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Dietary preferences',
                          style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: AppSpacing.sm),
                      TextField(
                        controller: _dietaryController,
                        decoration: const InputDecoration(
                            labelText: 'Dietary restrictions'),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      TextField(
                        controller: _allergyController,
                        decoration:
                            const InputDecoration(labelText: 'Allergies'),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      TextField(
                        controller: _cuisineController,
                        decoration: const InputDecoration(
                            labelText: 'Cuisine preferences'),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: state.isLoading
                              ? null
                              : () async {
                                  await ref
                                      .read(
                                          preferencesNotifierProvider.notifier)
                                      .save(
                                        state.preferences.copyWith(
                                          dietaryRestrictions:
                                              _split(_dietaryController.text),
                                          allergies:
                                              _split(_allergyController.text),
                                          cuisinePreferences:
                                              _split(_cuisineController.text),
                                        ),
                                      );
                                  if (!context.mounted) return;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content: Text('Preferences updated')),
                                  );
                                },
                          child: const Text('Update Preferences'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.all(AppSpacing.md),
                  title: const Text('Onboarding'),
                  subtitle:
                      const Text('Re-run your setup flow to update defaults.'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const OnboardingScreen(),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.all(AppSpacing.md),
                  title: const Text('AI Provider'),
                  subtitle: const Text(
                    'Uses .env configuration for model and key. Update .env to switch providers.',
                  ),
                  leading: const Icon(Icons.auto_awesome_rounded),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Card(
                color: const Color(0xFFFFF2F2),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Danger zone',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: AppColors.danger,
                                ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      const Text(
                          'Clear pantry, grocery list, and local preferences.'),
                      const SizedBox(height: AppSpacing.sm),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.tonal(
                          onPressed: state.isLoading
                              ? null
                              : () async {
                                  await ref
                                      .read(
                                          preferencesNotifierProvider.notifier)
                                      .clearAllData();
                                  if (!context.mounted) return;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content: Text('Local data cleared')),
                                  );
                                },
                          child: const Text('Clear Local Data'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                'Smart Pantry v2',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<String> _split(String input) {
    return input
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList(growable: false);
  }
}
