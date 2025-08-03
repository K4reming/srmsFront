import 'package:srms/app/core/utils/result.dart';
import 'package:srms/app/core/error/failures.dart';

/// Base class for all use cases
abstract class UseCase<Type, Params> {
  /// Execute the use case
  Future<Result<Type, Failure>> call(Params params);
}

/// Use case that doesn't require parameters
abstract class NoParamsUseCase<Type> {
  /// Execute the use case without parameters
  Future<Result<Type, Failure>> call();
}

/// Parameters for use cases that don't require any
class NoParams {
  const NoParams();
}
