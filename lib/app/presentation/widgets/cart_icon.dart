import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:srms/app/presentation/controllers/cart_controller.dart';
import 'package:srms/app/presentation/widgets/cart_drawer.dart';

/// Floating cart icon with badge showing total quantity
class CartIcon extends GetView<CartController> {
  const CartIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final totalQuantity = controller.totalQuantity;

      return Stack(
        children: [
          FloatingActionButton(
            heroTag: 'cart_fab',
            onPressed: () => _showCartDrawer(context),
            backgroundColor: Theme.of(context).primaryColor,
            child: const Icon(
              Icons.shopping_cart,
              color: Colors.white,
            ),
          ),
          if (totalQuantity > 0)
            Positioned(
              right: 0,
              top: 0,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(12),
                ),
                constraints: const BoxConstraints(
                  minWidth: 24,
                  minHeight: 24,
                ),
                child: Text(
                  totalQuantity > 99 ? '99+' : totalQuantity.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
        ],
      );
    });
  }

  void _showCartDrawer(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const CartDrawer(),
    );
  }
}
