import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/design_tokens.dart';
import '../providers/preferences_notifier.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key, this.isFirstLaunchFlow = false});

  final bool isFirstLaunchFlow;

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _dietaryController = TextEditingController();
  final _allergyController = TextEditingController();
  final _cuisineController = TextEditingController();
  final _pageController = PageController();
  var _pageIndex = 0;

  static const _titles = [
    'Set your dietary style',
    'Add allergies and limits',
    'Pick favorite cuisines',
  ];

  static const _subtitles = [
    'Smart Pantry will bias meal suggestions toward your eating pattern.',
    'We will filter ingredients you avoid before recipe generation.',
    'AI suggestions will prioritize cuisines you actually enjoy.',
  ];

  @override
  void dispose() {
    _dietaryController.dispose();
    _allergyController.dispose();
    _cuisineController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(preferencesNotifierProvider);

    if (!state.isLoading && _dietaryController.text.isEmpty) {
      _dietaryController.text =
          state.preferences.dietaryRestrictions.join(', ');
      _allergyController.text = state.preferences.allergies.join(', ');
      _cuisineController.text = state.preferences.cuisinePreferences.join(', ');
    }

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Smart Pantry',
                  style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: AppSpacing.xs),
              Text(
                _titles[_pageIndex],
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 6),
              Text(
                _subtitles[_pageIndex],
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Expanded(
                child: PageView(
                  controller: _pageController,
                  onPageChanged: (value) => setState(() => _pageIndex = value),
                  children: [
                    _OnboardingPage(
                      label: 'Dietary restrictions',
                      hintText: 'vegetarian, low-carb, pescatarian',
                      controller: _dietaryController,
                      quickChoices: const [
                        'Vegetarian',
                        'Vegan',
                        'Low-Carb',
                        'High-Protein',
                      ],
                    ),
                    _OnboardingPage(
                      label: 'Allergies',
                      hintText: 'nuts, shellfish, dairy',
                      controller: _allergyController,
                      quickChoices: const [
                        'Nuts',
                        'Dairy',
                        'Gluten',
                        'Shellfish',
                      ],
                    ),
                    _OnboardingPage(
                      label: 'Cuisine preferences',
                      hintText: 'Mediterranean, Japanese, Mexican',
                      controller: _cuisineController,
                      quickChoices: const [
                        'Mediterranean',
                        'Japanese',
                        'Mexican',
                        'Indian',
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  3,
                  (index) => AnimatedContainer(
                    duration: AppMotion.fast,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: _pageIndex == index ? 22 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: _pageIndex == index
                          ? AppColors.primary
                          : AppColors.border,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: state.isLoading ? null : _continueOrSave,
                  child: Text(_pageIndex == 2 ? 'Finish Setup' : 'Continue'),
                ),
              ),
              if (!widget.isFirstLaunchFlow) ...[
                const SizedBox(height: AppSpacing.xs),
                SizedBox(
                  width: double.infinity,
                  child: TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Cancel'),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _continueOrSave() async {
    if (_pageIndex < 2) {
      await _pageController.nextPage(
        duration: AppMotion.medium,
        curve: Curves.easeOutCubic,
      );
      return;
    }

    final notifier = ref.read(preferencesNotifierProvider.notifier);
    final current = ref.read(preferencesNotifierProvider).preferences;
    await notifier.save(
      current.copyWith(
        dietaryRestrictions: _split(_dietaryController.text),
        allergies: _split(_allergyController.text),
        cuisinePreferences: _split(_cuisineController.text),
        onboardingCompleted: true,
      ),
    );

    if (!mounted) return;
    if (!widget.isFirstLaunchFlow) Navigator.of(context).pop();
  }

  List<String> _split(String input) {
    return input
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList(growable: false);
  }
}

class _OnboardingPage extends StatelessWidget {
  const _OnboardingPage({
    required this.label,
    required this.hintText,
    required this.controller,
    required this.quickChoices,
  });

  final String label;
  final String hintText;
  final TextEditingController controller;
  final List<String> quickChoices;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadii.card),
            boxShadow: const [
              BoxShadow(
                color: Color(0x12000000),
                blurRadius: 16,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
                children: quickChoices.map((choice) {
                  return ChoiceChip(
                    label: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.xs,
                        vertical: 4,
                      ),
                      child: Text(choice),
                    ),
                    selected: _containsChoice(controller.text, choice),
                    onSelected: (_) => _toggleChoice(controller, choice),
                  );
                }).toList(growable: false),
              ),
              const SizedBox(height: AppSpacing.sm),
              TextField(
                controller: controller,
                minLines: 2,
                maxLines: 2,
                decoration: InputDecoration(hintText: hintText),
              ),
            ],
          ),
        ),
      ],
    );
  }

  bool _containsChoice(String text, String choice) {
    final values = text
        .split(',')
        .map((value) => value.trim().toLowerCase())
        .where((value) => value.isNotEmpty);
    return values.contains(choice.toLowerCase());
  }

  void _toggleChoice(TextEditingController controller, String choice) {
    final values = controller.text
        .split(',')
        .map((value) => value.trim())
        .where((value) => value.isNotEmpty)
        .toSet();

    if (values.contains(choice)) {
      values.remove(choice);
    } else {
      values.add(choice);
    }
    controller.text = values.join(', ');
    controller.selection = TextSelection.fromPosition(
      TextPosition(offset: controller.text.length),
    );
  }
}
