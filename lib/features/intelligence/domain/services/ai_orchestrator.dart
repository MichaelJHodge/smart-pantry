import 'dart:developer' as developer;

import '../../../../core/ai/ai_exceptions.dart';
import '../../../../core/ai/ai_response_parser.dart';
import '../../../../core/ai/ai_schema_registry.dart';
import '../../../../core/ai/prompting/prompt_builder.dart';
import '../../../../core/ai/prompting/prompt_registry.dart';
import '../../../../core/network/ai_provider.dart';

enum AIWorkflow {
  receiptParsing,
  recipeGenerationWithSubstitutions,
  weeklyWasteInsights,
}

class AIParsingFailure {
  const AIParsingFailure({
    required this.workflow,
    required this.message,
    required this.attempts,
    this.lastRawResponse,
  });

  final AIWorkflow workflow;
  final String message;
  final int attempts;
  final String? lastRawResponse;
}

class AIOrchestratorResult<T> {
  const AIOrchestratorResult.success(this.data)
      : failure = null,
        isRecoverable = false;

  const AIOrchestratorResult.failure(this.failure)
      : data = null,
        isRecoverable = true;

  final T? data;
  final AIParsingFailure? failure;
  final bool isRecoverable;

  bool get isSuccess => data != null;
}

class AIOrchestrator {
  AIOrchestrator(this.provider, this.parser, {PromptBuilder? promptBuilder})
      : _promptBuilder = promptBuilder ??
            PromptBuilder(promptRegistry: const PromptRegistry());

  final AIProvider provider;
  final AIResponseParser parser;
  final PromptBuilder _promptBuilder;

  Future<AIOrchestratorResult<T>> runWorkflow<T>(
    AIWorkflow workflow,
    Map<String, dynamic> payload, {
    required Future<T> Function(String raw) parse,
  }) async {
    final schemaVersion = _schemaVersionFor(workflow);
    final prompt = await _promptBuilder.buildPrompt(
      schemaVersion: schemaVersion,
      input: payload,
    );
    String? raw;

    try {
      raw = await provider.generateCompletion(prompt);
      final parsed = await parse(raw);
      return AIOrchestratorResult.success(parsed);
    } on SchemaValidationException catch (error) {
      return _retryOrFail(
        workflow: workflow,
        schemaVersion: schemaVersion,
        payload: payload,
        previousError: error,
        previousRaw: raw,
        parse: parse,
      );
    } on SemanticValidationException catch (error) {
      return _retryOrFail(
        workflow: workflow,
        schemaVersion: schemaVersion,
        payload: payload,
        previousError: error,
        previousRaw: raw,
        parse: parse,
      );
    } on AIParsingException catch (error) {
      return _retryOrFail(
        workflow: workflow,
        schemaVersion: schemaVersion,
        payload: payload,
        previousError: error,
        previousRaw: raw,
        parse: parse,
      );
    } catch (error) {
      developer.log(
        'Unexpected parsing failure in ${workflow.name}',
        name: 'AIOrchestrator',
        error: error,
      );
      return AIOrchestratorResult.failure(
        AIParsingFailure(
          workflow: workflow,
          message: 'Unexpected parsing failure: $error',
          attempts: 1,
          lastRawResponse: raw,
        ),
      );
    }
  }

  Future<AIOrchestratorResult<T>> _retryOrFail<T>({
    required AIWorkflow workflow,
    required String schemaVersion,
    required Map<String, dynamic> payload,
    required Object previousError,
    required String? previousRaw,
    required Future<T> Function(String raw) parse,
  }) async {
    final schema = await _promptBuilder.loadSchemaForVersion(schemaVersion);
    final correctionPrompt = _promptBuilder.buildRepairPrompt(
      originalOutput: previousRaw ?? '{}',
      validationError: previousError.toString(),
      schema: schema,
    );

    try {
      final retriedRaw = await provider.generateCompletion(correctionPrompt);
      final parsed = await parse(retriedRaw);
      return AIOrchestratorResult.success(parsed);
    } catch (retryError) {
      developer.log(
        'Validation failed after retry in ${workflow.name}',
        name: 'AIOrchestrator',
        error: retryError,
      );
      return AIOrchestratorResult.failure(
        AIParsingFailure(
          workflow: workflow,
          message:
              'Validation failed after retry. First: $previousError; Retry: $retryError',
          attempts: 2,
          lastRawResponse: previousRaw,
        ),
      );
    }
  }

  String _schemaVersionFor(AIWorkflow workflow) {
    switch (workflow) {
      case AIWorkflow.receiptParsing:
        return AISchemaRegistry.receiptParsing;
      case AIWorkflow.recipeGenerationWithSubstitutions:
        return AISchemaRegistry.recipeGeneration;
      case AIWorkflow.weeklyWasteInsights:
        return AISchemaRegistry.weeklyWasteInsight;
    }
  }
}
