import 'package:srms/app/core/utils/result.dart';
import 'package:srms/app/core/error/failures.dart';
import 'package:srms/app/domain/entities/cart.dart';
import 'package:srms/app/domain/entities/menu_item.dart';

/// Repository interface for cart operations
abstract class CartRepository {
  /// Get current cart
  Future<Result<Cart, Failure>> getCurrentCart();

  /// Add item to cart
  Future<Result<Cart, Failure>> addItem(MenuItem menuItem,
      {int quantity = 1, String? specialInstructions});

  /// Update item quantity in cart
  Future<Result<Cart, Failure>> updateItemQuantity(
      String cartItemId, int quantity);

  /// Remove item from cart
  Future<Result<Cart, Failure>> removeItem(String cartItemId);

  /// Clear entire cart
  Future<Result<Cart, Failure>> clearCart();

  /// Save cart to local storage
  Future<Result<void, Failure>> saveCart(Cart cart);

  /// Load cart from local storage
  Future<Result<Cart, Failure>> loadCart();
}
