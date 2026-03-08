class SchemaValidationException implements Exception {
  SchemaValidationException(this.message, {this.errors = const []});

  final String message;
  final List<String> errors;

  @override
  String toString() =>
      'SchemaValidationException: $message ${errors.join('; ')}';
}

class SemanticValidationException implements Exception {
  SemanticValidationException(this.message, {this.errors = const []});

  final String message;
  final List<String> errors;

  @override
  String toString() =>
      'SemanticValidationException: $message ${errors.join('; ')}';
}

class AIParsingException implements Exception {
  AIParsingException(this.message, {this.cause});

  final String message;
  final Object? cause;

  @override
  String toString() => 'AIParsingException: $message';
}
