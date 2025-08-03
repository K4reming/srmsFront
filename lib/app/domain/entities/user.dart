import 'package:equatable/equatable.dart';

/// User entity representing a user in the system
class User extends Equatable {
  const User({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.role,
    this.avatar,
    this.phoneNumber,
    this.dateOfBirth,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String email;
  final String firstName;
  final String lastName;
  final String role;
  final String? avatar;
  final String? phoneNumber;
  final DateTime? dateOfBirth;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// Get full name
  String get fullName => '$firstName $lastName';

  /// Check if user is student
  bool get isStudent => role == 'STUDENT';

  /// Check if user is teacher
  bool get isTeacher => role == 'TEACHER';

  /// Check if user is admin
  bool get isAdmin => role == 'ADMIN';

  /// Check if user is parent
  bool get isParent => role == 'PARENT';

  @override
  List<Object?> get props => [
        id,
        email,
        firstName,
        lastName,
        role,
        avatar,
        phoneNumber,
        dateOfBirth,
        isActive,
        createdAt,
        updatedAt,
      ];
}
