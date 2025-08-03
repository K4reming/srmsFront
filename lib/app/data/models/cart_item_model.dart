import 'package:srms/app/domain/entities/cart_item.dart';
import 'package:srms/app/data/models/menu_item_model.dart';

/// Data model for CartItem entity
class CartItemModel extends CartItem {
  const CartItemModel({
    required super.id,
    required super.menuItem,
    required super.quantity,
    super.specialInstructions,
    required super.addedAt,
  });

  /// Create CartItemModel from JSON
  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      id: json['id']?.toString() ?? '',
      menuItem:
          MenuItemModel.fromJson(json['menuItem'] as Map<String, dynamic>),
      quantity: int.tryParse(json['quantity']?.toString() ?? '1') ?? 1,
      specialInstructions: json['specialInstructions']?.toString(),
      addedAt: DateTime.tryParse(json['addedAt']?.toString() ?? '') ??
          DateTime.now(),
    );
  }

  /// Convert CartItemModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'menuItem': (menuItem as MenuItemModel).toJson(),
      'quantity': quantity,
      'specialInstructions': specialInstructions,
      'addedAt': addedAt.toIso8601String(),
    };
  }

  /// Create CartItemModel from CartItem entity
  factory CartItemModel.fromEntity(CartItem cartItem) {
    return CartItemModel(
      id: cartItem.id,
      menuItem: cartItem.menuItem,
      quantity: cartItem.quantity,
      specialInstructions: cartItem.specialInstructions,
      addedAt: cartItem.addedAt,
    );
  }
}
