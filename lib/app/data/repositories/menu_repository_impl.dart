import 'package:srms/app/core/utils/result.dart';
import 'package:srms/app/core/error/failures.dart';
import 'package:srms/app/core/error/error_mapper.dart';
import 'package:srms/app/domain/entities/menu_item.dart';
import 'package:srms/app/domain/repositories/menu_repository.dart';
import 'package:srms/app/data/datasources/menu_remote_data_source.dart';
import 'package:srms/app/data/models/menu_item_model.dart';

/// Implementation of MenuRepository
class MenuRepositoryImpl implements MenuRepository {
  const MenuRepositoryImpl({
    required MenuRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  final MenuRemoteDataSource _remoteDataSource;

  @override
  Future<Result<List<MenuItem>, Failure>> getMenuItems() async {
    try {
      final menuItems = await _remoteDataSource.getMenuItems();
      return Result.success(menuItems.cast<MenuItem>());
    } catch (e) {
      final failure = ErrorMapper.mapExceptionToFailure(e as Exception);
      return Result.failure(failure);
    }
  }

  @override
  Future<Result<MenuItem, Failure>> getMenuItem(String id) async {
    try {
      final menuItem = await _remoteDataSource.getMenuItem(id);
      return Result.success(menuItem);
    } catch (e) {
      final failure = ErrorMapper.mapExceptionToFailure(e as Exception);
      return Result.failure(failure);
    }
  }

  @override
  Future<Result<MenuItem, Failure>> createMenuItem(MenuItem menuItem) async {
    try {
      // Convert entity to model
      final menuItemModel = MenuItemModel.fromEntity(menuItem);
      final createdMenuItem =
          await _remoteDataSource.createMenuItem(menuItemModel);
      return Result.success(createdMenuItem);
    } catch (e) {
      final failure = ErrorMapper.mapExceptionToFailure(e as Exception);
      return Result.failure(failure);
    }
  }

  @override
  Future<Result<MenuItem, Failure>> updateMenuItem(MenuItem menuItem) async {
    try {
      // Convert entity to model
      final menuItemModel = MenuItemModel.fromEntity(menuItem);
      final updatedMenuItem =
          await _remoteDataSource.updateMenuItem(menuItemModel);
      return Result.success(updatedMenuItem);
    } catch (e) {
      final failure = ErrorMapper.mapExceptionToFailure(e as Exception);
      return Result.failure(failure);
    }
  }

  @override
  Future<Result<void, Failure>> deleteMenuItem(String id) async {
    try {
      await _remoteDataSource.deleteMenuItem(id);
      return Result.success(null);
    } catch (e) {
      final failure = ErrorMapper.mapExceptionToFailure(e as Exception);
      return Result.failure(failure);
    }
  }

  @override
  Future<Result<List<MenuItem>, Failure>> getMenuItemsByCategory(
    String category,
  ) async {
    try {
      final menuItems = await _remoteDataSource.getMenuItems();
      final filteredItems = menuItems
          .where(
              (item) => item.category.toLowerCase() == category.toLowerCase())
          .cast<MenuItem>()
          .toList();
      return Result.success(filteredItems);
    } catch (e) {
      final failure = ErrorMapper.mapExceptionToFailure(e as Exception);
      return Result.failure(failure);
    }
  }

  @override
  Future<Result<List<MenuItem>, Failure>> searchMenuItems(String query) async {
    try {
      final menuItems = await _remoteDataSource.getMenuItems();
      final filteredItems = menuItems
          .where((item) =>
              item.name.toLowerCase().contains(query.toLowerCase()) ||
              item.description.toLowerCase().contains(query.toLowerCase()))
          .cast<MenuItem>()
          .toList();
      return Result.success(filteredItems);
    } catch (e) {
      final failure = ErrorMapper.mapExceptionToFailure(e as Exception);
      return Result.failure(failure);
    }
  }
}
