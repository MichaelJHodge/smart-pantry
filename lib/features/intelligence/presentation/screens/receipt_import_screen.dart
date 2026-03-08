import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/theme/design_tokens.dart';
import '../providers/receipt_import_notifier.dart';

class ReceiptImportScreen extends ConsumerStatefulWidget {
  const ReceiptImportScreen({super.key});

  @override
  ConsumerState<ReceiptImportScreen> createState() =>
      _ReceiptImportScreenState();
}

class _ReceiptImportScreenState extends ConsumerState<ReceiptImportScreen> {
  final _textController = TextEditingController();
  final _picker = ImagePicker();
  String? _selectedImagePath;

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(receiptImportNotifierProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Import Receipt')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Scan a receipt photo or paste OCR text. Review detected items before importing.',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Expanded(
                    child: FilledButton.tonalIcon(
                      onPressed: state.isLoading
                          ? null
                          : () => _pickAndParse(ImageSource.camera),
                      icon: const Icon(Icons.photo_camera_outlined),
                      label: const Text('Use Camera'),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Expanded(
                    child: FilledButton.tonalIcon(
                      onPressed: state.isLoading
                          ? null
                          : () => _pickAndParse(ImageSource.gallery),
                      icon: const Icon(Icons.photo_library_outlined),
                      label: const Text('Pick Photo'),
                    ),
                  ),
                ],
              ),
              if (_selectedImagePath != null) ...[
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Selected image: ${_selectedImagePath!.split('/').last}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
              ],
              const SizedBox(height: AppSpacing.sm),
              TextField(
                controller: _textController,
                minLines: 6,
                maxLines: 8,
                decoration: const InputDecoration(
                  hintText: 'Example: Whole milk 1 l \$3.59',
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: state.isLoading
                      ? null
                      : () => ref
                          .read(receiptImportNotifierProvider.notifier)
                          .parseRawText(_textController.text),
                  child: const Text('Parse Receipt'),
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
                                  'Could not parse receipt yet',
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Try another image, or paste receipt text below.',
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
                      return const Center(
                        child: Text('No receipt parsed yet.'),
                      );
                    }

                    return ListView(
                      children: [
                        Text(
                          '${result.receipt.storeName} • ${result.receipt.items.length} items',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        if (result.receipt.items.isEmpty)
                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(AppSpacing.md),
                              child: Text(
                                'No pantry-eligible line items were detected from this receipt. Try a tighter crop around item lines.',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(color: AppColors.textSecondary),
                              ),
                            ),
                          ),
                        ...result.receipt.items.map((item) {
                          final low = item.confidence < 0.75;
                          return Card(
                            color: low ? const Color(0xFFFFF2F2) : null,
                            child: ListTile(
                              title: Text(item.normalizedName),
                              subtitle: Text(
                                '${item.quantity} ${item.unit} • ${item.category} • \$${item.price.toStringAsFixed(2)}',
                              ),
                              trailing:
                                  Text('${(item.confidence * 100).round()}%'),
                            ),
                          );
                        }),
                        if (result.lowConfidenceItems.isNotEmpty)
                          const Padding(
                            padding: EdgeInsets.only(top: AppSpacing.xs),
                            child: Text(
                              'Low confidence lines require review.',
                              style: TextStyle(color: AppColors.danger),
                            ),
                          ),
                        const SizedBox(height: AppSpacing.sm),
                        FilledButton.tonal(
                          onPressed: state.isLoading ||
                                  result.pantryItemsToUpsert.isEmpty
                              ? null
                              : () async {
                                  final navigator = Navigator.of(context);
                                  await ref
                                      .read(receiptImportNotifierProvider
                                          .notifier)
                                      .confirmAndImport();
                                  if (!mounted) return;
                                  navigator.pop();
                                },
                          child: const Text('Confirm & Add to Pantry'),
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

  Future<void> _pickAndParse(ImageSource source) async {
    final image = await _picker.pickImage(
      source: source,
      imageQuality: 85,
    );
    if (image == null) return;
    if (!mounted) return;
    setState(() => _selectedImagePath = image.path);
    await ref
        .read(receiptImportNotifierProvider.notifier)
        .parseImage(image.path);
  }
}
