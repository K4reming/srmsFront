import 'package:equatable/equatable.dart';

/// MenuItem entity representing a menu item in the system
class MenuItem extends Equatable {
  const MenuItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    this.image,
    required this.isAvailable,
    this.preparationTime,
    this.allergens,
    this.nutritionalInfo,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String name;
  final String description;
  final double price;
  final String category;
  final String? image;
  final bool isAvailable;
  final Duration? preparationTime;
  final List<String>? allergens;
  final Map<String, dynamic>? nutritionalInfo;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// Get formatted price
  String get formattedPrice => '\$${price.toStringAsFixed(2)}';

  /// Check if item has allergens
  bool get hasAllergens => allergens?.isNotEmpty ?? false;

  /// Get preparation time in minutes
  int? get preparationTimeInMinutes => preparationTime?.inMinutes;

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        price,
        category,
        image,
        isAvailable,
        preparationTime,
        allergens,
        nutritionalInfo,
        createdAt,
        updatedAt,
      ];
}
