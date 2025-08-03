import 'package:equatable/equatable.dart';

/// Grade entity representing a student's grade
class Grade extends Equatable {
  const Grade({
    required this.id,
    required this.studentId,
    required this.courseId,
    required this.assignmentType,
    required this.assignmentName,
    required this.score,
    required this.maxScore,
    this.comments,
    required this.gradedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String studentId;
  final String courseId;
  final String assignmentType;
  final String assignmentName;
  final double score;
  final double maxScore;
  final String? comments;
  final DateTime gradedAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// Get percentage score
  double get percentage => (score / maxScore) * 100;

  /// Get letter grade
  String get letterGrade {
    final percent = percentage;
    if (percent >= 90) return 'A';
    if (percent >= 80) return 'B';
    if (percent >= 70) return 'C';
    if (percent >= 60) return 'D';
    return 'F';
  }

  /// Check if passing grade
  bool get isPassing => percentage >= 60;

  @override
  List<Object?> get props => [
        id,
        studentId,
        courseId,
        assignmentType,
        assignmentName,
        score,
        maxScore,
        comments,
        gradedAt,
        createdAt,
        updatedAt,
      ];
}
