abstract class AIError {
  const AIError({
    required this.schemaVersion,
    required this.message,
    required this.attempts,
    required this.latencyMs,
  });

  final String schemaVersion;
  final String message;
  final int attempts;
  final int latencyMs;
}

class NetworkAIError extends AIError {
  const NetworkAIError({
    required super.schemaVersion,
    required super.message,
    required super.attempts,
    required super.latencyMs,
  });
}

class SchemaValidationAIError extends AIError {
  const SchemaValidationAIError({
    required super.schemaVersion,
    required super.message,
    required super.attempts,
    required super.latencyMs,
  });
}

class SemanticValidationAIError extends AIError {
  const SemanticValidationAIError({
    required super.schemaVersion,
    required super.message,
    required super.attempts,
    required super.latencyMs,
  });
}

class ParsingAIError extends AIError {
  const ParsingAIError({
    required super.schemaVersion,
    required super.message,
    required super.attempts,
    required super.latencyMs,
  });
}

class ExhaustedRetryAIError extends AIError {
  const ExhaustedRetryAIError({
    required super.schemaVersion,
    required super.message,
    required super.attempts,
    required super.latencyMs,
  });
}
