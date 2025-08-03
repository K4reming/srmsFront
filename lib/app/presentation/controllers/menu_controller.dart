import 'package:get/get.dart';
import 'package:srms/app/core/injection/injection_container.dart';
import 'package:srms/app/domain/entities/menu_item.dart';
import 'package:srms/app/domain/usecases/menu/get_menu_items.dart';
import 'package:srms/app/core/utils/logger.dart';
import 'package:srms/app/core/utils/mock_data.dart';

/// Controller for menu operations
class MenuController extends GetxController {
  MenuController({GetMenuItems? getMenuItems})
      : _getMenuItems = getMenuItems ?? di<GetMenuItems>();

  final GetMenuItems _getMenuItems;

  // Observable states
  final _isLoading = false.obs;
  final _menuItems = <MenuItem>[].obs;
  final _errorMessage = ''.obs;

  // Getters
  bool get isLoading => _isLoading.value;
  List<MenuItem> get menuItems => _menuItems;
  String get errorMessage => _errorMessage.value;
  bool get hasError => _errorMessage.value.isNotEmpty;

  @override
  void onInit() {
    super.onInit();
    loadMenuItems();
  }

  /// Load menu items from the repository
  Future<void> loadMenuItems() async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final result = await _getMenuItems();

      result.fold(
        (failure) {
          // Check if it's a connection error (various types)
          if (failure.message.contains('Connection refused') ||
              failure.message.contains('connection error') ||
              failure.message.contains('connection timeout') ||
              failure.message.contains('timeout') ||
              failure.message.contains('took longer than')) {
            // Use mock data as fallback
            _menuItems.assignAll(MockData.mockMenuItems);
            _errorMessage.value = 'Using offline data - Server not available';
            AppLogger.info(
                'Server unavailable, using mock data. ${MockData.mockMenuItems.length} items loaded');
          } else {
            _errorMessage.value = failure.message;
            AppLogger.error('Failed to load menu items: ${failure.message}');
          }
        },
        (menuItems) {
          _menuItems.assignAll(menuItems);
          AppLogger.info('Loaded ${menuItems.length} menu items from server');
        },
      );
    } catch (e) {
      // Fallback to mock data on any error
      _menuItems.assignAll(MockData.mockMenuItems);
      _errorMessage.value = 'Using offline data - Error connecting to server';
      AppLogger.error(
          'Unexpected error loading menu items, using mock data', e);
    } finally {
      _isLoading.value = false;
    }
  }

  /// Refresh menu items
  Future<void> refreshMenuItems() async {
    await loadMenuItems();
  }

  /// Try to load from server, fallback to mock data
  Future<void> loadWithFallback() async {
    await loadMenuItems(); // This already has fallback logic
  }

  /// Load mock data explicitly (for testing)
  void loadMockData() {
    _isLoading.value = true;
    _menuItems.assignAll(MockData.mockMenuItems);
    _errorMessage.value = 'Using mock data for testing';
    _isLoading.value = false;
    AppLogger.info('Loaded ${MockData.mockMenuItems.length} mock menu items');
  }

  /// Clear error message
  void clearError() {
    _errorMessage.value = '';
  }

  /// Search menu items
  void searchMenuItems(String query) {
    if (query.isEmpty) {
      loadMenuItems();
      return;
    }

    final filteredItems = _menuItems.where((item) {
      return item.name.toLowerCase().contains(query.toLowerCase()) ||
          item.description.toLowerCase().contains(query.toLowerCase()) ||
          item.category.toLowerCase().contains(query.toLowerCase());
    }).toList();

    _menuItems.assignAll(filteredItems);
  }

  /// Filter menu items by category
  void filterByCategory(String category) {
    if (category.isEmpty || category.toLowerCase() == 'all') {
      loadMenuItems();
      return;
    }

    final filteredItems = _menuItems.where((item) {
      return item.category.toLowerCase() == category.toLowerCase();
    }).toList();

    _menuItems.assignAll(filteredItems);
  }

  /// Get available categories
  List<String> get availableCategories {
    final categories = _menuItems.map((item) => item.category).toSet().toList();
    categories.sort();
    return ['All', ...categories];
  }
}
