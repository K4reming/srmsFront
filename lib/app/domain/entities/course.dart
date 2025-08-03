import 'package:equatable/equatable.dart';

/// Course entity representing an academic course
class Course extends Equatable {
  const Course({
    required this.id,
    required this.name,
    required this.code,
    required this.description,
    required this.credits,
    required this.teacherId,
    this.department,
    this.semester,
    this.academicYear,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String name;
  final String code;
  final String description;
  final int credits;
  final String teacherId;
  final String? department;
  final String? semester;
  final String? academicYear;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// Get display name with code
  String get displayName => '$code - $name';

  @override
  List<Object?> get props => [
        id,
        name,
        code,
        description,
        credits,
        teacherId,
        department,
        semester,
        academicYear,
        isActive,
        createdAt,
        updatedAt,
      ];
}
