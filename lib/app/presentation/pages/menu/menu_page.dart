import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:srms/app/presentation/controllers/menu_controller.dart'
    as app_menu_controller;
import 'package:srms/app/presentation/widgets/loading_widget.dart';
import 'package:srms/app/presentation/widgets/error_widget.dart';
import 'package:srms/app/presentation/widgets/menu_item_card.dart';
import 'package:srms/app/presentation/widgets/cart_icon.dart';

/// Menu page displaying list of menu items
class MenuPage extends GetView<app_menu_controller.MenuController> {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: controller.refreshMenuItems,
          ),
        ],
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildCategoryFilter(),
          Expanded(
            child: Obx(() => _buildContent()),
          ),
        ],
      ),
      floatingActionButton: const CartIcon(),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
        decoration: const InputDecoration(
          hintText: 'Search menu items...',
          prefixIcon: Icon(Icons.search),
        ),
        onChanged: controller.searchMenuItems,
      ),
    );
  }

  Widget _buildCategoryFilter() {
    return Obx(() {
      final categories = controller.availableCategories;

      return SizedBox(
        height: 50,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final category = categories[index];
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilterChip(
                label: Text(category),
                onSelected: (_) => controller.filterByCategory(category),
              ),
            );
          },
        ),
      );
    });
  }

  Widget _buildContent() {
    if (controller.isLoading) {
      return const LoadingWidget();
    }

    if (controller.hasError) {
      return ErrorDisplayWidget(
        message: controller.errorMessage,
        onRetry: controller.refreshMenuItems,
      );
    }

    if (controller.menuItems.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.restaurant_menu,
              size: 64,
              color: Colors.grey,
            ),
            SizedBox(height: 16),
            Text(
              'No menu items found',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: controller.menuItems.length,
      itemBuilder: (context, index) {
        final menuItem = controller.menuItems[index];
        return MenuItemCard(
          menuItem: menuItem,
          onTap: () {
            // TODO: Navigate to menu item details
          },
        );
      },
    );
  }
}
