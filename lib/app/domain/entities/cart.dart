import 'package:equatable/equatable.dart';
import 'package:srms/app/domain/entities/cart_item.dart';

/// Cart entity representing the shopping cart
class Cart extends Equatable {
  const Cart({
    required this.id,
    required this.items,
    required this.createdAt,
    required this.updatedAt,
    this.customerId,
  });

  final String id;
  final List<CartItem> items;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? customerId;

  /// Get total quantity of items in cart
  int get totalQuantity => items.fold(0, (sum, item) => sum + item.quantity);

  /// Get subtotal of all items
  double get subtotal => items.fold(0.0, (sum, item) => sum + item.totalPrice);

  /// Get tax amount (assuming 10% tax rate)
  double get tax => subtotal * 0.10;

  /// Get total amount including tax
  double get total => subtotal + tax;

  /// Get formatted subtotal
  String get formattedSubtotal => '\$${subtotal.toStringAsFixed(2)}';

  /// Get formatted tax
  String get formattedTax => '\$${tax.toStringAsFixed(2)}';

  /// Get formatted total
  String get formattedTotal => '\$${total.toStringAsFixed(2)}';

  /// Check if cart is empty
  bool get isEmpty => items.isEmpty;

  /// Check if cart is not empty
  bool get isNotEmpty => items.isNotEmpty;

  /// Get item by menu item id
  CartItem? getItemByMenuItemId(String menuItemId) {
    try {
      return items.firstWhere((item) => item.menuItem.id == menuItemId);
    } catch (e) {
      return null;
    }
  }

  /// Check if menu item exists in cart
  bool containsMenuItem(String menuItemId) {
    return getItemByMenuItemId(menuItemId) != null;
  }

  /// Create a copy with updated items
  Cart copyWith({
    String? id,
    List<CartItem>? items,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? customerId,
  }) {
    return Cart(
      id: id ?? this.id,
      items: items ?? this.items,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      customerId: customerId ?? this.customerId,
    );
  }

  @override
  List<Object?> get props => [
        id,
        items,
        createdAt,
        updatedAt,
        customerId,
      ];
}
