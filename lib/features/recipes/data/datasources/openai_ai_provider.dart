import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../../../../core/ai/prompting/system_instructions.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/network/ai_provider.dart';

class OpenAIAIProvider implements AIProvider {
  const OpenAIAIProvider(this.dio);

  final Dio dio;

  @override
  Future<String> generateCompletion(String prompt) async {
    try {
      final model = dotenv.env['OPENAI_MODEL'] ?? 'gpt-4o-mini';
      final maxTokens = _maxTokensForPrompt(prompt);
      final response = await dio.post<Map<String, dynamic>>(
        '/chat/completions',
        data: {
          'model': model,
          'temperature': 0.0,
          'top_p': 1.0,
          'max_tokens': maxTokens,
          'response_format': {'type': 'json_object'},
          'messages': [
            {'role': 'system', 'content': smartPantrySystemInstructions},
            {'role': 'user', 'content': prompt},
          ],
        },
      );

      final content = response.data?['choices']?[0]?['message']?['content'];
      if (content is! String || content.trim().isEmpty) {
        throw const Failure('AI response content was empty');
      }

      return content;
    } on DioException catch (error) {
      throw Failure('OpenAI request failed: ${error.message}');
    }
  }

  int _maxTokensForPrompt(String prompt) {
    if (prompt.contains('SCHEMA_VERSION: receipt-parsing.v1')) return 1800;
    if (prompt.contains('SCHEMA_VERSION: recipe-generation-substitutions.v1')) {
      return 2600;
    }
    if (prompt.contains('SCHEMA_VERSION: weekly-waste-insight.v1')) return 1800;
    return 2000;
  }
}
