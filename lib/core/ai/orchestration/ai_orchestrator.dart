import 'dart:developer' as developer;

import '../ai_exceptions.dart';
import '../ai_response_parser.dart';
import '../prompting/prompt_builder.dart';
import '../prompting/prompt_registry.dart';
import '../prompting/system_instructions.dart';
import 'ai_error.dart';
import 'ai_execution_config.dart';
import 'ai_provider.dart';
import 'ai_request.dart';
import 'ai_result.dart';

class AIOrchestrator {
  AIOrchestrator({
    required AIProvider provider,
    required PromptRegistry registry,
    required AIResponseParser parser,
    PromptBuilder? promptBuilder,
  })  : _provider = provider,
        _registry = registry,
        _parser = parser,
        _promptBuilder =
            promptBuilder ?? PromptBuilder(promptRegistry: registry);

  final AIProvider _provider;
  final PromptRegistry _registry;
  final AIResponseParser _parser;
  final PromptBuilder _promptBuilder;

  Future<AIResult<T>> execute<T>(AIRequest<T> request) async {
    final stopwatch = Stopwatch()..start();
    final schemaVersion = request.schemaVersion;
    final config = AIExecutionConfig.deterministicForSchema(schemaVersion);

    developer.log(
      'AI execution start',
      name: 'AIOrchestrator',
      error: 'schemaVersion=$schemaVersion',
    );

    try {
      _registry.templateFor(schemaVersion);
      final userPrompt = await _promptBuilder.buildPrompt(
        schemaVersion: schemaVersion,
        input: request.toInput(),
      );

      final rawResponse = await _provider.generate(
        systemPrompt: smartPantrySystemInstructions,
        userPrompt: userPrompt,
        config: config,
      );

      final firstPass = await _parseAndMap(request, rawResponse);
      if (firstPass case AISuccess<T>()) {
        _logLatency(schemaVersion, stopwatch.elapsedMilliseconds);
        return firstPass;
      }

      final firstError = (firstPass as AIFailure<T>).error;
      if (firstError is! SchemaValidationAIError &&
          firstError is! SemanticValidationAIError &&
          firstError is! ParsingAIError) {
        _logLatency(schemaVersion, stopwatch.elapsedMilliseconds);
        return firstPass;
      }

      developer.log(
        'AI validation failed, retrying with repair prompt',
        name: 'AIOrchestrator',
        error: 'schemaVersion=$schemaVersion',
      );

      final schema = await _promptBuilder.loadSchemaForVersion(schemaVersion);
      final repairPrompt = _promptBuilder.buildRepairPrompt(
        originalOutput: rawResponse,
        validationError: firstError.message,
        schema: schema,
      );

      try {
        final repairedResponse = await _provider.generate(
          systemPrompt: smartPantrySystemInstructions,
          userPrompt: repairPrompt,
          config: config,
        );

        final secondPass = await _parseAndMap(request, repairedResponse);
        if (secondPass case AISuccess<T>()) {
          _logLatency(schemaVersion, stopwatch.elapsedMilliseconds);
          return secondPass;
        }

        _logLatency(schemaVersion, stopwatch.elapsedMilliseconds);
        return AIFailure<T>(
          ExhaustedRetryAIError(
            schemaVersion: schemaVersion,
            attempts: 2,
            latencyMs: stopwatch.elapsedMilliseconds,
            message:
                'AI response failed validation after repair retry: ${(secondPass as AIFailure<T>).error.message}',
          ),
        );
      } catch (retryError) {
        _logLatency(schemaVersion, stopwatch.elapsedMilliseconds);
        return AIFailure<T>(
          ExhaustedRetryAIError(
            schemaVersion: schemaVersion,
            attempts: 2,
            latencyMs: stopwatch.elapsedMilliseconds,
            message: 'Repair retry failed: $retryError',
          ),
        );
      }
    } catch (error) {
      _logLatency(schemaVersion, stopwatch.elapsedMilliseconds);
      return AIFailure<T>(
        NetworkAIError(
          schemaVersion: schemaVersion,
          attempts: 1,
          latencyMs: stopwatch.elapsedMilliseconds,
          message: 'Network/provider failure during AI execution: $error',
        ),
      );
    }
  }

  Future<AIResult<T>> _parseAndMap<T>(AIRequest<T> request, String raw) async {
    final schemaVersion = request.schemaVersion;

    try {
      final dto = await _parseBySchemaVersion(schemaVersion, raw);
      final mapped = request.mapFromDto(dto);
      return AISuccess<T>(mapped);
    } on SchemaValidationException catch (error) {
      developer.log(
        'Schema validation failure',
        name: 'AIOrchestrator',
        error: 'schemaVersion=$schemaVersion, error=$error',
      );
      return AIFailure<T>(
        SchemaValidationAIError(
          schemaVersion: schemaVersion,
          attempts: 1,
          latencyMs: 0,
          message: error.toString(),
        ),
      );
    } on SemanticValidationException catch (error) {
      developer.log(
        'Semantic validation failure',
        name: 'AIOrchestrator',
        error: 'schemaVersion=$schemaVersion, error=$error',
      );
      return AIFailure<T>(
        SemanticValidationAIError(
          schemaVersion: schemaVersion,
          attempts: 1,
          latencyMs: 0,
          message: error.toString(),
        ),
      );
    } on AIParsingException catch (error) {
      developer.log(
        'AI parsing failure',
        name: 'AIOrchestrator',
        error: 'schemaVersion=$schemaVersion, error=$error',
      );
      return AIFailure<T>(
        ParsingAIError(
          schemaVersion: schemaVersion,
          attempts: 1,
          latencyMs: 0,
          message: error.toString(),
        ),
      );
    } catch (error) {
      developer.log(
        'Unexpected DTO mapping failure',
        name: 'AIOrchestrator',
        error: 'schemaVersion=$schemaVersion, error=$error',
      );
      return AIFailure<T>(
        ParsingAIError(
          schemaVersion: schemaVersion,
          attempts: 1,
          latencyMs: 0,
          message: 'DTO mapping failed: $error',
        ),
      );
    }
  }

  Future<dynamic> _parseBySchemaVersion(String schemaVersion, String raw) {
    switch (schemaVersion) {
      case 'receipt-parsing.v1':
        return _parser.parseReceiptParsing(raw);
      case 'recipe-generation-substitutions.v1':
        return _parser.parseRecipeGeneration(raw);
      case 'weekly-waste-insight.v1':
        return _parser.parseWeeklyWasteInsight(raw);
      default:
        throw ArgumentError('Unsupported schema version: $schemaVersion');
    }
  }

  void _logLatency(String schemaVersion, int latencyMs) {
    developer.log(
      'AI execution completed',
      name: 'AIOrchestrator',
      error: 'schemaVersion=$schemaVersion, latencyMs=$latencyMs',
    );
  }
}
