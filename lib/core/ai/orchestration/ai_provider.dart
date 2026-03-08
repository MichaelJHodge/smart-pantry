import '../../network/ai_provider.dart' as legacy;
import 'ai_execution_config.dart';

abstract class AIProvider {
  Future<String> generate({
    required String systemPrompt,
    required String userPrompt,
    required AIExecutionConfig config,
  });
}

class LegacyAIProviderAdapter implements AIProvider {
  const LegacyAIProviderAdapter(this._legacyProvider);

  final legacy.AIProvider _legacyProvider;

  @override
  Future<String> generate({
    required String systemPrompt,
    required String userPrompt,
    required AIExecutionConfig config,
  }) {
    final mergedPrompt = '''
SYSTEM_INSTRUCTIONS:
$systemPrompt

USER_PROMPT:
$userPrompt
''';
    return _legacyProvider.generateCompletion(mergedPrompt);
  }
}
