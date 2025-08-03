import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:srms/app/presentation/controllers/cart_controller.dart';
import 'package:srms/app/domain/entities/menu_item.dart';

/// Add to cart button with quantity controls
class AddToCartButton extends GetView<CartController> {
  const AddToCartButton({
    super.key,
    required this.menuItem,
    this.showQuantityControls = true,
  });

  final MenuItem menuItem;
  final bool showQuantityControls;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isInCart = controller.isItemInCart(menuItem.id);
      final quantity = controller.getItemQuantity(menuItem.id);

      if (!isInCart) {
        return _buildAddButton();
      }

      if (showQuantityControls) {
        return _buildQuantityControls(quantity);
      }

      return _buildInCartIndicator(quantity);
    });
  }

  Widget _buildAddButton() {
    return ElevatedButton.icon(
      onPressed: () => controller.addItemToCart(menuItem),
      icon: const Icon(Icons.add_shopping_cart, size: 16),
      label: const Text('Add to Cart'),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }

  Widget _buildQuantityControls(int quantity) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.green,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildQuantityButton(
            icon: Icons.remove,
            onPressed: () => _decreaseQuantity(),
          ),
          Container(
            width: 40,
            height: 32,
            alignment: Alignment.center,
            child: Text(
              quantity.toString(),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ),
          _buildQuantityButton(
            icon: Icons.add,
            onPressed: () => _increaseQuantity(),
          ),
        ],
      ),
    );
  }

  Widget _buildInCartIndicator(int quantity) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.green,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.check_circle,
            color: Colors.white,
            size: 16,
          ),
          const SizedBox(width: 4),
          Text(
            'In Cart ($quantity)',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuantityButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 32,
        height: 32,
        alignment: Alignment.center,
        child: Icon(
          icon,
          color: Colors.white,
          size: 18,
        ),
      ),
    );
  }

  void _increaseQuantity() {
    final currentQuantity = controller.getItemQuantity(menuItem.id);
    final cartItem = controller.cart?.getItemByMenuItemId(menuItem.id);

    if (cartItem != null) {
      controller.updateItemQuantity(cartItem.id, currentQuantity + 1);
    }
  }

  void _decreaseQuantity() {
    final currentQuantity = controller.getItemQuantity(menuItem.id);
    final cartItem = controller.cart?.getItemByMenuItemId(menuItem.id);

    if (cartItem != null) {
      if (currentQuantity > 1) {
        controller.updateItemQuantity(cartItem.id, currentQuantity - 1);
      } else {
        controller.removeItemFromCart(cartItem.id);
      }
    }
  }
}
