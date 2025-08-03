import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:srms/app/core/error/exceptions.dart';
import 'package:srms/app/data/models/cart_model.dart';

/// Local data source for cart operations
abstract class CartLocalDataSource {
  Future<CartModel> getCart();
  Future<void> saveCart(CartModel cart);
  Future<void> clearCart();
}

/// Implementation of CartLocalDataSource using SharedPreferences
class CartLocalDataSourceImpl implements CartLocalDataSource {
  CartLocalDataSourceImpl({SharedPreferences? sharedPreferences})
      : _sharedPreferences = sharedPreferences;

  final SharedPreferences? _sharedPreferences;
  static const String _cartKey = 'user_cart';

  Future<SharedPreferences> get _prefs async {
    return _sharedPreferences ?? await SharedPreferences.getInstance();
  }

  @override
  Future<CartModel> getCart() async {
    try {
      final prefs = await _prefs;
      final cartJson = prefs.getString(_cartKey);

      if (cartJson == null) {
        // Return empty cart if no cart exists
        return CartModel(
          id: _generateCartId(),
          items: const [],
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
      }

      final cartMap = json.decode(cartJson) as Map<String, dynamic>;
      return CartModel.fromJson(cartMap);
    } catch (e) {
      throw CacheException('Failed to load cart from local storage: $e');
    }
  }

  @override
  Future<void> saveCart(CartModel cart) async {
    try {
      final prefs = await _prefs;
      final cartJson = json.encode(cart.toJson());
      await prefs.setString(_cartKey, cartJson);
    } catch (e) {
      throw CacheException('Failed to save cart to local storage: $e');
    }
  }

  @override
  Future<void> clearCart() async {
    try {
      final prefs = await _prefs;
      await prefs.remove(_cartKey);
    } catch (e) {
      throw CacheException('Failed to clear cart from local storage: $e');
    }
  }

  /// Generate a unique cart ID
  String _generateCartId() {
    return 'cart_${DateTime.now().millisecondsSinceEpoch}';
  }
}
