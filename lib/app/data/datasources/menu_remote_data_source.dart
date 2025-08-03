import 'package:dio/dio.dart';
import 'package:srms/app/core/network/network_client.dart';
import 'package:srms/app/core/error/exceptions.dart';
import 'package:srms/app/data/models/menu_item_model.dart';

/// Remote data source for menu operations
abstract class MenuRemoteDataSource {
  Future<List<MenuItemModel>> getMenuItems();
  Future<MenuItemModel> getMenuItem(String id);
  Future<MenuItemModel> createMenuItem(MenuItemModel menuItem);
  Future<MenuItemModel> updateMenuItem(MenuItemModel menuItem);
  Future<void> deleteMenuItem(String id);
}

/// Implementation of MenuRemoteDataSource
class MenuRemoteDataSourceImpl implements MenuRemoteDataSource {
  MenuRemoteDataSourceImpl({Dio? dio}) : _dio = dio ?? NetworkClient.dio;

  final Dio _dio;

  @override
  Future<List<MenuItemModel>> getMenuItems() async {
    try {
      final response = await _dio.get<dynamic>('/menu/items');

      // Handle both direct array response and wrapped response
      List<dynamic> data;
      if (response.data is List) {
        // Direct array response from your server
        data = response.data as List<dynamic>;
      } else {
        // Wrapped response with 'data' field
        data = response.data['data'] as List<dynamic>;
      }

      return data
          .map((item) => MenuItemModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ServerException('Failed to get menu items: ${e.message}');
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }

  @override
  Future<MenuItemModel> getMenuItem(String id) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('/menu/items/$id');
      return MenuItemModel.fromJson(response.data! as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ServerException('Failed to get menu item: ${e.message}');
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }

  @override
  Future<MenuItemModel> createMenuItem(MenuItemModel menuItem) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/menu/items',
        data: menuItem.toJson(),
      );
      return MenuItemModel.fromJson(response.data! as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ServerException('Failed to create menu item: ${e.message}');
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }

  @override
  Future<MenuItemModel> updateMenuItem(MenuItemModel menuItem) async {
    try {
      final response = await _dio.put<Map<String, dynamic>>(
        '/menu/items/${menuItem.id}',
        data: menuItem.toJson(),
      );
      return MenuItemModel.fromJson(response.data! as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ServerException('Failed to update menu item: ${e.message}');
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }

  @override
  Future<void> deleteMenuItem(String id) async {
    try {
      await _dio.delete<void>('/menu/items/$id');
    } on DioException catch (e) {
      throw ServerException('Failed to delete menu item: ${e.message}');
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }
}
