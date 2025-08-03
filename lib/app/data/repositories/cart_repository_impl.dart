import 'package:srms/app/core/utils/result.dart';
import 'package:srms/app/core/error/failures.dart';
import 'package:srms/app/core/error/error_mapper.dart';
import 'package:srms/app/domain/entities/cart.dart';
import 'package:srms/app/domain/entities/cart_item.dart';
import 'package:srms/app/domain/entities/menu_item.dart';
import 'package:srms/app/domain/repositories/cart_repository.dart';
import 'package:srms/app/data/datasources/cart_local_data_source.dart';
import 'package:srms/app/data/models/cart_model.dart';
import 'package:srms/app/data/models/cart_item_model.dart';

/// Implementation of CartRepository
class CartRepositoryImpl implements CartRepository {
  const CartRepositoryImpl({
    required CartLocalDataSource localDataSource,
  }) : _localDataSource = localDataSource;

  final CartLocalDataSource _localDataSource;

  @override
  Future<Result<Cart, Failure>> getCurrentCart() async {
    try {
      final cart = await _localDataSource.getCart();
      return Result.success(cart);
    } catch (e) {
      final failure = ErrorMapper.mapExceptionToFailure(e as Exception);
      return Result.failure(failure);
    }
  }

  @override
  Future<Result<Cart, Failure>> addItem(
    MenuItem menuItem, {
    int quantity = 1,
    String? specialInstructions,
  }) async {
    try {
      final currentCart = await _localDataSource.getCart();
      final existingItem = currentCart.getItemByMenuItemId(menuItem.id);

      List<CartItem> updatedItems;

      if (existingItem != null) {
        // Update existing item quantity
        updatedItems = currentCart.items.map((item) {
          if (item.menuItem.id == menuItem.id) {
            return CartItemModel(
              id: item.id,
              menuItem: item.menuItem,
              quantity: item.quantity + quantity,
              specialInstructions:
                  specialInstructions ?? item.specialInstructions,
              addedAt: item.addedAt,
            );
          }
          return item;
        }).toList();
      } else {
        // Add new item
        final newCartItem = CartItemModel(
          id: _generateCartItemId(),
          menuItem: menuItem,
          quantity: quantity,
          specialInstructions: specialInstructions,
          addedAt: DateTime.now(),
        );
        updatedItems = [...currentCart.items, newCartItem];
      }

      final updatedCart = currentCart.copyWith(
        items: updatedItems,
        updatedAt: DateTime.now(),
      );

      await _localDataSource.saveCart(CartModel.fromEntity(updatedCart));
      return Result.success(updatedCart);
    } catch (e) {
      final failure = ErrorMapper.mapExceptionToFailure(e as Exception);
      return Result.failure(failure);
    }
  }

  @override
  Future<Result<Cart, Failure>> updateItemQuantity(
    String cartItemId,
    int quantity,
  ) async {
    try {
      final currentCart = await _localDataSource.getCart();

      if (quantity <= 0) {
        // Remove item if quantity is 0 or negative
        return removeItem(cartItemId);
      }

      final updatedItems = currentCart.items.map((item) {
        if (item.id == cartItemId) {
          return CartItemModel(
            id: item.id,
            menuItem: item.menuItem,
            quantity: quantity,
            specialInstructions: item.specialInstructions,
            addedAt: item.addedAt,
          );
        }
        return item;
      }).toList();

      final updatedCart = currentCart.copyWith(
        items: updatedItems,
        updatedAt: DateTime.now(),
      );

      await _localDataSource.saveCart(CartModel.fromEntity(updatedCart));
      return Result.success(updatedCart);
    } catch (e) {
      final failure = ErrorMapper.mapExceptionToFailure(e as Exception);
      return Result.failure(failure);
    }
  }

  @override
  Future<Result<Cart, Failure>> removeItem(String cartItemId) async {
    try {
      final currentCart = await _localDataSource.getCart();

      final updatedItems =
          currentCart.items.where((item) => item.id != cartItemId).toList();

      final updatedCart = currentCart.copyWith(
        items: updatedItems,
        updatedAt: DateTime.now(),
      );

      await _localDataSource.saveCart(CartModel.fromEntity(updatedCart));
      return Result.success(updatedCart);
    } catch (e) {
      final failure = ErrorMapper.mapExceptionToFailure(e as Exception);
      return Result.failure(failure);
    }
  }

  @override
  Future<Result<Cart, Failure>> clearCart() async {
    try {
      await _localDataSource.clearCart();

      final emptyCart = CartModel(
        id: _generateCartId(),
        items: const [],
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      return Result.success(emptyCart);
    } catch (e) {
      final failure = ErrorMapper.mapExceptionToFailure(e as Exception);
      return Result.failure(failure);
    }
  }

  @override
  Future<Result<void, Failure>> saveCart(Cart cart) async {
    try {
      await _localDataSource.saveCart(CartModel.fromEntity(cart));
      return Result.success(null);
    } catch (e) {
      final failure = ErrorMapper.mapExceptionToFailure(e as Exception);
      return Result.failure(failure);
    }
  }

  @override
  Future<Result<Cart, Failure>> loadCart() async {
    return getCurrentCart();
  }

  /// Generate a unique cart item ID
  String _generateCartItemId() {
    return 'cart_item_${DateTime.now().millisecondsSinceEpoch}_${DateTime.now().microsecond}';
  }

  /// Generate a unique cart ID
  String _generateCartId() {
    return 'cart_${DateTime.now().millisecondsSinceEpoch}';
  }
}
