import 'package:srms/app/domain/entities/menu_item.dart';

/// Mock data for testing when server is not available
class MockData {
  static List<MenuItem> get mockMenuItems => [
        MenuItem(
          id: '1',
          name: 'Grilled Chicken Sandwich',
          description: 'Tender grilled chicken breast with fresh vegetables',
          price: 12.99,
          category: 'Main Course',
          isAvailable: true,
          image:
              'https://via.placeholder.com/300x200/4CAF50/FFFFFF?text=Chicken+Sandwich',
          allergens: ['Gluten', 'Dairy'],
          preparationTime: const Duration(minutes: 15),
          nutritionalInfo: {'calories': 450, 'protein': '25g', 'carbs': '35g'},
          createdAt: DateTime.now().subtract(const Duration(days: 1)),
          updatedAt: DateTime.now(),
        ),
        MenuItem(
          id: '2',
          name: 'Caesar Salad',
          description:
              'Fresh romaine lettuce with parmesan cheese and croutons',
          price: 8.50,
          category: 'Salads',
          isAvailable: true,
          image:
              'https://via.placeholder.com/300x200/8BC34A/FFFFFF?text=Caesar+Salad',
          allergens: ['Dairy', 'Gluten'],
          preparationTime: const Duration(minutes: 8),
          nutritionalInfo: {'calories': 280, 'protein': '12g', 'carbs': '15g'},
          createdAt: DateTime.now().subtract(const Duration(days: 2)),
          updatedAt: DateTime.now(),
        ),
        MenuItem(
          id: '3',
          name: 'Margherita Pizza',
          description: 'Classic pizza with fresh mozzarella and basil',
          price: 14.99,
          category: 'Pizza',
          isAvailable: true,
          image:
              'https://via.placeholder.com/300x200/FF9800/FFFFFF?text=Margherita+Pizza',
          allergens: ['Gluten', 'Dairy'],
          preparationTime: const Duration(minutes: 20),
          nutritionalInfo: {'calories': 650, 'protein': '28g', 'carbs': '75g'},
          createdAt: DateTime.now().subtract(const Duration(days: 1)),
          updatedAt: DateTime.now(),
        ),
        MenuItem(
          id: '4',
          name: 'Chocolate Brownie',
          description: 'Rich chocolate brownie with vanilla ice cream',
          price: 6.99,
          category: 'Desserts',
          isAvailable: true,
          image:
              'https://via.placeholder.com/300x200/795548/FFFFFF?text=Chocolate+Brownie',
          allergens: ['Dairy', 'Eggs', 'Gluten'],
          preparationTime: const Duration(minutes: 5),
          nutritionalInfo: {'calories': 380, 'protein': '6g', 'carbs': '45g'},
          createdAt: DateTime.now().subtract(const Duration(hours: 12)),
          updatedAt: DateTime.now(),
        ),
        MenuItem(
          id: '5',
          name: 'Fresh Orange Juice',
          description: 'Freshly squeezed orange juice',
          price: 3.99,
          category: 'Beverages',
          isAvailable: true,
          image:
              'https://via.placeholder.com/300x200/FF5722/FFFFFF?text=Orange+Juice',
          allergens: [],
          preparationTime: const Duration(minutes: 2),
          nutritionalInfo: {
            'calories': 110,
            'vitamin_c': '100%',
            'sugar': '22g'
          },
          createdAt: DateTime.now().subtract(const Duration(hours: 6)),
          updatedAt: DateTime.now(),
        ),
        MenuItem(
          id: '6',
          name: 'Vegetarian Wrap',
          description: 'Fresh vegetables wrapped in a whole wheat tortilla',
          price: 9.99,
          category: 'Main Course',
          isAvailable: false, // Testing unavailable item
          image:
              'https://via.placeholder.com/300x200/4CAF50/FFFFFF?text=Veggie+Wrap',
          allergens: ['Gluten'],
          preparationTime: const Duration(minutes: 12),
          nutritionalInfo: {'calories': 320, 'protein': '15g', 'fiber': '12g'},
          createdAt: DateTime.now().subtract(const Duration(days: 3)),
          updatedAt: DateTime.now(),
        ),
      ];

  /// Categories for filtering
  static List<String> get categories => [
        'All',
        'Main Course',
        'Salads',
        'Pizza',
        'Desserts',
        'Beverages',
      ];

  /// Popular allergens
  static List<String> get commonAllergens => [
        'Gluten',
        'Dairy',
        'Eggs',
        'Nuts',
        'Soy',
        'Shellfish',
      ];
}
