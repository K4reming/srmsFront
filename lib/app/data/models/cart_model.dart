import 'package:srms/app/domain/entities/cart.dart';
import 'package:srms/app/data/models/cart_item_model.dart';

/// Data model for Cart entity
class CartModel extends Cart {
  const CartModel({
    required super.id,
    required super.items,
    required super.createdAt,
    required super.updatedAt,
    super.customerId,
  });

  /// Create CartModel from JSON
  factory CartModel.fromJson(Map<String, dynamic> json) {
    final itemsJson = json['items'] as List<dynamic>? ?? [];
    final items = itemsJson
        .map((item) => CartItemModel.fromJson(item as Map<String, dynamic>))
        .toList();

    return CartModel(
      id: json['id']?.toString() ?? '',
      items: items,
      createdAt: DateTime.tryParse(json['createdAt']?.toString() ?? '') ??
          DateTime.now(),
      updatedAt: DateTime.tryParse(json['updatedAt']?.toString() ?? '') ??
          DateTime.now(),
      customerId: json['customerId']?.toString(),
    );
  }

  /// Convert CartModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'items': items.map((item) => (item as CartItemModel).toJson()).toList(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'customerId': customerId,
    };
  }

  /// Create CartModel from Cart entity
  factory CartModel.fromEntity(Cart cart) {
    final cartItemModels = cart.items.map((item) {
      if (item is CartItemModel) {
        return item;
      } else {
        return CartItemModel.fromEntity(item);
      }
    }).toList();

    return CartModel(
      id: cart.id,
      items: cartItemModels,
      createdAt: cart.createdAt,
      updatedAt: cart.updatedAt,
      customerId: cart.customerId,
    );
  }
}
