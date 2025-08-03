import 'package:equatable/equatable.dart';
import 'package:srms/app/domain/entities/menu_item.dart';

/// CartItem entity representing an item in the shopping cart
class CartItem extends Equatable {
  const CartItem({
    required this.id,
    required this.menuItem,
    required this.quantity,
    this.specialInstructions,
    required this.addedAt,
  });

  final String id;
  final MenuItem menuItem;
  final int quantity;
  final String? specialInstructions;
  final DateTime addedAt;

  /// Get total price for this cart item
  double get totalPrice => menuItem.price * quantity;

  /// Get formatted total price
  String get formattedTotalPrice => '\$${totalPrice.toStringAsFixed(2)}';

  /// Create a copy with updated quantity
  CartItem copyWith({
    String? id,
    MenuItem? menuItem,
    int? quantity,
    String? specialInstructions,
    DateTime? addedAt,
  }) {
    return CartItem(
      id: id ?? this.id,
      menuItem: menuItem ?? this.menuItem,
      quantity: quantity ?? this.quantity,
      specialInstructions: specialInstructions ?? this.specialInstructions,
      addedAt: addedAt ?? this.addedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        menuItem,
        quantity,
        specialInstructions,
        addedAt,
      ];
}
