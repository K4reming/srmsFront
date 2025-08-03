import 'package:dio/dio.dart';
import 'package:srms/app/core/error/exceptions.dart';
import 'package:srms/app/core/error/failures.dart';

/// Utility class for mapping exceptions to failures
class ErrorMapper {
  /// Maps exceptions to appropriate failures
  static Failure mapExceptionToFailure(Exception exception) {
    if (exception is ServerException) {
      return ServerFailure(exception.message, exception.code);
    } else if (exception is NetworkException) {
      return NetworkFailure(exception.message, exception.code);
    } else if (exception is CacheException) {
      return CacheFailure(exception.message, exception.code);
    } else if (exception is AuthException) {
      return AuthFailure(exception.message, exception.code);
    } else if (exception is ValidationException) {
      return ValidationFailure(exception.message, exception.code);
    } else if (exception is PermissionException) {
      return PermissionFailure(exception.message, exception.code);
    } else if (exception is DioException) {
      return _mapDioExceptionToFailure(exception);
    } else {
      return UnknownFailure(exception.toString());
    }
  }

  /// Maps Dio exceptions to appropriate failures
  static Failure _mapDioExceptionToFailure(DioException exception) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkFailure('Connection timeout');

      case DioExceptionType.badResponse:
        final statusCode = exception.response?.statusCode;
        if (statusCode != null) {
          if (statusCode >= 400 && statusCode < 500) {
            if (statusCode == 401) {
              return const AuthFailure('Unauthorized access');
            } else if (statusCode == 403) {
              return const PermissionFailure('Access forbidden');
            } else if (statusCode == 422) {
              final message = exception.response?.data?['message'];
              return ValidationFailure(
                message is String ? message : 'Validation error',
              );
            }
            final message = exception.response?.data?['message'];
            return ServerFailure(
              message is String ? message : 'Client error',
              statusCode.toString(),
            );
          } else if (statusCode >= 500) {
            return ServerFailure(
              'Internal server error',
              statusCode.toString(),
            );
          }
        }
        return const ServerFailure('Unknown server error');

      case DioExceptionType.cancel:
        return const NetworkFailure('Request cancelled');

      case DioExceptionType.connectionError:
        return const NetworkFailure('No internet connection');

      case DioExceptionType.badCertificate:
        return const NetworkFailure('Certificate error');

      case DioExceptionType.unknown:
        return UnknownFailure(exception.message ?? 'Unknown error');
    }
  }
}
