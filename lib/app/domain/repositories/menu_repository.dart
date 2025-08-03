import 'package:srms/app/core/utils/result.dart';
import 'package:srms/app/core/error/failures.dart';
import 'package:srms/app/domain/entities/menu_item.dart';

/// Abstract repository for menu operations
abstract class MenuRepository {
  /// Get all menu items
  Future<Result<List<MenuItem>, Failure>> getMenuItems();

  /// Get menu item by ID
  Future<Result<MenuItem, Failure>> getMenuItem(String id);

  /// Create a new menu item
  Future<Result<MenuItem, Failure>> createMenuItem(MenuItem menuItem);

  /// Update a menu item
  Future<Result<MenuItem, Failure>> updateMenuItem(MenuItem menuItem);

  /// Delete a menu item
  Future<Result<void, Failure>> deleteMenuItem(String id);

  /// Get menu items by category
  Future<Result<List<MenuItem>, Failure>> getMenuItemsByCategory(
    String category,
  );

  /// Search menu items
  Future<Result<List<MenuItem>, Failure>> searchMenuItems(String query);
}
