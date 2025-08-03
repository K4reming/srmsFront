import 'package:equatable/equatable.dart';

/// Base class for all failures in the application
abstract class Failure extends Equatable {
  const Failure(this.message, [this.code]);

  final String message;
  final String? code;

  @override
  List<Object?> get props => [message, code];
}

/// Server failure
class ServerFailure extends Failure {
  const ServerFailure(super.message, [super.code]);
}

/// Network failure
class NetworkFailure extends Failure {
  const NetworkFailure(super.message, [super.code]);
}

/// Cache failure
class CacheFailure extends Failure {
  const CacheFailure(super.message, [super.code]);
}

/// Authentication failure
class AuthFailure extends Failure {
  const AuthFailure(super.message, [super.code]);
}

/// Validation failure
class ValidationFailure extends Failure {
  const ValidationFailure(super.message, [super.code]);
}

/// Permission failure
class PermissionFailure extends Failure {
  const PermissionFailure(super.message, [super.code]);
}

/// Unknown failure
class UnknownFailure extends Failure {
  const UnknownFailure(super.message, [super.code]);
}
