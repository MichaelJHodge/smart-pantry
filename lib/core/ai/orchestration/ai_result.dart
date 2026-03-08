import 'ai_error.dart';

sealed class AIResult<T> {
  const AIResult();
}

class AISuccess<T> extends AIResult<T> {
  const AISuccess(this.data);

  final T data;
}

class AIFailure<T> extends AIResult<T> {
  const AIFailure(this.error);

  final AIError error;
}
