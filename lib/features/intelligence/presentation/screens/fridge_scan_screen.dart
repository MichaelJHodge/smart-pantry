import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/theme/design_tokens.dart';
import '../providers/fridge_scan_notifier.dart';

class FridgeScanScreen extends ConsumerWidget {
  const FridgeScanScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(fridgeScanNotifierProvider);
    final picker = ImagePicker();

    return Scaffold(
      appBar: AppBar(title: const Text('Smart Fridge Scan')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: state.isLoading
                      ? null
                      : () async {
                          final image = await picker.pickImage(
                            source: ImageSource.camera,
                            imageQuality: 85,
                          );
                          if (image == null || !context.mounted) return;
                          await ref
                              .read(fridgeScanNotifierProvider.notifier)
                              .scan(image.path);
                        },
                  icon: const Icon(Icons.photo_camera_outlined),
                  label: const Text('Scan With Camera'),
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              SizedBox(
                width: double.infinity,
                child: FilledButton.tonalIcon(
                  onPressed: state.isLoading
                      ? null
                      : () async {
                          final image = await picker.pickImage(
                            source: ImageSource.gallery,
                            imageQuality: 85,
                          );
                          if (image == null || !context.mounted) return;
                          await ref
                              .read(fridgeScanNotifierProvider.notifier)
                              .scan(image.path);
                        },
                  icon: const Icon(Icons.photo_library_outlined),
                  label: const Text('Choose Fridge Photo'),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Expanded(
                child: Builder(
                  builder: (_) {
                    if (state.isLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (state.error != null) {
                      return Center(
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(AppSpacing.md),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.error_outline_rounded),
                                const SizedBox(height: AppSpacing.xs),
                                Text(
                                  'Fridge scan failed',
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Try a clearer fridge photo with better lighting.',
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                          color: AppColors.textSecondary),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }
                    final result = state.result;
                    if (result == null) {
                      return const Center(child: Text('No scan yet.'));
                    }

                    return ListView(
                      children: [
                        ...result.detections.map((detection) {
                          final selected =
                              state.selectedNames.contains(detection.name);
                          final uncertain = detection.confidence < 0.75;
                          return Card(
                            color: uncertain ? const Color(0xFFFFF7E8) : null,
                            child: CheckboxListTile(
                              value: selected,
                              onChanged: (_) => ref
                                  .read(fridgeScanNotifierProvider.notifier)
                                  .toggleSelection(detection.name),
                              title: Text(detection.name),
                              subtitle: Text(
                                'Count: ${detection.estimatedCount} • Confidence ${(detection.confidence * 100).round()}%',
                              ),
                            ),
                          );
                        }),
                        const SizedBox(height: AppSpacing.sm),
                        FilledButton.tonal(
                          onPressed: () async {
                            await ref
                                .read(fridgeScanNotifierProvider.notifier)
                                .confirmAndApply();
                            if (!context.mounted) return;
                            Navigator.pop(context);
                          },
                          child: const Text('Confirm Pantry Update'),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
