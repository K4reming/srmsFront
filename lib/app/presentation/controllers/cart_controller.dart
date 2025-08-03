import 'package:get/get.dart';
import 'package:srms/app/core/utils/logger.dart';
import 'package:srms/app/domain/entities/cart.dart';
import 'package:srms/app/domain/entities/menu_item.dart';
import 'package:srms/app/domain/usecases/cart/get_cart.dart';
import 'package:srms/app/domain/usecases/cart/add_to_cart.dart';
import 'package:srms/app/domain/usecases/cart/update_cart_item_quantity.dart';
import 'package:srms/app/domain/usecases/cart/remove_from_cart.dart';
import 'package:srms/app/domain/usecases/cart/clear_cart.dart';
import 'package:srms/app/core/usecases/usecase.dart';

/// Controller for managing cart state and operations
class CartController extends GetxController {
  CartController({
    required GetCart getCart,
    required AddToCart addToCart,
    required UpdateCartItemQuantity updateCartItemQuantity,
    required RemoveFromCart removeFromCart,
    required ClearCart clearCart,
  })  : _getCart = getCart,
        _addToCart = addToCart,
        _updateCartItemQuantity = updateCartItemQuantity,
        _removeFromCart = removeFromCart,
        _clearCart = clearCart;

  final GetCart _getCart;
  final AddToCart _addToCart;
  final UpdateCartItemQuantity _updateCartItemQuantity;
  final RemoveFromCart _removeFromCart;
  final ClearCart _clearCart;

  // Observable state
  final _cart = Rx<Cart?>(null);
  final _isLoading = false.obs;
  final _errorMessage = ''.obs;

  // Getters
  Cart? get cart => _cart.value;
  bool get isLoading => _isLoading.value;
  String get errorMessage => _errorMessage.value;
  bool get hasError => _errorMessage.value.isNotEmpty;

  // Cart computed properties
  int get totalQuantity => cart?.totalQuantity ?? 0;
  double get subtotal => cart?.subtotal ?? 0.0;
  double get tax => cart?.tax ?? 0.0;
  double get total => cart?.total ?? 0.0;
  String get formattedSubtotal => cart?.formattedSubtotal ?? '\$0.00';
  String get formattedTax => cart?.formattedTax ?? '\$0.00';
  String get formattedTotal => cart?.formattedTotal ?? '\$0.00';
  bool get isEmpty => cart?.isEmpty ?? true;
  bool get isNotEmpty => cart?.isNotEmpty ?? false;

  @override
  void onInit() {
    super.onInit();
    loadCart();
  }

  /// Load cart from storage
  Future<void> loadCart() async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final result = await _getCart(const NoParams());

      result.fold(
        (failure) {
          _errorMessage.value = failure.message;
          AppLogger.error('Failed to load cart: ${failure.message}');
        },
        (cart) {
          _cart.value = cart;
          AppLogger.info(
              'Cart loaded successfully. ${cart.totalQuantity} items');
        },
      );
    } catch (e) {
      _errorMessage.value = 'Unexpected error occurred';
      AppLogger.error('Unexpected error loading cart: $e');
    } finally {
      _isLoading.value = false;
    }
  }

  /// Add item to cart
  Future<void> addItemToCart(
    MenuItem menuItem, {
    int quantity = 1,
    String? specialInstructions,
  }) async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final params = AddToCartParams(
        menuItem: menuItem,
        quantity: quantity,
        specialInstructions: specialInstructions,
      );

      final result = await _addToCart(params);

      result.fold(
        (failure) {
          _errorMessage.value = failure.message;
          AppLogger.error('Failed to add item to cart: ${failure.message}');
        },
        (updatedCart) {
          _cart.value = updatedCart;
          AppLogger.info('Item added to cart: ${menuItem.name} (${quantity}x)');

          // Show success message
          Get.snackbar(
            'Added to Cart',
            '${menuItem.name} has been added to your cart',
            snackPosition: SnackPosition.BOTTOM,
            duration: const Duration(seconds: 2),
          );
        },
      );
    } catch (e) {
      _errorMessage.value = 'Unexpected error occurred';
      AppLogger.error('Unexpected error adding item to cart: $e');
    } finally {
      _isLoading.value = false;
    }
  }

  /// Update item quantity in cart
  Future<void> updateItemQuantity(String cartItemId, int quantity) async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final params = UpdateCartItemQuantityParams(
        cartItemId: cartItemId,
        quantity: quantity,
      );

      final result = await _updateCartItemQuantity(params);

      result.fold(
        (failure) {
          _errorMessage.value = failure.message;
          AppLogger.error('Failed to update item quantity: ${failure.message}');
        },
        (updatedCart) {
          _cart.value = updatedCart;
          AppLogger.info('Item quantity updated: $cartItemId -> $quantity');
        },
      );
    } catch (e) {
      _errorMessage.value = 'Unexpected error occurred';
      AppLogger.error('Unexpected error updating item quantity: $e');
    } finally {
      _isLoading.value = false;
    }
  }

  /// Remove item from cart
  Future<void> removeItemFromCart(String cartItemId) async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final params = RemoveFromCartParams(cartItemId: cartItemId);
      final result = await _removeFromCart(params);

      result.fold(
        (failure) {
          _errorMessage.value = failure.message;
          AppLogger.error(
              'Failed to remove item from cart: ${failure.message}');
        },
        (updatedCart) {
          _cart.value = updatedCart;
          AppLogger.info('Item removed from cart: $cartItemId');

          // Show success message
          Get.snackbar(
            'Removed from Cart',
            'Item has been removed from your cart',
            snackPosition: SnackPosition.BOTTOM,
            duration: const Duration(seconds: 2),
          );
        },
      );
    } catch (e) {
      _errorMessage.value = 'Unexpected error occurred';
      AppLogger.error('Unexpected error removing item from cart: $e');
    } finally {
      _isLoading.value = false;
    }
  }

  /// Clear entire cart
  Future<void> clearCart() async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final result = await _clearCart(const NoParams());

      result.fold(
        (failure) {
          _errorMessage.value = failure.message;
          AppLogger.error('Failed to clear cart: ${failure.message}');
        },
        (emptyCart) {
          _cart.value = emptyCart;
          AppLogger.info('Cart cleared successfully');

          // Show success message
          Get.snackbar(
            'Cart Cleared',
            'All items have been removed from your cart',
            snackPosition: SnackPosition.BOTTOM,
            duration: const Duration(seconds: 2),
          );
        },
      );
    } catch (e) {
      _errorMessage.value = 'Unexpected error occurred';
      AppLogger.error('Unexpected error clearing cart: $e');
    } finally {
      _isLoading.value = false;
    }
  }

  /// Check if a menu item is in the cart
  bool isItemInCart(String menuItemId) {
    return cart?.containsMenuItem(menuItemId) ?? false;
  }

  /// Get quantity of a specific menu item in cart
  int getItemQuantity(String menuItemId) {
    final cartItem = cart?.getItemByMenuItemId(menuItemId);
    return cartItem?.quantity ?? 0;
  }

  /// Refresh cart (reload from storage)
  Future<void> refreshCart() async {
    await loadCart();
  }
}
