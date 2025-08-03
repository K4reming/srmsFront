import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:srms/app/core/network/network_client.dart';
import 'package:srms/app/data/services/storage_service.dart';
import 'package:srms/app/data/datasources/menu_remote_data_source.dart';
import 'package:srms/app/data/repositories/menu_repository_impl.dart';
import 'package:srms/app/domain/repositories/menu_repository.dart';
import 'package:srms/app/domain/usecases/menu/get_menu_items.dart';
import 'package:srms/app/data/datasources/cart_local_data_source.dart';
import 'package:srms/app/data/repositories/cart_repository_impl.dart';
import 'package:srms/app/domain/repositories/cart_repository.dart';
import 'package:srms/app/domain/usecases/cart/get_cart.dart';
import 'package:srms/app/domain/usecases/cart/add_to_cart.dart';
import 'package:srms/app/domain/usecases/cart/update_cart_item_quantity.dart';
import 'package:srms/app/domain/usecases/cart/remove_from_cart.dart';
import 'package:srms/app/domain/usecases/cart/clear_cart.dart';

/// Dependency injection container
final GetIt di = GetIt.instance;

/// Initialize all dependencies
Future<void> initializeDependencies() async {
  // Initialize storage service
  await StorageService.init();

  // Core dependencies
  di.registerLazySingleton<Dio>(() => NetworkClient.dio);

  // Data sources
  di.registerLazySingleton<MenuRemoteDataSource>(
    () => MenuRemoteDataSourceImpl(dio: di()),
  );

  di.registerLazySingleton<CartLocalDataSource>(
    () => CartLocalDataSourceImpl(),
  );

  // Repositories
  di.registerLazySingleton<MenuRepository>(
    () => MenuRepositoryImpl(remoteDataSource: di()),
  );

  di.registerLazySingleton<CartRepository>(
    () => CartRepositoryImpl(localDataSource: di()),
  );

  // Use cases
  di.registerLazySingleton(() => GetMenuItems(di()));

  // Cart use cases
  di.registerLazySingleton(() => GetCart(di()));
  di.registerLazySingleton(() => AddToCart(di()));
  di.registerLazySingleton(() => UpdateCartItemQuantity(di()));
  di.registerLazySingleton(() => RemoveFromCart(di()));
  di.registerLazySingleton(() => ClearCart(di()));

  // Controllers will be registered when needed
}

/// Reset dependencies (useful for testing)
void resetDependencies() {
  di.reset();
}
