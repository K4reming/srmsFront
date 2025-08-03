import 'package:srms/app/core/utils/result.dart';
import 'package:srms/app/core/error/failures.dart';
import 'package:srms/app/domain/entities/user.dart';

/// Abstract repository for authentication operations
abstract class AuthRepository {
  /// Login with email and password
  Future<Result<User, Failure>> login({
    required String email,
    required String password,
  });

  /// Register a new user
  Future<Result<User, Failure>> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String role,
  });

  /// Logout current user
  Future<Result<void, Failure>> logout();

  /// Get current authenticated user
  Future<Result<User, Failure>> getCurrentUser();

  /// Check if user is authenticated
  Future<bool> isAuthenticated();

  /// Refresh authentication token
  Future<Result<String, Failure>> refreshToken();

  /// Forgot password
  Future<Result<void, Failure>> forgotPassword({
    required String email,
  });

  /// Reset password
  Future<Result<void, Failure>> resetPassword({
    required String token,
    required String newPassword,
  });
}
