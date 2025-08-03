/// A simple Result type for handling success and failure cases
abstract class Result<T, E> {
  const Result();

  /// Creates a success result
  factory Result.success(T value) = Success<T, E>;

  /// Creates a failure result
  factory Result.failure(E error) = ResultFailure<T, E>;

  /// Returns true if this is a success result
  bool get isSuccess => this is Success<T, E>;

  /// Returns true if this is a failure result
  bool get isFailure => this is ResultFailure<T, E>;

  /// Gets the success value or null
  T? get value => isSuccess ? (this as Success<T, E>).value : null;

  /// Gets the error value or null
  E? get error => isFailure ? (this as ResultFailure<T, E>).error : null;

  /// Transforms the success value
  Result<R, E> map<R>(R Function(T) transform) {
    if (isSuccess) {
      return Result.success(transform((this as Success<T, E>).value));
    }
    return Result.failure((this as ResultFailure<T, E>).error);
  }

  /// Transforms the error value
  Result<T, R> mapError<R>(R Function(E) transform) {
    if (isFailure) {
      return Result.failure(transform((this as ResultFailure<T, E>).error));
    }
    return Result.success((this as Success<T, E>).value);
  }

  /// Executes a function based on the result type
  R fold<R>(R Function(E) onFailure, R Function(T) onSuccess) {
    if (isSuccess) {
      return onSuccess((this as Success<T, E>).value);
    }
    return onFailure((this as ResultFailure<T, E>).error);
  }
}

/// Success result implementation
class Success<T, E> extends Result<T, E> {
  const Success(this.value);

  final T value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Success<T, E> &&
          runtimeType == other.runtimeType &&
          value == other.value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => 'Success($value)';
}

/// Failure result implementation
class ResultFailure<T, E> extends Result<T, E> {
  const ResultFailure(this.error);

  final E error;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ResultFailure<T, E> &&
          runtimeType == other.runtimeType &&
          error == other.error;

  @override
  int get hashCode => error.hashCode;

  @override
  String toString() => 'ResultFailure($error)';
}
