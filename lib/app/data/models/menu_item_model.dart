import 'package:srms/app/domain/entities/menu_item.dart';

/// Data model for MenuItem entity
class MenuItemModel extends MenuItem {
  const MenuItemModel({
    required super.id,
    required super.name,
    required super.description,
    required super.price,
    required super.category,
    super.image,
    required super.isAvailable,
    super.preparationTime,
    super.allergens,
    super.nutritionalInfo,
    required super.createdAt,
    required super.updatedAt,
  });

  /// Create MenuItemModel from JSON
  factory MenuItemModel.fromJson(Map<String, dynamic> json) {
    return MenuItemModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      price: double.tryParse(json['price']?.toString() ?? '0') ?? 0.0,
      category:
          json['category']?.toString() ?? 'Main Course', // Default category
      image: json['image']?.toString(),
      isAvailable: json['isAvailable'] == true ||
          json['isAvailable'] == null, // Default to available
      preparationTime: json['preparationTime'] != null
          ? Duration(minutes: json['preparationTime'] as int)
          : const Duration(minutes: 15), // Default prep time
      allergens: json['allergens'] != null
          ? List<String>.from(json['allergens'] as List)
          : <String>[], // Default empty list
      nutritionalInfo: json['nutritionalInfo'] as Map<String, dynamic>? ??
          <String, dynamic>{}, // Default empty map
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt']?.toString() ?? '') ??
              DateTime.now()
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt']?.toString() ?? '') ??
              DateTime.now()
          : DateTime.now(),
    );
  }

  /// Convert MenuItemModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'category': category,
      'image': image,
      'isAvailable': isAvailable,
      'preparationTime': preparationTime?.inMinutes,
      'allergens': allergens,
      'nutritionalInfo': nutritionalInfo,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  /// Create MenuItemModel from MenuItem entity
  factory MenuItemModel.fromEntity(MenuItem menuItem) {
    return MenuItemModel(
      id: menuItem.id,
      name: menuItem.name,
      description: menuItem.description,
      price: menuItem.price,
      category: menuItem.category,
      image: menuItem.image,
      isAvailable: menuItem.isAvailable,
      preparationTime: menuItem.preparationTime,
      allergens: menuItem.allergens,
      nutritionalInfo: menuItem.nutritionalInfo,
      createdAt: menuItem.createdAt,
      updatedAt: menuItem.updatedAt,
    );
  }
}
